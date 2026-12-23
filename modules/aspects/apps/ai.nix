# @doc id=ai target=docs/apps/ai.md
# Share instructions, agents, and skills between Claude Code and GitHub
# Copilot CLI.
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
# @enddoc
{
  inputs,
  ...
}:
{
  den.aspects.ai.homeManager =
    { config, lib, ... }:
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
