import SegmentedRough
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def mask0_5 : ℕ := 2^256-1
theorem good0_5 : RoughTile mask0_5 0 256 (5:ℕ).factorial := factorial_start 0 256
def mask0_7 : ℕ := eval% strike mask0_5 256 0 (sweepRow 256 7)
theorem mask_ok0_7 : mask0_7=strike mask0_5 256 0 (sweepRow 256 7) := by decide +kernel
theorem good0_7 : RoughTile mask0_7 0 256 (7:ℕ).factorial := by
  rw [mask_ok0_7];exact strike_prime good0_5 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_7 : ℕ := eval% compactWords mask0_7 16
theorem pref_ok0_7 : prefix0_7=compactWords mask0_7 16 := by decide +kernel
def slab0_7 : RoughRange 7 0 960 0 219 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_7 pref_ok0_7 (by decide +kernel)
def mask0_11 : ℕ := eval% strike mask0_7 256 0 (sweepRow 256 11)
theorem mask_ok0_11 : mask0_11=strike mask0_7 256 0 (sweepRow 256 11) := by decide +kernel
theorem good0_11 : RoughTile mask0_11 0 256 (11:ℕ).factorial := by
  rw [mask_ok0_11];exact strike_prime good0_7 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_11 : ℕ := eval% compactWords mask0_11 16
theorem pref_ok0_11 : prefix0_11=compactWords mask0_11 16 := by decide +kernel
def slab0_11 : RoughRange 11 0 960 0 199 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_11 pref_ok0_11 (by decide +kernel)
def mask0_13 : ℕ := eval% strike mask0_11 256 0 (sweepRow 256 13)
theorem mask_ok0_13 : mask0_13=strike mask0_11 256 0 (sweepRow 256 13) := by decide +kernel
theorem good0_13 : RoughTile mask0_13 0 256 (13:ℕ).factorial := by
  rw [mask_ok0_13];exact strike_prime good0_11 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_13 : ℕ := eval% compactWords mask0_13 16
theorem pref_ok0_13 : prefix0_13=compactWords mask0_13 16 := by decide +kernel
def slab0_13 : RoughRange 13 0 960 0 182 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_13 pref_ok0_13 (by decide +kernel)
def mask0_17 : ℕ := eval% strike mask0_13 256 0 (sweepRow 256 17)
theorem mask_ok0_17 : mask0_17=strike mask0_13 256 0 (sweepRow 256 17) := by decide +kernel
theorem good0_17 : RoughTile mask0_17 0 256 (17:ℕ).factorial := by
  rw [mask_ok0_17];exact strike_prime good0_13 (by decide +kernel) (by decide) (by decide) (by decide +kernel)
def prefix0_17 : ℕ := eval% compactWords mask0_17 16
theorem pref_ok0_17 : prefix0_17=compactWords mask0_17 16 := by decide +kernel
def slab0_17 : RoughRange 17 0 960 0 171 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    good0_17 pref_ok0_17 (by decide +kernel)
end FiroozCount.LanePilot
