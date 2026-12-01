#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; label=$2; e=${LOWER_EXPONENT:-16}; name=SharedLower$e
case "$e" in
  14) system=15; rank=15; cap=2499993750 ;;
  16) system=16; rank=14; cap=1077203149 ;;
  *) exit 2 ;;
esac
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; lean -j1 -M 11500 -s 65536 -o "$m.olean" "$m.lean"; }
case "$op" in
gate)
  # The graph arithmetic never imports any of these large prime or sieve tables.
  # Restore only the external numerical evidence read by this family.
  if [[ $e == 14 && $label != Gap && $label != Grid ]]; then
    tar xzf "$RUNNER_TEMP/word15/pair-inputs-15.tgz" --wildcards '*.olean'
  fi
  for f in inputs "high-inputs-$system" "fast-$system"; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
  if [[ $label == Rank ]]; then tar xzf "$RUNNER_TEMP/byte/byte-rank.tgz"; fi
  if [[ $label == Leaf || $label == Grid ]]; then
    for f in sieve-inputs grid-certified; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
    python3 restore_proof_modules.py "$GITHUB_REPOSITORY" lower-grid-deps.json
    export LOSS_DIRECT=1 LOSS_SCOPED=1 LOSS_RANK="$rank" LOSS_GRID=1000
    python3 render_forest.py inputs "$system"
  fi
  tar xzf "$RUNNER_TEMP/lower-math-data.tgz"
  python3 narrow_lower_family.py "$name" "$label" 64 1
  python3 kernel_missing.py "${name}${label}Test" > required.txt
  while read -r m; do check "$m"; done <required.txt
  lean -j1 -M 8000 --run ListSieveImports.lean . "${name}${label}Test" > "$RUNNER_TEMP/$label-modules.txt"
  python3 bounded_shared_lower_plan.py "$label" "$RUNNER_TEMP" --ns "$name"
  ;;
data)
  raw="$RUNNER_TEMP/full-lower";mkdir -p "$raw"
  if [[ $e == 16 ]]; then
    tar xzf "$RUNNER_TEMP/full-lower-numerical.tgz" -C "$raw"
    (cd "$raw" && sha256sum --quiet -c raw.sha256)
    python3 -c 'import json,sys; p=json.load(open(sys.argv[1]));assert p["rank_bound"]==1077203149 and p["jump_width"]==128' "$raw/parameters.json"
  else
    python3 compact_decimal14.py prepare "$raw"
    python3 encode_linked_losses.py "$raw"
    (cd "$raw" && sha256sum graph.bin receipts.terms deletions.bin answers linked-dimensions.json parameters.json > raw.sha256 && tar czf "$RUNNER_TEMP/full-lower-numerical.tgz" graph.bin receipts.terms deletions.bin answers linked-dimensions.json parameters.json raw.sha256)
  fi
  family="DirectIn${system}Rank${rank}Grid1000"
  python3 render_linked_lower.py . "$e" "$raw" "$cap" "$family" DirectAtlasGrid1000 "$family.pc" "$family.ranks"
  python3 kernel_missing.py LinkedLossReceipts DagCount >generic.txt
  while read -r m; do check "$m"; done <generic.txt
  while read -r m; do
    if [[ $m != "$name"node* ]]; then echo "$m"; fi
  done <"$name-data.txt" >numeric-data.txt
  export -f check
  xargs -r -d '\n' -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <numeric-data.txt
  for tag in term loss prev; do check "$name${tag}Table"; done
  shopt -s nullglob
  tar czf "$RUNNER_TEMP/lower-math-data.tgz" -- *.olean "${name}Leaf"*.lean "${name}Gap"*.lean "${name}Grid"*.lean "${name}Rank"*.lean "$name"-{Leaf,Gap,Grid,Rank}-*.txt
  if [[ $e == 14 ]]; then
    tar czf "$RUNNER_TEMP/compact14-shape-inputs.tgz" -- *.olean "$name"*.lean "$name"*.txt
  fi
  ;;
shape)
  tar xzf "$RUNNER_TEMP/compact14-shape-inputs.tgz"
  while read -r m; do if [[ ! -s "$m.olean" ]]; then check "$m"; fi; done <"$name-data.txt"
  check "${name}nodeTable"; check "${name}Graph"
  export -f check
  xargs -r -d '\n' -P 2 -n 1 bash -c 'check "$1" || exit 255' _ <"$name-Step-checks.txt"
  check "${name}StepDone";check "${name}Shape"
  sha256sum "$name"*.lean >compact14-source.sha256
  tar czf "$RUNNER_TEMP/compact14-shape.tgz" -- "$name"*.olean "${name}Rough.lean" "${name}Shape.lean" compact14-source.sha256
  ;;
endpoint)
  tar xzf "$RUNNER_TEMP/inputs.tgz"
  python3 - "$GITHUB_RUN_ID" <<'PY'
from restore_proof_modules import restore
from pathlib import Path
from sys import argv
import os
labels=['Leaf','Grid','Rank','Gap']
wanted=[('compact14-checked-shape',1),('lower-math-data',1)]+[(s,1) for label in labels for s in ('lower-'+label+'-inputs','verified-lower-'+label)]
restore(os.environ['GITHUB_REPOSITORY'],int(argv[1]),wanted,Path.cwd())
PY
  raw="$RUNNER_TEMP/full-lower";mkdir -p "$raw";tar xzf "$RUNNER_TEMP/full-lower-numerical.tgz" -C "$raw" parameters.json
  python3 compact_decimal14.py endpoint "$raw"
  python3 kernel_missing.py PairGroups SharedLower14Rough >endpoint-pre.txt
  while read -r m; do check "$m";done <endpoint-pre.txt
  while read -r m; do check "$m";done <pair-total-14-groups.txt
  check Total14Result;check CompactDecimal14End
  tar czf "$RUNNER_TEMP/compact14-complete.tgz" CompactDecimal14End.{lean,olean} SharedLower14Rough.{lean,olean} Total14*.lean Total14*.olean wheel14-hints.txt
  ;;
shard)
  id=$3; parts=$4
  tar xzf "$RUNNER_TEMP/$label-inputs.tgz"
  awk -v p="$id" -v n="$parts" '(NR-1)%n==p' "$name-$label-checks.txt" >assigned.txt
  test -s assigned.txt
  while read -r m; do if [[ ! -s "$m.olean" ]]; then python3 check_narrow_module.py "$m"; fi; done <assigned.txt
  sed 's/$/.olean/' assigned.txt >interfaces.txt
  while read -r m; do for f in "$m"Slice*.olean "$m"Slice*.lean; do if [[ -f "$f" ]]; then echo "$f" >>interfaces.txt; fi; done; if compgen -G "$m""Slice*.olean" >/dev/null; then echo "$m.lean" >>interfaces.txt; fi; done <assigned.txt
  tar czf "$RUNNER_TEMP/$label-$id.tgz" -T interfaces.txt
  ;;
audit)
  parts=$3;tar xzf "$RUNNER_TEMP/$label-inputs.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/all/lower-$label-$i/$label-$i.tgz";done
  for list in "$name-$label"-join*.txt; do
    if [[ -s "$list" ]]; then while read -r m; do check "$m"; done <"$list"; fi
  done
  check "${name}${label}Done"
  sha256sum "${name}${label}"*.lean >"$label-source.sha256"
  tar czf "$RUNNER_TEMP/verified-$label.tgz" "${name}${label}"*.olean "${name}${label}Done.lean" "$label-source.sha256"
  ;;
*) exit 2 ;;
esac
