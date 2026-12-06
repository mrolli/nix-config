{ den, ... }:
{
  den.aspects.galadriel = {
    includes = [
      # (den.batteries.unfree [ "nvidia-x11" "steam" ])
      # (den.batteries.insecure [ "foo-1.2.3" ])

      den.aspects.darwin-base
      den.aspects.homebrew

      # Roles
      den.aspects.roles.base
      den.aspects.roles.macos-desktop
      den.aspects.roles.developer
      den.aspects.roles.ai
      den.aspects.roles.media

      # Extra aspects
      den.aspects.casks.alfred
      den.aspects.casks.protonvpn
    ];

    darwin =
      { ... }:
      {
        homebrew = {
          # Remove packages not managed here
          onActivation.cleanup = "uninstall";
        };
      };

  };
}
