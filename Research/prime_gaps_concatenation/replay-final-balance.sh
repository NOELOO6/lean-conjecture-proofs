#!/usr/bin/env bash
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
cd "$repo_dir"
deps=$(lake env printenv LEAN_PATH)
for m in Obstruction Boundary DecadeTable ModCounts FiveChecks FourChecks ThreeChecks EndpointResidues UpperChecks Beyond13 ResidueBalance; do
  echo "Checking $m"
  lake env env LEAN_PATH="$build:$deps" lean -R "$proof_dir" -j1 -s 65536 -o "$build/$m.olean" "$proof_dir/$m.lean"
done
