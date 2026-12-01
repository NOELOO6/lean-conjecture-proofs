#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
e=$1
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
tar xzf "$RUNNER_TEMP/inputs.tgz"
tar xzf "$RUNNER_TEMP/high-inputs-${e}.tgz"
check ShiftedStart
python3 render_shifted.py "$e"
check "Shift${e}Base"
xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 5600 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"Shift${e}-parts.txt"
check "Shift${e}Result"
tail -n 5 "Shift${e}Result.lean"
tar czf "$RUNNER_TEMP/Shift${e}.tgz" -- Shift"${e}"*.lean Shift"${e}"*.olean
