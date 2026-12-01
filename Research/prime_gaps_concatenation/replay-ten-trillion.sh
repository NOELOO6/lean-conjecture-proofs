#!/usr/bin/env bash
# Rebuild the exact ten-trillion endpoint from pinned source.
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
  if [[ -d "$kernel" ]]; then mv "$kernel" "$(mktemp -d "$scratch/previous.XXXXXXXX")/kernel"; fi
  python3 "$proof_dir/counts/13/restore_sources.py" "$revision" "$kernel"
}
middle_inputs() {
  load_sources e8f3b21f604856bdf609fc7496baf01f07a202c1
  for step in prepare factor rank pairs rough freeze; do bash "$kernel/middle_stage.sh" "$step" "$1"; done
}
middle_inputs 13
load_sources 24aa391cd95e62cb293cc1b6c00b9f76b0672169
for step in prepare levels rough freeze; do bash "$kernel/middle_sparse_stage.sh" "$step" 13; done
load_sources f274f0387d57e19166ea1fa914c85da2fbe1c380
bash "$kernel/linked_dag_stage.sh" generate
middle_inputs 14
load_sources 346d0c3de46b7812751939f8cc78099867bf2e19
bash "$kernel/linked_dag_stage.sh" prepare
for shard in {0..11}; do bash "$kernel/linked_dag_stage.sh" shard "$shard" 12; done
python3 "$proof_dir/counts/13/restore_sources.py" 4b0b5c29d2aaee718ed2a67817116ca4948a104c "$scratch/repair"
cp "$scratch/repair/"* "$kernel/"
bash "$kernel/repair_decimal_stage.sh" 13 12
(cd "$kernel" && sha256sum --quiet -c "$proof_dir/counts/13/checked/SHA256SUMS")
