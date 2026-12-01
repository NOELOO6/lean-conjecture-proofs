#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1;e=${TRACE_EXPONENT:-13}
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
case "$op" in
 generate)
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  g++ -std=c++20 -Wall -Wextra -O3 linked_trace.cpp -o linked-trace
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' python3 render_linked_trace.py . "$e" ./linked-trace
  parallel "dag${e}-data.txt"
  tar czf "$RUNNER_TEMP/linked-$e.tgz" -- Dag"$e"*.lean Dag"${e}"Data*.olean dag"$e"-*.txt Transfer"${e}"End.lean
  ;;
 prepare)
  if [[ "$e" == 14 ]]; then
    # The prime table is from a distinct build, so restore its generic dependencies first.
    tar xzf "$RUNNER_TEMP/pair-inputs-15.tgz" --wildcards '*.olean'
  fi
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  tar xzf "$RUNNER_TEMP/sieve-inputs.tgz"
  tar xzf "$RUNNER_TEMP/linked-$e.tgz"
  if [[ "$e" == 14 ]]; then
    tar xzf "$RUNNER_TEMP/grid-certified.tgz"
    for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace HintRoot SplitBatches; do check "$m"; done
    python3 -c 'from pathlib import Path; from render_atlas import make; make(Path.cwd(),14)'
    python3 replay_atlas_edges.py 14
    python3 split_trace_packets.py 14
    check Atlas14Table
  fi
  check "Dag${e}GapBase"
  if [[ "$e" == 14 ]]; then
    check "Dag${e}Table"
    check "Dag${e}Edges"
    check "$(tail -n 1 "dag${e}-checks.txt")"
  fi
  parallel "dag${e}-gap-checks.txt"
  check "Dag${e}GapResult"
  if [[ "$e" != 14 ]]; then check "Dag${e}Table"; fi
  check "$(head -n 1 "dag${e}-checks.txt")"
  if [[ "$e" != 14 ]]; then check "$(tail -n 1 "dag${e}-checks.txt")"; fi
  tar czf "$RUNNER_TEMP/linked-base.tgz" -- *.olean Dag"$e"*.lean dag"$e"-*.txt Transfer"${e}"End.lean
  ;;
 shard)
  shard=$2;parts=$3;tar xzf "$RUNNER_TEMP/linked-base.tgz"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "dag${e}-checks.txt" > groups.txt
  test -s groups.txt
  xargs -P 2 -n 1 bash -c 'set -eu; m=$1; if [[ -s $m.olean ]]; then exit 0; fi; echo "$m"; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <groups.txt
  sed 's/$/.olean/' groups.txt > compiled-files.txt
  tar czf "$RUNNER_TEMP/linked-${shard}-checked.tgz" -T compiled-files.txt
  ;;
 audit)
  parts=$2;tar xzf "$RUNNER_TEMP/linked-base.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/linked-${i}-checked.tgz"; done
  for wave in dag"${e}"-join*.txt; do if [[ -s "$wave" ]]; then parallel "$wave"; fi; done
  check "Dag${e}Phi"
  check "Transfer${e}End"
  ;;
esac
