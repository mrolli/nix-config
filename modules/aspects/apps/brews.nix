# Homebrew formulae
#
# One nested aspect per tool; include entries by name (`den.aspects.brews.<tool>`).
# Prefer nixpkgs (`apps/cli.nix`); use a brew only for tools nixpkgs lacks.
# Formulae from a third-party tap declare their tap in the same entry. Move a
# tool to its own aspect file once it needs configuration. See
# docs/design-patterns.md.
{ ... }:
{
  den.aspects.brews = {
    bildschirmUniversum.darwin.homebrew = {
      taps = [ "id-unibe-ch/tap" ];
      brews = [ "id-unibe-ch/tap/bildschirmUniversum" ];
    };
    # Global DNS propagation checker (TUI)
    dnsglobe.darwin.homebrew.brews = [ "dnsglobe" ];
  };
}
