# @doc id=azure target=docs/apps/azure.md
# Install the Azure command-line tooling.
#
# The [Azure CLI] (`az`) and its extensions come from nixpkgs-unstable, as
# Microsoft releases often; extensions are declared here instead of installed
# with `az extension add`.
#
# On Darwin, the [Azure Developer CLI] (`azd`) comes from Microsoft's Homebrew
# tap, as it is not in nixpkgs.
#
# [Azure CLI]: <https://learn.microsoft.com/cli/azure/>
# [Azure Developer CLI]: <https://learn.microsoft.com/azure/developer/azure-developer-cli/>
# @enddoc
{ inputs, ... }:
{
  den.aspects.azure = {
    darwin.homebrew = {
      taps = [ "azure/azd" ];
      brews = [ "azure/azd/azd" ];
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
        ];
      };
  };
}
