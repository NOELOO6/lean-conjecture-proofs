#!/usr/bin/env bash
# Replay the signed initial sum and three separate intervals from the checked source revisions.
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
  if [[ -d "$kernel" ]]; then mv "$kernel" "$scratch/previous-$revision"; fi
  git -C "$repo_dir" archive "$revision" "$kernel" | tar xf -
}
load_sources e8f3b21f604856bdf609fc7496baf01f07a202c1
for step in prepare factor rank pairs rough freeze; do bash "$kernel/middle_stage.sh" "$step" 13; done
load_sources 4b064ad949c48eb045d2157af3e431dc4156a177
for step in prepare factor index dense freeze terms; do bash "$kernel/high_anchors.sh" "$step" 16; done
load_sources 3267e85fe3207804dfac46a5b73d2dd1a5a4c81b
bash "$kernel/high_shift_stage.sh" 16
(cd "$kernel" && sha256sum --quiet -c "$proof_dir/counts/16/bands/Shift16.sha256")
for step in lookup Top Bridge First; do bash "$kernel/fast_hyper_stage.sh" 16 "$step"; done
for band in Top Bridge First; do
  (cd "$kernel" && sha256sum --quiet -c "$proof_dir/counts/16/bands/Band16$band.sha256")
done
