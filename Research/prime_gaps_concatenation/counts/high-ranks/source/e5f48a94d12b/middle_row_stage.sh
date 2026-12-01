#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
e=$1;r=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 5700 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
for f in inputs sieve-inputs "high-inputs-$e" grid-certified "fast-$e"; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace CubicSurvivors PrimeStart PrimeLoss PrimeRowLoss; do check "$m"; done
python3 render_forest.py inputs "$e"
check LossAtlasTable;check "Loss${e}Input"
g++ -std=c++20 -O3 -Wall -Wextra linked_trace.cpp -o linked-trace
python3 render_middle_row.py "$e" ./linked-trace "$r"
root=$(cat middle-row-name.txt)
test -s "$root-losses.txt"
for phase in data table checks join0 join1 result; do
  if [[ -s "$root-$phase.txt" ]]; then parallel "$root-$phase.txt"; fi
done
while read -r m; do check "$m"; done <"$root-losses.txt"
check "${root}Row"
tail -n 4 "${root}Row.lean"
tar czf "$RUNNER_TEMP/middle-row-$e-$r.tgz" -- "${root}"*.lean "${root}"*.olean "Loss${e}Input.lean" "Loss${e}Input.olean" LossAtlasTable.lean LossAtlasTable.olean
