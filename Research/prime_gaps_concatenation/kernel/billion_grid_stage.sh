#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1;parts=64;n=Grid1000
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5700 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
tar xzf "$RUNNER_TEMP/inputs.tgz"
tar xzf "$RUNNER_TEMP/grid-certified.tgz"
run_tiles() {
  while read -r j; do
    check "${n}Data$j"
    grep -E "^${n}Tile${j}At" "${n}-checks.txt" > groups.txt
    parallel groups.txt
    check "${n}Tile$j"
  done < billion-tiles.txt
}
case "$op" in
 prepare)
  g++ -std=c++20 -Wall -Wextra -O3 least_grid.cpp -o least-grid
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' ./least-grid 32768 8188 7071 least-grid.bin
  python3 grid_packets.py least-grid.bin "$RUNNER_TEMP/grid-packets" 1640 "$parts"
  python3 billion_grid.py least-grid.bin extremes
  run_tiles
  ;;
 shard)
  id=$2
  python3 billion_grid.py "$RUNNER_TEMP/packet-$id.bin" shard
  run_tiles
  while read -r j; do
    echo "${n}Data$j.olean";echo "${n}Tile$j.olean"
    grep -E "^${n}Tile${j}At" "${n}-checks.txt" | sed 's/$/.olean/'
  done <billion-tiles.txt >compiled.txt
  tar czf "$RUNNER_TEMP/checked-$id.tgz" -T compiled.txt
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/grid200/grid-certified.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/all/billion-checked-$i/checked-$i.tgz"; done
  python3 billion_grid.py "$RUNNER_TEMP/header.bin" audit
  for f in "${n}"-join*.txt; do parallel "$f"; done
  check "${n}Table"
  # Split the final table from the already archived tile certificates.
  cat "${n}"-join*.txt "${n}"-end.txt | sed 's/$/.olean/' > joins.txt
  tar czf "$RUNNER_TEMP/billion-joins.tgz" -T joins.txt
  ;;
esac
