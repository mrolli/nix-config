{ den, ... }:
{
  den.aspects.mrolli = {
    homeManager = {
      home.preferXdgDirectories = true;
      theme.name = "gruvbox-material-original-dark-soft";
    };

    # Apps come from the host's roles (modules/aspects/roles) via host-aspects.
    includes = [
      den.batteries.host-aspects
      den.batteries.define-user
      den.batteries.primary-user
      (den.batteries.user-shell "zsh")
    ];
  };
}
