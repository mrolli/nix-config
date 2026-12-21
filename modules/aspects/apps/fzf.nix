# Fuzzy-finder integration (keybindings + completion), replacing the old
# `source <(fzf --zsh)` call; zsh integration is wired automatically when
# programs.zsh.enable is also true.
# https://nix-community.github.io/home-manager/options/home-manager/programs/fzf.html
#
# Colours follow `theme.name` and go into FZF_DEFAULT_OPTS; fzf-tab reads
# them too (`use-fzf-default-opts`, apps/zsh.nix). The background stays the
# terminal's.
{ ... }:
{
  den.aspects.fzf.homeManager =
    { config, ... }:
    let
      # Theme colours are bare hex; fzf wants `#rrggbb`.
      c = builtins.mapAttrs (_: v: "#${v}") config.theme.current.colors;
    in
    {
      programs.fzf = {
        enable = true;
        colors = {
          fg = c.fg;
          "fg+" = c.fg0;
          "bg+" = c.selection_bg;
          hl = c.accent;
          "hl+" = c.accent;
          query = c.fg;
          prompt = c.accent2;
          pointer = c.accent;
          marker = c.green;
          spinner = c.accent2;
          info = c.fg_dim;
          header = c.gray;
          border = c.bg3;
          label = c.fg2;
          gutter = "-1";
        };
      };
    };
}
