#!/usr/bin/env bash
# Check a disjoint interval in one workspace so its prime lists never need to be transferred.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
offset=$1; end=$2; total=$((end-offset))
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
export CENSUS_ANCHOR_NAME="CensusAnchorFrom${offset}To${end}" CENSUS_ANCHOR_TILES="$offset,$end" DAG_PACKET_SIZE=32
bash "$kernel/rank_anchor_stage.sh" 15 0 0
cd "$kernel"
check() { echo "$1"; lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean"; }
export -f check
parallel() { xargs -r -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <"$1"; }
for m in CensusTrialWheel PrimeBatchCensus CensusCoprime CensusPackedList; do check "$m"; done
python3 render_positive_census.py trial
check CensusTrialProduct
points="$RUNNER_TEMP/points/upper-points.txt"
base=11603927040
if [[ -n ${CENSUS_REUSE_PARTS:-} ]]; then
  # Each imported leaf carries the same prime-list source that was checked by its worker.
  mkdir original-leaf-manifests
  tar xzf "$RUNNER_TEMP/gate/positive-gate.tgz"
  for ((i=0;i<CENSUS_REUSE_PARTS;i++)); do tar xzf "$RUNNER_TEMP/all/positive-bounds-$i/positive-part-$i.tgz"; done
  for file in positive-*.sha256;do sha256sum --quiet -c "$file"; mv "$file" original-leaf-manifests/;done
else
  for ((start=offset;start<end;start+=32)); do
    stop=$((start+32)); if ((stop>end)); then stop=$end; fi
    lo=$((base+122880*start)); hi=$((base+122880*stop))
    python3 render_packed_census.py "$lo" "$hi" "$points"
    parallel "positive-$lo-$hi-files.txt"
  done
fi
sha256sum PositiveBatch*.lean > positive-leaves.sha256
lo=$((base+122880*offset)); hi=$((base+122880*end))
python3 - "$offset" "$total" "$points" <<'PY'
from pathlib import Path
import os,re,sys
from render_census_interfaces import write
a,n=map(int,sys.argv[1:3])
name=os.environ['CENSUS_ANCHOR_NAME']
src=Path(name+'End.lean').read_text()
m=re.search(r'theorem tile'+str(a)+r' : \((\d+):ℕ\)\.primeCounting=(\d+)',src)
assert m and int(m[1])==11603927039+a*122880
lo=int(m[1])+1
write(Path.cwd(),lo,lo+n*122880,int(m[2]),Path(sys.argv[3]),name+'End','FiroozCount.'+name)
PY
ns="ConfirmedCensus${lo}To$hi"
for wave in bounds anchors points wrappers terminal; do parallel "$ns-$wave.txt"; done
python3 kernel_order.py UpperPrimeBand > upper-deps.txt
while read -r m; do
  if [[ ! -s "$m.olean" || $m == JoinLossBands || $m == UpperPrimeBand ]]; then check "$m"; fi
done <upper-deps.txt
python3 render_upper_prime_band.py "$lo" "$hi" "$points"
for list in ConfirmedUpper*-files.txt; do
  head -n -1 "$list" > upper-parts.txt; parallel upper-parts.txt
  check "$(tail -n 1 "$list")"
done
sha256sum "$ns"*.lean ConfirmedUpper*.lean >positive-final.sha256
sha256sum "$CENSUS_ANCHOR_NAME"*.lean > anchor-source.sha256
tar czf "$RUNNER_TEMP/positive-total-$offset-$total.tgz" -- "$ns"*.lean "$ns"*.olean* ConfirmedUpper*.lean ConfirmedUpper*.olean PositiveBatch*.json positive-*.sha256 "$CENSUS_ANCHOR_NAME"*.lean "$CENSUS_ANCHOR_NAME"*.olean anchor-source.sha256 anchor.queries anchor.answers
# These compact public interfaces retain every checked leaf for the eventual joint theorem.
tar czf "$RUNNER_TEMP/positive-interfaces-$offset-$total.tgz" -- PositiveBatch*.olean PositiveBatch*.ir PositiveBatch*.olean.server
