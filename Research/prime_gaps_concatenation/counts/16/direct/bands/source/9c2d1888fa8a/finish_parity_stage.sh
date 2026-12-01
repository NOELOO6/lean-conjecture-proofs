#!/usr/bin/env bash
# Assemble exactly one checked artifact for each original partition.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { echo "Checking $1"; lean -j1 -M 5000 -s 65536 -o "$1.olean" "$1.lean"; }
export -f check
tar xzf "$RUNNER_TEMP/inputs.tgz"
tar xzf "$RUNNER_TEMP/base/parity-common.tgz"
tar xzf "$RUNNER_TEMP/gate/parity-gate.tgz"
g++ -O3 -Wall -Wextra -std=c++20 parity_group_hints.cpp -o parity-hints
for e in 14 15; do
  ./parity-hints "$((10**e-1))" "parity-$e-hints.txt"
  python3 render_parity_ledger.py "$e" "parity-$e-hints.txt" .
done
sha256sum --quiet -c gate-module-list-sha256
for k in {0..15}; do
  tar xzf "$RUNNER_TEMP/all/parity-part-$k/parity-part-$k.tgz"
  if [[ -f "split-$k.txt" ]]; then
    sha256sum --quiet -c "original-$k.sha256"
    while read -r m; do python3 split_parity_module.py "$m" >/dev/null; done <"split-$k.txt"
  fi
  sha256sum --quiet -c "part-$k-list-sha256"
done
tar xzf "$RUNNER_TEMP/powers/prime-power-corrections.tgz"
python3 render_power_columns.py 14 15
sha256sum --quiet -c corrections.sha256
python3 kernel_order.py PowerColumns >power-order.txt
while read -r m; do if [[ ! -s "$m.olean" ]]; then check "$m"; fi; done <power-order.txt
python3 select_parity_jobs.py joins > joins-list
python3 - <<'PY'
from pathlib import Path
import re
joins=Path('joins-list').read_text().splitlines()
patterns=['DivisorParity(14|15)D[0-9]+Root','DivisorParity(14|15)Join[0-9]+','DivisorParity(14|15)Sum']
stages=[[m for m in joins if re.fullmatch(pattern,m)] for pattern in patterns]
assert set(joins)==set(sum(stages,[])) and all(stages)
seen=set()
for k,stage in enumerate(stages):
    for m in stage:
        imports=set(re.findall(r'^import (\w+)$',Path(m+'.lean').read_text(),re.M)) & set(joins)
        assert imports<=seen,(m,imports-seen)
    Path('wave-'+str(k)).write_text('\n'.join(stage)+'\n')
    seen.update(stage)
PY
for wave in wave-0 wave-1 wave-2; do xargs -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <"$wave"; done
check DivisorParity14End
check DivisorParity15End
check FifteenthDecadeParity
sha256sum DivisorParity{14,15}*.lean CheckedPrimePowers{14,15}.lean FifteenthDecadeParity.lean > parity-all.sha256
tar czf "$RUNNER_TEMP/decade15-odd.tgz" -- parity-all.sha256 parity-{14,15}-modules.json split-*.txt original-*.sha256 *-list-sha256 corrections.sha256 FifteenthDecadeParity.{lean,olean} DivisorParity{14,15}{End,Sum}.{lean,olean} CheckedPrimePowers{14,15}.{lean,olean}
