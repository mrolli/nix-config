# direnv: per-directory environment loading, with the Nix-aware cache
# backend so `use nix`/`use flake` don't reevaluate on every prompt.
# devenv projects activate through `devenv hook zsh` (see zsh.nix), not
# `use devenv` in an .envrc.
# https://nix-community.github.io/home-manager/options/home-manager/programs/direnv.html
{ ... }:
{
  den.aspects.direnv.homeManager = {
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
    };
  };
}
