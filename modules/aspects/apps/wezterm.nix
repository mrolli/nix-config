# @doc id=wezterm target=docs/apps/wezterm.md
# Install WezTerm via Homebrew and manage its config with Home Manager.
#
# The app comes from the `wezterm@nightly` cask; Home Manager only links the
# Lua config from `wezterm/` into `~/.config/wezterm`. The config loads the
# [resurrect] plugin for session persistence plus local status bar plugins
# (weather, Music track info).
#
# ## Why the cask
#
# The nixpkgs build is only ad-hoc signed, so macOS dropped privacy grants
# such as Full Disk Access on every rebuild and activation then failed to
# write preferences of sandboxed apps. The cask is Developer ID signed and
# notarized; grants survive updates. Nightly, because the stable release
# (2024-02) lacks features resurrect needs.
#
# `programs.wezterm` is not used, as its package option is not nullable. The
# cask links the `wezterm` CLI and zsh completion into Homebrew; this aspect
# sources the app's `wezterm.sh` for shell integration.
#
# ## Updates
#
# The nightly cask is versioned `latest`, so plain `brew upgrade` skips it.
# This aspect adds it to `BREWUP_GREEDY_CASKS`, which `brewup` upgrades with
# `--greedy`. Restart WezTerm afterwards.
#
# See the [WezTerm config docs].
#
# [resurrect]: <https://github.com/YedPool/resurrect.wezterm>
# [WezTerm config docs]: <https://wezfurlong.org/wezterm/config/files.html>
# @enddoc
{ ... }:
{
  den.aspects.wezterm = {
    darwin.homebrew.casks = [ "wezterm@nightly" ];

    homeManager =
      { lib, pkgs, ... }:
      {
        # Not using programs.wezterm: its package option is not nullable.
        programs.zsh.initContent = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin ''
          if [[ -r /Applications/WezTerm.app/Contents/Resources/wezterm.sh ]]; then
            source /Applications/WezTerm.app/Contents/Resources/wezterm.sh
          fi
          # Nightly is versioned :latest; let brewup upgrade it greedily.
          typeset -ga BREWUP_GREEDY_CASKS
          BREWUP_GREEDY_CASKS+=(wezterm@nightly)
        '';

        xdg.configFile = {
          "wezterm/wezterm.lua".source = ./wezterm/wezterm.lua;
          "wezterm/keybindings.lua".source = ./wezterm/keybindings.lua;
          "wezterm/plugins/statusbar.lua".source = ./wezterm/plugins/statusbar.lua;
          "wezterm/plugins/trackinfo.lua".source = ./wezterm/plugins/trackinfo.lua;
          "wezterm/plugins/weather.lua".source = ./wezterm/plugins/weather.lua;
          "wezterm/plugins/musicplaying" = {
            source = ./wezterm/plugins/musicplaying;
            executable = true;
          };
        };
      };
  };
}
