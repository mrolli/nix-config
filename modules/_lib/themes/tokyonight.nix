# Tokyo Night by folke, copied from the generated extras/lua/tokyonight_<style>.lua
# (the resolved `colors` table) at https://github.com/folke/tokyonight.nvim
# (commit 590951094a8f0b422b17c45788500fd719de86aa); hex without '#'.
# Upstream computes `day` from `night`; the extras hold the resolved values.
let
  inherit (import ./hex.nix) mid;

  # Flat hex colours of `colors`, per style (`diff`, `git`, `rainbow`,
  # `terminal` and `none` left out).
  palettes = {
    night = {
      bg = "1a1b26";
      bg_dark = "16161e";
      bg_dark1 = "0c0e14";
      bg_float = "16161e";
      bg_highlight = "292e42";
      bg_popup = "16161e";
      bg_search = "3d59a1";
      bg_sidebar = "16161e";
      bg_statusline = "16161e";
      bg_visual = "283457";
      black = "15161e";
      blue = "7aa2f7";
      blue0 = "3d59a1";
      blue1 = "2ac3de";
      blue2 = "0db9d7";
      blue5 = "89ddff";
      blue6 = "b4f9f8";
      blue7 = "394b70";
      border = "15161e";
      border_highlight = "27a1b9";
      comment = "565f89";
      cyan = "7dcfff";
      dark3 = "545c7e";
      dark5 = "737aa2";
      error = "db4b4b";
      fg = "c0caf5";
      fg_dark = "a9b1d6";
      fg_float = "c0caf5";
      fg_gutter = "3b4261";
      fg_sidebar = "a9b1d6";
      green = "9ece6a";
      green1 = "73daca";
      green2 = "41a6b5";
      hint = "1abc9c";
      info = "0db9d7";
      magenta = "bb9af7";
      magenta2 = "ff007c";
      orange = "ff9e64";
      purple = "9d7cd8";
      red = "f7768e";
      red1 = "db4b4b";
      teal = "1abc9c";
      terminal_black = "414868";
      todo = "7aa2f7";
      warning = "e0af68";
      yellow = "e0af68";
    };
    storm = {
      bg = "24283b";
      bg_dark = "1f2335";
      bg_dark1 = "1b1e2d";
      bg_float = "1f2335";
      bg_highlight = "292e42";
      bg_popup = "1f2335";
      bg_search = "3d59a1";
      bg_sidebar = "1f2335";
      bg_statusline = "1f2335";
      bg_visual = "2e3c64";
      black = "1d202f";
      blue = "7aa2f7";
      blue0 = "3d59a1";
      blue1 = "2ac3de";
      blue2 = "0db9d7";
      blue5 = "89ddff";
      blue6 = "b4f9f8";
      blue7 = "394b70";
      border = "1d202f";
      border_highlight = "29a4bd";
      comment = "565f89";
      cyan = "7dcfff";
      dark3 = "545c7e";
      dark5 = "737aa2";
      error = "db4b4b";
      fg = "c0caf5";
      fg_dark = "a9b1d6";
      fg_float = "c0caf5";
      fg_gutter = "3b4261";
      fg_sidebar = "a9b1d6";
      green = "9ece6a";
      green1 = "73daca";
      green2 = "41a6b5";
      hint = "1abc9c";
      info = "0db9d7";
      magenta = "bb9af7";
      magenta2 = "ff007c";
      orange = "ff9e64";
      purple = "9d7cd8";
      red = "f7768e";
      red1 = "db4b4b";
      teal = "1abc9c";
      terminal_black = "414868";
      todo = "7aa2f7";
      warning = "e0af68";
      yellow = "e0af68";
    };
    moon = {
      bg = "222436";
      bg_dark = "1e2030";
      bg_dark1 = "191b29";
      bg_float = "1e2030";
      bg_highlight = "2f334d";
      bg_popup = "1e2030";
      bg_search = "3e68d7";
      bg_sidebar = "1e2030";
      bg_statusline = "1e2030";
      bg_visual = "2d3f76";
      black = "1b1d2b";
      blue = "82aaff";
      blue0 = "3e68d7";
      blue1 = "65bcff";
      blue2 = "0db9d7";
      blue5 = "89ddff";
      blue6 = "b4f9f8";
      blue7 = "394b70";
      border = "1b1d2b";
      border_highlight = "589ed7";
      comment = "636da6";
      cyan = "86e1fc";
      dark3 = "545c7e";
      dark5 = "737aa2";
      error = "c53b53";
      fg = "c8d3f5";
      fg_dark = "828bb8";
      fg_float = "c8d3f5";
      fg_gutter = "3b4261";
      fg_sidebar = "828bb8";
      green = "c3e88d";
      green1 = "4fd6be";
      green2 = "41a6b5";
      hint = "4fd6be";
      info = "0db9d7";
      magenta = "c099ff";
      magenta2 = "ff007c";
      orange = "ff966c";
      purple = "fca7ea";
      red = "ff757f";
      red1 = "c53b53";
      teal = "4fd6be";
      terminal_black = "444a73";
      todo = "82aaff";
      warning = "ffc777";
      yellow = "ffc777";
    };
    day = {
      bg = "e1e2e7";
      bg_dark = "d0d5e3";
      bg_dark1 = "c1c9df";
      bg_float = "d0d5e3";
      bg_highlight = "c4c8da";
      bg_popup = "d0d5e3";
      bg_search = "7890dd";
      bg_sidebar = "d0d5e3";
      bg_statusline = "d0d5e3";
      bg_visual = "b7c1e3";
      black = "b4b5b9";
      blue = "2e7de9";
      blue0 = "7890dd";
      blue1 = "188092";
      blue2 = "07879d";
      blue5 = "006a83";
      blue6 = "2e5857";
      blue7 = "92a6d5";
      border = "b4b5b9";
      border_highlight = "4094a3";
      comment = "848cb5";
      cyan = "007197";
      dark3 = "8990b3";
      dark5 = "68709a";
      error = "c64343";
      fg = "3760bf";
      fg_dark = "6172b0";
      fg_float = "3760bf";
      fg_gutter = "a8aecb";
      fg_sidebar = "6172b0";
      green = "587539";
      green1 = "387068";
      green2 = "38919f";
      hint = "118c74";
      info = "07879d";
      magenta = "9854f1";
      magenta2 = "d20065";
      orange = "b15c00";
      purple = "7847bd";
      red = "f52a65";
      red1 = "c64343";
      teal = "118c74";
      terminal_black = "a1a6c5";
      todo = "2e7de9";
      warning = "8c6c3e";
      yellow = "8c6c3e";
    };
  };

  # `colors.terminal`, per style: normal 0-7, then bright 8-15.
  ansiColors = {
    night = [
      "15161e" # black
      "f7768e" # red
      "9ece6a" # green
      "e0af68" # yellow
      "7aa2f7" # blue
      "bb9af7" # magenta
      "7dcfff" # cyan
      "a9b1d6" # white
      "414868" # black_bright
      "ff899d" # red_bright
      "9fe044" # green_bright
      "faba4a" # yellow_bright
      "8db0ff" # blue_bright
      "c7a9ff" # magenta_bright
      "a4daff" # cyan_bright
      "c0caf5" # white_bright
    ];
    storm = [
      "1d202f" # black
      "f7768e" # red
      "9ece6a" # green
      "e0af68" # yellow
      "7aa2f7" # blue
      "bb9af7" # magenta
      "7dcfff" # cyan
      "a9b1d6" # white
      "414868" # black_bright
      "ff899d" # red_bright
      "9fe044" # green_bright
      "faba4a" # yellow_bright
      "8db0ff" # blue_bright
      "c7a9ff" # magenta_bright
      "a4daff" # cyan_bright
      "c0caf5" # white_bright
    ];
    moon = [
      "1b1d2b" # black
      "ff757f" # red
      "c3e88d" # green
      "ffc777" # yellow
      "82aaff" # blue
      "c099ff" # magenta
      "86e1fc" # cyan
      "828bb8" # white
      "444a73" # black_bright
      "ff8d94" # red_bright
      "c7fb6d" # green_bright
      "ffd8ab" # yellow_bright
      "9ab8ff" # blue_bright
      "caabff" # magenta_bright
      "b2ebff" # cyan_bright
      "c8d3f5" # white_bright
    ];
    day = [
      "b4b5b9" # black
      "f52a65" # red
      "587539" # green
      "8c6c3e" # yellow
      "2e7de9" # blue
      "9854f1" # magenta
      "007197" # cyan
      "6172b0" # white
      "a1a6c5" # black_bright
      "ff4774" # red_bright
      "5c8524" # green_bright
      "a27629" # yellow_bright
      "358aff" # blue_bright
      "a463ff" # magenta_bright
      "007ea8" # cyan_bright
      "3760bf" # white_bright
    ];
  };

  # `muted` accent names (ours) and their Tokyo Night colours.
  accents = {
    red = "red";
    green = "green";
    yellow = "yellow";
    blue = "blue";
    purple = "magenta";
    aqua = "cyan";
    orange = "orange";
  };

  # Upstream bat themes, extras/sublime (Apache-2.0); fetched by the bat aspect.
  tmthemeHashes = {
    night = "sha256-lVwUoWsEkXQo/6i1Z+LTdg+HLxBEoa0VeFcAEnTc7s0=";
    storm = "sha256-mFzh62y1oqO/Vr9hJN6RZfrnsBnJb8TZI+93XG0UiB4=";
    moon = "sha256-mi+G7OEp85EwbzAnaF5Vf1zeglyj28rwNlpHxvHQbRc=";
    day = "sha256-9hl3aBgGMbkcj4YPbsTuYSDDZ/3aIVXiYMuLCHUnoH4=";
  };

  theme =
    style:
    let
      p = palettes.${style};
    in
    {
      name = "tokyonight-${style}";
      family = "tokyonight";
      appearance = if style == "day" then "light" else "dark";
      variant = { inherit style; };
      source = "https://github.com/folke/tokyonight.nvim";

      palette = p;
      ansi = ansiColors.${style};

      tmtheme = {
        name = "tokyonight-${style}.tmTheme";
        url = "https://raw.githubusercontent.com/folke/tokyonight.nvim/590951094a8f0b422b17c45788500fd719de86aa/extras/sublime/tokyonight_${style}.tmTheme";
        hash = tmthemeHashes.${style};
      };

      # Not upstream: derived like morhetz's neutral set, halfway between the
      # `night` and `day` accents; the same for every style.
      muted = builtins.mapAttrs (_: c: mid palettes.night.${c} palettes.day.${c}) accents;

      colors = {
        bg = p.bg;
        bg1 = p.bg_highlight;
        bg2 = p.fg_gutter;
        bg3 = p.terminal_black;
        bg4 = p.dark3;
        fg0 = p.fg;
        fg = p.fg;
        fg2 = p.fg_dark;
        # Not upstream: halfway between fg_dark and dark5.
        fg3 = mid p.fg_dark p.dark5;
        fg_dim = p.dark5;
        gray = p.comment;
        inherit (p)
          red
          green
          yellow
          blue
          orange
          ;
        # The ANSI magenta and cyan.
        purple = p.magenta;
        aqua = p.cyan;
        selection_bg = p.bg_visual;
        # Status bar and tab accents (WezTerm).
        # Upstream's WezTerm theme uses blue for the active tab.
        accent = p.blue;
        accent2 = p.magenta;
      };
    };
in
{
  themes = map theme [
    "night"
    "storm"
    "moon"
    "day"
  ];
  aliases = { };
}
