# @doc id=spc target=docs/apps/spc.md
# SPC's TUI reads its theme from `spc/config.toml` in the XDG config
# directory. Its colours come from `theme.name`, like the other terminal tools.
# @enddoc
{ inputs, ... }:
{
  den.aspects.spc.homeManager =
    { config, pkgs, ... }:
    let
      c = builtins.mapAttrs (_: v: "#${v}") config.theme.current.colors;
    in
    {
      home.packages = [ inputs.spc.packages.${pkgs.stdenv.hostPlatform.system}.default ];
      xdg.configFile."spc/config.toml".source = (pkgs.formats.toml { }).generate "spc-config.toml" {
        theme = {
          focused_border = c.orange;
          unfocused_border = c.gray;
          accent = c.orange;
          disabled = c.gray;
          warning = c.yellow;
          error = c.red;
          selection_foreground = c.fg0;
          selection_background = c.bg2;
        };
      };
    };
}
