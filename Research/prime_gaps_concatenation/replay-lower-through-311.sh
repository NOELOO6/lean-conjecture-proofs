#!/usr/bin/env bash
# Rebuild the first 52 prime losses at ten quadrillion from pinned source.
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
  case "$revision" in
    3267e85*|3c925ea*|acf5237*)
       python3 "$proof_dir/counts/16/direct/through-311/restore_sources.py" "$revision" "$kernel" ;;
    *) python3 "$proof_dir/counts/high-ranks/restore_sources.py" "$revision" "$kernel" ;;
  esac
}
middle_inputs() {
  load_sources e8f3b21f604856bdf609fc7496baf01f07a202c1
  for step in prepare factor rank pairs rough freeze; do bash "$kernel/middle_stage.sh" "$step" "$1"; done
}
middle_inputs 13
load_sources 24aa391cd95e62cb293cc1b6c00b9f76b0672169
for step in prepare levels rough freeze; do bash "$kernel/middle_sparse_stage.sh" "$step" 13; done
load_sources 4b064ad949c48eb045d2157af3e431dc4156a177
for step in prepare factor index dense freeze; do bash "$kernel/high_anchors.sh" "$step" 16; done
load_sources 3267e85fe3207804dfac46a5b73d2dd1a5a4c81b
bash "$kernel/fast_hyper_stage.sh" 16 lookup
load_sources a3156134cb194cd412034116bf16550719ba8358
bash "$kernel/grid_stage.sh" prepare
for shard in {0..11}; do bash "$kernel/grid_stage.sh" shard "$shard" 12; done
bash "$kernel/grid_stage.sh" audit 12
middle_inputs 14
load_sources 3c925ea3a958e4ac54579616f6828e992b41a5a5
bash "$kernel/direct_stage.sh" 16 12 32
mkdir -p "$RUNNER_TEMP/earlier" "$RUNNER_TEMP/later"
mv "$RUNNER_TEMP/direct-16-12-32.tgz" "$RUNNER_TEMP/earlier/"
bounds=(32 40 48 52 56 60 64)
for ((i=0;i<6;i++)); do
  load_sources acf523712a1bf519437cb3fce7b078b229f6f168
  a=${bounds[i]}; b=${bounds[i+1]}
  bash "$kernel/direct_stage.sh" 16 "$a" "$b"
  name=direct-16-$a-$b
  mkdir "$RUNNER_TEMP/later/$name"
  mv "$RUNNER_TEMP/$name.tgz" "$RUNNER_TEMP/later/$name/"
done
load_sources acf523712a1bf519437cb3fce7b078b229f6f168
bash "$kernel/join_direct_bands.sh"
(cd "$kernel" && sha256sum --quiet -c "$proof_dir/counts/16/direct/through-311/SHA256SUMS")
