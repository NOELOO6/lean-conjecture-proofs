#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1;name=OriginalSieve15
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5900 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
for f in inputs high-inputs-15 fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
tar xzf "$RUNNER_TEMP/spine/ledger-base.tgz" --wildcards '*.olean'
tar xzf "$RUNNER_TEMP/parts/parts-base.tgz" --wildcards '*.olean'
tar xzf "$RUNNER_TEMP/lookups/low-actual.tgz" --wildcards '*.olean'
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/indices/parts-indices.tgz" highC.bin lowC.bin wheel.bin rank.bin
  python3 kernel_order.py ReceiptAssembly LedgerLookups >order.txt
  : > fresh.txt
  while read -r m; do
    if [[ ! -s "$m.olean" ]]; then check "$m"; echo "$m.olean" >>fresh.txt; fi
  done <order.txt
  python3 render_receipt_assembly.py 15
  parallel "$name-data.txt"
  while read -r m; do check "$m"; done <"$name-sources.txt"
  for kind in Terminal Jump; do
    for i in 1 4 1200 3300; do check "$(sed -n "${i}p" "$name-$kind-checks.txt")"; done
    check "$(tail -1 "$name-$kind-checks.txt")"
  done
  tar czf "$RUNNER_TEMP/receipt-assembly-base.tgz" -T fresh.txt -- "$name"*.lean "$name"*.olean "$name"-*.txt
  ;;
 shard)
  id=$2;parts=$3;tar xzf "$RUNNER_TEMP/receipt-assembly-base.tgz"
  cat "$name-Terminal-checks.txt" "$name-Jump-checks.txt" | awk -v id="$id" -v p="$parts" '((NR-1)%p)==id' >assigned.txt
  while read -r m; do if [[ ! -s "$m.olean" ]]; then echo "$m"; fi; done <assigned.txt >unchecked.txt
  parallel unchecked.txt
  sed 's/$/.olean/' assigned.txt >checked.txt
  tar czf "$RUNNER_TEMP/assembly-$id.tgz" -T checked.txt
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/receipt-assembly-base.tgz"
  for f in "$RUNNER_TEMP"/all/receipt-crosscheck-*/assembly-*.tgz; do tar xzf "$f"; done
  for k in Terminal Jump; do
    for list in "$name-$k"-join*.txt; do if [[ -s "$list" ]]; then parallel "$list"; fi; done
    check "$name${k}Done"
  done
  tar czf "$RUNNER_TEMP/exact-receipt-identities.tgz" -- "$name"*.olean "$name"Rough.lean "$name"TerminalDone.lean "$name"JumpDone.lean
  ;;
esac
