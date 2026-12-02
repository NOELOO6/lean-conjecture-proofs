#!/usr/bin/env bash
# Rebuild the prime ranks at the ends of the high quotient interval from pinned source.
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
  python3 "$proof_dir/counts/high-ranks/restore_sources.py" "$revision" "$kernel"
}
middle_inputs() {
  load_sources e8f3b21f604856bdf609fc7496baf01f07a202c1
  for step in prepare factor rank pairs rough freeze; do bash "$kernel/middle_stage.sh" "$step" "$1"; done
}
middle_inputs 13
load_sources 24aa391cd95e62cb293cc1b6c00b9f76b0672169
for step in prepare levels rough freeze; do bash "$kernel/middle_sparse_stage.sh" "$step" 13; done
load_sources 4b064ad949c48eb045d2157af3e431dc4156a177
for step in prepare factor index dense freeze; do bash "$kernel/high_anchors.sh" "$step" 15; done
load_sources 3f3a030bedd07d49882ad2a2e7eae051f2ca1b44
bash "$kernel/fast_hyper_stage.sh" 15 lookup
load_sources a3156134cb194cd412034116bf16550719ba8358
bash "$kernel/grid_stage.sh" prepare
for shard in {0..11}; do bash "$kernel/grid_stage.sh" shard "$shard" 12; done
bash "$kernel/grid_stage.sh" audit 12
middle_inputs 14
load_sources d3bdf28fab126cb2842af190631d5fa1c89c7a43
bash "$kernel/rank_anchor_stage.sh" 15 0 0
(cd "$kernel" && sha256sum --quiet -c "$proof_dir/counts/high-ranks/anchors/SHA256SUMS")
case "${1:-}" in
  --joined-census)
    bash "$proof_dir/counts/high-ranks/combined/replay_combined_census.sh" "$proof_dir" "${2:?supply the theorem module}"
    ;;
  --eight-losses)
    released="$proof_dir/counts/high-ranks/eight-losses"
    cp "$released/source/"* "$kernel/"
    bash "$kernel/high_loss_rank_stage.sh" 15 8
    (cd "$kernel" && sha256sum --quiet -c "$released/SHA256SUMS")
    ;;
  --ledger-lookups)
    released="$proof_dir/counts/high-ranks/ledger-lookups"
    cp "$released/source/"* "$kernel/"
    bash "$kernel/replay_published_lookups.sh" "$released"
    ;;
  --extended-anchors)
    released="$proof_dir/counts/high-ranks/extended-anchors"
    cp "$released/source/"* "$kernel/"
    CENSUS_ANCHOR_TILES=8192,12288,16384,24576,32768,49152,65536,98304,131072,196608,245760,283295 bash "$kernel/rank_anchor_stage.sh" 15 0 0
    (cd "$kernel" && sha256sum --quiet -c "$released/SHA256SUMS")
    ;;
  --interior-anchors|--sparse-census|--prime-lists)
    if [[ $1 == --prime-lists && ${2:-} =~ ^[0-9]+$ && ${3:-} =~ ^[1-9][0-9]*$ ]]; then
      offset=$2; count=$3
      published="$proof_dir/counts/high-ranks/prime-lists/$offset-$count"
      if [[ ${4:-} == --compatible ]]; then
        published="$proof_dir/counts/high-ranks/prime-lists/compatible/$offset-$count"
        test -f "$published/source/single_census_stage.sh"
      fi
      if [[ -f "$published/source/single_census_stage.sh" ]]; then
        mkdir -p "$RUNNER_TEMP/points"
        cp "$published/upper-points.txt" "$RUNNER_TEMP/points/"
        cp "$published/source/"* "$kernel/"
        bash "$kernel/single_census_stage.sh" "$offset" "$((offset+count))"
        (cd "$kernel" && sha256sum --quiet -c "$published/anchors/SHA256SUMS" && sha256sum --quiet -c "$published/leaf-SHA256SUMS" && sha256sum --quiet -c "$published/SHA256SUMS")
        exit 0
      fi
    fi
    tiles=0,128,512,1024,4096,8192
    released="$proof_dir/counts/high-ranks/interior-anchors"
    if [[ $1 == --prime-lists && ${2:-} =~ ^[0-9]+$ ]] && ((10#$2 >= 8192)); then
      tiles=8192,12288,16384,24576,32768,49152,65536,98304,131072,196608,245760,283295
      released="$proof_dir/counts/high-ranks/extended-anchors"
    fi
    cp "$released/source/"* "$kernel/"
    CENSUS_ANCHOR_TILES="$tiles" bash "$kernel/rank_anchor_stage.sh" 15 0 0
    (cd "$kernel" && sha256sum --quiet -c "$released/SHA256SUMS")
    if [[ $1 == --prime-lists ]]; then
      offset=${2:?supply the first published tile}; count=${3:?supply its tile count}
      [[ $offset =~ ^[0-9]+$ && $count =~ ^[1-9][0-9]*$ ]]
      published="$proof_dir/counts/high-ranks/prime-lists/$offset-$count"
      mkdir -p "$RUNNER_TEMP/points" "$RUNNER_TEMP/anchors" "$RUNNER_TEMP/gate" "$RUNNER_TEMP/all"
      cp "$published/upper-points.txt" "$RUNNER_TEMP/points/"
      cp "$RUNNER_TEMP/rank-anchors.tgz" "$RUNNER_TEMP/anchors/"
      cp "$published/source/"* "$kernel/"
      stage=positive_band_stage.sh
      if [[ -f "$published/source/packed_census_stage.sh" ]]; then stage=packed_census_stage.sh; fi
      bash "$kernel/$stage" prepare "$offset" "$count" 8
      cp "$RUNNER_TEMP/positive-gate.tgz" "$RUNNER_TEMP/gate/"
      for part in {0..7}; do
        # The hosted leaf jobs have independent workspaces.
        shard=$(mktemp -d "$scratch/shard.XXXXXXXX")
        mkdir -p "$shard/$(dirname "$kernel")"
        ln -s "$repo_dir/.lake" "$shard/.lake"
        for f in lakefile.toml lakefile.lean lean-toolchain lake-manifest.json; do
          if [[ -f "$f" ]]; then cp "$f" "$shard/"; fi
        done
        mkdir "$shard/$kernel"
        cp "$published/source/"* "$shard/$kernel/"
        (cd "$shard" && bash "$kernel/$stage" shard "$offset" "$count" 8 "$part")
        mkdir -p "$RUNNER_TEMP/all/positive-bounds-$part"
        mv "$RUNNER_TEMP/positive-part-$part.tgz" "$RUNNER_TEMP/all/positive-bounds-$part/"
        rm -rf -- "$shard"
      done
      if [[ -f "$published/source/bounded_$stage" ]]; then stage="bounded_$stage"; fi
      bash "$kernel/$stage" audit "$offset" "$count" 8
      (cd "$kernel" && sha256sum --quiet -c "$published/leaf-SHA256SUMS" && sha256sum --quiet -c "$published/SHA256SUMS")
    fi
    if [[ $1 == --sparse-census ]]; then
      offset=${2:?supply the first published tile}; count=${3:?supply its tile count}
      [[ $offset =~ ^[0-9]+$ && $count =~ ^[1-9][0-9]*$ ]]
      published="$proof_dir/counts/high-ranks/sparse-census/$offset-$count"
      mkdir -p "$RUNNER_TEMP/points" "$RUNNER_TEMP/anchors" "$RUNNER_TEMP/census"
      cp "$published/upper-points.txt" "$RUNNER_TEMP/points/upper-points.txt"
      cp "$RUNNER_TEMP/rank-anchors.tgz" "$RUNNER_TEMP/anchors/"
      cp "$published/source/"* "$kernel/"
      bash "$kernel/sparse_census_stage.sh" parts "$offset" "$count"
      (cd "$kernel" && sha256sum --quiet -c "$published/intervals/SHA256SUMS")
      cp "$RUNNER_TEMP/checked-census-$offset-$count.tgz" "$RUNNER_TEMP/census/"
      bash "$kernel/sparse_census_stage.sh" join "$offset" "$count"
      (cd "$kernel" && sha256sum --quiet -c "$published/SHA256SUMS")
      if [[ -f "$published/losses/SHA256SUMS" ]]; then
        (
          export LEAN_PATH="$GITHUB_WORKSPACE/$kernel:$(lake env printenv LEAN_PATH)"
          cd "$kernel"
          check() { lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean"; }
          python3 kernel_order.py UpperPrimeBand >upper-band-deps.txt
          while read -r m; do
            if [[ ! -s "$m.olean" || $m == JoinLossBands || $m == UpperPrimeBand ]]; then check "$m"; fi
          done <upper-band-deps.txt
          lo=$((11603927040+122880*offset)); hi=$((lo+122880*count))
          python3 render_upper_prime_band.py "$lo" "$hi" "$RUNNER_TEMP/points/upper-points.txt"
          for list in ConfirmedUpper*-files.txt; do
            while read -r m; do check "$m"; done <"$list"
          done
          sha256sum --quiet -c "$published/losses/SHA256SUMS"
        )
      fi
    fi
    ;;
  --cubic-leaves)
    released="$proof_dir/counts/high-ranks/cubic-leaves"
    cp "$released/source/"* "$kernel/"
    bash "$kernel/replay_terminal_inputs.sh"
    bash "$kernel/original_cubic_stage.sh" 15 0 0
    (cd "$kernel" && sha256sum --quiet -c "$released/SHA256SUMS")
    ;;
esac
