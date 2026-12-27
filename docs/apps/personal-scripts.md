# personal-scripts

<!-- BEGIN GENERATED: personal-scripts -->
<!-- Generated from modules/aspects/apps/personal-scripts.nix; edit the marked Nix block instead. -->
Install and deploy the repository's personal command-line scripts.

Shared scripts are declared in `modules/aspects/files/scripts/common/`; macOS
scripts live in `darwin/`. Bash scripts are packaged with
`writeShellApplication` and carry their dependencies as `runtimeInputs`, so
helper tools such as GNU coreutils or gawk do not shadow the macOS tools in
interactive shells. `bashOptions = [ ]` keeps the scripts' own error
handling instead of strict mode. The zsh script `music` gets its tools via a
`makeWrapper` PATH prefix; the remaining zsh and sh scripts need only system
tools and are linked into Home Manager's `xdg.binHome`.

Only tools also used interactively (chafa, curl, ffmpeg, openssl, pandoc,
rsync) are installed globally. `git`, `gh` and `jq` come from their own aspects as
well as the scripts' inputs. `op` comes from the included 1Password aspect;
`mpv` and `yt-dlp` come from the media role, which includes this aspect.

`darwin-switch-summary` reads the repository's
`scripts/darwin-switch-summary.sh`. The Git identity helper changes only
local repository config and must be run inside a Git worktree.

See [writeShellApplication] and [Home Manager file deployment options].

[writeShellApplication]: <https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellApplication>
[Home Manager file deployment options]: <https://nix-community.github.io/home-manager/options/home-manager/home.html#opt-home.file>
<!-- END GENERATED: personal-scripts -->

<!-- GENERATED SOURCE: personal-scripts -->
[Source: `modules/aspects/apps/personal-scripts.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/personal-scripts.nix)
<!-- END GENERATED SOURCE: personal-scripts -->
