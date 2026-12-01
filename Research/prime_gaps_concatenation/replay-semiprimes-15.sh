#!/usr/bin/env bash
# Rebuild the complete quadrillion prime-rank queries and semiprime correction.
# Requires a built checkout of this repository, Lean, Python 3, GNU time and g++.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
export RUNNER_TEMP="$scratch/checkpoints"
export GITHUB_WORKSPACE="$scratch/build"
mkdir -p "$RUNNER_TEMP" "$GITHUB_WORKSPACE"
cd "$GITHUB_WORKSPACE"
ln -s "$repo_dir/.lake" .lake
for f in lakefile.toml lakefile.lean lean-toolchain lake-manifest.json; do
  if [[ -f "$repo_dir/$f" ]]; then cp "$repo_dir/$f" .; fi
done
kernel=Research/prime_gaps_concatenation/kernel
load_sources() {
  local revision=$1
  # Each phase receives the same clean kernel directory as its hosted run.
  if [[ -d "$kernel" ]]; then mv "$kernel" "$scratch/previous-$revision"; fi
  python3 "$proof_dir/counts/15/semiprimes/restore_sources.py" "$revision" "$kernel"
}
load_sources b716b50b1cca191ddb727d2babe0b8a4bb1bf61d
bash "$kernel/high_rank_stage.sh" prepare 15
for i in {0..2}; do bash "$kernel/high_rank_stage.sh" shard 15 "$i" 3; done
bash "$kernel/high_rank_stage.sh" join 15 3
load_sources e78066cacfefd1aca11bbec98869aa2ffe5c7fa8
bash "$kernel/high_pairs_stage.sh" 15 prepare 3
for i in {0..5}; do bash "$kernel/high_pairs_stage.sh" 15 shard 3 "$i" 6; done
bash "$kernel/high_pairs_stage.sh" 15 audit 3 6
cd "$kernel"
sha256sum --check "$proof_dir/counts/15/semiprimes/joins.sha256"
cmp Total15Result.lean "$proof_dir/counts/15/semiprimes/Total15Result.lean"
