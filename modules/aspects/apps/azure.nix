# @doc id=azure target=docs/apps/azure.md
# Install the Azure command-line tooling.
#
# The [Azure CLI] (`az`) and its extensions come from nixpkgs-unstable, as
# Microsoft releases often; extensions are declared here instead of installed
# with `az extension add`.
#
# [Azure CLI]: <https://learn.microsoft.com/cli/azure/>
# @enddoc
{ inputs, ... }:
{
  den.aspects.azure = {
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
