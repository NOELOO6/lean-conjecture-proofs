import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2208 : ℕ := eval% primeBits 8192 18087936 sieveRows flagsBase
def tab2208 : ℕ := eval% bytePrefixes bits2208 0 1024
theorem raw2208 : primeBits 8192 18087936 sieveRows flagsBase=bits2208 := by decide +kernel
theorem tabs2208 : tab2208=bytePrefixes bits2208 0 1024 := by decide +kernel
def leaf2208 : CountRange 18087936 18096128 1156532 1157032 := by
  apply makeRange (bytes:=1024) (mask:=bits2208) (tab:=tab2208) _ tabs2208 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18087936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2208
def bits2209 : ℕ := eval% primeBits 8192 18096128 sieveRows flagsBase
def tab2209 : ℕ := eval% bytePrefixes bits2209 0 1024
theorem raw2209 : primeBits 8192 18096128 sieveRows flagsBase=bits2209 := by decide +kernel
theorem tabs2209 : tab2209=bytePrefixes bits2209 0 1024 := by decide +kernel
def leaf2209 : CountRange 18096128 18104320 1157032 1157549 := by
  apply makeRange (bytes:=1024) (mask:=bits2209) (tab:=tab2209) _ tabs2209 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18096128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2209
def bits2210 : ℕ := eval% primeBits 8192 18104320 sieveRows flagsBase
def tab2210 : ℕ := eval% bytePrefixes bits2210 0 1024
theorem raw2210 : primeBits 8192 18104320 sieveRows flagsBase=bits2210 := by decide +kernel
theorem tabs2210 : tab2210=bytePrefixes bits2210 0 1024 := by decide +kernel
def leaf2210 : CountRange 18104320 18112512 1157549 1158034 := by
  apply makeRange (bytes:=1024) (mask:=bits2210) (tab:=tab2210) _ tabs2210 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18104320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2210
def bits2211 : ℕ := eval% primeBits 8192 18112512 sieveRows flagsBase
def tab2211 : ℕ := eval% bytePrefixes bits2211 0 1024
theorem raw2211 : primeBits 8192 18112512 sieveRows flagsBase=bits2211 := by decide +kernel
theorem tabs2211 : tab2211=bytePrefixes bits2211 0 1024 := by decide +kernel
def leaf2211 : CountRange 18112512 18120704 1158034 1158516 := by
  apply makeRange (bytes:=1024) (mask:=bits2211) (tab:=tab2211) _ tabs2211 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18112512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2211
def bits2212 : ℕ := eval% primeBits 8192 18120704 sieveRows flagsBase
def tab2212 : ℕ := eval% bytePrefixes bits2212 0 1024
theorem raw2212 : primeBits 8192 18120704 sieveRows flagsBase=bits2212 := by decide +kernel
theorem tabs2212 : tab2212=bytePrefixes bits2212 0 1024 := by decide +kernel
def leaf2212 : CountRange 18120704 18128896 1158516 1158999 := by
  apply makeRange (bytes:=1024) (mask:=bits2212) (tab:=tab2212) _ tabs2212 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18120704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2212
def bits2213 : ℕ := eval% primeBits 8192 18128896 sieveRows flagsBase
def tab2213 : ℕ := eval% bytePrefixes bits2213 0 1024
theorem raw2213 : primeBits 8192 18128896 sieveRows flagsBase=bits2213 := by decide +kernel
theorem tabs2213 : tab2213=bytePrefixes bits2213 0 1024 := by decide +kernel
def leaf2213 : CountRange 18128896 18137088 1158999 1159490 := by
  apply makeRange (bytes:=1024) (mask:=bits2213) (tab:=tab2213) _ tabs2213 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18128896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2213
def bits2214 : ℕ := eval% primeBits 8192 18137088 sieveRows flagsBase
def tab2214 : ℕ := eval% bytePrefixes bits2214 0 1024
theorem raw2214 : primeBits 8192 18137088 sieveRows flagsBase=bits2214 := by decide +kernel
theorem tabs2214 : tab2214=bytePrefixes bits2214 0 1024 := by decide +kernel
def leaf2214 : CountRange 18137088 18145280 1159490 1160002 := by
  apply makeRange (bytes:=1024) (mask:=bits2214) (tab:=tab2214) _ tabs2214 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18137088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2214
def bits2215 : ℕ := eval% primeBits 8192 18145280 sieveRows flagsBase
def tab2215 : ℕ := eval% bytePrefixes bits2215 0 1024
theorem raw2215 : primeBits 8192 18145280 sieveRows flagsBase=bits2215 := by decide +kernel
theorem tabs2215 : tab2215=bytePrefixes bits2215 0 1024 := by decide +kernel
def leaf2215 : CountRange 18145280 18153472 1160002 1160473 := by
  apply makeRange (bytes:=1024) (mask:=bits2215) (tab:=tab2215) _ tabs2215 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18145280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2215
def bits2216 : ℕ := eval% primeBits 8192 18153472 sieveRows flagsBase
def tab2216 : ℕ := eval% bytePrefixes bits2216 0 1024
theorem raw2216 : primeBits 8192 18153472 sieveRows flagsBase=bits2216 := by decide +kernel
theorem tabs2216 : tab2216=bytePrefixes bits2216 0 1024 := by decide +kernel
def leaf2216 : CountRange 18153472 18161664 1160473 1160955 := by
  apply makeRange (bytes:=1024) (mask:=bits2216) (tab:=tab2216) _ tabs2216 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18153472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2216
def bits2217 : ℕ := eval% primeBits 8192 18161664 sieveRows flagsBase
def tab2217 : ℕ := eval% bytePrefixes bits2217 0 1024
theorem raw2217 : primeBits 8192 18161664 sieveRows flagsBase=bits2217 := by decide +kernel
theorem tabs2217 : tab2217=bytePrefixes bits2217 0 1024 := by decide +kernel
def leaf2217 : CountRange 18161664 18169856 1160955 1161426 := by
  apply makeRange (bytes:=1024) (mask:=bits2217) (tab:=tab2217) _ tabs2217 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18161664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2217
def bits2218 : ℕ := eval% primeBits 8192 18169856 sieveRows flagsBase
def tab2218 : ℕ := eval% bytePrefixes bits2218 0 1024
theorem raw2218 : primeBits 8192 18169856 sieveRows flagsBase=bits2218 := by decide +kernel
theorem tabs2218 : tab2218=bytePrefixes bits2218 0 1024 := by decide +kernel
def leaf2218 : CountRange 18169856 18178048 1161426 1161931 := by
  apply makeRange (bytes:=1024) (mask:=bits2218) (tab:=tab2218) _ tabs2218 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18169856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2218
def bits2219 : ℕ := eval% primeBits 8192 18178048 sieveRows flagsBase
def tab2219 : ℕ := eval% bytePrefixes bits2219 0 1024
theorem raw2219 : primeBits 8192 18178048 sieveRows flagsBase=bits2219 := by decide +kernel
theorem tabs2219 : tab2219=bytePrefixes bits2219 0 1024 := by decide +kernel
def leaf2219 : CountRange 18178048 18186240 1161931 1162392 := by
  apply makeRange (bytes:=1024) (mask:=bits2219) (tab:=tab2219) _ tabs2219 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18178048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2219
def bits2220 : ℕ := eval% primeBits 8192 18186240 sieveRows flagsBase
def tab2220 : ℕ := eval% bytePrefixes bits2220 0 1024
theorem raw2220 : primeBits 8192 18186240 sieveRows flagsBase=bits2220 := by decide +kernel
theorem tabs2220 : tab2220=bytePrefixes bits2220 0 1024 := by decide +kernel
def leaf2220 : CountRange 18186240 18194432 1162392 1162883 := by
  apply makeRange (bytes:=1024) (mask:=bits2220) (tab:=tab2220) _ tabs2220 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18186240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2220
def bits2221 : ℕ := eval% primeBits 8192 18194432 sieveRows flagsBase
def tab2221 : ℕ := eval% bytePrefixes bits2221 0 1024
theorem raw2221 : primeBits 8192 18194432 sieveRows flagsBase=bits2221 := by decide +kernel
theorem tabs2221 : tab2221=bytePrefixes bits2221 0 1024 := by decide +kernel
def leaf2221 : CountRange 18194432 18202624 1162883 1163361 := by
  apply makeRange (bytes:=1024) (mask:=bits2221) (tab:=tab2221) _ tabs2221 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18194432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2221
def bits2222 : ℕ := eval% primeBits 8192 18202624 sieveRows flagsBase
def tab2222 : ℕ := eval% bytePrefixes bits2222 0 1024
theorem raw2222 : primeBits 8192 18202624 sieveRows flagsBase=bits2222 := by decide +kernel
theorem tabs2222 : tab2222=bytePrefixes bits2222 0 1024 := by decide +kernel
def leaf2222 : CountRange 18202624 18210816 1163361 1163843 := by
  apply makeRange (bytes:=1024) (mask:=bits2222) (tab:=tab2222) _ tabs2222 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18202624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2222
def bits2223 : ℕ := eval% primeBits 8192 18210816 sieveRows flagsBase
def tab2223 : ℕ := eval% bytePrefixes bits2223 0 1024
theorem raw2223 : primeBits 8192 18210816 sieveRows flagsBase=bits2223 := by decide +kernel
theorem tabs2223 : tab2223=bytePrefixes bits2223 0 1024 := by decide +kernel
def leaf2223 : CountRange 18210816 18219008 1163843 1164347 := by
  apply makeRange (bytes:=1024) (mask:=bits2223) (tab:=tab2223) _ tabs2223 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18210816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2223
def bits2224 : ℕ := eval% primeBits 8192 18219008 sieveRows flagsBase
def tab2224 : ℕ := eval% bytePrefixes bits2224 0 1024
theorem raw2224 : primeBits 8192 18219008 sieveRows flagsBase=bits2224 := by decide +kernel
theorem tabs2224 : tab2224=bytePrefixes bits2224 0 1024 := by decide +kernel
def leaf2224 : CountRange 18219008 18227200 1164347 1164832 := by
  apply makeRange (bytes:=1024) (mask:=bits2224) (tab:=tab2224) _ tabs2224 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18219008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2224
def bits2225 : ℕ := eval% primeBits 8192 18227200 sieveRows flagsBase
def tab2225 : ℕ := eval% bytePrefixes bits2225 0 1024
theorem raw2225 : primeBits 8192 18227200 sieveRows flagsBase=bits2225 := by decide +kernel
theorem tabs2225 : tab2225=bytePrefixes bits2225 0 1024 := by decide +kernel
def leaf2225 : CountRange 18227200 18235392 1164832 1165345 := by
  apply makeRange (bytes:=1024) (mask:=bits2225) (tab:=tab2225) _ tabs2225 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18227200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2225
def bits2226 : ℕ := eval% primeBits 8192 18235392 sieveRows flagsBase
def tab2226 : ℕ := eval% bytePrefixes bits2226 0 1024
theorem raw2226 : primeBits 8192 18235392 sieveRows flagsBase=bits2226 := by decide +kernel
theorem tabs2226 : tab2226=bytePrefixes bits2226 0 1024 := by decide +kernel
def leaf2226 : CountRange 18235392 18243584 1165345 1165875 := by
  apply makeRange (bytes:=1024) (mask:=bits2226) (tab:=tab2226) _ tabs2226 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18235392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2226
def bits2227 : ℕ := eval% primeBits 8192 18243584 sieveRows flagsBase
def tab2227 : ℕ := eval% bytePrefixes bits2227 0 1024
theorem raw2227 : primeBits 8192 18243584 sieveRows flagsBase=bits2227 := by decide +kernel
theorem tabs2227 : tab2227=bytePrefixes bits2227 0 1024 := by decide +kernel
def leaf2227 : CountRange 18243584 18251776 1165875 1166348 := by
  apply makeRange (bytes:=1024) (mask:=bits2227) (tab:=tab2227) _ tabs2227 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18243584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2227
def bits2228 : ℕ := eval% primeBits 8192 18251776 sieveRows flagsBase
def tab2228 : ℕ := eval% bytePrefixes bits2228 0 1024
theorem raw2228 : primeBits 8192 18251776 sieveRows flagsBase=bits2228 := by decide +kernel
theorem tabs2228 : tab2228=bytePrefixes bits2228 0 1024 := by decide +kernel
def leaf2228 : CountRange 18251776 18259968 1166348 1166844 := by
  apply makeRange (bytes:=1024) (mask:=bits2228) (tab:=tab2228) _ tabs2228 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18251776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2228
def bits2229 : ℕ := eval% primeBits 8192 18259968 sieveRows flagsBase
def tab2229 : ℕ := eval% bytePrefixes bits2229 0 1024
theorem raw2229 : primeBits 8192 18259968 sieveRows flagsBase=bits2229 := by decide +kernel
theorem tabs2229 : tab2229=bytePrefixes bits2229 0 1024 := by decide +kernel
def leaf2229 : CountRange 18259968 18268160 1166844 1167360 := by
  apply makeRange (bytes:=1024) (mask:=bits2229) (tab:=tab2229) _ tabs2229 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18259968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2229
def bits2230 : ℕ := eval% primeBits 8192 18268160 sieveRows flagsBase
def tab2230 : ℕ := eval% bytePrefixes bits2230 0 1024
theorem raw2230 : primeBits 8192 18268160 sieveRows flagsBase=bits2230 := by decide +kernel
theorem tabs2230 : tab2230=bytePrefixes bits2230 0 1024 := by decide +kernel
def leaf2230 : CountRange 18268160 18276352 1167360 1167841 := by
  apply makeRange (bytes:=1024) (mask:=bits2230) (tab:=tab2230) _ tabs2230 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18268160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2230
def bits2231 : ℕ := eval% primeBits 8192 18276352 sieveRows flagsBase
def tab2231 : ℕ := eval% bytePrefixes bits2231 0 1024
theorem raw2231 : primeBits 8192 18276352 sieveRows flagsBase=bits2231 := by decide +kernel
theorem tabs2231 : tab2231=bytePrefixes bits2231 0 1024 := by decide +kernel
def leaf2231 : CountRange 18276352 18284544 1167841 1168344 := by
  apply makeRange (bytes:=1024) (mask:=bits2231) (tab:=tab2231) _ tabs2231 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18276352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2231
def bits2232 : ℕ := eval% primeBits 8192 18284544 sieveRows flagsBase
def tab2232 : ℕ := eval% bytePrefixes bits2232 0 1024
theorem raw2232 : primeBits 8192 18284544 sieveRows flagsBase=bits2232 := by decide +kernel
theorem tabs2232 : tab2232=bytePrefixes bits2232 0 1024 := by decide +kernel
def leaf2232 : CountRange 18284544 18292736 1168344 1168830 := by
  apply makeRange (bytes:=1024) (mask:=bits2232) (tab:=tab2232) _ tabs2232 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18284544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2232
def bits2233 : ℕ := eval% primeBits 8192 18292736 sieveRows flagsBase
def tab2233 : ℕ := eval% bytePrefixes bits2233 0 1024
theorem raw2233 : primeBits 8192 18292736 sieveRows flagsBase=bits2233 := by decide +kernel
theorem tabs2233 : tab2233=bytePrefixes bits2233 0 1024 := by decide +kernel
def leaf2233 : CountRange 18292736 18300928 1168830 1169319 := by
  apply makeRange (bytes:=1024) (mask:=bits2233) (tab:=tab2233) _ tabs2233 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18292736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2233
def bits2234 : ℕ := eval% primeBits 8192 18300928 sieveRows flagsBase
def tab2234 : ℕ := eval% bytePrefixes bits2234 0 1024
theorem raw2234 : primeBits 8192 18300928 sieveRows flagsBase=bits2234 := by decide +kernel
theorem tabs2234 : tab2234=bytePrefixes bits2234 0 1024 := by decide +kernel
def leaf2234 : CountRange 18300928 18309120 1169319 1169827 := by
  apply makeRange (bytes:=1024) (mask:=bits2234) (tab:=tab2234) _ tabs2234 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18300928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2234
def bits2235 : ℕ := eval% primeBits 8192 18309120 sieveRows flagsBase
def tab2235 : ℕ := eval% bytePrefixes bits2235 0 1024
theorem raw2235 : primeBits 8192 18309120 sieveRows flagsBase=bits2235 := by decide +kernel
theorem tabs2235 : tab2235=bytePrefixes bits2235 0 1024 := by decide +kernel
def leaf2235 : CountRange 18309120 18317312 1169827 1170317 := by
  apply makeRange (bytes:=1024) (mask:=bits2235) (tab:=tab2235) _ tabs2235 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18309120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2235
def bits2236 : ℕ := eval% primeBits 8192 18317312 sieveRows flagsBase
def tab2236 : ℕ := eval% bytePrefixes bits2236 0 1024
theorem raw2236 : primeBits 8192 18317312 sieveRows flagsBase=bits2236 := by decide +kernel
theorem tabs2236 : tab2236=bytePrefixes bits2236 0 1024 := by decide +kernel
def leaf2236 : CountRange 18317312 18325504 1170317 1170826 := by
  apply makeRange (bytes:=1024) (mask:=bits2236) (tab:=tab2236) _ tabs2236 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18317312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2236
def bits2237 : ℕ := eval% primeBits 8192 18325504 sieveRows flagsBase
def tab2237 : ℕ := eval% bytePrefixes bits2237 0 1024
theorem raw2237 : primeBits 8192 18325504 sieveRows flagsBase=bits2237 := by decide +kernel
theorem tabs2237 : tab2237=bytePrefixes bits2237 0 1024 := by decide +kernel
def leaf2237 : CountRange 18325504 18333696 1170826 1171312 := by
  apply makeRange (bytes:=1024) (mask:=bits2237) (tab:=tab2237) _ tabs2237 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18325504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2237
def bits2238 : ℕ := eval% primeBits 8192 18333696 sieveRows flagsBase
def tab2238 : ℕ := eval% bytePrefixes bits2238 0 1024
theorem raw2238 : primeBits 8192 18333696 sieveRows flagsBase=bits2238 := by decide +kernel
theorem tabs2238 : tab2238=bytePrefixes bits2238 0 1024 := by decide +kernel
def leaf2238 : CountRange 18333696 18341888 1171312 1171790 := by
  apply makeRange (bytes:=1024) (mask:=bits2238) (tab:=tab2238) _ tabs2238 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18333696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2238
def bits2239 : ℕ := eval% primeBits 8192 18341888 sieveRows flagsBase
def tab2239 : ℕ := eval% bytePrefixes bits2239 0 1024
theorem raw2239 : primeBits 8192 18341888 sieveRows flagsBase=bits2239 := by decide +kernel
theorem tabs2239 : tab2239=bytePrefixes bits2239 0 1024 := by decide +kernel
def leaf2239 : CountRange 18341888 18350080 1171790 1172267 := by
  apply makeRange (bytes:=1024) (mask:=bits2239) (tab:=tab2239) _ tabs2239 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18341888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2239
def group69 : CountRange 18087936 18350080 1156532 1172267 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2208 leaf2209) (joinRange leaf2210 leaf2211)) (joinRange (joinRange leaf2212 leaf2213) (joinRange leaf2214 leaf2215))) (joinRange (joinRange (joinRange leaf2216 leaf2217) (joinRange leaf2218 leaf2219)) (joinRange (joinRange leaf2220 leaf2221) (joinRange leaf2222 leaf2223)))) (joinRange (joinRange (joinRange (joinRange leaf2224 leaf2225) (joinRange leaf2226 leaf2227)) (joinRange (joinRange leaf2228 leaf2229) (joinRange leaf2230 leaf2231))) (joinRange (joinRange (joinRange leaf2232 leaf2233) (joinRange leaf2234 leaf2235)) (joinRange (joinRange leaf2236 leaf2237) (joinRange leaf2238 leaf2239)))))
end FiroozCount.R11
