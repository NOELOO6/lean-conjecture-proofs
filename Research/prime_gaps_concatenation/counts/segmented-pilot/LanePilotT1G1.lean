import LanePilotT1G0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask1_19 : ℕ := eval% strike mask1_17 256 256 (sweepRow 256 19)
theorem mask_ok1_19 : mask1_19=strike mask1_17 256 256 (sweepRow 256 19) := by decide +kernel
theorem good1_19 : RoughTile mask1_19 256 256 (19:ℕ).factorial := by
  rw [mask_ok1_19];exact strike_prime good1_17 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_19 : ℕ := eval% compactWords mask1_19 16
theorem pref_ok1_19 : prefix1_19=compactWords mask1_19 16 := by decide +kernel
def slab1_19 : RoughRange 19 960 1920 162 325 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_19 pref_ok1_19 (by decide +kernel)
def mask1_23 : ℕ := eval% strike mask1_19 256 256 (sweepRow 256 23)
theorem mask_ok1_23 : mask1_23=strike mask1_19 256 256 (sweepRow 256 23) := by decide +kernel
theorem good1_23 : RoughTile mask1_23 256 256 (23:ℕ).factorial := by
  rw [mask_ok1_23];exact strike_prime good1_19 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_23 : ℕ := eval% compactWords mask1_23 16
theorem pref_ok1_23 : prefix1_23=compactWords mask1_23 16 := by decide +kernel
def slab1_23 : RoughRange 23 960 1920 156 309 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_23 pref_ok1_23 (by decide +kernel)
def mask1_29 : ℕ := eval% strike mask1_23 256 256 (sweepRow 256 29)
theorem mask_ok1_29 : mask1_29=strike mask1_23 256 256 (sweepRow 256 29) := by decide +kernel
theorem good1_29 : RoughTile mask1_29 256 256 (29:ℕ).factorial := by
  rw [mask_ok1_29];exact strike_prime good1_23 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_29 : ℕ := eval% compactWords mask1_29 16
theorem pref_ok1_29 : prefix1_29=compactWords mask1_29 16 := by decide +kernel
def slab1_29 : RoughRange 29 960 1920 153 299 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_29 pref_ok1_29 (by decide +kernel)
def mask1_31 : ℕ := eval% strike mask1_29 256 256 (sweepRow 256 31)
theorem mask_ok1_31 : mask1_31=strike mask1_29 256 256 (sweepRow 256 31) := by decide +kernel
theorem good1_31 : RoughTile mask1_31 256 256 (31:ℕ).factorial := by
  rw [mask_ok1_31];exact strike_prime good1_29 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_31 : ℕ := eval% compactWords mask1_31 16
theorem pref_ok1_31 : prefix1_31=compactWords mask1_31 16 := by decide +kernel
def slab1_31 : RoughRange 31 960 1920 152 290 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_31 pref_ok1_31 (by decide +kernel)
end FiroozCount.LanePilot
