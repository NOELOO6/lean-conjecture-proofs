#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
width=$1;count=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
for m in FactorCapsuleSpec FactorCapsule CapsuleCoordinates; do check "$m"; done
python3 render_capsules.py ordinal "$width"
check "CapsuleOrd$width"
g++ -O3 -Wall -Wextra -std=c++20 factor_windows.cpp -o factor-windows
for k in 386797568 1547173888; do
  ./factor-windows "$width" "$k" "$count" factor-input
  starts=$(python3 -c 'import sys; k,n,w=map(int,sys.argv[1:]);print(",".join(str(k+i*(w//8)) for i in range(n)))' "$k" "$count" "$width")
  python3 render_capsules.py packet "$width" "$starts" factor-input
  mod="FactorPacket${width}At$k"
  check "$mod"
  du -h "$mod".olean*
done
tar czf "$RUNNER_TEMP/actual-factor-capsules.tgz" -- FactorPacket*.lean FactorPacket*.olean "CapsuleOrd$width.lean" "CapsuleOrd$width.olean" FactorCapsuleSpec.olean
