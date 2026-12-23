# @doc id=github-copilot-cli target=docs/apps/github-copilot-cli.md
# Configure GitHub Copilot CLI.
#
# The package comes from nixpkgs-unstable. Settings are written to the XDG
# `settings.json`; the pinned Home Manager module currently targets
# `config.json`, while newer CLI releases read `settings.json`. Remove this
# compatibility override after the Home Manager module catches up.
#
# Instructions, agents, skills, and MCP servers come from the shared
# [AI tooling](ai.md) aspect.
#
# See the [Home Manager Copilot CLI options] and upstream [Copilot CLI
# configuration] reference for supported settings.
#
# [Home Manager Copilot CLI options]: <https://nix-community.github.io/home-manager/options.xhtml#opt-programs.github-copilot-cli.enable>
# [Copilot CLI configuration]: <https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-config-dir-reference>
# @enddoc
# Install and configure GitHub Copilot CLI using Home Manager
# https://nix-community.github.io/home-manager/options/home-manager/programs/github-copilot-cli.html
# https://github.com/sharkdp/bat
{
  den,
  inputs,
  ...
}:
{
  # Instructions, agents and skills shared with Claude Code.
  den.aspects.github-copilot-cli.includes = [ den.aspects.ai ];

  den.aspects.github-copilot-cli.homeManager =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      thisCfg = config.programs.github-copilot-cli;
    in
    {
      programs.github-copilot-cli = {
        enable = true;
        # copilot moves quickly; take it from nixpkgs-unstable
        package = (inputs.self.lib.unstablePkgs pkgs.stdenv.hostPlatform.system).github-copilot-cli;
        # Explicitly set config dir to XDG configuration, do not rely on preferXdgDirectories
        configDir = "${config.xdg.configHome}/copilot";

        # https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-config-dir-reference
        settings = {
          allowedUrls = [
            "https://id-unibe-ch.cachix.org"
            "https://learn.microsoft.com"
            "https://code.visualstudio.com"
            "https://registry.terraform.io"
            "https://docs.github.com"
            "https://portal.azure.com"
          ];
          enabledPlugins = {
            "azure@azure-skills" = true;
            "swift-mcp-development@awesome-copilot" = true;
          };
          extraKnownMarketplaces = {
            azure-skills = {
              source = {
                repo = "microsoft/azure-skills";
                source = "github";
              };
            };
          };
          ide = {
            autoConnect = false;
          };
          model = "auto";
          renderMarkdown = true;
          respectGitignore = true;
          screenReader = false;
          theme = "default";
        };
        enableMcpIntegration = true;
      };

      # Home Manager 26.05 writes these settings to config.json; newer Copilot
      # CLI releases read settings.json instead.
      # TODO: Remove after switching HomeManager to 26.11
      home.file."${thisCfg.configDir}/config.json".enable = lib.mkForce false;
      home.file."${thisCfg.configDir}/settings.json" =
        lib.mkIf (thisCfg.enable && thisCfg.settings != { })
          {
            source = (pkgs.formats.json { }).generate "github-copilot-cli-settings.json" (thisCfg.settings);
          };
    };
}
