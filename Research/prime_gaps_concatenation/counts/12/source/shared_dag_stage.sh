#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
op=$1;e=12
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  tar xzf "$RUNNER_TEMP/trillion/sieve-inputs.tgz"
  python3 render_shared_dag.py
  parallel "dag${e}-data.txt"
  check "Dag${e}GapBase"
  parallel "dag${e}-gap-checks.txt"
  check "Dag${e}GapResult"
  check "Dag${e}Table"
  check "$(head -n 1 "dag${e}-checks.txt")"
  check "$(tail -n 1 "dag${e}-checks.txt")"
  tar czf "$RUNNER_TEMP/trace-base.tgz" -- *.olean Dag"${e}"*.lean dag"${e}"-*.txt Transfer"${e}"End.lean
  ;;
 shard)
  shard=$2;parts=$3;tar xzf "$RUNNER_TEMP/trace-base.tgz"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "dag${e}-checks.txt" > groups.txt
  test -s groups.txt
  xargs -P 2 -n 1 bash -c 'set -eu; m=$1; if [[ -s $m.olean ]]; then exit 0; fi; echo "$m"; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <groups.txt
  sed 's/$/.olean/' groups.txt > compiled-files.txt
  tar czf "$RUNNER_TEMP/trace-${shard}.tgz" -T compiled-files.txt
  ;;
 audit)
  parts=$2;tar xzf "$RUNNER_TEMP/trace-base.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/trace-${i}.tgz"; done
  check "Dag${e}Phi"
  check "Transfer${e}End"
  ;;
esac
