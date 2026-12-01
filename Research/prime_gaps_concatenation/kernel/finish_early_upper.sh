#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
a=$1;n=$2; kernel="$PWD/Research/prime_gaps_concatenation/kernel"
bash "$kernel/sparse_census_stage.sh" join "$a" "$n"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
lo=$((11603927040+122880*a)); hi=$((lo+122880*n)); source="ConfirmedCensus${lo}To$hi"
case "$a-$n" in
0-128) sha=0a3876f2b16179a62872e6541be0c7d5866910f22865b54bed677958f102b491 ;;
128-384) sha=8bf1d94fa4d8110bfc6b4b1b52a904deb36d18230c696b01eaff3f28b5ec5d43 ;;
*) exit 2 ;;
esac
printf '%s  %s.lean\n' "$sha" "$source" | sha256sum --quiet -c -
check() { echo "$1"; lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean"; }
python3 kernel_order.py UpperPrimeBand >upper-band-deps.txt
while read -r m; do if [[ ! -s "$m.olean" || $m == JoinLossBands || $m == UpperPrimeBand ]]; then check "$m"; fi; done <upper-band-deps.txt
python3 render_upper_prime_band.py "$lo" "$hi" "$RUNNER_TEMP/points/upper-points.txt"
for list in ConfirmedUpper*-files.txt;do while read -r m;do check "$m";done <"$list";done
sha256sum ConfirmedUpper*.lean > upper-files.sha256
tar czf "$RUNNER_TEMP/early-upper-$a-$n.tgz" -- ConfirmedUpper*.lean ConfirmedUpper*.olean upper-files.sha256
# Preserve the exact kernel dependencies of this partial sum for the later combined theorem.
tar czf "$RUNNER_TEMP/early-upper-interface-$a-$n.tgz" -- FactorPacket*At*.olean* FactorPacket*At*.ir* CapsuleOrd32768.olean* CapsuleOrd32768.ir* CensusBounds*At*.olean* "$source".olean
