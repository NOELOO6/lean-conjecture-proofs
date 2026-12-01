import SparseExampleLevel11
import SparseExampleLevel23
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SparseExample
open Wheel30
def bits1_6 : ℕ := 2^256-1
theorem mask1_6 : RoughTile bits1_6 256 256 (6:ℕ).factorial := start_six 256 256
def bits1_11 : ℕ := eval% roughStrike panel11 bits1_6 256
theorem match1_11 : bits1_11=roughStrike panel11 bits1_6 256 := by decide +kernel
theorem mask1_11 : RoughTile bits1_11 256 256 (11:ℕ).factorial := by
  rw [match1_11];exact roughStrike_ok mask1_6 (by decide) panel11
def tab1_11 : ℕ := eval% compactWords bits1_11 16
theorem tabOK1_11 : tab1_11=compactWords bits1_11 16 := by decide +kernel
def slab1_11 : RoughRange 11 960 1920 199 399 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    mask1_11 tabOK1_11 (by decide +kernel)
def bits1_23 : ℕ := eval% roughStrike panel23 bits1_11 256
theorem match1_23 : bits1_23=roughStrike panel23 bits1_11 256 := by decide +kernel
theorem mask1_23 : RoughTile bits1_23 256 256 (23:ℕ).factorial := by
  rw [match1_23];exact roughStrike_ok mask1_11 (by decide) panel23
def tab1_23 : ℕ := eval% compactWords bits1_23 16
theorem tabOK1_23 : tab1_23=compactWords bits1_23 16 := by decide +kernel
def slab1_23 : RoughRange 23 960 1920 156 309 :=
  roughWheelSlice (base:=256) (n:=16) (by decide) (by decide) (by decide) (by decide)
    mask1_23 tabOK1_23 (by decide +kernel)
end FiroozCount.SparseExample
