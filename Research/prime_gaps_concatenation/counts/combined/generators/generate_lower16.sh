#!/usr/bin/env bash
# Run inside the complete decimal-15 source workspace. Reuse its prime ranks
# and prime-divisibility grids, with a new lower-sieve graph at 10^16 - 1.
set -euo pipefail
src=$1
mkdir lower16
tar xf "$src/lower16.tgz" -C lower16
cp "$src/parameters.json" lower16/
cp lower16/*.lean .
export GRID_JUMP_BUDGET=128 LOSS_JUMP_BUDGET=128 LOSS_DIRECT=1 LOSS_SCOPED=1 LOSS_RANK=14 LOSS_GRID=1000
echo '9999999999999999 215443' > lower16/query
PHI_LEDGER="$PWD/lower16/receipts" ./linked-trace forest 861772 1077203149 lower16/lower.limits \
  lower16/query lower16/nodes.bin lower16/answers 37 12000000 jumps 16 128
python3 encode_linked_losses.py lower16
(cd lower16 && sha256sum --check "$src/raw.sha256")
cp isolated/wheel16-hints.txt .
python3 - <<'PY'
from render_lmo import generate
generate(16,'SegmentRough',4,True,('WordCert13','Word13Table',232077792),True,16,256,True,32768)
PY
python3 render_fast_dense.py 16
python3 render_forest.py inputs 16
python3 render_fast_byte_ranks.py . 14 52480 64 256
python3 render_byte_tree.py . 14 52480 64 256
base=DirectIn16Rank14Grid1000
python3 render_linked_lower.py . 16 lower16 1077203149 "$base" DirectAtlasGrid1000 "$base.pc" "$base.ranks"
python3 narrow_lower_family.py SharedLower16 Grid 64 1
cp lower16/SharedLower16Rank{Oracle,Test}.lean .
python3 - <<'PY'
from pathlib import Path
p = Path('SharedLower16Rough.lean')
s = p.read_text()
needle = '(deletions i) ranks '
assert s.count(needle) == 1
p.write_text('import ByteTree14P52480W64End\n' + s.replace(needle, '(deletions i) ByteTree14P52480W64.good '))
PY
python3 "$src/fix_rough16.py"
python3 "$src/source_order.py" SharedLower16Upper
