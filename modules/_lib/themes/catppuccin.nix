# Catppuccin by the Catppuccin org, copied from palette.json (version 1.8.0) at
# https://github.com/catppuccin/palette (commit 07d02aa110ef9eb7e7427afca5c73ba9cf7f8ebd);
# hex without '#'. Role mapping after the style guide:
# https://github.com/catppuccin/catppuccin/blob/main/docs/style-guide.md
let
  inherit (import ./hex.nix) mid blend;

  # `colors`, per flavor.
  palettes = {
    latte = {
      rosewater = "dc8a78";
      flamingo = "dd7878";
      pink = "ea76cb";
      mauve = "8839ef";
      red = "d20f39";
      maroon = "e64553";
      peach = "fe640b";
      yellow = "df8e1d";
      green = "40a02b";
      teal = "179299";
      sky = "04a5e5";
      sapphire = "209fb5";
      blue = "1e66f5";
      lavender = "7287fd";
      text = "4c4f69";
      subtext1 = "5c5f77";
      subtext0 = "6c6f85";
      overlay2 = "7c7f93";
      overlay1 = "8c8fa1";
      overlay0 = "9ca0b0";
      surface2 = "acb0be";
      surface1 = "bcc0cc";
      surface0 = "ccd0da";
      base = "eff1f5";
      mantle = "e6e9ef";
      crust = "dce0e8";
    };
    frappe = {
      rosewater = "f2d5cf";
      flamingo = "eebebe";
      pink = "f4b8e4";
      mauve = "ca9ee6";
      red = "e78284";
      maroon = "ea999c";
      peach = "ef9f76";
      yellow = "e5c890";
      green = "a6d189";
      teal = "81c8be";
      sky = "99d1db";
      sapphire = "85c1dc";
      blue = "8caaee";
      lavender = "babbf1";
      text = "c6d0f5";
      subtext1 = "b5bfe2";
      subtext0 = "a5adce";
      overlay2 = "949cbb";
      overlay1 = "838ba7";
      overlay0 = "737994";
      surface2 = "626880";
      surface1 = "51576d";
      surface0 = "414559";
      base = "303446";
      mantle = "292c3c";
      crust = "232634";
    };
    macchiato = {
      rosewater = "f4dbd6";
      flamingo = "f0c6c6";
      pink = "f5bde6";
      mauve = "c6a0f6";
      red = "ed8796";
      maroon = "ee99a0";
      peach = "f5a97f";
      yellow = "eed49f";
      green = "a6da95";
      teal = "8bd5ca";
      sky = "91d7e3";
      sapphire = "7dc4e4";
      blue = "8aadf4";
      lavender = "b7bdf8";
      text = "cad3f5";
      subtext1 = "b8c0e0";
      subtext0 = "a5adcb";
      overlay2 = "939ab7";
      overlay1 = "8087a2";
      overlay0 = "6e738d";
      surface2 = "5b6078";
      surface1 = "494d64";
      surface0 = "363a4f";
      base = "24273a";
      mantle = "1e2030";
      crust = "181926";
    };
    mocha = {
      rosewater = "f5e0dc";
      flamingo = "f2cdcd";
      pink = "f5c2e7";
      mauve = "cba6f7";
      red = "f38ba8";
      maroon = "eba0ac";
      peach = "fab387";
      yellow = "f9e2af";
      green = "a6e3a1";
      teal = "94e2d5";
      sky = "89dceb";
      sapphire = "74c7ec";
      blue = "89b4fa";
      lavender = "b4befe";
      text = "cdd6f4";
      subtext1 = "bac2de";
      subtext0 = "a6adc8";
      overlay2 = "9399b2";
      overlay1 = "7f849c";
      overlay0 = "6c7086";
      surface2 = "585b70";
      surface1 = "45475a";
      surface0 = "313244";
      base = "1e1e2e";
      mantle = "181825";
      crust = "11111b";
    };
  };

  # `ansiColors`, per flavor: normal 0-7, then bright 8-15.
  ansiColors = {
    latte = [
      "5c5f77" # Black
      "d20f39" # Red
      "40a02b" # Green
      "df8e1d" # Yellow
      "1e66f5" # Blue
      "ea76cb" # Magenta
      "179299" # Cyan
      "acb0be" # White
      "6c6f85" # Bright Black
      "de293e" # Bright Red
      "49af3d" # Bright Green
      "eea02d" # Bright Yellow
      "456eff" # Bright Blue
      "fe85d8" # Bright Magenta
      "2d9fa8" # Bright Cyan
      "bcc0cc" # Bright White
    ];
    frappe = [
      "51576d" # Black
      "e78284" # Red
      "a6d189" # Green
      "e5c890" # Yellow
      "8caaee" # Blue
      "f4b8e4" # Magenta
      "81c8be" # Cyan
      "a5adce" # White
      "626880" # Bright Black
      "e67172" # Bright Red
      "8ec772" # Bright Green
      "d9ba73" # Bright Yellow
      "7b9ef0" # Bright Blue
      "f2a4db" # Bright Magenta
      "5abfb5" # Bright Cyan
      "b5bfe2" # Bright White
    ];
    macchiato = [
      "494d64" # Black
      "ed8796" # Red
      "a6da95" # Green
      "eed49f" # Yellow
      "8aadf4" # Blue
      "f5bde6" # Magenta
      "8bd5ca" # Cyan
      "a5adcb" # White
      "5b6078" # Bright Black
      "ec7486" # Bright Red
      "8ccf7f" # Bright Green
      "e1c682" # Bright Yellow
      "78a1f6" # Bright Blue
      "f2a9dd" # Bright Magenta
      "63cbc0" # Bright Cyan
      "b8c0e0" # Bright White
    ];
    mocha = [
      "45475a" # Black
      "f38ba8" # Red
      "a6e3a1" # Green
      "f9e2af" # Yellow
      "89b4fa" # Blue
      "f5c2e7" # Magenta
      "94e2d5" # Cyan
      "a6adc8" # White
      "585b70" # Bright Black
      "f37799" # Bright Red
      "89d88b" # Bright Green
      "ebd391" # Bright Yellow
      "74a8fc" # Bright Blue
      "f2aede" # Bright Magenta
      "6bd7ca" # Bright Cyan
      "bac2de" # Bright White
    ];
  };

  # `muted` accent names (ours) and their Catppuccin colours.
  accents = {
    red = "red";
    green = "green";
    yellow = "yellow";
    blue = "blue";
    purple = "mauve";
    aqua = "teal";
    orange = "peach";
  };

  # Upstream bat themes, catppuccin/bat (MIT); fetched by the bat aspect.
  tmthemes = {
    latte = {
      file = "Latte";
      hash = "sha256-ot22W/z3MogC7kdw0eNO9Ak6IP1cMAvjE4yZ+KRe1cs=";
    };
    frappe = {
      file = "Frappe";
      hash = "sha256-NEbYo8+561Wbxlo4lOaujzV5Aw+sYTDE+W/1JPPieE8=";
    };
    macchiato = {
      file = "Macchiato";
      hash = "sha256-EQCQ9lW5cOVp2C+zeAwWF2m1m6I0wpDQA5wejEm7WgY=";
    };
    mocha = {
      file = "Mocha";
      hash = "sha256-OVVm8IzrMBuTa5HAd2kO+U9662UbEhVT8gHJnCvUqnc=";
    };
  };

  theme =
    flavor:
    let
      p = palettes.${flavor};
    in
    {
      name = "catppuccin-${flavor}";
      family = "catppuccin";
      appearance = if flavor == "latte" then "light" else "dark";
      variant = { inherit flavor; };
      source = "https://github.com/catppuccin/catppuccin";

      palette = p;
      ansi = ansiColors.${flavor};

      tmtheme = {
        name = "catppuccin-${flavor}.tmTheme";
        url = "https://raw.githubusercontent.com/catppuccin/bat/6810349b28055dce54076712fc05fc68da4b8ec0/themes/Catppuccin%20${tmthemes.${flavor}.file}.tmTheme";
        inherit (tmthemes.${flavor}) hash;
      };

      # Not upstream: derived like morhetz's neutral set, halfway between the
      # darkest flavor's (mocha) and the light flavor's (latte) accents; the
      # same for every flavor.
      muted = builtins.mapAttrs (_: c: mid palettes.mocha.${c} palettes.latte.${c}) accents;

      colors = {
        bg = p.base;
        bg1 = p.surface0;
        bg2 = p.surface1;
        bg3 = p.surface2;
        bg4 = p.overlay0;
        # Text scale: Catppuccin has no text brighter than `text`.
        fg0 = p.text;
        fg = p.text;
        fg2 = p.subtext1;
        fg3 = p.subtext0;
        # Style guide: overlay1 "subtle", overlay2 comments.
        fg_dim = p.overlay1;
        gray = p.overlay2;
        inherit (p)
          red
          green
          yellow
          blue
          ;
        purple = p.mauve;
        aqua = p.teal;
        orange = p.peach;
        # Style guide: overlay2 at 20-30% opacity; opaque at 25% over base.
        selection_bg = blend 25 p.overlay2 p.base;
        # Status bar and tab accents (WezTerm).
        accent = p.mauve;
        accent2 = p.blue;
      };
    };
in
{
  themes = map theme [
    "latte"
    "frappe"
    "macchiato"
    "mocha"
  ];
  aliases = { };
}
