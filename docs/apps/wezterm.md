# wezterm

<!-- BEGIN GENERATED: wezterm -->
<!-- Generated from modules/aspects/apps/wezterm.nix; edit the marked Nix block instead. -->
Install WezTerm via Homebrew and manage its config with Home Manager.

The app comes from the `wezterm@nightly` cask; Home Manager only links the
Lua config from `wezterm/` into `~/.config/wezterm`. Local plugins in
`wezterm/plugins/` provide the status bar (weather, Music track info) and
session persistence.

## Why the cask

The nixpkgs build is only ad-hoc signed, so macOS dropped privacy grants
such as Full Disk Access on every rebuild and activation then failed to
write preferences of sandboxed apps. The cask is Developer ID signed and
notarized; grants survive updates. Nightly, because the stable release
dates from 2024-02.

`programs.wezterm` is not used, as its package option is not nullable. The
cask links the `wezterm` CLI and zsh completion into Homebrew; this aspect
sources the app's `wezterm.sh` for shell integration.

## Updates

The nightly cask is versioned `latest`, so plain `brew upgrade` skips it.
This aspect adds it to `BREWUP_GREEDY_CASKS`, which `brewup` upgrades with
`--greedy`. Restart WezTerm afterwards.

## Sessions

`plugins/session.lua` saves windows, tabs (with titles), pane splits and
each pane's working directory to `$XDG_STATE_HOME/wezterm/session.json`,
every minute and on `LEADER s`. When WezTerm starts, it rebuilds that
layout; `wezterm start -- <cmd>` opens just the command instead. Running
programs and scrollback are not restored, and pane sizes come back as
split ratios. No third-party plugin is involved.

See the [WezTerm config docs].

[WezTerm config docs]: <https://wezfurlong.org/wezterm/config/files.html>
<!-- END GENERATED: wezterm -->

<!-- GENERATED SOURCE: wezterm -->
[Source: `modules/aspects/apps/wezterm.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/wezterm.nix)
<!-- END GENERATED SOURCE: wezterm -->
