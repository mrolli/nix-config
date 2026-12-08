# Mac App Store apps that need nothing but installation.
#
# One nested aspect per app; include entries by name (`den.aspects.mas.<app>`).
# Move an app to its own aspect file once it needs configuration. See
# docs/design-patterns.md.
{ ... }:
{
  den.aspects.mas = {
    # Ad blocker for Safari
    adguard-mini.darwin.homebrew.masApps."AdGuard Mini" = 1440147259;
    # Disk throughput benchmark
    blackmagic-disk-speed-test.darwin.homebrew.masApps."Blackmagic Disk Speed Test" = 425264550;
    # Secret Server credential filler for Safari (work)
    delinea-password-filler.darwin.homebrew.masApps."Delinea Web Password Filler" = 1543686606;
    # Personal finance manager
    ifinance.darwin.homebrew.masApps."iFinance 5" = 1500241909;
    # ZSA keyboard layout viewer and flasher
    keymapp.darwin.homebrew.masApps."ZSA Keymapp" = 6472865291;
    # Apple digital audio workstation
    logic-pro.darwin.homebrew.masApps."Logic Pro" = 634148309;
    # Apple hardware reference database
    mactracker.darwin.homebrew.masApps.Mactracker = 430255202;
    # Disk usage visualisation tool
    purple-tree.darwin.homebrew.masApps."Purple Tree" = 764936294;
    # Remote management of Macs on the network
    remote-desktop.darwin.homebrew.masApps."Apple Remote Desktop" = 409907375;
  };
}
