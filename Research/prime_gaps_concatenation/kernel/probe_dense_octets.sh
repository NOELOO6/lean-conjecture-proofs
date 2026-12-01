#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
tar xzf "$RUNNER_TEMP/Rank-inputs.tgz"
tar xzf "$RUNNER_TEMP/lower-math-data.tgz"
mkdir -p "$RUNNER_TEMP/raw"
tar xzf "$RUNNER_TEMP/full-lower-numerical.tgz" -C "$RUNNER_TEMP/raw" deletions.bin
python3 probe_dense_octets.py . "$RUNNER_TEMP/raw"
timings="$RUNNER_TEMP/octet-rank-times.txt"
: >"$timings"
while read -r m; do
  lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"
done < octet-bench-inputs.txt
for s in 450048 900480 1350528; do
  for method in Existing Direct; do
    m="Octet$method$s"
    /usr/bin/time -ao "$timings" -f "$m elapsed=%e memory_KiB=%M" lean -j1 -M 11500 -s 65536 -o "$m.olean" "$m.lean"
  done
done
cat "$timings"
