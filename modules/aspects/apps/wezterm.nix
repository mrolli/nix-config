# Install WezTerm via Homebrew and manage its config with Home Manager; see
# https://wezfurlong.org/wezterm/config/files.html
#
# The cask is Developer ID signed, so privacy grants such as Full Disk Access
# survive updates; the ad-hoc signed nixpkgs build lost them on every rebuild.
# Nightly, because the stable release (2024-02) lacks features resurrect needs.
# The cask also links the `wezterm` CLI and zsh completion into Homebrew.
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
