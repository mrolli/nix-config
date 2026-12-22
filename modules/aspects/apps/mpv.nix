# Install and configure mpv
# https://nix-community.github.io/home-manager/options/home-manager/programs/mpv.html
# https://mpv.io/manual/
#
# Only highlights follow `theme.name` (the theme's accent): the selected
# entry in menus and console, and the OSC's progress bar and time. Text and
# backgrounds keep mpv's white and black, readable over any video.
{ ... }:
{
  den.aspects.mpv.homeManager =
    { config, pkgs, ... }:
    let
      accent = "#${config.theme.current.colors.accent}";
    in
    {
      home.packages = [ pkgs.mpv ];

      xdg.configFile."mpv/mpv.conf".text = ''
        # Don't allow new windows to be larger than the screen.
        autofit-larger=100%x100%
        autofit-smaller=1000x1000
        #ytdl-raw-options="cookies-from-browser=Safari"
        # Enable hardware decoding if available, =yes is implied.
        hwdec
        # Quoted: an unquoted '#' would start a comment.
        osd-selected-color="${accent}"

        # Used by `tytplay --video`. Without a second screen, mpv falls
        # back to the main one.
        [secondary-screen]
        screen=1

        [no-video]
        no-video
      '';

      xdg.configFile."mpv/script-opts/osc.conf".text = ''
        timecode_color=${accent}
      '';

      xdg.configFile."mpv/input.conf".text = ''
        Alt+3 set window-scale 3.0
        Alt+4 set window-scale 4.0
        Alt+5 set window-scale 5.0
      '';
    };
}
