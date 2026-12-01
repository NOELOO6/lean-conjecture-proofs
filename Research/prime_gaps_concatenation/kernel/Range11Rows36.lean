import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1152 : ℕ := eval% primeBits 8192 9437184 sieveRows flagsBase
def tab1152 : ℕ := eval% bytePrefixes bits1152 0 1024
theorem raw1152 : primeBits 8192 9437184 sieveRows flagsBase=bits1152 := by decide +kernel
theorem tabs1152 : tab1152=bytePrefixes bits1152 0 1024 := by decide +kernel
def leaf1152 : CountRange 9437184 9445376 629686 630195 := by
  apply makeRange (bytes:=1024) (mask:=bits1152) (tab:=tab1152) _ tabs1152 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9437184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1152
def bits1153 : ℕ := eval% primeBits 8192 9445376 sieveRows flagsBase
def tab1153 : ℕ := eval% bytePrefixes bits1153 0 1024
theorem raw1153 : primeBits 8192 9445376 sieveRows flagsBase=bits1153 := by decide +kernel
theorem tabs1153 : tab1153=bytePrefixes bits1153 0 1024 := by decide +kernel
def leaf1153 : CountRange 9445376 9453568 630195 630704 := by
  apply makeRange (bytes:=1024) (mask:=bits1153) (tab:=tab1153) _ tabs1153 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9445376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1153
def bits1154 : ℕ := eval% primeBits 8192 9453568 sieveRows flagsBase
def tab1154 : ℕ := eval% bytePrefixes bits1154 0 1024
theorem raw1154 : primeBits 8192 9453568 sieveRows flagsBase=bits1154 := by decide +kernel
theorem tabs1154 : tab1154=bytePrefixes bits1154 0 1024 := by decide +kernel
def leaf1154 : CountRange 9453568 9461760 630704 631204 := by
  apply makeRange (bytes:=1024) (mask:=bits1154) (tab:=tab1154) _ tabs1154 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9453568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1154
def bits1155 : ℕ := eval% primeBits 8192 9461760 sieveRows flagsBase
def tab1155 : ℕ := eval% bytePrefixes bits1155 0 1024
theorem raw1155 : primeBits 8192 9461760 sieveRows flagsBase=bits1155 := by decide +kernel
theorem tabs1155 : tab1155=bytePrefixes bits1155 0 1024 := by decide +kernel
def leaf1155 : CountRange 9461760 9469952 631204 631720 := by
  apply makeRange (bytes:=1024) (mask:=bits1155) (tab:=tab1155) _ tabs1155 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9461760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1155
def bits1156 : ℕ := eval% primeBits 8192 9469952 sieveRows flagsBase
def tab1156 : ℕ := eval% bytePrefixes bits1156 0 1024
theorem raw1156 : primeBits 8192 9469952 sieveRows flagsBase=bits1156 := by decide +kernel
theorem tabs1156 : tab1156=bytePrefixes bits1156 0 1024 := by decide +kernel
def leaf1156 : CountRange 9469952 9478144 631720 632226 := by
  apply makeRange (bytes:=1024) (mask:=bits1156) (tab:=tab1156) _ tabs1156 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9469952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1156
def bits1157 : ℕ := eval% primeBits 8192 9478144 sieveRows flagsBase
def tab1157 : ℕ := eval% bytePrefixes bits1157 0 1024
theorem raw1157 : primeBits 8192 9478144 sieveRows flagsBase=bits1157 := by decide +kernel
theorem tabs1157 : tab1157=bytePrefixes bits1157 0 1024 := by decide +kernel
def leaf1157 : CountRange 9478144 9486336 632226 632732 := by
  apply makeRange (bytes:=1024) (mask:=bits1157) (tab:=tab1157) _ tabs1157 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9478144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1157
def bits1158 : ℕ := eval% primeBits 8192 9486336 sieveRows flagsBase
def tab1158 : ℕ := eval% bytePrefixes bits1158 0 1024
theorem raw1158 : primeBits 8192 9486336 sieveRows flagsBase=bits1158 := by decide +kernel
theorem tabs1158 : tab1158=bytePrefixes bits1158 0 1024 := by decide +kernel
def leaf1158 : CountRange 9486336 9494528 632732 633244 := by
  apply makeRange (bytes:=1024) (mask:=bits1158) (tab:=tab1158) _ tabs1158 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9486336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1158
def bits1159 : ℕ := eval% primeBits 8192 9494528 sieveRows flagsBase
def tab1159 : ℕ := eval% bytePrefixes bits1159 0 1024
theorem raw1159 : primeBits 8192 9494528 sieveRows flagsBase=bits1159 := by decide +kernel
theorem tabs1159 : tab1159=bytePrefixes bits1159 0 1024 := by decide +kernel
def leaf1159 : CountRange 9494528 9502720 633244 633754 := by
  apply makeRange (bytes:=1024) (mask:=bits1159) (tab:=tab1159) _ tabs1159 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9494528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1159
def bits1160 : ℕ := eval% primeBits 8192 9502720 sieveRows flagsBase
def tab1160 : ℕ := eval% bytePrefixes bits1160 0 1024
theorem raw1160 : primeBits 8192 9502720 sieveRows flagsBase=bits1160 := by decide +kernel
theorem tabs1160 : tab1160=bytePrefixes bits1160 0 1024 := by decide +kernel
def leaf1160 : CountRange 9502720 9510912 633754 634281 := by
  apply makeRange (bytes:=1024) (mask:=bits1160) (tab:=tab1160) _ tabs1160 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9502720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1160
def bits1161 : ℕ := eval% primeBits 8192 9510912 sieveRows flagsBase
def tab1161 : ℕ := eval% bytePrefixes bits1161 0 1024
theorem raw1161 : primeBits 8192 9510912 sieveRows flagsBase=bits1161 := by decide +kernel
theorem tabs1161 : tab1161=bytePrefixes bits1161 0 1024 := by decide +kernel
def leaf1161 : CountRange 9510912 9519104 634281 634771 := by
  apply makeRange (bytes:=1024) (mask:=bits1161) (tab:=tab1161) _ tabs1161 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9510912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1161
def bits1162 : ℕ := eval% primeBits 8192 9519104 sieveRows flagsBase
def tab1162 : ℕ := eval% bytePrefixes bits1162 0 1024
theorem raw1162 : primeBits 8192 9519104 sieveRows flagsBase=bits1162 := by decide +kernel
theorem tabs1162 : tab1162=bytePrefixes bits1162 0 1024 := by decide +kernel
def leaf1162 : CountRange 9519104 9527296 634771 635290 := by
  apply makeRange (bytes:=1024) (mask:=bits1162) (tab:=tab1162) _ tabs1162 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9519104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1162
def bits1163 : ℕ := eval% primeBits 8192 9527296 sieveRows flagsBase
def tab1163 : ℕ := eval% bytePrefixes bits1163 0 1024
theorem raw1163 : primeBits 8192 9527296 sieveRows flagsBase=bits1163 := by decide +kernel
theorem tabs1163 : tab1163=bytePrefixes bits1163 0 1024 := by decide +kernel
def leaf1163 : CountRange 9527296 9535488 635290 635804 := by
  apply makeRange (bytes:=1024) (mask:=bits1163) (tab:=tab1163) _ tabs1163 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9527296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1163
def bits1164 : ℕ := eval% primeBits 8192 9535488 sieveRows flagsBase
def tab1164 : ℕ := eval% bytePrefixes bits1164 0 1024
theorem raw1164 : primeBits 8192 9535488 sieveRows flagsBase=bits1164 := by decide +kernel
theorem tabs1164 : tab1164=bytePrefixes bits1164 0 1024 := by decide +kernel
def leaf1164 : CountRange 9535488 9543680 635804 636305 := by
  apply makeRange (bytes:=1024) (mask:=bits1164) (tab:=tab1164) _ tabs1164 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9535488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1164
def bits1165 : ℕ := eval% primeBits 8192 9543680 sieveRows flagsBase
def tab1165 : ℕ := eval% bytePrefixes bits1165 0 1024
theorem raw1165 : primeBits 8192 9543680 sieveRows flagsBase=bits1165 := by decide +kernel
theorem tabs1165 : tab1165=bytePrefixes bits1165 0 1024 := by decide +kernel
def leaf1165 : CountRange 9543680 9551872 636305 636804 := by
  apply makeRange (bytes:=1024) (mask:=bits1165) (tab:=tab1165) _ tabs1165 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9543680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1165
def bits1166 : ℕ := eval% primeBits 8192 9551872 sieveRows flagsBase
def tab1166 : ℕ := eval% bytePrefixes bits1166 0 1024
theorem raw1166 : primeBits 8192 9551872 sieveRows flagsBase=bits1166 := by decide +kernel
theorem tabs1166 : tab1166=bytePrefixes bits1166 0 1024 := by decide +kernel
def leaf1166 : CountRange 9551872 9560064 636804 637338 := by
  apply makeRange (bytes:=1024) (mask:=bits1166) (tab:=tab1166) _ tabs1166 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9551872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1166
def bits1167 : ℕ := eval% primeBits 8192 9560064 sieveRows flagsBase
def tab1167 : ℕ := eval% bytePrefixes bits1167 0 1024
theorem raw1167 : primeBits 8192 9560064 sieveRows flagsBase=bits1167 := by decide +kernel
theorem tabs1167 : tab1167=bytePrefixes bits1167 0 1024 := by decide +kernel
def leaf1167 : CountRange 9560064 9568256 637338 637820 := by
  apply makeRange (bytes:=1024) (mask:=bits1167) (tab:=tab1167) _ tabs1167 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9560064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1167
def bits1168 : ℕ := eval% primeBits 8192 9568256 sieveRows flagsBase
def tab1168 : ℕ := eval% bytePrefixes bits1168 0 1024
theorem raw1168 : primeBits 8192 9568256 sieveRows flagsBase=bits1168 := by decide +kernel
theorem tabs1168 : tab1168=bytePrefixes bits1168 0 1024 := by decide +kernel
def leaf1168 : CountRange 9568256 9576448 637820 638345 := by
  apply makeRange (bytes:=1024) (mask:=bits1168) (tab:=tab1168) _ tabs1168 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9568256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1168
def bits1169 : ℕ := eval% primeBits 8192 9576448 sieveRows flagsBase
def tab1169 : ℕ := eval% bytePrefixes bits1169 0 1024
theorem raw1169 : primeBits 8192 9576448 sieveRows flagsBase=bits1169 := by decide +kernel
theorem tabs1169 : tab1169=bytePrefixes bits1169 0 1024 := by decide +kernel
def leaf1169 : CountRange 9576448 9584640 638345 638886 := by
  apply makeRange (bytes:=1024) (mask:=bits1169) (tab:=tab1169) _ tabs1169 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9576448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1169
def bits1170 : ℕ := eval% primeBits 8192 9584640 sieveRows flagsBase
def tab1170 : ℕ := eval% bytePrefixes bits1170 0 1024
theorem raw1170 : primeBits 8192 9584640 sieveRows flagsBase=bits1170 := by decide +kernel
theorem tabs1170 : tab1170=bytePrefixes bits1170 0 1024 := by decide +kernel
def leaf1170 : CountRange 9584640 9592832 638886 639414 := by
  apply makeRange (bytes:=1024) (mask:=bits1170) (tab:=tab1170) _ tabs1170 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9584640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1170
def bits1171 : ℕ := eval% primeBits 8192 9592832 sieveRows flagsBase
def tab1171 : ℕ := eval% bytePrefixes bits1171 0 1024
theorem raw1171 : primeBits 8192 9592832 sieveRows flagsBase=bits1171 := by decide +kernel
theorem tabs1171 : tab1171=bytePrefixes bits1171 0 1024 := by decide +kernel
def leaf1171 : CountRange 9592832 9601024 639414 639915 := by
  apply makeRange (bytes:=1024) (mask:=bits1171) (tab:=tab1171) _ tabs1171 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9592832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1171
def bits1172 : ℕ := eval% primeBits 8192 9601024 sieveRows flagsBase
def tab1172 : ℕ := eval% bytePrefixes bits1172 0 1024
theorem raw1172 : primeBits 8192 9601024 sieveRows flagsBase=bits1172 := by decide +kernel
theorem tabs1172 : tab1172=bytePrefixes bits1172 0 1024 := by decide +kernel
def leaf1172 : CountRange 9601024 9609216 639915 640410 := by
  apply makeRange (bytes:=1024) (mask:=bits1172) (tab:=tab1172) _ tabs1172 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9601024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1172
def bits1173 : ℕ := eval% primeBits 8192 9609216 sieveRows flagsBase
def tab1173 : ℕ := eval% bytePrefixes bits1173 0 1024
theorem raw1173 : primeBits 8192 9609216 sieveRows flagsBase=bits1173 := by decide +kernel
theorem tabs1173 : tab1173=bytePrefixes bits1173 0 1024 := by decide +kernel
def leaf1173 : CountRange 9609216 9617408 640410 640927 := by
  apply makeRange (bytes:=1024) (mask:=bits1173) (tab:=tab1173) _ tabs1173 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9609216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1173
def bits1174 : ℕ := eval% primeBits 8192 9617408 sieveRows flagsBase
def tab1174 : ℕ := eval% bytePrefixes bits1174 0 1024
theorem raw1174 : primeBits 8192 9617408 sieveRows flagsBase=bits1174 := by decide +kernel
theorem tabs1174 : tab1174=bytePrefixes bits1174 0 1024 := by decide +kernel
def leaf1174 : CountRange 9617408 9625600 640927 641431 := by
  apply makeRange (bytes:=1024) (mask:=bits1174) (tab:=tab1174) _ tabs1174 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9617408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1174
def bits1175 : ℕ := eval% primeBits 8192 9625600 sieveRows flagsBase
def tab1175 : ℕ := eval% bytePrefixes bits1175 0 1024
theorem raw1175 : primeBits 8192 9625600 sieveRows flagsBase=bits1175 := by decide +kernel
theorem tabs1175 : tab1175=bytePrefixes bits1175 0 1024 := by decide +kernel
def leaf1175 : CountRange 9625600 9633792 641431 641939 := by
  apply makeRange (bytes:=1024) (mask:=bits1175) (tab:=tab1175) _ tabs1175 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9625600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1175
def bits1176 : ℕ := eval% primeBits 8192 9633792 sieveRows flagsBase
def tab1176 : ℕ := eval% bytePrefixes bits1176 0 1024
theorem raw1176 : primeBits 8192 9633792 sieveRows flagsBase=bits1176 := by decide +kernel
theorem tabs1176 : tab1176=bytePrefixes bits1176 0 1024 := by decide +kernel
def leaf1176 : CountRange 9633792 9641984 641939 642438 := by
  apply makeRange (bytes:=1024) (mask:=bits1176) (tab:=tab1176) _ tabs1176 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9633792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1176
def bits1177 : ℕ := eval% primeBits 8192 9641984 sieveRows flagsBase
def tab1177 : ℕ := eval% bytePrefixes bits1177 0 1024
theorem raw1177 : primeBits 8192 9641984 sieveRows flagsBase=bits1177 := by decide +kernel
theorem tabs1177 : tab1177=bytePrefixes bits1177 0 1024 := by decide +kernel
def leaf1177 : CountRange 9641984 9650176 642438 642973 := by
  apply makeRange (bytes:=1024) (mask:=bits1177) (tab:=tab1177) _ tabs1177 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9641984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1177
def bits1178 : ℕ := eval% primeBits 8192 9650176 sieveRows flagsBase
def tab1178 : ℕ := eval% bytePrefixes bits1178 0 1024
theorem raw1178 : primeBits 8192 9650176 sieveRows flagsBase=bits1178 := by decide +kernel
theorem tabs1178 : tab1178=bytePrefixes bits1178 0 1024 := by decide +kernel
def leaf1178 : CountRange 9650176 9658368 642973 643478 := by
  apply makeRange (bytes:=1024) (mask:=bits1178) (tab:=tab1178) _ tabs1178 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9650176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1178
def bits1179 : ℕ := eval% primeBits 8192 9658368 sieveRows flagsBase
def tab1179 : ℕ := eval% bytePrefixes bits1179 0 1024
theorem raw1179 : primeBits 8192 9658368 sieveRows flagsBase=bits1179 := by decide +kernel
theorem tabs1179 : tab1179=bytePrefixes bits1179 0 1024 := by decide +kernel
def leaf1179 : CountRange 9658368 9666560 643478 643991 := by
  apply makeRange (bytes:=1024) (mask:=bits1179) (tab:=tab1179) _ tabs1179 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9658368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1179
def bits1180 : ℕ := eval% primeBits 8192 9666560 sieveRows flagsBase
def tab1180 : ℕ := eval% bytePrefixes bits1180 0 1024
theorem raw1180 : primeBits 8192 9666560 sieveRows flagsBase=bits1180 := by decide +kernel
theorem tabs1180 : tab1180=bytePrefixes bits1180 0 1024 := by decide +kernel
def leaf1180 : CountRange 9666560 9674752 643991 644510 := by
  apply makeRange (bytes:=1024) (mask:=bits1180) (tab:=tab1180) _ tabs1180 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9666560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1180
def bits1181 : ℕ := eval% primeBits 8192 9674752 sieveRows flagsBase
def tab1181 : ℕ := eval% bytePrefixes bits1181 0 1024
theorem raw1181 : primeBits 8192 9674752 sieveRows flagsBase=bits1181 := by decide +kernel
theorem tabs1181 : tab1181=bytePrefixes bits1181 0 1024 := by decide +kernel
def leaf1181 : CountRange 9674752 9682944 644510 645020 := by
  apply makeRange (bytes:=1024) (mask:=bits1181) (tab:=tab1181) _ tabs1181 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9674752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1181
def bits1182 : ℕ := eval% primeBits 8192 9682944 sieveRows flagsBase
def tab1182 : ℕ := eval% bytePrefixes bits1182 0 1024
theorem raw1182 : primeBits 8192 9682944 sieveRows flagsBase=bits1182 := by decide +kernel
theorem tabs1182 : tab1182=bytePrefixes bits1182 0 1024 := by decide +kernel
def leaf1182 : CountRange 9682944 9691136 645020 645516 := by
  apply makeRange (bytes:=1024) (mask:=bits1182) (tab:=tab1182) _ tabs1182 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9682944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1182
def bits1183 : ℕ := eval% primeBits 8192 9691136 sieveRows flagsBase
def tab1183 : ℕ := eval% bytePrefixes bits1183 0 1024
theorem raw1183 : primeBits 8192 9691136 sieveRows flagsBase=bits1183 := by decide +kernel
theorem tabs1183 : tab1183=bytePrefixes bits1183 0 1024 := by decide +kernel
def leaf1183 : CountRange 9691136 9699328 645516 646005 := by
  apply makeRange (bytes:=1024) (mask:=bits1183) (tab:=tab1183) _ tabs1183 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9691136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1183
def group36 : CountRange 9437184 9699328 629686 646005 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1152 leaf1153) (joinRange leaf1154 leaf1155)) (joinRange (joinRange leaf1156 leaf1157) (joinRange leaf1158 leaf1159))) (joinRange (joinRange (joinRange leaf1160 leaf1161) (joinRange leaf1162 leaf1163)) (joinRange (joinRange leaf1164 leaf1165) (joinRange leaf1166 leaf1167)))) (joinRange (joinRange (joinRange (joinRange leaf1168 leaf1169) (joinRange leaf1170 leaf1171)) (joinRange (joinRange leaf1172 leaf1173) (joinRange leaf1174 leaf1175))) (joinRange (joinRange (joinRange leaf1176 leaf1177) (joinRange leaf1178 leaf1179)) (joinRange (joinRange leaf1180 leaf1181) (joinRange leaf1182 leaf1183)))))
end FiroozCount.R11
