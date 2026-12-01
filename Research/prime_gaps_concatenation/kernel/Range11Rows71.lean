import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2272 : ℕ := eval% primeBits 8192 18612224 sieveRows flagsBase
def tab2272 : ℕ := eval% bytePrefixes bits2272 0 1024
theorem raw2272 : primeBits 8192 18612224 sieveRows flagsBase=bits2272 := by decide +kernel
theorem tabs2272 : tab2272=bytePrefixes bits2272 0 1024 := by decide +kernel
def leaf2272 : CountRange 18612224 18620416 1187884 1188366 := by
  apply makeRange (bytes:=1024) (mask:=bits2272) (tab:=tab2272) _ tabs2272 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18612224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2272
def bits2273 : ℕ := eval% primeBits 8192 18620416 sieveRows flagsBase
def tab2273 : ℕ := eval% bytePrefixes bits2273 0 1024
theorem raw2273 : primeBits 8192 18620416 sieveRows flagsBase=bits2273 := by decide +kernel
theorem tabs2273 : tab2273=bytePrefixes bits2273 0 1024 := by decide +kernel
def leaf2273 : CountRange 18620416 18628608 1188366 1188872 := by
  apply makeRange (bytes:=1024) (mask:=bits2273) (tab:=tab2273) _ tabs2273 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18620416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2273
def bits2274 : ℕ := eval% primeBits 8192 18628608 sieveRows flagsBase
def tab2274 : ℕ := eval% bytePrefixes bits2274 0 1024
theorem raw2274 : primeBits 8192 18628608 sieveRows flagsBase=bits2274 := by decide +kernel
theorem tabs2274 : tab2274=bytePrefixes bits2274 0 1024 := by decide +kernel
def leaf2274 : CountRange 18628608 18636800 1188872 1189355 := by
  apply makeRange (bytes:=1024) (mask:=bits2274) (tab:=tab2274) _ tabs2274 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18628608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2274
def bits2275 : ℕ := eval% primeBits 8192 18636800 sieveRows flagsBase
def tab2275 : ℕ := eval% bytePrefixes bits2275 0 1024
theorem raw2275 : primeBits 8192 18636800 sieveRows flagsBase=bits2275 := by decide +kernel
theorem tabs2275 : tab2275=bytePrefixes bits2275 0 1024 := by decide +kernel
def leaf2275 : CountRange 18636800 18644992 1189355 1189847 := by
  apply makeRange (bytes:=1024) (mask:=bits2275) (tab:=tab2275) _ tabs2275 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18636800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2275
def bits2276 : ℕ := eval% primeBits 8192 18644992 sieveRows flagsBase
def tab2276 : ℕ := eval% bytePrefixes bits2276 0 1024
theorem raw2276 : primeBits 8192 18644992 sieveRows flagsBase=bits2276 := by decide +kernel
theorem tabs2276 : tab2276=bytePrefixes bits2276 0 1024 := by decide +kernel
def leaf2276 : CountRange 18644992 18653184 1189847 1190366 := by
  apply makeRange (bytes:=1024) (mask:=bits2276) (tab:=tab2276) _ tabs2276 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18644992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2276
def bits2277 : ℕ := eval% primeBits 8192 18653184 sieveRows flagsBase
def tab2277 : ℕ := eval% bytePrefixes bits2277 0 1024
theorem raw2277 : primeBits 8192 18653184 sieveRows flagsBase=bits2277 := by decide +kernel
theorem tabs2277 : tab2277=bytePrefixes bits2277 0 1024 := by decide +kernel
def leaf2277 : CountRange 18653184 18661376 1190366 1190858 := by
  apply makeRange (bytes:=1024) (mask:=bits2277) (tab:=tab2277) _ tabs2277 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18653184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2277
def bits2278 : ℕ := eval% primeBits 8192 18661376 sieveRows flagsBase
def tab2278 : ℕ := eval% bytePrefixes bits2278 0 1024
theorem raw2278 : primeBits 8192 18661376 sieveRows flagsBase=bits2278 := by decide +kernel
theorem tabs2278 : tab2278=bytePrefixes bits2278 0 1024 := by decide +kernel
def leaf2278 : CountRange 18661376 18669568 1190858 1191348 := by
  apply makeRange (bytes:=1024) (mask:=bits2278) (tab:=tab2278) _ tabs2278 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18661376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2278
def bits2279 : ℕ := eval% primeBits 8192 18669568 sieveRows flagsBase
def tab2279 : ℕ := eval% bytePrefixes bits2279 0 1024
theorem raw2279 : primeBits 8192 18669568 sieveRows flagsBase=bits2279 := by decide +kernel
theorem tabs2279 : tab2279=bytePrefixes bits2279 0 1024 := by decide +kernel
def leaf2279 : CountRange 18669568 18677760 1191348 1191830 := by
  apply makeRange (bytes:=1024) (mask:=bits2279) (tab:=tab2279) _ tabs2279 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18669568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2279
def bits2280 : ℕ := eval% primeBits 8192 18677760 sieveRows flagsBase
def tab2280 : ℕ := eval% bytePrefixes bits2280 0 1024
theorem raw2280 : primeBits 8192 18677760 sieveRows flagsBase=bits2280 := by decide +kernel
theorem tabs2280 : tab2280=bytePrefixes bits2280 0 1024 := by decide +kernel
def leaf2280 : CountRange 18677760 18685952 1191830 1192301 := by
  apply makeRange (bytes:=1024) (mask:=bits2280) (tab:=tab2280) _ tabs2280 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18677760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2280
def bits2281 : ℕ := eval% primeBits 8192 18685952 sieveRows flagsBase
def tab2281 : ℕ := eval% bytePrefixes bits2281 0 1024
theorem raw2281 : primeBits 8192 18685952 sieveRows flagsBase=bits2281 := by decide +kernel
theorem tabs2281 : tab2281=bytePrefixes bits2281 0 1024 := by decide +kernel
def leaf2281 : CountRange 18685952 18694144 1192301 1192777 := by
  apply makeRange (bytes:=1024) (mask:=bits2281) (tab:=tab2281) _ tabs2281 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18685952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2281
def bits2282 : ℕ := eval% primeBits 8192 18694144 sieveRows flagsBase
def tab2282 : ℕ := eval% bytePrefixes bits2282 0 1024
theorem raw2282 : primeBits 8192 18694144 sieveRows flagsBase=bits2282 := by decide +kernel
theorem tabs2282 : tab2282=bytePrefixes bits2282 0 1024 := by decide +kernel
def leaf2282 : CountRange 18694144 18702336 1192777 1193255 := by
  apply makeRange (bytes:=1024) (mask:=bits2282) (tab:=tab2282) _ tabs2282 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18694144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2282
def bits2283 : ℕ := eval% primeBits 8192 18702336 sieveRows flagsBase
def tab2283 : ℕ := eval% bytePrefixes bits2283 0 1024
theorem raw2283 : primeBits 8192 18702336 sieveRows flagsBase=bits2283 := by decide +kernel
theorem tabs2283 : tab2283=bytePrefixes bits2283 0 1024 := by decide +kernel
def leaf2283 : CountRange 18702336 18710528 1193255 1193753 := by
  apply makeRange (bytes:=1024) (mask:=bits2283) (tab:=tab2283) _ tabs2283 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18702336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2283
def bits2284 : ℕ := eval% primeBits 8192 18710528 sieveRows flagsBase
def tab2284 : ℕ := eval% bytePrefixes bits2284 0 1024
theorem raw2284 : primeBits 8192 18710528 sieveRows flagsBase=bits2284 := by decide +kernel
theorem tabs2284 : tab2284=bytePrefixes bits2284 0 1024 := by decide +kernel
def leaf2284 : CountRange 18710528 18718720 1193753 1194240 := by
  apply makeRange (bytes:=1024) (mask:=bits2284) (tab:=tab2284) _ tabs2284 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18710528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2284
def bits2285 : ℕ := eval% primeBits 8192 18718720 sieveRows flagsBase
def tab2285 : ℕ := eval% bytePrefixes bits2285 0 1024
theorem raw2285 : primeBits 8192 18718720 sieveRows flagsBase=bits2285 := by decide +kernel
theorem tabs2285 : tab2285=bytePrefixes bits2285 0 1024 := by decide +kernel
def leaf2285 : CountRange 18718720 18726912 1194240 1194724 := by
  apply makeRange (bytes:=1024) (mask:=bits2285) (tab:=tab2285) _ tabs2285 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18718720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2285
def bits2286 : ℕ := eval% primeBits 8192 18726912 sieveRows flagsBase
def tab2286 : ℕ := eval% bytePrefixes bits2286 0 1024
theorem raw2286 : primeBits 8192 18726912 sieveRows flagsBase=bits2286 := by decide +kernel
theorem tabs2286 : tab2286=bytePrefixes bits2286 0 1024 := by decide +kernel
def leaf2286 : CountRange 18726912 18735104 1194724 1195235 := by
  apply makeRange (bytes:=1024) (mask:=bits2286) (tab:=tab2286) _ tabs2286 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18726912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2286
def bits2287 : ℕ := eval% primeBits 8192 18735104 sieveRows flagsBase
def tab2287 : ℕ := eval% bytePrefixes bits2287 0 1024
theorem raw2287 : primeBits 8192 18735104 sieveRows flagsBase=bits2287 := by decide +kernel
theorem tabs2287 : tab2287=bytePrefixes bits2287 0 1024 := by decide +kernel
def leaf2287 : CountRange 18735104 18743296 1195235 1195741 := by
  apply makeRange (bytes:=1024) (mask:=bits2287) (tab:=tab2287) _ tabs2287 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18735104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2287
def bits2288 : ℕ := eval% primeBits 8192 18743296 sieveRows flagsBase
def tab2288 : ℕ := eval% bytePrefixes bits2288 0 1024
theorem raw2288 : primeBits 8192 18743296 sieveRows flagsBase=bits2288 := by decide +kernel
theorem tabs2288 : tab2288=bytePrefixes bits2288 0 1024 := by decide +kernel
def leaf2288 : CountRange 18743296 18751488 1195741 1196209 := by
  apply makeRange (bytes:=1024) (mask:=bits2288) (tab:=tab2288) _ tabs2288 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18743296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2288
def bits2289 : ℕ := eval% primeBits 8192 18751488 sieveRows flagsBase
def tab2289 : ℕ := eval% bytePrefixes bits2289 0 1024
theorem raw2289 : primeBits 8192 18751488 sieveRows flagsBase=bits2289 := by decide +kernel
theorem tabs2289 : tab2289=bytePrefixes bits2289 0 1024 := by decide +kernel
def leaf2289 : CountRange 18751488 18759680 1196209 1196709 := by
  apply makeRange (bytes:=1024) (mask:=bits2289) (tab:=tab2289) _ tabs2289 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18751488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2289
def bits2290 : ℕ := eval% primeBits 8192 18759680 sieveRows flagsBase
def tab2290 : ℕ := eval% bytePrefixes bits2290 0 1024
theorem raw2290 : primeBits 8192 18759680 sieveRows flagsBase=bits2290 := by decide +kernel
theorem tabs2290 : tab2290=bytePrefixes bits2290 0 1024 := by decide +kernel
def leaf2290 : CountRange 18759680 18767872 1196709 1197212 := by
  apply makeRange (bytes:=1024) (mask:=bits2290) (tab:=tab2290) _ tabs2290 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18759680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2290
def bits2291 : ℕ := eval% primeBits 8192 18767872 sieveRows flagsBase
def tab2291 : ℕ := eval% bytePrefixes bits2291 0 1024
theorem raw2291 : primeBits 8192 18767872 sieveRows flagsBase=bits2291 := by decide +kernel
theorem tabs2291 : tab2291=bytePrefixes bits2291 0 1024 := by decide +kernel
def leaf2291 : CountRange 18767872 18776064 1197212 1197704 := by
  apply makeRange (bytes:=1024) (mask:=bits2291) (tab:=tab2291) _ tabs2291 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18767872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2291
def bits2292 : ℕ := eval% primeBits 8192 18776064 sieveRows flagsBase
def tab2292 : ℕ := eval% bytePrefixes bits2292 0 1024
theorem raw2292 : primeBits 8192 18776064 sieveRows flagsBase=bits2292 := by decide +kernel
theorem tabs2292 : tab2292=bytePrefixes bits2292 0 1024 := by decide +kernel
def leaf2292 : CountRange 18776064 18784256 1197704 1198178 := by
  apply makeRange (bytes:=1024) (mask:=bits2292) (tab:=tab2292) _ tabs2292 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18776064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2292
def bits2293 : ℕ := eval% primeBits 8192 18784256 sieveRows flagsBase
def tab2293 : ℕ := eval% bytePrefixes bits2293 0 1024
theorem raw2293 : primeBits 8192 18784256 sieveRows flagsBase=bits2293 := by decide +kernel
theorem tabs2293 : tab2293=bytePrefixes bits2293 0 1024 := by decide +kernel
def leaf2293 : CountRange 18784256 18792448 1198178 1198682 := by
  apply makeRange (bytes:=1024) (mask:=bits2293) (tab:=tab2293) _ tabs2293 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18784256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2293
def bits2294 : ℕ := eval% primeBits 8192 18792448 sieveRows flagsBase
def tab2294 : ℕ := eval% bytePrefixes bits2294 0 1024
theorem raw2294 : primeBits 8192 18792448 sieveRows flagsBase=bits2294 := by decide +kernel
theorem tabs2294 : tab2294=bytePrefixes bits2294 0 1024 := by decide +kernel
def leaf2294 : CountRange 18792448 18800640 1198682 1199141 := by
  apply makeRange (bytes:=1024) (mask:=bits2294) (tab:=tab2294) _ tabs2294 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18792448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2294
def bits2295 : ℕ := eval% primeBits 8192 18800640 sieveRows flagsBase
def tab2295 : ℕ := eval% bytePrefixes bits2295 0 1024
theorem raw2295 : primeBits 8192 18800640 sieveRows flagsBase=bits2295 := by decide +kernel
theorem tabs2295 : tab2295=bytePrefixes bits2295 0 1024 := by decide +kernel
def leaf2295 : CountRange 18800640 18808832 1199141 1199626 := by
  apply makeRange (bytes:=1024) (mask:=bits2295) (tab:=tab2295) _ tabs2295 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18800640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2295
def bits2296 : ℕ := eval% primeBits 8192 18808832 sieveRows flagsBase
def tab2296 : ℕ := eval% bytePrefixes bits2296 0 1024
theorem raw2296 : primeBits 8192 18808832 sieveRows flagsBase=bits2296 := by decide +kernel
theorem tabs2296 : tab2296=bytePrefixes bits2296 0 1024 := by decide +kernel
def leaf2296 : CountRange 18808832 18817024 1199626 1200108 := by
  apply makeRange (bytes:=1024) (mask:=bits2296) (tab:=tab2296) _ tabs2296 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18808832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2296
def bits2297 : ℕ := eval% primeBits 8192 18817024 sieveRows flagsBase
def tab2297 : ℕ := eval% bytePrefixes bits2297 0 1024
theorem raw2297 : primeBits 8192 18817024 sieveRows flagsBase=bits2297 := by decide +kernel
theorem tabs2297 : tab2297=bytePrefixes bits2297 0 1024 := by decide +kernel
def leaf2297 : CountRange 18817024 18825216 1200108 1200597 := by
  apply makeRange (bytes:=1024) (mask:=bits2297) (tab:=tab2297) _ tabs2297 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18817024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2297
def bits2298 : ℕ := eval% primeBits 8192 18825216 sieveRows flagsBase
def tab2298 : ℕ := eval% bytePrefixes bits2298 0 1024
theorem raw2298 : primeBits 8192 18825216 sieveRows flagsBase=bits2298 := by decide +kernel
theorem tabs2298 : tab2298=bytePrefixes bits2298 0 1024 := by decide +kernel
def leaf2298 : CountRange 18825216 18833408 1200597 1201087 := by
  apply makeRange (bytes:=1024) (mask:=bits2298) (tab:=tab2298) _ tabs2298 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18825216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2298
def bits2299 : ℕ := eval% primeBits 8192 18833408 sieveRows flagsBase
def tab2299 : ℕ := eval% bytePrefixes bits2299 0 1024
theorem raw2299 : primeBits 8192 18833408 sieveRows flagsBase=bits2299 := by decide +kernel
theorem tabs2299 : tab2299=bytePrefixes bits2299 0 1024 := by decide +kernel
def leaf2299 : CountRange 18833408 18841600 1201087 1201590 := by
  apply makeRange (bytes:=1024) (mask:=bits2299) (tab:=tab2299) _ tabs2299 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18833408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2299
def bits2300 : ℕ := eval% primeBits 8192 18841600 sieveRows flagsBase
def tab2300 : ℕ := eval% bytePrefixes bits2300 0 1024
theorem raw2300 : primeBits 8192 18841600 sieveRows flagsBase=bits2300 := by decide +kernel
theorem tabs2300 : tab2300=bytePrefixes bits2300 0 1024 := by decide +kernel
def leaf2300 : CountRange 18841600 18849792 1201590 1202070 := by
  apply makeRange (bytes:=1024) (mask:=bits2300) (tab:=tab2300) _ tabs2300 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18841600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2300
def bits2301 : ℕ := eval% primeBits 8192 18849792 sieveRows flagsBase
def tab2301 : ℕ := eval% bytePrefixes bits2301 0 1024
theorem raw2301 : primeBits 8192 18849792 sieveRows flagsBase=bits2301 := by decide +kernel
theorem tabs2301 : tab2301=bytePrefixes bits2301 0 1024 := by decide +kernel
def leaf2301 : CountRange 18849792 18857984 1202070 1202576 := by
  apply makeRange (bytes:=1024) (mask:=bits2301) (tab:=tab2301) _ tabs2301 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18849792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2301
def bits2302 : ℕ := eval% primeBits 8192 18857984 sieveRows flagsBase
def tab2302 : ℕ := eval% bytePrefixes bits2302 0 1024
theorem raw2302 : primeBits 8192 18857984 sieveRows flagsBase=bits2302 := by decide +kernel
theorem tabs2302 : tab2302=bytePrefixes bits2302 0 1024 := by decide +kernel
def leaf2302 : CountRange 18857984 18866176 1202576 1203063 := by
  apply makeRange (bytes:=1024) (mask:=bits2302) (tab:=tab2302) _ tabs2302 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18857984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2302
def bits2303 : ℕ := eval% primeBits 8192 18866176 sieveRows flagsBase
def tab2303 : ℕ := eval% bytePrefixes bits2303 0 1024
theorem raw2303 : primeBits 8192 18866176 sieveRows flagsBase=bits2303 := by decide +kernel
theorem tabs2303 : tab2303=bytePrefixes bits2303 0 1024 := by decide +kernel
def leaf2303 : CountRange 18866176 18874368 1203063 1203569 := by
  apply makeRange (bytes:=1024) (mask:=bits2303) (tab:=tab2303) _ tabs2303 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=18866176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2303
def group71 : CountRange 18612224 18874368 1187884 1203569 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2272 leaf2273) (joinRange leaf2274 leaf2275)) (joinRange (joinRange leaf2276 leaf2277) (joinRange leaf2278 leaf2279))) (joinRange (joinRange (joinRange leaf2280 leaf2281) (joinRange leaf2282 leaf2283)) (joinRange (joinRange leaf2284 leaf2285) (joinRange leaf2286 leaf2287)))) (joinRange (joinRange (joinRange (joinRange leaf2288 leaf2289) (joinRange leaf2290 leaf2291)) (joinRange (joinRange leaf2292 leaf2293) (joinRange leaf2294 leaf2295))) (joinRange (joinRange (joinRange leaf2296 leaf2297) (joinRange leaf2298 leaf2299)) (joinRange (joinRange leaf2300 leaf2301) (joinRange leaf2302 leaf2303)))))
end FiroozCount.R11
