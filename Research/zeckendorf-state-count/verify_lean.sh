#!/usr/bin/env bash
set -euo pipefail
# Invoke through lake env so the repository's pinned Mathlib is in LEAN_PATH.
source_dir=$(cd "$(dirname "$0")" && pwd)
temporary=$(mktemp -d)
trap 'rm -rf -- "$temporary"' EXIT
cp "$source_dir"/{SuffixValues,SmallAutomata,CarryGeometry}.lean "$temporary/"
cp "$source_dir/generate_small.py" "$temporary/"
cd "$temporary"
export LEAN_PATH="$temporary:${LEAN_PATH:-}"
lean -o SuffixValues.olean SuffixValues.lean
lean -o SmallAutomata.olean SmallAutomata.lean
lean -o CarryGeometry.olean CarryGeometry.lean
if [[ -f "$source_dir/Exterior.lean" ]]; then
  cp "$source_dir/Exterior.lean" .
  lean Exterior.lean
fi
if [[ $# -eq 0 ]]; then set -- 2 3 4 5; fi
python3 generate_small.py "$@"
for n in "$@"; do
  lean "Finite${n}.lean"
  echo "Lean checked the full recognizer statement for multiplier $n."
done
