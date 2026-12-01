import SparseExampleLevel11
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SparseExample
open Wheel30
def bits2_6 : ℕ := 2^256-1
theorem mask2_6 : RoughTile bits2_6 512 256 (6:ℕ).factorial := start_six 512 256
def bits2_11 : ℕ := eval% roughStrike panel11 bits2_6 512
theorem match2_11 : bits2_11=roughStrike panel11 bits2_6 512 := by decide +kernel
theorem mask2_11 : RoughTile bits2_11 512 256 (11:ℕ).factorial := by
  rw [match2_11];exact roughStrike_ok mask2_6 (by decide) panel11
def tab2_11 : ℕ := eval% compactWords bits2_11 16
theorem tabOK2_11 : tab2_11=compactWords bits2_11 16 := by decide +kernel
def slab2_11 : RoughRange 11 1920 2880 399 598 :=
  roughWheelSlice (base:=512) (n:=16) (by decide) (by decide) (by decide) (by decide)
    mask2_11 tabOK2_11 (by decide +kernel)
end FiroozCount.SparseExample
