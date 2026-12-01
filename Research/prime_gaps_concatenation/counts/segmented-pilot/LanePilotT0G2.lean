import LanePilotT0G1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask0_37 : ℕ := eval% strike mask0_31 256 0 (sweepRow 256 37)
theorem mask_ok0_37 : mask0_37=strike mask0_31 256 0 (sweepRow 256 37) := by decide +kernel
theorem good0_37 : RoughTile mask0_37 0 256 (37:ℕ).factorial := by
  rw [mask_ok0_37];exact strike_prime good0_31 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_37 : ℕ := eval% compactWords mask0_37 16
theorem pref_ok0_37 : prefix0_37=compactWords mask0_37 16 := by decide +kernel
def slab0_37 : RoughRange 37 0 960 0 151 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_37 pref_ok0_37 (by decide +kernel)
def mask0_41 : ℕ := eval% strike mask0_37 256 0 (sweepRow 256 41)
theorem mask_ok0_41 : mask0_41=strike mask0_37 256 0 (sweepRow 256 41) := by decide +kernel
theorem good0_41 : RoughTile mask0_41 0 256 (41:ℕ).factorial := by
  rw [mask_ok0_41];exact strike_prime good0_37 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_41 : ℕ := eval% compactWords mask0_41 16
theorem pref_ok0_41 : prefix0_41=compactWords mask0_41 16 := by decide +kernel
def slab0_41 : RoughRange 41 0 960 0 150 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_41 pref_ok0_41 (by decide +kernel)
def mask0_43 : ℕ := eval% strike mask0_41 256 0 (sweepRow 256 43)
theorem mask_ok0_43 : mask0_43=strike mask0_41 256 0 (sweepRow 256 43) := by decide +kernel
theorem good0_43 : RoughTile mask0_43 0 256 (43:ℕ).factorial := by
  rw [mask_ok0_43];exact strike_prime good0_41 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_43 : ℕ := eval% compactWords mask0_43 16
theorem pref_ok0_43 : prefix0_43=compactWords mask0_43 16 := by decide +kernel
def slab0_43 : RoughRange 43 0 960 0 149 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_43 pref_ok0_43 (by decide +kernel)
end FiroozCount.LanePilot
