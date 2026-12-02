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
# The complete proof needs both the compiled inputs and space for Lean's
# working memory. Compress the temporary inputs on the disposable runner.
if [[ "$module" == VerifiedConcatenations ]]; then
  test "${GITHUB_ACTIONS:-}" = true
  test "${RUNNER_ENVIRONMENT:-}" = github-hosted
  if ! command -v mkfs.btrfs >/dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y btrfs-progs
  fi
  img=$(mktemp "$RUNNER_TEMP/lean-inputs.XXXXXXXX")
  truncate -s 72G "$img"
  mkfs.btrfs -q -d single -m single "$img"
  mkdir "$build"
  sudo mount -o loop,nodev,nosuid,compress-force=zstd:2 "$img" "$build"
  sudo chown "$(id -u):$(id -g)" "$build"
fi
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
sync -f "$build"
df -h "$build" /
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
  cp "$kernel/$1.lean" "$build/$1.lean"
  lake env env LEAN_PATH="$build:$deps" lean -j1 -M 57000 -s 65536 -R "$build" -o "$build/$1.olean" "$build/$1.lean"
}
mkdir -p "$build/OMAStatements"
check OMAStatements/S_oeis_a083677
check OMAStatements/S_oeis_a083684
check RegisteredWindow
check BoundedCounterexample
check FullCover
check RegisteredPending | tee "$build/bounded-axioms.txt"
cd "$build"
for name in bounded a083677 a083684; do
  grep -Fx "'FiroozCert.Registered.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" bounded-axioms.txt
done
files=(OMAStatements/S_oeis_a083677.lean OMAStatements/S_oeis_a083684.lean RegisteredWindow.lean BoundedCounterexample.lean FullCover.lean RegisteredPending.lean RegisteredPending.olean)
sha256sum "${files[@]}" > bounded.sha256
tar czf "$RUNNER_TEMP/bounded-verdict.tgz" "${files[@]}" bounded-axioms.txt bounded.sha256
