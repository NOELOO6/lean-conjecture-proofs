#!/usr/bin/env bash
# Reconstruct the complete source graph in an empty working directory.
set -euo pipefail
src=$1
tar xf "$src/kernel15.tgz"
tar xf "$src/rank16.tgz" render_panels.py
g++ -std=c++20 -O3 wheel_hints.cpp -o wheel-hints
g++ -std=c++20 -O3 linked_trace.cpp -o linked-trace
g++ -std=c++20 -O3 least_grid.cpp -o least-grid

for e in 13 14; do python3 render_wheel.py "$e" 2 compact; done
python3 render_wheel.py 15 4 sectors
python3 render_pair_total.py 15
# The isolated 16-digit rank table has a different partition. Keep its
# generator separate so it cannot alter the 13-, 14- or 15-digit panels.
mkdir isolated
(
  cd isolated
  tar xf "$src/rank16.tgz"
  g++ -std=c++20 -O3 wheel_hints.cpp -o wheel-hints
  python3 render_wheel.py 16 4 isolated
  python3 render_tier_proofs.py 16
  python3 - <<'PY'
from pathlib import Path
for file in Path('.').glob('*.lean'):
    target = Path('..') / file.name
    if not target.exists():
        file.rename(target)
PY
)
python3 render_rough_wheel.py SegmentRough 9 32768 1021 24
python3 - <<'PY'
from pathlib import Path
from render_wheel import parameters
from render_sparse_rough import endpoint
from render_lmo import generate
_, y, _, limit = parameters(13,2)
endpoint(Path.cwd(),13,y,1105920,limit,4,'SegmentRough')
generate(15,'SegmentRough',4,True,('WordCert13','Word13Table',232077792),True,16,256,True,32768)
PY
python3 render_fast_dense.py 15
for spec in "50 410" "200 1640" "1000 8188"; do
  read -r scale tiles <<< "$spec"
  ./least-grid 32768 "$tiles" 7071 least-grid.bin
  python3 - "$scale" <<'PY'
import sys
from pathlib import Path
from render_grid_blocks import blocks
scale = int(sys.argv[1])
options = {50:{}, 200:dict(prior=('Grid50',410)),
           1000:dict(prior=('Grid200',1640), family_origin='Grid50', tests_per_module=384)}
blocks(Path.cwd(),'least-grid.bin',f'Grid{scale}','SegmentRough',**options[scale])
PY
done

export LOSS_DIRECT=1 LOSS_SCOPED=1 LOSS_RANK=16 LOSS_GRID=1000 DAG_PACKET_SIZE=256
PHI_LEDGER="$PWD/ledger" python3 render_full_direct.py 15 ./linked-trace
python3 render_revealed.py 15 "$PWD/ledger"
python3 render_ledger_parts.py 15 full-direct.bin "$PWD/ledger"
python3 render_small_lookups.py 15 ledger.terms
python3 render_receipt_assembly.py 15
python3 render_upper_receipts.py 15
for grid in 50 200 1000; do python3 render_grid_range.py 15 "$grid"; done
export LOSS_RANK=14 LOSS_GRID=50 LOSS_JUMP_BUDGET=32 DAG_PACKET_SIZE=32
python3 render_forest.py inputs 15
python3 render_last_receipts.py 15 ./linked-trace cubic.bin
cp "$src/OriginalSieve15Rough.lean" "$src/OriginalEnd15.lean" "$src/EndpointResidue15.lean" .
sha256sum --check "$src/decimal15.sha256"
python3 "$src/source_order.py" EndpointResidue15
