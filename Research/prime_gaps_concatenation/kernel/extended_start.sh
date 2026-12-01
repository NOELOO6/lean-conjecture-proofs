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
prefix="Initial37At${e}"
python3 render_shifted.py "$e" 37
check "${prefix}Base"
xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 5600 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"${prefix}-parts.txt"
check "${prefix}Result"
tail -n 5 "${prefix}Result.lean"
tar czf "$RUNNER_TEMP/${prefix}.tgz" -- "${prefix}"*.lean "${prefix}"*.olean
