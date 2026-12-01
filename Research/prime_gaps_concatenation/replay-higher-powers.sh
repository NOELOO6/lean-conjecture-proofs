#!/usr/bin/env bash
# Rebuild the certified rank oracle and the two exact higher-power corrections.
set -euo pipefail
proof_dir=$(cd "$(dirname "$0")" && pwd)
repo_dir=$(git -C "$proof_dir" rev-parse --show-toplevel)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
export GITHUB_WORKSPACE="$tmp/build" RUNNER_TEMP="$tmp/checkpoints"
mkdir -p "$GITHUB_WORKSPACE" "$RUNNER_TEMP"
cd "$GITHUB_WORKSPACE"
ln -s "$repo_dir/.lake" .lake
for f in lakefile.lean lakefile.toml lean-toolchain lake-manifest.json; do
  if [[ -f "$repo_dir/$f" ]]; then cp "$repo_dir/$f" .; fi
done
kernel=Research/prime_gaps_concatenation/kernel
python3 "$proof_dir/counts/high-ranks/restore_sources.py" e8f3b21f604856bdf609fc7496baf01f07a202c1 "$kernel"
for step in prepare factor rank; do bash "$kernel/middle_stage.sh" "$step" 14; done
cert="$proof_dir/counts/prime-parity"
python3 "$cert/restore_sources.py" divisor-parity "$tmp/parity"
export LEAN_PATH="$tmp/parity:$GITHUB_WORKSPACE/$kernel:$(lake env printenv LEAN_PATH)"
cd "$tmp/parity"
python3 render_power_columns.py 14 15
sha256sum --quiet -c "$cert/higher-powers/SHA256SUMS"
python3 parity_source_order.py PowerColumns > order.txt
while read -r m; do
  lean -j1 -M 5000 -s 65536 -o "$m.olean" "$m.lean"
done <order.txt
for e in 14 15; do
  m="CheckedPrimePowers$e"
  lean -j1 -M 5000 -s 65536 -o "$m.olean" "$m.lean"
done
