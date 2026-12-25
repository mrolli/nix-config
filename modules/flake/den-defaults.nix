# Shared defaults applied to every host, user, and home den builds.
#
# `den.default` is broadcast to all entity scopes: the `nixos` / `darwin`
# class blocks only resolve on hosts of the matching class, and the
# `homeManager` block only on home-manager users. The two batteries create
# the user account (name/home/isNormalUser on NixOS, name/home on nix-darwin,
# plus the home-manager username/homeDirectory) and set the network hostname
# from the roster's `hostName` (which defaults to the host name).
{ den, lib, ... }: {
  # den #694: user aspects no longer write to their host; host-class content
  # (casks, system packages) is included on the hosts themselves.
  den.migrations.user-host-content.acknowledged = true;

  den.default = {
    includes = [
      den.batteries.define-user
      den.batteries.hostname

      # Colour theme option (`theme.name`) for every Home Manager user.
      den.aspects.theme
      # macOS language and region option (`macos.locale`), set by hosts.
      den.aspects.macos-locale

      # Record the den host name (flake attribute) in the Darwin system
      # closure (/run/current-system/darwin-host), so
      # scripts/darwin-switch-summary.sh can find its configuration without
      # evaluating the flake. Needed since hostName may differ from it.
      (
        { host, ... }:
        {
          name = "darwin-host-name";
        }
        // lib.optionalAttrs ((host.class or null) == "darwin") {
          darwin.system.systemBuilderCommands = ''
            echo -n ${lib.escapeShellArg host.name} > $out/darwin-host
          '';
        }
      )
    ];

    # NixOS hosts: stateVersion + home-manager wiring (previously duplicated
    # per host in modules/flake/configurations.nix).
    nixos = { ... }: {
      nixpkgs.config.allowUnfree = true;
      system.stateVersion = "26.05";
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.backupFileExtension = "backup";
    };

    # nix-darwin hosts: the darwin home-manager module exposes the same
    # options. stateVersion is set by the darwin-base aspect (it is an
    # integer there, not a release string).
    darwin = { ... }: {
      nixpkgs.config.allowUnfree = true;
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.backupFileExtension = "backup";
    };

    homeManager = {
      home.stateVersion = "26.05";

      # Avoid the upstream "options.json" store-path warning from
      # make-options-doc by not generating the home-configuration.nix
      # manpage. See https://github.com/nix-community/home-manager/issues/7935
      manual.manpages.enable = false;
    };
  };
}
