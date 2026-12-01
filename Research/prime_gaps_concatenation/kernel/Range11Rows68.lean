import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2176 : ℕ := eval% primeBits 8192 17825792 sieveRows flagsBase
def tab2176 : ℕ := eval% bytePrefixes bits2176 0 1024
theorem raw2176 : primeBits 8192 17825792 sieveRows flagsBase=bits2176 := by decide +kernel
theorem tabs2176 : tab2176=bytePrefixes bits2176 0 1024 := by decide +kernel
def leaf2176 : CountRange 17825792 17833984 1140879 1141360 := by
  apply makeRange (bytes:=1024) (mask:=bits2176) (tab:=tab2176) _ tabs2176 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17825792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2176
def bits2177 : ℕ := eval% primeBits 8192 17833984 sieveRows flagsBase
def tab2177 : ℕ := eval% bytePrefixes bits2177 0 1024
theorem raw2177 : primeBits 8192 17833984 sieveRows flagsBase=bits2177 := by decide +kernel
theorem tabs2177 : tab2177=bytePrefixes bits2177 0 1024 := by decide +kernel
def leaf2177 : CountRange 17833984 17842176 1141360 1141837 := by
  apply makeRange (bytes:=1024) (mask:=bits2177) (tab:=tab2177) _ tabs2177 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17833984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2177
def bits2178 : ℕ := eval% primeBits 8192 17842176 sieveRows flagsBase
def tab2178 : ℕ := eval% bytePrefixes bits2178 0 1024
theorem raw2178 : primeBits 8192 17842176 sieveRows flagsBase=bits2178 := by decide +kernel
theorem tabs2178 : tab2178=bytePrefixes bits2178 0 1024 := by decide +kernel
def leaf2178 : CountRange 17842176 17850368 1141837 1142319 := by
  apply makeRange (bytes:=1024) (mask:=bits2178) (tab:=tab2178) _ tabs2178 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17842176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2178
def bits2179 : ℕ := eval% primeBits 8192 17850368 sieveRows flagsBase
def tab2179 : ℕ := eval% bytePrefixes bits2179 0 1024
theorem raw2179 : primeBits 8192 17850368 sieveRows flagsBase=bits2179 := by decide +kernel
theorem tabs2179 : tab2179=bytePrefixes bits2179 0 1024 := by decide +kernel
def leaf2179 : CountRange 17850368 17858560 1142319 1142798 := by
  apply makeRange (bytes:=1024) (mask:=bits2179) (tab:=tab2179) _ tabs2179 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17850368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2179
def bits2180 : ℕ := eval% primeBits 8192 17858560 sieveRows flagsBase
def tab2180 : ℕ := eval% bytePrefixes bits2180 0 1024
theorem raw2180 : primeBits 8192 17858560 sieveRows flagsBase=bits2180 := by decide +kernel
theorem tabs2180 : tab2180=bytePrefixes bits2180 0 1024 := by decide +kernel
def leaf2180 : CountRange 17858560 17866752 1142798 1143328 := by
  apply makeRange (bytes:=1024) (mask:=bits2180) (tab:=tab2180) _ tabs2180 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17858560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2180
def bits2181 : ℕ := eval% primeBits 8192 17866752 sieveRows flagsBase
def tab2181 : ℕ := eval% bytePrefixes bits2181 0 1024
theorem raw2181 : primeBits 8192 17866752 sieveRows flagsBase=bits2181 := by decide +kernel
theorem tabs2181 : tab2181=bytePrefixes bits2181 0 1024 := by decide +kernel
def leaf2181 : CountRange 17866752 17874944 1143328 1143813 := by
  apply makeRange (bytes:=1024) (mask:=bits2181) (tab:=tab2181) _ tabs2181 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17866752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2181
def bits2182 : ℕ := eval% primeBits 8192 17874944 sieveRows flagsBase
def tab2182 : ℕ := eval% bytePrefixes bits2182 0 1024
theorem raw2182 : primeBits 8192 17874944 sieveRows flagsBase=bits2182 := by decide +kernel
theorem tabs2182 : tab2182=bytePrefixes bits2182 0 1024 := by decide +kernel
def leaf2182 : CountRange 17874944 17883136 1143813 1144302 := by
  apply makeRange (bytes:=1024) (mask:=bits2182) (tab:=tab2182) _ tabs2182 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17874944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2182
def bits2183 : ℕ := eval% primeBits 8192 17883136 sieveRows flagsBase
def tab2183 : ℕ := eval% bytePrefixes bits2183 0 1024
theorem raw2183 : primeBits 8192 17883136 sieveRows flagsBase=bits2183 := by decide +kernel
theorem tabs2183 : tab2183=bytePrefixes bits2183 0 1024 := by decide +kernel
def leaf2183 : CountRange 17883136 17891328 1144302 1144775 := by
  apply makeRange (bytes:=1024) (mask:=bits2183) (tab:=tab2183) _ tabs2183 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17883136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2183
def bits2184 : ℕ := eval% primeBits 8192 17891328 sieveRows flagsBase
def tab2184 : ℕ := eval% bytePrefixes bits2184 0 1024
theorem raw2184 : primeBits 8192 17891328 sieveRows flagsBase=bits2184 := by decide +kernel
theorem tabs2184 : tab2184=bytePrefixes bits2184 0 1024 := by decide +kernel
def leaf2184 : CountRange 17891328 17899520 1144775 1145268 := by
  apply makeRange (bytes:=1024) (mask:=bits2184) (tab:=tab2184) _ tabs2184 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17891328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2184
def bits2185 : ℕ := eval% primeBits 8192 17899520 sieveRows flagsBase
def tab2185 : ℕ := eval% bytePrefixes bits2185 0 1024
theorem raw2185 : primeBits 8192 17899520 sieveRows flagsBase=bits2185 := by decide +kernel
theorem tabs2185 : tab2185=bytePrefixes bits2185 0 1024 := by decide +kernel
def leaf2185 : CountRange 17899520 17907712 1145268 1145764 := by
  apply makeRange (bytes:=1024) (mask:=bits2185) (tab:=tab2185) _ tabs2185 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17899520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2185
def bits2186 : ℕ := eval% primeBits 8192 17907712 sieveRows flagsBase
def tab2186 : ℕ := eval% bytePrefixes bits2186 0 1024
theorem raw2186 : primeBits 8192 17907712 sieveRows flagsBase=bits2186 := by decide +kernel
theorem tabs2186 : tab2186=bytePrefixes bits2186 0 1024 := by decide +kernel
def leaf2186 : CountRange 17907712 17915904 1145764 1146234 := by
  apply makeRange (bytes:=1024) (mask:=bits2186) (tab:=tab2186) _ tabs2186 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17907712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2186
def bits2187 : ℕ := eval% primeBits 8192 17915904 sieveRows flagsBase
def tab2187 : ℕ := eval% bytePrefixes bits2187 0 1024
theorem raw2187 : primeBits 8192 17915904 sieveRows flagsBase=bits2187 := by decide +kernel
theorem tabs2187 : tab2187=bytePrefixes bits2187 0 1024 := by decide +kernel
def leaf2187 : CountRange 17915904 17924096 1146234 1146735 := by
  apply makeRange (bytes:=1024) (mask:=bits2187) (tab:=tab2187) _ tabs2187 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17915904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2187
def bits2188 : ℕ := eval% primeBits 8192 17924096 sieveRows flagsBase
def tab2188 : ℕ := eval% bytePrefixes bits2188 0 1024
theorem raw2188 : primeBits 8192 17924096 sieveRows flagsBase=bits2188 := by decide +kernel
theorem tabs2188 : tab2188=bytePrefixes bits2188 0 1024 := by decide +kernel
def leaf2188 : CountRange 17924096 17932288 1146735 1147231 := by
  apply makeRange (bytes:=1024) (mask:=bits2188) (tab:=tab2188) _ tabs2188 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17924096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2188
def bits2189 : ℕ := eval% primeBits 8192 17932288 sieveRows flagsBase
def tab2189 : ℕ := eval% bytePrefixes bits2189 0 1024
theorem raw2189 : primeBits 8192 17932288 sieveRows flagsBase=bits2189 := by decide +kernel
theorem tabs2189 : tab2189=bytePrefixes bits2189 0 1024 := by decide +kernel
def leaf2189 : CountRange 17932288 17940480 1147231 1147735 := by
  apply makeRange (bytes:=1024) (mask:=bits2189) (tab:=tab2189) _ tabs2189 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17932288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2189
def bits2190 : ℕ := eval% primeBits 8192 17940480 sieveRows flagsBase
def tab2190 : ℕ := eval% bytePrefixes bits2190 0 1024
theorem raw2190 : primeBits 8192 17940480 sieveRows flagsBase=bits2190 := by decide +kernel
theorem tabs2190 : tab2190=bytePrefixes bits2190 0 1024 := by decide +kernel
def leaf2190 : CountRange 17940480 17948672 1147735 1148235 := by
  apply makeRange (bytes:=1024) (mask:=bits2190) (tab:=tab2190) _ tabs2190 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17940480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2190
def bits2191 : ℕ := eval% primeBits 8192 17948672 sieveRows flagsBase
def tab2191 : ℕ := eval% bytePrefixes bits2191 0 1024
theorem raw2191 : primeBits 8192 17948672 sieveRows flagsBase=bits2191 := by decide +kernel
theorem tabs2191 : tab2191=bytePrefixes bits2191 0 1024 := by decide +kernel
def leaf2191 : CountRange 17948672 17956864 1148235 1148751 := by
  apply makeRange (bytes:=1024) (mask:=bits2191) (tab:=tab2191) _ tabs2191 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17948672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2191
def bits2192 : ℕ := eval% primeBits 8192 17956864 sieveRows flagsBase
def tab2192 : ℕ := eval% bytePrefixes bits2192 0 1024
theorem raw2192 : primeBits 8192 17956864 sieveRows flagsBase=bits2192 := by decide +kernel
theorem tabs2192 : tab2192=bytePrefixes bits2192 0 1024 := by decide +kernel
def leaf2192 : CountRange 17956864 17965056 1148751 1149258 := by
  apply makeRange (bytes:=1024) (mask:=bits2192) (tab:=tab2192) _ tabs2192 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17956864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2192
def bits2193 : ℕ := eval% primeBits 8192 17965056 sieveRows flagsBase
def tab2193 : ℕ := eval% bytePrefixes bits2193 0 1024
theorem raw2193 : primeBits 8192 17965056 sieveRows flagsBase=bits2193 := by decide +kernel
theorem tabs2193 : tab2193=bytePrefixes bits2193 0 1024 := by decide +kernel
def leaf2193 : CountRange 17965056 17973248 1149258 1149754 := by
  apply makeRange (bytes:=1024) (mask:=bits2193) (tab:=tab2193) _ tabs2193 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17965056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2193
def bits2194 : ℕ := eval% primeBits 8192 17973248 sieveRows flagsBase
def tab2194 : ℕ := eval% bytePrefixes bits2194 0 1024
theorem raw2194 : primeBits 8192 17973248 sieveRows flagsBase=bits2194 := by decide +kernel
theorem tabs2194 : tab2194=bytePrefixes bits2194 0 1024 := by decide +kernel
def leaf2194 : CountRange 17973248 17981440 1149754 1150250 := by
  apply makeRange (bytes:=1024) (mask:=bits2194) (tab:=tab2194) _ tabs2194 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17973248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2194
def bits2195 : ℕ := eval% primeBits 8192 17981440 sieveRows flagsBase
def tab2195 : ℕ := eval% bytePrefixes bits2195 0 1024
theorem raw2195 : primeBits 8192 17981440 sieveRows flagsBase=bits2195 := by decide +kernel
theorem tabs2195 : tab2195=bytePrefixes bits2195 0 1024 := by decide +kernel
def leaf2195 : CountRange 17981440 17989632 1150250 1150749 := by
  apply makeRange (bytes:=1024) (mask:=bits2195) (tab:=tab2195) _ tabs2195 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17981440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2195
def bits2196 : ℕ := eval% primeBits 8192 17989632 sieveRows flagsBase
def tab2196 : ℕ := eval% bytePrefixes bits2196 0 1024
theorem raw2196 : primeBits 8192 17989632 sieveRows flagsBase=bits2196 := by decide +kernel
theorem tabs2196 : tab2196=bytePrefixes bits2196 0 1024 := by decide +kernel
def leaf2196 : CountRange 17989632 17997824 1150749 1151246 := by
  apply makeRange (bytes:=1024) (mask:=bits2196) (tab:=tab2196) _ tabs2196 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17989632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2196
def bits2197 : ℕ := eval% primeBits 8192 17997824 sieveRows flagsBase
def tab2197 : ℕ := eval% bytePrefixes bits2197 0 1024
theorem raw2197 : primeBits 8192 17997824 sieveRows flagsBase=bits2197 := by decide +kernel
theorem tabs2197 : tab2197=bytePrefixes bits2197 0 1024 := by decide +kernel
def leaf2197 : CountRange 17997824 18006016 1151246 1151723 := by
  apply makeRange (bytes:=1024) (mask:=bits2197) (tab:=tab2197) _ tabs2197 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17997824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2197
def bits2198 : ℕ := eval% primeBits 8192 18006016 sieveRows flagsBase
def tab2198 : ℕ := eval% bytePrefixes bits2198 0 1024
theorem raw2198 : primeBits 8192 18006016 sieveRows flagsBase=bits2198 := by decide +kernel
theorem tabs2198 : tab2198=bytePrefixes bits2198 0 1024 := by decide +kernel
def leaf2198 : CountRange 18006016 18014208 1151723 1152197 := by
  apply makeRange (bytes:=1024) (mask:=bits2198) (tab:=tab2198) _ tabs2198 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18006016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2198
def bits2199 : ℕ := eval% primeBits 8192 18014208 sieveRows flagsBase
def tab2199 : ℕ := eval% bytePrefixes bits2199 0 1024
theorem raw2199 : primeBits 8192 18014208 sieveRows flagsBase=bits2199 := by decide +kernel
theorem tabs2199 : tab2199=bytePrefixes bits2199 0 1024 := by decide +kernel
def leaf2199 : CountRange 18014208 18022400 1152197 1152687 := by
  apply makeRange (bytes:=1024) (mask:=bits2199) (tab:=tab2199) _ tabs2199 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18014208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2199
def bits2200 : ℕ := eval% primeBits 8192 18022400 sieveRows flagsBase
def tab2200 : ℕ := eval% bytePrefixes bits2200 0 1024
theorem raw2200 : primeBits 8192 18022400 sieveRows flagsBase=bits2200 := by decide +kernel
theorem tabs2200 : tab2200=bytePrefixes bits2200 0 1024 := by decide +kernel
def leaf2200 : CountRange 18022400 18030592 1152687 1153165 := by
  apply makeRange (bytes:=1024) (mask:=bits2200) (tab:=tab2200) _ tabs2200 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18022400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2200
def bits2201 : ℕ := eval% primeBits 8192 18030592 sieveRows flagsBase
def tab2201 : ℕ := eval% bytePrefixes bits2201 0 1024
theorem raw2201 : primeBits 8192 18030592 sieveRows flagsBase=bits2201 := by decide +kernel
theorem tabs2201 : tab2201=bytePrefixes bits2201 0 1024 := by decide +kernel
def leaf2201 : CountRange 18030592 18038784 1153165 1153658 := by
  apply makeRange (bytes:=1024) (mask:=bits2201) (tab:=tab2201) _ tabs2201 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18030592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2201
def bits2202 : ℕ := eval% primeBits 8192 18038784 sieveRows flagsBase
def tab2202 : ℕ := eval% bytePrefixes bits2202 0 1024
theorem raw2202 : primeBits 8192 18038784 sieveRows flagsBase=bits2202 := by decide +kernel
theorem tabs2202 : tab2202=bytePrefixes bits2202 0 1024 := by decide +kernel
def leaf2202 : CountRange 18038784 18046976 1153658 1154132 := by
  apply makeRange (bytes:=1024) (mask:=bits2202) (tab:=tab2202) _ tabs2202 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18038784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2202
def bits2203 : ℕ := eval% primeBits 8192 18046976 sieveRows flagsBase
def tab2203 : ℕ := eval% bytePrefixes bits2203 0 1024
theorem raw2203 : primeBits 8192 18046976 sieveRows flagsBase=bits2203 := by decide +kernel
theorem tabs2203 : tab2203=bytePrefixes bits2203 0 1024 := by decide +kernel
def leaf2203 : CountRange 18046976 18055168 1154132 1154616 := by
  apply makeRange (bytes:=1024) (mask:=bits2203) (tab:=tab2203) _ tabs2203 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18046976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2203
def bits2204 : ℕ := eval% primeBits 8192 18055168 sieveRows flagsBase
def tab2204 : ℕ := eval% bytePrefixes bits2204 0 1024
theorem raw2204 : primeBits 8192 18055168 sieveRows flagsBase=bits2204 := by decide +kernel
theorem tabs2204 : tab2204=bytePrefixes bits2204 0 1024 := by decide +kernel
def leaf2204 : CountRange 18055168 18063360 1154616 1155122 := by
  apply makeRange (bytes:=1024) (mask:=bits2204) (tab:=tab2204) _ tabs2204 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18055168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2204
def bits2205 : ℕ := eval% primeBits 8192 18063360 sieveRows flagsBase
def tab2205 : ℕ := eval% bytePrefixes bits2205 0 1024
theorem raw2205 : primeBits 8192 18063360 sieveRows flagsBase=bits2205 := by decide +kernel
theorem tabs2205 : tab2205=bytePrefixes bits2205 0 1024 := by decide +kernel
def leaf2205 : CountRange 18063360 18071552 1155122 1155575 := by
  apply makeRange (bytes:=1024) (mask:=bits2205) (tab:=tab2205) _ tabs2205 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18063360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2205
def bits2206 : ℕ := eval% primeBits 8192 18071552 sieveRows flagsBase
def tab2206 : ℕ := eval% bytePrefixes bits2206 0 1024
theorem raw2206 : primeBits 8192 18071552 sieveRows flagsBase=bits2206 := by decide +kernel
theorem tabs2206 : tab2206=bytePrefixes bits2206 0 1024 := by decide +kernel
def leaf2206 : CountRange 18071552 18079744 1155575 1156070 := by
  apply makeRange (bytes:=1024) (mask:=bits2206) (tab:=tab2206) _ tabs2206 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18071552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2206
def bits2207 : ℕ := eval% primeBits 8192 18079744 sieveRows flagsBase
def tab2207 : ℕ := eval% bytePrefixes bits2207 0 1024
theorem raw2207 : primeBits 8192 18079744 sieveRows flagsBase=bits2207 := by decide +kernel
theorem tabs2207 : tab2207=bytePrefixes bits2207 0 1024 := by decide +kernel
def leaf2207 : CountRange 18079744 18087936 1156070 1156532 := by
  apply makeRange (bytes:=1024) (mask:=bits2207) (tab:=tab2207) _ tabs2207 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18079744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2207
def group68 : CountRange 17825792 18087936 1140879 1156532 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2176 leaf2177) (joinRange leaf2178 leaf2179)) (joinRange (joinRange leaf2180 leaf2181) (joinRange leaf2182 leaf2183))) (joinRange (joinRange (joinRange leaf2184 leaf2185) (joinRange leaf2186 leaf2187)) (joinRange (joinRange leaf2188 leaf2189) (joinRange leaf2190 leaf2191)))) (joinRange (joinRange (joinRange (joinRange leaf2192 leaf2193) (joinRange leaf2194 leaf2195)) (joinRange (joinRange leaf2196 leaf2197) (joinRange leaf2198 leaf2199))) (joinRange (joinRange (joinRange leaf2200 leaf2201) (joinRange leaf2202 leaf2203)) (joinRange (joinRange leaf2204 leaf2205) (joinRange leaf2206 leaf2207)))))
end FiroozCount.R11
