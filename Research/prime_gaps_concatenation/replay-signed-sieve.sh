#!/usr/bin/env bash
# Rebuild the signed-error path from the published graph and rank formulae.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
deps=$(cd "$repo_dir" && lake env printenv LEAN_PATH)
build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT
cd "$repo_dir"
export LEAN_PATH="$build_dir:$deps"
python3 "$proof_dir/counts/16/signed-tree/render_tree_error_pilot.py" "$proof_dir/counts/16/weighted-lower/pilot" "$build_dir/SignedTreePilot.lean"
cmp "$build_dir/SignedTreePilot.lean" "$proof_dir/counts/16/signed-tree/SignedTreePilot.lean"
while IFS= read -r path; do
  file="$proof_dir/$path"
  m=$(basename "$file" .lean)
  echo "Checking $m"
  lake env env LEAN_PATH="$LEAN_PATH" lean -j1 -M 7000 -s 65536 -R "$(dirname "$file")" -o "$build_dir/$m.olean" "$file"
done <"$proof_dir/counts/16/signed-tree/order.txt"
