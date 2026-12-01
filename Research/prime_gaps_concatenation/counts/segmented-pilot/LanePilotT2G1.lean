import LanePilotT2G0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask2_19 : ℕ := eval% strike mask2_17 256 512 (sweepRow 256 19)
theorem mask_ok2_19 : mask2_19=strike mask2_17 256 512 (sweepRow 256 19) := by decide +kernel
theorem good2_19 : RoughTile mask2_19 512 256 (19:ℕ).factorial := by
  rw [mask_ok2_19];exact strike_prime good2_17 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_19 : ℕ := eval% compactWords mask2_19 16
theorem pref_ok2_19 : prefix2_19=compactWords mask2_19 16 := by decide +kernel
def slab2_19 : RoughRange 19 1920 2880 325 489 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_19 pref_ok2_19 (by decide +kernel)
def mask2_23 : ℕ := eval% strike mask2_19 256 512 (sweepRow 256 23)
theorem mask_ok2_23 : mask2_23=strike mask2_19 256 512 (sweepRow 256 23) := by decide +kernel
theorem good2_23 : RoughTile mask2_23 512 256 (23:ℕ).factorial := by
  rw [mask_ok2_23];exact strike_prime good2_19 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_23 : ℕ := eval% compactWords mask2_23 16
theorem pref_ok2_23 : prefix2_23=compactWords mask2_23 16 := by decide +kernel
def slab2_23 : RoughRange 23 1920 2880 309 466 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_23 pref_ok2_23 (by decide +kernel)
def mask2_29 : ℕ := eval% strike mask2_23 256 512 (sweepRow 256 29)
theorem mask_ok2_29 : mask2_29=strike mask2_23 256 512 (sweepRow 256 29) := by decide +kernel
theorem good2_29 : RoughTile mask2_29 512 256 (29:ℕ).factorial := by
  rw [mask_ok2_29];exact strike_prime good2_23 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_29 : ℕ := eval% compactWords mask2_29 16
theorem pref_ok2_29 : prefix2_29=compactWords mask2_29 16 := by decide +kernel
def slab2_29 : RoughRange 29 1920 2880 299 449 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_29 pref_ok2_29 (by decide +kernel)
def mask2_31 : ℕ := eval% strike mask2_29 256 512 (sweepRow 256 31)
theorem mask_ok2_31 : mask2_31=strike mask2_29 256 512 (sweepRow 256 31) := by decide +kernel
theorem good2_31 : RoughTile mask2_31 512 256 (31:ℕ).factorial := by
  rw [mask_ok2_31];exact strike_prime good2_29 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_31 : ℕ := eval% compactWords mask2_31 16
theorem pref_ok2_31 : prefix2_31=compactWords mask2_31 16 := by decide +kernel
def slab2_31 : RoughRange 31 1920 2880 290 434 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_31 pref_ok2_31 (by decide +kernel)
end FiroozCount.LanePilot
