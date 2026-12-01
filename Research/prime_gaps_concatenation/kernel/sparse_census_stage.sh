#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; offset=$2; total=$3
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
for f in inputs sieve-inputs high-inputs-15 grid-certified fast-15; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
width=32768
for m in FactorCapsuleSpec FactorCapsule CapsuleCoordinates; do check "$m"; done
python3 kernel_order.py CapsuleBounds >census-order.txt
while read -r m; do if [[ $m == CapsuleBounds || ! -s "$m.olean" ]]; then check "$m"; fi; done <census-order.txt
if [[ $op == parts ]]; then
  python3 render_capsules.py ordinal "$width"
  check "CapsuleOrd$width"
  g++ -std=c++20 -Wall -Wextra -O3 factor_windows.cpp -o factor-windows
  stop=$((offset+total))
  : >release-data.txt
  for ((tile=offset;tile<stop;tile+=8)); do
    count=$((stop-tile)); if ((count>8)); then count=8; fi
    start=$((386797568+4096*tile))
    ./factor-windows "$width" "$start" "$count" factor-input
    starts=$(python3 -c 'import sys;s,c=map(int,sys.argv[1:]);print(",".join(str(s+4096*j) for j in range(c)))' "$start" "$count")
    python3 render_capsules.py packet "$width" "$starts" factor-input
    python3 render_census_bounds.py part "$width" "$start" "$count" factor-input "$RUNNER_TEMP/points/upper-points.txt"
    f=FactorPacket32768At$start
    g=CensusBounds32768At$start
    check "$f";check "$g"
    sha256sum "$f.lean" "$g.lean" >>release-data.txt
  done
  tar czf "$RUNNER_TEMP/checked-census-$offset-$total.tgz" -- FactorPacket*At*.olean* FactorPacket*At*.ir* CapsuleOrd32768.olean* CapsuleOrd32768.ir* CensusBounds*At*.lean CensusBounds*At*.olean CensusBounds*At*.json release-data.txt
else
  tar xzf "$RUNNER_TEMP/anchors/rank-anchors.tgz"
  for archive in "$RUNNER_TEMP"/census/checked-census-*.tgz; do tar xzf "$archive"; done
  # Earlier archives supplied the public kernel module but omitted the companion files
  # required when a legacy module imports a modern Lean module. Regenerate the exact packets.
  if ! compgen -G 'FactorPacket*At*.olean.server' >/dev/null; then
    python3 render_capsules.py ordinal "$width"
    check "CapsuleOrd$width"
    g++ -std=c++20 -Wall -Wextra -O3 factor_windows.cpp -o factor-windows
    for ((tile=offset;tile<offset+total;tile+=8)); do
      count=$((offset+total-tile)); if ((count>8)); then count=8; fi
      start=$((386797568+4096*tile))
      ./factor-windows "$width" "$start" "$count" factor-input
      starts=$(python3 -c 'import sys;s,c=map(int,sys.argv[1:]);print(",".join(str(s+4096*j) for j in range(c)))' "$start" "$count")
      python3 render_capsules.py packet "$width" "$starts" factor-input
      python3 render_census_bounds.py part "$width" "$start" "$count" factor-input "$RUNNER_TEMP/points/upper-points.txt"
      check "FactorPacket32768At$start"
    done
    sha256sum --quiet -c release-data.txt
  fi
  for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace HintRoot CubicSurvivors PrimeStart PrimeLoss CubicJump DirectLoss RankAnchor; do check "$m"; done
  export LOSS_DIRECT=1 LOSS_SCOPED=1
  python3 render_forest.py inputs 15
  check DirectAtlasGrid50Table;check DirectIn15Rank14Grid50Input
  lo=$((11603927040+offset*122880));hi=$((lo+total*122880))
  rank=$(python3 -c 'import re,sys;from pathlib import Path;p=Path("PrimeCensusAnchors15End.lean").read_text();print(re.search(r"theorem tile"+sys.argv[1]+r" : \([0-9]+:ℕ\)\.primeCounting=([0-9]+)",p)[1])' "$offset")
  python3 render_census_tree.py "$lo" "$hi" "$rank" "$RUNNER_TEMP/points/upper-points.txt"
  ns=ConfirmedCensus${lo}To$hi
  check "$ns"
  tar czf "$RUNNER_TEMP/confirmed-census-$offset-$total.tgz" -- "$ns.lean" "$ns.olean" PrimeCensusAnchors15End.lean CensusBounds*At*.json
fi
