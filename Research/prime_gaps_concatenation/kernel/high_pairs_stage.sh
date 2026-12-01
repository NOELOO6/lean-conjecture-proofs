#!/usr/bin/env bash
# Replay the semiprime correction with the complete checked prime table.
set -euo pipefail
ulimit -c 0
e=$1;op=$2;rank_parts=$3
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; if [[ -s $m.olean ]]; then exit 0; fi; echo "$m"; lean -j1 -M 5850 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
case "$op" in
 prepare)
  tar xzf "$RUNNER_TEMP/rank-setup.tgz"
  for ((i=0;i<rank_parts;i++)); do tar xzf "$RUNNER_TEMP/rank-${i}.tgz"; done
  if [[ "$e" == 16 ]]; then
    tar xzf "$RUNNER_TEMP/rank-gate.tgz"
  fi
  tar xzf "$RUNNER_TEMP/rank-table.tgz"
  check PairGroups
  python3 render_pair_total.py "$e"
  check "$(head -n 1 "word${e}-pairs.txt")"
  check "$(tail -n 1 "word${e}-pairs.txt")"
  tar czf "$RUNNER_TEMP/pair-inputs-$e.tgz" -- *.olean Word"${e}"Q*.lean word"${e}"-pairs.txt Total"${e}"*.lean pair-total-"${e}"-groups.txt
  ;;
 shard)
  shard=$4;parts=$5;tar xzf "$RUNNER_TEMP/pair-inputs-$e.tgz"
  awk -v shard="$shard" -v parts="$parts" '(NR-1)%parts==shard' "word${e}-pairs.txt" > groups.txt
  test -s groups.txt
  parallel groups.txt
  sed 's/$/.olean/' groups.txt > compiled-files.txt
  tar czf "$RUNNER_TEMP/pair-$shard.tgz" -T compiled-files.txt
  ;;
 audit)
  parts=$4;tar xzf "$RUNNER_TEMP/pair-inputs-$e.tgz"
  for ((i=0;i<parts;i++)); do tar xzf "$RUNNER_TEMP/pair-${i}.tgz"; done
  parallel "pair-total-${e}-groups.txt"
  check "Total${e}Result"
  tail -n 5 "Total${e}Result.lean"
  tar czf "$RUNNER_TEMP/pair-certified-$e.tgz" -- Word"${e}"Q*.olean Total"${e}"*.lean Total"${e}"*.olean PairGroups.olean
  ;;
esac
