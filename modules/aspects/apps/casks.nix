# Homebrew Casks
#
# One nested aspect per app; include entries by name (`den.aspects.casks.<app>`).
# Move an app to its own aspect file once it needs configuration. See
# docs/design-patterns.md.
{ ... }:
{
  den.aspects.casks = {
    appcleaner.darwin.homebrew.casks = [ "appcleaner" ];
    # IINA media player
    iina.darwin.homebrew.casks = [ "iina" ];
  };
}
