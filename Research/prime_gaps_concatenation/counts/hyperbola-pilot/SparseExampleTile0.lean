import SparseExampleLevel11
import SparseExampleLevel23
import SparseExampleLevel43
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SparseExample
open Wheel30
def bits0_6 : ℕ := 2^256-1
theorem mask0_6 : RoughTile bits0_6 0 256 (6:ℕ).factorial := start_six 0 256
def bits0_11 : ℕ := eval% roughStrike panel11 bits0_6 0
theorem match0_11 : bits0_11=roughStrike panel11 bits0_6 0 := by decide +kernel
theorem mask0_11 : RoughTile bits0_11 0 256 (11:ℕ).factorial := by
  rw [match0_11];exact roughStrike_ok mask0_6 (by decide) panel11
def tab0_11 : ℕ := eval% compactWords bits0_11 16
theorem tabOK0_11 : tab0_11=compactWords bits0_11 16 := by decide +kernel
def slab0_11 : RoughRange 11 0 960 0 199 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    mask0_11 tabOK0_11 (by decide +kernel)
def bits0_23 : ℕ := eval% roughStrike panel23 bits0_11 0
theorem match0_23 : bits0_23=roughStrike panel23 bits0_11 0 := by decide +kernel
theorem mask0_23 : RoughTile bits0_23 0 256 (23:ℕ).factorial := by
  rw [match0_23];exact roughStrike_ok mask0_11 (by decide) panel23
def tab0_23 : ℕ := eval% compactWords bits0_23 16
theorem tabOK0_23 : tab0_23=compactWords bits0_23 16 := by decide +kernel
def slab0_23 : RoughRange 23 0 960 0 156 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    mask0_23 tabOK0_23 (by decide +kernel)
def bits0_43 : ℕ := eval% roughStrike panel43 bits0_23 0
theorem match0_43 : bits0_43=roughStrike panel43 bits0_23 0 := by decide +kernel
theorem mask0_43 : RoughTile bits0_43 0 256 (43:ℕ).factorial := by
  rw [match0_43];exact roughStrike_ok mask0_23 (by decide) panel43
def tab0_43 : ℕ := eval% compactWords bits0_43 16
theorem tabOK0_43 : tab0_43=compactWords bits0_43 16 := by decide +kernel
def slab0_43 : RoughRange 43 0 960 0 149 :=
  roughWheelSlice (base:=0) (n:=16) (by decide) (by decide) (by decide) (by decide)
    mask0_43 tabOK0_43 (by decide +kernel)
end FiroozCount.SparseExample
