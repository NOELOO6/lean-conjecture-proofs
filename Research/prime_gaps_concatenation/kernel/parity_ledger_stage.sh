#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1;parts=$2;id=${3:-0}
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { echo "Checking $1"; lean -j1 -M 5000 -s 65536 -o "$1.olean" "$1.lean"; }
export -f check
generate() {
  g++ -O3 -Wall -Wextra -std=c++20 parity_group_hints.cpp -o parity-hints
  for e in 14 15; do
    ./parity-hints "$((10**e-1))" "parity-$e-hints.txt"
    python3 render_parity_ledger.py "$e" "parity-$e-hints.txt" .
  done
}
archive_outputs() {
  local jobs=$1 dest=$2
  sed 's/$/.olean/' "$jobs" > "$jobs-files"
  sed 's/$/.lean/' "$jobs" | xargs sha256sum > "$jobs-sha256"
  tar czf "$RUNNER_TEMP/$dest.tgz" "$jobs-sha256" -T "$jobs-files"
}
case "$op" in
 prepare)
  python3 parity_source_order.py PowerColumns ParityLedger EndpointResidues > parity-common.txt
  while read -r m; do check "$m"; done <parity-common.txt
  python3 - <<'PY'
from pathlib import Path
with open('common-files','w') as f:
    for m in Path('parity-common.txt').read_text().splitlines():
        for p in list(Path('.').glob(m+'.olean*'))+list(Path('.').glob(m+'.ir*')):
            f.write(p.name+'\n')
PY
  tar czf "$RUNNER_TEMP/parity-common.tgz" -T common-files
  generate
  python3 select_parity_jobs.py gate > gate-module-list
  xargs -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <gate-module-list
  archive_outputs gate-module-list parity-gate
  ;;
 shard)
  tar xzf "$RUNNER_TEMP/base/parity-common.tgz"
  generate
  python3 select_parity_jobs.py part "$parts" "$id" > "part-$id-list"
  xargs -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <"part-$id-list"
  archive_outputs "part-$id-list" "parity-part-$id"
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  tar xzf "$RUNNER_TEMP/base/parity-common.tgz"
  tar xzf "$RUNNER_TEMP/gate/parity-gate.tgz"
  for ((k=0;k<parts;k++)); do tar xzf "$RUNNER_TEMP/all/parity-part-$k/parity-part-$k.tgz"; done
  generate
  for m in *-list-sha256; do sha256sum --quiet -c "$m"; done
  python3 render_power_columns.py 14 15
  check CheckedPrimePowers14; check CheckedPrimePowers15
  python3 select_parity_jobs.py joins > joins-list
  while read -r m; do check "$m"; done < joins-list
  check DivisorParity14End; check DivisorParity15End; check FifteenthDecadeParity
  sha256sum DivisorParity{14,15}*.lean CheckedPrimePowers{14,15}.lean FifteenthDecadeParity.lean > parity-all.sha256
  tar czf "$RUNNER_TEMP/decade15-odd.tgz" -- parity-all.sha256 parity-{14,15}-modules.json FifteenthDecadeParity.{lean,olean} DivisorParity{14,15}{End,Sum}.{lean,olean} CheckedPrimePowers{14,15}.{lean,olean}
  ;;
esac
