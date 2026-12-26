# Install and configure yt-dlp
# https://nix-community.github.io/home-manager/options/home-manager/programs/yt-dlp.html
# https://github.com/yt-dlp/yt-dlp#configuration
#
# Download defaults for ~/.config/yt-dlp/config. mpv's ytdl hook reads this
# config too, but always passes its own `--format`, so the format here only
# applies to downloads. Script-specific arguments (tytplay, playtube) stay in
# the scripts.
{ ... }:
{
  den.aspects.yt-dlp.homeManager = {
    programs.yt-dlp = {
      enable = true;
      settings = {
        # Always save to ~/Downloads, whatever the cwd; the id keeps names
        # unique. Values are written unquoted and parsed shell-style, so
        # quote any with spaces.
        paths = "~/Downloads";
        output = ''"%(filetitle)s-%(id)s.%(ext)s"'';
        # Filename-only copy of the title (the embedded title tag keeps its
        # text); runs of space, _ and - become one dot. HM writes keys
        # sorted, so parse-metadata runs before replace-in-metadata.
        parse-metadata = ''"title:%(filetitle)s"'';
        replace-in-metadata = ''filetitle "[ _-]+" "."'';
        # Best video up to 1080p plus best audio, else the best single file.
        format = ''"bv*[height<=1080]+ba/b"'';
        # Tags, cover art and chapter marks in the file.
        embed-metadata = true;
        embed-thumbnail = true;
        embed-chapters = true;
        # Mark sponsor segments as chapters.
        sponsorblock-mark = "all";
        # File date is the download date, not the upload date.
        mtime = false;
        # Faster HLS/DASH downloads.
        concurrent-fragments = 4;
      };
    };
  };
}
