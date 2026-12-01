import SegmentedRough
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask2_5 : ℕ := 2^256-1
theorem good2_5 : RoughTile mask2_5 512 256 (5:ℕ).factorial := factorial_start 512 256
def mask2_7 : ℕ := eval% strike mask2_5 256 512 (sweepRow 256 7)
theorem mask_ok2_7 : mask2_7=strike mask2_5 256 512 (sweepRow 256 7) := by decide +kernel
theorem good2_7 : RoughTile mask2_7 512 256 (7:ℕ).factorial := by
  rw [mask_ok2_7];exact strike_prime good2_5 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_7 : ℕ := eval% compactWords mask2_7 16
theorem pref_ok2_7 : prefix2_7=compactWords mask2_7 16 := by decide +kernel
def slab2_7 : RoughRange 7 1920 2880 439 658 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_7 pref_ok2_7 (by decide +kernel)
def mask2_11 : ℕ := eval% strike mask2_7 256 512 (sweepRow 256 11)
theorem mask_ok2_11 : mask2_11=strike mask2_7 256 512 (sweepRow 256 11) := by decide +kernel
theorem good2_11 : RoughTile mask2_11 512 256 (11:ℕ).factorial := by
  rw [mask_ok2_11];exact strike_prime good2_7 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_11 : ℕ := eval% compactWords mask2_11 16
theorem pref_ok2_11 : prefix2_11=compactWords mask2_11 16 := by decide +kernel
def slab2_11 : RoughRange 11 1920 2880 399 598 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_11 pref_ok2_11 (by decide +kernel)
def mask2_13 : ℕ := eval% strike mask2_11 256 512 (sweepRow 256 13)
theorem mask_ok2_13 : mask2_13=strike mask2_11 256 512 (sweepRow 256 13) := by decide +kernel
theorem good2_13 : RoughTile mask2_13 512 256 (13:ℕ).factorial := by
  rw [mask_ok2_13];exact strike_prime good2_11 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_13 : ℕ := eval% compactWords mask2_13 16
theorem pref_ok2_13 : prefix2_13=compactWords mask2_13 16 := by decide +kernel
def slab2_13 : RoughRange 13 1920 2880 369 553 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_13 pref_ok2_13 (by decide +kernel)
def mask2_17 : ℕ := eval% strike mask2_13 256 512 (sweepRow 256 17)
theorem mask_ok2_17 : mask2_17=strike mask2_13 256 512 (sweepRow 256 17) := by decide +kernel
theorem good2_17 : RoughTile mask2_17 512 256 (17:ℕ).factorial := by
  rw [mask_ok2_17];exact strike_prime good2_13 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_17 : ℕ := eval% compactWords mask2_17 16
theorem pref_ok2_17 : prefix2_17=compactWords mask2_17 16 := by decide +kernel
def slab2_17 : RoughRange 17 1920 2880 345 519 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_17 pref_ok2_17 (by decide +kernel)
end FiroozCount.LanePilot
