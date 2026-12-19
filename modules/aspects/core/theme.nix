# @doc id=theme target=docs/themes.md
# ## Choosing a theme
#
# Every Home Manager user has the option `theme.name`, set in the user
# aspect, e.g. `modules/users/mrolli.nix`:
#
# ```nix
# homeManager.theme.name = "gruvbox-material-dark-soft";
# ```
#
# Apps read the chosen theme from the read-only `config.theme.current`
# (`colors`, `ansi`, `palette`, `appearance`, …). Switching means changing the
# name and rebuilding; running apps pick it up on reload or restart.
# @enddoc
{ ... }:
let
  themes = import ../../_lib/themes;
in
{
  den.aspects.theme.homeManager =
    { config, lib, ... }:
    {
      options.theme = {
        name = lib.mkOption {
          type = lib.types.enum (builtins.attrNames themes);
          default = "gruvbox-material-dark-soft";
          description = "Colour theme for all apps; see docs/themes.md.";
        };
        current = lib.mkOption {
          type = lib.types.attrs;
          readOnly = true;
          description = "The resolved theme named by theme.name.";
        };
      };

      config.theme.current = themes.${config.theme.name};
    };
}
