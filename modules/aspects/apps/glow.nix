# Install and configure glow using Home Manager
# https://github.com/charmbracelet/glow
#
# Colours follow `theme.name`: a glamour style generated from the theme
# (`_lib/themes/glamour.nix`) is written to `glow/style.json` and used by
# glow. `GLAMOUR_STYLE` points to it too, so other glamour users (gh) follow.
{ ... }:
{
  den.aspects.glow.homeManager =
    { config, pkgs, ... }:
    let
      yaml = pkgs.formats.yaml { };
      stylePath = "${config.xdg.configHome}/glow/style.json";
    in
    {
      home.packages = [ pkgs.glow ];

      xdg.configFile."glow/style.json".text = builtins.toJSON (
        import ../../_lib/themes/glamour.nix config.theme.current
      );

      xdg.configFile."glow/glow.yml".source = yaml.generate "glow.yml" {
        style = stylePath;
        mouse = false;
        pager = false;
        width = 80;
        all = false;
      };

      home.sessionVariables.GLAMOUR_STYLE = stylePath;
    };
}
