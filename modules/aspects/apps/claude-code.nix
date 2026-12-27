# @doc id=claude-code target=docs/apps/claude-code.md
# Configure Claude Code with shared repository instructions, agents, and skills.
#
# The package comes from nixpkgs-unstable. Home Manager places its configuration
# under XDG config. Instructions, agents, skills, and MCP servers come from
# the shared [AI tooling](ai.md) aspect, so both coding assistants follow the
# same guidance.
#
# User settings are declarative: `settings.json` is a read-only link into the
# Nix store, so changes made in Claude Code (`/config`, `/model`, `/plugin`)
# fail and belong in this aspect instead. Claude Code keeps authentication and
# app state in `.claude.json` and per-project permissions in
# `.claude/settings.local.json`; both stay writable. Try a setting first with
# `claude --settings <file>`.
#
# The colour theme follows `theme.name`: the aspect writes a custom theme to
# `themes/<theme>.json` in the config directory and selects it as
# `custom:<theme>`. It sets Claude Code's colour tokens from the theme's
# colours (diff tokens as tinted backgrounds, the mascot in orange) on top of
# the `dark-ansi` or `light-ansi` preset, so unset tokens follow the terminal.
#
# See the [Home Manager Claude Code options] and [Claude Code documentation]
# for configuration details.
#
# [Home Manager Claude Code options]: <https://nix-community.github.io/home-manager/options.xhtml#opt-programs.claude-code.enable>
# [Claude Code documentation]: <https://docs.anthropic.com/en/docs/claude-code/overview>
# @enddoc
# Install and configure claude-code using Home Manager
# https://nix-community.github.io/home-manager/options/home-manager/programs/claud-code.html
# https://github.com/anthropics/claude-code
{
  den,
  inputs,
  ...
}:
{
  # Instructions, agents and skills shared with Copilot CLI.
  den.aspects.claude-code.includes = [ den.aspects.ai ];

  den.aspects.claude-code.homeManager =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.claude-code = {
        enable = true;
        # claude-code moves quickly; take it from nixpkgs-unstable
        package = (inputs.self.lib.unstablePkgs pkgs.stdenv.hostPlatform.system).claude-code;
        configDir = "${config.xdg.configHome}/claude";
        enableMcpIntegration = true;

        settings = {
          # Generated from `theme.name`; see xdg.configFile below.
          theme = "custom:${config.theme.name}";
          timeFormat = "24-hour";
          pluginConfigs = {
            "cc-plugin-agents-md@builtin" = {
              "options" = {
                "instructionFiles" = "claude-md-or-agents-md";
              };
            };
          };
        };
      };

      # Custom theme from the user's theme; the file name is the slug.
      xdg.configFile."claude/themes/${config.theme.name}.json".text = builtins.toJSON (
        import ../../_lib/themes/claude-code.nix config.theme.current
      );
    };
}
