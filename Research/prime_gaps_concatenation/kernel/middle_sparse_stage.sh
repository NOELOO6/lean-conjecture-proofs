#!/usr/bin/env bash
# Replay the signed arithmetic from immutable, already checked numerical inputs.
set -euo pipefail
op=$1;e=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
serial() { while read -r m; do check "$m"; done <"$1"; }
parallel() { xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  for m in RoughWheel SegmentedRough ClippedSweep PrimePanels PartialPanels DensePrimeRanks ClusteredSlices ClusterHint RootBound SymmetricCount PrimeHyperbola HyperbolaSlice HyperbolaRow; do check "$m"; done
  g++ -O3 -Wall -o wheel-hints wheel_hints.cpp
  python3 - "$e" <<'PYTHON'
from pathlib import Path
import sys,subprocess
from render_wheel import parameters
from render_sparse_rough import endpoint
from render_lmo import generate
e=int(sys.argv[1]);x,y,r,limit=parameters(e,2)
subprocess.run(['./wheel-hints',str(x),str(y),str(r),'32768',f'wheel{e}-hints.txt'],check=True)
endpoint(Path.cwd(),e,y,1105920,limit,4,'SegmentRough')
generate(e,'Extra'+str(e),2,True,None,True,16,128,upper_hyper=True)
PYTHON
  ;;
 levels) parallel "Extra${e}-levels.txt" ;;
 rough)
  parallel "Extra${e}-tiles.txt"
  parallel "Extra${e}-ranges.txt"
  parallel "Extra${e}-access.txt"
  serial "Extra${e}-table.txt"
  ;;
 freeze)
  parallel "Lmo${e}-dense-base-data.txt"
  serial "Lmo${e}-dense-base-end.txt"
  parallel "Lmo${e}-dense-checks.txt"
  serial "Lmo${e}-dense-final.txt"
  check "Lmo${e}Table"
  tar czf "$RUNNER_TEMP/sieve-inputs.tgz" -- *.olean Lmo"${e}"*.lean Lmo"${e}"-recipes.txt Hyper"${e}"*.lean
  ;;
 leaves)
  shard=$3;parts=$4;tar xzf "$RUNNER_TEMP/sieve-inputs.tgz"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "Lmo${e}-recipes.txt" > recipes.txt
  test -s recipes.txt
  xargs -d '\n' -P 2 -n 1 bash -c 'set -eu; for m in $1; do echo "$m"; lean -j1 -M 6000 -s 65536 -o "$m.olean" "$m.lean" || exit 255; done' _ <recipes.txt
  tr ' ' '\n' <recipes.txt | sed '/^$/d; s/$/.olean/' > checked-files.txt
  tar czf "$RUNNER_TEMP/sieve-${shard}.tgz" -T checked-files.txt
  ;;
 audit)
  parts=$3;tar xzf "$RUNNER_TEMP/sieve-inputs.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/sieve-${i}.tgz"; done
  check "Hyper${e}Result"
  check "Lmo${e}Phi"
  check "Lmo${e}End"
  ;;
esac
