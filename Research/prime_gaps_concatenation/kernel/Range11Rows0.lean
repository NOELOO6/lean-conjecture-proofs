import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits0 : ℕ := eval% primeBits 8192 0 sieveRows flagsBase
def tab0 : ℕ := eval% bytePrefixes bits0 0 1024
theorem raw0 : primeBits 8192 0 sieveRows flagsBase=bits0 := by decide +kernel
theorem tabs0 : tab0=bytePrefixes bits0 0 1024 := by decide +kernel
def leaf0 : CountRange 0 8192 0 1028 := by
  apply makeRange (bytes:=1024) (mask:=bits0) (tab:=tab0) _ tabs0 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=0) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw0
def bits1 : ℕ := eval% primeBits 8192 8192 sieveRows flagsBase
def tab1 : ℕ := eval% bytePrefixes bits1 0 1024
theorem raw1 : primeBits 8192 8192 sieveRows flagsBase=bits1 := by decide +kernel
theorem tabs1 : tab1=bytePrefixes bits1 0 1024 := by decide +kernel
def leaf1 : CountRange 8192 16384 1028 1900 := by
  apply makeRange (bytes:=1024) (mask:=bits1) (tab:=tab1) _ tabs1 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1
def bits2 : ℕ := eval% primeBits 8192 16384 sieveRows flagsBase
def tab2 : ℕ := eval% bytePrefixes bits2 0 1024
theorem raw2 : primeBits 8192 16384 sieveRows flagsBase=bits2 := by decide +kernel
theorem tabs2 : tab2=bytePrefixes bits2 0 1024 := by decide +kernel
def leaf2 : CountRange 16384 24576 1900 2725 := by
  apply makeRange (bytes:=1024) (mask:=bits2) (tab:=tab2) _ tabs2 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2
def bits3 : ℕ := eval% primeBits 8192 24576 sieveRows flagsBase
def tab3 : ℕ := eval% bytePrefixes bits3 0 1024
theorem raw3 : primeBits 8192 24576 sieveRows flagsBase=bits3 := by decide +kernel
theorem tabs3 : tab3=bytePrefixes bits3 0 1024 := by decide +kernel
def leaf3 : CountRange 24576 32768 2725 3512 := by
  apply makeRange (bytes:=1024) (mask:=bits3) (tab:=tab3) _ tabs3 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=24576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw3
def bits4 : ℕ := eval% primeBits 8192 32768 sieveRows flagsBase
def tab4 : ℕ := eval% bytePrefixes bits4 0 1024
theorem raw4 : primeBits 8192 32768 sieveRows flagsBase=bits4 := by decide +kernel
theorem tabs4 : tab4=bytePrefixes bits4 0 1024 := by decide +kernel
def leaf4 : CountRange 32768 40960 3512 4288 := by
  apply makeRange (bytes:=1024) (mask:=bits4) (tab:=tab4) _ tabs4 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=32768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw4
def bits5 : ℕ := eval% primeBits 8192 40960 sieveRows flagsBase
def tab5 : ℕ := eval% bytePrefixes bits5 0 1024
theorem raw5 : primeBits 8192 40960 sieveRows flagsBase=bits5 := by decide +kernel
theorem tabs5 : tab5=bytePrefixes bits5 0 1024 := by decide +kernel
def leaf5 : CountRange 40960 49152 4288 5051 := by
  apply makeRange (bytes:=1024) (mask:=bits5) (tab:=tab5) _ tabs5 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=40960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw5
def bits6 : ℕ := eval% primeBits 8192 49152 sieveRows flagsBase
def tab6 : ℕ := eval% bytePrefixes bits6 0 1024
theorem raw6 : primeBits 8192 49152 sieveRows flagsBase=bits6 := by decide +kernel
theorem tabs6 : tab6=bytePrefixes bits6 0 1024 := by decide +kernel
def leaf6 : CountRange 49152 57344 5051 5814 := by
  apply makeRange (bytes:=1024) (mask:=bits6) (tab:=tab6) _ tabs6 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=49152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw6
def bits7 : ℕ := eval% primeBits 8192 57344 sieveRows flagsBase
def tab7 : ℕ := eval% bytePrefixes bits7 0 1024
theorem raw7 : primeBits 8192 57344 sieveRows flagsBase=bits7 := by decide +kernel
theorem tabs7 : tab7=bytePrefixes bits7 0 1024 := by decide +kernel
def leaf7 : CountRange 57344 65536 5814 6542 := by
  apply makeRange (bytes:=1024) (mask:=bits7) (tab:=tab7) _ tabs7 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=57344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw7
def bits8 : ℕ := eval% primeBits 8192 65536 sieveRows flagsBase
def tab8 : ℕ := eval% bytePrefixes bits8 0 1024
theorem raw8 : primeBits 8192 65536 sieveRows flagsBase=bits8 := by decide +kernel
theorem tabs8 : tab8=bytePrefixes bits8 0 1024 := by decide +kernel
def leaf8 : CountRange 65536 73728 6542 7281 := by
  apply makeRange (bytes:=1024) (mask:=bits8) (tab:=tab8) _ tabs8 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=65536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw8
def bits9 : ℕ := eval% primeBits 8192 73728 sieveRows flagsBase
def tab9 : ℕ := eval% bytePrefixes bits9 0 1024
theorem raw9 : primeBits 8192 73728 sieveRows flagsBase=bits9 := by decide +kernel
theorem tabs9 : tab9=bytePrefixes bits9 0 1024 := by decide +kernel
def leaf9 : CountRange 73728 81920 7281 8009 := by
  apply makeRange (bytes:=1024) (mask:=bits9) (tab:=tab9) _ tabs9 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=73728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw9
def bits10 : ℕ := eval% primeBits 8192 81920 sieveRows flagsBase
def tab10 : ℕ := eval% bytePrefixes bits10 0 1024
theorem raw10 : primeBits 8192 81920 sieveRows flagsBase=bits10 := by decide +kernel
theorem tabs10 : tab10=bytePrefixes bits10 0 1024 := by decide +kernel
def leaf10 : CountRange 81920 90112 8009 8727 := by
  apply makeRange (bytes:=1024) (mask:=bits10) (tab:=tab10) _ tabs10 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=81920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw10
def bits11 : ℕ := eval% primeBits 8192 90112 sieveRows flagsBase
def tab11 : ℕ := eval% bytePrefixes bits11 0 1024
theorem raw11 : primeBits 8192 90112 sieveRows flagsBase=bits11 := by decide +kernel
theorem tabs11 : tab11=bytePrefixes bits11 0 1024 := by decide +kernel
def leaf11 : CountRange 90112 98304 8727 9439 := by
  apply makeRange (bytes:=1024) (mask:=bits11) (tab:=tab11) _ tabs11 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=90112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw11
def bits12 : ℕ := eval% primeBits 8192 98304 sieveRows flagsBase
def tab12 : ℕ := eval% bytePrefixes bits12 0 1024
theorem raw12 : primeBits 8192 98304 sieveRows flagsBase=bits12 := by decide +kernel
theorem tabs12 : tab12=bytePrefixes bits12 0 1024 := by decide +kernel
def leaf12 : CountRange 98304 106496 9439 10151 := by
  apply makeRange (bytes:=1024) (mask:=bits12) (tab:=tab12) _ tabs12 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=98304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw12
def bits13 : ℕ := eval% primeBits 8192 106496 sieveRows flagsBase
def tab13 : ℕ := eval% bytePrefixes bits13 0 1024
theorem raw13 : primeBits 8192 106496 sieveRows flagsBase=bits13 := by decide +kernel
theorem tabs13 : tab13=bytePrefixes bits13 0 1024 := by decide +kernel
def leaf13 : CountRange 106496 114688 10151 10846 := by
  apply makeRange (bytes:=1024) (mask:=bits13) (tab:=tab13) _ tabs13 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=106496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw13
def bits14 : ℕ := eval% primeBits 8192 114688 sieveRows flagsBase
def tab14 : ℕ := eval% bytePrefixes bits14 0 1024
theorem raw14 : primeBits 8192 114688 sieveRows flagsBase=bits14 := by decide +kernel
theorem tabs14 : tab14=bytePrefixes bits14 0 1024 := by decide +kernel
def leaf14 : CountRange 114688 122880 10846 11554 := by
  apply makeRange (bytes:=1024) (mask:=bits14) (tab:=tab14) _ tabs14 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=114688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw14
def bits15 : ℕ := eval% primeBits 8192 122880 sieveRows flagsBase
def tab15 : ℕ := eval% bytePrefixes bits15 0 1024
theorem raw15 : primeBits 8192 122880 sieveRows flagsBase=bits15 := by decide +kernel
theorem tabs15 : tab15=bytePrefixes bits15 0 1024 := by decide +kernel
def leaf15 : CountRange 122880 131072 11554 12251 := by
  apply makeRange (bytes:=1024) (mask:=bits15) (tab:=tab15) _ tabs15 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=122880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw15
def bits16 : ℕ := eval% primeBits 8192 131072 sieveRows flagsBase
def tab16 : ℕ := eval% bytePrefixes bits16 0 1024
theorem raw16 : primeBits 8192 131072 sieveRows flagsBase=bits16 := by decide +kernel
theorem tabs16 : tab16=bytePrefixes bits16 0 1024 := by decide +kernel
def leaf16 : CountRange 131072 139264 12251 12941 := by
  apply makeRange (bytes:=1024) (mask:=bits16) (tab:=tab16) _ tabs16 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=131072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw16
def bits17 : ℕ := eval% primeBits 8192 139264 sieveRows flagsBase
def tab17 : ℕ := eval% bytePrefixes bits17 0 1024
theorem raw17 : primeBits 8192 139264 sieveRows flagsBase=bits17 := by decide +kernel
theorem tabs17 : tab17=bytePrefixes bits17 0 1024 := by decide +kernel
def leaf17 : CountRange 139264 147456 12941 13631 := by
  apply makeRange (bytes:=1024) (mask:=bits17) (tab:=tab17) _ tabs17 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=139264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw17
def bits18 : ℕ := eval% primeBits 8192 147456 sieveRows flagsBase
def tab18 : ℕ := eval% bytePrefixes bits18 0 1024
theorem raw18 : primeBits 8192 147456 sieveRows flagsBase=bits18 := by decide +kernel
theorem tabs18 : tab18=bytePrefixes bits18 0 1024 := by decide +kernel
def leaf18 : CountRange 147456 155648 13631 14327 := by
  apply makeRange (bytes:=1024) (mask:=bits18) (tab:=tab18) _ tabs18 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=147456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw18
def bits19 : ℕ := eval% primeBits 8192 155648 sieveRows flagsBase
def tab19 : ℕ := eval% bytePrefixes bits19 0 1024
theorem raw19 : primeBits 8192 155648 sieveRows flagsBase=bits19 := by decide +kernel
theorem tabs19 : tab19=bytePrefixes bits19 0 1024 := by decide +kernel
def leaf19 : CountRange 155648 163840 14327 14999 := by
  apply makeRange (bytes:=1024) (mask:=bits19) (tab:=tab19) _ tabs19 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=155648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw19
def bits20 : ℕ := eval% primeBits 8192 163840 sieveRows flagsBase
def tab20 : ℕ := eval% bytePrefixes bits20 0 1024
theorem raw20 : primeBits 8192 163840 sieveRows flagsBase=bits20 := by decide +kernel
theorem tabs20 : tab20=bytePrefixes bits20 0 1024 := by decide +kernel
def leaf20 : CountRange 163840 172032 14999 15670 := by
  apply makeRange (bytes:=1024) (mask:=bits20) (tab:=tab20) _ tabs20 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=163840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw20
def bits21 : ℕ := eval% primeBits 8192 172032 sieveRows flagsBase
def tab21 : ℕ := eval% bytePrefixes bits21 0 1024
theorem raw21 : primeBits 8192 172032 sieveRows flagsBase=bits21 := by decide +kernel
theorem tabs21 : tab21=bytePrefixes bits21 0 1024 := by decide +kernel
def leaf21 : CountRange 172032 180224 15670 16357 := by
  apply makeRange (bytes:=1024) (mask:=bits21) (tab:=tab21) _ tabs21 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=172032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw21
def bits22 : ℕ := eval% primeBits 8192 180224 sieveRows flagsBase
def tab22 : ℕ := eval% bytePrefixes bits22 0 1024
theorem raw22 : primeBits 8192 180224 sieveRows flagsBase=bits22 := by decide +kernel
theorem tabs22 : tab22=bytePrefixes bits22 0 1024 := by decide +kernel
def leaf22 : CountRange 180224 188416 16357 17032 := by
  apply makeRange (bytes:=1024) (mask:=bits22) (tab:=tab22) _ tabs22 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=180224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw22
def bits23 : ℕ := eval% primeBits 8192 188416 sieveRows flagsBase
def tab23 : ℕ := eval% bytePrefixes bits23 0 1024
theorem raw23 : primeBits 8192 188416 sieveRows flagsBase=bits23 := by decide +kernel
theorem tabs23 : tab23=bytePrefixes bits23 0 1024 := by decide +kernel
def leaf23 : CountRange 188416 196608 17032 17704 := by
  apply makeRange (bytes:=1024) (mask:=bits23) (tab:=tab23) _ tabs23 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=188416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw23
def bits24 : ℕ := eval% primeBits 8192 196608 sieveRows flagsBase
def tab24 : ℕ := eval% bytePrefixes bits24 0 1024
theorem raw24 : primeBits 8192 196608 sieveRows flagsBase=bits24 := by decide +kernel
theorem tabs24 : tab24=bytePrefixes bits24 0 1024 := by decide +kernel
def leaf24 : CountRange 196608 204800 17704 18367 := by
  apply makeRange (bytes:=1024) (mask:=bits24) (tab:=tab24) _ tabs24 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=196608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw24
def bits25 : ℕ := eval% primeBits 8192 204800 sieveRows flagsBase
def tab25 : ℕ := eval% bytePrefixes bits25 0 1024
theorem raw25 : primeBits 8192 204800 sieveRows flagsBase=bits25 := by decide +kernel
theorem tabs25 : tab25=bytePrefixes bits25 0 1024 := by decide +kernel
def leaf25 : CountRange 204800 212992 18367 19045 := by
  apply makeRange (bytes:=1024) (mask:=bits25) (tab:=tab25) _ tabs25 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=204800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw25
def bits26 : ℕ := eval% primeBits 8192 212992 sieveRows flagsBase
def tab26 : ℕ := eval% bytePrefixes bits26 0 1024
theorem raw26 : primeBits 8192 212992 sieveRows flagsBase=bits26 := by decide +kernel
theorem tabs26 : tab26=bytePrefixes bits26 0 1024 := by decide +kernel
def leaf26 : CountRange 212992 221184 19045 19709 := by
  apply makeRange (bytes:=1024) (mask:=bits26) (tab:=tab26) _ tabs26 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=212992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw26
def bits27 : ℕ := eval% primeBits 8192 221184 sieveRows flagsBase
def tab27 : ℕ := eval% bytePrefixes bits27 0 1024
theorem raw27 : primeBits 8192 221184 sieveRows flagsBase=bits27 := by decide +kernel
theorem tabs27 : tab27=bytePrefixes bits27 0 1024 := by decide +kernel
def leaf27 : CountRange 221184 229376 19709 20379 := by
  apply makeRange (bytes:=1024) (mask:=bits27) (tab:=tab27) _ tabs27 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=221184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw27
def bits28 : ℕ := eval% primeBits 8192 229376 sieveRows flagsBase
def tab28 : ℕ := eval% bytePrefixes bits28 0 1024
theorem raw28 : primeBits 8192 229376 sieveRows flagsBase=bits28 := by decide +kernel
theorem tabs28 : tab28=bytePrefixes bits28 0 1024 := by decide +kernel
def leaf28 : CountRange 229376 237568 20379 21022 := by
  apply makeRange (bytes:=1024) (mask:=bits28) (tab:=tab28) _ tabs28 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=229376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw28
def bits29 : ℕ := eval% primeBits 8192 237568 sieveRows flagsBase
def tab29 : ℕ := eval% bytePrefixes bits29 0 1024
theorem raw29 : primeBits 8192 237568 sieveRows flagsBase=bits29 := by decide +kernel
theorem tabs29 : tab29=bytePrefixes bits29 0 1024 := by decide +kernel
def leaf29 : CountRange 237568 245760 21022 21695 := by
  apply makeRange (bytes:=1024) (mask:=bits29) (tab:=tab29) _ tabs29 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=237568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw29
def bits30 : ℕ := eval% primeBits 8192 245760 sieveRows flagsBase
def tab30 : ℕ := eval% bytePrefixes bits30 0 1024
theorem raw30 : primeBits 8192 245760 sieveRows flagsBase=bits30 := by decide +kernel
theorem tabs30 : tab30=bytePrefixes bits30 0 1024 := by decide +kernel
def leaf30 : CountRange 245760 253952 21695 22358 := by
  apply makeRange (bytes:=1024) (mask:=bits30) (tab:=tab30) _ tabs30 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=245760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw30
def bits31 : ℕ := eval% primeBits 8192 253952 sieveRows flagsBase
def tab31 : ℕ := eval% bytePrefixes bits31 0 1024
theorem raw31 : primeBits 8192 253952 sieveRows flagsBase=bits31 := by decide +kernel
theorem tabs31 : tab31=bytePrefixes bits31 0 1024 := by decide +kernel
def leaf31 : CountRange 253952 262144 22358 23000 := by
  apply makeRange (bytes:=1024) (mask:=bits31) (tab:=tab31) _ tabs31 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=253952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw31
def group0 : CountRange 0 262144 0 23000 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf0 leaf1) (joinRange leaf2 leaf3)) (joinRange (joinRange leaf4 leaf5) (joinRange leaf6 leaf7))) (joinRange (joinRange (joinRange leaf8 leaf9) (joinRange leaf10 leaf11)) (joinRange (joinRange leaf12 leaf13) (joinRange leaf14 leaf15)))) (joinRange (joinRange (joinRange (joinRange leaf16 leaf17) (joinRange leaf18 leaf19)) (joinRange (joinRange leaf20 leaf21) (joinRange leaf22 leaf23))) (joinRange (joinRange (joinRange leaf24 leaf25) (joinRange leaf26 leaf27)) (joinRange (joinRange leaf28 leaf29) (joinRange leaf30 leaf31)))))
end FiroozCount.R11
