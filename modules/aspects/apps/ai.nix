# @doc id=ai target=docs/apps/ai.md
# Share instructions, agents, skills, and MCP servers between Claude Code and
# GitHub Copilot CLI.
#
# The [Claude Code](claude-code.md) and [GitHub Copilot CLI](github-copilot-cli.md)
# aspects include this aspect; it configures each tool only when that tool is
# enabled. The tracked assets live under `modules/aspects/apps/ai/`:
#
# - `instructions.md` becomes the global context (`CLAUDE.md`,
#   `copilot-instructions.md`).
# - `agents/` holds custom agents.
# - Every subdirectory of `skills/` is a local skill. External skills are
#   pinned flake inputs (`skill-nixos-management`,
#   `skill-nixos-best-practices`, `skill-nixomatic`).
#
# To add a skill, create `skills/<name>/SKILL.md`; both tools pick it up on
# the next switch.
#
# MCP servers are defined once in Home Manager's `programs.mcp.servers`; each
# tool converts them to its own format through `enableMcpIntegration`
# (Copilot's `mcp-config.json`, Claude Code's generated `hm` plugin). Leave
# out tool-specific keys such as Copilot's `tools`, which defaults to all
# tools. The npm-based servers are pinned to exact versions, and the Azure
# server runs with `--read-only`. Node.js and npm provide `npx` for the
# npm-based servers; the Terraform and NixOS (`mcp-nixos`) servers come
# from nixpkgs. Authentication is performed by the individual services.
# @enddoc
{
  inputs,
  ...
}:
{
  den.aspects.ai.homeManager =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      # Every subdirectory of ./ai/skills is a local skill.
      localSkills = lib.mapAttrs (name: _: ./ai/skills + "/${name}") (
        lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./ai/skills)
      );

      externalSkills = {
        nixos-managing = "${inputs.skill-nixos-management}/nixos-managing";
        nixos-best-practices = "${inputs.skill-nixos-best-practices}/skills/nixos-best-practices";
        nixomatic = "${inputs.skill-nixomatic}/nixomatic";
      };

      skills = externalSkills // localSkills;
      context = ./ai/instructions.md;
    in
    {
      programs.mcp = {
        enable = true;
        # npx packages are pinned: `@latest` would run whatever was published
        # last, unreviewed. To bump, check `npm view <package> version` and
        # the changelog, then update the version here.
        servers = {
          atlassian-mcp-server = {
            command = "npx";
            args = [
              "-y"
              "mcp-remote@0.19.1"
              "https://mcp.atlassian.com/v2/mcp"
            ];
          };
          azure-mcp = {
            command = "npx";
            args = [
              "-y"
              "@azure/mcp@4.0.0-beta.14"
              "server"
              "start"
              # Expose only tools that do not change Azure resources.
              "--read-only"
            ];
          };
          aws-knowledge-mcp = {
            url = "https://knowledge-mcp.global.api.aws";
          };
          terraform-mcp-server = {
            command = lib.getExe pkgs.terraform-mcp-server;
          };
          # NixOS, Home Manager and nix-darwin options and nixpkgs packages;
          # the `nix` agent looks things up here.
          nixos = {
            command = lib.getExe pkgs.mcp-nixos;
          };
        };
      };

      # Node.js for the npx-based MCP servers. npm's default global prefix is
      # the read-only nodejs store path, which has no `lib/`; `npm list -g`
      # then fails (breaking e.g. `brew bundle dump`). Use a writable prefix.
      programs.npm = {
        enable = true;
        package = pkgs.nodejs_26;
        settings.prefix = "${config.xdg.dataHome}/npm";
      };
      home.sessionPath = [ "${config.xdg.dataHome}/npm/bin" ];
      home.activation.npmGlobalPrefix = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run mkdir -p "${config.xdg.dataHome}/npm/lib"
      '';

      programs.claude-code = lib.mkIf config.programs.claude-code.enable {
        inherit context skills;
        agentsDir = ./ai/agents;
      };

      programs.github-copilot-cli = lib.mkIf config.programs.github-copilot-cli.enable {
        inherit context skills;
        agents = ./ai/agents;
      };
    };
}
