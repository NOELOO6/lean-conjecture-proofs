#!/usr/bin/env bash
# Extend the generated quadrillion proof with the earlier decimal counts.
set -euo pipefail
proof=$1
gen=$proof/counts/combined/generators
python3 - "$proof" <<'PY'
from pathlib import Path
import shutil,sys
proof = Path(sys.argv[1])
for sub in ['.', 'counts/9', 'counts/10', 'counts/combined', 'counts/combined/last']:
    for p in (proof/sub).glob("*.lean"):
        if not Path(p.name).exists():
            shutil.copyfile(p, p.name)
PY

mkdir eleven
cp "$proof"/counts/11/*.py eleven/
(
  cd eleven
  python3 render_ranges.py 11
  python3 render_rough_ranges.py MillionRough 1048576 32768 1021
  python3 render_dag.py 11 Range MillionRough 1048576 1021
  python3 render_dag_end.py 11 Range
  mv -- *.lean ..
)

python3 render_wheel.py 12 2 compact
python3 render_sparse_rough.py 12 20000 1048576 50000000 4
python3 -c 'from render_lmo import generate; generate(12,"Extra12",2,True,None,True,16,128)'
python3 render_dag_end.py 12 Word Lmo 2
python3 render_shared_dag.py

for e in 13 14; do
  python3 render_lmo.py "$e" SegmentRough 2
  python3 render_dag_end.py "$e" Word Lmo 2
  python3 render_linked_trace.py . "$e" ./linked-trace
done
python3 - <<'PY'
from pathlib import Path
from render_wheel import parameters
from render_frozen import prime_counts
from render_dense import make
from render_atlas import make as atlas
for e in (13,14):
    _,y,_,_ = parameters(e,2)
    make(Path.cwd(),f'Lmo{e}',y,[q for q,prime in enumerate(prime_counts(y)) if prime])
atlas(Path.cwd(),14)
PY
python3 replay_atlas_edges.py 14
python3 split_trace_packets.py 14
cp "$proof"/counts/13/checked/{Total13*,CertifiedDecimal13}.lean .
cp "$proof"/counts/14/endpoint/{Total14*,CertifiedDecimal14,EndpointResidue14}.lean .
sha256sum --quiet -c "$proof/counts/13/checked/SHA256SUMS"
sha256sum --quiet -c "$proof/counts/14/endpoint/decimal14.sha256"

# With the two complete counts, the separate divisor-parity computation
# can be replaced by subtraction of the certified values.
cat > FifteenthDecadeParity.lean <<'LEAN'
import EndpointResidues
import CertifiedDecimal14
import OriginalEnd15
namespace Firoozbakht
private theorem at_fifteen (f t d : ℕ → ℕ) (step : ∀ i, d i = f i - f (i-1))
    (a : f 14 = t 14) (b : f 15 = t 15) (parity : (t 15 - t 14) % 2 = 1) :
    d 15 % 2 = 1 := by
  rw [step 15, show (15:ℕ)-1=14 by decide, a, b]
  exact parity

theorem fifteenth_decade_odd : decadeSize 15 % 2 = 1 :=
  at_fifteen below tabulated decadeSize (fun _ => rfl)
    FiroozCount.Transfer14.verified FiroozCount.OriginalEnd15.verified (by decide)
end Firoozbakht
LEAN
python3 "$gen/source_order.py" LastEndpointRoots
