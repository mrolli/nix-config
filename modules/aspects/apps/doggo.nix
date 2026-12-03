# Install and configure doggo, a DNS client for humans
# https://github.com/mr-karan/doggo
#
# Taken from nixpkgs-unstable: config file support needs doggo >= 1.4, the
# pinned stable channel ships 1.1.x. Zsh completions come with the package.
#
# Config keys are doggo's long flag names; precedence is
# flag defaults < config file < DOGGO_* env vars < command line flags.
{ inputs, ... }:
{
  den.aspects.doggo.homeManager =
    { pkgs, ... }:
    {
      home.packages = [
        (inputs.self.lib.unstablePkgs pkgs.stdenv.hostPlatform.system).doggo
      ];

      xdg.configFile."doggo/config.toml".source = (pkgs.formats.toml { }).generate "doggo-config.toml" {
        time = true;
        timeout = "5s";
      };
    };
}
