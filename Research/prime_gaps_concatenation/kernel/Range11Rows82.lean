import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2624 : ℕ := eval% primeBits 8192 21495808 sieveRows flagsBase
def tab2624 : ℕ := eval% bytePrefixes bits2624 0 1024
theorem raw2624 : primeBits 8192 21495808 sieveRows flagsBase=bits2624 := by decide +kernel
theorem tabs2624 : tab2624=bytePrefixes bits2624 0 1024 := by decide +kernel
def leaf2624 : CountRange 21495808 21504000 1359382 1359844 := by
  apply makeRange (bytes:=1024) (mask:=bits2624) (tab:=tab2624) _ tabs2624 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21495808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2624
def bits2625 : ℕ := eval% primeBits 8192 21504000 sieveRows flagsBase
def tab2625 : ℕ := eval% bytePrefixes bits2625 0 1024
theorem raw2625 : primeBits 8192 21504000 sieveRows flagsBase=bits2625 := by decide +kernel
theorem tabs2625 : tab2625=bytePrefixes bits2625 0 1024 := by decide +kernel
def leaf2625 : CountRange 21504000 21512192 1359844 1360316 := by
  apply makeRange (bytes:=1024) (mask:=bits2625) (tab:=tab2625) _ tabs2625 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21504000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2625
def bits2626 : ℕ := eval% primeBits 8192 21512192 sieveRows flagsBase
def tab2626 : ℕ := eval% bytePrefixes bits2626 0 1024
theorem raw2626 : primeBits 8192 21512192 sieveRows flagsBase=bits2626 := by decide +kernel
theorem tabs2626 : tab2626=bytePrefixes bits2626 0 1024 := by decide +kernel
def leaf2626 : CountRange 21512192 21520384 1360316 1360785 := by
  apply makeRange (bytes:=1024) (mask:=bits2626) (tab:=tab2626) _ tabs2626 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21512192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2626
def bits2627 : ℕ := eval% primeBits 8192 21520384 sieveRows flagsBase
def tab2627 : ℕ := eval% bytePrefixes bits2627 0 1024
theorem raw2627 : primeBits 8192 21520384 sieveRows flagsBase=bits2627 := by decide +kernel
theorem tabs2627 : tab2627=bytePrefixes bits2627 0 1024 := by decide +kernel
def leaf2627 : CountRange 21520384 21528576 1360785 1361257 := by
  apply makeRange (bytes:=1024) (mask:=bits2627) (tab:=tab2627) _ tabs2627 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21520384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2627
def bits2628 : ℕ := eval% primeBits 8192 21528576 sieveRows flagsBase
def tab2628 : ℕ := eval% bytePrefixes bits2628 0 1024
theorem raw2628 : primeBits 8192 21528576 sieveRows flagsBase=bits2628 := by decide +kernel
theorem tabs2628 : tab2628=bytePrefixes bits2628 0 1024 := by decide +kernel
def leaf2628 : CountRange 21528576 21536768 1361257 1361747 := by
  apply makeRange (bytes:=1024) (mask:=bits2628) (tab:=tab2628) _ tabs2628 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21528576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2628
def bits2629 : ℕ := eval% primeBits 8192 21536768 sieveRows flagsBase
def tab2629 : ℕ := eval% bytePrefixes bits2629 0 1024
theorem raw2629 : primeBits 8192 21536768 sieveRows flagsBase=bits2629 := by decide +kernel
theorem tabs2629 : tab2629=bytePrefixes bits2629 0 1024 := by decide +kernel
def leaf2629 : CountRange 21536768 21544960 1361747 1362234 := by
  apply makeRange (bytes:=1024) (mask:=bits2629) (tab:=tab2629) _ tabs2629 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21536768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2629
def group82 : CountRange 21495808 21544960 1359382 1362234 := (joinRange (joinRange leaf2624 (joinRange leaf2625 leaf2626)) (joinRange leaf2627 (joinRange leaf2628 leaf2629)))
end FiroozCount.R11
