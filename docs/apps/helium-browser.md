# Helium

<!-- BEGIN GENERATED: helium-browser -->
<!-- Generated from modules/aspects/apps/helium-browser.nix; edit the marked Nix block instead. -->
Install the Helium browser (Chromium-based) via Homebrew and tint it with
the user's theme.

The frame and tabs follow `theme.name`: the Chromium policy
`BrowserThemeColor` is set to the theme's background in Helium's defaults
domain `net.imput.helium`; Chromium derives the other shades from it.
Helium accepts it as a user-level policy (`helium://policy` shows it) and
reads it at start, so restart Helium after a theme switch. Helium's menu
then notes that the browser is managed. Light or dark still follows macOS.

See [BrowserThemeColor].

[BrowserThemeColor]: <https://chromeenterprise.google/policies/#BrowserThemeColor>
<!-- END GENERATED: helium-browser -->

<!-- GENERATED SOURCE: helium-browser -->
[Source: `modules/aspects/apps/helium-browser.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/helium-browser.nix)
<!-- END GENERATED SOURCE: helium-browser -->
