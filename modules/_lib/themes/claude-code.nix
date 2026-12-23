# Claude Code custom theme (`<config dir>/themes/<slug>.json`) from a theme:
# `theme: attrset`, written as JSON. Format and token names:
# https://code.claude.com/docs/en/terminal-config.md
#
# Roles follow mkutlak/claude-code-catppuccin (tools/gen.py): diff tokens are
# backgrounds, so they are tints of red and green over `bg`; shimmer tokens are
# the lighter half of a spinner gradient. Unset tokens fall back to the
# `<appearance>-ansi` preset, i.e. to the terminal colours.
theme:
let
  inherit (import ./hex.nix) blend;
  c = theme.colors;
  m = theme.muted;
  hex = v: "#${v}";
  dark = theme.appearance == "dark";
  shimmer = v: hex (blend 60 v (if dark then c.fg else c.bg));
  tint = percent: v: hex (blend percent v c.bg);
  withShimmer = name: v: {
    ${name} = hex v;
    "${name}Shimmer" = shimmer v;
  };
  rainbow = name: v: {
    "rainbow_${name}" = hex v;
    "rainbow_${name}_shimmer" = shimmer v;
  };
in
{
  name = theme.name;
  base = "${theme.appearance}-ansi";
  overrides = {
    # The mascot: orange like Claude Code's own; the ansi preset makes it pink.
    clawd_body = hex c.orange;
    text = hex c.fg;
    inverseText = hex c.bg;
    subtle = hex c.bg4;
    suggestion = hex c.blue;
    remember = hex c.blue;
    briefLabelClaude = hex c.orange;
    briefLabelYou = hex c.blue;
    success = hex c.green;
    error = hex c.red;
    merged = hex c.purple;
    planMode = hex c.aqua;
    bashBorder = hex m.purple;
    ide = hex c.blue;
    effortUltra = hex c.purple;
    skill = hex c.purple;
    claudeBlue_FOR_SYSTEM_SPINNER = hex c.blue;
    claudeBlueShimmer_FOR_SYSTEM_SPINNER = shimmer c.blue;
    background = hex c.aqua;
    chromeYellow = hex c.yellow;
    professionalBlue = hex c.blue;
    diffAdded = tint 22 c.green;
    diffAddedWord = tint 38 c.green;
    diffAddedDimmed = tint 12 c.green;
    diffRemoved = tint 22 c.red;
    diffRemovedWord = tint 38 c.red;
    diffRemovedDimmed = tint 12 c.red;
    userMessageBackground = hex c.bg1;
    userMessageBackgroundHover = hex c.bg2;
    bashMessageBackgroundColor = hex c.bg1;
    memoryBackgroundColor = hex c.bg1;
    composerSidebarBackground = hex c.bg1;
    # Distinct from the grey message backgrounds and their hover colour.
    selectionBg = tint 45 c.blue;
    rate_limit_fill = hex c.blue;
    rate_limit_empty = hex c.bg2;
    red_FOR_SUBAGENTS_ONLY = hex c.red;
    blue_FOR_SUBAGENTS_ONLY = hex c.blue;
    green_FOR_SUBAGENTS_ONLY = hex c.green;
    yellow_FOR_SUBAGENTS_ONLY = hex c.yellow;
    purple_FOR_SUBAGENTS_ONLY = hex c.purple;
    orange_FOR_SUBAGENTS_ONLY = hex c.orange;
    pink_FOR_SUBAGENTS_ONLY = hex m.purple;
    cyan_FOR_SUBAGENTS_ONLY = hex c.aqua;
  }
  // withShimmer "inactive" c.gray
  // withShimmer "permission" c.blue
  // withShimmer "claude" c.orange
  // withShimmer "warning" c.yellow
  // withShimmer "promptBorder" c.bg4
  // withShimmer "autoAccept" c.purple
  // withShimmer "fastMode" c.orange
  // rainbow "red" c.red
  // rainbow "orange" c.orange
  // rainbow "yellow" c.yellow
  // rainbow "green" c.green
  // rainbow "blue" c.aqua
  // rainbow "indigo" c.blue
  // rainbow "violet" c.purple;
}
