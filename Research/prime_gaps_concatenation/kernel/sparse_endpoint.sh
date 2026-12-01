#!/usr/bin/env bash
# Replay the signed arithmetic from immutable, already checked numerical inputs.
set -euo pipefail
op=$1;e=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
serial() { while read -r m; do check "$m"; done <"$1"; }
parallel() { xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/trillion/checked-inputs.tgz"
  for m in RoughWheel SegmentedRough ClippedSweep PrimePanels PartialPanels DensePrimeRanks ClusteredSlices ClusterHint RootBound; do check "$m"; done
  g++ -O3 -Wall -o wheel-hints wheel_hints.cpp
  python3 render_wheel.py 12 2 compact
  python3 render_sparse_rough.py 12 20000 1048576 50000000 4
  python3 -c 'from render_lmo import generate;generate(12,"Extra12",2,True,None,True,16,128)'
  python3 render_dag_end.py 12 Word Lmo 2
  ;;
 levels) parallel "Extra${e}-levels.txt" ;;
 rough)
  parallel "Extra${e}-tiles.txt"
  parallel "Extra${e}-ranges.txt"
  parallel "Extra${e}-access.txt"
  serial "Extra${e}-table.txt"
  ;;
 freeze)
  parallel "Lmo${e}-dense-base-data.txt"
  serial "Lmo${e}-dense-base-end.txt"
  parallel "Lmo${e}-dense-checks.txt"
  serial "Lmo${e}-dense-final.txt"
  check "Lmo${e}Table"
  tar czf "$RUNNER_TEMP/sieve-inputs.tgz" -- *.olean Lmo"${e}"*.lean Lmo"${e}"-recipes.txt
  ;;
 leaves)
  shard=$3;parts=$4;tar xzf "$RUNNER_TEMP/sieve-inputs.tgz"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "Lmo${e}-recipes.txt" > recipes.txt
  test -s recipes.txt
  xargs -d '\n' -P 2 -n 1 bash -c 'set -eu; for m in $1; do echo "$m"; lean -j1 -M 6000 -s 65536 -o "$m.olean" "$m.lean" || exit 255; done' _ <recipes.txt
  tr ' ' '\n' <recipes.txt | sed '/^$/d; s/$/.olean/' > checked-files.txt
  tar czf "$RUNNER_TEMP/sieve-${shard}.tgz" -T checked-files.txt
  ;;
 audit)
  parts=$3;tar xzf "$RUNNER_TEMP/sieve-inputs.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/sieve-${i}.tgz"; done
  check "Lmo${e}Phi"
  check "Lmo${e}End"
  ;;
esac
