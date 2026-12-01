#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
parts=64;n=Grid1000
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5700 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
tar xzf "$RUNNER_TEMP/inputs.tgz"
tar xzf "$RUNNER_TEMP/grid-certified.tgz"
  tar xzf "$RUNNER_TEMP/grid200/grid-certified.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/all/billion-checked-$i/checked-$i.tgz"; done
  python3 billion_grid.py "$RUNNER_TEMP/header.bin" audit
  for f in "${n}"-join*.txt; do
    while read -r m; do
      echo "Checking $m"
      /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 11500 -s 65536 -o "$m.olean" "$m.lean"
    done < "$f"
  done
  echo "Checking ${n}Table"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 11500 -s 65536 -o "${n}Table.olean" "${n}Table.lean"
  # Split the final table from the already archived tile certificates.
  cat "${n}"-join*.txt "${n}"-end.txt | sed 's/$/.olean/' > joins.txt
  tar czf "$RUNNER_TEMP/billion-joins.tgz" -T joins.txt

