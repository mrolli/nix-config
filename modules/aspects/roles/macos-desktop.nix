# @doc id=roles-macos-desktop target=docs/roles.md
# Role: GUI desktop apps for every macOS host.
#
# Terminals, 1Password and keymapp. Included automatically by `darwin-base`,
# so macOS hosts do not list it themselves.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.macos-desktop.includes = with den.aspects; [
    casks.appcleaner
    ghostty
    mas.keymapp
    onepassword
    wezterm
  ];
}
