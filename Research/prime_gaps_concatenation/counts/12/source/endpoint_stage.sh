#!/usr/bin/env bash
set -euo pipefail
stage=$1
exponent=$2
scale=$3
base="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$base:$(lake env printenv LEAN_PATH)"
cd "$base"
compile() {
  local m=$1
  echo "Checking $m"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -M 7000 -j1 -s 65536 -o "$m.olean" "$m.lean"
}
serial() {
  while IFS= read -r m; do compile "$m"; done <"$1"
}
parallel() {
  xargs -P 2 -n 1 bash -c 'set -eu; m="$1"; echo "$m"; /usr/bin/time -f "elapsed=%e memoryKiB=%M" lean -M 6200 -j1 -s 65536 -o "$m.olean" "$m.lean" || exit 255' _ <"$1"
}
case "$stage" in
  generic)
    python3 kernel_order.py WheelSweep ListedQueries IndexWalk LazyRow DagCount SmallCache RoughRanges > generic-order.txt
    serial generic-order.txt
    ;;
  generate)
    g++ -O3 -Wall -o wheel-hints wheel_hints.cpp
    python3 render_wheel.py "$exponent" "$scale" compact
    python3 render_rough_ranges.py MillionRough 1048576 32768 1021
    python3 render_lmo.py "$exponent" MillionRough "$scale"
    python3 render_dag_end.py "$exponent" Word Lmo "$scale"
    ;;
  factor)
    serial "Lmo${exponent}-factor-base.txt"
    parallel "Lmo${exponent}-factor-checks.txt"
    compile "Lmo${exponent}Factors"
    serial "Lmo${exponent}-index-base.txt"
    parallel "Lmo${exponent}-index-checks.txt"
    compile "Lmo${exponent}Index"
    ;;
  rank)
    compile "Word${exponent}Base"
    parallel "word${exponent}-rows.txt"
    compile "Word${exponent}Table"
    ;;
  pairs)
    parallel "word${exponent}-pairs.txt"
    ;;
  rough)
    parallel MillionRough-rows.txt
    compile MillionRoughTable
    ;;
  layers)
    compile "Lmo${exponent}Table"
    parallel "Lmo${exponent}-rows.txt"
    ;;
  audit)
    compile "Lmo${exponent}Phi"
    compile "Lmo${exponent}End"
    ;;
  checkpoint)
    tar -czf "$RUNNER_TEMP/checked-inputs.tgz" -- *.olean
    ;;
  *) exit 2 ;;
esac
