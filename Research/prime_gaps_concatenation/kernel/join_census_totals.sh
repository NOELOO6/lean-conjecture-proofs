#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
ulimit -n 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { lean -j1 -M 13000 -s 65536 -o "$1.olean" "$1.lean"; }
for f in inputs sieve-inputs high-inputs-15 grid-certified fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
export LOSS_DIRECT=1 LOSS_JUMP_BUDGET=32 LOSS_SCOPED=1 DAG_PACKET_SIZE=32
python3 render_forest.py inputs 15
python3 render_positive_census.py trial
base=$(python3 -c 'from render_forest import input_name; print(input_name(15))')
python3 kernel_missing.py "${base}Input" RankAnchor UpperPrimeBand CensusPackedList CensusTrialProduct >missing-support.txt
while read -r m; do check "$m"; done < missing-support.txt
python3 restore_census_checked.py "$GITHUB_REPOSITORY" "$1.json"
python3 join_census_totals.py "$1" "$2"
check "$1" | tee "$1.axioms"
grep -F '[propext, Classical.choice, Quot.sound]' "$1.axioms"
sha256sum ConfirmedUpper*Total.lean "$1.lean" > "$1.sha256"
tar czf "$RUNNER_TEMP/joint.tgz" "$1".{lean,olean,json,sha256,axioms}
