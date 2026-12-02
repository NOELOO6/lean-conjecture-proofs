#!/usr/bin/env bash
set -euo pipefail
ulimit -s 65536
off=$1; n=$2; end=$((off+n))
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
tar xzf "$RUNNER_TEMP/positive-total-$off-$n.tgz" positive-leaves.sha256
tar xzf "$RUNNER_TEMP/positive-interfaces-$off-$n.tgz" --wildcards 'PositiveBatch*.olean'
sha256sum PositiveBatch*.olean > original-interfaces.sha256
python3 render_positive_census.py trial
check() { lean -j1 -M 4800 -s 65536 -o "$1.olean" "$1.lean"; }
export -f check
for m in CensusTrialWheel PrimeBatchCensus CensusCoprime CensusPackedList CensusTrialProduct; do check "$m"; done
for ((start=off;start<end;start+=32)); do
  stop=$((start+32)); if ((stop>end)); then stop=$end; fi
  a=$((11603927040+122880*start)); b=$((11603927040+122880*stop))
  python3 render_packed_census.py "$a" "$b" "$RUNNER_TEMP/points/upper-points.txt"
done
sha256sum --quiet -c positive-leaves.sha256
awk '{sub(/[.]lean$/,"",$2);print $2}' positive-leaves.sha256 > leaves.txt
test -s leaves.txt
xargs -P 3 -n 1 bash -c 'check "$1" || exit 255' _ < leaves.txt
sha256sum --quiet -c original-interfaces.sha256
sed 's/$/.olean.private/' leaves.txt > proofs.txt
while read -r m; do test -s "$m"; done < proofs.txt
tar czf "$RUNNER_TEMP/private-$off-$n.tgz" -T proofs.txt positive-leaves.sha256 original-interfaces.sha256
