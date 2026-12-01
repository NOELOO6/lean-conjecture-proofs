#!/usr/bin/env bash
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
src="$proof_dir/counts/16/weighted-lower"
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
cd "$repo_dir"
deps=$(lake env printenv LEAN_PATH)
python3 "$src/render_weighted_prime_pilot.py" "$src/pilot" "$build/WeightedPrimePilot.lean"
cmp "$build/WeightedPrimePilot.lean" "$src/WeightedPrimePilot.lean"
for m in WeightedSieveGraph PrimeWeightSum PrimeWeightBlocks WeightedPrimePilot; do
  lake env env LEAN_PATH="$build:$deps" lean -R "$src" -j1 -s 65536 -o "$build/$m.olean" "$src/$m.lean"
done
c++ -std=c++20 -O2 -Wall -Wextra "$src/profile_weighted_lower.cpp" -o "$build/measure"
"$build/measure" "$src/pilot" 999 > "$build/pilot.txt"
cmp "$src/pilot.txt" "$build/pilot.txt"
