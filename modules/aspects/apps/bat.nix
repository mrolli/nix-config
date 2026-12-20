# Install and configure bat using Home Manager
# https://nix-community.github.io/home-manager/options/home-manager/programs/bat.html
# https://github.com/sharkdp/bat
{ ... }:
{
  den.aspects.bat.homeManager =
    { config, pkgs, ... }:
    let
      theme = config.theme.current;
      # The theme's upstream bat theme if it has one (`tmtheme`), else generated
      # from its colours; never bat's built-in themes.
      tmTheme =
        if theme ? tmtheme then
          pkgs.fetchurl theme.tmtheme
        else
          pkgs.writeText "${theme.name}.tmTheme" (import ../../_lib/themes/tmtheme.nix theme);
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
