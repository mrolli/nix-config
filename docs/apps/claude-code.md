# Claude Code

<!-- BEGIN GENERATED: claude-code -->
<!-- Generated from modules/aspects/apps/claude-code.nix; edit the marked Nix block instead. -->
Configure Claude Code with shared repository instructions, agents, and skills.

The package comes from nixpkgs-unstable. Home Manager places its configuration
under XDG config. Instructions, agents, skills, and MCP servers come from
the shared [AI tooling](ai.md) aspect, so both coding assistants follow the
same guidance.

User settings are declarative: `settings.json` is a read-only link into the
Nix store, so changes made in Claude Code (`/config`, `/model`, `/plugin`)
fail and belong in this aspect instead. Claude Code keeps authentication and
app state in `.claude.json` and per-project permissions in
`.claude/settings.local.json`; both stay writable. Try a setting first with
`claude --settings <file>`.

The colour theme follows `theme.name`: the aspect writes a custom theme to
`themes/<theme>.json` in the config directory and selects it as
`custom:<theme>`. It sets Claude Code's colour tokens from the theme's
colours (diff tokens as tinted backgrounds, the mascot in orange) on top of
the `dark-ansi` or `light-ansi` preset, so unset tokens follow the terminal.

See the [Home Manager Claude Code options] and [Claude Code documentation]
for configuration details.

[Home Manager Claude Code options]: <https://nix-community.github.io/home-manager/options.xhtml#opt-programs.claude-code.enable>
[Claude Code documentation]: <https://docs.anthropic.com/en/docs/claude-code/overview>
<!-- END GENERATED: claude-code -->

<!-- GENERATED SOURCE: claude-code -->
[Source: `modules/aspects/apps/claude-code.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/claude-code.nix)
<!-- END GENERATED SOURCE: claude-code -->
