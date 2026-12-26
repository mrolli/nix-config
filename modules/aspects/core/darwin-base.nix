# @doc id=darwin-base target=docs/core/darwin-base.md
# Shared macOS policy, with Determinate Nix owning the Nix daemon and settings.
#
# `nix.enable = false` is intentional: do not configure the daemon through
# nix-darwin. Add daemon settings via `determinateNix.customSettings`.
# `system.stateVersion` is a compatibility baseline, not a nix-darwin release
# selector; do not bump it during ordinary upgrades.
#
# The hostname battery sets `networking.hostName`; computerName derives from
# that evaluated value. The SMB NetBIOS name is left to macOS: since macOS 27,
# activation can no longer write it. This aspect also enables sudo Touch ID and
# sets shared power, timezone, and startup
# policies. It includes the `homebrew` aspect and the `mas` CLI, as every
# macOS host uses Homebrew for casks and App Store apps.
#
# See [nix-darwin options] and the [Determinate Nix on macOS guide] for the
# platform-specific options and daemon ownership model.
#
# [nix-darwin options]: <https://nix-darwin.github.io/nix-darwin/manual/index.html>
# [Determinate Nix on macOS guide]: <https://docs.determinate.systems/guides/nix-darwin/>
# @enddoc
{ den, inputs, ... }:
{
  den.aspects.darwin-base.includes = with den.aspects; [
    homebrew
    brews.mas
  ];

  den.aspects.darwin-base.darwin =
    { config, ... }:
    {
      imports = [
        inputs.determinate.darwinModules.default
      ];

      # Determinate Nix owns the Nix daemon and its configuration.
      # https://docs.determinate.systems/guides/nix-darwin/
      nix.enable = false;
      determinateNix = {
        enable = true;
        customSettings = {
          auto-optimise-store = true;
          # Trusted users are root-equivalent for the Nix daemon. Only the
          # primary user; on macOS `wheel` holds only root, and `admin` may
          # belong to an MDM account.
          trusted-users = [
            "root"
            config.system.primaryUser
          ];
        };
      };

      networking.computerName = config.networking.hostName;
      # Not managing system.defaults.smb.NetBIOSName: since macOS 27 activation
      # can no longer write /Library/Preferences/SystemConfiguration/
      # com.apple.smb.server (sandbox, even with Full Disk Access), which
      # aborts activation before /run/current-system is updated.
      security.pam.services.sudo_local.touchIdAuth = true;

      power = {
        sleep = {
          computer = "never";
          display = 10;
          harddisk = 10;
        };
        restartAfterFreeze = true;
      };

      system = {
        stateVersion = 6;
        configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

        # No startup chime
        startup.chime = false;
      };

      time.timeZone = "Europe/Zurich";
    };
}
