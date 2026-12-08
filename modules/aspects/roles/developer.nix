# @doc id=roles-developer target=docs/roles.md
# Role: globally installed development tooling.
#
# Only tools used ad hoc or across many repositories belong here. Tools a
# project pins to a version belong in that project's `devenv.nix`. Include on
# hosts used for development.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.developer.includes = with den.aspects; [
    azure-cli
    brews.dnsglobe
    cachix
    cli.cargo
    devenv
    github-cli
  ];
}
