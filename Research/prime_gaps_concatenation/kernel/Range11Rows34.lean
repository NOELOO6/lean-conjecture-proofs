import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1088 : ℕ := eval% primeBits 8192 8912896 sieveRows flagsBase
def tab1088 : ℕ := eval% bytePrefixes bits1088 0 1024
theorem raw1088 : primeBits 8192 8912896 sieveRows flagsBase=bits1088 := by decide +kernel
theorem tabs1088 : tab1088=bytePrefixes bits1088 0 1024 := by decide +kernel
def leaf1088 : CountRange 8912896 8921088 597016 597536 := by
  apply makeRange (bytes:=1024) (mask:=bits1088) (tab:=tab1088) _ tabs1088 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8912896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1088
def bits1089 : ℕ := eval% primeBits 8192 8921088 sieveRows flagsBase
def tab1089 : ℕ := eval% bytePrefixes bits1089 0 1024
theorem raw1089 : primeBits 8192 8921088 sieveRows flagsBase=bits1089 := by decide +kernel
theorem tabs1089 : tab1089=bytePrefixes bits1089 0 1024 := by decide +kernel
def leaf1089 : CountRange 8921088 8929280 597536 598071 := by
  apply makeRange (bytes:=1024) (mask:=bits1089) (tab:=tab1089) _ tabs1089 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8921088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1089
def bits1090 : ℕ := eval% primeBits 8192 8929280 sieveRows flagsBase
def tab1090 : ℕ := eval% bytePrefixes bits1090 0 1024
theorem raw1090 : primeBits 8192 8929280 sieveRows flagsBase=bits1090 := by decide +kernel
theorem tabs1090 : tab1090=bytePrefixes bits1090 0 1024 := by decide +kernel
def leaf1090 : CountRange 8929280 8937472 598071 598581 := by
  apply makeRange (bytes:=1024) (mask:=bits1090) (tab:=tab1090) _ tabs1090 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8929280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1090
def bits1091 : ℕ := eval% primeBits 8192 8937472 sieveRows flagsBase
def tab1091 : ℕ := eval% bytePrefixes bits1091 0 1024
theorem raw1091 : primeBits 8192 8937472 sieveRows flagsBase=bits1091 := by decide +kernel
theorem tabs1091 : tab1091=bytePrefixes bits1091 0 1024 := by decide +kernel
def leaf1091 : CountRange 8937472 8945664 598581 599086 := by
  apply makeRange (bytes:=1024) (mask:=bits1091) (tab:=tab1091) _ tabs1091 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8937472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1091
def bits1092 : ℕ := eval% primeBits 8192 8945664 sieveRows flagsBase
def tab1092 : ℕ := eval% bytePrefixes bits1092 0 1024
theorem raw1092 : primeBits 8192 8945664 sieveRows flagsBase=bits1092 := by decide +kernel
theorem tabs1092 : tab1092=bytePrefixes bits1092 0 1024 := by decide +kernel
def leaf1092 : CountRange 8945664 8953856 599086 599608 := by
  apply makeRange (bytes:=1024) (mask:=bits1092) (tab:=tab1092) _ tabs1092 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8945664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1092
def bits1093 : ℕ := eval% primeBits 8192 8953856 sieveRows flagsBase
def tab1093 : ℕ := eval% bytePrefixes bits1093 0 1024
theorem raw1093 : primeBits 8192 8953856 sieveRows flagsBase=bits1093 := by decide +kernel
theorem tabs1093 : tab1093=bytePrefixes bits1093 0 1024 := by decide +kernel
def leaf1093 : CountRange 8953856 8962048 599608 600100 := by
  apply makeRange (bytes:=1024) (mask:=bits1093) (tab:=tab1093) _ tabs1093 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8953856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1093
def bits1094 : ℕ := eval% primeBits 8192 8962048 sieveRows flagsBase
def tab1094 : ℕ := eval% bytePrefixes bits1094 0 1024
theorem raw1094 : primeBits 8192 8962048 sieveRows flagsBase=bits1094 := by decide +kernel
theorem tabs1094 : tab1094=bytePrefixes bits1094 0 1024 := by decide +kernel
def leaf1094 : CountRange 8962048 8970240 600100 600597 := by
  apply makeRange (bytes:=1024) (mask:=bits1094) (tab:=tab1094) _ tabs1094 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8962048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1094
def bits1095 : ℕ := eval% primeBits 8192 8970240 sieveRows flagsBase
def tab1095 : ℕ := eval% bytePrefixes bits1095 0 1024
theorem raw1095 : primeBits 8192 8970240 sieveRows flagsBase=bits1095 := by decide +kernel
theorem tabs1095 : tab1095=bytePrefixes bits1095 0 1024 := by decide +kernel
def leaf1095 : CountRange 8970240 8978432 600597 601108 := by
  apply makeRange (bytes:=1024) (mask:=bits1095) (tab:=tab1095) _ tabs1095 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8970240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1095
def bits1096 : ℕ := eval% primeBits 8192 8978432 sieveRows flagsBase
def tab1096 : ℕ := eval% bytePrefixes bits1096 0 1024
theorem raw1096 : primeBits 8192 8978432 sieveRows flagsBase=bits1096 := by decide +kernel
theorem tabs1096 : tab1096=bytePrefixes bits1096 0 1024 := by decide +kernel
def leaf1096 : CountRange 8978432 8986624 601108 601631 := by
  apply makeRange (bytes:=1024) (mask:=bits1096) (tab:=tab1096) _ tabs1096 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8978432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1096
def bits1097 : ℕ := eval% primeBits 8192 8986624 sieveRows flagsBase
def tab1097 : ℕ := eval% bytePrefixes bits1097 0 1024
theorem raw1097 : primeBits 8192 8986624 sieveRows flagsBase=bits1097 := by decide +kernel
theorem tabs1097 : tab1097=bytePrefixes bits1097 0 1024 := by decide +kernel
def leaf1097 : CountRange 8986624 8994816 601631 602155 := by
  apply makeRange (bytes:=1024) (mask:=bits1097) (tab:=tab1097) _ tabs1097 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8986624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1097
def bits1098 : ℕ := eval% primeBits 8192 8994816 sieveRows flagsBase
def tab1098 : ℕ := eval% bytePrefixes bits1098 0 1024
theorem raw1098 : primeBits 8192 8994816 sieveRows flagsBase=bits1098 := by decide +kernel
theorem tabs1098 : tab1098=bytePrefixes bits1098 0 1024 := by decide +kernel
def leaf1098 : CountRange 8994816 9003008 602155 602653 := by
  apply makeRange (bytes:=1024) (mask:=bits1098) (tab:=tab1098) _ tabs1098 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=8994816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1098
def bits1099 : ℕ := eval% primeBits 8192 9003008 sieveRows flagsBase
def tab1099 : ℕ := eval% bytePrefixes bits1099 0 1024
theorem raw1099 : primeBits 8192 9003008 sieveRows flagsBase=bits1099 := by decide +kernel
theorem tabs1099 : tab1099=bytePrefixes bits1099 0 1024 := by decide +kernel
def leaf1099 : CountRange 9003008 9011200 602653 603142 := by
  apply makeRange (bytes:=1024) (mask:=bits1099) (tab:=tab1099) _ tabs1099 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9003008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1099
def bits1100 : ℕ := eval% primeBits 8192 9011200 sieveRows flagsBase
def tab1100 : ℕ := eval% bytePrefixes bits1100 0 1024
theorem raw1100 : primeBits 8192 9011200 sieveRows flagsBase=bits1100 := by decide +kernel
theorem tabs1100 : tab1100=bytePrefixes bits1100 0 1024 := by decide +kernel
def leaf1100 : CountRange 9011200 9019392 603142 603643 := by
  apply makeRange (bytes:=1024) (mask:=bits1100) (tab:=tab1100) _ tabs1100 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9011200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1100
def bits1101 : ℕ := eval% primeBits 8192 9019392 sieveRows flagsBase
def tab1101 : ℕ := eval% bytePrefixes bits1101 0 1024
theorem raw1101 : primeBits 8192 9019392 sieveRows flagsBase=bits1101 := by decide +kernel
theorem tabs1101 : tab1101=bytePrefixes bits1101 0 1024 := by decide +kernel
def leaf1101 : CountRange 9019392 9027584 603643 604155 := by
  apply makeRange (bytes:=1024) (mask:=bits1101) (tab:=tab1101) _ tabs1101 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9019392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1101
def bits1102 : ℕ := eval% primeBits 8192 9027584 sieveRows flagsBase
def tab1102 : ℕ := eval% bytePrefixes bits1102 0 1024
theorem raw1102 : primeBits 8192 9027584 sieveRows flagsBase=bits1102 := by decide +kernel
theorem tabs1102 : tab1102=bytePrefixes bits1102 0 1024 := by decide +kernel
def leaf1102 : CountRange 9027584 9035776 604155 604662 := by
  apply makeRange (bytes:=1024) (mask:=bits1102) (tab:=tab1102) _ tabs1102 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9027584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1102
def bits1103 : ℕ := eval% primeBits 8192 9035776 sieveRows flagsBase
def tab1103 : ℕ := eval% bytePrefixes bits1103 0 1024
theorem raw1103 : primeBits 8192 9035776 sieveRows flagsBase=bits1103 := by decide +kernel
theorem tabs1103 : tab1103=bytePrefixes bits1103 0 1024 := by decide +kernel
def leaf1103 : CountRange 9035776 9043968 604662 605170 := by
  apply makeRange (bytes:=1024) (mask:=bits1103) (tab:=tab1103) _ tabs1103 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9035776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1103
def bits1104 : ℕ := eval% primeBits 8192 9043968 sieveRows flagsBase
def tab1104 : ℕ := eval% bytePrefixes bits1104 0 1024
theorem raw1104 : primeBits 8192 9043968 sieveRows flagsBase=bits1104 := by decide +kernel
theorem tabs1104 : tab1104=bytePrefixes bits1104 0 1024 := by decide +kernel
def leaf1104 : CountRange 9043968 9052160 605170 605672 := by
  apply makeRange (bytes:=1024) (mask:=bits1104) (tab:=tab1104) _ tabs1104 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9043968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1104
def bits1105 : ℕ := eval% primeBits 8192 9052160 sieveRows flagsBase
def tab1105 : ℕ := eval% bytePrefixes bits1105 0 1024
theorem raw1105 : primeBits 8192 9052160 sieveRows flagsBase=bits1105 := by decide +kernel
theorem tabs1105 : tab1105=bytePrefixes bits1105 0 1024 := by decide +kernel
def leaf1105 : CountRange 9052160 9060352 605672 606182 := by
  apply makeRange (bytes:=1024) (mask:=bits1105) (tab:=tab1105) _ tabs1105 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9052160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1105
def bits1106 : ℕ := eval% primeBits 8192 9060352 sieveRows flagsBase
def tab1106 : ℕ := eval% bytePrefixes bits1106 0 1024
theorem raw1106 : primeBits 8192 9060352 sieveRows flagsBase=bits1106 := by decide +kernel
theorem tabs1106 : tab1106=bytePrefixes bits1106 0 1024 := by decide +kernel
def leaf1106 : CountRange 9060352 9068544 606182 606698 := by
  apply makeRange (bytes:=1024) (mask:=bits1106) (tab:=tab1106) _ tabs1106 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9060352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1106
def bits1107 : ℕ := eval% primeBits 8192 9068544 sieveRows flagsBase
def tab1107 : ℕ := eval% bytePrefixes bits1107 0 1024
theorem raw1107 : primeBits 8192 9068544 sieveRows flagsBase=bits1107 := by decide +kernel
theorem tabs1107 : tab1107=bytePrefixes bits1107 0 1024 := by decide +kernel
def leaf1107 : CountRange 9068544 9076736 606698 607198 := by
  apply makeRange (bytes:=1024) (mask:=bits1107) (tab:=tab1107) _ tabs1107 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9068544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1107
def bits1108 : ℕ := eval% primeBits 8192 9076736 sieveRows flagsBase
def tab1108 : ℕ := eval% bytePrefixes bits1108 0 1024
theorem raw1108 : primeBits 8192 9076736 sieveRows flagsBase=bits1108 := by decide +kernel
theorem tabs1108 : tab1108=bytePrefixes bits1108 0 1024 := by decide +kernel
def leaf1108 : CountRange 9076736 9084928 607198 607726 := by
  apply makeRange (bytes:=1024) (mask:=bits1108) (tab:=tab1108) _ tabs1108 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9076736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1108
def bits1109 : ℕ := eval% primeBits 8192 9084928 sieveRows flagsBase
def tab1109 : ℕ := eval% bytePrefixes bits1109 0 1024
theorem raw1109 : primeBits 8192 9084928 sieveRows flagsBase=bits1109 := by decide +kernel
theorem tabs1109 : tab1109=bytePrefixes bits1109 0 1024 := by decide +kernel
def leaf1109 : CountRange 9084928 9093120 607726 608243 := by
  apply makeRange (bytes:=1024) (mask:=bits1109) (tab:=tab1109) _ tabs1109 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9084928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1109
def bits1110 : ℕ := eval% primeBits 8192 9093120 sieveRows flagsBase
def tab1110 : ℕ := eval% bytePrefixes bits1110 0 1024
theorem raw1110 : primeBits 8192 9093120 sieveRows flagsBase=bits1110 := by decide +kernel
theorem tabs1110 : tab1110=bytePrefixes bits1110 0 1024 := by decide +kernel
def leaf1110 : CountRange 9093120 9101312 608243 608757 := by
  apply makeRange (bytes:=1024) (mask:=bits1110) (tab:=tab1110) _ tabs1110 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9093120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1110
def bits1111 : ℕ := eval% primeBits 8192 9101312 sieveRows flagsBase
def tab1111 : ℕ := eval% bytePrefixes bits1111 0 1024
theorem raw1111 : primeBits 8192 9101312 sieveRows flagsBase=bits1111 := by decide +kernel
theorem tabs1111 : tab1111=bytePrefixes bits1111 0 1024 := by decide +kernel
def leaf1111 : CountRange 9101312 9109504 608757 609268 := by
  apply makeRange (bytes:=1024) (mask:=bits1111) (tab:=tab1111) _ tabs1111 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9101312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1111
def bits1112 : ℕ := eval% primeBits 8192 9109504 sieveRows flagsBase
def tab1112 : ℕ := eval% bytePrefixes bits1112 0 1024
theorem raw1112 : primeBits 8192 9109504 sieveRows flagsBase=bits1112 := by decide +kernel
theorem tabs1112 : tab1112=bytePrefixes bits1112 0 1024 := by decide +kernel
def leaf1112 : CountRange 9109504 9117696 609268 609755 := by
  apply makeRange (bytes:=1024) (mask:=bits1112) (tab:=tab1112) _ tabs1112 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9109504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1112
def bits1113 : ℕ := eval% primeBits 8192 9117696 sieveRows flagsBase
def tab1113 : ℕ := eval% bytePrefixes bits1113 0 1024
theorem raw1113 : primeBits 8192 9117696 sieveRows flagsBase=bits1113 := by decide +kernel
theorem tabs1113 : tab1113=bytePrefixes bits1113 0 1024 := by decide +kernel
def leaf1113 : CountRange 9117696 9125888 609755 610262 := by
  apply makeRange (bytes:=1024) (mask:=bits1113) (tab:=tab1113) _ tabs1113 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9117696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1113
def bits1114 : ℕ := eval% primeBits 8192 9125888 sieveRows flagsBase
def tab1114 : ℕ := eval% bytePrefixes bits1114 0 1024
theorem raw1114 : primeBits 8192 9125888 sieveRows flagsBase=bits1114 := by decide +kernel
theorem tabs1114 : tab1114=bytePrefixes bits1114 0 1024 := by decide +kernel
def leaf1114 : CountRange 9125888 9134080 610262 610778 := by
  apply makeRange (bytes:=1024) (mask:=bits1114) (tab:=tab1114) _ tabs1114 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9125888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1114
def bits1115 : ℕ := eval% primeBits 8192 9134080 sieveRows flagsBase
def tab1115 : ℕ := eval% bytePrefixes bits1115 0 1024
theorem raw1115 : primeBits 8192 9134080 sieveRows flagsBase=bits1115 := by decide +kernel
theorem tabs1115 : tab1115=bytePrefixes bits1115 0 1024 := by decide +kernel
def leaf1115 : CountRange 9134080 9142272 610778 611306 := by
  apply makeRange (bytes:=1024) (mask:=bits1115) (tab:=tab1115) _ tabs1115 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9134080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1115
def bits1116 : ℕ := eval% primeBits 8192 9142272 sieveRows flagsBase
def tab1116 : ℕ := eval% bytePrefixes bits1116 0 1024
theorem raw1116 : primeBits 8192 9142272 sieveRows flagsBase=bits1116 := by decide +kernel
theorem tabs1116 : tab1116=bytePrefixes bits1116 0 1024 := by decide +kernel
def leaf1116 : CountRange 9142272 9150464 611306 611818 := by
  apply makeRange (bytes:=1024) (mask:=bits1116) (tab:=tab1116) _ tabs1116 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9142272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1116
def bits1117 : ℕ := eval% primeBits 8192 9150464 sieveRows flagsBase
def tab1117 : ℕ := eval% bytePrefixes bits1117 0 1024
theorem raw1117 : primeBits 8192 9150464 sieveRows flagsBase=bits1117 := by decide +kernel
theorem tabs1117 : tab1117=bytePrefixes bits1117 0 1024 := by decide +kernel
def leaf1117 : CountRange 9150464 9158656 611818 612312 := by
  apply makeRange (bytes:=1024) (mask:=bits1117) (tab:=tab1117) _ tabs1117 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9150464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1117
def bits1118 : ℕ := eval% primeBits 8192 9158656 sieveRows flagsBase
def tab1118 : ℕ := eval% bytePrefixes bits1118 0 1024
theorem raw1118 : primeBits 8192 9158656 sieveRows flagsBase=bits1118 := by decide +kernel
theorem tabs1118 : tab1118=bytePrefixes bits1118 0 1024 := by decide +kernel
def leaf1118 : CountRange 9158656 9166848 612312 612833 := by
  apply makeRange (bytes:=1024) (mask:=bits1118) (tab:=tab1118) _ tabs1118 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9158656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1118
def bits1119 : ℕ := eval% primeBits 8192 9166848 sieveRows flagsBase
def tab1119 : ℕ := eval% bytePrefixes bits1119 0 1024
theorem raw1119 : primeBits 8192 9166848 sieveRows flagsBase=bits1119 := by decide +kernel
theorem tabs1119 : tab1119=bytePrefixes bits1119 0 1024 := by decide +kernel
def leaf1119 : CountRange 9166848 9175040 612833 613334 := by
  apply makeRange (bytes:=1024) (mask:=bits1119) (tab:=tab1119) _ tabs1119 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9166848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1119
def group34 : CountRange 8912896 9175040 597016 613334 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1088 leaf1089) (joinRange leaf1090 leaf1091)) (joinRange (joinRange leaf1092 leaf1093) (joinRange leaf1094 leaf1095))) (joinRange (joinRange (joinRange leaf1096 leaf1097) (joinRange leaf1098 leaf1099)) (joinRange (joinRange leaf1100 leaf1101) (joinRange leaf1102 leaf1103)))) (joinRange (joinRange (joinRange (joinRange leaf1104 leaf1105) (joinRange leaf1106 leaf1107)) (joinRange (joinRange leaf1108 leaf1109) (joinRange leaf1110 leaf1111))) (joinRange (joinRange (joinRange leaf1112 leaf1113) (joinRange leaf1114 leaf1115)) (joinRange (joinRange leaf1116 leaf1117) (joinRange leaf1118 leaf1119)))))
end FiroozCount.R11
