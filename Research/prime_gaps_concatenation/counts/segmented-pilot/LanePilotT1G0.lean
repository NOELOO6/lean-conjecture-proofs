import SegmentedRough
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask1_5 : ℕ := 2^256-1
theorem good1_5 : RoughTile mask1_5 256 256 (5:ℕ).factorial := factorial_start 256 256
def mask1_7 : ℕ := eval% strike mask1_5 256 256 (sweepRow 256 7)
theorem mask_ok1_7 : mask1_7=strike mask1_5 256 256 (sweepRow 256 7) := by decide +kernel
theorem good1_7 : RoughTile mask1_7 256 256 (7:ℕ).factorial := by
  rw [mask_ok1_7];exact strike_prime good1_5 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_7 : ℕ := eval% compactWords mask1_7 16
theorem pref_ok1_7 : prefix1_7=compactWords mask1_7 16 := by decide +kernel
def slab1_7 : RoughRange 7 960 1920 219 439 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_7 pref_ok1_7 (by decide +kernel)
def mask1_11 : ℕ := eval% strike mask1_7 256 256 (sweepRow 256 11)
theorem mask_ok1_11 : mask1_11=strike mask1_7 256 256 (sweepRow 256 11) := by decide +kernel
theorem good1_11 : RoughTile mask1_11 256 256 (11:ℕ).factorial := by
  rw [mask_ok1_11];exact strike_prime good1_7 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_11 : ℕ := eval% compactWords mask1_11 16
theorem pref_ok1_11 : prefix1_11=compactWords mask1_11 16 := by decide +kernel
def slab1_11 : RoughRange 11 960 1920 199 399 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_11 pref_ok1_11 (by decide +kernel)
def mask1_13 : ℕ := eval% strike mask1_11 256 256 (sweepRow 256 13)
theorem mask_ok1_13 : mask1_13=strike mask1_11 256 256 (sweepRow 256 13) := by decide +kernel
theorem good1_13 : RoughTile mask1_13 256 256 (13:ℕ).factorial := by
  rw [mask_ok1_13];exact strike_prime good1_11 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_13 : ℕ := eval% compactWords mask1_13 16
theorem pref_ok1_13 : prefix1_13=compactWords mask1_13 16 := by decide +kernel
def slab1_13 : RoughRange 13 960 1920 182 369 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_13 pref_ok1_13 (by decide +kernel)
def mask1_17 : ℕ := eval% strike mask1_13 256 256 (sweepRow 256 17)
theorem mask_ok1_17 : mask1_17=strike mask1_13 256 256 (sweepRow 256 17) := by decide +kernel
theorem good1_17 : RoughTile mask1_17 256 256 (17:ℕ).factorial := by
  rw [mask_ok1_17];exact strike_prime good1_13 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix1_17 : ℕ := eval% compactWords mask1_17 16
theorem pref_ok1_17 : prefix1_17=compactWords mask1_17 16 := by decide +kernel
def slab1_17 : RoughRange 17 960 1920 171 345 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good1_17 pref_ok1_17 (by decide +kernel)
end FiroozCount.LanePilot
