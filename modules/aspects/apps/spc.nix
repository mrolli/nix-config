# @doc id=spc target=docs/apps/spc.md
# SPC's TUI reads its theme from `spc/config.toml` in the XDG config
# directory. The static Gruvbox colors match the other terminal tools.
# @enddoc
{ inputs, ... }:
{
  den.aspects.spc.homeManager =
    { pkgs, ... }:
    let
      palette = (import ../../_lib/themes).gruvbox-dark-hard.palette;
    in
    {
      home.packages = [ inputs.spc.packages.${pkgs.stdenv.hostPlatform.system}.default ];
      xdg.configFile."spc/config.toml".source = (pkgs.formats.toml { }).generate "spc-config.toml" {
        theme = {
          focused_border = "#${palette.orange}";
          unfocused_border = "#${palette.gray}";
          accent = "#${palette.orange}";
          disabled = "#${palette.gray}";
          warning = "#${palette.yellow}";
          error = "#${palette.red}";
          selection_foreground = "#${palette.fg0}";
          selection_background = "#${palette.bg2}";
        };
      };
    };
}
