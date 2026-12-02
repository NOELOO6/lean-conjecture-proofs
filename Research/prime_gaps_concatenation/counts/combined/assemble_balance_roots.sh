#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
here="$GITHUB_WORKSPACE/Research/prime_gaps_concatenation/kernel"
build="$RUNNER_TEMP/balanced-roots"
project="$GITHUB_WORKSPACE/history"
labels=(window trillion ten-trillion parity)
if [ "$1" = all ]; then labels+=(billion ten-billion hundred-billion); fi
inputs=()
for label in "${labels[@]}"; do inputs+=("$RUNNER_TEMP/inputs/$label.tgz"); done
python3 "$here/merge_root_inputs.py" "$build" "${inputs[@]}"
if [ "$1" = early ]; then exit 0; fi
# Use precisely the published source modules for the congruence, checking every missing import.
for m in Obstruction Boundary DecadeTable ModCounts FiveChecks FourChecks ThreeChecks EndpointResidues UpperChecks Beyond13 ResidueBalance; do
  cp "$project/Research/prime_gaps_concatenation/$m.lean" "$build/"
done
cp "$here/SharedBalanceRoots.lean" "$build/"
cd "$project"
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
python3 "$here/kernel_missing.py" SharedBalanceRoots > missing.txt
while read -r m; do
  echo "Checking $m"
  (cd "$project" && lake env env LEAN_PATH="$LEAN_PATH" lean -j1 -M 12500 -s 65536 -R "$build" -o "$build/$m.olean" "$build/$m.lean")
done < missing.txt
test -s SharedBalanceRoots.olean
sha256sum SharedBalanceRoots.lean SharedBalanceRoots.olean > balance.sha256

sed "s/$/.olean/" missing.txt > new-modules.txt
tar czf balance-joins.tgz -T new-modules.txt
