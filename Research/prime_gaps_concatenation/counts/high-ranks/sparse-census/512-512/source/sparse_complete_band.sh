#!/usr/bin/env bash
# A single worker proves the candidate upper bounds, interpolates the actual counts,
# and turns the requested prime quotients into a sum of least-prime-factor losses.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
a=$1;n=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
bash "$kernel/sparse_census_stage.sh" parts "$a" "$n"
mkdir -p "$RUNNER_TEMP/census"
cp "$RUNNER_TEMP/checked-census-$a-$n.tgz" "$RUNNER_TEMP/census/"
bash "$kernel/sparse_census_stage.sh" join "$a" "$n"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { echo "$1"; lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean"; }
python3 kernel_order.py UpperPrimeBand >upper-band-deps.txt
while read -r m; do
  if [[ ! -s "$m.olean" || $m == JoinLossBands || $m == UpperPrimeBand ]]; then check "$m"; fi
done <upper-band-deps.txt
lo=$((11603927040+122880*a)); hi=$((lo+122880*n))
python3 render_upper_prime_band.py "$lo" "$hi" "$RUNNER_TEMP/points/upper-points.txt"
list=$(compgen -G 'ConfirmedUpper*-files.txt' | head -1)
while read -r m; do check "$m"; done <"$list"
# Preserve the generated sources and public modules. The large private factor witnesses
# can be regenerated from the native sieve, verified against release-data.txt.
tar czf "$RUNNER_TEMP/complete-upper-band-$a-$n.tgz" -- ConfirmedUpper*.lean ConfirmedUpper*.olean "ConfirmedCensus${lo}To$hi.lean" "ConfirmedCensus${lo}To$hi.olean" CensusBounds*At*.lean CensusBounds*At*.json release-data.txt
