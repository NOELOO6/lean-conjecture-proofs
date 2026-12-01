#!/usr/bin/env bash
# Generate the trace at 10^14 using persistent checked tables as its eventual leaves.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
serial() { while read -r m; do echo "$m"; lean -j1 -M 6000 -s 65536 -o "$m.olean" "$m.lean"; done <"$1"; }
tar xzf "$RUNNER_TEMP/inputs.tgz"
g++ -std=c++20 -Wall -Wextra -O3 linked_trace.cpp -o linked-trace
/usr/bin/time -f 'elapsed=%e memoryKiB=%M' python3 render_linked_trace.py . 14 ./linked-trace
python3 - <<'PY'
from pathlib import Path
from render_wheel import parameters
from render_frozen import prime_counts
from render_dense import make
_,y,_,_=parameters(14,2)
ps=[q for q,z in enumerate(prime_counts(y)) if z]
make(Path.cwd(),'Lmo14',y,ps)
PY
# Earlier factor and index proofs are available in the pinned 10^14 input.
lean -j1 -M 6000 -s 65536 -o DensePrimeRanks.olean DensePrimeRanks.lean
parallel Lmo14-dense-base-data.txt
serial Lmo14-dense-base-end.txt
parallel Lmo14-dense-checks.txt
serial Lmo14-dense-final.txt
parallel dag14-data.txt
tar czf "$RUNNER_TEMP/linked-14.tgz" -- Dag14*.lean Dag14Data*.olean dag14-*.txt Transfer14End.lean Lmo14Density*.lean Lmo14Density*.olean DensePrimeRanks.olean
