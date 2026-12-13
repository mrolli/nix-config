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
    # Easily and securely send things from one computer to another
    croc = package "croc";
    dos2unix = package "dos2unix";
    # Like du but more intuitive
    dust = package "dust";
    # Tool to read and write EXIF metadata
    exiftool = package "exiftool";
    # System information tool
    fastfetch = package "fastfetch";
    # Find entries in the filesystem
    fd = package "fd";
    # A cinematic Git commit replay tool
    gitlogue = package "gitlogue";
    # Cross-platform API testing client for REST, GraphQL, and HTTP APIs
    httpie = package "httpie";
    jq = package "jq";
    # Cleans node_modules, target, build, and friends from your projects
    kondo = package "kondo";
    # Kubernetes CLI
    kubectl = package "kubectl";
    # PowerShell (pwsh)
    powershell = package "powershell";
    # A modern replacement for ps
    procs = package "procs";
    ripgrep = package "ripgrep";
    # Telnet client only: the rest of inetutils (ifconfig, ping, logger, …)
    # would shadow the macOS tools, and its ifconfig breaks on macOS.
    telnet.homeManager =
      { pkgs, ... }:
      {
        home.packages = [
          (pkgs.runCommand "telnet-${pkgs.inetutils.version}" { } ''
            mkdir -p $out/bin $out/share/man/man1
            ln -s ${pkgs.inetutils}/bin/telnet $out/bin/telnet
            ln -s ${pkgs.inetutils.man}/share/man/man1/telnet.1.gz $out/share/man/man1/telnet.1.gz
          '')
        ];
      };
    # Count your code, quickly
    tokei = package "tokei";
    # Run commands periodically
    watch = package "watch";
    # Download and extract from HTML/XML pages
    xidel = package "xidel";
    # YAML/JSON/XML processor (Go implementation of yq)
    yq-go = package "yq-go";
  };
}
