import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1184 : ℕ := eval% primeBits 8192 9699328 sieveRows flagsBase
def tab1184 : ℕ := eval% bytePrefixes bits1184 0 1024
theorem raw1184 : primeBits 8192 9699328 sieveRows flagsBase=bits1184 := by decide +kernel
theorem tabs1184 : tab1184=bytePrefixes bits1184 0 1024 := by decide +kernel
def leaf1184 : CountRange 9699328 9707520 646005 646523 := by
  apply makeRange (bytes:=1024) (mask:=bits1184) (tab:=tab1184) _ tabs1184 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9699328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1184
def bits1185 : ℕ := eval% primeBits 8192 9707520 sieveRows flagsBase
def tab1185 : ℕ := eval% bytePrefixes bits1185 0 1024
theorem raw1185 : primeBits 8192 9707520 sieveRows flagsBase=bits1185 := by decide +kernel
theorem tabs1185 : tab1185=bytePrefixes bits1185 0 1024 := by decide +kernel
def leaf1185 : CountRange 9707520 9715712 646523 647025 := by
  apply makeRange (bytes:=1024) (mask:=bits1185) (tab:=tab1185) _ tabs1185 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9707520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1185
def bits1186 : ℕ := eval% primeBits 8192 9715712 sieveRows flagsBase
def tab1186 : ℕ := eval% bytePrefixes bits1186 0 1024
theorem raw1186 : primeBits 8192 9715712 sieveRows flagsBase=bits1186 := by decide +kernel
theorem tabs1186 : tab1186=bytePrefixes bits1186 0 1024 := by decide +kernel
def leaf1186 : CountRange 9715712 9723904 647025 647533 := by
  apply makeRange (bytes:=1024) (mask:=bits1186) (tab:=tab1186) _ tabs1186 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9715712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1186
def bits1187 : ℕ := eval% primeBits 8192 9723904 sieveRows flagsBase
def tab1187 : ℕ := eval% bytePrefixes bits1187 0 1024
theorem raw1187 : primeBits 8192 9723904 sieveRows flagsBase=bits1187 := by decide +kernel
theorem tabs1187 : tab1187=bytePrefixes bits1187 0 1024 := by decide +kernel
def leaf1187 : CountRange 9723904 9732096 647533 648052 := by
  apply makeRange (bytes:=1024) (mask:=bits1187) (tab:=tab1187) _ tabs1187 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9723904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1187
def bits1188 : ℕ := eval% primeBits 8192 9732096 sieveRows flagsBase
def tab1188 : ℕ := eval% bytePrefixes bits1188 0 1024
theorem raw1188 : primeBits 8192 9732096 sieveRows flagsBase=bits1188 := by decide +kernel
theorem tabs1188 : tab1188=bytePrefixes bits1188 0 1024 := by decide +kernel
def leaf1188 : CountRange 9732096 9740288 648052 648568 := by
  apply makeRange (bytes:=1024) (mask:=bits1188) (tab:=tab1188) _ tabs1188 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9732096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1188
def bits1189 : ℕ := eval% primeBits 8192 9740288 sieveRows flagsBase
def tab1189 : ℕ := eval% bytePrefixes bits1189 0 1024
theorem raw1189 : primeBits 8192 9740288 sieveRows flagsBase=bits1189 := by decide +kernel
theorem tabs1189 : tab1189=bytePrefixes bits1189 0 1024 := by decide +kernel
def leaf1189 : CountRange 9740288 9748480 648568 649084 := by
  apply makeRange (bytes:=1024) (mask:=bits1189) (tab:=tab1189) _ tabs1189 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9740288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1189
def bits1190 : ℕ := eval% primeBits 8192 9748480 sieveRows flagsBase
def tab1190 : ℕ := eval% bytePrefixes bits1190 0 1024
theorem raw1190 : primeBits 8192 9748480 sieveRows flagsBase=bits1190 := by decide +kernel
theorem tabs1190 : tab1190=bytePrefixes bits1190 0 1024 := by decide +kernel
def leaf1190 : CountRange 9748480 9756672 649084 649575 := by
  apply makeRange (bytes:=1024) (mask:=bits1190) (tab:=tab1190) _ tabs1190 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9748480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1190
def bits1191 : ℕ := eval% primeBits 8192 9756672 sieveRows flagsBase
def tab1191 : ℕ := eval% bytePrefixes bits1191 0 1024
theorem raw1191 : primeBits 8192 9756672 sieveRows flagsBase=bits1191 := by decide +kernel
theorem tabs1191 : tab1191=bytePrefixes bits1191 0 1024 := by decide +kernel
def leaf1191 : CountRange 9756672 9764864 649575 650082 := by
  apply makeRange (bytes:=1024) (mask:=bits1191) (tab:=tab1191) _ tabs1191 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9756672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1191
def bits1192 : ℕ := eval% primeBits 8192 9764864 sieveRows flagsBase
def tab1192 : ℕ := eval% bytePrefixes bits1192 0 1024
theorem raw1192 : primeBits 8192 9764864 sieveRows flagsBase=bits1192 := by decide +kernel
theorem tabs1192 : tab1192=bytePrefixes bits1192 0 1024 := by decide +kernel
def leaf1192 : CountRange 9764864 9773056 650082 650576 := by
  apply makeRange (bytes:=1024) (mask:=bits1192) (tab:=tab1192) _ tabs1192 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9764864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1192
def bits1193 : ℕ := eval% primeBits 8192 9773056 sieveRows flagsBase
def tab1193 : ℕ := eval% bytePrefixes bits1193 0 1024
theorem raw1193 : primeBits 8192 9773056 sieveRows flagsBase=bits1193 := by decide +kernel
theorem tabs1193 : tab1193=bytePrefixes bits1193 0 1024 := by decide +kernel
def leaf1193 : CountRange 9773056 9781248 650576 651087 := by
  apply makeRange (bytes:=1024) (mask:=bits1193) (tab:=tab1193) _ tabs1193 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9773056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1193
def bits1194 : ℕ := eval% primeBits 8192 9781248 sieveRows flagsBase
def tab1194 : ℕ := eval% bytePrefixes bits1194 0 1024
theorem raw1194 : primeBits 8192 9781248 sieveRows flagsBase=bits1194 := by decide +kernel
theorem tabs1194 : tab1194=bytePrefixes bits1194 0 1024 := by decide +kernel
def leaf1194 : CountRange 9781248 9789440 651087 651593 := by
  apply makeRange (bytes:=1024) (mask:=bits1194) (tab:=tab1194) _ tabs1194 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9781248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1194
def bits1195 : ℕ := eval% primeBits 8192 9789440 sieveRows flagsBase
def tab1195 : ℕ := eval% bytePrefixes bits1195 0 1024
theorem raw1195 : primeBits 8192 9789440 sieveRows flagsBase=bits1195 := by decide +kernel
theorem tabs1195 : tab1195=bytePrefixes bits1195 0 1024 := by decide +kernel
def leaf1195 : CountRange 9789440 9797632 651593 652114 := by
  apply makeRange (bytes:=1024) (mask:=bits1195) (tab:=tab1195) _ tabs1195 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9789440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1195
def bits1196 : ℕ := eval% primeBits 8192 9797632 sieveRows flagsBase
def tab1196 : ℕ := eval% bytePrefixes bits1196 0 1024
theorem raw1196 : primeBits 8192 9797632 sieveRows flagsBase=bits1196 := by decide +kernel
theorem tabs1196 : tab1196=bytePrefixes bits1196 0 1024 := by decide +kernel
def leaf1196 : CountRange 9797632 9805824 652114 652641 := by
  apply makeRange (bytes:=1024) (mask:=bits1196) (tab:=tab1196) _ tabs1196 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9797632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1196
def bits1197 : ℕ := eval% primeBits 8192 9805824 sieveRows flagsBase
def tab1197 : ℕ := eval% bytePrefixes bits1197 0 1024
theorem raw1197 : primeBits 8192 9805824 sieveRows flagsBase=bits1197 := by decide +kernel
theorem tabs1197 : tab1197=bytePrefixes bits1197 0 1024 := by decide +kernel
def leaf1197 : CountRange 9805824 9814016 652641 653129 := by
  apply makeRange (bytes:=1024) (mask:=bits1197) (tab:=tab1197) _ tabs1197 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9805824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1197
def bits1198 : ℕ := eval% primeBits 8192 9814016 sieveRows flagsBase
def tab1198 : ℕ := eval% bytePrefixes bits1198 0 1024
theorem raw1198 : primeBits 8192 9814016 sieveRows flagsBase=bits1198 := by decide +kernel
theorem tabs1198 : tab1198=bytePrefixes bits1198 0 1024 := by decide +kernel
def leaf1198 : CountRange 9814016 9822208 653129 653668 := by
  apply makeRange (bytes:=1024) (mask:=bits1198) (tab:=tab1198) _ tabs1198 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9814016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1198
def bits1199 : ℕ := eval% primeBits 8192 9822208 sieveRows flagsBase
def tab1199 : ℕ := eval% bytePrefixes bits1199 0 1024
theorem raw1199 : primeBits 8192 9822208 sieveRows flagsBase=bits1199 := by decide +kernel
theorem tabs1199 : tab1199=bytePrefixes bits1199 0 1024 := by decide +kernel
def leaf1199 : CountRange 9822208 9830400 653668 654170 := by
  apply makeRange (bytes:=1024) (mask:=bits1199) (tab:=tab1199) _ tabs1199 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9822208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1199
def bits1200 : ℕ := eval% primeBits 8192 9830400 sieveRows flagsBase
def tab1200 : ℕ := eval% bytePrefixes bits1200 0 1024
theorem raw1200 : primeBits 8192 9830400 sieveRows flagsBase=bits1200 := by decide +kernel
theorem tabs1200 : tab1200=bytePrefixes bits1200 0 1024 := by decide +kernel
def leaf1200 : CountRange 9830400 9838592 654170 654667 := by
  apply makeRange (bytes:=1024) (mask:=bits1200) (tab:=tab1200) _ tabs1200 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9830400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1200
def bits1201 : ℕ := eval% primeBits 8192 9838592 sieveRows flagsBase
def tab1201 : ℕ := eval% bytePrefixes bits1201 0 1024
theorem raw1201 : primeBits 8192 9838592 sieveRows flagsBase=bits1201 := by decide +kernel
theorem tabs1201 : tab1201=bytePrefixes bits1201 0 1024 := by decide +kernel
def leaf1201 : CountRange 9838592 9846784 654667 655160 := by
  apply makeRange (bytes:=1024) (mask:=bits1201) (tab:=tab1201) _ tabs1201 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9838592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1201
def bits1202 : ℕ := eval% primeBits 8192 9846784 sieveRows flagsBase
def tab1202 : ℕ := eval% bytePrefixes bits1202 0 1024
theorem raw1202 : primeBits 8192 9846784 sieveRows flagsBase=bits1202 := by decide +kernel
theorem tabs1202 : tab1202=bytePrefixes bits1202 0 1024 := by decide +kernel
def leaf1202 : CountRange 9846784 9854976 655160 655646 := by
  apply makeRange (bytes:=1024) (mask:=bits1202) (tab:=tab1202) _ tabs1202 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9846784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1202
def bits1203 : ℕ := eval% primeBits 8192 9854976 sieveRows flagsBase
def tab1203 : ℕ := eval% bytePrefixes bits1203 0 1024
theorem raw1203 : primeBits 8192 9854976 sieveRows flagsBase=bits1203 := by decide +kernel
theorem tabs1203 : tab1203=bytePrefixes bits1203 0 1024 := by decide +kernel
def leaf1203 : CountRange 9854976 9863168 655646 656180 := by
  apply makeRange (bytes:=1024) (mask:=bits1203) (tab:=tab1203) _ tabs1203 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9854976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1203
def bits1204 : ℕ := eval% primeBits 8192 9863168 sieveRows flagsBase
def tab1204 : ℕ := eval% bytePrefixes bits1204 0 1024
theorem raw1204 : primeBits 8192 9863168 sieveRows flagsBase=bits1204 := by decide +kernel
theorem tabs1204 : tab1204=bytePrefixes bits1204 0 1024 := by decide +kernel
def leaf1204 : CountRange 9863168 9871360 656180 656674 := by
  apply makeRange (bytes:=1024) (mask:=bits1204) (tab:=tab1204) _ tabs1204 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9863168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1204
def bits1205 : ℕ := eval% primeBits 8192 9871360 sieveRows flagsBase
def tab1205 : ℕ := eval% bytePrefixes bits1205 0 1024
theorem raw1205 : primeBits 8192 9871360 sieveRows flagsBase=bits1205 := by decide +kernel
theorem tabs1205 : tab1205=bytePrefixes bits1205 0 1024 := by decide +kernel
def leaf1205 : CountRange 9871360 9879552 656674 657175 := by
  apply makeRange (bytes:=1024) (mask:=bits1205) (tab:=tab1205) _ tabs1205 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9871360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1205
def bits1206 : ℕ := eval% primeBits 8192 9879552 sieveRows flagsBase
def tab1206 : ℕ := eval% bytePrefixes bits1206 0 1024
theorem raw1206 : primeBits 8192 9879552 sieveRows flagsBase=bits1206 := by decide +kernel
theorem tabs1206 : tab1206=bytePrefixes bits1206 0 1024 := by decide +kernel
def leaf1206 : CountRange 9879552 9887744 657175 657671 := by
  apply makeRange (bytes:=1024) (mask:=bits1206) (tab:=tab1206) _ tabs1206 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9879552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1206
def bits1207 : ℕ := eval% primeBits 8192 9887744 sieveRows flagsBase
def tab1207 : ℕ := eval% bytePrefixes bits1207 0 1024
theorem raw1207 : primeBits 8192 9887744 sieveRows flagsBase=bits1207 := by decide +kernel
theorem tabs1207 : tab1207=bytePrefixes bits1207 0 1024 := by decide +kernel
def leaf1207 : CountRange 9887744 9895936 657671 658197 := by
  apply makeRange (bytes:=1024) (mask:=bits1207) (tab:=tab1207) _ tabs1207 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9887744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1207
def bits1208 : ℕ := eval% primeBits 8192 9895936 sieveRows flagsBase
def tab1208 : ℕ := eval% bytePrefixes bits1208 0 1024
theorem raw1208 : primeBits 8192 9895936 sieveRows flagsBase=bits1208 := by decide +kernel
theorem tabs1208 : tab1208=bytePrefixes bits1208 0 1024 := by decide +kernel
def leaf1208 : CountRange 9895936 9904128 658197 658692 := by
  apply makeRange (bytes:=1024) (mask:=bits1208) (tab:=tab1208) _ tabs1208 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9895936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1208
def bits1209 : ℕ := eval% primeBits 8192 9904128 sieveRows flagsBase
def tab1209 : ℕ := eval% bytePrefixes bits1209 0 1024
theorem raw1209 : primeBits 8192 9904128 sieveRows flagsBase=bits1209 := by decide +kernel
theorem tabs1209 : tab1209=bytePrefixes bits1209 0 1024 := by decide +kernel
def leaf1209 : CountRange 9904128 9912320 658692 659197 := by
  apply makeRange (bytes:=1024) (mask:=bits1209) (tab:=tab1209) _ tabs1209 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9904128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1209
def bits1210 : ℕ := eval% primeBits 8192 9912320 sieveRows flagsBase
def tab1210 : ℕ := eval% bytePrefixes bits1210 0 1024
theorem raw1210 : primeBits 8192 9912320 sieveRows flagsBase=bits1210 := by decide +kernel
theorem tabs1210 : tab1210=bytePrefixes bits1210 0 1024 := by decide +kernel
def leaf1210 : CountRange 9912320 9920512 659197 659703 := by
  apply makeRange (bytes:=1024) (mask:=bits1210) (tab:=tab1210) _ tabs1210 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9912320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1210
def bits1211 : ℕ := eval% primeBits 8192 9920512 sieveRows flagsBase
def tab1211 : ℕ := eval% bytePrefixes bits1211 0 1024
theorem raw1211 : primeBits 8192 9920512 sieveRows flagsBase=bits1211 := by decide +kernel
theorem tabs1211 : tab1211=bytePrefixes bits1211 0 1024 := by decide +kernel
def leaf1211 : CountRange 9920512 9928704 659703 660196 := by
  apply makeRange (bytes:=1024) (mask:=bits1211) (tab:=tab1211) _ tabs1211 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9920512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1211
def bits1212 : ℕ := eval% primeBits 8192 9928704 sieveRows flagsBase
def tab1212 : ℕ := eval% bytePrefixes bits1212 0 1024
theorem raw1212 : primeBits 8192 9928704 sieveRows flagsBase=bits1212 := by decide +kernel
theorem tabs1212 : tab1212=bytePrefixes bits1212 0 1024 := by decide +kernel
def leaf1212 : CountRange 9928704 9936896 660196 660727 := by
  apply makeRange (bytes:=1024) (mask:=bits1212) (tab:=tab1212) _ tabs1212 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9928704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1212
def bits1213 : ℕ := eval% primeBits 8192 9936896 sieveRows flagsBase
def tab1213 : ℕ := eval% bytePrefixes bits1213 0 1024
theorem raw1213 : primeBits 8192 9936896 sieveRows flagsBase=bits1213 := by decide +kernel
theorem tabs1213 : tab1213=bytePrefixes bits1213 0 1024 := by decide +kernel
def leaf1213 : CountRange 9936896 9945088 660727 661227 := by
  apply makeRange (bytes:=1024) (mask:=bits1213) (tab:=tab1213) _ tabs1213 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9936896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1213
def bits1214 : ℕ := eval% primeBits 8192 9945088 sieveRows flagsBase
def tab1214 : ℕ := eval% bytePrefixes bits1214 0 1024
theorem raw1214 : primeBits 8192 9945088 sieveRows flagsBase=bits1214 := by decide +kernel
theorem tabs1214 : tab1214=bytePrefixes bits1214 0 1024 := by decide +kernel
def leaf1214 : CountRange 9945088 9953280 661227 661726 := by
  apply makeRange (bytes:=1024) (mask:=bits1214) (tab:=tab1214) _ tabs1214 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9945088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1214
def bits1215 : ℕ := eval% primeBits 8192 9953280 sieveRows flagsBase
def tab1215 : ℕ := eval% bytePrefixes bits1215 0 1024
theorem raw1215 : primeBits 8192 9953280 sieveRows flagsBase=bits1215 := by decide +kernel
theorem tabs1215 : tab1215=bytePrefixes bits1215 0 1024 := by decide +kernel
def leaf1215 : CountRange 9953280 9961472 661726 662226 := by
  apply makeRange (bytes:=1024) (mask:=bits1215) (tab:=tab1215) _ tabs1215 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9953280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1215
def group37 : CountRange 9699328 9961472 646005 662226 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1184 leaf1185) (joinRange leaf1186 leaf1187)) (joinRange (joinRange leaf1188 leaf1189) (joinRange leaf1190 leaf1191))) (joinRange (joinRange (joinRange leaf1192 leaf1193) (joinRange leaf1194 leaf1195)) (joinRange (joinRange leaf1196 leaf1197) (joinRange leaf1198 leaf1199)))) (joinRange (joinRange (joinRange (joinRange leaf1200 leaf1201) (joinRange leaf1202 leaf1203)) (joinRange (joinRange leaf1204 leaf1205) (joinRange leaf1206 leaf1207))) (joinRange (joinRange (joinRange leaf1208 leaf1209) (joinRange leaf1210 leaf1211)) (joinRange (joinRange leaf1212 leaf1213) (joinRange leaf1214 leaf1215)))))
end FiroozCount.R11
