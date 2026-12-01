#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
e=$1;lo=$2;hi=$3
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5600 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
for f in inputs sieve-inputs "high-inputs-$e" grid-certified "fast-$e"; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
tar xzf "$RUNNER_TEMP/grid200/grid-certified.tgz"
for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace HintRoot CubicSurvivors PrimeStart PrimeLoss CubicJump DirectLoss GridPrimeJump; do check "$m"; done
python3 kernel_order.py IndexedGridCubes > indexed-cube-deps.txt
while read -r m; do
  if [[ ! -s "$m.olean" ]]; then check "$m"; fi
done <indexed-cube-deps.txt
export LOSS_DIRECT=1 LOSS_JUMP_BUDGET=32 LOSS_SCOPED=1 GRID_JUMP_BUDGET=32 LOSS_GRID=200
export DAG_PACKET_SIZE=${DAG_PACKET_SIZE:-32}
python3 render_forest.py inputs "$e"
base=$(python3 -c 'import sys;from render_forest import input_name;print(input_name(int(sys.argv[1])))' "$e")
atlas=$(python3 -c 'import sys;from render_forest import atlas_name;print(atlas_name(int(sys.argv[1])))' "$e")
check "${atlas}Table";check "${base}Input"
g++ -std=c++20 -O3 -Wall -Wextra linked_trace.cpp -o linked-trace
python3 render_forest.py generate "$e" ./linked-trace "$lo" "$hi"
root="Loss${e}DirectFrom${lo}To${hi}"
python3 - "$root" "$RUNNER_TEMP/ref/lower-11916-12300.answers" "$lo" "$hi" <<'VERIFY'
from pathlib import Path
import sys
name,ref=sys.argv[1:3]
a,b=map(int,sys.argv[3:])
def rows(p):
    return [tuple(map(int,l.split())) for l in Path(p).read_text().splitlines()]
expected=rows(ref)[a-11916:b-11916]
actual=rows(name+'.answers')
assert len(actual)==b-a and [(x,p,v) for x,p,_,v in actual]==[(x,p,v) for x,p,_,v in expected]
VERIFY
for phase in data table; do parallel "$root-$phase.txt"; done
python3 indexed_cube_benchmark.py "$root"
for sample in Legacy Indexed; do
  /usr/bin/time -f "$sample elapsed=%e memoryKiB=%M" lean -j1 -M 5000 -s 65536 "CubicBenchmark$sample.lean"
done
sed -i 's/^import GridPrimeJump$/import IndexedGridCubes/; s/def test := gridNode /def test := indexedGridNode /' "${root}Table.lean"
sed -i 's/^  grid_sound /  indexed_grid_sound /' "${root}Phi.lean"
check "${root}Table"
for phase in checks join0 join1 result; do
  if [[ -s "$root-$phase.txt" ]]; then parallel "$root-$phase.txt"; fi
  if [[ "$phase" == table && "${DIRECT_DIAG:-0}" == 1 ]]; then
    python3 direct_diagnostics.py "$root" "$base" "$e"
    lean -j1 -M 5000 -s 65536 DirectDiagnostics.lean || echo 'Interpreted diagnostic unavailable; continuing with the kernel proofs.'
  fi
done
while read -r m; do check "$m"; done <"$root-losses.txt"
tail -n 4 "${root}Total.lean"
tar czf "$RUNNER_TEMP/direct-$e-$lo-$hi.tgz" -- "${root}"*.lean "${root}"*.olean "${base}Input.lean" "${base}Input.olean" "${atlas}Table.lean" "${atlas}Table.olean" GridPrimeJump.olean
