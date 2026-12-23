# AI tooling

<!-- BEGIN GENERATED: ai -->
<!-- Generated from modules/aspects/apps/ai.nix; edit the marked Nix block instead. -->
Share instructions, agents, and skills between Claude Code and GitHub
Copilot CLI.

The [Claude Code](claude-code.md) and [GitHub Copilot CLI](github-copilot-cli.md)
aspects include this aspect; it configures each tool only when that tool is
enabled. The tracked assets live under `modules/aspects/apps/ai/`:

- `instructions.md` becomes the global context (`CLAUDE.md`,
  `copilot-instructions.md`).
- `agents/` holds custom agents.
- Every subdirectory of `skills/` is a local skill. External skills are
  pinned flake inputs (`skill-nixos-management`,
  `skill-nixos-best-practices`, `skill-nixomatic`).

To add a skill, create `skills/<name>/SKILL.md`; both tools pick it up on
the next switch.
<!-- END GENERATED: ai -->

<!-- GENERATED SOURCE: ai -->
[Source: `modules/aspects/apps/ai.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/ai.nix)
<!-- END GENERATED SOURCE: ai -->
