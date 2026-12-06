# @doc id=roles-media target=docs/roles.md
# Role: media playback, download and recording tools.
#
# Players, downloaders and recorders for audio, video and terminal sessions,
# plus the scripts built on them. Include on hosts used for media.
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
