#!/usr/bin/env bash
set -euo pipefail
op=$1
e=$2
a=2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 7000 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
stage() { (cd "$GITHUB_WORKSPACE"; bash "$kernel/endpoint_stage.sh" "$1" "$e" "$a"); }
case "$op" in
 prepare)
  python3 kernel_order.py SegmentedRough WheelSweep ListedQueries IndexWalk LazyRow DagCount SmallCache > generic.txt
  while read -r m; do check "$m"; done <generic.txt
  g++ -O3 -Wall -o wheel-hints wheel_hints.cpp
  python3 render_wheel.py "$e" "$a" compact
  python3 render_rough_wheel.py SegmentRough 9 32768 1021 24
  python3 render_lmo.py "$e" SegmentRough "$a"
  python3 render_dag_end.py "$e" Word Lmo "$a"
  ;;
 factor) stage factor ;;
 rank) stage rank ;;
 pairs) stage pairs ;;
 rough)
  for wave in SegmentRough-wave*.txt; do parallel "$wave"; done
  parallel SegmentRough-access.txt
  check SegmentRoughTable
  ;;
 freeze)
  check "Lmo${e}Table"
  tar czf "$RUNNER_TEMP/inputs.tgz" -- *.olean Lmo"${e}"*.lean Lmo"${e}"-rows.txt
  ;;
 leaves)
  shard=$3;parts=$4;tar xzf "$RUNNER_TEMP/inputs.tgz"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "Lmo${e}-rows.txt" > leaves.txt
  test -s leaves.txt
  parallel leaves.txt
  sed 's/$/.olean/' leaves.txt > outputs.txt
  tar czf "$RUNNER_TEMP/leaves-${shard}.tgz" -T outputs.txt
  ;;
 audit)
  parts=$3;tar xzf "$RUNNER_TEMP/inputs.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/leaves-${i}.tgz"; done
  check "Lmo${e}Phi"
  check "Lmo${e}End"
  ;;
esac
