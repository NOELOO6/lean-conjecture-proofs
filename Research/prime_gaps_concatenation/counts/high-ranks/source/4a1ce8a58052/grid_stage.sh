#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
op=$1;name=Grid50;tiles=410;end=$((tiles-1))
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; /usr/bin/time -f "elapsed=%e memoryKiB=%M" lean -j1 -M 5900 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
serial() { while read -r m; do check "$m"; done <"$1"; }
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  for m in ClippedSweep PrimePanels PartialPanels SweepFamilies RoughGrid RoughBlocks; do check "$m"; done
  g++ -std=c++20 -Wall -Wextra -O3 least_grid.cpp -o least-grid
  ./least-grid 32768 "$tiles" 7071 least-grid.bin
  python3 render_grid_blocks.py least-grid.bin "$name" SegmentRough
  parallel "$name-families.txt"
  serial "$name-base.txt"
  parallel "$name-family-checks.txt"
  serial "$name-family-end.txt"
  for j in 0 "$end"; do
    check "${name}Data$j"
    grep -E "^${name}Tile${j}At" "$name-checks.txt" > groups.txt
    parallel groups.txt
    check "${name}Tile$j"
  done
  tar czf "$RUNNER_TEMP/grid-base.tgz" -- *.olean "${name}"*.lean "${name}"-*.txt
  ;;
 shard)
  shard=$2;parts=$3;tar xzf "$RUNNER_TEMP/grid-base.tgz"
  for ((j=shard;j<tiles;j+=parts)); do
    if [[ -s "${name}Tile$j.olean" ]]; then continue; fi
    check "${name}Data$j"
    grep -E "^${name}Tile${j}At" "$name-checks.txt" > groups.txt
    parallel groups.txt
    check "${name}Tile$j"
  done
  for ((j=shard;j<tiles;j+=parts)); do
    echo "${name}Data$j.olean";echo "${name}Tile$j.olean"
    grep -E "^${name}Tile${j}At" "$name-checks.txt" | sed 's/$/.olean/'
  done > checked.txt
  tar czf "$RUNNER_TEMP/grid-${shard}.tgz" -T checked.txt
  ;;
 audit)
  parts=$2;tar xzf "$RUNNER_TEMP/grid-base.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/grid-${i}.tgz"; done
  for f in "${name}"-join*.txt; do parallel "$f"; done
  check "${name}Table"
  tar czf "$RUNNER_TEMP/grid-certified.tgz" -- "${name}"*.olean SweepFamilies.olean RoughGrid.olean RoughBlocks.olean PartialPanels.olean PrimePanels.olean ClippedSweep.olean
  ;;
esac
