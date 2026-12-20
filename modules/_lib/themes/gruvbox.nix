# Gruvbox by morhetz, copied from colors/gruvbox.vim (hex without '#').
# https://github.com/morhetz/gruvbox/blob/master/colors/gruvbox.vim
let
  # `s:gb`: the absolute colours.
  gb = {
    dark0_hard = "1d2021";
    dark0 = "282828";
    dark0_soft = "32302f";
    dark1 = "3c3836";
    dark2 = "504945";
    dark3 = "665c54";
    dark4 = "7c6f64";
    dark4_256 = "7c6f64";

    gray_245 = "928374";
    gray_244 = "928374";

    light0_hard = "f9f5d7";
    light0 = "fbf1c7";
    light0_soft = "f2e5bc";
    light1 = "ebdbb2";
    light2 = "d5c4a1";
    light3 = "bdae93";
    light4 = "a89984";
    light4_256 = "a89984";

    bright_red = "fb4934";
    bright_green = "b8bb26";
    bright_yellow = "fabd2f";
    bright_blue = "83a598";
    bright_purple = "d3869b";
    bright_aqua = "8ec07c";
    bright_orange = "fe8019";

    neutral_red = "cc241d";
    neutral_green = "98971a";
    neutral_yellow = "d79921";
    neutral_blue = "458588";
    neutral_purple = "b16286";
    neutral_aqua = "689d6a";
    neutral_orange = "d65d0e";

    faded_red = "9d0006";
    faded_green = "79740e";
    faded_yellow = "b57614";
    faded_blue = "076678";
    faded_purple = "8f3f71";
    faded_aqua = "427b58";
    faded_orange = "af3a03";
  };

  # "Setup Colors": the relative colours for `background` and contrast.
  relative =
    { appearance, contrast }:
    if appearance == "dark" then
      {
        bg0 =
          {
            hard = gb.dark0_hard;
            medium = gb.dark0;
            soft = gb.dark0_soft;
          }
          .${contrast};
        bg1 = gb.dark1;
        bg2 = gb.dark2;
        bg3 = gb.dark3;
        bg4 = gb.dark4;
        gray = gb.gray_245;
        fg0 = gb.light0;
        fg1 = gb.light1;
        fg2 = gb.light2;
        fg3 = gb.light3;
        fg4 = gb.light4;
        red = gb.bright_red;
        green = gb.bright_green;
        yellow = gb.bright_yellow;
        blue = gb.bright_blue;
        purple = gb.bright_purple;
        aqua = gb.bright_aqua;
        orange = gb.bright_orange;
      }
    else
      {
        bg0 =
          {
            hard = gb.light0_hard;
            medium = gb.light0;
            soft = gb.light0_soft;
          }
          .${contrast};
        bg1 = gb.light1;
        bg2 = gb.light2;
        bg3 = gb.light3;
        bg4 = gb.light4;
        gray = gb.gray_244;
        fg0 = gb.dark0;
        fg1 = gb.dark1;
        fg2 = gb.dark2;
        fg3 = gb.dark3;
        fg4 = gb.dark4;
        red = gb.faded_red;
        green = gb.faded_green;
        yellow = gb.faded_yellow;
        blue = gb.faded_blue;
        purple = gb.faded_purple;
        aqua = gb.faded_aqua;
        orange = gb.faded_orange;
      };

  theme =
    { appearance, contrast }:
    let
      r = relative { inherit appearance contrast; };
    in
    {
      name = "gruvbox-${appearance}-${contrast}";
      family = "gruvbox";
      inherit appearance;
      variant = { inherit contrast; };
      source = "https://github.com/morhetz/gruvbox";

      # Absolute `s:gb` keys plus the relative `s:` names of this variant.
      palette = gb // r;

      # `g:terminal_color_0` .. `_15`.
      ansi = [
        r.bg0
        gb.neutral_red
        gb.neutral_green
        gb.neutral_yellow
        gb.neutral_blue
        gb.neutral_purple
        gb.neutral_aqua
        r.fg4
        r.gray
        r.red
        r.green
        r.yellow
        r.blue
        r.purple
        r.aqua
        r.fg1
      ];

      # Muted accents: the neutral set, terminal colours 1-6 plus orange.
      muted = {
        red = gb.neutral_red;
        green = gb.neutral_green;
        yellow = gb.neutral_yellow;
        blue = gb.neutral_blue;
        purple = gb.neutral_purple;
        aqua = gb.neutral_aqua;
        orange = gb.neutral_orange;
      };

      colors = {
        bg = r.bg0;
        inherit (r)
          bg1
          bg2
          bg3
          gray
          red
          green
          yellow
          blue
          purple
          aqua
          orange
          ;
        fg0 = r.fg0;
        fg = r.fg1;
        fg2 = r.fg2;
        fg3 = r.fg3;
        fg_dim = r.fg4;
        bg4 = r.bg4;
        # `Visual` uses bg3.
        selection_bg = r.bg3;
        # Status bar and tab accents (WezTerm).
        accent = gb.neutral_yellow;
        accent2 = r.orange;
      };
    };

  cartesian =
    f: xs: ys:
    builtins.concatMap (x: map (y: f x y) ys) xs;
  appearances = [
    "dark"
    "light"
  ];
  contrasts = [
    "hard"
    "medium"
    "soft"
  ];
in
{
  themes = cartesian (
    appearance: contrast: theme { inherit appearance contrast; }
  ) appearances contrasts;
  # Upstream default contrast: medium.
  aliases = {
    gruvbox-dark = "gruvbox-dark-medium";
    gruvbox-light = "gruvbox-light-medium";
  };
}
