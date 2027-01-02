# @doc id=roles-mediaserver target=docs/roles.md
# Role: media server.
#
# Usenet download and media serving stack (Plex, SABnzbd, Prowlarr, Radarr,
# Sonarr, Recyclarr) run as launchd agents of the auto-login user. Include on
# hosts that act as media servers. Each app is a nested aspect
# `mediaserver.<app>` in `modules/aspects/apps/mediaserver/`, built on the
# shared scaffold in `_lib.nix`; see [Media server](mediaserver.md).
# @enddoc
{ den, ... }:
{
  den.aspects.roles.mediaserver.includes = with den.aspects; [
    # mediaserver.plex
    # mediaserver.sabnzbd
    # mediaserver.prowlarr
    # mediaserver.radarr
    # mediaserver.sonarr
    # mediaserver.recyclarr
  ];
}
