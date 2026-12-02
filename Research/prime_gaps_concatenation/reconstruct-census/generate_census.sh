#!/usr/bin/env bash
# Extend the decimal-15 workspace with a checked sum over the specified bands.
set -euo pipefail
proof=$1
target=$2
[[ "$target" =~ ^[A-Za-z0-9]+$ ]]
root="$proof/counts/high-ranks"
joint="$root/combined"
while read -r first length; do
  [[ "$first" =~ ^[0-9]+$ && "$length" =~ ^[1-9][0-9]*$ ]]
  origin="$root/prime-lists"
  if (( first < 8192 )); then origin="$origin/compatible"; fi
  band="$origin/$first-$length"
  for file in "$band"/source/*.lean; do
    here=${file##*/}
    if [[ -f "$here" ]]; then cmp "$file" "$here"; else cp "$file" .; fi
  done
  cp -- "$band"/*.lean "$band"/anchors/*.lean .
  sha256sum --quiet -c "$band/anchors/SHA256SUMS"
  sha256sum --quiet -c "$band/SHA256SUMS"
  # Read the original points and regenerate each explicit list. The hashes
  # include all private definitions used in the subsequent kernel checks.
  python3 - "$band" "$first" "$length" <<'PY'
from pathlib import Path
import sys
band = Path(sys.argv[1])
sys.path.insert(0,str(band / 'source'))
from render_positive_census import trial
from render_packed_census import groups
first = int(sys.argv[2])
end = first + int(sys.argv[3])
def ordinate(tile):
    return 11603927040 + tile * 122880
trial(Path.cwd())
for tile in range(first, end, 32):
    groups(Path.cwd(), ordinate(tile), ordinate(min(end, tile + 32)), band / 'upper-points.txt')
PY
  sha256sum --quiet -c "$band/leaf-SHA256SUMS"
done < "$joint/$target.bands"
cp "$joint/$target.lean" .
sha256sum --quiet -c "$joint/$target.sha256"
python3 "$proof/counts/combined/generators/source_order.py" "$target"
