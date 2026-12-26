# eza

<!-- BEGIN GENERATED: eza -->
<!-- Generated from modules/aspects/apps/eza.nix; edit the marked Nix block instead. -->
Install eza, a modern replacement for `ls`, with shell aliases and a theme.

The aliases (`ls`, `la`, `lsd`, `ll`, `lt`, `tree`, `eza`) share one base
command with icons, Git status and directories first. `tree` replaces
`tree(1)` in interactive shells; `command tree` reaches the real one if it is
installed. They run eza with
`LS_COLORS` emptied, because eza lets `LS_COLORS` override the file-kind
colours of its theme; the theme file thus controls all of eza's colours,
while `LS_COLORS` only serves zsh completion.

The theme `my-precious` uses the 16 ANSI colours, so it follows the
terminal palette; its file kinds match `LS_COLORS`. It lives in
`~/.config/eza/theme.yml`; `EZA_CONFIG_DIR` points eza there, as eza on
macOS otherwise ignores `XDG_CONFIG_HOME`. See the
[eza theme documentation] for all keys.

[eza theme documentation]: <https://github.com/eza-community/eza#custom-themes>
<!-- END GENERATED: eza -->

<!-- GENERATED SOURCE: eza -->
[Source: `modules/aspects/apps/eza.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/eza.nix)
<!-- END GENERATED SOURCE: eza -->
