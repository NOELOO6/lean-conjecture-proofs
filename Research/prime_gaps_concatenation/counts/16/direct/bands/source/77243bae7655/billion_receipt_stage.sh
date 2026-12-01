#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; grid=$2; name=OriginalGrid15Through$grid
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 11500 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { while read -r m; do check "$m"; done <"$1"; }
for f in inputs sieve-inputs high-inputs-15 grid-certified fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
if [[ $grid != 50 ]]; then tar xzf "$RUNNER_TEMP/grid200/grid-certified.tgz"; fi
if [[ $grid == 1000 ]]; then
  for ((part=0;part<64;part++)); do
    tar xzf "$RUNNER_TEMP/grid1000/tiles/billion-checked-$part/checked-$part.tgz"
  done
  tar xzf "$RUNNER_TEMP/grid1000/billion-joins.tgz"
  test -s Grid1000Table.olean
fi
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/spine/ledger-base.tgz" --wildcards 'SieveLedger15termData*.olean' SieveLedger15Term.olean
  python3 kernel_order.py GridReceiptRange >deps.txt
  : > fresh.txt
  while read -r m; do
    if [[ ! -s "$m.olean" ]]; then check "$m"; echo "$m.olean" >> fresh.txt; fi
  done <deps.txt
  python3 render_billion_receipt_range.py 15 "$grid"
  check "${name}Source"
  last=$(wc -l <"$name-Receipt-checks.txt"); for i in 0 "$((last/4))" "$((last/2))" "$((last-1))"; do
    m=$(sed -n "$((i+1))p" "$name-Receipt-checks.txt")
    if [[ -n $m ]]; then check "$m"; fi
  done
  tar czf "$RUNNER_TEMP/original-grid-base.tgz" -T fresh.txt -- SieveLedger15termData*.olean SieveLedger15Term.olean "$name"*.lean "$name"*.olean "$name"-*.txt
  ;;
 shard)
  id=$3; parts=$4;tar xzf "$RUNNER_TEMP/original-grid-base.tgz"
  awk -v id="$id" -v p="$parts" '((NR-1)%p)==id' "$name-Receipt-checks.txt" >assigned.txt
  while read -r m; do if [[ ! -s "$m.olean" ]]; then echo "$m"; fi; done <assigned.txt >unchecked.txt
  parallel unchecked.txt
  sed 's/$/.olean/' assigned.txt >checked.txt
  tar czf "$RUNNER_TEMP/original-grid-$id.tgz" -T checked.txt
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/original-grid-base.tgz"
  for f in "$RUNNER_TEMP"/all/original-grid-*/original-grid-*.tgz; do tar xzf "$f"; done
  for f in "$name-Receipt"-join*.txt; do if [[ -s "$f" ]]; then parallel "$f"; fi; done
  check "${name}ReceiptDone";check "${name}Verified"
  tar czf "$RUNNER_TEMP/original-grid-verified.tgz" -- "$name"*.olean "$name"Verified.lean
  ;;
esac
