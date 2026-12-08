# @doc id=azure target=docs/apps/azure.md
# Install the Azure command-line tooling.
#
# The [Azure CLI] (`az`) and its extensions come from nixpkgs-unstable, as
# Microsoft releases often; extensions are declared here instead of installed
# with `az extension add`. [kubelogin] (Azure variant) provides Entra ID
# credentials to `kubectl` for AKS clusters.
#
# On Darwin, the [Azure Developer CLI] (`azd`) and the [Azure Functions Core
# Tools] (`func`) come from Microsoft's Homebrew taps: `azd` is not in nixpkgs,
# and nixpkgs lags far behind on `func`.
#
# [Azure CLI]: <https://learn.microsoft.com/cli/azure/>
# [Azure Developer CLI]: <https://learn.microsoft.com/azure/developer/azure-developer-cli/>
# [Azure Functions Core Tools]: <https://learn.microsoft.com/azure/azure-functions/functions-run-local>
# [kubelogin]: <https://azure.github.io/kubelogin/>
# @enddoc
{ inputs, ... }:
{
  den.aspects.azure = {
    darwin.homebrew = {
      # Trust whole taps: upgrading a versioned formula (`…@4`) also loads its
      # unversioned sibling from the same tap.
      taps = [
        {
          name = "azure/azd";
          trusted = true;
        }
        {
          name = "azure/functions";
          trusted = true;
        }
      ];
      brews = [
        "azure/azd/azd"
        "azure/functions/azure-functions-core-tools@4"
      ];
    };

    homeManager =
      { pkgs, ... }:
      let
        unstable = inputs.self.lib.unstablePkgs pkgs.stdenv.hostPlatform.system;
      in
      {
        home.packages = [
          (unstable.azure-cli.withExtensions (
            with unstable.azure-cli.extensions;
            [
              devcenter
              k8s-extension
              log-analytics
              ssh
            ]
          ))
          pkgs.kubelogin
        ];
      };
  };
}
