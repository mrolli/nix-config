# Media server

gimli serves media with the `roles.mediaserver` role.

## Network

| Host | LAN address | Assigned by |
| --- | --- | --- |
| gimli | `192.168.1.10` | DHCP reservation on the router for gimli's Ethernet (`en0`) MAC |

- The router (Netgear Orbi, `192.168.1.1`) is the single source of LAN
  addresses. gimli's Ethernet uses DHCP; nix-darwin has no static IP option.
- The address is recorded once as `lanAddress` on the gimli host in
  `modules/flake/den-hosts.nix`. Aspects read it as `host.lanAddress` instead
  of repeating the literal. The `gimli` SSH alias in the encrypted
  `secrets/ssh_config` is the one other place that names it.
