#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 131072
e=$1;n="CompleteDirect$e"
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
export LOSS_DIRECT=1 LOSS_SCOPED=1 LOSS_GRID=1000 LOSS_RANK=16 DAG_PACKET_SIZE=256
g++ -std=c++20 -O3 -Wall -Wextra linked_trace.cpp -o linked-trace
/usr/bin/time -f 'elapsed=%e memoryKiB=%M' python3 render_full_direct.py "$e" ./linked-trace
python3 kernel_order.py DagCount > trace-deps.txt
while read -r m; do lean -j1 -M 5000 -s 65536 -o "$m.olean" "$m.lean"; done <trace-deps.txt
xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5000 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$n-data.txt"
sha256sum full-direct.bin > "$RUNNER_TEMP/trace-$e.sha256"
cat full-direct.answers
tar czf "$RUNNER_TEMP/full-direct-$e.tgz" -- "$n"*.lean "${n}Data"*.olean "$n"-*.txt "FullDirectEnd$e.lean" full-direct.answers
# The binary suffices to regenerate every numerical page in a different packet layout.
gzip -c -1 full-direct.bin > "$RUNNER_TEMP/trace-$e.bin.gz"
du -h "$RUNNER_TEMP/full-direct-$e.tgz" "$RUNNER_TEMP/trace-$e.bin.gz"
