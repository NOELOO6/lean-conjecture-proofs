#!/usr/bin/env bash
# Certify the exact number of primes strictly below ten billion.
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
for module in Obstruction Boundary DecadeTable Phi Meissel Pairs PhiWheel Legendre PackedRank SieveWindow PrimeSegment SegmentCounter PrimeBits RankTree Oracle MeisselCounter FastLevels Span BoundaryMeissel Frozen Losses BigBuffers RoughRank Cached Wheels Wheel13 FlatRank FlatGlobal CacheLoss RoughTable SmallCache AssembleCount
do
  compile_module "$proof_dir/$module.lean"
done
while IFS= read -r module; do
  compile_module "$proof_dir/counts/10/$module.lean"
done <"$proof_dir/counts/10/order.txt"
