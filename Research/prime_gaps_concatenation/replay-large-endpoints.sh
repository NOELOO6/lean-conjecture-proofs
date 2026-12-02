#!/usr/bin/env bash
# Rebuild the required local Lean sources and check them in dependency order.
set -euo pipefail
ulimit -s 65536
ulimit -Sn "$(ulimit -Hn)"
proof=$(cd "$(dirname "$0")" && pwd)
project=$(git -C "$proof" rev-parse --show-toplevel)
src="$proof/counts/combined/generators"
target=${1:-EndpointResidue15}
case "$target" in
  EndpointResidue15|SharedLower16Upper) ;;
  *) echo "Unknown theorem module $target" >&2; exit 1 ;;
esac
cd "$project"
# Resolve the project toolchain and all its paths before entering the workspace.
lean=$(lake env lean --print-prefix)/bin/lean
deps=$(lake env printenv LEAN_PATH | python3 -c 'from os.path import abspath; import sys; print(":".join(map(abspath,sys.stdin.read().strip().split(":"))))')
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export LEAN_PATH="$work:$deps"
cd "$work"
bash "$src/generate_decimal15.sh" "$src"
if [[ "$target" == SharedLower16Upper ]]; then
  bash "$src/generate_lower16.sh" "$src"
fi
gzip -dc "$src/$target.sources.gz" | cmp - "$target.sources"
sha256sum --quiet -c "$target.sources"
while read -r digest file; do
  echo "Checking $file"
  "$lean" -j1 -s 65536 -o "${file%.lean}.olean" "$file"
done < "$target.sources"
