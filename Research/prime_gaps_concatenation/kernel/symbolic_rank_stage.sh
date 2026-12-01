#!/usr/bin/env bash
set -euo pipefail
op=$1;e=16
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "Checking $m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
recipes() {
  local jobs=$1
  xargs -d '\n' -P "$jobs" -n 1 bash -c 'set -eu; for m in $1; do if [[ -s $m.olean ]]; then continue; fi; echo "Checking $m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean" || exit 255; done' _ <selected.txt
}
pack_checked() { tr ' ' '\n' <selected.txt | sed '/^$/d; s/$/.olean/' > checked.txt; tar czf "$1" -T checked.txt; }
case "$op" in
 prepare)
  python3 kernel_order.py FarPanel ListedQueries TriangleCounter DecadeTable > generic.txt
  while read -r m; do check "$m"; done <generic.txt
  g++ -O3 -Wall -o wheel-hints wheel_hints.cpp
  python3 render_wheel.py "$e" 4 isolated
  while read -r m; do check "$m"; done <"word${e}-panel-seed.txt"
  xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"word${e}-panels.txt"
  check "Word${e}Base"
  find . -maxdepth 1 -type f \( -name '*.olean' -o -name "Word${e}*.lean" -o -name "word${e}-*.txt" -o -name "wheel${e}-hints.txt" \) -print0 | tar czf "$RUNNER_TEMP/rank-setup.tgz" --null -T -
  ;;
 gate)
  tar xzf "$RUNNER_TEMP/rank-setup.tgz"
  python3 render_tier_proofs.py "$e"
  check "Word${e}TierJoin"
  { head -n 1 "word${e}-recipes.txt"; tail -n 1 "word${e}-recipes.txt"; } > selected.txt
  while read -r line; do for m in $line; do check "$m"; done; done <selected.txt
  tr ' ' '\n' <selected.txt | sed '/^$/d; s/$/.olean/' > checked.txt
  echo "Word${e}TierJoin.olean" >> checked.txt
  tar czf "$RUNNER_TEMP/rank-gate.tgz" -T checked.txt
  du -h "$RUNNER_TEMP/rank-gate.tgz"
  ;;
 shard)
  shard=$2;parts=$3;tar xzf "$RUNNER_TEMP/rank-setup.tgz";tar xzf "$RUNNER_TEMP/rank-gate.tgz"
  python3 render_tier_proofs.py "$e"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "word${e}-recipes.txt" > selected.txt
  test -s selected.txt;recipes 2
  pack_checked "$RUNNER_TEMP/rank-${shard}.tgz"
  ;;
 audit)
  parts=$2;tar xzf "$RUNNER_TEMP/rank-setup.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/rank-${i}.tgz"; done
  while read -r m; do test -s "$m.olean"; done <"word${e}-rows.txt"
  python3 render_tier_proofs.py "$e"
  check "Word${e}TierJoin"
  check "Word${e}Table"
  cat > AuditedRanks.lean <<EOF
import Word${e}Table
#print axioms FiroozCount.WordCert${e}.oracle
#print axioms FiroozCount.WordCert${e}.primes_match
EOF
  check AuditedRanks
  tar czf "$RUNNER_TEMP/rank-table.tgz" "Word${e}Table.olean" AuditedRanks.lean AuditedRanks.olean
  ;;
esac
