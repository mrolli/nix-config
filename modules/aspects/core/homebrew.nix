{ ... }:
{
  den.aspects.homebrew.darwin =
    { config, lib, ... }:
    {
      homebrew = {
        enable = true;
        enableZshIntegration = true;

        # Remove formulae, casks and App Store apps not declared in Nix. A host
        # can relax this (e.g. "none") while migrating.
        onActivation.cleanup = lib.mkDefault "uninstall";

        # `brew trust` keeps its store in $XDG_CONFIG_HOME/homebrew/trust.json,
        # or ~/.homebrew/trust.json if unset. Activation runs `brew bundle`
        # under sudo without the user's XDG vars, so pass XDG_CONFIG_HOME
        # explicitly: shell and activation then share one trust store.
        onActivation.extraEnv.XDG_CONFIG_HOME =
          config.home-manager.users.${config.homebrew.user}.xdg.configHome;
      };

      # Node tooling is managed by Nix, not brew. Brew strips non-HOMEBREW_*
      # env vars (incl. NPM_CONFIG_USERCONFIG), so its `npm list -g` would use
      # the read-only nodejs store prefix and fail `brew bundle dump`.
      environment.variables.HOMEBREW_BUNDLE_DUMP_NO_NPM = "1";

      environment.systemPath = [
        "${config.homebrew.prefix}/bin"
        "${config.homebrew.prefix}/sbin"
      ];
    };
}
