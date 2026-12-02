#!/usr/bin/env bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
repo=$(git -C "$src" rev-parse --show-toplevel)
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
cd "$build"
tar xzf "$src/prime-weight-source-data.tgz"
sha256sum --quiet -c SHA256SUMS
tar xzf "$src/kernel.tgz"
python3 render_prime_weight_planes.py . . --group 12
sha256sum --quiet -c "$src/weighted-pages.sha256"
python3 kernel_missing.py PrimePlane99521945Total > modules.txt
cd "$repo"
deps=$(lake env printenv LEAN_PATH)
while read -r m; do
  lake env env LEAN_PATH="$build:$deps" lean -j1 -M 6200 -s 65536 -R "$build" -o "$build/$m.olean" "$build/$m.lean"
done < "$build/modules.txt"
