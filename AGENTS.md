# Agent instructions

## Repository model

Den-based Nix flake built with `flake-parts` and `import-tree`. `flake.nix`
only imports `inputs.den.flakeModule` and `inputs.import-tree ./modules`, and
defines the `unstablePkgs` helper. Every `.nix` file under `modules/` is
auto-imported; never add manual imports. Den generates all system and Home
Manager outputs; check `nix flake show` before naming one.

- `modules/flake/`: host roster (`den.hosts`) and shared defaults (`den.default`).
- `modules/hosts/<host>.nix`: host policy; includes core aspects and roles.
- `modules/aspects/roles/`: roles (base, developer, ai, media, macos-desktop)
  grouping app aspects.
- `modules/aspects/core/`: platform and baseline aspects.
- `modules/aspects/apps/`: opt-in app aspects.
- `modules/users/<user>.nix`: user batteries; apps arrive from the host's
  roles via `den.batteries.host-aspects`. Personal concerns go in
  `modules/users/<user>/<concern>.nix`.
- Assets live next to their aspect or under `modules/aspects/files/`.

Follow `docs/design-patterns.md` for layering (host → role → aspect), simple
apps as nested aspects in a group file (e.g. `apps/mas.nix`), and when to
promote one to its own file.

## Aspect conventions

- Publish modules under `den.aspects.<name>.<class>` (`nixos`, `darwin`,
  `homeManager`); compose via `includes`. Option paths without a class key
  (e.g. `den.aspects.foo.homebrew`) are silently ignored.
- Define each preference in one place; no competing modules.
- App aspects may carry personal settings; check before including one for
  another user.
- User aspects must not write host-class config (Den `user-host-content`
  migration): casks and system packages go on hosts or roles.
- The outer module gets flake args (`inputs`, `den`); bind `pkgs`, `config`
  etc. in the nested class module and import upstream modules there.
- Reuse one module function across classes when option paths match; use
  `pkgs.stdenv.hostPlatform` for platform differences.
- Roster key and `hostName` may differ; derive defaults from the evaluated
  option and use `lib.mkDefault` where hosts may override.
- Darwin: Determinate Nix owns the daemon; keep `nix.enable = false` and use
  `determinateNix.customSettings`. `users.knownUsers` is empty: macOS
  accounts and their login shell (`/bin/zsh`) are managed by hand. User
  macOS preferences go in Darwin-gated Home Manager modules with per-key
  writes; key remaps via `services.macos-remap-keys`.
- Fast-moving packages: use
  `(inputs.self.lib.unstablePkgs pkgs.stdenv.hostPlatform.system).<pkg>`,
  not a system-wide switch. `stateVersion`s are compatibility baselines.

## Issues

- List todo steps as a plain bullet list; no `- [ ]` checkboxes.
- Omit an explicit verify step; verification is implicit in every change.

## Validation

- `devenv shell` provides tooling and git hooks (nixfmt, shellcheck,
  markdownlint, aspect-docs, whitespace checks).
- `# @doc … @enddoc` blocks in Nix files are synced into `docs/`; after
  changing one, run `python scripts/generate-aspect-docs.py`.
- Run `nix flake check`; inspect settings with targeted `nix eval`.
- Untracked files are invisible to the flake: `git add` new files first.
- Activate Darwin with `scripts/darwin-switch-summary.sh --host <name>`
  (builds, diffs, asks before switching; set `NIX_SYSTEM_FLAKE_DIR` for other
  checkouts). A `--host` other than the local one switches remotely over
  `ssh <name>`, so it needs an SSH alias equal to the roster name.
