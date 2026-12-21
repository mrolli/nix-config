# Install and configure devenv using Home Manager
# https://nix-community.github.io/home-manager/options/home-manager/programs/devenv.html
# https://devenv.sh
{ inputs, ... }:
let
  homeModule =
    { pkgs, ... }:
    {
      # devenv moves quickly; take it from nixpkgs-unstable rather than the
      # pinned `nixpkgs` release used for the rest of the system. Installed
      # via Home Manager so this stays a user-only aspect (den #694).
      home.packages = [
        (inputs.self.lib.unstablePkgs pkgs.stdenv.hostPlatform.system).devenv
      ];

      # devenv's personal (non-project) settings, read from
      # $XDG_CONFIG_HOME/devenv/config.yaml. A project's own devenv.yaml /
      # devenv.local.yaml still takes precedence over prompt_prefix here.
      xdg.configFile."devenv/config.yaml".text = ''
        # yaml-language-server: $schema=https://devenv.sh/devenv.user.schema.json
        version: 1
        shell:
          # starship already shows a nix_shell indicator, so the extra
          # "(devenv) " prompt prefix devenv adds on top is redundant.
          prompt_prefix: false
        tui:
          theme:
            # The status line uses the terminal's 16 ANSI colours, so it
            # follows `theme.name` through WezTerm. The default `devenv`
            # preset uses fixed 256-colour and RGB values instead.
            preset: terminal
      '';
    };
in
{
  den.aspects.devenv = {
    homeManager = homeModule;
  };
}
