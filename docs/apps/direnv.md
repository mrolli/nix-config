# direnv

devenv projects activate through `devenv hook zsh` and `devenv allow`, not
through `use devenv` in an `.envrc`. direnv handles only non-devenv `.envrc`
files such as `use flake`. Its zsh hook runs before devenv's; when direnv has
already set `DEVENV_ROOT`, the devenv hook does nothing.

[Source: `modules/aspects/apps/direnv.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/direnv.nix)
