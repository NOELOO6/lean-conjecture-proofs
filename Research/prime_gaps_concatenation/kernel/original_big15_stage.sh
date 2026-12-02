#!/usr/bin/env bash
# Certify OriginalBig15Verified (all 759 highC cubic jumps of P15) using Word16Table.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
rank_parts=18
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"

check_mem() {
  local m=$1
  local mem=${2:-14000}
  echo "Checking $m (-M $mem)"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M "$mem" -s 65536 -o "$m.olean" "$m.lean"
}

df -h . "$RUNNER_TEMP"

# Unpack Word16Table + all 18 cached prime-rank partitions
tar xzf "$RUNNER_TEMP/rank-setup.tgz" && rm -f "$RUNNER_TEMP/rank-setup.tgz"
tar xzf "$RUNNER_TEMP/rank-gate.tgz" && rm -f "$RUNNER_TEMP/rank-gate.tgz"
for ((i=0; i<rank_parts; i++)); do
  tar xzf "$RUNNER_TEMP/rank-${i}.tgz" && rm -f "$RUNNER_TEMP/rank-${i}.tgz"
done
tar xzf "$RUNNER_TEMP/word16-table.tgz" && rm -f "$RUNNER_TEMP/word16-table.tgz"

# Unpack P15 caches + base oleans (spine/parts/receipt-base) for Quick15Rank, Lmo15Index, LedgerParts, ReceiptAssembly, OriginalSieve15bigTable
for f in inputs high-inputs-15 fast-15; do
  tar xzf "$RUNNER_TEMP/p15-rank/$f.tgz" && rm -f "$RUNNER_TEMP/p15-rank/$f.tgz"
done
tar xzf "$RUNNER_TEMP/spine/ledger-base.tgz" --exclude='CompleteDirect15Data*' --exclude='SieveLedger15*' --wildcards '*.olean' && rm -f "$RUNNER_TEMP/spine/ledger-base.tgz"
tar xzf "$RUNNER_TEMP/parts/parts-base.tgz" --wildcards '*.olean' && rm -f "$RUNNER_TEMP/parts/parts-base.tgz"
tar xzf "$RUNNER_TEMP/indices/parts-indices.tgz" highC.bin && rm -f "$RUNNER_TEMP/indices/parts-indices.tgz"
tar xzf "$RUNNER_TEMP/receipt-base/receipt-assembly-base.tgz" && rm -f "$RUNNER_TEMP/receipt-base/receipt-assembly-base.tgz"

df -h . "$RUNNER_TEMP"

test -s Word16Table.olean
test -s Quick15Rank.olean
test -s Lmo15Index.olean
test -s DensePrimeRanks.olean
test -s OriginalSieve15bigTable.olean
test -s ReceiptAssembly.olean
test -s LedgerParts.olean
test -s DagPackets.olean

python3 render_original_big15.py
check_mem OriginalBig15Input 14000
while read -r m; do
  check_mem "$m" 14000
done < original-big15-parts.txt
check_mem OriginalBig15BigDone 14000
check_mem OriginalBig15Verified 14000

# Export compact Lean 4.33.1 module interface (privately hiding 12.9 GiB Word16Table)
if [[ -f OriginalBig15Export.lean ]]; then
  if check_mem OriginalBig15Export 14000; then
    echo "Compact OriginalBig15Export module compiled:"
    ls -lh OriginalBig15Export.olean* OriginalBig15Export.ir 2>/dev/null || true
  else
    echo "NOTE: OriginalBig15Export module wrapper failed (non-fatal; OriginalBig15Verified is complete)"
    rm -f OriginalBig15Export.olean* OriginalBig15Export.ir
  fi
fi

shopt -s nullglob
sha256sum OriginalBig15*.lean > original-big15.sha256
tar czf "$RUNNER_TEMP/verified-original-big15.tgz" OriginalBig15*.lean OriginalBig15*.olean* OriginalBig15*.ir original-big15.sha256
