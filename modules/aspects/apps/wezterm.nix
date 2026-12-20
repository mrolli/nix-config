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
      {
        config,
        lib,
        pkgs,
        ...
      }:
      let
        theme = config.theme.current;
        hex = c: "#${c}";
        c = builtins.mapAttrs (_: hex) theme.colors;
        ansi = map hex theme.ansi;
      in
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
          # Colour scheme from theme.name, in WezTerm's default scheme dir.
          "wezterm/colors/${theme.name}.toml".source =
            (pkgs.formats.toml { }).generate "wezterm-${theme.name}.toml"
              {
                colors = {
                  ansi = lib.sublist 0 8 ansi;
                  brights = lib.sublist 8 8 ansi;
                  background = c.bg;
                  foreground = c.fg;
                  cursor_bg = c.fg;
                  cursor_border = c.fg;
                  cursor_fg = c.bg;
                  selection_bg = c.selection_bg;
                  selection_fg = c.fg;
                };
                metadata.name = theme.name;
              };
          # Theme name and colours for wezterm.lua and the status bar.
          "wezterm/theme.lua".text =
            "return "
            + lib.generators.toLua { } {
              inherit (theme) name;
              colors = c;
              muted = builtins.mapAttrs (_: hex) theme.muted;
            };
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
