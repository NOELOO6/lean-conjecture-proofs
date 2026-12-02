#!/usr/bin/env bash
# Audit Word16Table from the 18 cached prime-rank shards and certify Total16Result (e=16 semiprimes).
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1
e=16
rank_parts=18
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"

unpack_ranks() {
  tar xzf "$RUNNER_TEMP/rank-setup.tgz"
  rm -f "$RUNNER_TEMP/rank-setup.tgz"
  tar xzf "$RUNNER_TEMP/rank-gate.tgz"
  rm -f "$RUNNER_TEMP/rank-gate.tgz"
  for ((i=0; i<rank_parts; i++)); do
    tar xzf "$RUNNER_TEMP/rank-${i}.tgz"
    rm -f "$RUNNER_TEMP/rank-${i}.tgz"
  done
  df -h . "$RUNNER_TEMP" || true
}

check_mem() {
  local m=$1
  local mem=${2:-14000}
  echo "Checking $m (-M $mem)"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' -o "$RUNNER_TEMP/last-time.txt" \
    lean -j1 -M "$mem" -s 65536 -o "$m.olean" "$m.lean"
  cat "$RUNNER_TEMP/last-time.txt"
}

ulimit -n 65536
unpack_ranks
for ((i=0;i<16;i++)); do
  tar xzf "$RUNNER_TEMP/all/semiprimes-16-part-${i}/pair-16-${i}.tgz"
done
tar xzf "$RUNNER_TEMP/verified-semiprimes-16.tgz"
check_mem SemiprimeEndpoint
check_mem CheckedPairs16 | tee "$RUNNER_TEMP/pairs.log"
grep -F '[propext, Classical.choice, Quot.sound]' "$RUNNER_TEMP/pairs.log"
lean -j1 -M 14000 --run ListSieveImports.lean . CheckedPairs16 > pairs16.txt
python3 package_root_prerequisite.py . pairs16.txt "$RUNNER_TEMP/pairs16.tgz"
