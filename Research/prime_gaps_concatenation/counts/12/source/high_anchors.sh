#!/usr/bin/env bash
# The signed layers use only the already verified rank oracle through 232,077,792.
set -euo pipefail
op=$1;e=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
serial() { while read -r m; do check "$m"; done <"$1"; }
parallel() { xargs -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 6000 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  for m in PrimeFlagRange DensePrimeRanks ClusteredSlices ClusterHint RootBound; do check "$m"; done
  g++ -O3 -Wall -o wheel-hints wheel_hints.cpp
  python3 - "$e" <<'PY'
from pathlib import Path
import sys,subprocess
from render_wheel import parameters
from render_lmo import generate
e=int(sys.argv[1]);x,y,r,_=parameters(e,4)
subprocess.run(['./wheel-hints',str(x),str(y),str(r),'32768',f'wheel{e}-hints.txt'],check=True)
generate(e,'SegmentRough',4,True,('WordCert13','Word13Table',232077792),True,16,256,True,32768)
pre=f'Lmo{e}'
for phrase,base,end in [('factor-base','factor-base',pre+'FactorLookup'),('index-base','index-base',pre+'IndexBase')]:
    names=Path(pre+'-'+base+'.txt').read_text().split()
    if phrase=='factor-base':
        data=[m for m in names if m.startswith(pre+'FactorData')];seed=[pre+'FlagSeed']
        pages=[m for m in names if m.startswith(pre+'FlagPart')]
        batches=[('factor-data',data),('flag-seed',seed),('flag-parts',pages),('factor-tables',[pre+'Flags',end])]
    else:batches=[('index-data',names[:-1]),('index-table',[end])]
    for k,ls in batches:Path(pre+'-'+k+'.txt').write_text('\n'.join(ls)+'\n')
PY
  ;;
 factor)
  parallel "Lmo${e}-factor-data.txt"
  serial "Lmo${e}-flag-seed.txt"
  parallel "Lmo${e}-flag-parts.txt"
  serial "Lmo${e}-factor-tables.txt"
  parallel "Lmo${e}-factor-checks.txt"
  check "Lmo${e}Factors"
  ;;
 index)
  parallel "Lmo${e}-index-data.txt"
  serial "Lmo${e}-index-table.txt"
  parallel "Lmo${e}-index-checks.txt"
  check "Lmo${e}Index"
  ;;
 dense)
  parallel "Lmo${e}-dense-base-data.txt"
  serial "Lmo${e}-dense-base-end.txt"
  parallel "Lmo${e}-dense-checks.txt"
  serial "Lmo${e}-dense-final.txt"
  check "Lmo${e}Table"
  ;;
 freeze)
  tar czf "$RUNNER_TEMP/high-inputs-${e}.tgz" -- Lmo"${e}"*.olean Lmo"${e}"*.lean Lmo"${e}"*.txt wheel"${e}"-hints.txt PrimeFlagRange.olean DensePrimeRanks.olean ClusteredSlices.olean ClusterHint.olean RootBound.olean
  ;;
 terms)
  parallel "Lmo${e}-ordinary-pages.txt"
  check "Lmo${e}Ordinary"
  check "Lmo${e}Anchors"
  tar czf "$RUNNER_TEMP/high-terms-${e}.tgz" -- Lmo"${e}"BandoAt*.olean Lmo"${e}"Ordinary.olean Lmo"${e}"Anchors.olean
  ;;
esac
