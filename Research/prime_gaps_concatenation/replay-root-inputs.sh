#!/usr/bin/env bash
# Replay the implication from the exact decimal prime counts to both registered negations.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
deps=$(cd "$repo_dir" && lake env printenv LEAN_PATH)
build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT
export LEAN_PATH="$build_dir:$deps"
cd "$repo_dir"
for module in Obstruction Boundary DecadeTable FastPower Pratt Interval Packets CoverTools End RegisteredForms FullRows FactorBench BatchProof FactorTree BatchRows ActualMod GapHints FullCover BatchChecks BatchHoles FullResult
do
  echo "Checking $module"
  lake env env LEAN_PATH="$LEAN_PATH" lean -R "$proof_dir" -j1 -s 65536 -o "$build_dir/$module.olean" "$proof_dir/$module.lean"
done
