#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
e=$1;op=$2;id=${3:-0}
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5800 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
tar xzf "$RUNNER_TEMP/inputs.tgz";tar xzf "$RUNNER_TEMP/high-inputs-${e}.tgz";tar xzf "$RUNNER_TEMP/fast-${e}.tgz"
if [[ "$op" == audit ]]; then
  while IFS= read -r -d '' f; do tar xzf "$f"; done < <(find "$RUNNER_TEMP/bands" -name '*.tgz' -print0)
  python3 upper_schedule.py "$e" audit
  check "Upper${e}Complete"
  exit 0
fi
python3 upper_schedule.py "$e" generate "$id"
prefix=$(python3 upper_schedule.py "$e" lookup "$id")
check "${prefix}Lookup"
parallel "${prefix}-pages.txt";parallel "${prefix}-parts.txt"
check "${prefix}Result"
tail -n 3 "${prefix}Result.lean"
tar czf "$RUNNER_TEMP/upper-${e}-${id}.tgz" -- "${prefix}"*.olean "${prefix}Result.lean"
