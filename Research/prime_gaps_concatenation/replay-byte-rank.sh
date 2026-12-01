#!/usr/bin/env bash
# Rebuild the two verified rank functions and compare them on identical original queries.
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
load_sources 4b064ad949c48eb045d2157af3e431dc4156a177
for step in prepare factor index dense freeze; do bash "$kernel/high_anchors.sh" "$step" 16; done
load_sources 3267e85fe3207804dfac46a5b73d2dd1a5a4c81b
bash "$kernel/fast_hyper_stage.sh" 16 lookup
middle_inputs 14
cert="$proof_dir/counts/16/packed-prime-rank"
cp "$cert/source/"* "$kernel/"
bash "$kernel/compact_byte_rank_stage.sh"
(cd "$kernel" && sha256sum --quiet -c "$cert/byte-rank.sha256")
