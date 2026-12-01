#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
edges=("$@")
lo=$1; hi=${edges[-1]}
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { echo "Checking $1"; lean -j1 -M 11500 -s 65536 -o "$1.olean" "$1.lean"; }
for f in inputs sieve-inputs high-inputs-16 grid-certified fast-16; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
tar xzf "$RUNNER_TEMP/grid200/grid-certified.tgz"
for ((i=1;i<${#edges[@]};i++)); do
  a=${edges[i-1]}; b=${edges[i]}
  part=direct-16-$a-$b
  tar xzf "$RUNNER_TEMP/direct/$part/$part.tgz"
done
for m in ShiftedStart TraceAccess FixedWheel JumpTrace HintedTrace HintRoot CubicSurvivors PrimeStart PrimeLoss CubicJump DirectLoss GridPrimeJump JoinLossBands; do check "$m"; done
python3 render_loss_band.py 16 "${edges[@]}"
module="JoinedLoss16From${lo}To$hi"
check "$module"
python3 - "$module" "$lo" "$hi" "$RUNNER_TEMP/ref/lower-12-204.answers" <<'PY'
from pathlib import Path
import re,sys
m,lo,hi,p=sys.argv[1:];lo,hi=int(lo),int(hi)
records=[tuple(map(int,l.split())) for l in Path(p).read_text().splitlines()]
expected=sum(r[3] for r in records[lo-12:hi-12])
text=Path(m+'.lean').read_text()
assert re.search(rf'^theorem band{lo}To{hi} : linearSum .+ {lo} {hi-lo}={expected} :=',text,re.M)
print(f'Lean-verified total for the {hi-lo} original prime losses: {expected}')
PY
sha256sum "$module.lean" Loss16DirectFrom*Total.lean >lower-files.sha256
tar czf "$RUNNER_TEMP/joined-lower-prime-losses-$lo-$hi.tgz" "$module.lean" "$module.olean" Loss16DirectFrom*Total.lean lower-files.sha256
