{
  description = "Den-based multi-platform Nix configuration";

  # Every `.nix` file under `modules/` is a flake-parts module, auto-discovered
  # by `import-tree`. Those modules publish Den aspects, hosts, and defaults;
  # Den resolves them into nix-darwin / NixOS / Home Manager outputs.

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-26.05-darwin";

    # Tracks nixpkgs-unstable independently (no `follows`), so individual
    # aspects can opt a specific package into a newer release than the
    # pinned `nixpkgs` input.
    # See unstablePkgs helper below.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    # den: the aspect/host framework that assembles the flake outputs from the
    # `den.aspects` / `den.hosts` / `den.default` published under `modules/`.
    den.url = "github:denful/den";

    darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
    darwin.inputs.nixpkgs.follows = "nixpkgs";

    determinate.url = "github:DeterminateSystems/determinate";

    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Fork branch of https://github.com/pfassina/lazyvim-nix/pull/119: upstream
    # owner--repo dev-path dirs break lazy.nvim module auto-load (#117).
    # Switch back to github:pfassina/lazyvim-nix once #119 is merged.
    lazyvim.url = "github:mrolli/lazyvim-nix/fix/dev-path-plugin-basename";
    lazyvim.inputs.nixpkgs.follows = "nixpkgs-unstable";

    # Decrypts sops secrets during activation; see docs/secrets-management.md.
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    # Third-party Copilot CLI skills, pinned as plain source trees and linked
    # into ~/.config/copilot/skills by modules/aspects/apps/github-copilot-cli.nix.
    skill-nixos-management = {
      url = "github:michalzubkowicz/nixos-management-skill";
      flake = false;
    };
    skill-nixos-best-practices = {
      url = "github:lihaoze123/my-claude-code";
      flake = false;
    };
    skill-nixomatic = {
      url = "github:curriedsoftware/nixomatic-skill";
      flake = false;
    };
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      flake.lib.unstablePkgs =
        system:
        # This keeps the unstable import DRY and ensures every unstable package
        # gets the same unfree setting.
        # Use this helper anywhere you need an unstable package:
        # (inputs.self.lib.unstablePkgs pkgs.stdenv.hostPlatform.system).<pkgs-name>
        import inputs."nixpkgs-unstable" {
          inherit system;
          config.allowUnfree = true;
        };

      imports = [
        # den's flake-parts module: defines the `den.*` options, resolves the
        # aspects/hosts/defaults published under `modules/`, and generates the
        # nixosConfigurations / darwinConfigurations / homeConfigurations outputs.
        inputs.den.flakeModule
        (inputs.import-tree ./modules)
      ];
    };
}
