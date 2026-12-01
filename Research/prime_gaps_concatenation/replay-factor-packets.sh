#!/usr/bin/env bash
# Check the sixteen published packets using the repository's pinned Lean toolchain.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
cd "$repo_dir"
export LEAN_PATH="$scratch:$(lake env printenv LEAN_PATH)"
tool="$(lake env lean --print-prefix)/bin/lean"
cp "$proof_dir"/counts/high-ranks/factor-packets/*.lean "$scratch"/
cd "$scratch"
sha256sum --quiet -c "$proof_dir/counts/high-ranks/factor-packets/SHA256SUMS"
for m in FactorCapsuleSpec FactorCapsule CapsuleCoordinates CapsuleOrd32768 FactorPacket32768At386797568 FactorPacket32768At1547173888; do
  "$tool" -j1 -M 6200 -s 65536 -o "$m.olean" "$m.lean"
done
