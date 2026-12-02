#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
ulimit -Sn "$(ulimit -Hn)"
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
check BoundedVerified | tee "$build/bounded-axioms.txt"
cd "$build"
for name in count16 bounded a083677 a083684; do
  grep -Fx "'FiroozCert.Registered.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" bounded-axioms.txt
done
files=(OMAStatements/S_oeis_a083677.lean OMAStatements/S_oeis_a083684.lean RegisteredWindow.lean BoundedCounterexample.lean FullCover.lean BoundedVerified.lean BoundedVerified.olean)
sha256sum "${files[@]}" > bounded.sha256
tar czf "$RUNNER_TEMP/bounded-verdict.tgz" "${files[@]}" bounded-axioms.txt bounded.sha256
