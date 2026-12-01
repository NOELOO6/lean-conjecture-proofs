#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; e=15; n=SieveLedger15; parts=32
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
export LOSS_DIRECT=1 LOSS_SCOPED=1 LOSS_RANK=16 LOSS_GRID=1000 DAG_PACKET_SIZE=256
check() { local m=$1; echo "$m"; lean -j1 -M 7000 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 6500 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
case "$op" in
 prepare)
  g++ -std=c++20 -O3 -Wall -Wextra linked_trace.cpp -o linked-trace
  PHI_LEDGER="$PWD/ledger" python3 render_full_direct.py "$e" ./linked-trace
  sha256sum full-direct.bin ledger.links ledger.terms
  python3 render_revealed.py "$e" "$PWD/ledger"
  python3 kernel_order.py RevealedTrace > ledger-deps.txt
  while read -r m; do check "$m"; done <ledger-deps.txt
  # The first full run compiled exactly these coordinate modules. Compare every source before using them.
  tar xzf "$RUNNER_TEMP/raw/full-direct-$e.tgz" --wildcards -C "$RUNNER_TEMP/raw" 'CompleteDirect15Data*.lean' 'CompleteDirect15Data*.olean'
  while read -r m; do cmp "$m.lean" "$RUNNER_TEMP/raw/$m.lean"; mv "$RUNNER_TEMP/raw/$m.olean" .; done <CompleteDirect15-data.txt
  parallel "$n-data.txt"
  while read -r m; do check "$m"; done <"$n-tables.txt"
  head -1 "$n-Step-checks.txt" > edges.txt
  tail -1 "$n-Step-checks.txt" >> edges.txt
  parallel edges.txt
  cat ledger-deps.txt CompleteDirect15-data.txt "$n-data.txt" "$n-tables.txt" | sed 's/$/.olean/' > ledger-base.txt
  tar czf "$RUNNER_TEMP/ledger-base.tgz" -T ledger-base.txt -- "$n"*.lean "$n"-*.txt "LedgerEnd$e.lean" full-direct.answers
  tar czf "$RUNNER_TEMP/ledger-evidence.tgz" ledger.links ledger.terms full-direct.answers full-direct.limits full-direct.queries
  ;;
 shard)
  id=$2
  tar xzf "$RUNNER_TEMP/ledger-base.tgz"
  awk -v id="$id" -v p="$parts" '((NR-1)%p)==id' "$n-Step-checks.txt" > segment.txt
  parallel segment.txt
  sed 's/$/.olean/' segment.txt > certificates.txt
  tar czf "$RUNNER_TEMP/spine-$id.tgz" -T certificates.txt
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/ledger-base.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/all/spine-$i/spine-$i.tgz"; done
  for f in "$n"-Step-join*.txt; do if [[ -f "$f" ]]; then parallel "$f"; fi; done
  check "${n}StepDone"; check "${n}Shape"
  tar czf "$RUNNER_TEMP/ledger-shape.tgz" -- "$n"StepJoin*.olean "${n}StepDone.olean" "${n}Shape.olean" "${n}Shape.lean"
  ;;
esac
