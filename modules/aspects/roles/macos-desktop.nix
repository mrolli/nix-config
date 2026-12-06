# @doc id=roles-macos-desktop target=docs/roles.md
# Role: GUI desktop apps for every macOS host.
#
# Apps every macOS user may want, regardless of the host's purpose; host-only
# apps are included by the host instead. Included automatically by
# `darwin-base`, so macOS hosts do not list it themselves.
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
