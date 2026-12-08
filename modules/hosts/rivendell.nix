{ den, ... }:
{
  den.aspects.rivendell = {
    includes = [
      den.aspects.darwin-base
      den.aspects.homebrew

      # Roles
      den.aspects.roles.base
      den.aspects.roles.macos-desktop
      den.aspects.roles.developer
      den.aspects.roles.ai
      den.aspects.roles.media
      den.aspects.roles.music-production

      # Extra aspects
      den.aspects.brews.bildschirmUniversum
      den.aspects.casks.helium-browser
      den.aspects.casks.windows-app
      den.aspects.mas.delinea-password-filler
    ];

    darwin =
      { ... }:
      {
        # Let staff accounts do sudo
        security.sudo.extraConfig = "%staff      ALL = (ALL) ALL";

        homebrew = {
          # Remove packages not managed here
          #onActivation.cleanup = "uninstall";
        };
      };
  };
}
