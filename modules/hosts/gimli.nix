{ den, ... }:
{
  den.aspects.gimli = {
    includes = [
      den.aspects.darwin-base

      # Roles
      den.aspects.roles.base
      den.aspects.roles.mediaserver
      den.aspects.roles.media
    ];
  };
}
