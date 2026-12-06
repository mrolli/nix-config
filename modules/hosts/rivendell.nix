{ den, ... }:
{
  den.aspects.rivendell = {
    includes = [
      den.aspects.darwin-base
      den.aspects.homebrew

      den.aspects.roles.base
      den.aspects.roles.macos-desktop
      den.aspects.roles.developer
      den.aspects.roles.ai
      den.aspects.roles.media
    ];

    darwin =
      { ... }:
      {
        # Let staff accounts do sudo
        security.sudo.extraConfig = "%staff      ALL = (ALL) ALL";

        homebrew = {
          # Remove packages not managed here
          #onActivation.cleanup = "uninstall";
          brews = [
            "id-unibe-ch/tap/bildschirmUniversum"
          ];
          casks = [
            "helium-browser"
            "raycast"
            "windows-app"
          ];
        };
      };
  };
}
