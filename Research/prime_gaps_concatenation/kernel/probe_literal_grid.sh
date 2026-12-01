#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
tar xzf "$RUNNER_TEMP/Leaf-inputs.tgz"
tar xzf "$RUNNER_TEMP/lower-math-data.tgz"
mkdir -p "$RUNNER_TEMP/raw"
tar xzf "$RUNNER_TEMP/full-lower-numerical.tgz" -C "$RUNNER_TEMP/raw" deletions.bin linked-dimensions.json
check() { echo "Checking $1"; /usr/bin/time -a -o "$RUNNER_TEMP/grid-literal-times.txt" -f "$1 %e s %M KiB" lean -j1 -M 11500 -s 65536 -o "$1.olean" "$1.lean"; }
python3 kernel_missing.py LiteralGridDeletion SharedLower16GridTest >probe-deps.txt
while read -r m; do check "$m"; done <probe-deps.txt
python3 - "$RUNNER_TEMP/raw" <<'PY'
from pathlib import Path
import sys
from render_literal_grid import render
from render_forest import emit
raw=Path(sys.argv[1])
for start in (244736,244800,244864,244928):
    end=start+4
    prefix=render(Path.cwd(),raw,16,start,end,8)
    # The direct comparison uses the very same four original row indices.
    emit(Path.cwd(),'DirectGridSample'+str(start),'SharedLower16',['SharedLower16GridTest'],
        [f'theorem originalSample{j} : gridTest {j}=true := by decide +kernel' for j in range(start,end)])
PY
for start in 244736 244800 244864 244928; do
  end=$((start+4));base="LiteralGrid16From${start}To${end}By8"
  check "${base}Numbers"
  check "${base}Original"
  # Preserve true successful replays if a direct peak in the original comparison exceeds the bound.
  if ! check "DirectGridSample$start"; then echo "DirectGridSample$start could not finish" >>"$RUNNER_TEMP/grid-literal-times.txt"; fi
done
sha256sum LiteralGrid16*{Numbers,Original}.lean >literal-grid-sources.sha256
tar czf "$RUNNER_TEMP/literal-full-grid.tgz" LiteralGrid16*{Numbers,Original}.lean LiteralGrid16*Original.olean literal-grid-sources.sha256
