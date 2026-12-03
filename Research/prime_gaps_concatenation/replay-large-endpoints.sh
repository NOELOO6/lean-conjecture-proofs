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
  EndpointResidue15|LastEndpointRoots|RegisteredPending|BoundedVerified|SharedLower16Upper|Total16Result|CompleteCensusJoin2|AllUpper16) ;;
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
case "$target" in
  RegisteredPending|BoundedVerified)
    bash "$src/generate_registered.sh" "$proof" "$target" ;;
  LastEndpointRoots)
    bash "$src/generate_earlier_counts.sh" "$proof" ;;
  SharedLower16Upper)
    bash "$src/generate_lower16.sh" "$src" ;;
  Total16Result)
    cp isolated/{wheel16-hints,word16-query-width,word16-pairs}.txt .
    python3 isolated/render_pair_total.py 16
    sha256sum --quiet -c "$proof/counts/16/semiprimes/joins.sha256"
    python3 "$src/source_order.py" "$target" ;;
  CompleteCensusJoin2|AllUpper16)
    bash "$src/generate_census.sh" "$proof" "$target" ;;
esac
if [[ -f "$src/$target.sources.gz" ]]; then
  gzip -dc "$src/$target.sources.gz" | cmp - "$target.sources"
else
  sha256sum --check "$src/$target.sha256"
fi
sha256sum --quiet -c "$target.sources"
while read -r digest file; do
  echo "Checking $file"
  "$lean" -R . -j1 -s 65536 -o "${file%.lean}.olean" "$file"
done < "$target.sources"
