# Install and configure git using Home Manager
# https://nix-community.github.io/home-manager/options/home-manager/programs/git.html
# https://github.com/sharkdp/bat
{ ... }:
{
  den.aspects.github-cli.homeManager = {
    programs.gh = {
      enable = true;
      # gh is git's credential helper for these hosts.
      gitCredentialHelper.hosts = [
        "https://github.com"
        "https://gist.github.com"
        "https://github.unibe.ch"
      ];
      settings = {
        # What protocol to use when performing git operations. Supported values: ssh, https
        git_protocol = "https";
        # When to interactively prompt. This is a global config that cannot be overridden by hostname. Supported values = "enabled, disabled";
        prompt = "enabled";
        # Aliases allow you to create nicknames for gh commands
        aliases = {
          iv = "issue view";
          ie = "issue edit";
          id = "issue develop -c";
          co = "pr checkout";
          pv = "pr view";
          unistatus = "status -e betriebsam/betriebsam-tech -e betriebsam/arai -e betriebsam/otpmapper -e betriebsam/access-hub";
        };
        version = "1";
      };
    };
  };
}
