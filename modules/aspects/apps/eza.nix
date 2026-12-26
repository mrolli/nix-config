# @doc id=eza target=docs/apps/eza.md
# Install eza, a modern replacement for `ls`, with shell aliases and a theme.
#
# The aliases (`ls`, `la`, `lsd`, `ll`, `lt`, `tree`, `eza`) share one base
# command with icons, Git status and directories first. `tree` replaces
# `tree(1)` in interactive shells; `command tree` reaches the real one if it is
# installed. They run eza with
# `LS_COLORS` emptied, because eza lets `LS_COLORS` override the file-kind
# colours of its theme; the theme file thus controls all of eza's colours,
# while `LS_COLORS` only serves zsh completion.
#
# The theme `my-precious` uses the 16 ANSI colours, so it follows the
# terminal palette; its file kinds match `LS_COLORS`. It lives in
# `~/.config/eza/theme.yml`; `EZA_CONFIG_DIR` points eza there, as eza on
# macOS otherwise ignores `XDG_CONFIG_HOME`. See the
# [eza theme documentation] for all keys.
#
# [eza theme documentation]: <https://github.com/eza-community/eza#custom-themes>
# @enddoc
{ ... }:
{
  den.aspects.eza.homeManager =
    { config, pkgs, ... }:
    let
      # A theme only replaces the properties it names; eza's defaults make
      # some kinds bold (e.g. directories), so plain must say so.
      fg = foreground: {
        inherit foreground;
        is_bold = false;
      };
      bold = foreground: {
        inherit foreground;
        is_bold = true;
      };
      dim = foreground: {
        inherit foreground;
        is_dimmed = true;
      };

      myPrecious = {
        # Same as LS_COLORS in core/environment.nix, plus normal files
        filekinds = {
          normal = fg "White";
          directory = fg "Blue";
          symlink = fg "Purple";
          socket = fg "Green";
          pipe = fg "Yellow";
          executable = fg "Red";
          block_device = {
            foreground = "Blue";
            background = "Cyan";
          };
          char_device = {
            foreground = "Blue";
            background = "Yellow";
          };
        };
        perms = {
          user_read = bold "Yellow";
          user_write = bold "Red";
          user_execute_file = bold "Green";
          user_execute_other = bold "Green";
          group_read = fg "Yellow";
          group_write = fg "Red";
          group_execute = fg "Green";
          other_read = fg "Yellow";
          other_write = fg "Red";
          other_execute = fg "Green";
          special_user_file = fg "Purple";
          special_other = fg "Purple";
          attribute = {
            is_dimmed = true;
          };
        };
        size = {
          major = fg "Green";
          minor = fg "Green";
          number_byte = fg "Green";
          number_kilo = fg "Green";
          number_mega = fg "Green";
          number_giga = fg "Green";
          number_huge = fg "Green";
          unit_byte = dim "Green";
          unit_kilo = dim "Green";
          unit_mega = dim "Green";
          unit_giga = dim "Green";
          unit_huge = dim "Green";
        };
        users = {
          user_you = bold "Yellow";
          group_yours = bold "Yellow";
          user_root = fg "Red";
          group_root = fg "Red";
          user_other = fg "Cyan";
          group_other = fg "Cyan";
        };
        links.multi_link_file = bold "Red";
        git = {
          new = fg "Green";
          modified = fg "Yellow";
          deleted = fg "Red";
          renamed = fg "Cyan";
          typechange = fg "Purple";
          ignored = {
            is_dimmed = true;
          };
          conflicted = bold "Red";
        };
        git_repo = {
          branch_main = fg "Green";
          branch_other = fg "Yellow";
          git_clean = fg "Green";
          git_dirty = fg "Yellow";
        };
        # File names by type, for files that are no other file kind
        file_type = {
          image = fg "Purple";
          video = bold "Purple";
          music = fg "Cyan";
          lossless = bold "Cyan";
          crypto = bold "Green";
          document = fg "Green";
          compressed = bold "Red";
          temp = {
            is_dimmed = true;
          };
          compiled = fg "Yellow";
          build = {
            foreground = "Yellow";
            is_bold = true;
            is_underline = true;
          };
          source = fg "Yellow";
        };
        date = fg "Blue";
        header = {
          is_underline = true;
        };
        punctuation = {
          is_dimmed = true;
        };
        symlink_path = fg "Cyan";
        broken_symlink = fg "Red";
      };

      ezaCmd = "LS_COLORS= eza --icons=auto --git --group-directories-first";
    in
    {
      # Package only: no Home Manager default aliases.
      programs.eza = {
        enable = true;
        enableZshIntegration = false;
      };

      xdg.configFile."eza/theme.yml".source =
        (pkgs.formats.yaml { }).generate "my-precious.yml"
          myPrecious;
      # Without it, eza on macOS looks in ~/Library/Application Support.
      home.sessionVariables.EZA_CONFIG_DIR = "${config.xdg.configHome}/eza";

      programs.zsh.shellAliases = {
        eza = ezaCmd;
        ls = ezaCmd;
        la = "${ezaCmd} -a -g";
        # Directories only; not `ld`, which would shadow the linker.
        lsd = "${ezaCmd} -D -a -g";
        ll = "${ezaCmd} -lahg";
        lt = "${ezaCmd} --tree --level=2";
        tree = "${ezaCmd} --tree";
      };
    };
}
