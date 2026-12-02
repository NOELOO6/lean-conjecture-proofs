#!/usr/bin/env bash
# Rebuild the full rank oracle and semiprime sum from source in a built checkout.
set -euo pipefail
ulimit -s 65536
ulimit -Sn "$(ulimit -Hn)"
proof=$(cd "$(dirname "$0")" && pwd)
repo=$(git -C "$proof" rev-parse --show-toplevel)
src="$proof/counts/16/semiprimes"
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
export RUNNER_TEMP="$temp/checkpoints" GITHUB_WORKSPACE="$temp/build"
mkdir -p "$RUNNER_TEMP" "$GITHUB_WORKSPACE"
cd "$GITHUB_WORKSPACE"
ln -s "$repo/.lake" .lake
for file in lakefile.toml lakefile.lean lean-toolchain lake-manifest.json; do
  if [[ -f "$repo/$file" ]]; then cp "$repo/$file" .; fi
done
kernel="$GITHUB_WORKSPACE/Research/prime_gaps_concatenation/kernel"
mkdir -p "$kernel"
tar xzf "$src/prepare.tgz" -C "$kernel"
bash "$kernel/isolated_rank_stage.sh" prepare
tar xzf "$src/rank-and-queries.tgz" -C "$kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() {
  echo "Checking $1"
  lean -j1 -s 65536 -o "$1.olean" "$1.lean"
}
python3 render_tier_proofs.py 16
check Word16TierJoin
# The hosted run partitioned these independent rows into eighteen shards.
while read -ra recipe; do
  for module in "${recipe[@]}"; do
    if [[ ! -s "$module.olean" ]]; then check "$module"; fi
  done
done < word16-recipes.txt
check Word16Table
check PairGroups
python3 render_pair_total.py 16
sha256sum --quiet -c "$src/joins.sha256"
while read -r module; do check "$module"; done <word16-pairs.txt
while read -r module; do check "$module"; done <pair-total-16-groups.txt
check Total16Result
cp "$proof/counts/16/signed-tree/SemiprimeEndpoint.lean" "$src/CheckedPairs16.lean" .
check SemiprimeEndpoint
check CheckedPairs16
