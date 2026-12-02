#!/usr/bin/env bash
set -euo pipefail
ulimit -s 65536
ulimit -Sn "$(ulimit -Hn)"
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
python3 restore_census_checked.py "$GITHUB_REPOSITORY" "prejoin-$1.json"
sha256sum --quiet --check "prejoin-$1.sha256"
awk -v p="$2" -v n="$3" '(NR-1)%n==p {print $2}' "prejoin-$1.sha256" > chosen.txt
test -s chosen.txt
while read -r file; do
  echo "Joining $file"
  lean -j1 -M 12500 -s 65536 -o "${file%.lean}.olean" "$file"
done <chosen.txt
sed 's/\.lean$/.olean/' chosen.txt > outputs.txt
tar czf "$RUNNER_TEMP/joined.tgz" -T outputs.txt
