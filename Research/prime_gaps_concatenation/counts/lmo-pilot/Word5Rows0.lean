import Word5Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
def bits0 : ℕ := eval% primeBits 512 0 sieveRows flagsBase
def tab0 : ℕ := eval% packedWords bits0 0 32
theorem raw0 : primeBits 512 0 sieveRows flagsBase=bits0 := by decide +kernel
theorem tabs0 : tab0=packedWords bits0 0 32 := by decide +kernel
def leaf0 : CountRange 0 512 0 97 := by
  apply packedRange (lanes:=32) (mask:=bits0) (table:=tab0) _ tabs0 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=0) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw0
def bits1 : ℕ := eval% primeBits 512 512 sieveRows flagsBase
def tab1 : ℕ := eval% packedWords bits1 0 32
theorem raw1 : primeBits 512 512 sieveRows flagsBase=bits1 := by decide +kernel
theorem tabs1 : tab1=packedWords bits1 0 32 := by decide +kernel
def leaf1 : CountRange 512 1024 97 172 := by
  apply packedRange (lanes:=32) (mask:=bits1) (table:=tab1) _ tabs1 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1
def bits2 : ℕ := eval% primeBits 512 1024 sieveRows flagsBase
def tab2 : ℕ := eval% packedWords bits2 0 32
theorem raw2 : primeBits 512 1024 sieveRows flagsBase=bits2 := by decide +kernel
theorem tabs2 : tab2=packedWords bits2 0 32 := by decide +kernel
def leaf2 : CountRange 1024 1536 172 242 := by
  apply packedRange (lanes:=32) (mask:=bits2) (table:=tab2) _ tabs2 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2
def bits3 : ℕ := eval% primeBits 512 1536 sieveRows flagsBase
def tab3 : ℕ := eval% packedWords bits3 0 32
theorem raw3 : primeBits 512 1536 sieveRows flagsBase=bits3 := by decide +kernel
theorem tabs3 : tab3=packedWords bits3 0 32 := by decide +kernel
def leaf3 : CountRange 1536 2048 242 309 := by
  apply packedRange (lanes:=32) (mask:=bits3) (table:=tab3) _ tabs3 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw3
def bits4 : ℕ := eval% primeBits 512 2048 sieveRows flagsBase
def tab4 : ℕ := eval% packedWords bits4 0 32
theorem raw4 : primeBits 512 2048 sieveRows flagsBase=bits4 := by decide +kernel
theorem tabs4 : tab4=packedWords bits4 0 32 := by decide +kernel
def leaf4 : CountRange 2048 2560 309 375 := by
  apply packedRange (lanes:=32) (mask:=bits4) (table:=tab4) _ tabs4 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw4
def group0 : CountRange 0 2560 0 375 := (joinRange (joinRange leaf0 leaf1) (joinRange leaf2 (joinRange leaf3 leaf4)))
end FiroozCount.WordCert5
