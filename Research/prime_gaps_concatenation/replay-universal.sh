#!/usr/bin/env bash
# Replay both exact conjecture negations conditional on the five high congruences.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
deps=$(cd "$repo_dir" && lake env printenv LEAN_PATH)
build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT
export LEAN_PATH="$build_dir:$deps"
cd "$repo_dir"
for module in Obstruction Boundary DecadeTable FastPower Pratt Interval Packets CoverTools End ModCounts ModEnd RegisteredForms FullRows FactorBench BatchProof FactorTree BatchRows ActualMod GapHints ResidueMask UniversalMask StrongWindow WindowChain ExtraRows UniversalChain Phi Meissel Pairs PhiWheel Legendre LowCounts FirstMillion PackedRank SieveWindow PrimeSegment SegmentCounter PrimeBits RankTree Oracle MeisselCounter FastLevels Span BoundaryMeissel Decimal7 Quotient8 FiveChecks LowSlope BatchChecks BatchHoles ExtraChecks ExtraHoles UniversalResult FiveRoots
do
  echo "Checking $module"
  lake env env LEAN_PATH="$LEAN_PATH" lean -R "$proof_dir" -j1 -s 65536 -o "$build_dir/$module.olean" "$proof_dir/$module.lean"
done
