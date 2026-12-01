import Inner5Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.InnerCert5
open Wheel30
def part0_0 : ℕ := eval% (sector0.bad 0)
theorem ok_part0_0 : sector0.bad 0=part0_0 := by decide +kernel
def part0_1 : ℕ := eval% (sector1.bad 0)
theorem ok_part0_1 : sector1.bad 0=part0_1 := by decide +kernel
def marked0 : ℕ := eval% (part0_0 ||| part0_1)
theorem sum_ok0 : (part0_0 ||| part0_1)=marked0 := by decide +kernel
theorem bad_ok0 : tier1.bad 0=marked0 := by
  change ((sector0.bad 0) ||| (sector1.bad 0))=marked0
  rw [ok_part0_0,ok_part0_1,sum_ok0]
def wide0 : ℕ := eval% (((2^1024-1) ^^^ ((marked0 ||| (1>>>0))%2^1024)) ||| ((restore1>>>0)%2^1024))
theorem result0 : (((2^1024-1) ^^^ ((marked0 ||| (1>>>0))%2^1024)) ||| ((restore1>>>0)%2^1024))=wide0 := by decide +kernel
theorem checked0 : tier1.bits 0=wide0 := by
  unfold PrimePanel.bits;rw [bad_ok0,restore_ok1];exact result0
theorem whole0 (i : ℕ) (bound : i<256) : (wide0).testBit i=true ↔ (value (0+i)).Prime := by
  rw [←checked0];exact panel_prime tier1 (by decide) (by omega) (fit_block (base:=0) (width:=256) (ceiling:=32) (by decide) (by decide) i bound)
def bits0 : ℕ := eval% sliceMask wide0 0 256
theorem raw0 : sliceMask wide0 0 256=bits0 := by decide +kernel
def tab0 : ℕ := eval% compactWords bits0 16
theorem tabs0 : tab0=compactWords bits0 16 := by decide +kernel
def leaf0 : TileChain 16 0 1 0 159 := by
  apply singleTile (tile:=⟨bits0,tab0,0,true⟩) rfl
  refine ⟨?_,tabs0,by decide +kernel⟩
  intro i hi;change bits0.testBit i=true ↔ (value (0+i)).Prime
  rw [←raw0];exact sliceMask_sound (offset:=0) whole0 (by decide) i hi
def group0 : TileChain 16 0 1 0 159 := leaf0
end FiroozCount.InnerCert5
