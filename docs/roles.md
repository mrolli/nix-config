# Roles

Roles bundle app aspects by purpose. Hosts include roles; apps reach users
through `den.batteries.host-aspects`. Add a new app to the role that fits, not
to the user aspect.

## `roles.base`

<!-- BEGIN GENERATED: roles-base -->
<!-- Generated from modules/aspects/roles/base.nix; edit the marked Nix block instead. -->
Role: baseline shell environment wanted on every host.

Tools a terminal session should never lack, on any platform. Include on
every host aspect; apps reach users through `den.batteries.host-aspects`.
<!-- END GENERATED: roles-base -->

<!-- GENERATED SOURCE: roles-base -->
[Source: `modules/aspects/roles/base.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/base.nix)
<!-- END GENERATED SOURCE: roles-base -->
## `roles.macos-desktop`

<!-- BEGIN GENERATED: roles-macos-desktop -->
<!-- Generated from modules/aspects/roles/macos-desktop.nix; edit the marked Nix block instead. -->
Role: GUI desktop apps for every macOS host.

Apps every macOS user may want, regardless of the host's purpose; host-only
apps are included by the host instead. Include on every macOS host aspect.
<!-- END GENERATED: roles-macos-desktop -->

<!-- GENERATED SOURCE: roles-macos-desktop -->
[Source: `modules/aspects/roles/macos-desktop.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/macos-desktop.nix)
<!-- END GENERATED SOURCE: roles-macos-desktop -->
## `roles.developer`

<!-- BEGIN GENERATED: roles-developer -->
<!-- Generated from modules/aspects/roles/developer.nix; edit the marked Nix block instead. -->
Role: globally installed development tooling.

Only tools used ad hoc or across many repositories belong here. Tools a
project pins to a version belong in that project's `devenv.nix`. Include on
hosts used for development.
<!-- END GENERATED: roles-developer -->

<!-- GENERATED SOURCE: roles-developer -->
[Source: `modules/aspects/roles/developer.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/developer.nix)
<!-- END GENERATED SOURCE: roles-developer -->
## `roles.ai`

<!-- BEGIN GENERATED: roles-ai -->
<!-- Generated from modules/aspects/roles/ai.nix; edit the marked Nix block instead. -->
Role: AI coding assistants.

Agentic CLIs and their shared tooling, usable across all repositories;
project-specific agent setup belongs in the project. Include on hosts used
for development.
<!-- END GENERATED: roles-ai -->

<!-- GENERATED SOURCE: roles-ai -->
[Source: `modules/aspects/roles/ai.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/ai.nix)
<!-- END GENERATED SOURCE: roles-ai -->
## `roles.media`

<!-- BEGIN GENERATED: roles-media -->
<!-- Generated from modules/aspects/roles/media.nix; edit the marked Nix block instead. -->
Role: media playback, download and recording tools.

Players, downloaders and recorders for audio, video and terminal sessions,
plus the scripts built on them. Include on hosts used for media.
<!-- END GENERATED: roles-media -->

<!-- GENERATED SOURCE: roles-media -->
[Source: `modules/aspects/roles/media.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/media.nix)
<!-- END GENERATED SOURCE: roles-media -->

## `roles.music-production`

<!-- BEGIN GENERATED: roles-music-production -->
<!-- Generated from modules/aspects/roles/music-production.nix; edit the marked Nix block instead. -->
Role: music production tools.

DAW, synthesisers, plugin installers and audio interface tools. Include on
hosts used for making music.
<!-- END GENERATED: roles-music-production -->

<!-- GENERATED SOURCE: roles-music-production -->
[Source: `modules/aspects/roles/music-production.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/music-production.nix)
<!-- END GENERATED SOURCE: roles-music-production -->

## `roles.gaming`

<!-- BEGIN GENERATED: roles-gaming -->
<!-- Generated from modules/aspects/roles/gaming.nix; edit the marked Nix block instead. -->
Role: games and game platforms.

Game launchers and stores. Include on hosts used for gaming; no host does
yet.
<!-- END GENERATED: roles-gaming -->

<!-- GENERATED SOURCE: roles-gaming -->
[Source: `modules/aspects/roles/gaming.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/gaming.nix)
<!-- END GENERATED SOURCE: roles-gaming -->

<!-- BEGIN GENERATED: roles-mediaserver -->
<!-- Generated from modules/aspects/roles/mediaserver.nix; edit the marked Nix block instead. -->
Role: media server.

Usenet download and media serving stack (Plex, SABnzbd, Prowlarr, Radarr,
Sonarr, Recyclarr) run as launchd agents of the auto-login user. Include on
hosts that act as media servers. Each app is a nested aspect
`mediaserver.<app>` in `modules/aspects/apps/mediaserver/`, built on the
shared scaffold in `_lib.nix`; see [Media server](mediaserver.md).
<!-- END GENERATED: roles-mediaserver -->

<!-- GENERATED SOURCE: roles-mediaserver -->
[Source: `modules/aspects/roles/mediaserver.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/roles/mediaserver.nix)
<!-- END GENERATED SOURCE: roles-mediaserver -->
