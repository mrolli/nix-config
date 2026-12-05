# Mac App Store apps that need nothing but installation.
#
# One nested aspect per app; include entries by name (`den.aspects.mas.<app>`).
# Move an app to its own aspect file once it needs configuration. See
# docs/design-patterns.md.
{ ... }:
{
  den.aspects.mas = {
    # ZSA keyboard layout viewer and flasher
    keymapp.darwin.homebrew.masApps.keymapp = 6472865291;
  };
}
