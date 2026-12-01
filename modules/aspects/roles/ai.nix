# @doc id=roles-ai target=docs/roles.md
# Role: AI coding assistants.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.ai.includes = with den.aspects; [
    claude-code
    github-copilot-cli
  ];
}
