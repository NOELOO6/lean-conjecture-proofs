#!/usr/bin/env bash
# Import the original common lemmas and preserve every independently checked replacement.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
id=$1
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
tar xzf "$RUNNER_TEMP/base/parity-common.tgz"
g++ -O3 -Wall -Wextra -std=c++20 parity_group_hints.cpp -o parity-hints
for e in 14 15; do
  ./parity-hints "$((10**e-1))" "parity-$e-hints.txt"
  python3 render_parity_ledger.py "$e" "parity-$e-hints.txt" .
done
python3 select_parity_jobs.py part 16 "$id" > "part-$id-list"
sed 's/$/.lean/' "part-$id-list" | xargs sha256sum > "original-$id.sha256"
check() { echo "Checking $1"; lean -j1 -M 5000 -s 65536 -o "$1.olean" "$1.lean"; }
export -f check
: > standalone.txt
: > bounded.txt
while read -r m; do
  if [[ $m == *Groups* ]]; then
    # Small computations can share one Lean process. The large ones use one theorem per file.
    weight=$(python3 -c 'import json,sys; e=sys.argv[1].removeprefix("DivisorParity").split("Groups")[0]; print(dict(json.load(open("parity-"+e+"-modules.json"))["leaves"])[sys.argv[1]])' "$m")
    if (( weight >= 350000 )); then
      python3 split_parity_module.py "$m" >> standalone.txt
      echo "$m" >> bounded.txt
      continue
    fi
  fi
  echo "$m" >> standalone.txt
done < "part-$id-list"
xargs -r -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <standalone.txt
xargs -r -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <bounded.txt
cat standalone.txt bounded.txt | sed 's/$/.olean/' > all-oleans.txt
cat standalone.txt bounded.txt | sed 's/$/.lean/' | xargs sha256sum > "part-$id-list-sha256"
cp bounded.txt "split-$id.txt"
tar czf "$RUNNER_TEMP/parity-part-$id.tgz" "split-$id.txt" "original-$id.sha256" "part-$id-list-sha256" -T all-oleans.txt
