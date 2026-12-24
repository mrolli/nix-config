# Homebrew Casks
#
# One nested aspect per app; include entries by name (`den.aspects.casks.<app>`).
# Move an app to its own aspect file once it needs configuration. See
# docs/design-patterns.md.
{ ... }:
{
  den.aspects.casks = {
    # Alfred application launcher and productivity software
    alfred.darwin.homebrew.casks = [ "alfred" ];
    appcleaner.darwin.homebrew.casks = [ "appcleaner" ];
    # Focusrite audio interface controller
    focusrite-control-2.darwin.homebrew.casks = [ "focusrite-control-2" ];
    # Chromium-based browser. Not themed: `BrowserThemeColor` set as a user
    # default is only a recommended policy, which Helium's own (grey) theme
    # choice overrides; see docs/themes.md.
    helium-browser.darwin.homebrew.casks = [ "helium-browser" ];
    # IINA media player
    iina.darwin.homebrew.casks = [ "iina" ];
    # ZSA keyboard layout viewer and flasher; no longer in the App Store
    keymapp.darwin.homebrew.casks = [ "keymapp" ];
    # Native Instruments installer and licensing tool
    native-access.darwin.homebrew.casks = [ "native-access" ];
    protonvpn.darwin.homebrew.casks = [ "protonvpn" ];
    raycast.darwin.homebrew.casks = [ "raycast" ];
    # Game distribution platform; nixpkgs' steam is Linux-only
    steam.darwin.homebrew.casks = [ "steam" ];
    # Open-source virtual modular synthesiser; the nixpkgs build targets Linux
    vcv-rack.darwin.homebrew.casks = [ "vcv-rack" ];
    windows-app.darwin.homebrew.casks = [ "windows-app" ];
  };
}
