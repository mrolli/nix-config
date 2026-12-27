{ den, ... }:
{
  den.aspects.mrolli = {
    homeManager = {
      home.preferXdgDirectories = true;
      theme.name = "gruvbox-material-dark-soft";
    };

    # Apps come from the host's roles (modules/aspects/roles) via host-aspects.
    includes = [
      den.batteries.host-aspects
      den.batteries.primary-user
      # Enables programs.zsh system-wide and in Home Manager. The
      # users.users.<name>.shell it also sets is not applied on Darwin:
      # users.knownUsers is empty, so the login shell stays the hand-managed
      # /bin/zsh (see AGENTS.md).
      (den.batteries.user-shell "zsh")
    ];
  };
}
