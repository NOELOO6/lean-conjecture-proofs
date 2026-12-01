#!/usr/bin/env bash
# Called from the staged repository build produced by replay-high-ranks.sh.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
checked=$1
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
for f in inputs high-inputs-15 fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
cp "$checked"/*.lean "$checked"/rank-lookups.bin .
sha256sum --quiet -c "$checked/SHA256SUMS"
python3 rebuild_ledger_predecessors.py 400000 SieveLedger15
python3 - >ledger-public-order.txt <<'PYORDER'
from pathlib import Path
import re
seen=set()
def visit(name):
    if name in seen or Path(name+'.olean').is_file(): return
    seen.add(name)
    for dep in re.findall(r'^import (\w+)\s*$',Path(name+'.lean').read_text(),re.M):
        visit(dep)
    print(name)
visit('BaseLookups15GapVerified')
visit('BaseLookups15RankVerified')
PYORDER
while read -r m; do
  if [[ ! -s "$m.olean" ]]; then lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; fi
done <ledger-public-order.txt
