#!/usr/bin/env bash
# Rebuild the three numerical oracles and the trillion endpoint from pinned source.
# Requires a built checkout of this repository, Lean, Python 3, GNU time and g++.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
export RUNNER_TEMP="$scratch/checkpoints"
export GITHUB_WORKSPACE="$scratch/build"
mkdir -p "$RUNNER_TEMP/trillion" "$GITHUB_WORKSPACE"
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
  python3 "$proof_dir/counts/12/restore_sources.py" "$revision" "$kernel"
}
load_sources da455ddf3665291097155e89225841387b2461c2
for step in generic generate factor rank pairs rough checkpoint; do
  bash "$kernel/endpoint_stage.sh" "$step" 12 2
done
mv "$RUNNER_TEMP/checked-inputs.tgz" "$RUNNER_TEMP/trillion/checked-inputs.tgz"
load_sources 252e11a8934f7c19337c82279dfa3d6c0826c9d1
for step in prepare levels rough freeze; do bash "$kernel/sparse_endpoint.sh" "$step" 12; done
mv "$RUNNER_TEMP/sieve-inputs.tgz" "$RUNNER_TEMP/trillion/sieve-inputs.tgz"
load_sources e8f3b21f604856bdf609fc7496baf01f07a202c1
for step in prepare factor rank pairs rough freeze; do bash "$kernel/middle_stage.sh" "$step" 13; done
load_sources e5b4e71db54bbbbdb7966d96694fbd413e34b010
bash "$kernel/shared_dag_stage.sh" prepare
for shard in {0..5}; do bash "$kernel/shared_dag_stage.sh" shard "$shard" 6; done
bash "$kernel/shared_dag_stage.sh" audit 6
