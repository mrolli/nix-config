# neovim

<!-- BEGIN GENERATED: neovim -->
<!-- Generated from modules/aspects/apps/neovim.nix; edit the marked Nix block instead. -->
Configure LazyVim through the `lazyvim-nix` Home Manager module.

The editable LazyVim configuration is in `modules/aspects/apps/lazyvim/`.
Spell additions are symlinked out of the Nix store to the live checkout
(`nixConfig.checkoutDir`, default `~/.nix-config`) so `zg` can write them.
Add words there and commit the `.add` file.

Mason is disabled: language servers, linters and formatters come from Nix.
Servers for languages used everywhere (bash, json, markdown, nix, toml,
yaml) are installed here, through `extraPackages` or an extra's
`installDependencies`. Project-specific servers and CLIs (`terraform-ls`,
`bicep-lsp`, `terraform`, `tflint`) come from the project's devenv shell;
Neovim inherits its PATH.

The Devsense PHP server (`phptools`) is not in nixpkgs. It is packaged from
npm's prebuilt binary in `modules/_pkgs/devsense-php-ls.nix`, with version
and hash pinned there; `nix flake update` does not change it. Update it with
`scripts/update-devsense-php-ls.sh`.

The aspect also overrides the `diff` Tree-sitter parser: the pinned
`lazyvim-nix` queries require a parser revision newer than its current
manifest. Remove the override when the upstream manifest is coherent.

The colorscheme follows `theme.name`. Each theme family uses its upstream
plugin: sainnhe's `gruvbox-material` for `gruvbox-material-*`,
`ellisonleao/gruvbox.nvim` (a port of morhetz's palette) for `gruvbox-*`,
`catppuccin/nvim` for `catppuccin-*`, and `folke/tokyonight.nvim` for
`tokyonight-*`.
The generated `nvim/lua/theme.lua` names the family and variant. To support
another family, add its plugin spec and colorscheme name to
`lazyvim/plugins/colorscheme.lua`.
See the [Home Manager LazyVim module] and [LazyVim] documentation for
configuring the editor.

[Home Manager LazyVim module]: <https://github.com/pfassina/lazyvim-nix>
[LazyVim]: <https://www.lazyvim.org/>
<!-- END GENERATED: neovim -->

<!-- GENERATED SOURCE: neovim -->
[Source: `modules/aspects/apps/neovim.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/neovim.nix)
<!-- END GENERATED SOURCE: neovim -->
