#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
n=BaseLookups15
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
for f in inputs high-inputs-15 fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
tar xzf "$RUNNER_TEMP/spine/ledger-base.tgz" --wildcards 'SieveLedger15prevData*.olean' SieveLedger15Gap.olean
tar xzf "$RUNNER_TEMP/evidence/ledger-evidence.tgz" ledger.terms
python3 kernel_order.py LedgerLookups >lookup-order.txt
while read -r m; do if [[ ! -s "$m.olean" ]]; then check "$m"; fi; done <lookup-order.txt
python3 render_small_lookups.py 15 ledger.terms
while read -r m; do check "$m"; done <"$n-inputs.txt"
for spec in 'Rank Rank' 'Predecessors Gap'; do
  read -r name end <<< "$spec"
  parallel "$n-$name-checks.txt"
  for f in "$n-$name"-join*.txt; do if [[ -f "$f" ]]; then parallel "$f"; fi; done
  check "$n${name}Done";check "$n${end}Verified"
done
tar czf "$RUNNER_TEMP/low-actual.tgz" -- "$n"*.lean "$n"*.olean rank-lookups.bin
