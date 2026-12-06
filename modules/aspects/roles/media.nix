# @doc id=roles-media target=docs/roles.md
# Role: media playback, download and recording tools.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.media.includes = with den.aspects; [
    asciinema
    casks.iina
    mpv
    personal-scripts
    yt-dlp
  ];
}
