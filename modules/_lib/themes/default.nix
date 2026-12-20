# All colour themes by name: `(import ./modules/_lib/themes).<name>`.
# Each theme is validated here, so a broken one fails evaluation.
# See docs/themes.md for names and structure.
let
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

  gruvbox = import ./gruvbox.nix;
  gruvboxMaterial = import ./gruvbox-material.nix;

  cartesian =
    f: xs: ys:
    builtins.concatMap (x: map (y: f x y) ys) xs;

  themeList =
    cartesian (appearance: contrast: gruvbox { inherit appearance contrast; }) appearances contrasts
    ++ builtins.concatMap (
      foreground:
      cartesian (
        appearance: contrast: gruvboxMaterial { inherit appearance contrast foreground; }
      ) appearances contrasts
    ) foregrounds;

  requiredKeys = [
    "name"
    "family"
    "appearance"
    "contrast"
    "foreground"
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

  # Upstream defaults: morhetz contrast `medium`; gruvbox-material
  # background `medium`, palette `material`.
  aliases = {
    gruvbox-dark = "gruvbox-dark-medium";
    gruvbox-light = "gruvbox-light-medium";
    gruvbox-material-dark = "gruvbox-material-dark-medium";
    gruvbox-material-light = "gruvbox-material-light-medium";
  };
in
assert builtins.length themeList == builtins.length (builtins.attrNames themes);
themes // builtins.mapAttrs (_: target: themes.${target}) aliases
