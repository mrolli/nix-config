# All colour themes by name: `(import ./modules/_lib/themes).<name>`.
# Each theme is validated here, so a broken one fails evaluation.
# See docs/themes.md for names and structure.
let
  # Each family file returns `{ themes = [ … ]; aliases = { … }; }`.
  families = map import [
    ./gruvbox.nix
    ./gruvbox-material.nix
    ./catppuccin.nix
    ./tokyonight.nix
  ];

  themeList = builtins.concatMap (f: f.themes) families;

  requiredKeys = [
    "name"
    "family"
    "appearance"
    "variant"
    "source"
    "palette"
    "ansi"
    "muted"
    "colors"
  ];
  colorKeys = [
    "bg"
    "bg1"
    "bg2"
    "bg3"
    "bg4"
    "fg0"
    "fg"
    "fg2"
    "fg3"
    "fg_dim"
    "gray"
    "red"
    "green"
    "yellow"
    "blue"
    "purple"
    "aqua"
    "orange"
    "selection_bg"
    "accent"
    "accent2"
  ];

  mutedKeys = [
    "red"
    "green"
    "yellow"
    "blue"
    "purple"
    "aqua"
    "orange"
  ];

  isHex = v: builtins.isString v && builtins.match "[0-9a-f]{6}" v != null;
  fail = theme: msg: throw "theme ${theme.name or "<unnamed>"}: ${msg}";

  validate =
    theme:
    let
      missing = builtins.filter (k: !(theme ? ${k})) requiredKeys;
      missingColors = builtins.filter (k: !(theme.colors ? ${k})) colorKeys;
      badColors = builtins.filter (k: !(isHex theme.colors.${k})) colorKeys;
      badMuted = builtins.filter (k: !(theme.muted ? ${k} && isHex theme.muted.${k})) mutedKeys;
      badPalette = builtins.filter (k: !(isHex theme.palette.${k})) (builtins.attrNames theme.palette);
    in
    if missing != [ ] then
      fail theme "missing keys ${toString missing}"
    else if missingColors != [ ] then
      fail theme "missing colors ${toString missingColors}"
    else if badColors != [ ] then
      fail theme "colors not hex: ${toString badColors}"
    else if badMuted != [ ] then
      fail theme "muted missing or not hex: ${toString badMuted}"
    else if badPalette != [ ] then
      fail theme "palette not hex: ${toString badPalette}"
    else if builtins.length theme.ansi != 16 then
      fail theme "ansi needs 16 entries"
    else if !(builtins.all isHex theme.ansi) then
      fail theme "ansi not hex"
    else
      theme;

  themes = builtins.listToAttrs (
    map (theme: {
      inherit (theme) name;
      value = validate theme;
    }) themeList
  );

  aliases = builtins.foldl' (acc: f: acc // f.aliases) { } families;
in
assert builtins.length themeList == builtins.length (builtins.attrNames themes);
themes // builtins.mapAttrs (_: target: themes.${target}) aliases
