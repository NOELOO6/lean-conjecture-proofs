#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; n=LedgerMath15
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5700 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
for f in inputs high-inputs-15 fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
case "$op" in
 prepare)
  gzip -dc "$RUNNER_TEMP/raw/trace-15.bin.gz" >full-direct.bin
  sha256sum --check "$RUNNER_TEMP/raw/trace-15.sha256"
  tar xzf "$RUNNER_TEMP/evidence/ledger-evidence.tgz"
  python3 render_ledger_parts.py 15 full-direct.bin "$PWD/ledger" >ledger-statistics.txt
  head -32 ledger-statistics.txt
  python3 kernel_order.py LedgerParts >dep-order.txt
  : >new-parts.txt
  while read -r m; do
    if [[ ! -s "$m.olean" ]]; then check "$m";echo "$m" >>new-parts.txt; fi
  done <dep-order.txt
  check SmallJumpRank15Input
  parallel "$n-digits.txt"
  while read -r m; do check "$m"; done <"$n-sources.txt"
  cat new-parts.txt "$n-digits.txt" "$n-sources.txt" | sed 's/$/.olean/' >compact-list.txt
  tar czf "$RUNNER_TEMP/parts-base.tgz" -T compact-list.txt -- SmallJumpRank15Input.olean "$n"*.lean "$n"-*.txt ledger-statistics.txt
  tar czf "$RUNNER_TEMP/parts-indices.tgz" -- lowC.bin highC.bin wheel.bin rank.bin cubic.bin ledger-statistics.txt
  ;;
 gate)
  kind=$2;tar xzf "$RUNNER_TEMP/parts-base.tgz"
  first=$(head -1 "$n-$kind-checks.txt");last=$(tail -1 "$n-$kind-checks.txt")
  check "$first"
  if [[ "$first" != "$last" ]]; then check "$last"; fi
  ;;
 shard)
  kind=$2;id=$3;parts=$4;tar xzf "$RUNNER_TEMP/parts-base.tgz"
  awk -v id="$id" -v p="$parts" '((NR-1)%p)==id' "$n-$kind-checks.txt" >assigned.txt
  parallel assigned.txt
  sed 's/$/.olean/' assigned.txt >checked.txt
  tar czf "$RUNNER_TEMP/parts-$kind-$id.tgz" -T checked.txt
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/parts-base.tgz"
  for f in "$RUNNER_TEMP"/all/parts-*/parts-*.tgz; do tar xzf "$f"; done
  for kind in Cubes Wheels; do
    for f in "$n-$kind"-join*.txt; do if [[ -f "$f" ]]; then parallel "$f"; fi; done
    check "$n${kind}Done"
  done
  check "${n}lowCVerified";check "${n}wheelVerified"
  tar czf "$RUNNER_TEMP/verified-subsets.tgz" -- "$n"*Verified.lean "$n"*Verified.olean "$n"*Done.olean ledger-statistics.txt
  ;;
esac
