#!/usr/bin/env bash
# Replay the confirmed hundred-billion endpoint using the pinned generator inputs.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
deps=$(cd "$repo_dir" && lake env printenv LEAN_PATH)
build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT
export LEAN_PATH="$build_dir:$deps"
lean_bin=$(cd "$repo_dir" && lake env which lean)
cd "$build_dir"
cp "$proof_dir/counts/11/"*.py .
compile_module() {
  local name=$1
  echo "Checking $name"
  "$lean_bin" -j1 -s 65536 -R . -o "$name.olean" "$name.lean"
}
cp "$proof_dir/Obstruction.lean" .
cp "$proof_dir/Boundary.lean" .
cp "$proof_dir/DecadeTable.lean" .
cp "$proof_dir/Phi.lean" .
cp "$proof_dir/Meissel.lean" .
cp "$proof_dir/Pairs.lean" .
cp "$proof_dir/PhiWheel.lean" .
cp "$proof_dir/Legendre.lean" .
cp "$proof_dir/PackedRank.lean" .
cp "$proof_dir/SieveWindow.lean" .
cp "$proof_dir/PrimeSegment.lean" .
cp "$proof_dir/SegmentCounter.lean" .
cp "$proof_dir/PrimeBits.lean" .
cp "$proof_dir/RankTree.lean" .
cp "$proof_dir/Oracle.lean" .
cp "$proof_dir/MeisselCounter.lean" .
cp "$proof_dir/FastLevels.lean" .
cp "$proof_dir/Frozen.lean" .
cp "$proof_dir/Losses.lean" .
cp "$proof_dir/BigBuffers.lean" .
cp "$proof_dir/RoughRank.lean" .
cp "$proof_dir/Cached.lean" .
cp "$proof_dir/Wheels.lean" .
cp "$proof_dir/Wheel13.lean" .
cp "$proof_dir/FlatRank.lean" .
cp "$proof_dir/FlatGlobal.lean" .
cp "$proof_dir/CacheLoss.lean" .
cp "$proof_dir/RoughTable.lean" .
cp "$proof_dir/SmallCache.lean" .
cp "$proof_dir/PrimeLists.lean" .
cp "$proof_dir/Triangular.lean" .
cp "$proof_dir/RangeOracle.lean" .
cp "$proof_dir/TriangleCounter.lean" .
cp "$proof_dir/Leaves.lean" .
cp "$proof_dir/HighPairs.lean" .
cp "$proof_dir/Bands.lean" .
cp "$proof_dir/PackedPrefixes.lean" .
cp "$proof_dir/PackedRange.lean" .
cp "$proof_dir/RoughRanges.lean" .
cp "$proof_dir/PhiDag.lean" .
cp "$proof_dir/DagPackets.lean" .
cp "$proof_dir/AssembleCount.lean" .
cp "$proof_dir/DagCount.lean" .
for m in Obstruction Boundary DecadeTable Phi Meissel Pairs PhiWheel Legendre PackedRank SieveWindow PrimeSegment SegmentCounter PrimeBits RankTree Oracle MeisselCounter FastLevels Frozen Losses BigBuffers RoughRank Cached Wheels Wheel13 FlatRank FlatGlobal CacheLoss RoughTable SmallCache PrimeLists Triangular RangeOracle TriangleCounter Leaves HighPairs Bands PackedPrefixes PackedRange RoughRanges PhiDag DagPackets AssembleCount DagCount; do compile_module "$m"; done
python3 render_ranges.py 11
python3 render_rough_ranges.py MillionRough 1048576 32768 1021
python3 render_dag.py 11 Range MillionRough 1048576 1021
python3 render_dag_end.py 11 Range
compile_module Range11Base
while IFS= read -r m; do compile_module "$m"; done <range11-rows.txt
compile_module Range11Table
while IFS= read -r m; do compile_module "$m"; done <range11-pairs.txt
while IFS= read -r m; do compile_module "$m"; done <MillionRough-rows.txt
compile_module MillionRoughTable
while IFS= read -r m; do compile_module "$m"; done <dag11-data.txt
compile_module Dag11Table
while IFS= read -r m; do compile_module "$m"; done <dag11-checks.txt
compile_module Dag11Phi
compile_module Dag11End
