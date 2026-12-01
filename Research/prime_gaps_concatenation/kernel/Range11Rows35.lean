import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1120 : ℕ := eval% primeBits 8192 9175040 sieveRows flagsBase
def tab1120 : ℕ := eval% bytePrefixes bits1120 0 1024
theorem raw1120 : primeBits 8192 9175040 sieveRows flagsBase=bits1120 := by decide +kernel
theorem tabs1120 : tab1120=bytePrefixes bits1120 0 1024 := by decide +kernel
def leaf1120 : CountRange 9175040 9183232 613334 613857 := by
  apply makeRange (bytes:=1024) (mask:=bits1120) (tab:=tab1120) _ tabs1120 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9175040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1120
def bits1121 : ℕ := eval% primeBits 8192 9183232 sieveRows flagsBase
def tab1121 : ℕ := eval% bytePrefixes bits1121 0 1024
theorem raw1121 : primeBits 8192 9183232 sieveRows flagsBase=bits1121 := by decide +kernel
theorem tabs1121 : tab1121=bytePrefixes bits1121 0 1024 := by decide +kernel
def leaf1121 : CountRange 9183232 9191424 613857 614374 := by
  apply makeRange (bytes:=1024) (mask:=bits1121) (tab:=tab1121) _ tabs1121 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9183232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1121
def bits1122 : ℕ := eval% primeBits 8192 9191424 sieveRows flagsBase
def tab1122 : ℕ := eval% bytePrefixes bits1122 0 1024
theorem raw1122 : primeBits 8192 9191424 sieveRows flagsBase=bits1122 := by decide +kernel
theorem tabs1122 : tab1122=bytePrefixes bits1122 0 1024 := by decide +kernel
def leaf1122 : CountRange 9191424 9199616 614374 614892 := by
  apply makeRange (bytes:=1024) (mask:=bits1122) (tab:=tab1122) _ tabs1122 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9191424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1122
def bits1123 : ℕ := eval% primeBits 8192 9199616 sieveRows flagsBase
def tab1123 : ℕ := eval% bytePrefixes bits1123 0 1024
theorem raw1123 : primeBits 8192 9199616 sieveRows flagsBase=bits1123 := by decide +kernel
theorem tabs1123 : tab1123=bytePrefixes bits1123 0 1024 := by decide +kernel
def leaf1123 : CountRange 9199616 9207808 614892 615393 := by
  apply makeRange (bytes:=1024) (mask:=bits1123) (tab:=tab1123) _ tabs1123 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9199616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1123
def bits1124 : ℕ := eval% primeBits 8192 9207808 sieveRows flagsBase
def tab1124 : ℕ := eval% bytePrefixes bits1124 0 1024
theorem raw1124 : primeBits 8192 9207808 sieveRows flagsBase=bits1124 := by decide +kernel
theorem tabs1124 : tab1124=bytePrefixes bits1124 0 1024 := by decide +kernel
def leaf1124 : CountRange 9207808 9216000 615393 615911 := by
  apply makeRange (bytes:=1024) (mask:=bits1124) (tab:=tab1124) _ tabs1124 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9207808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1124
def bits1125 : ℕ := eval% primeBits 8192 9216000 sieveRows flagsBase
def tab1125 : ℕ := eval% bytePrefixes bits1125 0 1024
theorem raw1125 : primeBits 8192 9216000 sieveRows flagsBase=bits1125 := by decide +kernel
theorem tabs1125 : tab1125=bytePrefixes bits1125 0 1024 := by decide +kernel
def leaf1125 : CountRange 9216000 9224192 615911 616438 := by
  apply makeRange (bytes:=1024) (mask:=bits1125) (tab:=tab1125) _ tabs1125 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9216000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1125
def bits1126 : ℕ := eval% primeBits 8192 9224192 sieveRows flagsBase
def tab1126 : ℕ := eval% bytePrefixes bits1126 0 1024
theorem raw1126 : primeBits 8192 9224192 sieveRows flagsBase=bits1126 := by decide +kernel
theorem tabs1126 : tab1126=bytePrefixes bits1126 0 1024 := by decide +kernel
def leaf1126 : CountRange 9224192 9232384 616438 616956 := by
  apply makeRange (bytes:=1024) (mask:=bits1126) (tab:=tab1126) _ tabs1126 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9224192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1126
def bits1127 : ℕ := eval% primeBits 8192 9232384 sieveRows flagsBase
def tab1127 : ℕ := eval% bytePrefixes bits1127 0 1024
theorem raw1127 : primeBits 8192 9232384 sieveRows flagsBase=bits1127 := by decide +kernel
theorem tabs1127 : tab1127=bytePrefixes bits1127 0 1024 := by decide +kernel
def leaf1127 : CountRange 9232384 9240576 616956 617464 := by
  apply makeRange (bytes:=1024) (mask:=bits1127) (tab:=tab1127) _ tabs1127 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9232384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1127
def bits1128 : ℕ := eval% primeBits 8192 9240576 sieveRows flagsBase
def tab1128 : ℕ := eval% bytePrefixes bits1128 0 1024
theorem raw1128 : primeBits 8192 9240576 sieveRows flagsBase=bits1128 := by decide +kernel
theorem tabs1128 : tab1128=bytePrefixes bits1128 0 1024 := by decide +kernel
def leaf1128 : CountRange 9240576 9248768 617464 617973 := by
  apply makeRange (bytes:=1024) (mask:=bits1128) (tab:=tab1128) _ tabs1128 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9240576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1128
def bits1129 : ℕ := eval% primeBits 8192 9248768 sieveRows flagsBase
def tab1129 : ℕ := eval% bytePrefixes bits1129 0 1024
theorem raw1129 : primeBits 8192 9248768 sieveRows flagsBase=bits1129 := by decide +kernel
theorem tabs1129 : tab1129=bytePrefixes bits1129 0 1024 := by decide +kernel
def leaf1129 : CountRange 9248768 9256960 617973 618492 := by
  apply makeRange (bytes:=1024) (mask:=bits1129) (tab:=tab1129) _ tabs1129 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9248768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1129
def bits1130 : ℕ := eval% primeBits 8192 9256960 sieveRows flagsBase
def tab1130 : ℕ := eval% bytePrefixes bits1130 0 1024
theorem raw1130 : primeBits 8192 9256960 sieveRows flagsBase=bits1130 := by decide +kernel
theorem tabs1130 : tab1130=bytePrefixes bits1130 0 1024 := by decide +kernel
def leaf1130 : CountRange 9256960 9265152 618492 618999 := by
  apply makeRange (bytes:=1024) (mask:=bits1130) (tab:=tab1130) _ tabs1130 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9256960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1130
def bits1131 : ℕ := eval% primeBits 8192 9265152 sieveRows flagsBase
def tab1131 : ℕ := eval% bytePrefixes bits1131 0 1024
theorem raw1131 : primeBits 8192 9265152 sieveRows flagsBase=bits1131 := by decide +kernel
theorem tabs1131 : tab1131=bytePrefixes bits1131 0 1024 := by decide +kernel
def leaf1131 : CountRange 9265152 9273344 618999 619511 := by
  apply makeRange (bytes:=1024) (mask:=bits1131) (tab:=tab1131) _ tabs1131 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9265152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1131
def bits1132 : ℕ := eval% primeBits 8192 9273344 sieveRows flagsBase
def tab1132 : ℕ := eval% bytePrefixes bits1132 0 1024
theorem raw1132 : primeBits 8192 9273344 sieveRows flagsBase=bits1132 := by decide +kernel
theorem tabs1132 : tab1132=bytePrefixes bits1132 0 1024 := by decide +kernel
def leaf1132 : CountRange 9273344 9281536 619511 620025 := by
  apply makeRange (bytes:=1024) (mask:=bits1132) (tab:=tab1132) _ tabs1132 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9273344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1132
def bits1133 : ℕ := eval% primeBits 8192 9281536 sieveRows flagsBase
def tab1133 : ℕ := eval% bytePrefixes bits1133 0 1024
theorem raw1133 : primeBits 8192 9281536 sieveRows flagsBase=bits1133 := by decide +kernel
theorem tabs1133 : tab1133=bytePrefixes bits1133 0 1024 := by decide +kernel
def leaf1133 : CountRange 9281536 9289728 620025 620525 := by
  apply makeRange (bytes:=1024) (mask:=bits1133) (tab:=tab1133) _ tabs1133 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9281536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1133
def bits1134 : ℕ := eval% primeBits 8192 9289728 sieveRows flagsBase
def tab1134 : ℕ := eval% bytePrefixes bits1134 0 1024
theorem raw1134 : primeBits 8192 9289728 sieveRows flagsBase=bits1134 := by decide +kernel
theorem tabs1134 : tab1134=bytePrefixes bits1134 0 1024 := by decide +kernel
def leaf1134 : CountRange 9289728 9297920 620525 621043 := by
  apply makeRange (bytes:=1024) (mask:=bits1134) (tab:=tab1134) _ tabs1134 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9289728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1134
def bits1135 : ℕ := eval% primeBits 8192 9297920 sieveRows flagsBase
def tab1135 : ℕ := eval% bytePrefixes bits1135 0 1024
theorem raw1135 : primeBits 8192 9297920 sieveRows flagsBase=bits1135 := by decide +kernel
theorem tabs1135 : tab1135=bytePrefixes bits1135 0 1024 := by decide +kernel
def leaf1135 : CountRange 9297920 9306112 621043 621559 := by
  apply makeRange (bytes:=1024) (mask:=bits1135) (tab:=tab1135) _ tabs1135 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9297920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1135
def bits1136 : ℕ := eval% primeBits 8192 9306112 sieveRows flagsBase
def tab1136 : ℕ := eval% bytePrefixes bits1136 0 1024
theorem raw1136 : primeBits 8192 9306112 sieveRows flagsBase=bits1136 := by decide +kernel
theorem tabs1136 : tab1136=bytePrefixes bits1136 0 1024 := by decide +kernel
def leaf1136 : CountRange 9306112 9314304 621559 622071 := by
  apply makeRange (bytes:=1024) (mask:=bits1136) (tab:=tab1136) _ tabs1136 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9306112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1136
def bits1137 : ℕ := eval% primeBits 8192 9314304 sieveRows flagsBase
def tab1137 : ℕ := eval% bytePrefixes bits1137 0 1024
theorem raw1137 : primeBits 8192 9314304 sieveRows flagsBase=bits1137 := by decide +kernel
theorem tabs1137 : tab1137=bytePrefixes bits1137 0 1024 := by decide +kernel
def leaf1137 : CountRange 9314304 9322496 622071 622560 := by
  apply makeRange (bytes:=1024) (mask:=bits1137) (tab:=tab1137) _ tabs1137 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9314304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1137
def bits1138 : ℕ := eval% primeBits 8192 9322496 sieveRows flagsBase
def tab1138 : ℕ := eval% bytePrefixes bits1138 0 1024
theorem raw1138 : primeBits 8192 9322496 sieveRows flagsBase=bits1138 := by decide +kernel
theorem tabs1138 : tab1138=bytePrefixes bits1138 0 1024 := by decide +kernel
def leaf1138 : CountRange 9322496 9330688 622560 623069 := by
  apply makeRange (bytes:=1024) (mask:=bits1138) (tab:=tab1138) _ tabs1138 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9322496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1138
def bits1139 : ℕ := eval% primeBits 8192 9330688 sieveRows flagsBase
def tab1139 : ℕ := eval% bytePrefixes bits1139 0 1024
theorem raw1139 : primeBits 8192 9330688 sieveRows flagsBase=bits1139 := by decide +kernel
theorem tabs1139 : tab1139=bytePrefixes bits1139 0 1024 := by decide +kernel
def leaf1139 : CountRange 9330688 9338880 623069 623600 := by
  apply makeRange (bytes:=1024) (mask:=bits1139) (tab:=tab1139) _ tabs1139 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9330688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1139
def bits1140 : ℕ := eval% primeBits 8192 9338880 sieveRows flagsBase
def tab1140 : ℕ := eval% bytePrefixes bits1140 0 1024
theorem raw1140 : primeBits 8192 9338880 sieveRows flagsBase=bits1140 := by decide +kernel
theorem tabs1140 : tab1140=bytePrefixes bits1140 0 1024 := by decide +kernel
def leaf1140 : CountRange 9338880 9347072 623600 624111 := by
  apply makeRange (bytes:=1024) (mask:=bits1140) (tab:=tab1140) _ tabs1140 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9338880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1140
def bits1141 : ℕ := eval% primeBits 8192 9347072 sieveRows flagsBase
def tab1141 : ℕ := eval% bytePrefixes bits1141 0 1024
theorem raw1141 : primeBits 8192 9347072 sieveRows flagsBase=bits1141 := by decide +kernel
theorem tabs1141 : tab1141=bytePrefixes bits1141 0 1024 := by decide +kernel
def leaf1141 : CountRange 9347072 9355264 624111 624624 := by
  apply makeRange (bytes:=1024) (mask:=bits1141) (tab:=tab1141) _ tabs1141 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9347072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1141
def bits1142 : ℕ := eval% primeBits 8192 9355264 sieveRows flagsBase
def tab1142 : ℕ := eval% bytePrefixes bits1142 0 1024
theorem raw1142 : primeBits 8192 9355264 sieveRows flagsBase=bits1142 := by decide +kernel
theorem tabs1142 : tab1142=bytePrefixes bits1142 0 1024 := by decide +kernel
def leaf1142 : CountRange 9355264 9363456 624624 625141 := by
  apply makeRange (bytes:=1024) (mask:=bits1142) (tab:=tab1142) _ tabs1142 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9355264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1142
def bits1143 : ℕ := eval% primeBits 8192 9363456 sieveRows flagsBase
def tab1143 : ℕ := eval% bytePrefixes bits1143 0 1024
theorem raw1143 : primeBits 8192 9363456 sieveRows flagsBase=bits1143 := by decide +kernel
theorem tabs1143 : tab1143=bytePrefixes bits1143 0 1024 := by decide +kernel
def leaf1143 : CountRange 9363456 9371648 625141 625656 := by
  apply makeRange (bytes:=1024) (mask:=bits1143) (tab:=tab1143) _ tabs1143 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9363456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1143
def bits1144 : ℕ := eval% primeBits 8192 9371648 sieveRows flagsBase
def tab1144 : ℕ := eval% bytePrefixes bits1144 0 1024
theorem raw1144 : primeBits 8192 9371648 sieveRows flagsBase=bits1144 := by decide +kernel
theorem tabs1144 : tab1144=bytePrefixes bits1144 0 1024 := by decide +kernel
def leaf1144 : CountRange 9371648 9379840 625656 626150 := by
  apply makeRange (bytes:=1024) (mask:=bits1144) (tab:=tab1144) _ tabs1144 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9371648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1144
def bits1145 : ℕ := eval% primeBits 8192 9379840 sieveRows flagsBase
def tab1145 : ℕ := eval% bytePrefixes bits1145 0 1024
theorem raw1145 : primeBits 8192 9379840 sieveRows flagsBase=bits1145 := by decide +kernel
theorem tabs1145 : tab1145=bytePrefixes bits1145 0 1024 := by decide +kernel
def leaf1145 : CountRange 9379840 9388032 626150 626659 := by
  apply makeRange (bytes:=1024) (mask:=bits1145) (tab:=tab1145) _ tabs1145 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9379840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1145
def bits1146 : ℕ := eval% primeBits 8192 9388032 sieveRows flagsBase
def tab1146 : ℕ := eval% bytePrefixes bits1146 0 1024
theorem raw1146 : primeBits 8192 9388032 sieveRows flagsBase=bits1146 := by decide +kernel
theorem tabs1146 : tab1146=bytePrefixes bits1146 0 1024 := by decide +kernel
def leaf1146 : CountRange 9388032 9396224 626659 627163 := by
  apply makeRange (bytes:=1024) (mask:=bits1146) (tab:=tab1146) _ tabs1146 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9388032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1146
def bits1147 : ℕ := eval% primeBits 8192 9396224 sieveRows flagsBase
def tab1147 : ℕ := eval% bytePrefixes bits1147 0 1024
theorem raw1147 : primeBits 8192 9396224 sieveRows flagsBase=bits1147 := by decide +kernel
theorem tabs1147 : tab1147=bytePrefixes bits1147 0 1024 := by decide +kernel
def leaf1147 : CountRange 9396224 9404416 627163 627670 := by
  apply makeRange (bytes:=1024) (mask:=bits1147) (tab:=tab1147) _ tabs1147 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9396224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1147
def bits1148 : ℕ := eval% primeBits 8192 9404416 sieveRows flagsBase
def tab1148 : ℕ := eval% bytePrefixes bits1148 0 1024
theorem raw1148 : primeBits 8192 9404416 sieveRows flagsBase=bits1148 := by decide +kernel
theorem tabs1148 : tab1148=bytePrefixes bits1148 0 1024 := by decide +kernel
def leaf1148 : CountRange 9404416 9412608 627670 628179 := by
  apply makeRange (bytes:=1024) (mask:=bits1148) (tab:=tab1148) _ tabs1148 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9404416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1148
def bits1149 : ℕ := eval% primeBits 8192 9412608 sieveRows flagsBase
def tab1149 : ℕ := eval% bytePrefixes bits1149 0 1024
theorem raw1149 : primeBits 8192 9412608 sieveRows flagsBase=bits1149 := by decide +kernel
theorem tabs1149 : tab1149=bytePrefixes bits1149 0 1024 := by decide +kernel
def leaf1149 : CountRange 9412608 9420800 628179 628688 := by
  apply makeRange (bytes:=1024) (mask:=bits1149) (tab:=tab1149) _ tabs1149 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9412608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1149
def bits1150 : ℕ := eval% primeBits 8192 9420800 sieveRows flagsBase
def tab1150 : ℕ := eval% bytePrefixes bits1150 0 1024
theorem raw1150 : primeBits 8192 9420800 sieveRows flagsBase=bits1150 := by decide +kernel
theorem tabs1150 : tab1150=bytePrefixes bits1150 0 1024 := by decide +kernel
def leaf1150 : CountRange 9420800 9428992 628688 629188 := by
  apply makeRange (bytes:=1024) (mask:=bits1150) (tab:=tab1150) _ tabs1150 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9420800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1150
def bits1151 : ℕ := eval% primeBits 8192 9428992 sieveRows flagsBase
def tab1151 : ℕ := eval% bytePrefixes bits1151 0 1024
theorem raw1151 : primeBits 8192 9428992 sieveRows flagsBase=bits1151 := by decide +kernel
theorem tabs1151 : tab1151=bytePrefixes bits1151 0 1024 := by decide +kernel
def leaf1151 : CountRange 9428992 9437184 629188 629686 := by
  apply makeRange (bytes:=1024) (mask:=bits1151) (tab:=tab1151) _ tabs1151 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9428992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1151
def group35 : CountRange 9175040 9437184 613334 629686 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1120 leaf1121) (joinRange leaf1122 leaf1123)) (joinRange (joinRange leaf1124 leaf1125) (joinRange leaf1126 leaf1127))) (joinRange (joinRange (joinRange leaf1128 leaf1129) (joinRange leaf1130 leaf1131)) (joinRange (joinRange leaf1132 leaf1133) (joinRange leaf1134 leaf1135)))) (joinRange (joinRange (joinRange (joinRange leaf1136 leaf1137) (joinRange leaf1138 leaf1139)) (joinRange (joinRange leaf1140 leaf1141) (joinRange leaf1142 leaf1143))) (joinRange (joinRange (joinRange leaf1144 leaf1145) (joinRange leaf1146 leaf1147)) (joinRange (joinRange leaf1148 leaf1149) (joinRange leaf1150 leaf1151)))))
end FiroozCount.R11
