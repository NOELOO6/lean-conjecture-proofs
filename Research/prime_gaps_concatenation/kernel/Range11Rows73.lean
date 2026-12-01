import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2336 : ℕ := eval% primeBits 8192 19136512 sieveRows flagsBase
def tab2336 : ℕ := eval% bytePrefixes bits2336 0 1024
theorem raw2336 : primeBits 8192 19136512 sieveRows flagsBase=bits2336 := by decide +kernel
theorem tabs2336 : tab2336=bytePrefixes bits2336 0 1024 := by decide +kernel
def leaf2336 : CountRange 19136512 19144704 1219173 1219648 := by
  apply makeRange (bytes:=1024) (mask:=bits2336) (tab:=tab2336) _ tabs2336 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19136512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2336
def bits2337 : ℕ := eval% primeBits 8192 19144704 sieveRows flagsBase
def tab2337 : ℕ := eval% bytePrefixes bits2337 0 1024
theorem raw2337 : primeBits 8192 19144704 sieveRows flagsBase=bits2337 := by decide +kernel
theorem tabs2337 : tab2337=bytePrefixes bits2337 0 1024 := by decide +kernel
def leaf2337 : CountRange 19144704 19152896 1219648 1220135 := by
  apply makeRange (bytes:=1024) (mask:=bits2337) (tab:=tab2337) _ tabs2337 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19144704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2337
def bits2338 : ℕ := eval% primeBits 8192 19152896 sieveRows flagsBase
def tab2338 : ℕ := eval% bytePrefixes bits2338 0 1024
theorem raw2338 : primeBits 8192 19152896 sieveRows flagsBase=bits2338 := by decide +kernel
theorem tabs2338 : tab2338=bytePrefixes bits2338 0 1024 := by decide +kernel
def leaf2338 : CountRange 19152896 19161088 1220135 1220643 := by
  apply makeRange (bytes:=1024) (mask:=bits2338) (tab:=tab2338) _ tabs2338 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19152896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2338
def bits2339 : ℕ := eval% primeBits 8192 19161088 sieveRows flagsBase
def tab2339 : ℕ := eval% bytePrefixes bits2339 0 1024
theorem raw2339 : primeBits 8192 19161088 sieveRows flagsBase=bits2339 := by decide +kernel
theorem tabs2339 : tab2339=bytePrefixes bits2339 0 1024 := by decide +kernel
def leaf2339 : CountRange 19161088 19169280 1220643 1221119 := by
  apply makeRange (bytes:=1024) (mask:=bits2339) (tab:=tab2339) _ tabs2339 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19161088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2339
def bits2340 : ℕ := eval% primeBits 8192 19169280 sieveRows flagsBase
def tab2340 : ℕ := eval% bytePrefixes bits2340 0 1024
theorem raw2340 : primeBits 8192 19169280 sieveRows flagsBase=bits2340 := by decide +kernel
theorem tabs2340 : tab2340=bytePrefixes bits2340 0 1024 := by decide +kernel
def leaf2340 : CountRange 19169280 19177472 1221119 1221587 := by
  apply makeRange (bytes:=1024) (mask:=bits2340) (tab:=tab2340) _ tabs2340 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19169280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2340
def bits2341 : ℕ := eval% primeBits 8192 19177472 sieveRows flagsBase
def tab2341 : ℕ := eval% bytePrefixes bits2341 0 1024
theorem raw2341 : primeBits 8192 19177472 sieveRows flagsBase=bits2341 := by decide +kernel
theorem tabs2341 : tab2341=bytePrefixes bits2341 0 1024 := by decide +kernel
def leaf2341 : CountRange 19177472 19185664 1221587 1222079 := by
  apply makeRange (bytes:=1024) (mask:=bits2341) (tab:=tab2341) _ tabs2341 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19177472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2341
def bits2342 : ℕ := eval% primeBits 8192 19185664 sieveRows flagsBase
def tab2342 : ℕ := eval% bytePrefixes bits2342 0 1024
theorem raw2342 : primeBits 8192 19185664 sieveRows flagsBase=bits2342 := by decide +kernel
theorem tabs2342 : tab2342=bytePrefixes bits2342 0 1024 := by decide +kernel
def leaf2342 : CountRange 19185664 19193856 1222079 1222575 := by
  apply makeRange (bytes:=1024) (mask:=bits2342) (tab:=tab2342) _ tabs2342 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19185664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2342
def bits2343 : ℕ := eval% primeBits 8192 19193856 sieveRows flagsBase
def tab2343 : ℕ := eval% bytePrefixes bits2343 0 1024
theorem raw2343 : primeBits 8192 19193856 sieveRows flagsBase=bits2343 := by decide +kernel
theorem tabs2343 : tab2343=bytePrefixes bits2343 0 1024 := by decide +kernel
def leaf2343 : CountRange 19193856 19202048 1222575 1223084 := by
  apply makeRange (bytes:=1024) (mask:=bits2343) (tab:=tab2343) _ tabs2343 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19193856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2343
def bits2344 : ℕ := eval% primeBits 8192 19202048 sieveRows flagsBase
def tab2344 : ℕ := eval% bytePrefixes bits2344 0 1024
theorem raw2344 : primeBits 8192 19202048 sieveRows flagsBase=bits2344 := by decide +kernel
theorem tabs2344 : tab2344=bytePrefixes bits2344 0 1024 := by decide +kernel
def leaf2344 : CountRange 19202048 19210240 1223084 1223529 := by
  apply makeRange (bytes:=1024) (mask:=bits2344) (tab:=tab2344) _ tabs2344 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19202048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2344
def bits2345 : ℕ := eval% primeBits 8192 19210240 sieveRows flagsBase
def tab2345 : ℕ := eval% bytePrefixes bits2345 0 1024
theorem raw2345 : primeBits 8192 19210240 sieveRows flagsBase=bits2345 := by decide +kernel
theorem tabs2345 : tab2345=bytePrefixes bits2345 0 1024 := by decide +kernel
def leaf2345 : CountRange 19210240 19218432 1223529 1224018 := by
  apply makeRange (bytes:=1024) (mask:=bits2345) (tab:=tab2345) _ tabs2345 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19210240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2345
def bits2346 : ℕ := eval% primeBits 8192 19218432 sieveRows flagsBase
def tab2346 : ℕ := eval% bytePrefixes bits2346 0 1024
theorem raw2346 : primeBits 8192 19218432 sieveRows flagsBase=bits2346 := by decide +kernel
theorem tabs2346 : tab2346=bytePrefixes bits2346 0 1024 := by decide +kernel
def leaf2346 : CountRange 19218432 19226624 1224018 1224517 := by
  apply makeRange (bytes:=1024) (mask:=bits2346) (tab:=tab2346) _ tabs2346 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19218432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2346
def bits2347 : ℕ := eval% primeBits 8192 19226624 sieveRows flagsBase
def tab2347 : ℕ := eval% bytePrefixes bits2347 0 1024
theorem raw2347 : primeBits 8192 19226624 sieveRows flagsBase=bits2347 := by decide +kernel
theorem tabs2347 : tab2347=bytePrefixes bits2347 0 1024 := by decide +kernel
def leaf2347 : CountRange 19226624 19234816 1224517 1224994 := by
  apply makeRange (bytes:=1024) (mask:=bits2347) (tab:=tab2347) _ tabs2347 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19226624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2347
def bits2348 : ℕ := eval% primeBits 8192 19234816 sieveRows flagsBase
def tab2348 : ℕ := eval% bytePrefixes bits2348 0 1024
theorem raw2348 : primeBits 8192 19234816 sieveRows flagsBase=bits2348 := by decide +kernel
theorem tabs2348 : tab2348=bytePrefixes bits2348 0 1024 := by decide +kernel
def leaf2348 : CountRange 19234816 19243008 1224994 1225474 := by
  apply makeRange (bytes:=1024) (mask:=bits2348) (tab:=tab2348) _ tabs2348 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19234816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2348
def bits2349 : ℕ := eval% primeBits 8192 19243008 sieveRows flagsBase
def tab2349 : ℕ := eval% bytePrefixes bits2349 0 1024
theorem raw2349 : primeBits 8192 19243008 sieveRows flagsBase=bits2349 := by decide +kernel
theorem tabs2349 : tab2349=bytePrefixes bits2349 0 1024 := by decide +kernel
def leaf2349 : CountRange 19243008 19251200 1225474 1225973 := by
  apply makeRange (bytes:=1024) (mask:=bits2349) (tab:=tab2349) _ tabs2349 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19243008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2349
def bits2350 : ℕ := eval% primeBits 8192 19251200 sieveRows flagsBase
def tab2350 : ℕ := eval% bytePrefixes bits2350 0 1024
theorem raw2350 : primeBits 8192 19251200 sieveRows flagsBase=bits2350 := by decide +kernel
theorem tabs2350 : tab2350=bytePrefixes bits2350 0 1024 := by decide +kernel
def leaf2350 : CountRange 19251200 19259392 1225973 1226480 := by
  apply makeRange (bytes:=1024) (mask:=bits2350) (tab:=tab2350) _ tabs2350 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19251200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2350
def bits2351 : ℕ := eval% primeBits 8192 19259392 sieveRows flagsBase
def tab2351 : ℕ := eval% bytePrefixes bits2351 0 1024
theorem raw2351 : primeBits 8192 19259392 sieveRows flagsBase=bits2351 := by decide +kernel
theorem tabs2351 : tab2351=bytePrefixes bits2351 0 1024 := by decide +kernel
def leaf2351 : CountRange 19259392 19267584 1226480 1226956 := by
  apply makeRange (bytes:=1024) (mask:=bits2351) (tab:=tab2351) _ tabs2351 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19259392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2351
def bits2352 : ℕ := eval% primeBits 8192 19267584 sieveRows flagsBase
def tab2352 : ℕ := eval% bytePrefixes bits2352 0 1024
theorem raw2352 : primeBits 8192 19267584 sieveRows flagsBase=bits2352 := by decide +kernel
theorem tabs2352 : tab2352=bytePrefixes bits2352 0 1024 := by decide +kernel
def leaf2352 : CountRange 19267584 19275776 1226956 1227437 := by
  apply makeRange (bytes:=1024) (mask:=bits2352) (tab:=tab2352) _ tabs2352 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19267584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2352
def bits2353 : ℕ := eval% primeBits 8192 19275776 sieveRows flagsBase
def tab2353 : ℕ := eval% bytePrefixes bits2353 0 1024
theorem raw2353 : primeBits 8192 19275776 sieveRows flagsBase=bits2353 := by decide +kernel
theorem tabs2353 : tab2353=bytePrefixes bits2353 0 1024 := by decide +kernel
def leaf2353 : CountRange 19275776 19283968 1227437 1227928 := by
  apply makeRange (bytes:=1024) (mask:=bits2353) (tab:=tab2353) _ tabs2353 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19275776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2353
def bits2354 : ℕ := eval% primeBits 8192 19283968 sieveRows flagsBase
def tab2354 : ℕ := eval% bytePrefixes bits2354 0 1024
theorem raw2354 : primeBits 8192 19283968 sieveRows flagsBase=bits2354 := by decide +kernel
theorem tabs2354 : tab2354=bytePrefixes bits2354 0 1024 := by decide +kernel
def leaf2354 : CountRange 19283968 19292160 1227928 1228412 := by
  apply makeRange (bytes:=1024) (mask:=bits2354) (tab:=tab2354) _ tabs2354 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19283968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2354
def bits2355 : ℕ := eval% primeBits 8192 19292160 sieveRows flagsBase
def tab2355 : ℕ := eval% bytePrefixes bits2355 0 1024
theorem raw2355 : primeBits 8192 19292160 sieveRows flagsBase=bits2355 := by decide +kernel
theorem tabs2355 : tab2355=bytePrefixes bits2355 0 1024 := by decide +kernel
def leaf2355 : CountRange 19292160 19300352 1228412 1228891 := by
  apply makeRange (bytes:=1024) (mask:=bits2355) (tab:=tab2355) _ tabs2355 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19292160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2355
def bits2356 : ℕ := eval% primeBits 8192 19300352 sieveRows flagsBase
def tab2356 : ℕ := eval% bytePrefixes bits2356 0 1024
theorem raw2356 : primeBits 8192 19300352 sieveRows flagsBase=bits2356 := by decide +kernel
theorem tabs2356 : tab2356=bytePrefixes bits2356 0 1024 := by decide +kernel
def leaf2356 : CountRange 19300352 19308544 1228891 1229402 := by
  apply makeRange (bytes:=1024) (mask:=bits2356) (tab:=tab2356) _ tabs2356 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19300352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2356
def bits2357 : ℕ := eval% primeBits 8192 19308544 sieveRows flagsBase
def tab2357 : ℕ := eval% bytePrefixes bits2357 0 1024
theorem raw2357 : primeBits 8192 19308544 sieveRows flagsBase=bits2357 := by decide +kernel
theorem tabs2357 : tab2357=bytePrefixes bits2357 0 1024 := by decide +kernel
def leaf2357 : CountRange 19308544 19316736 1229402 1229899 := by
  apply makeRange (bytes:=1024) (mask:=bits2357) (tab:=tab2357) _ tabs2357 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19308544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2357
def bits2358 : ℕ := eval% primeBits 8192 19316736 sieveRows flagsBase
def tab2358 : ℕ := eval% bytePrefixes bits2358 0 1024
theorem raw2358 : primeBits 8192 19316736 sieveRows flagsBase=bits2358 := by decide +kernel
theorem tabs2358 : tab2358=bytePrefixes bits2358 0 1024 := by decide +kernel
def leaf2358 : CountRange 19316736 19324928 1229899 1230393 := by
  apply makeRange (bytes:=1024) (mask:=bits2358) (tab:=tab2358) _ tabs2358 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19316736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2358
def bits2359 : ℕ := eval% primeBits 8192 19324928 sieveRows flagsBase
def tab2359 : ℕ := eval% bytePrefixes bits2359 0 1024
theorem raw2359 : primeBits 8192 19324928 sieveRows flagsBase=bits2359 := by decide +kernel
theorem tabs2359 : tab2359=bytePrefixes bits2359 0 1024 := by decide +kernel
def leaf2359 : CountRange 19324928 19333120 1230393 1230888 := by
  apply makeRange (bytes:=1024) (mask:=bits2359) (tab:=tab2359) _ tabs2359 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19324928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2359
def bits2360 : ℕ := eval% primeBits 8192 19333120 sieveRows flagsBase
def tab2360 : ℕ := eval% bytePrefixes bits2360 0 1024
theorem raw2360 : primeBits 8192 19333120 sieveRows flagsBase=bits2360 := by decide +kernel
theorem tabs2360 : tab2360=bytePrefixes bits2360 0 1024 := by decide +kernel
def leaf2360 : CountRange 19333120 19341312 1230888 1231363 := by
  apply makeRange (bytes:=1024) (mask:=bits2360) (tab:=tab2360) _ tabs2360 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19333120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2360
def bits2361 : ℕ := eval% primeBits 8192 19341312 sieveRows flagsBase
def tab2361 : ℕ := eval% bytePrefixes bits2361 0 1024
theorem raw2361 : primeBits 8192 19341312 sieveRows flagsBase=bits2361 := by decide +kernel
theorem tabs2361 : tab2361=bytePrefixes bits2361 0 1024 := by decide +kernel
def leaf2361 : CountRange 19341312 19349504 1231363 1231837 := by
  apply makeRange (bytes:=1024) (mask:=bits2361) (tab:=tab2361) _ tabs2361 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19341312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2361
def bits2362 : ℕ := eval% primeBits 8192 19349504 sieveRows flagsBase
def tab2362 : ℕ := eval% bytePrefixes bits2362 0 1024
theorem raw2362 : primeBits 8192 19349504 sieveRows flagsBase=bits2362 := by decide +kernel
theorem tabs2362 : tab2362=bytePrefixes bits2362 0 1024 := by decide +kernel
def leaf2362 : CountRange 19349504 19357696 1231837 1232345 := by
  apply makeRange (bytes:=1024) (mask:=bits2362) (tab:=tab2362) _ tabs2362 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19349504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2362
def bits2363 : ℕ := eval% primeBits 8192 19357696 sieveRows flagsBase
def tab2363 : ℕ := eval% bytePrefixes bits2363 0 1024
theorem raw2363 : primeBits 8192 19357696 sieveRows flagsBase=bits2363 := by decide +kernel
theorem tabs2363 : tab2363=bytePrefixes bits2363 0 1024 := by decide +kernel
def leaf2363 : CountRange 19357696 19365888 1232345 1232838 := by
  apply makeRange (bytes:=1024) (mask:=bits2363) (tab:=tab2363) _ tabs2363 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19357696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2363
def bits2364 : ℕ := eval% primeBits 8192 19365888 sieveRows flagsBase
def tab2364 : ℕ := eval% bytePrefixes bits2364 0 1024
theorem raw2364 : primeBits 8192 19365888 sieveRows flagsBase=bits2364 := by decide +kernel
theorem tabs2364 : tab2364=bytePrefixes bits2364 0 1024 := by decide +kernel
def leaf2364 : CountRange 19365888 19374080 1232838 1233319 := by
  apply makeRange (bytes:=1024) (mask:=bits2364) (tab:=tab2364) _ tabs2364 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19365888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2364
def bits2365 : ℕ := eval% primeBits 8192 19374080 sieveRows flagsBase
def tab2365 : ℕ := eval% bytePrefixes bits2365 0 1024
theorem raw2365 : primeBits 8192 19374080 sieveRows flagsBase=bits2365 := by decide +kernel
theorem tabs2365 : tab2365=bytePrefixes bits2365 0 1024 := by decide +kernel
def leaf2365 : CountRange 19374080 19382272 1233319 1233805 := by
  apply makeRange (bytes:=1024) (mask:=bits2365) (tab:=tab2365) _ tabs2365 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19374080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2365
def bits2366 : ℕ := eval% primeBits 8192 19382272 sieveRows flagsBase
def tab2366 : ℕ := eval% bytePrefixes bits2366 0 1024
theorem raw2366 : primeBits 8192 19382272 sieveRows flagsBase=bits2366 := by decide +kernel
theorem tabs2366 : tab2366=bytePrefixes bits2366 0 1024 := by decide +kernel
def leaf2366 : CountRange 19382272 19390464 1233805 1234335 := by
  apply makeRange (bytes:=1024) (mask:=bits2366) (tab:=tab2366) _ tabs2366 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19382272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2366
def bits2367 : ℕ := eval% primeBits 8192 19390464 sieveRows flagsBase
def tab2367 : ℕ := eval% bytePrefixes bits2367 0 1024
theorem raw2367 : primeBits 8192 19390464 sieveRows flagsBase=bits2367 := by decide +kernel
theorem tabs2367 : tab2367=bytePrefixes bits2367 0 1024 := by decide +kernel
def leaf2367 : CountRange 19390464 19398656 1234335 1234798 := by
  apply makeRange (bytes:=1024) (mask:=bits2367) (tab:=tab2367) _ tabs2367 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19390464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2367
def group73 : CountRange 19136512 19398656 1219173 1234798 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2336 leaf2337) (joinRange leaf2338 leaf2339)) (joinRange (joinRange leaf2340 leaf2341) (joinRange leaf2342 leaf2343))) (joinRange (joinRange (joinRange leaf2344 leaf2345) (joinRange leaf2346 leaf2347)) (joinRange (joinRange leaf2348 leaf2349) (joinRange leaf2350 leaf2351)))) (joinRange (joinRange (joinRange (joinRange leaf2352 leaf2353) (joinRange leaf2354 leaf2355)) (joinRange (joinRange leaf2356 leaf2357) (joinRange leaf2358 leaf2359))) (joinRange (joinRange (joinRange leaf2360 leaf2361) (joinRange leaf2362 leaf2363)) (joinRange (joinRange leaf2364 leaf2365) (joinRange leaf2366 leaf2367)))))
end FiroozCount.R11
