# Design patterns

Conventions for structuring aspects in this repository. They keep host and
role files short, avoid one-line aspect files, and leave room for an app to
grow its own configuration.

## Layers: hosts → roles → aspects

| Layer | Location | Contains |
| --- | --- | --- |
| Host | `modules/hosts/<host>.nix` | Core aspects, roles, host-specific policy |
| Role | `modules/aspects/roles/<role>.nix` | Only an `includes` list of aspects |
| Aspect | `modules/aspects/{core,apps}/` | Packages, settings, files |

- Hosts pick roles by purpose; see [Roles](roles.md).
- Roles are flat lists. They hold no class modules (`darwin`, `homeManager`,
  …) and no settings, so every app stays movable between roles and hosts.
- Apps reach users through `den.batteries.host-aspects`.

## Simple apps: nested aspects in a group file

An app that needs nothing but installation does not get its own file. It is a
[nested aspect] in a group file, one entry per app:

```nix
# modules/aspects/apps/mas.nix
{ ... }:
{
  den.aspects.mas = {
    mactracker.darwin.homebrew.masApps.Mactracker = 430255202;
  };
}
```

Roles and hosts include the entry individually, like any other aspect:

```nix
den.aspects.roles.macos-desktop.includes = with den.aspects; [
  casks.raycast
  mas.mactracker
];
```

Group files by install source, so each entry follows the same shape:

| Group file | Aspect | Entries |
| --- | --- | --- |
| `apps/mas.nix` | `den.aspects.mas.<app>` | Mac App Store apps (`homebrew.masApps`) |
| `apps/cli.nix` | `den.aspects.cli.<tool>` | nixpkgs packages without configuration |
| `apps/casks.nix` | `den.aspects.casks.<app>` | Homebrew casks without configuration |
| `apps/brews.nix` | `den.aspects.brews.<tool>` | Homebrew formulae nixpkgs lacks (`homebrew.brews`) |

Install nixpkgs tools per user via Home Manager (`homeManager.home.packages`),
not system-wide. Users on the host receive them through
`den.batteries.host-aspects`, and the store path is shared, so nothing is
duplicated. Use `environment.systemPackages` only for tools that root or
system services need without a user. Prefer nixpkgs over a Homebrew formula;
use `apps/brews.nix` only for tools nixpkgs lacks or ships broken on macOS.
Casks, formulae and App Store apps stay `darwin` class, as Homebrew is
configured system-wide.

```nix
# modules/aspects/apps/cli.nix
den.aspects.cli = {
  ripgrep.homeManager = { pkgs, ... }: { home.packages = [ pkgs.ripgrep ]; };
};
```

A cask or formula from a third-party tap names its tap in the entry itself:
use the fully qualified `user/tap/name` and add the tap to `homebrew.taps`
in the same entry. The lists merge across aspects, so no central tap list is
needed. Declaring the tap matters: with `onActivation.cleanup` enabled,
`brew bundle` untaps every tap missing from the Brewfile.

Homebrew refuses to load anything from a third-party tap that is not
trusted. Mark the tap itself as trusted (`trusted = true`), not only the
entry: loading one formula can load others from the same tap, e.g. upgrading
`foo@4` also reads `foo`. Trust is stored in
`$XDG_CONFIG_HOME/homebrew/trust.json`; the `homebrew` core aspect passes
`XDG_CONFIG_HOME` to activation, so `brew trust` in a shell and `brew bundle`
during a switch use the same file.

```nix
# modules/aspects/apps/casks.nix
den.aspects.casks = {
  foo.darwin.homebrew = {
    taps = [
      {
        name = "user/tap";
        trusted = true;
      }
    ];
    casks = [ "user/tap/foo" ];
  };
};

# modules/aspects/apps/brews.nix
den.aspects.brews = {
  bar.darwin.homebrew = {
    taps = [
      {
        name = "user/tap";
        trusted = true;
      }
    ];
    brews = [ "user/tap/bar" ];
  };
};
```

Keep entries sorted alphabetically and add a short comment per entry when the
name is not self-explanatory. Including the parent (`den.aspects.mas`) does
not pull in its entries; always include entries by name.

## Promote to an own aspect file once needed

An app moves out of its group file into `modules/aspects/apps/<app>.nix` as
soon as it needs more than installation, for example:

- a config file, Home Manager `programs.<app>` settings or shell integration,
- secrets, extra packages, or both a `darwin` and a `homeManager` part,
- notes worth an `@doc` block.

Promotion steps:

1. Create `modules/aspects/apps/<app>.nix` with `den.aspects.<app>` and move
   the entry there.
2. Remove the entry from the group file.
3. Replace `mas.<app>` (or `cli.<app>`, `casks.<app>`, `brews.<app>`) with
   `<app>` in every role or host that includes it:
   `grep -rn '\.<app>\b' modules/`.

[nested aspect]: <https://denful.den.dev/guides/configure-aspects/#nested-aspects>
