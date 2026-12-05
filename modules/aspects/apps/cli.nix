# CLI tools from nixpkgs that need nothing but installation.
#
# One nested aspect per tool; include entries by name (`den.aspects.cli.<tool>`).
# Installed per user via Home Manager. Move a tool to its own aspect file once
# it needs configuration. See docs/design-patterns.md.
{ ... }:
let
  # Nested aspect installing the nixpkgs package of the same name.
  package = name: {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = [ pkgs.${name} ];
      };
  };
in
{
  den.aspects.cli = {
    # Rust package manager and build tool
    cargo = package "cargo";
    dos2unix = package "dos2unix";
    # Modern ls replacement
    eza = package "eza";
    jq = package "jq";
    ripgrep = package "ripgrep";
    # YAML/JSON/XML processor (Go implementation of yq)
    yq-go = package "yq-go";
  };
}
