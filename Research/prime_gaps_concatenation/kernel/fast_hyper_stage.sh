#!/usr/bin/env bash
# Check the actual signed bands independently, using a word-based inclusive rank lookup.
set -euo pipefail
ulimit -c 0
e=$1;band=$2
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; echo "$m"; lean -j1 -M 5700 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
tar xzf "$RUNNER_TEMP/inputs.tgz"
tar xzf "$RUNNER_TEMP/high-inputs-${e}.tgz"
if [[ "$band" == lookup ]]; then
  for m in SymmetricCount PrimeHyperbola HyperbolaSlice HyperbolaRow ClippedHeights ClippedSlice ClippedRow; do check "$m"; done
  python3 render_fast_dense.py "$e"
  parallel "Quick${e}-data.txt";check "Quick${e}Base"
  parallel "Quick${e}-checks.txt";check "Quick${e}Rank"
  tar czf "$RUNNER_TEMP/fast-${e}.tgz" -- Quick"${e}"*.olean Quick"${e}"*.lean SymmetricCount.olean PrimeHyperbola.olean HyperbolaSlice.olean HyperbolaRow.olean ClippedHeights.olean ClippedSlice.olean ClippedRow.olean
  exit 0
fi
tar xzf "$RUNNER_TEMP/fast-${e}.tgz"
python3 - "$e" "$band" <<'PY'
from pathlib import Path
from math import isqrt
from render_wheel import parameters
from render_hyper_rows import generate
from render_frozen import prime_counts
import sys
e=int(sys.argv[1]);band=sys.argv[2];x,y,_,_=parameters(e,4);z=y//4
b=isqrt(x//y);a=isqrt(isqrt(x));primes=prime_counts(a+500)
first=next(p for p in range(a+1,len(primes)) if primes[p])
section={'Top':(z-2000,z),'Bridge':(b-65,b+65),'First':(a,first)}[band]
generate(Path.cwd(),e,4,64,768,clipped=True,interval=section,label=f'Band{e}{band}',lookup=('Word13Table','WordCert13',232077792),fast_dense=True,max_primes=4)
PY
prefix="Band${e}${band}"
check "${prefix}Lookup"
parallel "${prefix}-pages.txt";parallel "${prefix}-parts.txt"
check "${prefix}Result"
tail -n 3 "${prefix}Result.lean"
tar czf "$RUNNER_TEMP/${prefix}.tgz" -- "${prefix}"*.lean "${prefix}"*.olean
