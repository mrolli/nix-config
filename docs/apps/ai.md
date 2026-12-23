# AI tooling

<!-- BEGIN GENERATED: ai -->
<!-- Generated from modules/aspects/apps/ai.nix; edit the marked Nix block instead. -->
Share instructions, agents, skills, and MCP servers between Claude Code and
GitHub Copilot CLI.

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

MCP servers are defined once in Home Manager's `programs.mcp.servers`; each
tool converts them to its own format through `enableMcpIntegration`
(Copilot's `mcp-config.json`, Claude Code's generated `hm` plugin). Leave
out tool-specific keys such as Copilot's `tools`, which defaults to all
tools. The npm-based servers are pinned to exact versions, and the Azure
server runs with `--read-only`. Node.js and npm provide `npx` for the
npm-based servers; the Terraform and NixOS (`mcp-nixos`) servers come
from nixpkgs. Authentication is performed by the individual services.
<!-- END GENERATED: ai -->

<!-- GENERATED SOURCE: ai -->
[Source: `modules/aspects/apps/ai.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/ai.nix)
<!-- END GENERATED SOURCE: ai -->
