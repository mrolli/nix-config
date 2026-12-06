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
    # IINA media player
    iina.darwin.homebrew.casks = [ "iina" ];
    protonvpn.darwin.homebrew.casks = [ "protonvpn" ];
  };
}
