import LanePilotT0G0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask0_19 : ℕ := eval% strike mask0_17 256 0 (sweepRow 256 19)
theorem mask_ok0_19 : mask0_19=strike mask0_17 256 0 (sweepRow 256 19) := by decide +kernel
theorem good0_19 : RoughTile mask0_19 0 256 (19:ℕ).factorial := by
  rw [mask_ok0_19];exact strike_prime good0_17 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_19 : ℕ := eval% compactWords mask0_19 16
theorem pref_ok0_19 : prefix0_19=compactWords mask0_19 16 := by decide +kernel
def slab0_19 : RoughRange 19 0 960 0 162 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_19 pref_ok0_19 (by decide +kernel)
def mask0_23 : ℕ := eval% strike mask0_19 256 0 (sweepRow 256 23)
theorem mask_ok0_23 : mask0_23=strike mask0_19 256 0 (sweepRow 256 23) := by decide +kernel
theorem good0_23 : RoughTile mask0_23 0 256 (23:ℕ).factorial := by
  rw [mask_ok0_23];exact strike_prime good0_19 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_23 : ℕ := eval% compactWords mask0_23 16
theorem pref_ok0_23 : prefix0_23=compactWords mask0_23 16 := by decide +kernel
def slab0_23 : RoughRange 23 0 960 0 156 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_23 pref_ok0_23 (by decide +kernel)
def mask0_29 : ℕ := eval% strike mask0_23 256 0 (sweepRow 256 29)
theorem mask_ok0_29 : mask0_29=strike mask0_23 256 0 (sweepRow 256 29) := by decide +kernel
theorem good0_29 : RoughTile mask0_29 0 256 (29:ℕ).factorial := by
  rw [mask_ok0_29];exact strike_prime good0_23 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_29 : ℕ := eval% compactWords mask0_29 16
theorem pref_ok0_29 : prefix0_29=compactWords mask0_29 16 := by decide +kernel
def slab0_29 : RoughRange 29 0 960 0 153 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_29 pref_ok0_29 (by decide +kernel)
def mask0_31 : ℕ := eval% strike mask0_29 256 0 (sweepRow 256 31)
theorem mask_ok0_31 : mask0_31=strike mask0_29 256 0 (sweepRow 256 31) := by decide +kernel
theorem good0_31 : RoughTile mask0_31 0 256 (31:ℕ).factorial := by
  rw [mask_ok0_31];exact strike_prime good0_29 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_31 : ℕ := eval% compactWords mask0_31 16
theorem pref_ok0_31 : prefix0_31=compactWords mask0_31 16 := by decide +kernel
def slab0_31 : RoughRange 31 0 960 0 152 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_31 pref_ok0_31 (by decide +kernel)
end FiroozCount.LanePilot
