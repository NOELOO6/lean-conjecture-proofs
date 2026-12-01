#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
op=$1; n=QuickWheel14
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
check() { local m=$1; echo "$m"; /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"; }
parallel() { xargs -r -P 2 -n 1 bash -c 'set -eu; m=$1; lean -j1 -M 5900 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"; }
tar xzf "$RUNNER_TEMP/inputs.tgz"
case "$op" in
 prepare)
  python3 kernel_order.py FlatWheelView >view-deps.txt
  while read -r m; do if [[ ! -s "$m.olean" ]]; then check "$m"; fi; done <view-deps.txt
  python3 render_flat_wheel.py 14
  parallel "$n-digits.txt";check "${n}Base"
  check "$(head -1 "$n-Words-checks.txt")";check "$(tail -1 "$n-Words-checks.txt")"
  cat view-deps.txt "$n-digits.txt" | sed 's/$/.olean/' >flat-deps.txt
  tar czf "$RUNNER_TEMP/flat-pages.tgz" -T flat-deps.txt -- "${n}Base.olean" "$n"*.lean "$n"-*.txt
  ;;
 shard)
  tar xzf "$RUNNER_TEMP/flat-pages.tgz"
  awk -v id="$2" '((NR-1)%8)==id' "$n-Words-checks.txt" >assigned.txt
  parallel assigned.txt
  sed 's/$/.olean/' assigned.txt >checked.txt
  tar czf "$RUNNER_TEMP/flat-$2.tgz" -T checked.txt
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/flat-pages.tgz"
  for f in "$RUNNER_TEMP"/all/view-part-*/flat-*.tgz; do tar xzf "$f"; done
  for f in "$n"-Words-join*.txt; do if [[ -f "$f" ]]; then parallel "$f"; fi; done
  check "${n}WordsDone";check "${n}Ready"
  tar czf "$RUNNER_TEMP/fast-wheel-proof.tgz" -- "$n"*.olean FlatWheelView.olean "${n}Ready.lean"
  ;;
 test)
  for f in high-inputs-15 fast-15 fast-wheel-proof; do tar xzf "$RUNNER_TEMP/$f.tgz"; done
  tar xzf "$RUNNER_TEMP/parts/parts-base.tgz"
  check IndexedJumps
  cat > FastCubic15.lean <<'LEAN'
import IndexedJumps
import QuickWheel14Ready
import LedgerMath15lowCTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LedgerMath15
def fastTest (i : ℕ) := indexedTest QuickWheel14.pc Lmo15.numericRank Lmo15.atPrime 31500000 400000 (cj i)
theorem fast_ok {i : ℕ} (h : fastTest i=true) :
    (cj i).loss=jumpLoss Nat.primeCounting Lmo15.atPrime (cj i).x (cj i).a (cj i).p :=
  indexed_test_ok _ QuickWheel14.ranks Lmo15.numeric_rank_ok Lmo15.index_actual h
end FiroozCount.LedgerMath15
LEAN
  check FastCubic15
  for start in 0 655960 1311902; do
    python3 - "$start" <<'PY'
from pathlib import Path
import sys
a=int(sys.argv[1]);lines=['import FastCubic15','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace FiroozCount.LedgerMath15']
for j in range(a,a+64,4):
    lines += [f'theorem point{j} : ∀ i, {j} ≤ i → i < {j+4} → fastTest i=true := batchCheck_ok _ {j} 4 (by decide +kernel)']
lines += ['end FiroozCount.LedgerMath15',f'#print axioms FiroozCount.LedgerMath15.point{a+60}']
Path(f'FastCubic15At{a}.lean').write_text('\n'.join(lines)+'\n')
PY
    check "FastCubic15At$start"
  done
  tar czf "$RUNNER_TEMP/checked-fast-cubes.tgz" FastCubic15*.lean FastCubic15*.olean
  ;;
esac
