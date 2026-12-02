#!/usr/bin/env bash
# Called after replay-high-ranks.sh has reconstructed the shared dependencies.
set -euo pipefail
ulimit -s 65536
ulimit -Sn "$(ulimit -Hn)"
proof_dir=$1
target=$2
[[ $target =~ ^[a-zA-Z0-9]+$ ]]
census="$proof_dir/counts/high-ranks"
joint="$census/combined"
kernel="$GITHUB_WORKSPACE/Research/prime_gaps_concatenation/kernel"
staged="$RUNNER_TEMP/census-proofs"
mkdir -p "$staged" "$RUNNER_TEMP/points"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
while read -r off n; do
  [[ $off =~ ^[0-9]+$ && $n =~ ^[1-9][0-9]*$ ]]
  band="$census/prime-lists/$off-$n"
  if ((off < 8192)); then
    band="$census/prime-lists/compatible/$off-$n"
  fi
  test -f "$band/source/single_census_stage.sh"
  cp "$band/upper-points.txt" "$RUNNER_TEMP/points/"
  cp "$band/source/"* "$kernel/"
  bash "$kernel/single_census_stage.sh" "$off" "$((off+n))"
  (
    cd "$kernel"
    sha256sum --quiet -c "$band/anchors/SHA256SUMS"
    sha256sum --quiet -c "$band/leaf-SHA256SUMS"
    sha256sum --quiet -c "$band/SHA256SUMS"
    # Each band uses fresh names. Keep every .olean.private for the final import.
    python3 - "$staged" <<'PY'
from pathlib import Path
import sys
dest = Path(sys.argv[1])
for prefix in ("PositiveBatch", "ConfirmedCensus", "ConfirmedUpper", "CensusAnchorFrom"):
    for source in Path.cwd().glob(prefix+"*"):
        if ".olean" in source.name or ".ir" in source.name or source.name.endswith("Total.lean"):
            target = dest/source.name
            if target.exists():
                raise RuntimeError("Overlapping census module " + source.name)
            source.rename(target)
        else:
            source.unlink()
PY
  )
done < "$joint/$target.bands"
cd "$kernel"
find "$staged" -maxdepth 1 -type f -exec mv -t . {} +
cp "$joint/$target.lean" .
sha256sum --quiet -c "$joint/$target.sha256"
lean -j1 -s 65536 -o "$target.olean" "$target.lean" | tee "$target.axioms"
cmp "$target.axioms" "$joint/$target.axioms"
