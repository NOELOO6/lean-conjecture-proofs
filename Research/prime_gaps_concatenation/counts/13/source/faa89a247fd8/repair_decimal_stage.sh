#!/usr/bin/env bash
# Assemble the already checked linked rows and bind the correctly scoped original rank oracle.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
e=$1;parts=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5900 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
tar xzf "$RUNNER_TEMP/linked-base.tgz"
for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/linked-${i}-checked.tgz"; done
for wave in dag"${e}"-join*.txt; do if [[ -s "$wave" ]]; then parallel "$wave"; fi; done
check "Dag${e}Phi"
test -s "Dag${e}Phi.olean"
g++ -std=c++20 -O3 -Wall -Wextra wheel_hints.cpp -o wheel-hints
check PairGroups
python3 render_repaired_endpoint.py "$e" ./wheel-hints
parallel "pair-total-$e-groups.txt"
check "Total${e}Result"
check "CertifiedDecimal${e}"
tar czf "$RUNNER_TEMP/complete-decimal-$e.tgz" -- "Dag${e}Phi.lean" "Dag${e}Phi.olean" "CertifiedDecimal${e}.lean" "CertifiedDecimal${e}.olean" "Total${e}"*.lean "Total${e}"*.olean "wheel${e}-hints.txt"
