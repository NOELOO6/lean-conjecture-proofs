#!/usr/bin/env bash
# All integer hints are checked inside the Lean declarations compiled below.
set -euo pipefail
op=$1
exponent=$2
scale=4
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() {
  local m=$1
  echo "Checking $m"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 7000 -s 65536 -o "$m.olean" "$m.lean"
}
case "$op" in
 prepare)
  python3 kernel_order.py PrimePanels ListedQueries TriangleCounter DecadeTable > rank-kernel.txt
  while read -r m; do check "$m"; done <rank-kernel.txt
  g++ -O3 -Wall -o wheel-hints wheel_hints.cpp
  python3 render_wheel.py "$exponent" "$scale" sectors
  while read -r m; do check "$m"; done <"word${exponent}-panel-seed.txt"
  xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"word${exponent}-panels.txt"
  check "Word${exponent}Base"
  check "$(head -n 1 "word${exponent}-rows.txt")"
  check "$(tail -n 1 "word${exponent}-rows.txt")"
  du -h "Word${exponent}Rows0.olean" "$(tail -n 1 "word${exponent}-rows.txt").olean"
  tar czf "$RUNNER_TEMP/rank-setup.tgz" -- *.olean Word"${exponent}"*.lean word"${exponent}"-*.txt wheel"${exponent}"-hints.txt
  ;;
 shard)
  shard=$3
  parts=$4
  tar xzf "$RUNNER_TEMP/rank-setup.tgz"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "word${exponent}-rows.txt" > groups.txt
  test -s groups.txt
  xargs -P 2 -n 1 bash -c 'set -eu; m=$1; if [[ -s $m.olean ]]; then exit 0; fi; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <groups.txt
  sed 's/$/.olean/' groups.txt > compiled-files.txt
  tar czf "$RUNNER_TEMP/rank-${shard}.tgz" -T compiled-files.txt
  ;;
 join)
  parts=$3
  tar xzf "$RUNNER_TEMP/rank-setup.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/rank-${i}.tgz"; done
  while read -r m; do test -s "$m.olean"; done <"word${exponent}-rows.txt"
  check "Word${exponent}Table"
  cat > AuditedRanks.lean <<EOF
import Word${exponent}Table
#print axioms FiroozCount.WordCert${exponent}.oracle
#print axioms FiroozCount.WordCert${exponent}.primes_match
EOF
  check AuditedRanks
  tar czf "$RUNNER_TEMP/rank-table.tgz" "Word${exponent}Table.olean" AuditedRanks.lean AuditedRanks.olean
  ;;
esac
