#!/usr/bin/env bash
set -euo pipefail

# Run with a checkout of https://github.com/yawara/odd-order at the pin below.
# The four enumeration modules are compiled using that checkout's Mathlib.
root_dir="$(cd "$(dirname "$0")/.." && pwd)"
odd_dir="$(cd "${1:?Pass the path of the pinned odd-order checkout}" && pwd)"
pin=20a6fccbb63c0b138acda9f7fafd798c42f9441b
if [[ "$(git -C "$odd_dir" rev-parse HEAD)" != "$pin" ]]; then
  echo "Check out $pin in $odd_dir before running the proof." >&2
  exit 2
fi

cd "$odd_dir"
lake build +OddOrder.FeitThompson:olean
stage_dir="$(mktemp -d)"
trap 'rm -rf -- "$stage_dir"' EXIT
mkdir -p "$stage_dir/Conjectures"
lake env bash -euo pipefail -c '
  root_dir=$1
  stage_dir=$2
  export LEAN_PATH="$stage_dir:$LEAN_PATH"
  for name in LabelledGroupGrowth CyclicExtensionCount OddPowerNeighbours LabelledGroupComparison; do
    lean --root="$root_dir" -o "$stage_dir/Conjectures/$name.olean" "$root_dir/Conjectures/$name.lean"
  done
  lean "$root_dir/Research/OddOrderSong.lean"
' bash "$root_dir" "$stage_dir"
