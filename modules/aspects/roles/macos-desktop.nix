# @doc id=roles-macos-desktop target=docs/roles.md
# Role: GUI desktop apps for every macOS host.
#
# Apps every macOS user may want, regardless of the host's purpose; host-only
# apps are included by the host instead. Include on every macOS host aspect.
# @enddoc
{ den, ... }:
{
  den.aspects.roles.macos-desktop.includes = with den.aspects; [
    casks.appcleaner
    casks.raycast
    ghostty
    mas.adguard-mini
    mas.blackmagic-disk-speed-test
    mas.ifinance
    mas.keymapp
    mas.mactracker
    mas.purple-tree
    mas.remote-desktop
    onepassword
    wezterm
  ];
}
