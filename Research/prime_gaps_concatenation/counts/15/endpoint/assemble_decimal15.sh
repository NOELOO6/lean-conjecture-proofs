#!/usr/bin/env bash
# Assemble the unconditional quadrillion prime count P15 = 29,844,570,422,669
# (OriginalSieve15Rough + OriginalEnd15) using swap-backed virtual memory on ubuntu-latest.
set -euo pipefail
ulimit -c 0
ulimit -s 65536
rank_parts=18
repo_root="$PWD"
kernel="$repo_root/Research/prime_gaps_concatenation/kernel"
export LEAN_PATH="$kernel:$(lake env printenv LEAN_PATH)"
cd "$kernel"

check() {
  local m=$1
  local mem=${2:-44000}
  echo "Checking $m (-M $mem)"
  /usr/bin/time -f 'elapsed=%e memoryKiB=%M' lean -j1 -M "$mem" -s 65536 -o "$m.olean" "$m.lean"
}

echo "=== Disk & Memory before setup ==="
df -h /
free -h

# Add 36 GiB NVMe swapfile (/swapfile2, keeping existing /swapfile) so OriginalSieve15Rough + OriginalEnd15 never OOM
sudo fallocate -l 36G /swapfile2
sudo chmod 600 /swapfile2
sudo mkswap /swapfile2
sudo swapon /swapfile2
free -h

# 1. Word16Table (all 18 partitions) + verified OriginalBig15Verified
tar xzf "$RUNNER_TEMP/rank-setup.tgz" && rm -f "$RUNNER_TEMP/rank-setup.tgz"
tar xzf "$RUNNER_TEMP/rank-gate.tgz" && rm -f "$RUNNER_TEMP/rank-gate.tgz"
for ((i=0; i<rank_parts; i++)); do
  tar xzf "$RUNNER_TEMP/rank-${i}.tgz" && rm -f "$RUNNER_TEMP/rank-${i}.tgz"
done
tar xzf "$RUNNER_TEMP/word16-table.tgz" && rm -f "$RUNNER_TEMP/word16-table.tgz"
tar xzf "$RUNNER_TEMP/big15/verified-original-big15.tgz" && rm -f "$RUNNER_TEMP/big15/verified-original-big15.tgz"

# 2. P15 base caches (exported from research/firooz-middle-endpoints in run 46790787807)
for f in inputs high-inputs-15 fast-15; do
  tar xzf "$RUNNER_TEMP/p15-rank/$f.tgz" && rm -f "$RUNNER_TEMP/p15-rank/$f.tgz"
done
for f in sieve-inputs grid-certified; do
  tar xzf "$RUNNER_TEMP/p15-grid/$f.tgz" && rm -f "$RUNNER_TEMP/p15-grid/$f.tgz"
done

# 3. Quadrillion spine (SieveLedger15Shape + all 32 shards)
tar xzf "$RUNNER_TEMP/spine-base/ledger-base.tgz" && rm -f "$RUNNER_TEMP/spine-base/ledger-base.tgz"
for f in "$RUNNER_TEMP"/spine-parts/spine-*/spine-*.tgz; do
  tar xzf "$f" && rm -f "$f"
done
tar xzf "$RUNNER_TEMP/spine-verified/ledger-shape.tgz" && rm -f "$RUNNER_TEMP/spine-verified/ledger-shape.tgz"

# 4. Quadrillion subsets (LedgerMath15lowCVerified + LedgerMath15wheelVerified + all shards + missing Join oleans)
tar xzf "$RUNNER_TEMP/parts-base/parts-base.tgz" && rm -f "$RUNNER_TEMP/parts-base/parts-base.tgz"
for f in "$RUNNER_TEMP"/parts-shards/parts-*/parts-*.tgz; do
  tar xzf "$f" && rm -f "$f"
done
tar xzf "$RUNNER_TEMP/parts-verified/verified-subsets.tgz" && rm -f "$RUNNER_TEMP/parts-verified/verified-subsets.tgz"
for list in LedgerMath15-Cubes-join*.txt LedgerMath15-Wheels-join*.txt; do
  if [[ -s "$list" ]]; then
    while read -r m; do
      if [[ ! -s "$m.olean" ]]; then check "$m" 6200; fi
    done < "$list"
  fi
done

# 5. Base lookups (Rank + Gap)
tar xzf "$RUNNER_TEMP/lookups/low-actual.tgz" && rm -f "$RUNNER_TEMP/lookups/low-actual.tgz"

# 6. Receipt identities (OriginalSieve15TerminalDone + JumpDone + OriginalSieve15Rough.lean)
tar xzf "$RUNNER_TEMP/receipt-base/receipt-assembly-base.tgz" && rm -f "$RUNNER_TEMP/receipt-base/receipt-assembly-base.tgz"
tar xzf "$RUNNER_TEMP/receipt-all/exact-receipt-identities.tgz" && rm -f "$RUNNER_TEMP/receipt-all/exact-receipt-identities.tgz"

# 7. Independent cubic leaves (build tiny CubicSurvivors + DirectAtlasGrid50Table + DirectIn15Rank14Grid50Input if absent)
cp -n "$repo_root/middle/Research/prime_gaps_concatenation/kernel/CubicSurvivors.lean" .
cp -n "$repo_root/middle/Research/prime_gaps_concatenation/kernel/render_forest.py" .
cp -n "$repo_root/middle/Research/prime_gaps_concatenation/kernel/render_linked_trace.py" .
if [[ ! -s CubicSurvivors.olean ]]; then check CubicSurvivors 6200; fi
export LOSS_DIRECT=1 LOSS_JUMP_BUDGET=32 LOSS_SCOPED=1 DAG_PACKET_SIZE=32
python3 render_forest.py inputs 15
for m in DirectAtlasGrid50Table DirectIn15Rank14Grid50Input; do
  if [[ ! -s "$m.olean" ]]; then check "$m" 6200; fi
done
tar xzf "$RUNNER_TEMP/cubic/independent-cubic-leaves.tgz" && rm -f "$RUNNER_TEMP/cubic/independent-cubic-leaves.tgz"

# 8. Grid layers (50, 200, 1000) + underlying grid tables
tar xzf "$RUNNER_TEMP/grid200-table/grid-certified.tgz" && rm -f "$RUNNER_TEMP/grid200-table/grid-certified.tgz"
tar xf "$RUNNER_TEMP/grid1000-tiles/grid-tiles.tar" -C "$RUNNER_TEMP/grid1000-tiles" && rm -f "$RUNNER_TEMP/grid1000-tiles/grid-tiles.tar"
for ((part=0; part<64; part++)); do
  f="$RUNNER_TEMP/grid1000-tiles/billion-checked-${part}/checked-${part}.tgz"
  test -s "$f" || { echo "MISSING TILE ARCHIVE: $f" >&2; exit 1; }
  tar xzf "$f" && rm -f "$f"
done
tar xzf "$RUNNER_TEMP/grid1000-joins/billion-joins.tgz" && rm -f "$RUNNER_TEMP/grid1000-joins/billion-joins.tgz"
tar xzf "$RUNNER_TEMP/grid200-base/original-grid-base.tgz" --wildcards 'GridReceiptRange*.olean' && rm -f "$RUNNER_TEMP/grid200-base/original-grid-base.tgz"
for g in 50 200 1000; do
  tar xzf "$RUNNER_TEMP/grid-layer-${g}/original-grid-verified.tgz" && rm -f "$RUNNER_TEMP/grid-layer-${g}/original-grid-verified.tgz"
done

# 9. Verify all 13 direct imports of OriginalSieve15Rough are present
for m in OriginalSieve15TerminalDone OriginalSieve15JumpDone SieveLedger15Shape \
         LedgerMath15lowCVerified LedgerMath15wheelVerified \
         BaseLookups15RankVerified BaseLookups15GapVerified \
         IndependentCubicLeaves15End \
         OriginalGrid15Through50Verified OriginalGrid15Through200Verified OriginalGrid15Through1000Verified \
         OriginalBig15Verified Quick15Rank; do
  test -s "$m.olean" || { echo "MISSING REQUIRED OLEAN: $m.olean" >&2; exit 1; }
done
test -s OriginalSieve15Rough.lean
df -h /

echo "=== Phase 1: Compiling OriginalSieve15Rough ==="
check OriginalSieve15Rough 44000 | tee "$RUNNER_TEMP/p15-axioms.txt"

# 10. Unpack Word15Table + Total15Result (semiprimes-15) without overwriting shared base oleans
tar xzf "$RUNNER_TEMP/word15/pair-inputs-15.tgz" --skip-old-files 2>/dev/null || true
rm -f "$RUNNER_TEMP/word15/pair-inputs-15.tgz"
tar xzf "$RUNNER_TEMP/semi15/pair-certified-15.tgz" --skip-old-files 2>/dev/null || true
rm -f "$RUNNER_TEMP/semi15/pair-certified-15.tgz"
test -s Total15Result.olean
test -s DagCount.olean

cat > OriginalEnd15.lean <<'EOF'
import OriginalSieve15Rough
import Total15Result
import DagCount
namespace FiroozCount.OriginalEnd15
open WordCert15
theorem count : (999999999999999 : ℕ).primeCounting = Firoozbakht.tabulated 15 :=
  count_frozen_root (x := 999999999999999) (y := 400000) (r := 31622776) (ph := 43779701413103)
    (val := Firoozbakht.tabulated 15) (sums := 15839624880369) (pc := WordCert15.pc) (sel := WordCert15.sel)
    WordCert15.oracle (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    WordCert15.primes_match OriginalSieve15.phi_result WordCert15.total_queries (by decide +kernel)
theorem verified : Firoozbakht.below 15 = Firoozbakht.tabulated 15 :=
  count_boundary 15 999999999999999 (Firoozbakht.tabulated 15) (by decide) count
end FiroozCount.OriginalEnd15
#print axioms FiroozCount.OriginalEnd15.verified
EOF

echo "=== Phase 2: Compiling OriginalEnd15 ==="
check OriginalEnd15 44000 | tee -a "$RUNNER_TEMP/p15-axioms.txt"

sha256sum OriginalSieve15Rough.lean OriginalEnd15.lean > decimal15.sha256
tar czf "$RUNNER_TEMP/verified-decimal15.tgz" \
  OriginalSieve15Rough.lean OriginalSieve15Rough.olean \
  OriginalEnd15.lean OriginalEnd15.olean \
  decimal15.sha256 "$RUNNER_TEMP/p15-axioms.txt"
