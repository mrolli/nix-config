# @doc id=azure target=docs/apps/azure.md
# Install the Azure command-line tooling.
#
# The [Azure CLI] (`az`) and its extensions come from nixpkgs-unstable, as
# Microsoft releases often; extensions are declared here instead of installed
# with `az extension add`. [kubelogin] (Azure variant) provides Entra ID
# credentials to `kubectl` for AKS clusters.
#
# On Darwin, the [Azure Developer CLI] (`azd`), [Bicep] (`bicep`) and the [Azure
# Functions Core Tools] (`func`) come from Microsoft's Homebrew taps: `azd` is
# not in nixpkgs, and nixpkgs lags behind on `bicep` and `func`.
#
# [Azure CLI]: <https://learn.microsoft.com/cli/azure/>
# [Azure Developer CLI]: <https://learn.microsoft.com/azure/developer/azure-developer-cli/>
# [Azure Functions Core Tools]: <https://learn.microsoft.com/azure/azure-functions/functions-run-local>
# [Bicep]: <https://learn.microsoft.com/azure/azure-resource-manager/bicep/>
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
          name = "azure/bicep";
          trusted = true;
        }
        {
          name = "azure/functions";
          trusted = true;
        }
      ];
      brews = [
        "azure/azd/azd"
        "azure/bicep/bicep"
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

        # Make `az bicep` and `az deployment` use the bicep on PATH instead of
        # downloading their own copy into ~/.azure/bin.
        home.sessionVariables.AZURE_BICEP_USE_BINARY_FROM_PATH = "true";
      };
  };
}
