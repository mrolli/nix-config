# @doc id=neovim target=docs/apps/neovim.md
# Configure LazyVim through the `lazyvim-nix` Home Manager module.
#
# The editable LazyVim configuration is in `modules/aspects/apps/lazyvim/`.
# Spell additions are symlinked out of the Nix store to the live checkout so
# `zg` can write them. Add words there and commit the `.add` file.
#
# The aspect also overrides the `diff` Tree-sitter parser: the pinned
# `lazyvim-nix` queries require a parser revision newer than its current
# manifest. Remove the override when the upstream manifest is coherent.
#
# The colorscheme follows `theme.name`. Each theme family uses its upstream
# plugin: sainnhe's `gruvbox-material` for `gruvbox-material-*`,
# `ellisonleao/gruvbox.nvim` (a port of morhetz's palette) for `gruvbox-*`,
# `catppuccin/nvim` for `catppuccin-*`, and `folke/tokyonight.nvim` for
# `tokyonight-*`.
# The generated `nvim/lua/theme.lua` names the family and variant. To support
# another family, add its plugin spec and colorscheme name to
# `lazyvim/plugins/colorscheme.lua`.
# See the [Home Manager LazyVim module] and [LazyVim] documentation for
# configuring the editor.
#
# [Home Manager LazyVim module]: <https://github.com/pfassina/lazyvim-nix>
# [LazyVim]: <https://www.lazyvim.org/>
# @enddoc
{ inputs, ... }:
{
  den.aspects.neovim.homeManager =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      # Live checkout, so `zg` writes straight into the repository.
      spellDir = "${config.home.homeDirectory}/.nix-config/modules/aspects/apps/lazyvim/spell";
    in
    {
      imports = [ inputs.lazyvim.homeManagerModules.default ];

      # Devsense PHP Tools premium license, decrypted at activation to
      # ~/.config/sops-nix/secrets/devsense_php_tools/license_code and read at
      # runtime by lazyvim/plugins/lsp.lua; never enters the Nix store.
      sops.secrets."devsense_php_tools/license_code" = { };

      # lazyvim-nix copies spell/ into the store, making the word lists
      # read-only. Link the .add files out of the store instead.
      xdg.configFile =
        lib.genAttrs
          [
            "nvim/spell/de.utf-8.add"
            "nvim/spell/en.utf-8.add"
          ]
          (name: {
            source = lib.mkForce (config.lib.file.mkOutOfStoreSymlink "${spellDir}/${baseNameOf name}");
          })
        // {
          "nvim/.markdownlint.yaml".text = ''
            MD013: false
          '';
          # Selects the colorscheme plugin in lazyvim/plugins/colorscheme.lua.
          "nvim/lua/theme.lua".text =
            "return "
            + lib.generators.toLua { } {
              inherit (config.theme.current)
                name
                family
                appearance
                variant
                ;
            };
        };

      programs.lazyvim = {
        enable = true;

        # Import file based config
        configFiles = ./lazyvim;

        # Core LazyVim dependencies (git, ripgrep, fd, lazygit, fzf, curl)
        installCoreDependencies = true;

        extraPackages = with pkgs; [
          # Tools
          markdownlint-cli2
          marksman
          markdown-toc
          yamllint
        ];

        extras = {
          ai.sidekick.enable = true;
          coding.mini-surround.enable = true;
          lang = {
            git.enable = true;
            json.enable = true;
            markdown = {
              enable = true;
              installDependencies = false;
            };
            terraform.enable = true;
            toml.enable = true;
            yaml.enable = true;
          };

          util.dot.enable = true;
        };

        treesitterParsers = with pkgs.vimPlugins.nvim-treesitter-parsers; [
          nix
          php
        ];
      };
    };
}
