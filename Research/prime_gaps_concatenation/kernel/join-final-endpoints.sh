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
cd "$RUNNER_TEMP/inputs"
all=()
for x in window trillion ten-trillion parity billion ten-billion hundred-billion "$@"; do
  all+=("$x.tgz")
done
df -h .
RELEASE_RUNNER_INPUTS=1 python3 "$kernel/merge_checked_closures.py" "$build" "${all[@]}"
sha256sum -c balance.sha256
tar xzf balance-joins.tgz --keep-old-files -C "$build"
cmp SharedBalanceRoots.olean "$build/SharedBalanceRoots.olean"
available=$(df -B1 --output=avail / | tail -1)
swap_gib=$(( available / 1073741824 - 4 ))
if (( swap_gib > 48 )); then swap_gib=48; fi
if (( swap_gib <= 0 )); then df -h /; exit 1; fi
sudo fallocate -l "${swap_gib}G" /swapfile-roots
sudo chmod 600 /swapfile-roots
sudo mkswap /swapfile-roots
sudo swapon /swapfile-roots
cd "$project"
deps=$(lake env printenv LEAN_PATH)
check() {
  cp "$kernel/$1.lean" "$build/"
  lake env env LEAN_PATH="$build:$deps" lean -j1 -M 57000 -s 65536 -R "$build" -o "$build/$1.olean" "$build/$1.lean"
}
if [[ "$module" == VerifiedConcatenations ]]; then
  check ModularPrimeEndpoint
  check FinalPrimeCount16
fi
check "$module" | tee "$build/axioms.txt"
cd "$build"
for id in 083677 083684; do
  grep -Fx "'FiroozCert.$module.a$id' depends on axioms: [propext, Classical.choice, Quot.sound]" axioms.txt
done
sha256sum "$module.lean" "$module.olean" > final.sha256
tar czf "$RUNNER_TEMP/root-verdict.tgz" "$module.lean" "$module.olean" axioms.txt final.sha256
