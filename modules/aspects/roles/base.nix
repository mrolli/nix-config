# @doc id=roles-base target=docs/roles.md
# Role: baseline shell environment wanted on every host.
#
# Shell, prompt, navigation, Git/SSH, secrets and Neovim as the default
# editor. Include on every host aspect; apps reach users through
# `den.batteries.host-aspects`.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.base.includes = with den.aspects; [
    bat
    cli.dos2unix
    cli.eza
    cli.jq
    cli.ripgrep
    cli.yq-go
    direnv
    doggo
    editorconfig
    environment
    fzf
    git
    glow
    neovim
    secrets
    ssh
    starship
    zoxide
    zsh
  ];
}
