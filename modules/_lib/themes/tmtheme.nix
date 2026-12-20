# .tmTheme file (TextMate theme format, used by bat and delta) for a theme from
# ./default.nix: `(import ./tmtheme.nix) theme` returns the XML.
# Rules and colour keys come from ./tmtheme-rules.nix.
let
  source = import ./tmtheme-rules.nix;

  escape = builtins.replaceStrings [ "&" "<" ">" ] [ "&amp;" "&lt;" "&gt;" ];

  # "colors.red@80" -> "#fb493480".
  colour =
    theme: ref:
    let
      parts = builtins.match "([a-z]+)\\.([a-z0-9_]+)(@([0-9a-f]{2}))?" ref;
      group = builtins.elemAt parts 0;
      key = builtins.elemAt parts 1;
      alpha = builtins.elemAt parts 3;
    in
    if parts == null then
      throw "tmtheme: bad colour reference ${ref}"
    else
      "#${theme.${group}.${key}}${if alpha == null then "" else alpha}";

  isColour = v: builtins.match "(colors|muted)\\..*" v != null;

  dict =
    theme: attrs:
    "<dict>"
    + builtins.concatStringsSep "" (
      map (
        k:
        let
          v = attrs.${k};
        in
        "<key>${k}</key><string>${escape (if isColour v then colour theme v else v)}</string>"
      ) (builtins.attrNames attrs)
    )
    + "</dict>";

  rule =
    theme: r:
    "<dict>"
    + (if r ? name then "<key>name</key><string>${escape r.name}</string>" else "")
    + "<key>scope</key><string>${escape r.scope}</string>"
    + "<key>settings</key>${dict theme r.settings}"
    + "</dict>";
in
theme: ''
  <?xml version="1.0" encoding="UTF-8"?>
  <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
  <plist version="1.0">
  <dict>
  <key>name</key><string>${escape theme.name}</string>
  <key>settings</key>
  <array>
  <dict><key>settings</key>${dict theme source.settings}</dict>
  ${builtins.concatStringsSep "\n" (map (rule theme) source.rules)}
  </array>
  </dict>
  </plist>
''
