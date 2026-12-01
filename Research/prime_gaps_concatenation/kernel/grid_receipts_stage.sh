#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
for f in inputs sieve-inputs high-inputs-15 grid-certified fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
tar xzf "$RUNNER_TEMP/evidence/ledger-evidence.tgz" ledger.terms
python3 kernel_order.py LedgerLookups >lookup-order.txt
while read -r m; do if [[ ! -s "$m.olean" ]]; then check "$m"; fi; done <lookup-order.txt
tiles=$1
n=LookupGrid15First$tiles
if (( tiles < 0 )); then n=LookupGrid15FirstOccupied$((-tiles)); fi
python3 render_grid_receipts.py 15 ledger.terms "$tiles"
while read -r m; do check "$m"; done <"$n-inputs.txt"
# Measure both ends before committing to the range.
check "$(head -1 "$n-Grid-checks.txt")"
check "$(tail -1 "$n-Grid-checks.txt")"
while read -r m; do if [[ ! -s "$m.olean" ]]; then echo "$m"; fi; done <"$n-Grid-checks.txt" >middle-grid-checks.txt
parallel middle-grid-checks.txt
for f in "$n-Grid"-join*.txt; do if [[ -s "$f" ]]; then parallel "$f"; fi; done
check "${n}GridDone"
check "${n}Verified"
tar czf "$RUNNER_TEMP/actual-grid-receipts.tgz" -- "$n"*.lean "$n"*.olean "$n.bin"
