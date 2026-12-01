#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; ns=SharedLower16
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "Checking $m"; lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
export -f check
parallel() { xargs -r -d '\n' -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <"$1"; }
case "$op" in
prepare)
  cap=$2; budget=$3; src="$RUNNER_TEMP/full-lower"; mkdir -p "$src"
  python3 - "$src" <<'PY'
from pathlib import Path
from sys import argv
from render_frozen import prime_counts
ps=[j for j,prime in enumerate(prime_counts(215443)) if prime];assert len(ps)==19244
(Path(argv[1])/'query').write_text(f'{10**16-1} {ps[-1]}\n')
PY
  g++ -std=c++20 -O3 -Wall -Wextra linked_trace.cpp -o linked-trace
  export PHI_LEDGER="$src/receipts" GRID_JUMP_BUDGET="$budget"
  ./linked-trace sizes 861772 "$cap" "$LOWER_INPUTS/lower.limits" "$src/query" /dev/null /dev/null 37 12000000 jumps 16 "$budget"
  /usr/bin/time -f 'numerical graph elapsed=%e peak_KiB=%M' ./linked-trace forest 861772 "$cap" "$LOWER_INPUTS/lower.limits" "$src/query" "$src/nodes.bin" "$src/answers" 37 12000000 jumps 16 "$budget"
  python3 encode_linked_losses.py "$src"
  python3 - "$src" "$LOWER_INPUTS" "$cap" "$budget" <<'PY'
from pathlib import Path
import sys,json
src,ref=map(Path,sys.argv[1:3]);cap,budget=map(int,sys.argv[3:]);facts=json.loads((ref/'result.json').read_text());x,p,i,v=map(int,(src/'answers').read_text().split());shape=json.loads((src/'linked-dimensions.json').read_text())
assert i+1==shape['rows'] and x==facts['bound'] and v==facts['wheel_survivors']-facts['lower_loss']==460465621186423
(src/'parameters.json').write_text(json.dumps({'rank_bound':cap,'jump_width':budget,'x':x,'prime':p,'rough':v},indent=2)+'\n')
print('Independent original 79-band total agrees with the single shared graph',v,shape,flush=True)
PY
  (cd "$src" && sha256sum graph.bin receipts.terms deletions.bin answers linked-dimensions.json parameters.json > raw.sha256 && tar czf "$RUNNER_TEMP/full-lower-numerical.tgz" graph.bin receipts.terms deletions.bin answers linked-dimensions.json parameters.json raw.sha256)
  ;;
base)
  src="$RUNNER_TEMP/full-lower";mkdir -p "$src";tar xzf "$RUNNER_TEMP/full-lower-numerical.tgz" -C "$src"
  (cd "$src" && sha256sum --quiet -c raw.sha256)
  cap=$(python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["rank_bound"])' "$src/parameters.json")
  case "$cap" in 1077203149) r=14 ;; 2499993750) r=15 ;; 11603983879) r=16 ;; *) exit 2 ;; esac
  base="DirectIn16Rank${r}Grid1000"
  python3 render_linked_lower.py . 16 "$src" "$cap" "$base" DirectAtlasGrid1000 "$base.pc" "$base.ranks"
  python3 kernel_order.py LinkedLossReceipts DagCount >structure-order.txt
  while read -r m; do check "$m"; done <structure-order.txt
  parallel "$ns-data.txt"; while read -r m; do check "$m"; done <"$ns-tables.txt";check "${ns}Graph"
  checks="$ns-Step-checks.txt"; n=$(wc -l <"$checks"); for i in 1 "$((n/2+1))" "$n";do m=$(sed -n "${i}p" "$checks");if [[ ! -s "$m.olean" ]];then check "$m";fi;done
  tar czf "$RUNNER_TEMP/lower-graph-base.tgz" -- *.olean "$ns"*.lean "$ns"-*.txt
  ;;
shard)
  part=$2;count=$3;tar xzf "$RUNNER_TEMP/lower-graph-base.tgz"
  awk -v part="$part" -v n="$count" '(NR-1)%n==part' "$ns-Step-checks.txt" >assigned.txt
  test -s assigned.txt
  while read -r m;do if [[ ! -s "$m.olean" ]];then echo "$m";fi;done <assigned.txt >unchecked.txt
  parallel unchecked.txt
  sed 's/$/.olean/' assigned.txt >files.txt
  tar czf "$RUNNER_TEMP/lower-graph-$part.tgz" -T files.txt
  ;;
audit)
  count=$2;tar xzf "$RUNNER_TEMP/lower-graph-base.tgz"
  for ((k=0;k<count;k++));do tar xzf "$RUNNER_TEMP/parts/lower-graph-$k/lower-graph-$k.tgz";done
  for list in "$ns-Step"-join*.txt; do if [[ -s "$list" ]];then parallel "$list";fi;done
  check "${ns}StepDone";check "${ns}Shape"
  sha256sum "$ns"*.lean > graph-source.sha256
  shopt -s nullglob
  tar czf "$RUNNER_TEMP/lower-graph-verified.tgz" "${ns}Shape.lean" "${ns}Shape.olean" "${ns}StepDone.olean" "$ns"StepJoin*.olean graph-source.sha256
  ;;
*) exit 2 ;;
esac
