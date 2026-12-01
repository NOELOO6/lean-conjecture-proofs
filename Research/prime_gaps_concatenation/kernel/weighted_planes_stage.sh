#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kdir="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kdir:$(lake env printenv LEAN_PATH)"
cd "$kdir"
check() { echo "$1"; /usr/bin/time -f 'elapsed=%e memory_KiB=%M' lean -j1 -M 6200 -s 65536 -o "$1.olean" "$1.lean"; }
stem=PrimePlane99521945
case "$1" in
 prepare)
  mkdir -p "$RUNNER_TEMP/raw" "$RUNNER_TEMP/input"
  tar xzf "$RUNNER_TEMP/full-lower-numerical.tgz" -C "$RUNNER_TEMP/raw"
  (cd "$RUNNER_TEMP/raw" && sha256sum --quiet -c raw.sha256)
  g++ -std=c++20 -O3 -Wall -Wextra export_prime_weight_planes.cpp -o "$RUNNER_TEMP/measure"
  "$RUNNER_TEMP/measure" "$RUNNER_TEMP/raw" 215443 "$RUNNER_TEMP/input"
  python3 render_prime_weight_planes.py "$RUNNER_TEMP/input" . --group 12
  cp prime-plane-groups.txt "$RUNNER_TEMP/groups.txt"
  python3 kernel_missing.py "${stem}Base" > plane-base.txt
  while read -r m; do check "$m"; done < plane-base.txt
  # The same five real pages test the smallest, middle, and largest prime mask inputs.
  mkdir -p "$RUNNER_TEMP/samples"
  python3 render_prime_weight_planes.py "$RUNNER_TEMP/input" "$RUNNER_TEMP/samples" --selection sample --group 1
  while read -r m; do
    cp "$RUNNER_TEMP/samples/$m.lean" PlaneTiming.lean
    check PlaneTiming
  done <"$RUNNER_TEMP/samples/prime-plane-groups.txt"
  sed 's/$/.olean/' plane-base.txt > base-interfaces.txt
  tar czf "$RUNNER_TEMP/weighted-plane-base.tgz" -T base-interfaces.txt -- ${stem}*.lean prime-plane-groups.txt
  (cd "$RUNNER_TEMP/input" && sha256sum planes.bin pages.txt dimensions.txt >SHA256SUMS && tar czf "$RUNNER_TEMP/prime-weight-source-data.tgz" planes.bin pages.txt dimensions.txt SHA256SUMS)
  ;;
 shard)
  id=$2; parts=$3
  tar xzf "$RUNNER_TEMP/weighted-plane-base.tgz"
  awk -v id="$id" -v p="$parts" '((NR-1)%p)==id' prime-plane-groups.txt > assigned.txt
  while read -r m; do check "$m"; done < assigned.txt
  sed 's/$/.olean/' assigned.txt > partials.txt
  tar czf "$RUNNER_TEMP/weighted-plane-$id.tgz" -T partials.txt
  ;;
 audit)
  tar xzf "$RUNNER_TEMP/weighted-plane-base.tgz"
  for a in "$RUNNER_TEMP"/parts/*/weighted-plane-*.tgz; do tar xzf "$a"; done
  check "${stem}Total"
  sha256sum ${stem}*.lean > weighted-pages.sha256
  tar czf "$RUNNER_TEMP/weighted-prime-rank-sum.tgz" ${stem}Total.lean ${stem}Total.olean weighted-pages.sha256
  ;;
esac
