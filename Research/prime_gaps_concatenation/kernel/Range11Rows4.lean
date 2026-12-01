import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits128 : ℕ := eval% primeBits 8192 1048576 sieveRows flagsBase
def tab128 : ℕ := eval% bytePrefixes bits128 0 1024
theorem raw128 : primeBits 8192 1048576 sieveRows flagsBase=bits128 := by decide +kernel
theorem tabs128 : tab128=bytePrefixes bits128 0 1024 := by decide +kernel
def leaf128 : CountRange 1048576 1056768 82025 82604 := by
  apply makeRange (bytes:=1024) (mask:=bits128) (tab:=tab128) _ tabs128 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1048576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw128
def bits129 : ℕ := eval% primeBits 8192 1056768 sieveRows flagsBase
def tab129 : ℕ := eval% bytePrefixes bits129 0 1024
theorem raw129 : primeBits 8192 1056768 sieveRows flagsBase=bits129 := by decide +kernel
theorem tabs129 : tab129=bytePrefixes bits129 0 1024 := by decide +kernel
def leaf129 : CountRange 1056768 1064960 82604 83184 := by
  apply makeRange (bytes:=1024) (mask:=bits129) (tab:=tab129) _ tabs129 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1056768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw129
def bits130 : ℕ := eval% primeBits 8192 1064960 sieveRows flagsBase
def tab130 : ℕ := eval% bytePrefixes bits130 0 1024
theorem raw130 : primeBits 8192 1064960 sieveRows flagsBase=bits130 := by decide +kernel
theorem tabs130 : tab130=bytePrefixes bits130 0 1024 := by decide +kernel
def leaf130 : CountRange 1064960 1073152 83184 83772 := by
  apply makeRange (bytes:=1024) (mask:=bits130) (tab:=tab130) _ tabs130 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1064960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw130
def bits131 : ℕ := eval% primeBits 8192 1073152 sieveRows flagsBase
def tab131 : ℕ := eval% bytePrefixes bits131 0 1024
theorem raw131 : primeBits 8192 1073152 sieveRows flagsBase=bits131 := by decide +kernel
theorem tabs131 : tab131=bytePrefixes bits131 0 1024 := by decide +kernel
def leaf131 : CountRange 1073152 1081344 83772 84379 := by
  apply makeRange (bytes:=1024) (mask:=bits131) (tab:=tab131) _ tabs131 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1073152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw131
def bits132 : ℕ := eval% primeBits 8192 1081344 sieveRows flagsBase
def tab132 : ℕ := eval% bytePrefixes bits132 0 1024
theorem raw132 : primeBits 8192 1081344 sieveRows flagsBase=bits132 := by decide +kernel
theorem tabs132 : tab132=bytePrefixes bits132 0 1024 := by decide +kernel
def leaf132 : CountRange 1081344 1089536 84379 84953 := by
  apply makeRange (bytes:=1024) (mask:=bits132) (tab:=tab132) _ tabs132 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1081344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw132
def bits133 : ℕ := eval% primeBits 8192 1089536 sieveRows flagsBase
def tab133 : ℕ := eval% bytePrefixes bits133 0 1024
theorem raw133 : primeBits 8192 1089536 sieveRows flagsBase=bits133 := by decide +kernel
theorem tabs133 : tab133=bytePrefixes bits133 0 1024 := by decide +kernel
def leaf133 : CountRange 1089536 1097728 84953 85557 := by
  apply makeRange (bytes:=1024) (mask:=bits133) (tab:=tab133) _ tabs133 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1089536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw133
def bits134 : ℕ := eval% primeBits 8192 1097728 sieveRows flagsBase
def tab134 : ℕ := eval% bytePrefixes bits134 0 1024
theorem raw134 : primeBits 8192 1097728 sieveRows flagsBase=bits134 := by decide +kernel
theorem tabs134 : tab134=bytePrefixes bits134 0 1024 := by decide +kernel
def leaf134 : CountRange 1097728 1105920 85557 86152 := by
  apply makeRange (bytes:=1024) (mask:=bits134) (tab:=tab134) _ tabs134 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1097728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw134
def bits135 : ℕ := eval% primeBits 8192 1105920 sieveRows flagsBase
def tab135 : ℕ := eval% bytePrefixes bits135 0 1024
theorem raw135 : primeBits 8192 1105920 sieveRows flagsBase=bits135 := by decide +kernel
theorem tabs135 : tab135=bytePrefixes bits135 0 1024 := by decide +kernel
def leaf135 : CountRange 1105920 1114112 86152 86756 := by
  apply makeRange (bytes:=1024) (mask:=bits135) (tab:=tab135) _ tabs135 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1105920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw135
def bits136 : ℕ := eval% primeBits 8192 1114112 sieveRows flagsBase
def tab136 : ℕ := eval% bytePrefixes bits136 0 1024
theorem raw136 : primeBits 8192 1114112 sieveRows flagsBase=bits136 := by decide +kernel
theorem tabs136 : tab136=bytePrefixes bits136 0 1024 := by decide +kernel
def leaf136 : CountRange 1114112 1122304 86756 87337 := by
  apply makeRange (bytes:=1024) (mask:=bits136) (tab:=tab136) _ tabs136 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1114112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw136
def bits137 : ℕ := eval% primeBits 8192 1122304 sieveRows flagsBase
def tab137 : ℕ := eval% bytePrefixes bits137 0 1024
theorem raw137 : primeBits 8192 1122304 sieveRows flagsBase=bits137 := by decide +kernel
theorem tabs137 : tab137=bytePrefixes bits137 0 1024 := by decide +kernel
def leaf137 : CountRange 1122304 1130496 87337 87917 := by
  apply makeRange (bytes:=1024) (mask:=bits137) (tab:=tab137) _ tabs137 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1122304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw137
def bits138 : ℕ := eval% primeBits 8192 1130496 sieveRows flagsBase
def tab138 : ℕ := eval% bytePrefixes bits138 0 1024
theorem raw138 : primeBits 8192 1130496 sieveRows flagsBase=bits138 := by decide +kernel
theorem tabs138 : tab138=bytePrefixes bits138 0 1024 := by decide +kernel
def leaf138 : CountRange 1130496 1138688 87917 88507 := by
  apply makeRange (bytes:=1024) (mask:=bits138) (tab:=tab138) _ tabs138 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1130496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw138
def bits139 : ℕ := eval% primeBits 8192 1138688 sieveRows flagsBase
def tab139 : ℕ := eval% bytePrefixes bits139 0 1024
theorem raw139 : primeBits 8192 1138688 sieveRows flagsBase=bits139 := by decide +kernel
theorem tabs139 : tab139=bytePrefixes bits139 0 1024 := by decide +kernel
def leaf139 : CountRange 1138688 1146880 88507 89082 := by
  apply makeRange (bytes:=1024) (mask:=bits139) (tab:=tab139) _ tabs139 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1138688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw139
def bits140 : ℕ := eval% primeBits 8192 1146880 sieveRows flagsBase
def tab140 : ℕ := eval% bytePrefixes bits140 0 1024
theorem raw140 : primeBits 8192 1146880 sieveRows flagsBase=bits140 := by decide +kernel
theorem tabs140 : tab140=bytePrefixes bits140 0 1024 := by decide +kernel
def leaf140 : CountRange 1146880 1155072 89082 89667 := by
  apply makeRange (bytes:=1024) (mask:=bits140) (tab:=tab140) _ tabs140 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1146880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw140
def bits141 : ℕ := eval% primeBits 8192 1155072 sieveRows flagsBase
def tab141 : ℕ := eval% bytePrefixes bits141 0 1024
theorem raw141 : primeBits 8192 1155072 sieveRows flagsBase=bits141 := by decide +kernel
theorem tabs141 : tab141=bytePrefixes bits141 0 1024 := by decide +kernel
def leaf141 : CountRange 1155072 1163264 89667 90288 := by
  apply makeRange (bytes:=1024) (mask:=bits141) (tab:=tab141) _ tabs141 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1155072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw141
def bits142 : ℕ := eval% primeBits 8192 1163264 sieveRows flagsBase
def tab142 : ℕ := eval% bytePrefixes bits142 0 1024
theorem raw142 : primeBits 8192 1163264 sieveRows flagsBase=bits142 := by decide +kernel
theorem tabs142 : tab142=bytePrefixes bits142 0 1024 := by decide +kernel
def leaf142 : CountRange 1163264 1171456 90288 90871 := by
  apply makeRange (bytes:=1024) (mask:=bits142) (tab:=tab142) _ tabs142 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1163264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw142
def bits143 : ℕ := eval% primeBits 8192 1171456 sieveRows flagsBase
def tab143 : ℕ := eval% bytePrefixes bits143 0 1024
theorem raw143 : primeBits 8192 1171456 sieveRows flagsBase=bits143 := by decide +kernel
theorem tabs143 : tab143=bytePrefixes bits143 0 1024 := by decide +kernel
def leaf143 : CountRange 1171456 1179648 90871 91465 := by
  apply makeRange (bytes:=1024) (mask:=bits143) (tab:=tab143) _ tabs143 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1171456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw143
def bits144 : ℕ := eval% primeBits 8192 1179648 sieveRows flagsBase
def tab144 : ℕ := eval% bytePrefixes bits144 0 1024
theorem raw144 : primeBits 8192 1179648 sieveRows flagsBase=bits144 := by decide +kernel
theorem tabs144 : tab144=bytePrefixes bits144 0 1024 := by decide +kernel
def leaf144 : CountRange 1179648 1187840 91465 92066 := by
  apply makeRange (bytes:=1024) (mask:=bits144) (tab:=tab144) _ tabs144 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1179648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw144
def bits145 : ℕ := eval% primeBits 8192 1187840 sieveRows flagsBase
def tab145 : ℕ := eval% bytePrefixes bits145 0 1024
theorem raw145 : primeBits 8192 1187840 sieveRows flagsBase=bits145 := by decide +kernel
theorem tabs145 : tab145=bytePrefixes bits145 0 1024 := by decide +kernel
def leaf145 : CountRange 1187840 1196032 92066 92654 := by
  apply makeRange (bytes:=1024) (mask:=bits145) (tab:=tab145) _ tabs145 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1187840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw145
def bits146 : ℕ := eval% primeBits 8192 1196032 sieveRows flagsBase
def tab146 : ℕ := eval% bytePrefixes bits146 0 1024
theorem raw146 : primeBits 8192 1196032 sieveRows flagsBase=bits146 := by decide +kernel
theorem tabs146 : tab146=bytePrefixes bits146 0 1024 := by decide +kernel
def leaf146 : CountRange 1196032 1204224 92654 93230 := by
  apply makeRange (bytes:=1024) (mask:=bits146) (tab:=tab146) _ tabs146 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1196032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw146
def bits147 : ℕ := eval% primeBits 8192 1204224 sieveRows flagsBase
def tab147 : ℕ := eval% bytePrefixes bits147 0 1024
theorem raw147 : primeBits 8192 1204224 sieveRows flagsBase=bits147 := by decide +kernel
theorem tabs147 : tab147=bytePrefixes bits147 0 1024 := by decide +kernel
def leaf147 : CountRange 1204224 1212416 93230 93794 := by
  apply makeRange (bytes:=1024) (mask:=bits147) (tab:=tab147) _ tabs147 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1204224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw147
def bits148 : ℕ := eval% primeBits 8192 1212416 sieveRows flagsBase
def tab148 : ℕ := eval% bytePrefixes bits148 0 1024
theorem raw148 : primeBits 8192 1212416 sieveRows flagsBase=bits148 := by decide +kernel
theorem tabs148 : tab148=bytePrefixes bits148 0 1024 := by decide +kernel
def leaf148 : CountRange 1212416 1220608 93794 94388 := by
  apply makeRange (bytes:=1024) (mask:=bits148) (tab:=tab148) _ tabs148 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1212416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw148
def bits149 : ℕ := eval% primeBits 8192 1220608 sieveRows flagsBase
def tab149 : ℕ := eval% bytePrefixes bits149 0 1024
theorem raw149 : primeBits 8192 1220608 sieveRows flagsBase=bits149 := by decide +kernel
theorem tabs149 : tab149=bytePrefixes bits149 0 1024 := by decide +kernel
def leaf149 : CountRange 1220608 1228800 94388 94964 := by
  apply makeRange (bytes:=1024) (mask:=bits149) (tab:=tab149) _ tabs149 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1220608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw149
def bits150 : ℕ := eval% primeBits 8192 1228800 sieveRows flagsBase
def tab150 : ℕ := eval% bytePrefixes bits150 0 1024
theorem raw150 : primeBits 8192 1228800 sieveRows flagsBase=bits150 := by decide +kernel
theorem tabs150 : tab150=bytePrefixes bits150 0 1024 := by decide +kernel
def leaf150 : CountRange 1228800 1236992 94964 95521 := by
  apply makeRange (bytes:=1024) (mask:=bits150) (tab:=tab150) _ tabs150 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1228800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw150
def bits151 : ℕ := eval% primeBits 8192 1236992 sieveRows flagsBase
def tab151 : ℕ := eval% bytePrefixes bits151 0 1024
theorem raw151 : primeBits 8192 1236992 sieveRows flagsBase=bits151 := by decide +kernel
theorem tabs151 : tab151=bytePrefixes bits151 0 1024 := by decide +kernel
def leaf151 : CountRange 1236992 1245184 95521 96113 := by
  apply makeRange (bytes:=1024) (mask:=bits151) (tab:=tab151) _ tabs151 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1236992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw151
def bits152 : ℕ := eval% primeBits 8192 1245184 sieveRows flagsBase
def tab152 : ℕ := eval% bytePrefixes bits152 0 1024
theorem raw152 : primeBits 8192 1245184 sieveRows flagsBase=bits152 := by decide +kernel
theorem tabs152 : tab152=bytePrefixes bits152 0 1024 := by decide +kernel
def leaf152 : CountRange 1245184 1253376 96113 96693 := by
  apply makeRange (bytes:=1024) (mask:=bits152) (tab:=tab152) _ tabs152 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1245184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw152
def bits153 : ℕ := eval% primeBits 8192 1253376 sieveRows flagsBase
def tab153 : ℕ := eval% bytePrefixes bits153 0 1024
theorem raw153 : primeBits 8192 1253376 sieveRows flagsBase=bits153 := by decide +kernel
theorem tabs153 : tab153=bytePrefixes bits153 0 1024 := by decide +kernel
def leaf153 : CountRange 1253376 1261568 96693 97291 := by
  apply makeRange (bytes:=1024) (mask:=bits153) (tab:=tab153) _ tabs153 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1253376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw153
def bits154 : ℕ := eval% primeBits 8192 1261568 sieveRows flagsBase
def tab154 : ℕ := eval% bytePrefixes bits154 0 1024
theorem raw154 : primeBits 8192 1261568 sieveRows flagsBase=bits154 := by decide +kernel
theorem tabs154 : tab154=bytePrefixes bits154 0 1024 := by decide +kernel
def leaf154 : CountRange 1261568 1269760 97291 97887 := by
  apply makeRange (bytes:=1024) (mask:=bits154) (tab:=tab154) _ tabs154 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1261568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw154
def bits155 : ℕ := eval% primeBits 8192 1269760 sieveRows flagsBase
def tab155 : ℕ := eval% bytePrefixes bits155 0 1024
theorem raw155 : primeBits 8192 1269760 sieveRows flagsBase=bits155 := by decide +kernel
theorem tabs155 : tab155=bytePrefixes bits155 0 1024 := by decide +kernel
def leaf155 : CountRange 1269760 1277952 97887 98460 := by
  apply makeRange (bytes:=1024) (mask:=bits155) (tab:=tab155) _ tabs155 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1269760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw155
def bits156 : ℕ := eval% primeBits 8192 1277952 sieveRows flagsBase
def tab156 : ℕ := eval% bytePrefixes bits156 0 1024
theorem raw156 : primeBits 8192 1277952 sieveRows flagsBase=bits156 := by decide +kernel
theorem tabs156 : tab156=bytePrefixes bits156 0 1024 := by decide +kernel
def leaf156 : CountRange 1277952 1286144 98460 99045 := by
  apply makeRange (bytes:=1024) (mask:=bits156) (tab:=tab156) _ tabs156 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1277952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw156
def bits157 : ℕ := eval% primeBits 8192 1286144 sieveRows flagsBase
def tab157 : ℕ := eval% bytePrefixes bits157 0 1024
theorem raw157 : primeBits 8192 1286144 sieveRows flagsBase=bits157 := by decide +kernel
theorem tabs157 : tab157=bytePrefixes bits157 0 1024 := by decide +kernel
def leaf157 : CountRange 1286144 1294336 99045 99627 := by
  apply makeRange (bytes:=1024) (mask:=bits157) (tab:=tab157) _ tabs157 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1286144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw157
def bits158 : ℕ := eval% primeBits 8192 1294336 sieveRows flagsBase
def tab158 : ℕ := eval% bytePrefixes bits158 0 1024
theorem raw158 : primeBits 8192 1294336 sieveRows flagsBase=bits158 := by decide +kernel
theorem tabs158 : tab158=bytePrefixes bits158 0 1024 := by decide +kernel
def leaf158 : CountRange 1294336 1302528 99627 100205 := by
  apply makeRange (bytes:=1024) (mask:=bits158) (tab:=tab158) _ tabs158 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1294336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw158
def bits159 : ℕ := eval% primeBits 8192 1302528 sieveRows flagsBase
def tab159 : ℕ := eval% bytePrefixes bits159 0 1024
theorem raw159 : primeBits 8192 1302528 sieveRows flagsBase=bits159 := by decide +kernel
theorem tabs159 : tab159=bytePrefixes bits159 0 1024 := by decide +kernel
def leaf159 : CountRange 1302528 1310720 100205 100786 := by
  apply makeRange (bytes:=1024) (mask:=bits159) (tab:=tab159) _ tabs159 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1302528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw159
def group4 : CountRange 1048576 1310720 82025 100786 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf128 leaf129) (joinRange leaf130 leaf131)) (joinRange (joinRange leaf132 leaf133) (joinRange leaf134 leaf135))) (joinRange (joinRange (joinRange leaf136 leaf137) (joinRange leaf138 leaf139)) (joinRange (joinRange leaf140 leaf141) (joinRange leaf142 leaf143)))) (joinRange (joinRange (joinRange (joinRange leaf144 leaf145) (joinRange leaf146 leaf147)) (joinRange (joinRange leaf148 leaf149) (joinRange leaf150 leaf151))) (joinRange (joinRange (joinRange leaf152 leaf153) (joinRange leaf154 leaf155)) (joinRange (joinRange leaf156 leaf157) (joinRange leaf158 leaf159)))))
end FiroozCount.R11
