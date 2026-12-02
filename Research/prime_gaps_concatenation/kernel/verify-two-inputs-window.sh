#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
ulimit -Sn "$(ulimit -Hn)"
module=$1
shift
kernel="$GITHUB_WORKSPACE/Research/prime_gaps_concatenation/kernel"
project="$GITHUB_WORKSPACE/history"
build="$RUNNER_TEMP/combined"
cd "$project"
deps=$(lake env printenv LEAN_PATH)
check() {
  cp "$kernel/$1.lean" "$build/$1.lean"
  echo "Checking $1"
  /usr/bin/time -f "%e sec and %M KiB RSS" lake env env LEAN_PATH="$build:$deps" lean -j1 -M 57000 -s 65536 -R "$build" -o "$build/$1.olean" "$build/$1.lean"
}
mkdir -p "$build/OMAStatements"
check OMAStatements/S_oeis_a083677
check OMAStatements/S_oeis_a083684
check RegisteredWindow
check BoundedCounterexample
check FullCover
check LowerUpperPrimeCount
check LowerSieveCutoffs
check ModularPrimeEndpoint
check FinalPrimeCount16
