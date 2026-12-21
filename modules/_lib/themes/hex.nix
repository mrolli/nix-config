# Hex colour helpers for the theme files; colours are "rrggbb" without '#'.
let
  digits = [
    "0"
    "1"
    "2"
    "3"
    "4"
    "5"
    "6"
    "7"
    "8"
    "9"
    "a"
    "b"
    "c"
    "d"
    "e"
    "f"
  ];
  digitValue = builtins.listToAttrs (
    builtins.genList (i: {
      name = builtins.elemAt digits i;
      value = i;
    }) 16
  );
  byteAt =
    hex: i:
    16 * digitValue.${builtins.substring i 1 hex} + digitValue.${builtins.substring (i + 1) 1 hex};
  toByte = n: builtins.elemAt digits (n / 16) + builtins.elemAt digits (n - 16 * (n / 16));
  perChannel =
    f:
    builtins.concatStringsSep "" (
      map f [
        0
        2
        4
      ]
    );
in
{
  # Halfway between two colours per channel, rounded down.
  mid = a: b: perChannel (i: toByte ((byteAt a i + byteAt b i) / 2));

  # Decimal channels "r;g;b", as in a truecolor escape (`\e[38;2;r;g;bm`).
  rgb =
    hex:
    builtins.concatStringsSep ";" (
      map (i: toString (byteAt hex i)) [
        0
        2
        4
      ]
    );

  # `fg` at `percent` opacity over `bg`, rounded to nearest.
  blend =
    percent: fg: bg:
    perChannel (i: toByte ((byteAt fg i * percent + byteAt bg i * (100 - percent) + 50) / 100));
}
