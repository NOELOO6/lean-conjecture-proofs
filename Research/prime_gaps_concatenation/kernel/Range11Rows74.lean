import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2368 : ℕ := eval% primeBits 8192 19398656 sieveRows flagsBase
def tab2368 : ℕ := eval% bytePrefixes bits2368 0 1024
theorem raw2368 : primeBits 8192 19398656 sieveRows flagsBase=bits2368 := by decide +kernel
theorem tabs2368 : tab2368=bytePrefixes bits2368 0 1024 := by decide +kernel
def leaf2368 : CountRange 19398656 19406848 1234798 1235281 := by
  apply makeRange (bytes:=1024) (mask:=bits2368) (tab:=tab2368) _ tabs2368 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19398656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2368
def bits2369 : ℕ := eval% primeBits 8192 19406848 sieveRows flagsBase
def tab2369 : ℕ := eval% bytePrefixes bits2369 0 1024
theorem raw2369 : primeBits 8192 19406848 sieveRows flagsBase=bits2369 := by decide +kernel
theorem tabs2369 : tab2369=bytePrefixes bits2369 0 1024 := by decide +kernel
def leaf2369 : CountRange 19406848 19415040 1235281 1235797 := by
  apply makeRange (bytes:=1024) (mask:=bits2369) (tab:=tab2369) _ tabs2369 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19406848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2369
def bits2370 : ℕ := eval% primeBits 8192 19415040 sieveRows flagsBase
def tab2370 : ℕ := eval% bytePrefixes bits2370 0 1024
theorem raw2370 : primeBits 8192 19415040 sieveRows flagsBase=bits2370 := by decide +kernel
theorem tabs2370 : tab2370=bytePrefixes bits2370 0 1024 := by decide +kernel
def leaf2370 : CountRange 19415040 19423232 1235797 1236286 := by
  apply makeRange (bytes:=1024) (mask:=bits2370) (tab:=tab2370) _ tabs2370 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19415040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2370
def bits2371 : ℕ := eval% primeBits 8192 19423232 sieveRows flagsBase
def tab2371 : ℕ := eval% bytePrefixes bits2371 0 1024
theorem raw2371 : primeBits 8192 19423232 sieveRows flagsBase=bits2371 := by decide +kernel
theorem tabs2371 : tab2371=bytePrefixes bits2371 0 1024 := by decide +kernel
def leaf2371 : CountRange 19423232 19431424 1236286 1236767 := by
  apply makeRange (bytes:=1024) (mask:=bits2371) (tab:=tab2371) _ tabs2371 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19423232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2371
def bits2372 : ℕ := eval% primeBits 8192 19431424 sieveRows flagsBase
def tab2372 : ℕ := eval% bytePrefixes bits2372 0 1024
theorem raw2372 : primeBits 8192 19431424 sieveRows flagsBase=bits2372 := by decide +kernel
theorem tabs2372 : tab2372=bytePrefixes bits2372 0 1024 := by decide +kernel
def leaf2372 : CountRange 19431424 19439616 1236767 1237272 := by
  apply makeRange (bytes:=1024) (mask:=bits2372) (tab:=tab2372) _ tabs2372 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19431424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2372
def bits2373 : ℕ := eval% primeBits 8192 19439616 sieveRows flagsBase
def tab2373 : ℕ := eval% bytePrefixes bits2373 0 1024
theorem raw2373 : primeBits 8192 19439616 sieveRows flagsBase=bits2373 := by decide +kernel
theorem tabs2373 : tab2373=bytePrefixes bits2373 0 1024 := by decide +kernel
def leaf2373 : CountRange 19439616 19447808 1237272 1237773 := by
  apply makeRange (bytes:=1024) (mask:=bits2373) (tab:=tab2373) _ tabs2373 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19439616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2373
def bits2374 : ℕ := eval% primeBits 8192 19447808 sieveRows flagsBase
def tab2374 : ℕ := eval% bytePrefixes bits2374 0 1024
theorem raw2374 : primeBits 8192 19447808 sieveRows flagsBase=bits2374 := by decide +kernel
theorem tabs2374 : tab2374=bytePrefixes bits2374 0 1024 := by decide +kernel
def leaf2374 : CountRange 19447808 19456000 1237773 1238254 := by
  apply makeRange (bytes:=1024) (mask:=bits2374) (tab:=tab2374) _ tabs2374 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19447808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2374
def bits2375 : ℕ := eval% primeBits 8192 19456000 sieveRows flagsBase
def tab2375 : ℕ := eval% bytePrefixes bits2375 0 1024
theorem raw2375 : primeBits 8192 19456000 sieveRows flagsBase=bits2375 := by decide +kernel
theorem tabs2375 : tab2375=bytePrefixes bits2375 0 1024 := by decide +kernel
def leaf2375 : CountRange 19456000 19464192 1238254 1238746 := by
  apply makeRange (bytes:=1024) (mask:=bits2375) (tab:=tab2375) _ tabs2375 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19456000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2375
def bits2376 : ℕ := eval% primeBits 8192 19464192 sieveRows flagsBase
def tab2376 : ℕ := eval% bytePrefixes bits2376 0 1024
theorem raw2376 : primeBits 8192 19464192 sieveRows flagsBase=bits2376 := by decide +kernel
theorem tabs2376 : tab2376=bytePrefixes bits2376 0 1024 := by decide +kernel
def leaf2376 : CountRange 19464192 19472384 1238746 1239212 := by
  apply makeRange (bytes:=1024) (mask:=bits2376) (tab:=tab2376) _ tabs2376 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19464192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2376
def bits2377 : ℕ := eval% primeBits 8192 19472384 sieveRows flagsBase
def tab2377 : ℕ := eval% bytePrefixes bits2377 0 1024
theorem raw2377 : primeBits 8192 19472384 sieveRows flagsBase=bits2377 := by decide +kernel
theorem tabs2377 : tab2377=bytePrefixes bits2377 0 1024 := by decide +kernel
def leaf2377 : CountRange 19472384 19480576 1239212 1239712 := by
  apply makeRange (bytes:=1024) (mask:=bits2377) (tab:=tab2377) _ tabs2377 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19472384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2377
def bits2378 : ℕ := eval% primeBits 8192 19480576 sieveRows flagsBase
def tab2378 : ℕ := eval% bytePrefixes bits2378 0 1024
theorem raw2378 : primeBits 8192 19480576 sieveRows flagsBase=bits2378 := by decide +kernel
theorem tabs2378 : tab2378=bytePrefixes bits2378 0 1024 := by decide +kernel
def leaf2378 : CountRange 19480576 19488768 1239712 1240177 := by
  apply makeRange (bytes:=1024) (mask:=bits2378) (tab:=tab2378) _ tabs2378 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19480576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2378
def bits2379 : ℕ := eval% primeBits 8192 19488768 sieveRows flagsBase
def tab2379 : ℕ := eval% bytePrefixes bits2379 0 1024
theorem raw2379 : primeBits 8192 19488768 sieveRows flagsBase=bits2379 := by decide +kernel
theorem tabs2379 : tab2379=bytePrefixes bits2379 0 1024 := by decide +kernel
def leaf2379 : CountRange 19488768 19496960 1240177 1240648 := by
  apply makeRange (bytes:=1024) (mask:=bits2379) (tab:=tab2379) _ tabs2379 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19488768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2379
def bits2380 : ℕ := eval% primeBits 8192 19496960 sieveRows flagsBase
def tab2380 : ℕ := eval% bytePrefixes bits2380 0 1024
theorem raw2380 : primeBits 8192 19496960 sieveRows flagsBase=bits2380 := by decide +kernel
theorem tabs2380 : tab2380=bytePrefixes bits2380 0 1024 := by decide +kernel
def leaf2380 : CountRange 19496960 19505152 1240648 1241153 := by
  apply makeRange (bytes:=1024) (mask:=bits2380) (tab:=tab2380) _ tabs2380 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19496960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2380
def bits2381 : ℕ := eval% primeBits 8192 19505152 sieveRows flagsBase
def tab2381 : ℕ := eval% bytePrefixes bits2381 0 1024
theorem raw2381 : primeBits 8192 19505152 sieveRows flagsBase=bits2381 := by decide +kernel
theorem tabs2381 : tab2381=bytePrefixes bits2381 0 1024 := by decide +kernel
def leaf2381 : CountRange 19505152 19513344 1241153 1241627 := by
  apply makeRange (bytes:=1024) (mask:=bits2381) (tab:=tab2381) _ tabs2381 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19505152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2381
def bits2382 : ℕ := eval% primeBits 8192 19513344 sieveRows flagsBase
def tab2382 : ℕ := eval% bytePrefixes bits2382 0 1024
theorem raw2382 : primeBits 8192 19513344 sieveRows flagsBase=bits2382 := by decide +kernel
theorem tabs2382 : tab2382=bytePrefixes bits2382 0 1024 := by decide +kernel
def leaf2382 : CountRange 19513344 19521536 1241627 1242123 := by
  apply makeRange (bytes:=1024) (mask:=bits2382) (tab:=tab2382) _ tabs2382 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19513344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2382
def bits2383 : ℕ := eval% primeBits 8192 19521536 sieveRows flagsBase
def tab2383 : ℕ := eval% bytePrefixes bits2383 0 1024
theorem raw2383 : primeBits 8192 19521536 sieveRows flagsBase=bits2383 := by decide +kernel
theorem tabs2383 : tab2383=bytePrefixes bits2383 0 1024 := by decide +kernel
def leaf2383 : CountRange 19521536 19529728 1242123 1242595 := by
  apply makeRange (bytes:=1024) (mask:=bits2383) (tab:=tab2383) _ tabs2383 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19521536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2383
def bits2384 : ℕ := eval% primeBits 8192 19529728 sieveRows flagsBase
def tab2384 : ℕ := eval% bytePrefixes bits2384 0 1024
theorem raw2384 : primeBits 8192 19529728 sieveRows flagsBase=bits2384 := by decide +kernel
theorem tabs2384 : tab2384=bytePrefixes bits2384 0 1024 := by decide +kernel
def leaf2384 : CountRange 19529728 19537920 1242595 1243079 := by
  apply makeRange (bytes:=1024) (mask:=bits2384) (tab:=tab2384) _ tabs2384 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19529728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2384
def bits2385 : ℕ := eval% primeBits 8192 19537920 sieveRows flagsBase
def tab2385 : ℕ := eval% bytePrefixes bits2385 0 1024
theorem raw2385 : primeBits 8192 19537920 sieveRows flagsBase=bits2385 := by decide +kernel
theorem tabs2385 : tab2385=bytePrefixes bits2385 0 1024 := by decide +kernel
def leaf2385 : CountRange 19537920 19546112 1243079 1243561 := by
  apply makeRange (bytes:=1024) (mask:=bits2385) (tab:=tab2385) _ tabs2385 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19537920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2385
def bits2386 : ℕ := eval% primeBits 8192 19546112 sieveRows flagsBase
def tab2386 : ℕ := eval% bytePrefixes bits2386 0 1024
theorem raw2386 : primeBits 8192 19546112 sieveRows flagsBase=bits2386 := by decide +kernel
theorem tabs2386 : tab2386=bytePrefixes bits2386 0 1024 := by decide +kernel
def leaf2386 : CountRange 19546112 19554304 1243561 1244038 := by
  apply makeRange (bytes:=1024) (mask:=bits2386) (tab:=tab2386) _ tabs2386 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19546112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2386
def bits2387 : ℕ := eval% primeBits 8192 19554304 sieveRows flagsBase
def tab2387 : ℕ := eval% bytePrefixes bits2387 0 1024
theorem raw2387 : primeBits 8192 19554304 sieveRows flagsBase=bits2387 := by decide +kernel
theorem tabs2387 : tab2387=bytePrefixes bits2387 0 1024 := by decide +kernel
def leaf2387 : CountRange 19554304 19562496 1244038 1244508 := by
  apply makeRange (bytes:=1024) (mask:=bits2387) (tab:=tab2387) _ tabs2387 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19554304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2387
def bits2388 : ℕ := eval% primeBits 8192 19562496 sieveRows flagsBase
def tab2388 : ℕ := eval% bytePrefixes bits2388 0 1024
theorem raw2388 : primeBits 8192 19562496 sieveRows flagsBase=bits2388 := by decide +kernel
theorem tabs2388 : tab2388=bytePrefixes bits2388 0 1024 := by decide +kernel
def leaf2388 : CountRange 19562496 19570688 1244508 1244994 := by
  apply makeRange (bytes:=1024) (mask:=bits2388) (tab:=tab2388) _ tabs2388 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19562496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2388
def bits2389 : ℕ := eval% primeBits 8192 19570688 sieveRows flagsBase
def tab2389 : ℕ := eval% bytePrefixes bits2389 0 1024
theorem raw2389 : primeBits 8192 19570688 sieveRows flagsBase=bits2389 := by decide +kernel
theorem tabs2389 : tab2389=bytePrefixes bits2389 0 1024 := by decide +kernel
def leaf2389 : CountRange 19570688 19578880 1244994 1245462 := by
  apply makeRange (bytes:=1024) (mask:=bits2389) (tab:=tab2389) _ tabs2389 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19570688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2389
def bits2390 : ℕ := eval% primeBits 8192 19578880 sieveRows flagsBase
def tab2390 : ℕ := eval% bytePrefixes bits2390 0 1024
theorem raw2390 : primeBits 8192 19578880 sieveRows flagsBase=bits2390 := by decide +kernel
theorem tabs2390 : tab2390=bytePrefixes bits2390 0 1024 := by decide +kernel
def leaf2390 : CountRange 19578880 19587072 1245462 1245930 := by
  apply makeRange (bytes:=1024) (mask:=bits2390) (tab:=tab2390) _ tabs2390 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19578880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2390
def bits2391 : ℕ := eval% primeBits 8192 19587072 sieveRows flagsBase
def tab2391 : ℕ := eval% bytePrefixes bits2391 0 1024
theorem raw2391 : primeBits 8192 19587072 sieveRows flagsBase=bits2391 := by decide +kernel
theorem tabs2391 : tab2391=bytePrefixes bits2391 0 1024 := by decide +kernel
def leaf2391 : CountRange 19587072 19595264 1245930 1246427 := by
  apply makeRange (bytes:=1024) (mask:=bits2391) (tab:=tab2391) _ tabs2391 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19587072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2391
def bits2392 : ℕ := eval% primeBits 8192 19595264 sieveRows flagsBase
def tab2392 : ℕ := eval% bytePrefixes bits2392 0 1024
theorem raw2392 : primeBits 8192 19595264 sieveRows flagsBase=bits2392 := by decide +kernel
theorem tabs2392 : tab2392=bytePrefixes bits2392 0 1024 := by decide +kernel
def leaf2392 : CountRange 19595264 19603456 1246427 1246924 := by
  apply makeRange (bytes:=1024) (mask:=bits2392) (tab:=tab2392) _ tabs2392 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19595264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2392
def bits2393 : ℕ := eval% primeBits 8192 19603456 sieveRows flagsBase
def tab2393 : ℕ := eval% bytePrefixes bits2393 0 1024
theorem raw2393 : primeBits 8192 19603456 sieveRows flagsBase=bits2393 := by decide +kernel
theorem tabs2393 : tab2393=bytePrefixes bits2393 0 1024 := by decide +kernel
def leaf2393 : CountRange 19603456 19611648 1246924 1247429 := by
  apply makeRange (bytes:=1024) (mask:=bits2393) (tab:=tab2393) _ tabs2393 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19603456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2393
def bits2394 : ℕ := eval% primeBits 8192 19611648 sieveRows flagsBase
def tab2394 : ℕ := eval% bytePrefixes bits2394 0 1024
theorem raw2394 : primeBits 8192 19611648 sieveRows flagsBase=bits2394 := by decide +kernel
theorem tabs2394 : tab2394=bytePrefixes bits2394 0 1024 := by decide +kernel
def leaf2394 : CountRange 19611648 19619840 1247429 1247929 := by
  apply makeRange (bytes:=1024) (mask:=bits2394) (tab:=tab2394) _ tabs2394 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19611648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2394
def bits2395 : ℕ := eval% primeBits 8192 19619840 sieveRows flagsBase
def tab2395 : ℕ := eval% bytePrefixes bits2395 0 1024
theorem raw2395 : primeBits 8192 19619840 sieveRows flagsBase=bits2395 := by decide +kernel
theorem tabs2395 : tab2395=bytePrefixes bits2395 0 1024 := by decide +kernel
def leaf2395 : CountRange 19619840 19628032 1247929 1248424 := by
  apply makeRange (bytes:=1024) (mask:=bits2395) (tab:=tab2395) _ tabs2395 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19619840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2395
def bits2396 : ℕ := eval% primeBits 8192 19628032 sieveRows flagsBase
def tab2396 : ℕ := eval% bytePrefixes bits2396 0 1024
theorem raw2396 : primeBits 8192 19628032 sieveRows flagsBase=bits2396 := by decide +kernel
theorem tabs2396 : tab2396=bytePrefixes bits2396 0 1024 := by decide +kernel
def leaf2396 : CountRange 19628032 19636224 1248424 1248900 := by
  apply makeRange (bytes:=1024) (mask:=bits2396) (tab:=tab2396) _ tabs2396 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19628032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2396
def bits2397 : ℕ := eval% primeBits 8192 19636224 sieveRows flagsBase
def tab2397 : ℕ := eval% bytePrefixes bits2397 0 1024
theorem raw2397 : primeBits 8192 19636224 sieveRows flagsBase=bits2397 := by decide +kernel
theorem tabs2397 : tab2397=bytePrefixes bits2397 0 1024 := by decide +kernel
def leaf2397 : CountRange 19636224 19644416 1248900 1249375 := by
  apply makeRange (bytes:=1024) (mask:=bits2397) (tab:=tab2397) _ tabs2397 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19636224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2397
def bits2398 : ℕ := eval% primeBits 8192 19644416 sieveRows flagsBase
def tab2398 : ℕ := eval% bytePrefixes bits2398 0 1024
theorem raw2398 : primeBits 8192 19644416 sieveRows flagsBase=bits2398 := by decide +kernel
theorem tabs2398 : tab2398=bytePrefixes bits2398 0 1024 := by decide +kernel
def leaf2398 : CountRange 19644416 19652608 1249375 1249857 := by
  apply makeRange (bytes:=1024) (mask:=bits2398) (tab:=tab2398) _ tabs2398 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19644416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2398
def bits2399 : ℕ := eval% primeBits 8192 19652608 sieveRows flagsBase
def tab2399 : ℕ := eval% bytePrefixes bits2399 0 1024
theorem raw2399 : primeBits 8192 19652608 sieveRows flagsBase=bits2399 := by decide +kernel
theorem tabs2399 : tab2399=bytePrefixes bits2399 0 1024 := by decide +kernel
def leaf2399 : CountRange 19652608 19660800 1249857 1250343 := by
  apply makeRange (bytes:=1024) (mask:=bits2399) (tab:=tab2399) _ tabs2399 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19652608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2399
def group74 : CountRange 19398656 19660800 1234798 1250343 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2368 leaf2369) (joinRange leaf2370 leaf2371)) (joinRange (joinRange leaf2372 leaf2373) (joinRange leaf2374 leaf2375))) (joinRange (joinRange (joinRange leaf2376 leaf2377) (joinRange leaf2378 leaf2379)) (joinRange (joinRange leaf2380 leaf2381) (joinRange leaf2382 leaf2383)))) (joinRange (joinRange (joinRange (joinRange leaf2384 leaf2385) (joinRange leaf2386 leaf2387)) (joinRange (joinRange leaf2388 leaf2389) (joinRange leaf2390 leaf2391))) (joinRange (joinRange (joinRange leaf2392 leaf2393) (joinRange leaf2394 leaf2395)) (joinRange (joinRange leaf2396 leaf2397) (joinRange leaf2398 leaf2399)))))
end FiroozCount.R11
