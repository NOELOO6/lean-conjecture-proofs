#!/usr/bin/env bash
# Run after generate_decimal15.sh in the temporary source directory.
set -euo pipefail
proof=$1
target=$2
case "$target" in RegisteredPending) ;; *) exit 1 ;; esac
gen="$proof/counts/combined/generators"
roots="$proof/counts/combined/registered"
bash "$gen/generate_earlier_counts.sh" "$proof"
sha256sum --check "$gen/LastEndpointRoots.sha256"
cp "$roots"/{RegisteredWindow,BoundedCounterexample}.lean "$roots/$target.lean" .
mkdir OMAStatements
cp "$roots"/OMAStatements/S_oeis_a{083677,083684}.lean OMAStatements/
sha256sum --quiet --check LastEndpointRoots.sources
python3 "$gen/source_order.py" "$target"
