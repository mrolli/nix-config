# Plex Media Server: serves the Media and Media2 libraries.
#
# nixpkgs' plexmediaserver is Linux-only, so the cask installs the app (host
# class) and a launchd agent starts it behind the mount guard instead of a
# login item. Plex keeps its settings in the `com.plexapp.plexmediaserver`
# plist, not in its data dir; the keys below protect the libraries, all
# others stay in the app. See docs/mediaserver.md.
{ ... }:
{
  den.aspects.mediaserver.plex = {
    darwin.homebrew.casks = [ "plex-media-server" ];

    homeManager =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      let
        ms = import ./_lib.nix { inherit config lib pkgs; };
        cfg = config.mediaserver.plex;
      in
      {
        options.mediaserver.plex = ms.mkAppOptions {
          name = "plex";
          displayName = "Plex Media Server";
          package = null;
          # Plex picks its port itself; recorded for the docs and the proxy.
          port = 32400;
          volumes = [
            "Media"
            "Media2"
          ];
        };

        config = lib.mkMerge [
          # Including the aspect enables the app; a host may still opt out.
          { mediaserver.plex.enable = lib.mkDefault true; }

          (lib.mkIf cfg.enable (
            ms.mkApp {
              name = "plex";
              displayName = "Plex Media Server";
              inherit cfg;
              command = [ "/Applications/Plex Media Server.app/Contents/MacOS/Plex Media Server" ];
              defaults = {
                domain = "com.plexapp.plexmediaserver";
                settings = {
                  # Never empty the trash after a scan: a missing volume would
                  # drop its whole library.
                  autoEmptyTrash = false;
                  # Clients must not delete media files.
                  allowMediaDeletion = false;
                };
              };
            }
          ))
        ];
      };
  };
}
