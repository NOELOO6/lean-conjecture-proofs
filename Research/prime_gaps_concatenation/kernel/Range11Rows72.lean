import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2304 : ℕ := eval% primeBits 8192 18874368 sieveRows flagsBase
def tab2304 : ℕ := eval% bytePrefixes bits2304 0 1024
theorem raw2304 : primeBits 8192 18874368 sieveRows flagsBase=bits2304 := by decide +kernel
theorem tabs2304 : tab2304=bytePrefixes bits2304 0 1024 := by decide +kernel
def leaf2304 : CountRange 18874368 18882560 1203569 1204048 := by
  apply makeRange (bytes:=1024) (mask:=bits2304) (tab:=tab2304) _ tabs2304 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18874368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2304
def bits2305 : ℕ := eval% primeBits 8192 18882560 sieveRows flagsBase
def tab2305 : ℕ := eval% bytePrefixes bits2305 0 1024
theorem raw2305 : primeBits 8192 18882560 sieveRows flagsBase=bits2305 := by decide +kernel
theorem tabs2305 : tab2305=bytePrefixes bits2305 0 1024 := by decide +kernel
def leaf2305 : CountRange 18882560 18890752 1204048 1204508 := by
  apply makeRange (bytes:=1024) (mask:=bits2305) (tab:=tab2305) _ tabs2305 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18882560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2305
def bits2306 : ℕ := eval% primeBits 8192 18890752 sieveRows flagsBase
def tab2306 : ℕ := eval% bytePrefixes bits2306 0 1024
theorem raw2306 : primeBits 8192 18890752 sieveRows flagsBase=bits2306 := by decide +kernel
theorem tabs2306 : tab2306=bytePrefixes bits2306 0 1024 := by decide +kernel
def leaf2306 : CountRange 18890752 18898944 1204508 1205000 := by
  apply makeRange (bytes:=1024) (mask:=bits2306) (tab:=tab2306) _ tabs2306 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18890752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2306
def bits2307 : ℕ := eval% primeBits 8192 18898944 sieveRows flagsBase
def tab2307 : ℕ := eval% bytePrefixes bits2307 0 1024
theorem raw2307 : primeBits 8192 18898944 sieveRows flagsBase=bits2307 := by decide +kernel
theorem tabs2307 : tab2307=bytePrefixes bits2307 0 1024 := by decide +kernel
def leaf2307 : CountRange 18898944 18907136 1205000 1205448 := by
  apply makeRange (bytes:=1024) (mask:=bits2307) (tab:=tab2307) _ tabs2307 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18898944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2307
def bits2308 : ℕ := eval% primeBits 8192 18907136 sieveRows flagsBase
def tab2308 : ℕ := eval% bytePrefixes bits2308 0 1024
theorem raw2308 : primeBits 8192 18907136 sieveRows flagsBase=bits2308 := by decide +kernel
theorem tabs2308 : tab2308=bytePrefixes bits2308 0 1024 := by decide +kernel
def leaf2308 : CountRange 18907136 18915328 1205448 1205957 := by
  apply makeRange (bytes:=1024) (mask:=bits2308) (tab:=tab2308) _ tabs2308 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18907136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2308
def bits2309 : ℕ := eval% primeBits 8192 18915328 sieveRows flagsBase
def tab2309 : ℕ := eval% bytePrefixes bits2309 0 1024
theorem raw2309 : primeBits 8192 18915328 sieveRows flagsBase=bits2309 := by decide +kernel
theorem tabs2309 : tab2309=bytePrefixes bits2309 0 1024 := by decide +kernel
def leaf2309 : CountRange 18915328 18923520 1205957 1206450 := by
  apply makeRange (bytes:=1024) (mask:=bits2309) (tab:=tab2309) _ tabs2309 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18915328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2309
def bits2310 : ℕ := eval% primeBits 8192 18923520 sieveRows flagsBase
def tab2310 : ℕ := eval% bytePrefixes bits2310 0 1024
theorem raw2310 : primeBits 8192 18923520 sieveRows flagsBase=bits2310 := by decide +kernel
theorem tabs2310 : tab2310=bytePrefixes bits2310 0 1024 := by decide +kernel
def leaf2310 : CountRange 18923520 18931712 1206450 1206957 := by
  apply makeRange (bytes:=1024) (mask:=bits2310) (tab:=tab2310) _ tabs2310 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18923520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2310
def bits2311 : ℕ := eval% primeBits 8192 18931712 sieveRows flagsBase
def tab2311 : ℕ := eval% bytePrefixes bits2311 0 1024
theorem raw2311 : primeBits 8192 18931712 sieveRows flagsBase=bits2311 := by decide +kernel
theorem tabs2311 : tab2311=bytePrefixes bits2311 0 1024 := by decide +kernel
def leaf2311 : CountRange 18931712 18939904 1206957 1207463 := by
  apply makeRange (bytes:=1024) (mask:=bits2311) (tab:=tab2311) _ tabs2311 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18931712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2311
def bits2312 : ℕ := eval% primeBits 8192 18939904 sieveRows flagsBase
def tab2312 : ℕ := eval% bytePrefixes bits2312 0 1024
theorem raw2312 : primeBits 8192 18939904 sieveRows flagsBase=bits2312 := by decide +kernel
theorem tabs2312 : tab2312=bytePrefixes bits2312 0 1024 := by decide +kernel
def leaf2312 : CountRange 18939904 18948096 1207463 1207955 := by
  apply makeRange (bytes:=1024) (mask:=bits2312) (tab:=tab2312) _ tabs2312 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18939904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2312
def bits2313 : ℕ := eval% primeBits 8192 18948096 sieveRows flagsBase
def tab2313 : ℕ := eval% bytePrefixes bits2313 0 1024
theorem raw2313 : primeBits 8192 18948096 sieveRows flagsBase=bits2313 := by decide +kernel
theorem tabs2313 : tab2313=bytePrefixes bits2313 0 1024 := by decide +kernel
def leaf2313 : CountRange 18948096 18956288 1207955 1208438 := by
  apply makeRange (bytes:=1024) (mask:=bits2313) (tab:=tab2313) _ tabs2313 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18948096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2313
def bits2314 : ℕ := eval% primeBits 8192 18956288 sieveRows flagsBase
def tab2314 : ℕ := eval% bytePrefixes bits2314 0 1024
theorem raw2314 : primeBits 8192 18956288 sieveRows flagsBase=bits2314 := by decide +kernel
theorem tabs2314 : tab2314=bytePrefixes bits2314 0 1024 := by decide +kernel
def leaf2314 : CountRange 18956288 18964480 1208438 1208930 := by
  apply makeRange (bytes:=1024) (mask:=bits2314) (tab:=tab2314) _ tabs2314 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18956288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2314
def bits2315 : ℕ := eval% primeBits 8192 18964480 sieveRows flagsBase
def tab2315 : ℕ := eval% bytePrefixes bits2315 0 1024
theorem raw2315 : primeBits 8192 18964480 sieveRows flagsBase=bits2315 := by decide +kernel
theorem tabs2315 : tab2315=bytePrefixes bits2315 0 1024 := by decide +kernel
def leaf2315 : CountRange 18964480 18972672 1208930 1209406 := by
  apply makeRange (bytes:=1024) (mask:=bits2315) (tab:=tab2315) _ tabs2315 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18964480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2315
def bits2316 : ℕ := eval% primeBits 8192 18972672 sieveRows flagsBase
def tab2316 : ℕ := eval% bytePrefixes bits2316 0 1024
theorem raw2316 : primeBits 8192 18972672 sieveRows flagsBase=bits2316 := by decide +kernel
theorem tabs2316 : tab2316=bytePrefixes bits2316 0 1024 := by decide +kernel
def leaf2316 : CountRange 18972672 18980864 1209406 1209886 := by
  apply makeRange (bytes:=1024) (mask:=bits2316) (tab:=tab2316) _ tabs2316 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18972672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2316
def bits2317 : ℕ := eval% primeBits 8192 18980864 sieveRows flagsBase
def tab2317 : ℕ := eval% bytePrefixes bits2317 0 1024
theorem raw2317 : primeBits 8192 18980864 sieveRows flagsBase=bits2317 := by decide +kernel
theorem tabs2317 : tab2317=bytePrefixes bits2317 0 1024 := by decide +kernel
def leaf2317 : CountRange 18980864 18989056 1209886 1210399 := by
  apply makeRange (bytes:=1024) (mask:=bits2317) (tab:=tab2317) _ tabs2317 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18980864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2317
def bits2318 : ℕ := eval% primeBits 8192 18989056 sieveRows flagsBase
def tab2318 : ℕ := eval% bytePrefixes bits2318 0 1024
theorem raw2318 : primeBits 8192 18989056 sieveRows flagsBase=bits2318 := by decide +kernel
theorem tabs2318 : tab2318=bytePrefixes bits2318 0 1024 := by decide +kernel
def leaf2318 : CountRange 18989056 18997248 1210399 1210888 := by
  apply makeRange (bytes:=1024) (mask:=bits2318) (tab:=tab2318) _ tabs2318 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18989056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2318
def bits2319 : ℕ := eval% primeBits 8192 18997248 sieveRows flagsBase
def tab2319 : ℕ := eval% bytePrefixes bits2319 0 1024
theorem raw2319 : primeBits 8192 18997248 sieveRows flagsBase=bits2319 := by decide +kernel
theorem tabs2319 : tab2319=bytePrefixes bits2319 0 1024 := by decide +kernel
def leaf2319 : CountRange 18997248 19005440 1210888 1211364 := by
  apply makeRange (bytes:=1024) (mask:=bits2319) (tab:=tab2319) _ tabs2319 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18997248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2319
def bits2320 : ℕ := eval% primeBits 8192 19005440 sieveRows flagsBase
def tab2320 : ℕ := eval% bytePrefixes bits2320 0 1024
theorem raw2320 : primeBits 8192 19005440 sieveRows flagsBase=bits2320 := by decide +kernel
theorem tabs2320 : tab2320=bytePrefixes bits2320 0 1024 := by decide +kernel
def leaf2320 : CountRange 19005440 19013632 1211364 1211851 := by
  apply makeRange (bytes:=1024) (mask:=bits2320) (tab:=tab2320) _ tabs2320 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19005440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2320
def bits2321 : ℕ := eval% primeBits 8192 19013632 sieveRows flagsBase
def tab2321 : ℕ := eval% bytePrefixes bits2321 0 1024
theorem raw2321 : primeBits 8192 19013632 sieveRows flagsBase=bits2321 := by decide +kernel
theorem tabs2321 : tab2321=bytePrefixes bits2321 0 1024 := by decide +kernel
def leaf2321 : CountRange 19013632 19021824 1211851 1212326 := by
  apply makeRange (bytes:=1024) (mask:=bits2321) (tab:=tab2321) _ tabs2321 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19013632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2321
def bits2322 : ℕ := eval% primeBits 8192 19021824 sieveRows flagsBase
def tab2322 : ℕ := eval% bytePrefixes bits2322 0 1024
theorem raw2322 : primeBits 8192 19021824 sieveRows flagsBase=bits2322 := by decide +kernel
theorem tabs2322 : tab2322=bytePrefixes bits2322 0 1024 := by decide +kernel
def leaf2322 : CountRange 19021824 19030016 1212326 1212813 := by
  apply makeRange (bytes:=1024) (mask:=bits2322) (tab:=tab2322) _ tabs2322 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19021824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2322
def bits2323 : ℕ := eval% primeBits 8192 19030016 sieveRows flagsBase
def tab2323 : ℕ := eval% bytePrefixes bits2323 0 1024
theorem raw2323 : primeBits 8192 19030016 sieveRows flagsBase=bits2323 := by decide +kernel
theorem tabs2323 : tab2323=bytePrefixes bits2323 0 1024 := by decide +kernel
def leaf2323 : CountRange 19030016 19038208 1212813 1213312 := by
  apply makeRange (bytes:=1024) (mask:=bits2323) (tab:=tab2323) _ tabs2323 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19030016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2323
def bits2324 : ℕ := eval% primeBits 8192 19038208 sieveRows flagsBase
def tab2324 : ℕ := eval% bytePrefixes bits2324 0 1024
theorem raw2324 : primeBits 8192 19038208 sieveRows flagsBase=bits2324 := by decide +kernel
theorem tabs2324 : tab2324=bytePrefixes bits2324 0 1024 := by decide +kernel
def leaf2324 : CountRange 19038208 19046400 1213312 1213805 := by
  apply makeRange (bytes:=1024) (mask:=bits2324) (tab:=tab2324) _ tabs2324 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19038208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2324
def bits2325 : ℕ := eval% primeBits 8192 19046400 sieveRows flagsBase
def tab2325 : ℕ := eval% bytePrefixes bits2325 0 1024
theorem raw2325 : primeBits 8192 19046400 sieveRows flagsBase=bits2325 := by decide +kernel
theorem tabs2325 : tab2325=bytePrefixes bits2325 0 1024 := by decide +kernel
def leaf2325 : CountRange 19046400 19054592 1213805 1214296 := by
  apply makeRange (bytes:=1024) (mask:=bits2325) (tab:=tab2325) _ tabs2325 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19046400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2325
def bits2326 : ℕ := eval% primeBits 8192 19054592 sieveRows flagsBase
def tab2326 : ℕ := eval% bytePrefixes bits2326 0 1024
theorem raw2326 : primeBits 8192 19054592 sieveRows flagsBase=bits2326 := by decide +kernel
theorem tabs2326 : tab2326=bytePrefixes bits2326 0 1024 := by decide +kernel
def leaf2326 : CountRange 19054592 19062784 1214296 1214779 := by
  apply makeRange (bytes:=1024) (mask:=bits2326) (tab:=tab2326) _ tabs2326 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19054592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2326
def bits2327 : ℕ := eval% primeBits 8192 19062784 sieveRows flagsBase
def tab2327 : ℕ := eval% bytePrefixes bits2327 0 1024
theorem raw2327 : primeBits 8192 19062784 sieveRows flagsBase=bits2327 := by decide +kernel
theorem tabs2327 : tab2327=bytePrefixes bits2327 0 1024 := by decide +kernel
def leaf2327 : CountRange 19062784 19070976 1214779 1215249 := by
  apply makeRange (bytes:=1024) (mask:=bits2327) (tab:=tab2327) _ tabs2327 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19062784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2327
def bits2328 : ℕ := eval% primeBits 8192 19070976 sieveRows flagsBase
def tab2328 : ℕ := eval% bytePrefixes bits2328 0 1024
theorem raw2328 : primeBits 8192 19070976 sieveRows flagsBase=bits2328 := by decide +kernel
theorem tabs2328 : tab2328=bytePrefixes bits2328 0 1024 := by decide +kernel
def leaf2328 : CountRange 19070976 19079168 1215249 1215750 := by
  apply makeRange (bytes:=1024) (mask:=bits2328) (tab:=tab2328) _ tabs2328 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19070976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2328
def bits2329 : ℕ := eval% primeBits 8192 19079168 sieveRows flagsBase
def tab2329 : ℕ := eval% bytePrefixes bits2329 0 1024
theorem raw2329 : primeBits 8192 19079168 sieveRows flagsBase=bits2329 := by decide +kernel
theorem tabs2329 : tab2329=bytePrefixes bits2329 0 1024 := by decide +kernel
def leaf2329 : CountRange 19079168 19087360 1215750 1216250 := by
  apply makeRange (bytes:=1024) (mask:=bits2329) (tab:=tab2329) _ tabs2329 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19079168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2329
def bits2330 : ℕ := eval% primeBits 8192 19087360 sieveRows flagsBase
def tab2330 : ℕ := eval% bytePrefixes bits2330 0 1024
theorem raw2330 : primeBits 8192 19087360 sieveRows flagsBase=bits2330 := by decide +kernel
theorem tabs2330 : tab2330=bytePrefixes bits2330 0 1024 := by decide +kernel
def leaf2330 : CountRange 19087360 19095552 1216250 1216730 := by
  apply makeRange (bytes:=1024) (mask:=bits2330) (tab:=tab2330) _ tabs2330 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19087360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2330
def bits2331 : ℕ := eval% primeBits 8192 19095552 sieveRows flagsBase
def tab2331 : ℕ := eval% bytePrefixes bits2331 0 1024
theorem raw2331 : primeBits 8192 19095552 sieveRows flagsBase=bits2331 := by decide +kernel
theorem tabs2331 : tab2331=bytePrefixes bits2331 0 1024 := by decide +kernel
def leaf2331 : CountRange 19095552 19103744 1216730 1217195 := by
  apply makeRange (bytes:=1024) (mask:=bits2331) (tab:=tab2331) _ tabs2331 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19095552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2331
def bits2332 : ℕ := eval% primeBits 8192 19103744 sieveRows flagsBase
def tab2332 : ℕ := eval% bytePrefixes bits2332 0 1024
theorem raw2332 : primeBits 8192 19103744 sieveRows flagsBase=bits2332 := by decide +kernel
theorem tabs2332 : tab2332=bytePrefixes bits2332 0 1024 := by decide +kernel
def leaf2332 : CountRange 19103744 19111936 1217195 1217670 := by
  apply makeRange (bytes:=1024) (mask:=bits2332) (tab:=tab2332) _ tabs2332 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19103744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2332
def bits2333 : ℕ := eval% primeBits 8192 19111936 sieveRows flagsBase
def tab2333 : ℕ := eval% bytePrefixes bits2333 0 1024
theorem raw2333 : primeBits 8192 19111936 sieveRows flagsBase=bits2333 := by decide +kernel
theorem tabs2333 : tab2333=bytePrefixes bits2333 0 1024 := by decide +kernel
def leaf2333 : CountRange 19111936 19120128 1217670 1218176 := by
  apply makeRange (bytes:=1024) (mask:=bits2333) (tab:=tab2333) _ tabs2333 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19111936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2333
def bits2334 : ℕ := eval% primeBits 8192 19120128 sieveRows flagsBase
def tab2334 : ℕ := eval% bytePrefixes bits2334 0 1024
theorem raw2334 : primeBits 8192 19120128 sieveRows flagsBase=bits2334 := by decide +kernel
theorem tabs2334 : tab2334=bytePrefixes bits2334 0 1024 := by decide +kernel
def leaf2334 : CountRange 19120128 19128320 1218176 1218666 := by
  apply makeRange (bytes:=1024) (mask:=bits2334) (tab:=tab2334) _ tabs2334 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19120128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2334
def bits2335 : ℕ := eval% primeBits 8192 19128320 sieveRows flagsBase
def tab2335 : ℕ := eval% bytePrefixes bits2335 0 1024
theorem raw2335 : primeBits 8192 19128320 sieveRows flagsBase=bits2335 := by decide +kernel
theorem tabs2335 : tab2335=bytePrefixes bits2335 0 1024 := by decide +kernel
def leaf2335 : CountRange 19128320 19136512 1218666 1219173 := by
  apply makeRange (bytes:=1024) (mask:=bits2335) (tab:=tab2335) _ tabs2335 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19128320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2335
def group72 : CountRange 18874368 19136512 1203569 1219173 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2304 leaf2305) (joinRange leaf2306 leaf2307)) (joinRange (joinRange leaf2308 leaf2309) (joinRange leaf2310 leaf2311))) (joinRange (joinRange (joinRange leaf2312 leaf2313) (joinRange leaf2314 leaf2315)) (joinRange (joinRange leaf2316 leaf2317) (joinRange leaf2318 leaf2319)))) (joinRange (joinRange (joinRange (joinRange leaf2320 leaf2321) (joinRange leaf2322 leaf2323)) (joinRange (joinRange leaf2324 leaf2325) (joinRange leaf2326 leaf2327))) (joinRange (joinRange (joinRange leaf2328 leaf2329) (joinRange leaf2330 leaf2331)) (joinRange (joinRange leaf2332 leaf2333) (joinRange leaf2334 leaf2335)))))
end FiroozCount.R11
