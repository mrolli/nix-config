# Media server

gimli serves media with the `roles.mediaserver` role. It replaces gimli-old,
a hand-built Usenet media server following [TRaSH Guides]; the rebuild is
tracked in [#175].

## Inventory

| App | Role in the pipeline | Source on gimli | Port | Volumes |
| --- | --- | --- | --- | --- |
| Prowlarr | Indexer manager, feeds Radarr and Sonarr | nixpkgs | 9696 | – |
| Radarr | Movies: search, grab, import | nixpkgs | 7878 | Media, Media2 |
| Sonarr | Series: search, grab, import | nixpkgs | 8989 | Media2 |
| SABnzbd | Usenet downloader (SSL) | Homebrew cask | 8080 | Media, Media2 |
| Recyclarr | Syncs TRaSH quality profiles daily | nixpkgs | – | – |
| Plex Media Server | Serves the libraries | Homebrew cask | 32400 | Media, Media2 |
| Tautulli | Plex statistics (keep or drop: [#180]) | app | 8181 | – |

- Apps bind to `127.0.0.1`; Caddy terminates TLS in front of them ([#182]).
  Plex stays on the LAN address, its clients connect directly.
- Remote access goes through Netbird Cloud ([#183]); no port forwarding.

## Pipeline

```text
Prowlarr ──indexers──▶ Radarr / Sonarr ──NZB + category──▶ SABnzbd
                              ▲                                │
                              └───── import (move or copy) ◀───┘
                                              │
                                              ▼
                                  library folders ──▶ Plex
```

## Storage

| Volume | Content |
| --- | --- |
| `Media` | `Movies`, `_usenet/complete/movies` |
| `Media2` | `Series`, `Animationsfilme`, `_usenet/complete/tv` |
| internal SSD | app data, `~/Downloads/incomplete` |

- The volume names stay those of gimli-old, so the library paths do not
  change at the cutover.
- SABnzbd's complete folder is `/Volumes/Media/_usenet/complete`; the `tv`
  category uses the absolute path `/Volumes/Media2/_usenet/complete/tv`.
  Movies and series therefore import as atomic moves on their own volume.
- Animated movies use the `movies` category too; Radarr copies them from
  Media to Media2, which costs time and briefly double the space, nothing
  else. An Auto Tagging rule (genre *Animation*) tags them, so movies added
  with the wrong root folder are easy to find and move ([#178]).
- Incomplete downloads live on the internal SSD (`download_free = 50G`,
  `complete_free = 100G`); Radarr and Sonarr keep 100 GB free on the import
  targets.
- App data never lives on an external volume.

## Scaffold

nix-darwin has no service modules for these apps, so the aspects share a
scaffold in `modules/aspects/apps/mediaserver/_lib.nix`. import-tree skips it
(`/_` in the path); each app aspect imports it inside its Home Manager module.
Apps are nested aspects `den.aspects.mediaserver.<app>` in
`modules/aspects/apps/mediaserver/<app>.nix`, included by the role.

| Helper | Provides |
| --- | --- |
| `mkAppOptions` | `mediaserver.<app>.{enable,package,dataDir,port,volumes}` |
| `mkApp` | launchd agent, data and log dirs, managed config and `defaults` keys |
| `mountGuard` | `mediaserver-mount-guard VOLUME... -- COMMAND` |
| `mergeConfig` | `mediaserver-merge-config xml\|ini FILE SETTINGS.json` |

- `dataDir` defaults to `~/Library/Application Support/<App>`; an assertion
  rejects paths under `/Volumes`.
- The agent `org.nix-community.home.mediaserver-<app>` runs in the `gui`
  domain of the auto-login user with `RunAtLoad`, `KeepAlive` and a
  `ThrottleInterval` of 60 s. Its output goes to `~/Library/Logs/<App>/`;
  the apps keep their own logs in `dataDir`.
- Managed config keys are merged into the app's own file at activation,
  because the apps rewrite their files and cannot use read-only store links.
  `xml` sets child elements of the root (Servarr `config.xml`), `ini` merges
  nested sections with configobj (`sabnzbd.ini`). When a key changes, the
  running agent is stopped first, so it cannot overwrite the merge on exit,
  and Home Manager starts it again. All other settings stay in the apps.
- Apps with a plist instead of a config file (Plex) pass `defaults`
  (`domain`, scalar `settings`); only keys whose value differs are written,
  with the same stop-first rule.
- Including an app aspect enables it (`mediaserver.<app>.enable` defaults to
  true there); a host may still set it to false.

A minimal app aspect:

```nix
{ ... }:
{
  den.aspects.mediaserver.radarr.homeManager =
    { config, lib, pkgs, ... }:
    let
      ms = import ./_lib.nix { inherit config lib pkgs; };
      cfg = config.mediaserver.radarr;
    in
    {
      options.mediaserver.radarr = ms.mkAppOptions {
        name = "radarr";
        displayName = "Radarr";
        package = pkgs.radarr;
        port = 7878;
        volumes = [ "Media" "Media2" ];
      };

      config = lib.mkIf cfg.enable (ms.mkApp {
        name = "radarr";
        displayName = "Radarr";
        inherit cfg;
        command = [ (lib.getExe cfg.package) "-nobrowser" "-data=${cfg.dataDir}" ];
        configFile = {
          path = "${cfg.dataDir}/config.xml";
          format = "xml";
          settings = {
            Port = cfg.port;
            BindAddress = "127.0.0.1";
          };
        };
      });
    };
}
```

## Mount guard

A stray `/Volumes/Media` folder makes the real disk mount as `Media 1`, and
the apps would then write to the internal disk. Every agent therefore starts
through `mediaserver-mount-guard`:

- It starts the app only when each required volume is a real mount point,
  i.e. its device id differs from `/`. Otherwise it logs, exits with 75, and
  launchd retries after the throttle interval.
- While the app runs, it checks every 30 s and stops the app when a volume
  disappears (forced eject, unplugged disk). A normal eject fails while the
  app holds files open.
- It never creates anything under `/Volumes`.

Keep these off to protect the libraries: Radarr/Sonarr *Unmonitor deleted*
and Plex *Empty trash automatically after every scan*.

## Plex Media Server

- The `plex-media-server` cask installs the app; the agent starts
  `/Applications/Plex Media Server.app/Contents/MacOS/Plex Media Server`
  behind the mount guard for `Media` and `Media2`. Do not add Plex as a
  login item as well.
- Plex keeps its settings in the `com.plexapp.plexmediaserver` plist
  (`~/Library/Preferences`), not in its data dir. Managed keys:
  `autoEmptyTrash = false`, `allowMediaDeletion = false`.
- Updates: the cask updates itself (`auto_updates`), so Homebrew leaves it
  alone.
- Cutover ([#181]): with Plex stopped on both Macs, copy
  `~/Library/Application Support/Plex Media Server` **and**
  `~/Library/Preferences/com.plexapp.plexmediaserver.plist`; the plist holds
  the server identity and sign-in, without it gimli shows up as a new server.
  Then fix or drop the library whose path still points to `/Users/gimli/...`.
- gimli-old has *Empty trash automatically after every scan* on
  (`autoEmptyTrash = 1`). The copied plist brings it along, and only an
  activation resets the managed keys: switch gimli right after copying the
  plist, before Plex scans.

## Test setup

Before the disks move from gimli-old, test on gimli with APFS sparse images
named like the real volumes and fresh app states (no migrated databases):

```sh
mkdir -p ~/mediaserver-test
for volume in Media Media2; do
  hdiutil create -size 200g -type SPARSE -fs APFS -volname "$volume" \
    ~/mediaserver-test/"$volume"
  hdiutil attach ~/mediaserver-test/"$volume".sparseimage
done
```

Sparse images grow on demand; 200 GB is only the limit. Before the real disks
arrive, stop the agents, detach and delete the images, and check that no
folder is left behind:

```sh
for volume in Media Media2; do hdiutil detach "/Volumes/$volume"; done
rm -r ~/mediaserver-test
ls /Volumes
```

## Network

| Host | LAN address | Assigned by |
| --- | --- | --- |
| gimli | `192.168.1.10` | DHCP reservation on the router for gimli's Ethernet (`en0`) MAC |

- The router (`192.168.1.1`) is the single source of LAN
  addresses. gimli's Ethernet uses DHCP; nix-darwin has no static IP option.
- The address is recorded once as `lanAddress` on the gimli host in
  `modules/flake/den-hosts.nix`. Aspects read it as `host.lanAddress` instead
  of repeating the literal. The `gimli` SSH alias in the encrypted
  `secrets/ssh_config` is the one other place that names it.

[TRaSH Guides]: <https://trash-guides.info>
[#175]: <https://github.com/mrolli/nix-config/issues/175>
[#178]: <https://github.com/mrolli/nix-config/issues/178>
[#180]: <https://github.com/mrolli/nix-config/issues/180>
[#181]: <https://github.com/mrolli/nix-config/issues/181>
[#182]: <https://github.com/mrolli/nix-config/issues/182>
[#183]: <https://github.com/mrolli/nix-config/issues/183>
