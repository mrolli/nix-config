{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
{
  languages = {
    lua = {
      enable = true;
      # lua-language-server for editors (WezTerm and Neovim config)
      lsp = {
        enable = true;
        package = pkgs.lua-language-server;
      };
    };
    shell.enable = true;
    nix = {
      enable = true;
      # nixd for editors
      lsp = {
        enable = true;
        package = pkgs.nixd;
      };
    };
    python = {
      enable = true;
      venv.enable = true;
      venv.requirements = ''
        zensical
      '';
    };
  };

  delta.enable = true;

  git-hooks.hooks = {
    # Rewrites stale blocks like nixfmt: the commit fails on the changed
    # files; re-add and commit. In CI the changed files fail the run.
    aspect-docs = {
      enable = true;
      name = "Generate aspect documentation";
      entry = "python scripts/generate-aspect-docs.py";
      files = "\\.(nix|md)$";
      pass_filenames = false;
    };
    aspect-docs-tests = {
      enable = true;
      name = "Test the aspect documentation generator";
      entry = "python scripts/test-generate-aspect-docs.py";
      files = "^scripts/(test-)?generate-aspect-docs\\.py$";
      pass_filenames = false;
    };
    check-added-large-files.enable = true;
    check-executables-have-shebangs.enable = true;
    check-merge-conflicts.enable = true;
    check-yaml.enable = true;
    detect-private-keys.enable = true;
    nixfmt.enable = true;
    markdownlint.enable = true;
    mixed-line-endings = {
      enable = true;
      args = [
        "--fix=no"
      ];
    };
    shellcheck.enable = true;
    trim-trailing-whitespace = {
      enable = true;
      args = [ "--markdown-linebreak-ext=md" ];
    };
  };
}
