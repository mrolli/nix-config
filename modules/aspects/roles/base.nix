# @doc id=roles-base target=docs/roles.md
# Role: baseline shell environment wanted on every host.
#
# Tools a terminal session should never lack, on any platform. Include on
# every host aspect; apps reach users through `den.batteries.host-aspects`.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.base.includes = with den.aspects; [
    bat
    brews.mas
    cli.croc
    cli.dos2unix
    cli.dust
    cli.exiftool
    cli.fastfetch
    cli.fd
    cli.gitlogue
    cli.httpie
    cli.jq
    cli.kondo
    cli.procs
    cli.ripgrep
    cli.telnet
    cli.tokei
    cli.watch
    cli.xidel
    cli.yq-go
    direnv
    doggo
    editorconfig
    environment
    eza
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
