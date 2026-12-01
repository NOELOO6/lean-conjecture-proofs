#!/usr/bin/env bash
# Rebuild an original interval of least-prime-factor deletions below ten quadrillion.
# Requires a built checkout of this repository, Lean, Python 3, GNU time and g++.
set -euo pipefail
case "${1:-}" in 64-96|12000-12004) band=$1 ;; *) echo "Expected 64-96 or 12000-12004" >&2; exit 2 ;; esac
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
    7104502*|8190e35*|54ee473*|9ffb962*)
       python3 "$proof_dir/counts/16/direct/bands/restore_sources.py" "$revision" "$kernel" ;;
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
mkdir -p "$RUNNER_TEMP/grid200" "$RUNNER_TEMP/ref" "$RUNNER_TEMP/direct"
cp "$RUNNER_TEMP/grid-certified.tgz" "$RUNNER_TEMP/grid50.tgz"
load_sources 7104502524967db7ecefe53f3592ea74adc38c23
bash "$kernel/grid_extension_stage.sh" prepare
for part in {0..23}; do bash "$kernel/grid_extension_stage.sh" shard "$part" 24; done
bash "$kernel/grid_extension_stage.sh" audit 24
mv "$RUNNER_TEMP/grid-certified.tgz" "$RUNNER_TEMP/grid200/"
mv "$RUNNER_TEMP/grid50.tgz" "$RUNNER_TEMP/grid-certified.tgz"
middle_inputs 14
cert="$proof_dir/counts/16/direct/bands/$band"
refs="$proof_dir/counts/16/numerical/lower"
if [[ $band == 64-96 ]]; then
  cp "$refs/lower-12-204.answers" "$RUNNER_TEMP/ref/"
  edges=(64 66 70 74 78 82 86 90 94 96)
  for ((i=1;i<${#edges[@]};i++)); do
    a=${edges[i-1]}; b=${edges[i]}; name=direct-16-$a-$b
    load_sources 8190e3582133cd769b150b81111bb7190bdf3d6c
    export DAG_PACKET_SIZE=8
    bash "$kernel/grid_direct_stage.sh" 16 "$a" "$b"
    mkdir -p "$RUNNER_TEMP/direct/$name"
    mv "$RUNNER_TEMP/$name.tgz" "$RUNNER_TEMP/direct/$name/"
  done
  load_sources 54ee47384743d8e95654f4aaac4069691d0fe108
  bash "$kernel/join_lower_prime_partitions.sh" "${edges[@]}"
else
  cp "$refs/lower-11916-12300.answers" "$RUNNER_TEMP/ref/"
  load_sources 9ffb9625692a3fb2b8f6fcc97214c48bcdacadd2
  export DAG_PACKET_SIZE=8
  bash "$kernel/sample_indexed_stage.sh" 16 12000 12004
fi
(cd "$kernel" && sha256sum --quiet -c "$cert/SHA256SUMS")
