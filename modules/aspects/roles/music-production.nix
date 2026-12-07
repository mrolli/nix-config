# @doc id=roles-music-production target=docs/roles.md
# Role: music production tools.
#
# DAW, synthesisers, plugin installers and audio interface tools. Include on
# hosts used for making music.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.music-production.includes = with den.aspects; [
    casks.focusrite-control-2
    casks.native-access
    casks.vcv-rack
    mas.logic-pro
  ];
}
