# The den host roster: which machines exist, their system, and which users
# live on each. den turns every entry into a flake output
# (`nixosConfigurations.<name>` / `darwinConfigurations.<name>`), and applies
# the matching `den.aspects.<name>` host aspect plus each user's
# `den.aspects.<userName>` user aspect.
{ lib, ... }:
{
  # Every user gets both the "user" class (the OS account, forwarded to
  # users.users.<name> on NixOS and nix-darwin) and the "homeManager" class
  # (the Home Manager config). mkDefault so an individual user can narrow it
  # (e.g. a service account with no home would set classes = [ "user" ]).
  den.schema.user.config.classes = lib.mkDefault [
    "homeManager"
    "user"
  ];

  # A host's fixed LAN address, for services that must name it (reverse proxy,
  # DNS records, VPN routes, trusted proxies). The router hands it out through
  # a DHCP reservation; nix-darwin cannot set a static IP, so this only records
  # it. null for hosts without a fixed address.
  den.schema.host.options.lanAddress = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    example = "192.168.1.10";
    description = "Fixed LAN address handed out by the router's DHCP reservation.";
  };

  den.hosts.aarch64-darwin = {
    "rivendell" = {
      hostName = "id-mrolli";
      users.mrolli = { };
    };

    "galadriel" = {
      users.mrolli = { };
    };

    "gimli" = {
      lanAddress = "192.168.1.10";
      users.mrolli = { };
    };
  };
}
