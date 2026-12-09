# azure

<!-- BEGIN GENERATED: azure -->
<!-- Generated from modules/aspects/apps/azure.nix; edit the marked Nix block instead. -->
Install the Azure command-line tooling.

The [Azure CLI] (`az`) and its extensions come from nixpkgs-unstable, as
Microsoft releases often; extensions are declared here instead of installed
with `az extension add`. [kubelogin] (Azure variant) provides Entra ID
credentials to `kubectl` for AKS clusters.

On Darwin, the [Azure Developer CLI] (`azd`), [Bicep] (`bicep`) and the [Azure
Functions Core Tools] (`func`) come from Microsoft's Homebrew taps: `azd` is
not in nixpkgs, and nixpkgs lags behind on `bicep` and `func`.

[Azure CLI]: <https://learn.microsoft.com/cli/azure/>
[Azure Developer CLI]: <https://learn.microsoft.com/azure/developer/azure-developer-cli/>
[Azure Functions Core Tools]: <https://learn.microsoft.com/azure/azure-functions/functions-run-local>
[Bicep]: <https://learn.microsoft.com/azure/azure-resource-manager/bicep/>
[kubelogin]: <https://azure.github.io/kubelogin/>
<!-- END GENERATED: azure -->

<!-- GENERATED SOURCE: azure -->
[Source: `modules/aspects/apps/azure.nix`](https://github.com/mrolli/nix-config/blob/HEAD/modules/aspects/apps/azure.nix)
<!-- END GENERATED SOURCE: azure -->
