# @doc id=roles-ai target=docs/roles.md
# Role: AI coding assistants.
#
# Agentic CLIs and their shared tooling, usable across all repositories;
# project-specific agent setup belongs in the project. Include on hosts used
# for development.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.ai.includes = with den.aspects; [
    claude-code
    github-copilot-cli
  ];
}
