{ ... }:
{
  den.aspects.homebrew.darwin =
    { config, ... }:
    {
      homebrew = {
        enable = true;
        enableZshIntegration = true;
        taps = [
        ];
        brews = [ ];
        casks = [
          "appcleaner"
          "iina"
        ];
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
