#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: scripts/update-devsense-php-ls.sh [<version>]

Pins modules/_pkgs/devsense-php-ls.nix to <version> of the npm package
devsense-php-ls-darwin-arm64 (default: the latest version), using npm's
published sha512 integrity as the hash, then builds the package.
EOF
}

case "${1:-}" in
  -h | --help)
    usage
    exit 0
    ;;
esac

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
pkg_file="$repo_dir/modules/_pkgs/devsense-php-ls.nix"
npm_pkg="devsense-php-ls-darwin-arm64"

for cmd in npm nix; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "error: $cmd not found" >&2
    exit 1
  fi
done

version="${1:-$(npm view "$npm_pkg" version)}"
integrity="$(npm view "$npm_pkg@$version" dist.integrity)"
if [[ ! "$integrity" =~ ^sha512-[A-Za-z0-9+/]+=*$ ]]; then
  echo "error: no sha512 integrity for $npm_pkg@$version: '$integrity'" >&2
  exit 1
fi

current="$(sed -n 's/^  version = "\(.*\)";$/\1/p' "$pkg_file")"
if [[ "$current" == "$version" ]]; then
  echo "devsense-php-ls is already at $version"
  exit 0
fi

sed -i.bak \
  -e "s|^  version = \".*\";\$|  version = \"$version\";|" \
  -e "s|^    hash = \"sha512-.*\";\$|    hash = \"$integrity\";|" \
  "$pkg_file"
rm -f "$pkg_file.bak"

echo "devsense-php-ls: $current -> $version"
nix build --no-link --print-out-paths --impure --expr "
  let
    flake = builtins.getFlake \"$repo_dir\";
    pkgs = import flake.inputs.nixpkgs {
      system = \"aarch64-darwin\";
      config.allowUnfree = true;
    };
  in
  pkgs.callPackage $pkg_file { }
"
