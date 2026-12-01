#!/usr/bin/env bash
# Certify the segmented partial-sieve and prime-panel example at one hundred thousand.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
deps=$(cd "$repo_dir" && lake env printenv LEAN_PATH)
build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT
export LEAN_PATH="$build_dir:$deps"
cd "$repo_dir"
compile_module() {
  local source=$1
  local module
  module=$(basename "$source" .lean)
  echo "Checking $module"
  lake env env LEAN_PATH="$LEAN_PATH" lean -R "$(dirname "$source")" -j1 -s 65536 -o "$build_dir/$module.olean" "$source"
}
while IFS= read -r source; do
  compile_module "$proof_dir/$source"
done <"$proof_dir/counts/segmented-pilot/order.txt"
