#!/usr/bin/env bash
# Prove lower bounds by certifying all listed primes with a single inverse per interval.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; offset=$2; total=$3; parts=$4; id=${5:-0}
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { echo "$1"; lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean"; }
export -f check
common() {
  check CensusTrialWheel
  check PrimeBatchCensus
  python3 render_positive_census.py trial
  check CensusTrialProduct
  g++ -std=c++20 -O3 -Wall -Wextra inverse_hint.cpp -lgmpxx -lgmp -o inverse-hint
}
blocks() {
  first=$1;last=$2
  lo=$((11603927040+122880*first));hi=$((11603927040+122880*last))
  python3 render_positive_groups.py "$lo" "$hi" "$RUNNER_TEMP/points/upper-points.txt" ./inverse-hint
  xargs -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <"positive-$lo-$hi-files.txt"
}
archive() {
  local name=$1
  sha256sum PositiveBatch*.lean >"positive-$name.sha256"
  tar czf "$RUNNER_TEMP/positive-$name.tgz" -- PositiveBatch*.lean PositiveBatch*.json PositiveBatch*.olean* PositiveBatch*.ir* "positive-$name.sha256"
}
case "$op" in
 prepare)
  common
  blocks "$offset" "$((offset+32))"
  archive gate
  ;;
 shard)
  common
  for ((k=32+id*32;k<total;k+=32*parts)); do
    end=$((k+32));if ((end>total)); then end=$total;fi
    blocks "$((offset+k))" "$((offset+end))"
  done
  archive "part-$id"
  ;;
 audit)
  common
  for f in inputs sieve-inputs high-inputs-15 grid-certified fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
  tar xzf "$RUNNER_TEMP/anchors/rank-anchors.tgz"
  for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace HintRoot CubicSurvivors PrimeStart PrimeLoss CubicJump DirectLoss RankAnchor; do check "$m";done
  export LOSS_DIRECT=1 LOSS_SCOPED=1
  python3 render_forest.py inputs 15
  check DirectAtlasGrid50Table;check DirectIn15Rank14Grid50Input
  tar xzf "$RUNNER_TEMP/gate/positive-gate.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/all/positive-bounds-$i/positive-part-$i.tgz"; done
  for file in positive-*.sha256;do sha256sum --quiet -c "$file";done
  lo=$((11603927040+122880*offset));hi=$((lo+122880*total))
  python3 join_bounded_census.py "$offset" "$total" "$RUNNER_TEMP/points/upper-points.txt"
  ns="ConfirmedCensus${lo}To$hi"
  for step in bounds anchors points terminal; do
    if [[ $step == bounds || $step == points ]]; then
      xargs -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <"$ns-$step.txt"
    else
      while read -r m; do check "$m"; done <"$ns-$step.txt"
    fi
  done
  python3 kernel_order.py UpperPrimeBand >upper-band-deps.txt
  while read -r m; do
    if [[ ! -s "$m.olean" || $m == JoinLossBands || $m == UpperPrimeBand ]]; then check "$m";fi
  done <upper-band-deps.txt
  python3 render_upper_prime_band.py "$lo" "$hi" "$RUNNER_TEMP/points/upper-points.txt"
  for list in ConfirmedUpper*-files.txt; do while read -r m;do check "$m";done <"$list";done
  sha256sum "$ns"*.lean ConfirmedUpper*.lean >positive-final.sha256
  tar czf "$RUNNER_TEMP/positive-total-$offset-$total.tgz" -- "$ns"*.lean "$ns"*.olean* ConfirmedUpper*.lean ConfirmedUpper*.olean PositiveBatch*.json positive-*.sha256
  ;;
esac
