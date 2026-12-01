import Word5Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
open Wheel30
def wide0 : ℕ := eval% sweepBits 1024 0 sieveRows flagsBase
theorem checked0 : sweepBits 1024 0 sieveRows flagsBase=wide0 := by decide +kernel
theorem whole0 (i : ℕ) (bound : i<256) : (wide0).testBit i=true ↔ (value (0+i)).Prime := by
  have h : sweepBits 1024 0 ((wheelPrimes psBase).map (sweepRow 1024)) (smallMask psBase)=wide0 := by rw [sieveRows_ok,flags_ok];exact checked0
  rw [←h,psBase_ok,fastList_spec]; exact sweep_prime (by decide) (by omega) (fit_block (base:=0) (width:=256) (ceiling:=32) (by decide) (by decide) i bound)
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
end FiroozCount.WordCert5
