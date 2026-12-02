#!/usr/bin/env bash
set -euo pipefail
ulimit -c 0
ulimit -s 65536
ulimit -Sn "$(ulimit -Hn)"
kernel="$PWD/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"
python3 restore_census_checked.py "$GITHUB_REPOSITORY" shared-lower16-sources.json
# Use the same numerical rank function and cap as the compiled RankTest.
python3 - <<'EDIT'
from pathlib import Path
p=Path('SharedLower16Rough.lean')
target='(deletions i) ranks '
s=p.read_text()
assert s.count(target)==1
assert '100761598' in Path('SharedLower16RankTest.lean').read_text()
p.write_text('import ByteTree14P52480W64End\n'+s.replace(target,'(deletions i) ByteTree14P52480W64.good '))
EDIT
sha256sum --check lower16-joins.sha256
cp SharedLower16Rough.lean rough16-before.txt
python3 fix_rough16.py
sha256sum SharedLower16Rough.lean
# Size swap after restoring the checked modules, allowing space for new joins.
test "${RUNNER_ENVIRONMENT:-}" = github-hosted
available=$(df -B1 --output=avail "$RUNNER_TEMP" | tail -1)
swap_gib=$(( available / 1073741824 - 4 ))
if (( swap_gib > 32 )); then swap_gib=32; fi
if (( swap_gib <= 0 )); then df -h "$RUNNER_TEMP"; exit 1; fi
swap=$(mktemp "$RUNNER_TEMP/lower-join.XXXXXXXX")
fallocate -l "${swap_gib}G" "$swap"
sudo chown root:root "$swap"
sudo mkswap "$swap"
sudo swapon "$swap"
# The rank and grid shards contain every checked leaf. Resolve the joins in dependency order.
python3 kernel_missing.py SharedLower16Upper >shared-finish-order.txt
while read -r m; do
  echo "Verifying $m"
  lean -j1 -M 36000 -s 65536 -o "$m.olean" "$m.lean"
done <shared-finish-order.txt | tee lower16-axioms.txt
grep -Fx "'FiroozCount.SharedLower16.rough' depends on axioms: [propext, Classical.choice, Quot.sound]" lower16-axioms.txt
sha256sum SharedLower16Rough.lean SharedLower16Upper.lean LowerSieveCutoffs.lean >lower16-source.sha256
tar czf "$RUNNER_TEMP/complete-lower16.tgz" rough16-before.txt SharedLower16Rough.{lean,olean} SharedLower16Upper.{lean,olean} LowerSieveCutoffs.{lean,olean} shared-lower16-sources.json lower16-source.sha256 lower16-axioms.txt SharedLower16{Grid,Rank}Done.{lean,olean} SharedLower16{Grid,Rank}Join*.olean SharedLower16Rank{Oracle,Test}.lean

lean -j1 -M 36000 --run ListSieveImports.lean . SharedLower16Upper > lower-closure.txt
sudo swapoff "$swap"
sudo rm -- "$swap"
python3 package_root_prerequisite.py . lower-closure.txt "$RUNNER_TEMP/lower16.tgz"
