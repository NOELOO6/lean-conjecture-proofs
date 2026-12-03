#!/usr/bin/env bash
# Run after generate_decimal15.sh in the temporary source directory.
set -euo pipefail
proof=$1
target=$2
case "$target" in RegisteredPending|BoundedVerified) ;; *) exit 1 ;; esac
gen="$proof/counts/combined/generators"
roots="$proof/counts/combined/registered"
bash "$gen/generate_earlier_counts.sh" "$proof"
sha256sum --check "$gen/LastEndpointRoots.sha256"
cp "$roots"/{RegisteredWindow,BoundedCounterexample}.lean "$roots/$target.lean" .
mkdir OMAStatements
cp "$roots"/OMAStatements/S_oeis_a{083677,083684}.lean OMAStatements/
if [[ "$target" == BoundedVerified ]]; then
  bash "$gen/generate_lower16.sh" "$gen"
  gzip -dc "$gen/SharedLower16Upper.sources.gz" | cmp - SharedLower16Upper.sources
  cp isolated/{wheel16-hints,word16-query-width,word16-pairs}.txt .
  python3 isolated/render_pair_total.py 16
  sha256sum --quiet --check "$proof/counts/16/semiprimes/joins.sha256"
  python3 "$gen/source_order.py" Total16Result
  sha256sum --check "$gen/Total16Result.sha256"
  cp "$proof/counts/16/semiprimes/CheckedPairs16.lean" .
  cp "$proof"/counts/16/signed-tree/{FinalPrimeCount16,ModularPrimeEndpoint,SemiprimeEndpoint}.lean .
  bash "$gen/generate_census.sh" "$proof" AllUpper16
  sha256sum --quiet --check SharedLower16Upper.sources Total16Result.sources
fi
sha256sum --quiet --check LastEndpointRoots.sources
python3 "$gen/source_order.py" "$target"
