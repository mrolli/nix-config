# Install and configure bat using Home Manager
# https://nix-community.github.io/home-manager/options/home-manager/programs/bat.html
# https://github.com/sharkdp/bat
{ ... }:
{
  den.aspects.bat.homeManager =
    { config, pkgs, ... }:
    let
      theme = config.theme.current;
      # Generated from theme.name for every theme; no built-in bat themes.
      tmTheme = pkgs.writeText "${theme.name}.tmTheme" (import ../../_lib/themes/tmtheme.nix theme);
    in
    {
      programs.bat = {
        enable = true;
        # delta reuses this name.
        config.theme = theme.name;
        themes.${theme.name}.src = tmTheme;
      };
    };
}
