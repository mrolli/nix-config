# @doc id=roles-mediaserver target=docs/roles.md
# Role: medial server
#
# Server-side applications for serving media like movies, series,
# videos, .. Include on hosts that act as media servers.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.mediaserver.includes = with den.aspects; [
    # sabnzbd
    # prowlarr
    # radarr
    # sonarr
  ];
}
