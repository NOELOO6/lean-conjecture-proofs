#!/usr/bin/env bash
# Audit Word16Table from the 18 cached prime-rank shards and certify Total16Result (e=16 semiprimes).
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1
e=16
rank_parts=18
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"

unpack_ranks() {
  tar xzf "$RUNNER_TEMP/rank-setup.tgz"
  rm -f "$RUNNER_TEMP/rank-setup.tgz"
  tar xzf "$RUNNER_TEMP/rank-gate.tgz"
  rm -f "$RUNNER_TEMP/rank-gate.tgz"
  for ((i=0; i<rank_parts; i++)); do
    tar xzf "$RUNNER_TEMP/rank-${i}.tgz"
    rm -f "$RUNNER_TEMP/rank-${i}.tgz"
  done
  df -h . "$RUNNER_TEMP" || true
}

check_mem() {
  local m=$1
  local mem=${2:-14000}
  echo "Checking $m (-M $mem)"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' -o "$RUNNER_TEMP/last-time.txt" \
    lean -j1 -M "$mem" -s 65536 -o "$m.olean" "$m.lean"
  cat "$RUNNER_TEMP/last-time.txt"
}

run_list() {
  local list=$1
  local jobs=$2
  local mem=$3
  if [[ "$jobs" -le 1 ]]; then
    while read -r m; do
      [[ -z "$m" || -s "$m.olean" ]] && continue
      check_mem "$m" "$mem"
    done <"$list"
  else
    MEM="$mem" xargs -r -P "$jobs" -n 1 bash -c 'set -eu; m=$1; if [[ -s "$m.olean" ]]; then exit 0; fi; echo "Checking $m"; lean -j1 -M "$MEM" -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$list"
  fi
}

case "$op" in
 prepare)
  unpack_ranks
  while read -r m; do test -s "$m.olean"; done <"word${e}-rows.txt"
  if [[ ! -s "Word${e}TierJoin.olean" ]]; then
    python3 render_tier_proofs.py "$e"
    check_mem "Word${e}TierJoin" 14000
  fi
  check_mem "Word${e}Table" 14000
  cat > AuditedRanks.lean <<EOF
import Word${e}Table
#print axioms FiroozCount.WordCert${e}.oracle
#print axioms FiroozCount.WordCert${e}.primes_match
EOF
  check_mem AuditedRanks 14000
  tar czf "$RUNNER_TEMP/word${e}-table.tgz" "Word${e}Table.olean" "Word${e}TierJoin.olean" AuditedRanks.lean AuditedRanks.olean

  check_mem PairGroups 14000
  python3 render_pair_total.py "$e"
  total_mods=$(wc -l <"word${e}-pairs.txt")
  echo "Total query modules: $total_mods"
  first_m=$(head -n 1 "word${e}-pairs.txt")
  last_m=$(tail -n 1 "word${e}-pairs.txt")
  check_mem "$first_m" 14000
  kb1=$(sed -n 's/.*memoryKiB=\([0-9]*\).*/\1/p' "$RUNNER_TEMP/last-time.txt")
  check_mem "$last_m" 14000
  kb2=$(sed -n 's/.*memoryKiB=\([0-9]*\).*/\1/p' "$RUNNER_TEMP/last-time.txt")
  max_kb=$(( kb1 > kb2 ? kb1 : kb2 ))
  if (( max_kb < 4800000 )); then
    echo "2 6200" > parallel-mode.txt
  else
    echo "1 14000" > parallel-mode.txt
  fi
  echo "Selected parallel mode (max_kb=$max_kb): $(cat parallel-mode.txt)"
  tar czf "$RUNNER_TEMP/pair-meta-${e}.tgz" \
    "Word${e}Table.olean" "Word${e}TierJoin.olean" AuditedRanks.lean AuditedRanks.olean \
    PairGroups.olean Total"${e}"*.lean pair-total-"${e}"-groups.txt \
    "wheel${e}-hints.txt" "word${e}-query-width.txt" "word${e}-pairs.txt" parallel-mode.txt \
    "${first_m}.olean" "${last_m}.olean"
  ;;
 shard)
  shard=$2
  parts=$3
  unpack_ranks
  tar xzf "$RUNNER_TEMP/pair-meta-${e}.tgz"
  read -r jobs mem < parallel-mode.txt
  echo "Shard $shard/$parts using jobs=$jobs mem=$mem"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "word${e}-pairs.txt" > groups.txt
  test -s groups.txt
  run_list groups.txt "$jobs" "$mem"
  sed 's/$/.olean/' groups.txt > compiled-files.txt
  tar czf "$RUNNER_TEMP/pair-${e}-${shard}.tgz" -T compiled-files.txt
  ;;
 audit)
  parts=$2
  unpack_ranks
  tar xzf "$RUNNER_TEMP/pair-meta-${e}.tgz"
  read -r jobs mem < parallel-mode.txt
  for ((i=0; i<parts; i++)); do
    tar xzf "$RUNNER_TEMP/all/semiprimes-16-part-${i}/pair-${e}-${i}.tgz"
  done
  run_list "pair-total-${e}-groups.txt" "$jobs" "$mem"
  check_mem "Total${e}Result" 14000
  tail -n 5 "Total${e}Result.lean"
  tar czf "$RUNNER_TEMP/verified-semiprimes-${e}.tgz" \
    Total"${e}"*.lean Total"${e}"*.olean PairGroups.olean \
    "Word${e}Table.olean" "Word${e}TierJoin.olean" AuditedRanks.lean AuditedRanks.olean "wheel${e}-hints.txt"
  ;;
 *)
  echo "Unknown op: $op" >&2
  exit 2
  ;;
esac
