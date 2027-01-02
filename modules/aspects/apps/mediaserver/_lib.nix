# Shared scaffold for the media server app aspects (see docs/mediaserver.md).
#
# Not a flake-parts module: import-tree skips paths containing `/_`. An app
# aspect imports it inside its Home Manager module:
#
#   ms = import ./_lib.nix { inherit config lib pkgs; };
#
# and uses
#
# - `ms.mkAppOptions` for `options.mediaserver.<app>`,
# - `ms.mkApp` for the launchd agent, data and log dirs, and managed config
#   keys of an enabled app.
{
  config,
  lib,
  pkgs,
}:
let
  home = config.home.homeDirectory;

  # Starts a command only while every named volume is a real mount point
  # (device id differs from `/`), then keeps checking and stops the command
  # when a volume disappears. A missing or unmounted volume exits with
  # EX_TEMPFAIL; launchd (KeepAlive) retries after ThrottleInterval. It never
  # creates anything under /Volumes: a stray /Volumes/<name> folder would make
  # the real disk mount as "<name> 1".
  mountGuard = pkgs.writeShellApplication {
    name = "mediaserver-mount-guard";
    runtimeInputs = [ ];
    text = ''
      usage() {
        echo "usage: mediaserver-mount-guard VOLUME... -- COMMAND [ARG...]" >&2
        exit 64
      }

      log() {
        echo "$(/bin/date '+%Y-%m-%d %H:%M:%S') mediaserver-mount-guard: $*" >&2
      }

      volumes=()
      while (($#)) && [[ $1 != -- ]]; do
        volumes+=("$1")
        shift
      done
      (($# >= 2)) || usage
      shift

      interval=''${MEDIASERVER_GUARD_INTERVAL:-30}
      root_device=$(/usr/bin/stat -f %d /)

      # Prints the first volume that is not mounted; fails if all are.
      unmounted_volume() {
        local volume path
        for volume in "''${volumes[@]}"; do
          path=/Volumes/$volume
          if [[ ! -d $path ]] || [[ $(/usr/bin/stat -f %d "$path") == "$root_device" ]]; then
            echo "$path"
            return 0
          fi
        done
        return 1
      }

      if missing=$(unmounted_volume); then
        log "$missing is not mounted; not starting $1"
        exit 75
      fi

      if ((''${#volumes[@]} == 0)); then
        exec "$@"
      fi

      "$@" &
      child=$!

      stop_child() {
        kill -TERM "$child" 2>/dev/null || true
        wait "$child" || true
      }
      trap 'stop_child; exit 143' TERM INT HUP

      while kill -0 "$child" 2>/dev/null; do
        /bin/sleep "$interval" &
        wait $! || true
        if missing=$(unmounted_volume); then
          log "$missing is no longer mounted; stopping $1"
          stop_child
          exit 75
        fi
      done

      wait "$child"
    '';
  };

  # Merges managed keys into an app's own config file and prints the result;
  # the apps rewrite their files, so they cannot be read-only store links.
  #   xml: flat child elements of the root (Servarr `config.xml`).
  #   ini: nested sections via configobj (SABnzbd `sabnzbd.ini`).
  # A missing file starts empty; the app fills in its defaults.
  mergeConfig =
    pkgs.writers.writePython3Bin "mediaserver-merge-config"
      {
        libraries = [ pkgs.python3Packages.configobj ];
        flakeIgnore = [ "E501" ];
      }
      ''
        import io
        import json
        import os
        import sys
        import xml.etree.ElementTree as ET

        from configobj import ConfigObj


        def value(v):
            if isinstance(v, bool):
                return "True" if v else "False"
            return str(v)


        def merge_xml(path, settings):
            if os.path.exists(path):
                tree = ET.parse(path)
            else:
                tree = ET.ElementTree(ET.Element("Config"))
            root = tree.getroot()
            for key, v in settings.items():
                node = root.find(key)
                if node is None:
                    node = ET.SubElement(root, key)
                node.text = value(v)
            ET.indent(tree, space="  ")
            out = io.BytesIO()
            tree.write(out, encoding="utf-8", xml_declaration=False)
            return out.getvalue() + b"\n"


        def merge_ini(path, settings):
            cfg = ConfigObj(path if os.path.exists(path) else None, encoding="utf-8")
            cfg.merge(settings)
            out = io.BytesIO()
            cfg.write(out)
            return out.getvalue()


        fmt, path, settings_file = sys.argv[1:4]
        with open(settings_file) as f:
            settings = json.load(f)
        merge = {"xml": merge_xml, "ini": merge_ini}[fmt]
        sys.stdout.buffer.write(merge(path, settings))
      '';
in
{
  inherit mountGuard mergeConfig;

  # Options of one app under `mediaserver.<app>`. `package = null` means the
  # app comes from outside nixpkgs (e.g. a Homebrew cask).
  mkAppOptions =
    {
      name,
      displayName,
      package,
      port,
      volumes ? [ ],
    }:
    {
      enable = lib.mkEnableOption displayName;
      package = lib.mkOption {
        type = lib.types.nullOr lib.types.package;
        default = package;
        defaultText = lib.literalExpression (if package == null then "null" else "pkgs.${name}");
        description = "Package that provides ${displayName}.";
      };
      dataDir = lib.mkOption {
        type = lib.types.str;
        default = "${home}/Library/Application Support/${displayName}";
        defaultText = lib.literalExpression ''"''${config.home.homeDirectory}/Library/Application Support/${displayName}"'';
        description = "Data directory of ${displayName}; never on an external volume.";
      };
      port = lib.mkOption {
        type = lib.types.port;
        default = port;
        description = "Port ${displayName} listens on.";
      };
      volumes = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = volumes;
        example = [ "Media" ];
        description = ''
          Names of the volumes under /Volumes that must be mounted before
          ${displayName} starts.
        '';
      };
    };

  # Home Manager config for one enabled app:
  # - launchd agent `org.nix-community.home.mediaserver-<name>` started through
  #   the mount guard; output goes to ~/Library/Logs/<displayName>/,
  # - data and log dirs created at activation,
  # - optional managed config keys merged before the agent (re)starts; when
  #   they change, the running agent is stopped first, so it cannot overwrite
  #   the merge on exit, and Home Manager starts it again,
  # - optional managed `defaults` keys ({ domain; settings; }, scalar values)
  #   for apps that keep their settings in a plist (Plex); only differing
  #   keys are written, with the same stop-first rule.
  mkApp =
    {
      name,
      displayName,
      cfg,
      command,
      environment ? { },
      configFile ? null,
      defaults ? null,
    }:
    let
      agentName = "mediaserver-${name}";
      agent = config.launchd.agents.${agentName};
      logDir = "${home}/Library/Logs/${displayName}";
      settingsJson = pkgs.writeText "${agentName}-settings.json" (builtins.toJSON configFile.settings);
      q = lib.escapeShellArg;

      # `defaults write` type flag and the value `defaults read` prints back.
      defaultsValue =
        key: v:
        if builtins.isBool v then
          {
            flag = "-bool ${lib.boolToString v}";
            read = if v then "1" else "0";
          }
        else if builtins.isInt v then
          {
            flag = "-int ${toString v}";
            read = toString v;
          }
        else if builtins.isString v then
          {
            flag = "-string ${q v}";
            read = v;
          }
        else
          throw "mediaserver.${name}: unsupported defaults type for ${key}";

      # Stops the running agent before its settings change; see above.
      stopAgent = ''
        if [ -z "''${mediaserverStopped:-}" ] \
          && /bin/launchctl print "gui/$UID/${agent.config.Label}" >/dev/null 2>&1; then
          # --wait (macOS 26+) returns only once the app has exited.
          run /bin/launchctl bootout --wait "gui/$UID/${agent.config.Label}" || true
        fi
        mediaserverStopped=1
      '';
    in
    {
      assertions = [
        {
          assertion = !lib.hasPrefix "/Volumes/" cfg.dataDir;
          message = "mediaserver.${name}.dataDir must not be on an external volume: ${cfg.dataDir}";
        }
        {
          assertion = lib.all (v: v != "" && !lib.hasInfix "/" v) cfg.volumes;
          message = "mediaserver.${name}.volumes takes volume names, not paths.";
        }
      ];

      launchd.agents.${agentName} = {
        enable = true;
        config = {
          ProgramArguments = [ (lib.getExe mountGuard) ] ++ cfg.volumes ++ [ "--" ] ++ command;
          EnvironmentVariables = environment;
          RunAtLoad = true;
          KeepAlive = true;
          ThrottleInterval = 60;
          StandardOutPath = "${logDir}/${name}.log";
          StandardErrorPath = "${logDir}/${name}.log";
        };
      };

      home.activation.${agentName} = lib.hm.dag.entryBetween [ "setupLaunchAgents" ] [ "writeBoundary" ] (
        ''
          run mkdir -p ${q cfg.dataDir} ${q logDir}
          mediaserverStopped=
        ''
        + lib.optionalString (configFile != null) ''
          mediaserverFile=${q configFile.path}
          mediaserverNew=$(mktemp)
          ${mergeConfig}/bin/mediaserver-merge-config ${configFile.format} "$mediaserverFile" ${settingsJson} > "$mediaserverNew"
          if ! cmp -s "$mediaserverNew" "$mediaserverFile"; then
            verboseEcho "Updating managed keys in $mediaserverFile"
            ${stopAgent}
            run cp "$mediaserverNew" "$mediaserverFile"
          fi
          rm -f "$mediaserverNew"
        ''
        + lib.optionalString (defaults != null) (
          lib.concatStrings (
            lib.mapAttrsToList (
              key: v:
              let
                d = defaultsValue key v;
              in
              ''
                if [ "$(/usr/bin/defaults read ${q defaults.domain} ${q key} 2>/dev/null)" != ${q d.read} ]; then
                  verboseEcho ${q "Updating ${defaults.domain} ${key}"}
                  ${stopAgent}
                  run /usr/bin/defaults write ${q defaults.domain} ${q key} ${d.flag}
                fi
              ''
            ) defaults.settings
          )
        )
      );
    };
}
