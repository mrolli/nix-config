# Gruvbox Material by sainnhe, copied from autoload/gruvbox_material.vim
# (`gruvbox_material#get_palette`) and colors/gruvbox-material.vim (terminal
# colours); hex without '#'.
# https://github.com/sainnhe/gruvbox-material
let
  # `palette1`: background, by contrast ("background" upstream) and appearance.
  palette1 = {
    hard = {
      dark = {
        bg_dim = "141617";
        bg0 = "1d2021";
        bg1 = "282828";
        bg2 = "282828";
        bg3 = "3c3836";
        bg4 = "3c3836";
        bg5 = "504945";
        bg_statusline1 = "282828";
        bg_statusline2 = "32302f";
        bg_statusline3 = "504945";
        bg_visual_red = "442e2d";
        bg_visual_yellow = "473c29";
        bg_visual_green = "333e34";
        bg_visual_blue = "2e3b3b";
        bg_visual_purple = "3c333b";
        bg_diff_red = "3c1f1e";
        bg_diff_green = "32361a";
        bg_diff_blue = "0d3138";
        bg_current_word = "32302f";
      };
      light = {
        bg_dim = "f3eac7";
        bg0 = "f9f5d7";
        bg1 = "f5edca";
        bg2 = "f3eac7";
        bg3 = "f2e5bc";
        bg4 = "eee0b7";
        bg5 = "ebdbb2";
        bg_statusline1 = "f5edca";
        bg_statusline2 = "f3eac7";
        bg_statusline3 = "eee0b7";
        bg_visual_red = "f0ddc3";
        bg_visual_yellow = "f9eabf";
        bg_visual_green = "dde5c2";
        bg_visual_blue = "d9e1cc";
        bg_visual_purple = "eee2d1";
        bg_diff_red = "f8e4c9";
        bg_diff_green = "e4edc8";
        bg_diff_blue = "e0e9d3";
        bg_current_word = "f3eac7";
      };
    };
    medium = {
      dark = {
        bg_dim = "1b1b1b";
        bg0 = "282828";
        bg1 = "32302f";
        bg2 = "32302f";
        bg3 = "45403d";
        bg4 = "45403d";
        bg5 = "5a524c";
        bg_statusline1 = "32302f";
        bg_statusline2 = "3a3735";
        bg_statusline3 = "504945";
        bg_visual_red = "4c3432";
        bg_visual_yellow = "4f422e";
        bg_visual_green = "3b4439";
        bg_visual_blue = "374141";
        bg_visual_purple = "443840";
        bg_diff_red = "402120";
        bg_diff_green = "34381b";
        bg_diff_blue = "0e363e";
        bg_current_word = "3c3836";
      };
      light = {
        bg_dim = "f2e5bc";
        bg0 = "fbf1c7";
        bg1 = "f4e8be";
        bg2 = "f2e5bc";
        bg3 = "eee0b7";
        bg4 = "e5d5ad";
        bg5 = "ddccab";
        bg_statusline1 = "f2e5bc";
        bg_statusline2 = "f2e5bc";
        bg_statusline3 = "e5d5ad";
        bg_visual_red = "f1d9b5";
        bg_visual_yellow = "fae7b3";
        bg_visual_green = "dee2b6";
        bg_visual_blue = "dadec0";
        bg_visual_purple = "efdec3";
        bg_diff_red = "f9e0bb";
        bg_diff_green = "e6eabc";
        bg_diff_blue = "e2e6c7";
        bg_current_word = "f2e5bc";
      };
    };
    soft = {
      dark = {
        bg_dim = "252423";
        bg0 = "32302f";
        bg1 = "3c3836";
        bg2 = "3c3836";
        bg3 = "504945";
        bg4 = "504945";
        bg5 = "665c54";
        bg_statusline1 = "3c3836";
        bg_statusline2 = "46413e";
        bg_statusline3 = "5b534d";
        bg_visual_red = "543937";
        bg_visual_yellow = "574833";
        bg_visual_green = "424a3e";
        bg_visual_blue = "404946";
        bg_visual_purple = "4b3e45";
        bg_diff_red = "472322";
        bg_diff_green = "3d4220";
        bg_diff_blue = "0f3a42";
        bg_current_word = "45403d";
      };
      light = {
        bg_dim = "ebdbb2";
        bg0 = "f2e5bc";
        bg1 = "eddeb5";
        bg2 = "ebdbb2";
        bg3 = "e6d5ae";
        bg4 = "dac9a5";
        bg5 = "d5c4a1";
        bg_statusline1 = "ebdbb2";
        bg_statusline2 = "ebdbb2";
        bg_statusline3 = "dac9a5";
        bg_visual_red = "efd2b3";
        bg_visual_yellow = "f3deaa";
        bg_visual_green = "d7d9ae";
        bg_visual_blue = "d3d5b8";
        bg_visual_purple = "e8d4ba";
        bg_diff_red = "f7d9b9";
        bg_diff_green = "dfe1b4";
        bg_diff_blue = "dbddbf";
        bg_current_word = "ebdbb2";
      };
    };
  };

  # `palette2`: foreground, by palette ("foreground" upstream) and appearance.
  palette2 = {
    material = {
      dark = {
        fg0 = "d4be98";
        fg1 = "ddc7a1";
        red = "ea6962";
        orange = "e78a4e";
        yellow = "d8a657";
        green = "a9b665";
        aqua = "89b482";
        blue = "7daea3";
        purple = "d3869b";
        bg_red = "ea6962";
        bg_green = "a9b665";
        bg_yellow = "d8a657";
      };
      light = {
        fg0 = "654735";
        fg1 = "4f3829";
        red = "c14a4a";
        orange = "c35e0a";
        yellow = "b47109";
        green = "6c782e";
        aqua = "4c7a5d";
        blue = "45707a";
        purple = "945e80";
        bg_red = "ae5858";
        bg_green = "6f8352";
        bg_yellow = "a96b2c";
      };
    };
    mix = {
      dark = {
        fg0 = "e2cca9";
        fg1 = "e2cca9";
        red = "f2594b";
        orange = "f28534";
        yellow = "e9b143";
        green = "b0b846";
        aqua = "8bba7f";
        blue = "80aa9e";
        purple = "d3869b";
        bg_red = "db4740";
        bg_green = "b0b846";
        bg_yellow = "e9b143";
      };
      light = {
        fg0 = "514036";
        fg1 = "514036";
        red = "af2528";
        orange = "b94c07";
        yellow = "b4730e";
        green = "72761e";
        aqua = "477a5b";
        blue = "266b79";
        purple = "924f79";
        bg_red = "ae5858";
        bg_green = "6f8352";
        bg_yellow = "a96b2c";
      };
    };
    original = {
      dark = {
        fg0 = "ebdbb2";
        fg1 = "ebdbb2";
        red = "fb4934";
        orange = "fe8019";
        yellow = "fabd2f";
        green = "b8bb26";
        aqua = "8ec07c";
        blue = "83a598";
        purple = "d3869b";
        bg_red = "cc241d";
        bg_green = "b8bb26";
        bg_yellow = "fabd2f";
      };
      light = {
        fg0 = "3c3836";
        fg1 = "3c3836";
        red = "9d0006";
        orange = "af3a03";
        yellow = "b57614";
        green = "79740e";
        aqua = "427b58";
        blue = "076678";
        purple = "8f3f71";
        bg_red = "ae5858";
        bg_green = "6f8352";
        bg_yellow = "a96b2c";
      };
    };
  };

  # `palette3`: greys, by appearance.
  palette3 = {
    dark = {
      grey0 = "7c6f64";
      grey1 = "928374";
      grey2 = "a89984";
    };
    light = {
      grey0 = "a89984";
      grey1 = "928374";
      grey2 = "7c6f64";
    };
  };

  inherit (import ./hex.nix) mid;

  accents = [
    "red"
    "green"
    "yellow"
    "blue"
    "purple"
    "aqua"
    "orange"
  ];

  theme =
    {
      appearance,
      contrast,
      foreground,
    }:
    let
      p =
        palette1.${contrast}.${appearance}
        // palette2.${foreground}.${appearance}
        // palette3.${appearance};
      isDark = appearance == "dark";
      # `s:terminal` in colors/gruvbox-material.vim.
      black = if isDark then p.bg5 else p.fg0;
      white = if isDark then p.fg0 else p.bg5;
      normal = [
        black
        p.red
        p.green
        p.yellow
        p.blue
        p.purple
        p.aqua
        white
      ];
    in
    {
      # The default palette `material` carries no palette word.
      name =
        if foreground == "material" then
          "gruvbox-material-${appearance}-${contrast}"
        else
          "gruvbox-material-${foreground}-${appearance}-${contrast}";
      family = "gruvbox-material";
      inherit appearance;
      # sainnhe's option names: `foreground` palette, `background` contrast.
      variant = {
        inherit foreground;
        background = contrast;
      };
      source = "https://github.com/sainnhe/gruvbox-material";

      palette = p;

      # Upstream repeats the eight colours for the bright half.
      ansi = normal ++ normal;

      # Not upstream: derived like morhetz's neutral set, which is exactly
      # halfway between his dark and light accents. Same for dark and light;
      # for `original` it equals morhetz's neutral colours.
      muted = builtins.listToAttrs (
        map (k: {
          name = k;
          value = mid palette2.${foreground}.dark.${k} palette2.${foreground}.light.${k};
        }) accents
      );

      colors = {
        bg = p.bg0;
        bg1 = p.bg1;
        bg2 = p.bg3;
        bg3 = p.bg5;
        # Text scale like Gruvbox: fg0 strongest … fg_dim weakest.
        fg0 = p.fg1;
        fg = p.fg0;
        fg2 = p.fg0;
        # Not upstream: halfway between fg and fg_dim, as Gruvbox's fg3 is.
        fg3 = mid p.fg0 p.grey2;
        fg_dim = p.grey2;
        # Equals Gruvbox's bg4 in dark and light.
        bg4 = p.grey0;
        gray = p.grey1;
        inherit (p)
          red
          green
          yellow
          blue
          purple
          aqua
          orange
          ;
        # Default `Visual` uses bg3.
        selection_bg = p.bg3;
        # Status bar and tab accents (WezTerm).
        accent = mid palette2.${foreground}.dark.yellow palette2.${foreground}.light.yellow;
        accent2 = p.orange;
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
  foregrounds = [
    "material"
    "mix"
    "original"
  ];
in
{
  themes = builtins.concatMap (
    foreground:
    cartesian (
      appearance: contrast: theme { inherit appearance contrast foreground; }
    ) appearances contrasts
  ) foregrounds;
  # Upstream defaults: background medium, foreground material.
  aliases = {
    gruvbox-material-dark = "gruvbox-material-dark-medium";
    gruvbox-material-light = "gruvbox-material-light-medium";
  };
}
