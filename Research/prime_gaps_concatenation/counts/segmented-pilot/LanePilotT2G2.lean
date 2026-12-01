import LanePilotT2G1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask2_37 : ℕ := eval% strike mask2_31 256 512 (sweepRow 256 37)
theorem mask_ok2_37 : mask2_37=strike mask2_31 256 512 (sweepRow 256 37) := by decide +kernel
theorem good2_37 : RoughTile mask2_37 512 256 (37:ℕ).factorial := by
  rw [mask_ok2_37];exact strike_prime good2_31 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_37 : ℕ := eval% compactWords mask2_37 16
theorem pref_ok2_37 : prefix2_37=compactWords mask2_37 16 := by decide +kernel
def slab2_37 : RoughRange 37 1920 2880 285 423 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_37 pref_ok2_37 (by decide +kernel)
def mask2_41 : ℕ := eval% strike mask2_37 256 512 (sweepRow 256 41)
theorem mask_ok2_41 : mask2_41=strike mask2_37 256 512 (sweepRow 256 41) := by decide +kernel
theorem good2_41 : RoughTile mask2_41 512 256 (41:ℕ).factorial := by
  rw [mask_ok2_41];exact strike_prime good2_37 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_41 : ℕ := eval% compactWords mask2_41 16
theorem pref_ok2_41 : prefix2_41=compactWords mask2_41 16 := by decide +kernel
def slab2_41 : RoughRange 41 1920 2880 282 415 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_41 pref_ok2_41 (by decide +kernel)
def mask2_43 : ℕ := eval% strike mask2_41 256 512 (sweepRow 256 43)
theorem mask_ok2_43 : mask2_43=strike mask2_41 256 512 (sweepRow 256 43) := by decide +kernel
theorem good2_43 : RoughTile mask2_43 512 256 (43:ℕ).factorial := by
  rw [mask_ok2_43];exact strike_prime good2_41 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix2_43 : ℕ := eval% compactWords mask2_43 16
theorem pref_ok2_43 : prefix2_43=compactWords mask2_43 16 := by decide +kernel
def slab2_43 : RoughRange 43 1920 2880 280 409 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good2_43 pref_ok2_43 (by decide +kernel)
end FiroozCount.LanePilot
