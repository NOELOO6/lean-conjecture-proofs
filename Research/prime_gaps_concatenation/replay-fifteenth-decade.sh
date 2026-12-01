#!/usr/bin/env bash
# Rebuild the rank oracle, both higher-power corrections and the complete parity theorem.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
export GITHUB_WORKSPACE="$tmp/build" RUNNER_TEMP="$tmp/checkpoints"
mkdir -p "$GITHUB_WORKSPACE" "$RUNNER_TEMP"
cd "$GITHUB_WORKSPACE"
ln -s "$repo_dir/.lake" .lake
for f in lakefile.lean lakefile.toml lean-toolchain lake-manifest.json; do
  if [[ -f "$repo_dir/$f" ]]; then cp "$repo_dir/$f" .; fi
done
kernel=Research/prime_gaps_concatenation/kernel
python3 "$proof_dir/counts/high-ranks/restore_sources.py" e8f3b21f604856bdf609fc7496baf01f07a202c1 "$kernel"
for step in prepare factor rank; do bash "$kernel/middle_stage.sh" "$step" 14; done
cert="$proof_dir/counts/prime-parity"
python3 "$cert/restore_sources.py" divisor-parity "$tmp/parity"
export LEAN_PATH="$tmp/parity:$GITHUB_WORKSPACE/$kernel:$(lake env printenv LEAN_PATH)"
cd "$tmp/parity"
python3 render_power_columns.py 14 15
sha256sum --quiet -c "$cert/higher-powers/SHA256SUMS"
python3 parity_source_order.py PowerColumns > order.txt
while read -r m; do
  lean -j1 -M 5000 -s 65536 -o "$m.olean" "$m.lean"
done <order.txt
for e in 14 15; do
  m="CheckedPrimePowers$e"
  lean -j1 -M 5000 -s 65536 -o "$m.olean" "$m.lean"
done
full="$cert/decade15"
cp "$full/source/"* .
g++ -O3 -std=c++20 parity_group_hints.cpp -o parity-hints
for e in 14 15; do
  ./parity-hints "$((10**e-1))" "parity-$e-hints.txt"
  python3 render_parity_ledger.py "$e" "parity-$e-hints.txt" .
done
for file in "$full"/split-*.txt; do
  while read -r m; do python3 split_parity_module.py "$m" >/dev/null; done <"$file"
done
cp "$full/FifteenthDecadeParity.lean" .
sha256sum --quiet -c "$full/parity-all.sha256"
python3 parity_source_order.py EndpointResidues ParityLedger > common-order
check() { echo "Checking $1"; lean -j1 -M 5000 -s 65536 -o "$1.olean" "$1.lean"; }
for list in common-order; do
  while read -r m; do if [[ ! -s "$m.olean" ]]; then check "$m"; fi; done <"$list"
done
python3 - <<'ORDER'
import json
from pathlib import Path
for e in (14,15):
    ledger=json.loads(Path(f'parity-{e}-modules.json').read_text())
    with Path(f'order-{e}').open('w') as f:
        for name,weight in ledger['leaves']:
            for helper in sorted(Path('.').glob(name+'Split*.lean')):
                print(helper.stem,file=f)
            print(name,file=f)
        for name in ledger['joins']+ledger['final']:print(name,file=f)
ORDER
for list in order-14 order-15; do while read -r m; do check "$m"; done <"$list"; done
check FifteenthDecadeParity
