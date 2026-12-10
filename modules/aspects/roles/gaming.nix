# @doc id=roles-gaming target=docs/roles.md
# Role: games and game platforms.
#
# Game launchers and stores. Include on hosts used for gaming; no host does
# yet.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.gaming.includes = with den.aspects; [
    casks.steam
  ];
}
