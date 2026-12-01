import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2240 : ℕ := eval% primeBits 8192 18350080 sieveRows flagsBase
def tab2240 : ℕ := eval% bytePrefixes bits2240 0 1024
theorem raw2240 : primeBits 8192 18350080 sieveRows flagsBase=bits2240 := by decide +kernel
theorem tabs2240 : tab2240=bytePrefixes bits2240 0 1024 := by decide +kernel
def leaf2240 : CountRange 18350080 18358272 1172267 1172744 := by
  apply makeRange (bytes:=1024) (mask:=bits2240) (tab:=tab2240) _ tabs2240 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18350080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2240
def bits2241 : ℕ := eval% primeBits 8192 18358272 sieveRows flagsBase
def tab2241 : ℕ := eval% bytePrefixes bits2241 0 1024
theorem raw2241 : primeBits 8192 18358272 sieveRows flagsBase=bits2241 := by decide +kernel
theorem tabs2241 : tab2241=bytePrefixes bits2241 0 1024 := by decide +kernel
def leaf2241 : CountRange 18358272 18366464 1172744 1173213 := by
  apply makeRange (bytes:=1024) (mask:=bits2241) (tab:=tab2241) _ tabs2241 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18358272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2241
def bits2242 : ℕ := eval% primeBits 8192 18366464 sieveRows flagsBase
def tab2242 : ℕ := eval% bytePrefixes bits2242 0 1024
theorem raw2242 : primeBits 8192 18366464 sieveRows flagsBase=bits2242 := by decide +kernel
theorem tabs2242 : tab2242=bytePrefixes bits2242 0 1024 := by decide +kernel
def leaf2242 : CountRange 18366464 18374656 1173213 1173705 := by
  apply makeRange (bytes:=1024) (mask:=bits2242) (tab:=tab2242) _ tabs2242 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18366464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2242
def bits2243 : ℕ := eval% primeBits 8192 18374656 sieveRows flagsBase
def tab2243 : ℕ := eval% bytePrefixes bits2243 0 1024
theorem raw2243 : primeBits 8192 18374656 sieveRows flagsBase=bits2243 := by decide +kernel
theorem tabs2243 : tab2243=bytePrefixes bits2243 0 1024 := by decide +kernel
def leaf2243 : CountRange 18374656 18382848 1173705 1174199 := by
  apply makeRange (bytes:=1024) (mask:=bits2243) (tab:=tab2243) _ tabs2243 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18374656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2243
def bits2244 : ℕ := eval% primeBits 8192 18382848 sieveRows flagsBase
def tab2244 : ℕ := eval% bytePrefixes bits2244 0 1024
theorem raw2244 : primeBits 8192 18382848 sieveRows flagsBase=bits2244 := by decide +kernel
theorem tabs2244 : tab2244=bytePrefixes bits2244 0 1024 := by decide +kernel
def leaf2244 : CountRange 18382848 18391040 1174199 1174681 := by
  apply makeRange (bytes:=1024) (mask:=bits2244) (tab:=tab2244) _ tabs2244 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18382848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2244
def bits2245 : ℕ := eval% primeBits 8192 18391040 sieveRows flagsBase
def tab2245 : ℕ := eval% bytePrefixes bits2245 0 1024
theorem raw2245 : primeBits 8192 18391040 sieveRows flagsBase=bits2245 := by decide +kernel
theorem tabs2245 : tab2245=bytePrefixes bits2245 0 1024 := by decide +kernel
def leaf2245 : CountRange 18391040 18399232 1174681 1175174 := by
  apply makeRange (bytes:=1024) (mask:=bits2245) (tab:=tab2245) _ tabs2245 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18391040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2245
def bits2246 : ℕ := eval% primeBits 8192 18399232 sieveRows flagsBase
def tab2246 : ℕ := eval% bytePrefixes bits2246 0 1024
theorem raw2246 : primeBits 8192 18399232 sieveRows flagsBase=bits2246 := by decide +kernel
theorem tabs2246 : tab2246=bytePrefixes bits2246 0 1024 := by decide +kernel
def leaf2246 : CountRange 18399232 18407424 1175174 1175673 := by
  apply makeRange (bytes:=1024) (mask:=bits2246) (tab:=tab2246) _ tabs2246 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18399232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2246
def bits2247 : ℕ := eval% primeBits 8192 18407424 sieveRows flagsBase
def tab2247 : ℕ := eval% bytePrefixes bits2247 0 1024
theorem raw2247 : primeBits 8192 18407424 sieveRows flagsBase=bits2247 := by decide +kernel
theorem tabs2247 : tab2247=bytePrefixes bits2247 0 1024 := by decide +kernel
def leaf2247 : CountRange 18407424 18415616 1175673 1176176 := by
  apply makeRange (bytes:=1024) (mask:=bits2247) (tab:=tab2247) _ tabs2247 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18407424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2247
def bits2248 : ℕ := eval% primeBits 8192 18415616 sieveRows flagsBase
def tab2248 : ℕ := eval% bytePrefixes bits2248 0 1024
theorem raw2248 : primeBits 8192 18415616 sieveRows flagsBase=bits2248 := by decide +kernel
theorem tabs2248 : tab2248=bytePrefixes bits2248 0 1024 := by decide +kernel
def leaf2248 : CountRange 18415616 18423808 1176176 1176652 := by
  apply makeRange (bytes:=1024) (mask:=bits2248) (tab:=tab2248) _ tabs2248 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18415616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2248
def bits2249 : ℕ := eval% primeBits 8192 18423808 sieveRows flagsBase
def tab2249 : ℕ := eval% bytePrefixes bits2249 0 1024
theorem raw2249 : primeBits 8192 18423808 sieveRows flagsBase=bits2249 := by decide +kernel
theorem tabs2249 : tab2249=bytePrefixes bits2249 0 1024 := by decide +kernel
def leaf2249 : CountRange 18423808 18432000 1176652 1177129 := by
  apply makeRange (bytes:=1024) (mask:=bits2249) (tab:=tab2249) _ tabs2249 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18423808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2249
def bits2250 : ℕ := eval% primeBits 8192 18432000 sieveRows flagsBase
def tab2250 : ℕ := eval% bytePrefixes bits2250 0 1024
theorem raw2250 : primeBits 8192 18432000 sieveRows flagsBase=bits2250 := by decide +kernel
theorem tabs2250 : tab2250=bytePrefixes bits2250 0 1024 := by decide +kernel
def leaf2250 : CountRange 18432000 18440192 1177129 1177634 := by
  apply makeRange (bytes:=1024) (mask:=bits2250) (tab:=tab2250) _ tabs2250 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18432000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2250
def bits2251 : ℕ := eval% primeBits 8192 18440192 sieveRows flagsBase
def tab2251 : ℕ := eval% bytePrefixes bits2251 0 1024
theorem raw2251 : primeBits 8192 18440192 sieveRows flagsBase=bits2251 := by decide +kernel
theorem tabs2251 : tab2251=bytePrefixes bits2251 0 1024 := by decide +kernel
def leaf2251 : CountRange 18440192 18448384 1177634 1178125 := by
  apply makeRange (bytes:=1024) (mask:=bits2251) (tab:=tab2251) _ tabs2251 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18440192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2251
def bits2252 : ℕ := eval% primeBits 8192 18448384 sieveRows flagsBase
def tab2252 : ℕ := eval% bytePrefixes bits2252 0 1024
theorem raw2252 : primeBits 8192 18448384 sieveRows flagsBase=bits2252 := by decide +kernel
theorem tabs2252 : tab2252=bytePrefixes bits2252 0 1024 := by decide +kernel
def leaf2252 : CountRange 18448384 18456576 1178125 1178602 := by
  apply makeRange (bytes:=1024) (mask:=bits2252) (tab:=tab2252) _ tabs2252 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18448384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2252
def bits2253 : ℕ := eval% primeBits 8192 18456576 sieveRows flagsBase
def tab2253 : ℕ := eval% bytePrefixes bits2253 0 1024
theorem raw2253 : primeBits 8192 18456576 sieveRows flagsBase=bits2253 := by decide +kernel
theorem tabs2253 : tab2253=bytePrefixes bits2253 0 1024 := by decide +kernel
def leaf2253 : CountRange 18456576 18464768 1178602 1179105 := by
  apply makeRange (bytes:=1024) (mask:=bits2253) (tab:=tab2253) _ tabs2253 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18456576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2253
def bits2254 : ℕ := eval% primeBits 8192 18464768 sieveRows flagsBase
def tab2254 : ℕ := eval% bytePrefixes bits2254 0 1024
theorem raw2254 : primeBits 8192 18464768 sieveRows flagsBase=bits2254 := by decide +kernel
theorem tabs2254 : tab2254=bytePrefixes bits2254 0 1024 := by decide +kernel
def leaf2254 : CountRange 18464768 18472960 1179105 1179567 := by
  apply makeRange (bytes:=1024) (mask:=bits2254) (tab:=tab2254) _ tabs2254 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18464768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2254
def bits2255 : ℕ := eval% primeBits 8192 18472960 sieveRows flagsBase
def tab2255 : ℕ := eval% bytePrefixes bits2255 0 1024
theorem raw2255 : primeBits 8192 18472960 sieveRows flagsBase=bits2255 := by decide +kernel
theorem tabs2255 : tab2255=bytePrefixes bits2255 0 1024 := by decide +kernel
def leaf2255 : CountRange 18472960 18481152 1179567 1180048 := by
  apply makeRange (bytes:=1024) (mask:=bits2255) (tab:=tab2255) _ tabs2255 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18472960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2255
def bits2256 : ℕ := eval% primeBits 8192 18481152 sieveRows flagsBase
def tab2256 : ℕ := eval% bytePrefixes bits2256 0 1024
theorem raw2256 : primeBits 8192 18481152 sieveRows flagsBase=bits2256 := by decide +kernel
theorem tabs2256 : tab2256=bytePrefixes bits2256 0 1024 := by decide +kernel
def leaf2256 : CountRange 18481152 18489344 1180048 1180532 := by
  apply makeRange (bytes:=1024) (mask:=bits2256) (tab:=tab2256) _ tabs2256 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18481152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2256
def bits2257 : ℕ := eval% primeBits 8192 18489344 sieveRows flagsBase
def tab2257 : ℕ := eval% bytePrefixes bits2257 0 1024
theorem raw2257 : primeBits 8192 18489344 sieveRows flagsBase=bits2257 := by decide +kernel
theorem tabs2257 : tab2257=bytePrefixes bits2257 0 1024 := by decide +kernel
def leaf2257 : CountRange 18489344 18497536 1180532 1181012 := by
  apply makeRange (bytes:=1024) (mask:=bits2257) (tab:=tab2257) _ tabs2257 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18489344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2257
def bits2258 : ℕ := eval% primeBits 8192 18497536 sieveRows flagsBase
def tab2258 : ℕ := eval% bytePrefixes bits2258 0 1024
theorem raw2258 : primeBits 8192 18497536 sieveRows flagsBase=bits2258 := by decide +kernel
theorem tabs2258 : tab2258=bytePrefixes bits2258 0 1024 := by decide +kernel
def leaf2258 : CountRange 18497536 18505728 1181012 1181492 := by
  apply makeRange (bytes:=1024) (mask:=bits2258) (tab:=tab2258) _ tabs2258 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18497536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2258
def bits2259 : ℕ := eval% primeBits 8192 18505728 sieveRows flagsBase
def tab2259 : ℕ := eval% bytePrefixes bits2259 0 1024
theorem raw2259 : primeBits 8192 18505728 sieveRows flagsBase=bits2259 := by decide +kernel
theorem tabs2259 : tab2259=bytePrefixes bits2259 0 1024 := by decide +kernel
def leaf2259 : CountRange 18505728 18513920 1181492 1181967 := by
  apply makeRange (bytes:=1024) (mask:=bits2259) (tab:=tab2259) _ tabs2259 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18505728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2259
def bits2260 : ℕ := eval% primeBits 8192 18513920 sieveRows flagsBase
def tab2260 : ℕ := eval% bytePrefixes bits2260 0 1024
theorem raw2260 : primeBits 8192 18513920 sieveRows flagsBase=bits2260 := by decide +kernel
theorem tabs2260 : tab2260=bytePrefixes bits2260 0 1024 := by decide +kernel
def leaf2260 : CountRange 18513920 18522112 1181967 1182460 := by
  apply makeRange (bytes:=1024) (mask:=bits2260) (tab:=tab2260) _ tabs2260 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18513920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2260
def bits2261 : ℕ := eval% primeBits 8192 18522112 sieveRows flagsBase
def tab2261 : ℕ := eval% bytePrefixes bits2261 0 1024
theorem raw2261 : primeBits 8192 18522112 sieveRows flagsBase=bits2261 := by decide +kernel
theorem tabs2261 : tab2261=bytePrefixes bits2261 0 1024 := by decide +kernel
def leaf2261 : CountRange 18522112 18530304 1182460 1182957 := by
  apply makeRange (bytes:=1024) (mask:=bits2261) (tab:=tab2261) _ tabs2261 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18522112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2261
def bits2262 : ℕ := eval% primeBits 8192 18530304 sieveRows flagsBase
def tab2262 : ℕ := eval% bytePrefixes bits2262 0 1024
theorem raw2262 : primeBits 8192 18530304 sieveRows flagsBase=bits2262 := by decide +kernel
theorem tabs2262 : tab2262=bytePrefixes bits2262 0 1024 := by decide +kernel
def leaf2262 : CountRange 18530304 18538496 1182957 1183444 := by
  apply makeRange (bytes:=1024) (mask:=bits2262) (tab:=tab2262) _ tabs2262 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18530304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2262
def bits2263 : ℕ := eval% primeBits 8192 18538496 sieveRows flagsBase
def tab2263 : ℕ := eval% bytePrefixes bits2263 0 1024
theorem raw2263 : primeBits 8192 18538496 sieveRows flagsBase=bits2263 := by decide +kernel
theorem tabs2263 : tab2263=bytePrefixes bits2263 0 1024 := by decide +kernel
def leaf2263 : CountRange 18538496 18546688 1183444 1183937 := by
  apply makeRange (bytes:=1024) (mask:=bits2263) (tab:=tab2263) _ tabs2263 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18538496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2263
def bits2264 : ℕ := eval% primeBits 8192 18546688 sieveRows flagsBase
def tab2264 : ℕ := eval% bytePrefixes bits2264 0 1024
theorem raw2264 : primeBits 8192 18546688 sieveRows flagsBase=bits2264 := by decide +kernel
theorem tabs2264 : tab2264=bytePrefixes bits2264 0 1024 := by decide +kernel
def leaf2264 : CountRange 18546688 18554880 1183937 1184428 := by
  apply makeRange (bytes:=1024) (mask:=bits2264) (tab:=tab2264) _ tabs2264 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18546688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2264
def bits2265 : ℕ := eval% primeBits 8192 18554880 sieveRows flagsBase
def tab2265 : ℕ := eval% bytePrefixes bits2265 0 1024
theorem raw2265 : primeBits 8192 18554880 sieveRows flagsBase=bits2265 := by decide +kernel
theorem tabs2265 : tab2265=bytePrefixes bits2265 0 1024 := by decide +kernel
def leaf2265 : CountRange 18554880 18563072 1184428 1184904 := by
  apply makeRange (bytes:=1024) (mask:=bits2265) (tab:=tab2265) _ tabs2265 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18554880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2265
def bits2266 : ℕ := eval% primeBits 8192 18563072 sieveRows flagsBase
def tab2266 : ℕ := eval% bytePrefixes bits2266 0 1024
theorem raw2266 : primeBits 8192 18563072 sieveRows flagsBase=bits2266 := by decide +kernel
theorem tabs2266 : tab2266=bytePrefixes bits2266 0 1024 := by decide +kernel
def leaf2266 : CountRange 18563072 18571264 1184904 1185413 := by
  apply makeRange (bytes:=1024) (mask:=bits2266) (tab:=tab2266) _ tabs2266 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18563072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2266
def bits2267 : ℕ := eval% primeBits 8192 18571264 sieveRows flagsBase
def tab2267 : ℕ := eval% bytePrefixes bits2267 0 1024
theorem raw2267 : primeBits 8192 18571264 sieveRows flagsBase=bits2267 := by decide +kernel
theorem tabs2267 : tab2267=bytePrefixes bits2267 0 1024 := by decide +kernel
def leaf2267 : CountRange 18571264 18579456 1185413 1185889 := by
  apply makeRange (bytes:=1024) (mask:=bits2267) (tab:=tab2267) _ tabs2267 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18571264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2267
def bits2268 : ℕ := eval% primeBits 8192 18579456 sieveRows flagsBase
def tab2268 : ℕ := eval% bytePrefixes bits2268 0 1024
theorem raw2268 : primeBits 8192 18579456 sieveRows flagsBase=bits2268 := by decide +kernel
theorem tabs2268 : tab2268=bytePrefixes bits2268 0 1024 := by decide +kernel
def leaf2268 : CountRange 18579456 18587648 1185889 1186400 := by
  apply makeRange (bytes:=1024) (mask:=bits2268) (tab:=tab2268) _ tabs2268 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18579456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2268
def bits2269 : ℕ := eval% primeBits 8192 18587648 sieveRows flagsBase
def tab2269 : ℕ := eval% bytePrefixes bits2269 0 1024
theorem raw2269 : primeBits 8192 18587648 sieveRows flagsBase=bits2269 := by decide +kernel
theorem tabs2269 : tab2269=bytePrefixes bits2269 0 1024 := by decide +kernel
def leaf2269 : CountRange 18587648 18595840 1186400 1186903 := by
  apply makeRange (bytes:=1024) (mask:=bits2269) (tab:=tab2269) _ tabs2269 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18587648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2269
def bits2270 : ℕ := eval% primeBits 8192 18595840 sieveRows flagsBase
def tab2270 : ℕ := eval% bytePrefixes bits2270 0 1024
theorem raw2270 : primeBits 8192 18595840 sieveRows flagsBase=bits2270 := by decide +kernel
theorem tabs2270 : tab2270=bytePrefixes bits2270 0 1024 := by decide +kernel
def leaf2270 : CountRange 18595840 18604032 1186903 1187385 := by
  apply makeRange (bytes:=1024) (mask:=bits2270) (tab:=tab2270) _ tabs2270 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18595840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2270
def bits2271 : ℕ := eval% primeBits 8192 18604032 sieveRows flagsBase
def tab2271 : ℕ := eval% bytePrefixes bits2271 0 1024
theorem raw2271 : primeBits 8192 18604032 sieveRows flagsBase=bits2271 := by decide +kernel
theorem tabs2271 : tab2271=bytePrefixes bits2271 0 1024 := by decide +kernel
def leaf2271 : CountRange 18604032 18612224 1187385 1187884 := by
  apply makeRange (bytes:=1024) (mask:=bits2271) (tab:=tab2271) _ tabs2271 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18604032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2271
def group70 : CountRange 18350080 18612224 1172267 1187884 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2240 leaf2241) (joinRange leaf2242 leaf2243)) (joinRange (joinRange leaf2244 leaf2245) (joinRange leaf2246 leaf2247))) (joinRange (joinRange (joinRange leaf2248 leaf2249) (joinRange leaf2250 leaf2251)) (joinRange (joinRange leaf2252 leaf2253) (joinRange leaf2254 leaf2255)))) (joinRange (joinRange (joinRange (joinRange leaf2256 leaf2257) (joinRange leaf2258 leaf2259)) (joinRange (joinRange leaf2260 leaf2261) (joinRange leaf2262 leaf2263))) (joinRange (joinRange (joinRange leaf2264 leaf2265) (joinRange leaf2266 leaf2267)) (joinRange (joinRange leaf2268 leaf2269) (joinRange leaf2270 leaf2271)))))
end FiroozCount.R11
