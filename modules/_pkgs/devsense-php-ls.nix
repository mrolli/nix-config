# Devsense PHP language server (`phptools` in nvim-lspconfig).
#
# The npm package `devsense-php-ls` is only a Node wrapper that starts the
# native binary from a per-platform package; this derivation installs that
# binary directly. Update with `scripts/update-devsense-php-ls.sh [<version>]`,
# which sets `version` and `hash` (npm's sha512 integrity) and builds it.
{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "devsense-php-ls";
  version = "1.0.19686";

  src = fetchurl {
    url = "https://registry.npmjs.org/devsense-php-ls-darwin-arm64/-/devsense-php-ls-darwin-arm64-${finalAttrs.version}.tgz";
    hash = "sha512-r4ogENUCRwMfyGEZ162e2dR9FKfH+9XYCDT3kWgATcUDd5w5CBMI9A90+tSDDq1vod9q10K2oZJzFJITQ9Dkhg==";
  };

  sourceRoot = "package";

  # Prebuilt and code-signed; fixup (strip) would invalidate the signature.
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/libexec/devsense-php-ls $out/bin
    cp -R dist/. $out/libexec/devsense-php-ls/
    # The binary loads its dylibs and models from its own directory.
    cat > $out/bin/devsense-php-ls <<EOF
    #!/bin/sh
    exec $out/libexec/devsense-php-ls/devsense.php.ls "\$@"
    EOF
    chmod +x $out/bin/devsense-php-ls
    runHook postInstall
  '';

  meta = {
    description = "Devsense PHP language server";
    homepage = "https://www.devsense.com/";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "aarch64-darwin" ];
    mainProgram = "devsense-php-ls";
  };
})
