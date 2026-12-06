# Homebrew Casks
#
# One nested aspect per app; include entries by name (`den.aspects.casks.<app>`).
# Move an app to its own aspect file once it needs configuration. See
# docs/design-patterns.md.
{ ... }:
{
  den.aspects.casks = {
    # Alfred application launcher and productivity software
    alfred.darwin.homebrew.casks = [ "alfred" ];
    appcleaner.darwin.homebrew.casks = [ "appcleaner" ];
    helium-browser.darwin.homebrew.casks = [ "helium-browser" ];
    # IINA media player
    iina.darwin.homebrew.casks = [ "iina" ];
    # Native Instruments installer and licensing tool
    native-access.darwin.homebrew.casks = [ "native-access" ];
    protonvpn.darwin.homebrew.casks = [ "protonvpn" ];
    raycast.darwin.homebrew.casks = [ "raycast" ];
    windows-app.darwin.homebrew.casks = [ "windows-app" ];
  };
}
