# @doc id=helium-browser target=docs/apps/helium-browser.md
# Install the Helium browser (Chromium-based) via Homebrew and tint it with
# the user's theme.
#
# The frame and tabs follow `theme.name`: the Chromium policy
# `BrowserThemeColor` is set to the theme's background in Helium's defaults
# domain `net.imput.helium`; Chromium derives the other shades from it.
# Helium accepts it as a user-level policy (`helium://policy` shows it) and
# reads it at start, so restart Helium after a theme switch. Helium's menu
# then notes that the browser is managed. Light or dark still follows macOS.
#
# See [BrowserThemeColor].
#
# [BrowserThemeColor]: <https://chromeenterprise.google/policies/#BrowserThemeColor>
# @enddoc
{ ... }:
{
  den.aspects.helium-browser = {
    darwin.homebrew.casks = [ "helium-browser" ];

    homeManager =
      { config, ... }:
      {
        targets.darwin.defaults."net.imput.helium".BrowserThemeColor = "#${config.theme.current.colors.bg}";
      };
  };
}
