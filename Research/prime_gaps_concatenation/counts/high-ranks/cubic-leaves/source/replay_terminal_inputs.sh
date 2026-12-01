#!/usr/bin/env bash
# Called after the high-rank replay has built its common sources and Lean libraries.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
lean -j1 -M 6200 -s 65536 -o RevealedTrace.olean RevealedTrace.lean
g++ -std=c++20 -Wall -Wextra -O3 linked_trace.cpp -o linked-trace
python3 rebuild_quadrillion_terms.py
xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5700 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <original-term-modules.txt
lean -j1 -M 6200 -s 65536 -o SieveLedger15Term.olean SieveLedger15Term.lean
mkdir -p "$RUNNER_TEMP/spine" "$RUNNER_TEMP/receipt-indices"
tar czf "$RUNNER_TEMP/spine/ledger-base.tgz" -- SieveLedger15termData*.olean SieveLedger15Term.olean
tar czf "$RUNNER_TEMP/receipt-indices/parts-indices.tgz" cubic.bin
