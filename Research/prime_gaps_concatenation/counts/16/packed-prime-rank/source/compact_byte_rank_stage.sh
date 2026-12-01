#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; lean -j1 -M 10500 -s 65536 -o "$m.olean" "$m.lean"; }
tar xzf "$RUNNER_TEMP/inputs.tgz"
tar xzf "$RUNNER_TEMP/high-inputs-16.tgz"
tar xzf "$RUNNER_TEMP/fast-16.tgz"
python3 kernel_order.py WheelByteRanks >byte-deps.txt
while read -r m; do if [[ ! -s "$m.olean" ]]; then check "$m"; fi; done <byte-deps.txt
stem=$(python3 render_byte_ranks.py . 14 544 128)
while read -r m; do echo "Checking $m"; check "$m"; done <"$stem-order.txt"
python3 measure_byte_ranks.py . lower-cube-sample-12000.txt "$stem" 2088958
for kind in Existing Packed; do
  while read -r m; do
    /usr/bin/time -f "$kind %e %M" -o "$RUNNER_TEMP/byte-rank-timings.txt" -a lean -j1 -M 10500 -s 65536 "$m.lean"
  done <"measure-$kind.txt"
done
sha256sum "$stem"*.lean >byte-rank.sha256
tar czf "$RUNNER_TEMP/byte-rank.tgz" -- "$stem"*.olean "$stem"End.lean byte-rank.sha256 WheelByteRanks.olean
