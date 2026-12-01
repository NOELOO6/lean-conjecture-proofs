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
for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace HintRoot CubicSurvivors PrimeStart PrimeLoss CubicJump DirectLoss; do check "$m"; done
export LOSS_DIRECT=1 LOSS_JUMP_BUDGET=32 LOSS_SCOPED=1
export DAG_PACKET_SIZE=${DAG_PACKET_SIZE:-32}
python3 render_forest.py inputs "$e"
base=$(python3 -c 'import sys;from render_forest import input_name;print(input_name(int(sys.argv[1])))' "$e")
atlas=$(python3 -c 'import sys;from render_forest import atlas_name;print(atlas_name(int(sys.argv[1])))' "$e")
check "${atlas}Table";check "${base}Input"
g++ -std=c++20 -O3 -Wall -Wextra linked_trace.cpp -o linked-trace
check RevealedTrace
tar xzf "$RUNNER_TEMP/spine/ledger-base.tgz" --wildcards 'SieveLedger15termData*.olean' SieveLedger15Term.olean
tar xzf "$RUNNER_TEMP/receipt-indices/parts-indices.tgz" cubic.bin
python3 render_last_receipts.py 15 ./linked-trace cubic.bin
root=IndependentCubicLeaves15
for phase in data table checks join0 join1 result; do
  if [[ -s "$root-$phase.txt" ]]; then parallel "$root-$phase.txt"; fi
done
check "${root}Values";check "${root}End"
tar czf "$RUNNER_TEMP/independent-cubic-leaves.tgz" -- "$root"*.lean "$root"*.olean independent-cubic.queries independent-cubic.answers cubic.bin
