import LanePilotT1G1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask1_37 : ℕ := eval% strike mask1_31 256 256 (sweepRow 256 37)
theorem mask_ok1_37 : mask1_37=strike mask1_31 256 256 (sweepRow 256 37) := by decide +kernel
theorem good1_37 : RoughTile mask1_37 256 256 (37:ℕ).factorial := by
  rw [mask_ok1_37];exact strike_prime good1_31 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_37 : ℕ := eval% compactWords mask1_37 16
theorem pref_ok1_37 : prefix1_37=compactWords mask1_37 16 := by decide +kernel
def slab1_37 : RoughRange 37 960 1920 151 285 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_37 pref_ok1_37 (by decide +kernel)
def mask1_41 : ℕ := eval% strike mask1_37 256 256 (sweepRow 256 41)
theorem mask_ok1_41 : mask1_41=strike mask1_37 256 256 (sweepRow 256 41) := by decide +kernel
theorem good1_41 : RoughTile mask1_41 256 256 (41:ℕ).factorial := by
  rw [mask_ok1_41];exact strike_prime good1_37 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_41 : ℕ := eval% compactWords mask1_41 16
theorem pref_ok1_41 : prefix1_41=compactWords mask1_41 16 := by decide +kernel
def slab1_41 : RoughRange 41 960 1920 150 282 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_41 pref_ok1_41 (by decide +kernel)
def mask1_43 : ℕ := eval% strike mask1_41 256 256 (sweepRow 256 43)
theorem mask_ok1_43 : mask1_43=strike mask1_41 256 256 (sweepRow 256 43) := by decide +kernel
theorem good1_43 : RoughTile mask1_43 256 256 (43:ℕ).factorial := by
  rw [mask_ok1_43];exact strike_prime good1_41 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_43 : ℕ := eval% compactWords mask1_43 16
theorem pref_ok1_43 : prefix1_43=compactWords mask1_43 16 := by decide +kernel
def slab1_43 : RoughRange 43 960 1920 149 280 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_43 pref_ok1_43 (by decide +kernel)
end FiroozCount.LanePilot
