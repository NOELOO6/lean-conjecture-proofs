import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits96 : ℕ := eval% primeBits 8192 786432 sieveRows flagsBase
def tab96 : ℕ := eval% bytePrefixes bits96 0 1024
theorem raw96 : primeBits 8192 786432 sieveRows flagsBase=bits96 := by decide +kernel
theorem tabs96 : tab96=bytePrefixes bits96 0 1024 := by decide +kernel
def leaf96 : CountRange 786432 794624 62946 63560 := by
  apply makeRange (bytes:=1024) (mask:=bits96) (tab:=tab96) _ tabs96 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=786432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw96
def bits97 : ℕ := eval% primeBits 8192 794624 sieveRows flagsBase
def tab97 : ℕ := eval% bytePrefixes bits97 0 1024
theorem raw97 : primeBits 8192 794624 sieveRows flagsBase=bits97 := by decide +kernel
theorem tabs97 : tab97=bytePrefixes bits97 0 1024 := by decide +kernel
def leaf97 : CountRange 794624 802816 63560 64162 := by
  apply makeRange (bytes:=1024) (mask:=bits97) (tab:=tab97) _ tabs97 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=794624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw97
def bits98 : ℕ := eval% primeBits 8192 802816 sieveRows flagsBase
def tab98 : ℕ := eval% bytePrefixes bits98 0 1024
theorem raw98 : primeBits 8192 802816 sieveRows flagsBase=bits98 := by decide +kernel
theorem tabs98 : tab98=bytePrefixes bits98 0 1024 := by decide +kernel
def leaf98 : CountRange 802816 811008 64162 64761 := by
  apply makeRange (bytes:=1024) (mask:=bits98) (tab:=tab98) _ tabs98 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=802816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw98
def bits99 : ℕ := eval% primeBits 8192 811008 sieveRows flagsBase
def tab99 : ℕ := eval% bytePrefixes bits99 0 1024
theorem raw99 : primeBits 8192 811008 sieveRows flagsBase=bits99 := by decide +kernel
theorem tabs99 : tab99=bytePrefixes bits99 0 1024 := by decide +kernel
def leaf99 : CountRange 811008 819200 64761 65348 := by
  apply makeRange (bytes:=1024) (mask:=bits99) (tab:=tab99) _ tabs99 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=811008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw99
def bits100 : ℕ := eval% primeBits 8192 819200 sieveRows flagsBase
def tab100 : ℕ := eval% bytePrefixes bits100 0 1024
theorem raw100 : primeBits 8192 819200 sieveRows flagsBase=bits100 := by decide +kernel
theorem tabs100 : tab100=bytePrefixes bits100 0 1024 := by decide +kernel
def leaf100 : CountRange 819200 827392 65348 65978 := by
  apply makeRange (bytes:=1024) (mask:=bits100) (tab:=tab100) _ tabs100 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=819200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw100
def bits101 : ℕ := eval% primeBits 8192 827392 sieveRows flagsBase
def tab101 : ℕ := eval% bytePrefixes bits101 0 1024
theorem raw101 : primeBits 8192 827392 sieveRows flagsBase=bits101 := by decide +kernel
theorem tabs101 : tab101=bytePrefixes bits101 0 1024 := by decide +kernel
def leaf101 : CountRange 827392 835584 65978 66570 := by
  apply makeRange (bytes:=1024) (mask:=bits101) (tab:=tab101) _ tabs101 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=827392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw101
def bits102 : ℕ := eval% primeBits 8192 835584 sieveRows flagsBase
def tab102 : ℕ := eval% bytePrefixes bits102 0 1024
theorem raw102 : primeBits 8192 835584 sieveRows flagsBase=bits102 := by decide +kernel
theorem tabs102 : tab102=bytePrefixes bits102 0 1024 := by decide +kernel
def leaf102 : CountRange 835584 843776 66570 67166 := by
  apply makeRange (bytes:=1024) (mask:=bits102) (tab:=tab102) _ tabs102 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=835584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw102
def bits103 : ℕ := eval% primeBits 8192 843776 sieveRows flagsBase
def tab103 : ℕ := eval% bytePrefixes bits103 0 1024
theorem raw103 : primeBits 8192 843776 sieveRows flagsBase=bits103 := by decide +kernel
theorem tabs103 : tab103=bytePrefixes bits103 0 1024 := by decide +kernel
def leaf103 : CountRange 843776 851968 67166 67763 := by
  apply makeRange (bytes:=1024) (mask:=bits103) (tab:=tab103) _ tabs103 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=843776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw103
def bits104 : ℕ := eval% primeBits 8192 851968 sieveRows flagsBase
def tab104 : ℕ := eval% bytePrefixes bits104 0 1024
theorem raw104 : primeBits 8192 851968 sieveRows flagsBase=bits104 := by decide +kernel
theorem tabs104 : tab104=bytePrefixes bits104 0 1024 := by decide +kernel
def leaf104 : CountRange 851968 860160 67763 68356 := by
  apply makeRange (bytes:=1024) (mask:=bits104) (tab:=tab104) _ tabs104 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=851968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw104
def bits105 : ℕ := eval% primeBits 8192 860160 sieveRows flagsBase
def tab105 : ℕ := eval% bytePrefixes bits105 0 1024
theorem raw105 : primeBits 8192 860160 sieveRows flagsBase=bits105 := by decide +kernel
theorem tabs105 : tab105=bytePrefixes bits105 0 1024 := by decide +kernel
def leaf105 : CountRange 860160 868352 68356 68970 := by
  apply makeRange (bytes:=1024) (mask:=bits105) (tab:=tab105) _ tabs105 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=860160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw105
def bits106 : ℕ := eval% primeBits 8192 868352 sieveRows flagsBase
def tab106 : ℕ := eval% bytePrefixes bits106 0 1024
theorem raw106 : primeBits 8192 868352 sieveRows flagsBase=bits106 := by decide +kernel
theorem tabs106 : tab106=bytePrefixes bits106 0 1024 := by decide +kernel
def leaf106 : CountRange 868352 876544 68970 69571 := by
  apply makeRange (bytes:=1024) (mask:=bits106) (tab:=tab106) _ tabs106 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=868352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw106
def bits107 : ℕ := eval% primeBits 8192 876544 sieveRows flagsBase
def tab107 : ℕ := eval% bytePrefixes bits107 0 1024
theorem raw107 : primeBits 8192 876544 sieveRows flagsBase=bits107 := by decide +kernel
theorem tabs107 : tab107=bytePrefixes bits107 0 1024 := by decide +kernel
def leaf107 : CountRange 876544 884736 69571 70169 := by
  apply makeRange (bytes:=1024) (mask:=bits107) (tab:=tab107) _ tabs107 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=876544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw107
def bits108 : ℕ := eval% primeBits 8192 884736 sieveRows flagsBase
def tab108 : ℕ := eval% bytePrefixes bits108 0 1024
theorem raw108 : primeBits 8192 884736 sieveRows flagsBase=bits108 := by decide +kernel
theorem tabs108 : tab108=bytePrefixes bits108 0 1024 := by decide +kernel
def leaf108 : CountRange 884736 892928 70169 70767 := by
  apply makeRange (bytes:=1024) (mask:=bits108) (tab:=tab108) _ tabs108 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=884736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw108
def bits109 : ℕ := eval% primeBits 8192 892928 sieveRows flagsBase
def tab109 : ℕ := eval% bytePrefixes bits109 0 1024
theorem raw109 : primeBits 8192 892928 sieveRows flagsBase=bits109 := by decide +kernel
theorem tabs109 : tab109=bytePrefixes bits109 0 1024 := by decide +kernel
def leaf109 : CountRange 892928 901120 70767 71357 := by
  apply makeRange (bytes:=1024) (mask:=bits109) (tab:=tab109) _ tabs109 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=892928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw109
def bits110 : ℕ := eval% primeBits 8192 901120 sieveRows flagsBase
def tab110 : ℕ := eval% bytePrefixes bits110 0 1024
theorem raw110 : primeBits 8192 901120 sieveRows flagsBase=bits110 := by decide +kernel
theorem tabs110 : tab110=bytePrefixes bits110 0 1024 := by decide +kernel
def leaf110 : CountRange 901120 909312 71357 71971 := by
  apply makeRange (bytes:=1024) (mask:=bits110) (tab:=tab110) _ tabs110 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=901120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw110
def bits111 : ℕ := eval% primeBits 8192 909312 sieveRows flagsBase
def tab111 : ℕ := eval% bytePrefixes bits111 0 1024
theorem raw111 : primeBits 8192 909312 sieveRows flagsBase=bits111 := by decide +kernel
theorem tabs111 : tab111=bytePrefixes bits111 0 1024 := by decide +kernel
def leaf111 : CountRange 909312 917504 71971 72547 := by
  apply makeRange (bytes:=1024) (mask:=bits111) (tab:=tab111) _ tabs111 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=909312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw111
def bits112 : ℕ := eval% primeBits 8192 917504 sieveRows flagsBase
def tab112 : ℕ := eval% bytePrefixes bits112 0 1024
theorem raw112 : primeBits 8192 917504 sieveRows flagsBase=bits112 := by decide +kernel
theorem tabs112 : tab112=bytePrefixes bits112 0 1024 := by decide +kernel
def leaf112 : CountRange 917504 925696 72547 73166 := by
  apply makeRange (bytes:=1024) (mask:=bits112) (tab:=tab112) _ tabs112 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=917504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw112
def bits113 : ℕ := eval% primeBits 8192 925696 sieveRows flagsBase
def tab113 : ℕ := eval% bytePrefixes bits113 0 1024
theorem raw113 : primeBits 8192 925696 sieveRows flagsBase=bits113 := by decide +kernel
theorem tabs113 : tab113=bytePrefixes bits113 0 1024 := by decide +kernel
def leaf113 : CountRange 925696 933888 73166 73747 := by
  apply makeRange (bytes:=1024) (mask:=bits113) (tab:=tab113) _ tabs113 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=925696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw113
def bits114 : ℕ := eval% primeBits 8192 933888 sieveRows flagsBase
def tab114 : ℕ := eval% bytePrefixes bits114 0 1024
theorem raw114 : primeBits 8192 933888 sieveRows flagsBase=bits114 := by decide +kernel
theorem tabs114 : tab114=bytePrefixes bits114 0 1024 := by decide +kernel
def leaf114 : CountRange 933888 942080 73747 74349 := by
  apply makeRange (bytes:=1024) (mask:=bits114) (tab:=tab114) _ tabs114 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=933888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw114
def bits115 : ℕ := eval% primeBits 8192 942080 sieveRows flagsBase
def tab115 : ℕ := eval% bytePrefixes bits115 0 1024
theorem raw115 : primeBits 8192 942080 sieveRows flagsBase=bits115 := by decide +kernel
theorem tabs115 : tab115=bytePrefixes bits115 0 1024 := by decide +kernel
def leaf115 : CountRange 942080 950272 74349 74928 := by
  apply makeRange (bytes:=1024) (mask:=bits115) (tab:=tab115) _ tabs115 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=942080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw115
def bits116 : ℕ := eval% primeBits 8192 950272 sieveRows flagsBase
def tab116 : ℕ := eval% bytePrefixes bits116 0 1024
theorem raw116 : primeBits 8192 950272 sieveRows flagsBase=bits116 := by decide +kernel
theorem tabs116 : tab116=bytePrefixes bits116 0 1024 := by decide +kernel
def leaf116 : CountRange 950272 958464 74928 75507 := by
  apply makeRange (bytes:=1024) (mask:=bits116) (tab:=tab116) _ tabs116 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=950272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw116
def bits117 : ℕ := eval% primeBits 8192 958464 sieveRows flagsBase
def tab117 : ℕ := eval% bytePrefixes bits117 0 1024
theorem raw117 : primeBits 8192 958464 sieveRows flagsBase=bits117 := by decide +kernel
theorem tabs117 : tab117=bytePrefixes bits117 0 1024 := by decide +kernel
def leaf117 : CountRange 958464 966656 75507 76114 := by
  apply makeRange (bytes:=1024) (mask:=bits117) (tab:=tab117) _ tabs117 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=958464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw117
def bits118 : ℕ := eval% primeBits 8192 966656 sieveRows flagsBase
def tab118 : ℕ := eval% bytePrefixes bits118 0 1024
theorem raw118 : primeBits 8192 966656 sieveRows flagsBase=bits118 := by decide +kernel
theorem tabs118 : tab118=bytePrefixes bits118 0 1024 := by decide +kernel
def leaf118 : CountRange 966656 974848 76114 76708 := by
  apply makeRange (bytes:=1024) (mask:=bits118) (tab:=tab118) _ tabs118 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=966656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw118
def bits119 : ℕ := eval% primeBits 8192 974848 sieveRows flagsBase
def tab119 : ℕ := eval% bytePrefixes bits119 0 1024
theorem raw119 : primeBits 8192 974848 sieveRows flagsBase=bits119 := by decide +kernel
theorem tabs119 : tab119=bytePrefixes bits119 0 1024 := by decide +kernel
def leaf119 : CountRange 974848 983040 76708 77279 := by
  apply makeRange (bytes:=1024) (mask:=bits119) (tab:=tab119) _ tabs119 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=974848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw119
def bits120 : ℕ := eval% primeBits 8192 983040 sieveRows flagsBase
def tab120 : ℕ := eval% bytePrefixes bits120 0 1024
theorem raw120 : primeBits 8192 983040 sieveRows flagsBase=bits120 := by decide +kernel
theorem tabs120 : tab120=bytePrefixes bits120 0 1024 := by decide +kernel
def leaf120 : CountRange 983040 991232 77279 77869 := by
  apply makeRange (bytes:=1024) (mask:=bits120) (tab:=tab120) _ tabs120 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=983040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw120
def bits121 : ℕ := eval% primeBits 8192 991232 sieveRows flagsBase
def tab121 : ℕ := eval% bytePrefixes bits121 0 1024
theorem raw121 : primeBits 8192 991232 sieveRows flagsBase=bits121 := by decide +kernel
theorem tabs121 : tab121=bytePrefixes bits121 0 1024 := by decide +kernel
def leaf121 : CountRange 991232 999424 77869 78460 := by
  apply makeRange (bytes:=1024) (mask:=bits121) (tab:=tab121) _ tabs121 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=991232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw121
def bits122 : ℕ := eval% primeBits 8192 999424 sieveRows flagsBase
def tab122 : ℕ := eval% bytePrefixes bits122 0 1024
theorem raw122 : primeBits 8192 999424 sieveRows flagsBase=bits122 := by decide +kernel
theorem tabs122 : tab122=bytePrefixes bits122 0 1024 := by decide +kernel
def leaf122 : CountRange 999424 1007616 78460 79063 := by
  apply makeRange (bytes:=1024) (mask:=bits122) (tab:=tab122) _ tabs122 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=999424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw122
def bits123 : ℕ := eval% primeBits 8192 1007616 sieveRows flagsBase
def tab123 : ℕ := eval% bytePrefixes bits123 0 1024
theorem raw123 : primeBits 8192 1007616 sieveRows flagsBase=bits123 := by decide +kernel
theorem tabs123 : tab123=bytePrefixes bits123 0 1024 := by decide +kernel
def leaf123 : CountRange 1007616 1015808 79063 79667 := by
  apply makeRange (bytes:=1024) (mask:=bits123) (tab:=tab123) _ tabs123 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1007616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw123
def bits124 : ℕ := eval% primeBits 8192 1015808 sieveRows flagsBase
def tab124 : ℕ := eval% bytePrefixes bits124 0 1024
theorem raw124 : primeBits 8192 1015808 sieveRows flagsBase=bits124 := by decide +kernel
theorem tabs124 : tab124=bytePrefixes bits124 0 1024 := by decide +kernel
def leaf124 : CountRange 1015808 1024000 79667 80265 := by
  apply makeRange (bytes:=1024) (mask:=bits124) (tab:=tab124) _ tabs124 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1015808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw124
def bits125 : ℕ := eval% primeBits 8192 1024000 sieveRows flagsBase
def tab125 : ℕ := eval% bytePrefixes bits125 0 1024
theorem raw125 : primeBits 8192 1024000 sieveRows flagsBase=bits125 := by decide +kernel
theorem tabs125 : tab125=bytePrefixes bits125 0 1024 := by decide +kernel
def leaf125 : CountRange 1024000 1032192 80265 80844 := by
  apply makeRange (bytes:=1024) (mask:=bits125) (tab:=tab125) _ tabs125 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1024000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw125
def bits126 : ℕ := eval% primeBits 8192 1032192 sieveRows flagsBase
def tab126 : ℕ := eval% bytePrefixes bits126 0 1024
theorem raw126 : primeBits 8192 1032192 sieveRows flagsBase=bits126 := by decide +kernel
theorem tabs126 : tab126=bytePrefixes bits126 0 1024 := by decide +kernel
def leaf126 : CountRange 1032192 1040384 80844 81432 := by
  apply makeRange (bytes:=1024) (mask:=bits126) (tab:=tab126) _ tabs126 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1032192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw126
def bits127 : ℕ := eval% primeBits 8192 1040384 sieveRows flagsBase
def tab127 : ℕ := eval% bytePrefixes bits127 0 1024
theorem raw127 : primeBits 8192 1040384 sieveRows flagsBase=bits127 := by decide +kernel
theorem tabs127 : tab127=bytePrefixes bits127 0 1024 := by decide +kernel
def leaf127 : CountRange 1040384 1048576 81432 82025 := by
  apply makeRange (bytes:=1024) (mask:=bits127) (tab:=tab127) _ tabs127 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1040384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw127
def group3 : CountRange 786432 1048576 62946 82025 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf96 leaf97) (joinRange leaf98 leaf99)) (joinRange (joinRange leaf100 leaf101) (joinRange leaf102 leaf103))) (joinRange (joinRange (joinRange leaf104 leaf105) (joinRange leaf106 leaf107)) (joinRange (joinRange leaf108 leaf109) (joinRange leaf110 leaf111)))) (joinRange (joinRange (joinRange (joinRange leaf112 leaf113) (joinRange leaf114 leaf115)) (joinRange (joinRange leaf116 leaf117) (joinRange leaf118 leaf119))) (joinRange (joinRange (joinRange leaf120 leaf121) (joinRange leaf122 leaf123)) (joinRange (joinRange leaf124 leaf125) (joinRange leaf126 leaf127)))))
end FiroozCount.R11
