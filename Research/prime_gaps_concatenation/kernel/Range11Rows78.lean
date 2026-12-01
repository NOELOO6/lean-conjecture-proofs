import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2496 : ℕ := eval% primeBits 8192 20447232 sieveRows flagsBase
def tab2496 : ℕ := eval% bytePrefixes bits2496 0 1024
theorem raw2496 : primeBits 8192 20447232 sieveRows flagsBase=bits2496 := by decide +kernel
theorem tabs2496 : tab2496=bytePrefixes bits2496 0 1024 := by decide +kernel
def leaf2496 : CountRange 20447232 20455424 1297106 1297608 := by
  apply makeRange (bytes:=1024) (mask:=bits2496) (tab:=tab2496) _ tabs2496 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20447232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2496
def bits2497 : ℕ := eval% primeBits 8192 20455424 sieveRows flagsBase
def tab2497 : ℕ := eval% bytePrefixes bits2497 0 1024
theorem raw2497 : primeBits 8192 20455424 sieveRows flagsBase=bits2497 := by decide +kernel
theorem tabs2497 : tab2497=bytePrefixes bits2497 0 1024 := by decide +kernel
def leaf2497 : CountRange 20455424 20463616 1297608 1298090 := by
  apply makeRange (bytes:=1024) (mask:=bits2497) (tab:=tab2497) _ tabs2497 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20455424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2497
def bits2498 : ℕ := eval% primeBits 8192 20463616 sieveRows flagsBase
def tab2498 : ℕ := eval% bytePrefixes bits2498 0 1024
theorem raw2498 : primeBits 8192 20463616 sieveRows flagsBase=bits2498 := by decide +kernel
theorem tabs2498 : tab2498=bytePrefixes bits2498 0 1024 := by decide +kernel
def leaf2498 : CountRange 20463616 20471808 1298090 1298583 := by
  apply makeRange (bytes:=1024) (mask:=bits2498) (tab:=tab2498) _ tabs2498 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20463616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2498
def bits2499 : ℕ := eval% primeBits 8192 20471808 sieveRows flagsBase
def tab2499 : ℕ := eval% bytePrefixes bits2499 0 1024
theorem raw2499 : primeBits 8192 20471808 sieveRows flagsBase=bits2499 := by decide +kernel
theorem tabs2499 : tab2499=bytePrefixes bits2499 0 1024 := by decide +kernel
def leaf2499 : CountRange 20471808 20480000 1298583 1299069 := by
  apply makeRange (bytes:=1024) (mask:=bits2499) (tab:=tab2499) _ tabs2499 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20471808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2499
def bits2500 : ℕ := eval% primeBits 8192 20480000 sieveRows flagsBase
def tab2500 : ℕ := eval% bytePrefixes bits2500 0 1024
theorem raw2500 : primeBits 8192 20480000 sieveRows flagsBase=bits2500 := by decide +kernel
theorem tabs2500 : tab2500=bytePrefixes bits2500 0 1024 := by decide +kernel
def leaf2500 : CountRange 20480000 20488192 1299069 1299524 := by
  apply makeRange (bytes:=1024) (mask:=bits2500) (tab:=tab2500) _ tabs2500 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20480000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2500
def bits2501 : ℕ := eval% primeBits 8192 20488192 sieveRows flagsBase
def tab2501 : ℕ := eval% bytePrefixes bits2501 0 1024
theorem raw2501 : primeBits 8192 20488192 sieveRows flagsBase=bits2501 := by decide +kernel
theorem tabs2501 : tab2501=bytePrefixes bits2501 0 1024 := by decide +kernel
def leaf2501 : CountRange 20488192 20496384 1299524 1300029 := by
  apply makeRange (bytes:=1024) (mask:=bits2501) (tab:=tab2501) _ tabs2501 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20488192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2501
def bits2502 : ℕ := eval% primeBits 8192 20496384 sieveRows flagsBase
def tab2502 : ℕ := eval% bytePrefixes bits2502 0 1024
theorem raw2502 : primeBits 8192 20496384 sieveRows flagsBase=bits2502 := by decide +kernel
theorem tabs2502 : tab2502=bytePrefixes bits2502 0 1024 := by decide +kernel
def leaf2502 : CountRange 20496384 20504576 1300029 1300525 := by
  apply makeRange (bytes:=1024) (mask:=bits2502) (tab:=tab2502) _ tabs2502 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20496384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2502
def bits2503 : ℕ := eval% primeBits 8192 20504576 sieveRows flagsBase
def tab2503 : ℕ := eval% bytePrefixes bits2503 0 1024
theorem raw2503 : primeBits 8192 20504576 sieveRows flagsBase=bits2503 := by decide +kernel
theorem tabs2503 : tab2503=bytePrefixes bits2503 0 1024 := by decide +kernel
def leaf2503 : CountRange 20504576 20512768 1300525 1301007 := by
  apply makeRange (bytes:=1024) (mask:=bits2503) (tab:=tab2503) _ tabs2503 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20504576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2503
def bits2504 : ℕ := eval% primeBits 8192 20512768 sieveRows flagsBase
def tab2504 : ℕ := eval% bytePrefixes bits2504 0 1024
theorem raw2504 : primeBits 8192 20512768 sieveRows flagsBase=bits2504 := by decide +kernel
theorem tabs2504 : tab2504=bytePrefixes bits2504 0 1024 := by decide +kernel
def leaf2504 : CountRange 20512768 20520960 1301007 1301521 := by
  apply makeRange (bytes:=1024) (mask:=bits2504) (tab:=tab2504) _ tabs2504 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20512768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2504
def bits2505 : ℕ := eval% primeBits 8192 20520960 sieveRows flagsBase
def tab2505 : ℕ := eval% bytePrefixes bits2505 0 1024
theorem raw2505 : primeBits 8192 20520960 sieveRows flagsBase=bits2505 := by decide +kernel
theorem tabs2505 : tab2505=bytePrefixes bits2505 0 1024 := by decide +kernel
def leaf2505 : CountRange 20520960 20529152 1301521 1302003 := by
  apply makeRange (bytes:=1024) (mask:=bits2505) (tab:=tab2505) _ tabs2505 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20520960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2505
def bits2506 : ℕ := eval% primeBits 8192 20529152 sieveRows flagsBase
def tab2506 : ℕ := eval% bytePrefixes bits2506 0 1024
theorem raw2506 : primeBits 8192 20529152 sieveRows flagsBase=bits2506 := by decide +kernel
theorem tabs2506 : tab2506=bytePrefixes bits2506 0 1024 := by decide +kernel
def leaf2506 : CountRange 20529152 20537344 1302003 1302471 := by
  apply makeRange (bytes:=1024) (mask:=bits2506) (tab:=tab2506) _ tabs2506 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20529152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2506
def bits2507 : ℕ := eval% primeBits 8192 20537344 sieveRows flagsBase
def tab2507 : ℕ := eval% bytePrefixes bits2507 0 1024
theorem raw2507 : primeBits 8192 20537344 sieveRows flagsBase=bits2507 := by decide +kernel
theorem tabs2507 : tab2507=bytePrefixes bits2507 0 1024 := by decide +kernel
def leaf2507 : CountRange 20537344 20545536 1302471 1302956 := by
  apply makeRange (bytes:=1024) (mask:=bits2507) (tab:=tab2507) _ tabs2507 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20537344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2507
def bits2508 : ℕ := eval% primeBits 8192 20545536 sieveRows flagsBase
def tab2508 : ℕ := eval% bytePrefixes bits2508 0 1024
theorem raw2508 : primeBits 8192 20545536 sieveRows flagsBase=bits2508 := by decide +kernel
theorem tabs2508 : tab2508=bytePrefixes bits2508 0 1024 := by decide +kernel
def leaf2508 : CountRange 20545536 20553728 1302956 1303442 := by
  apply makeRange (bytes:=1024) (mask:=bits2508) (tab:=tab2508) _ tabs2508 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20545536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2508
def bits2509 : ℕ := eval% primeBits 8192 20553728 sieveRows flagsBase
def tab2509 : ℕ := eval% bytePrefixes bits2509 0 1024
theorem raw2509 : primeBits 8192 20553728 sieveRows flagsBase=bits2509 := by decide +kernel
theorem tabs2509 : tab2509=bytePrefixes bits2509 0 1024 := by decide +kernel
def leaf2509 : CountRange 20553728 20561920 1303442 1303925 := by
  apply makeRange (bytes:=1024) (mask:=bits2509) (tab:=tab2509) _ tabs2509 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20553728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2509
def bits2510 : ℕ := eval% primeBits 8192 20561920 sieveRows flagsBase
def tab2510 : ℕ := eval% bytePrefixes bits2510 0 1024
theorem raw2510 : primeBits 8192 20561920 sieveRows flagsBase=bits2510 := by decide +kernel
theorem tabs2510 : tab2510=bytePrefixes bits2510 0 1024 := by decide +kernel
def leaf2510 : CountRange 20561920 20570112 1303925 1304420 := by
  apply makeRange (bytes:=1024) (mask:=bits2510) (tab:=tab2510) _ tabs2510 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20561920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2510
def bits2511 : ℕ := eval% primeBits 8192 20570112 sieveRows flagsBase
def tab2511 : ℕ := eval% bytePrefixes bits2511 0 1024
theorem raw2511 : primeBits 8192 20570112 sieveRows flagsBase=bits2511 := by decide +kernel
theorem tabs2511 : tab2511=bytePrefixes bits2511 0 1024 := by decide +kernel
def leaf2511 : CountRange 20570112 20578304 1304420 1304917 := by
  apply makeRange (bytes:=1024) (mask:=bits2511) (tab:=tab2511) _ tabs2511 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20570112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2511
def bits2512 : ℕ := eval% primeBits 8192 20578304 sieveRows flagsBase
def tab2512 : ℕ := eval% bytePrefixes bits2512 0 1024
theorem raw2512 : primeBits 8192 20578304 sieveRows flagsBase=bits2512 := by decide +kernel
theorem tabs2512 : tab2512=bytePrefixes bits2512 0 1024 := by decide +kernel
def leaf2512 : CountRange 20578304 20586496 1304917 1305393 := by
  apply makeRange (bytes:=1024) (mask:=bits2512) (tab:=tab2512) _ tabs2512 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20578304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2512
def bits2513 : ℕ := eval% primeBits 8192 20586496 sieveRows flagsBase
def tab2513 : ℕ := eval% bytePrefixes bits2513 0 1024
theorem raw2513 : primeBits 8192 20586496 sieveRows flagsBase=bits2513 := by decide +kernel
theorem tabs2513 : tab2513=bytePrefixes bits2513 0 1024 := by decide +kernel
def leaf2513 : CountRange 20586496 20594688 1305393 1305909 := by
  apply makeRange (bytes:=1024) (mask:=bits2513) (tab:=tab2513) _ tabs2513 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20586496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2513
def bits2514 : ℕ := eval% primeBits 8192 20594688 sieveRows flagsBase
def tab2514 : ℕ := eval% bytePrefixes bits2514 0 1024
theorem raw2514 : primeBits 8192 20594688 sieveRows flagsBase=bits2514 := by decide +kernel
theorem tabs2514 : tab2514=bytePrefixes bits2514 0 1024 := by decide +kernel
def leaf2514 : CountRange 20594688 20602880 1305909 1306382 := by
  apply makeRange (bytes:=1024) (mask:=bits2514) (tab:=tab2514) _ tabs2514 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20594688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2514
def bits2515 : ℕ := eval% primeBits 8192 20602880 sieveRows flagsBase
def tab2515 : ℕ := eval% bytePrefixes bits2515 0 1024
theorem raw2515 : primeBits 8192 20602880 sieveRows flagsBase=bits2515 := by decide +kernel
theorem tabs2515 : tab2515=bytePrefixes bits2515 0 1024 := by decide +kernel
def leaf2515 : CountRange 20602880 20611072 1306382 1306851 := by
  apply makeRange (bytes:=1024) (mask:=bits2515) (tab:=tab2515) _ tabs2515 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20602880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2515
def bits2516 : ℕ := eval% primeBits 8192 20611072 sieveRows flagsBase
def tab2516 : ℕ := eval% bytePrefixes bits2516 0 1024
theorem raw2516 : primeBits 8192 20611072 sieveRows flagsBase=bits2516 := by decide +kernel
theorem tabs2516 : tab2516=bytePrefixes bits2516 0 1024 := by decide +kernel
def leaf2516 : CountRange 20611072 20619264 1306851 1307335 := by
  apply makeRange (bytes:=1024) (mask:=bits2516) (tab:=tab2516) _ tabs2516 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20611072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2516
def bits2517 : ℕ := eval% primeBits 8192 20619264 sieveRows flagsBase
def tab2517 : ℕ := eval% bytePrefixes bits2517 0 1024
theorem raw2517 : primeBits 8192 20619264 sieveRows flagsBase=bits2517 := by decide +kernel
theorem tabs2517 : tab2517=bytePrefixes bits2517 0 1024 := by decide +kernel
def leaf2517 : CountRange 20619264 20627456 1307335 1307843 := by
  apply makeRange (bytes:=1024) (mask:=bits2517) (tab:=tab2517) _ tabs2517 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20619264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2517
def bits2518 : ℕ := eval% primeBits 8192 20627456 sieveRows flagsBase
def tab2518 : ℕ := eval% bytePrefixes bits2518 0 1024
theorem raw2518 : primeBits 8192 20627456 sieveRows flagsBase=bits2518 := by decide +kernel
theorem tabs2518 : tab2518=bytePrefixes bits2518 0 1024 := by decide +kernel
def leaf2518 : CountRange 20627456 20635648 1307843 1308322 := by
  apply makeRange (bytes:=1024) (mask:=bits2518) (tab:=tab2518) _ tabs2518 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20627456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2518
def bits2519 : ℕ := eval% primeBits 8192 20635648 sieveRows flagsBase
def tab2519 : ℕ := eval% bytePrefixes bits2519 0 1024
theorem raw2519 : primeBits 8192 20635648 sieveRows flagsBase=bits2519 := by decide +kernel
theorem tabs2519 : tab2519=bytePrefixes bits2519 0 1024 := by decide +kernel
def leaf2519 : CountRange 20635648 20643840 1308322 1308801 := by
  apply makeRange (bytes:=1024) (mask:=bits2519) (tab:=tab2519) _ tabs2519 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20635648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2519
def bits2520 : ℕ := eval% primeBits 8192 20643840 sieveRows flagsBase
def tab2520 : ℕ := eval% bytePrefixes bits2520 0 1024
theorem raw2520 : primeBits 8192 20643840 sieveRows flagsBase=bits2520 := by decide +kernel
theorem tabs2520 : tab2520=bytePrefixes bits2520 0 1024 := by decide +kernel
def leaf2520 : CountRange 20643840 20652032 1308801 1309296 := by
  apply makeRange (bytes:=1024) (mask:=bits2520) (tab:=tab2520) _ tabs2520 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20643840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2520
def bits2521 : ℕ := eval% primeBits 8192 20652032 sieveRows flagsBase
def tab2521 : ℕ := eval% bytePrefixes bits2521 0 1024
theorem raw2521 : primeBits 8192 20652032 sieveRows flagsBase=bits2521 := by decide +kernel
theorem tabs2521 : tab2521=bytePrefixes bits2521 0 1024 := by decide +kernel
def leaf2521 : CountRange 20652032 20660224 1309296 1309774 := by
  apply makeRange (bytes:=1024) (mask:=bits2521) (tab:=tab2521) _ tabs2521 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20652032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2521
def bits2522 : ℕ := eval% primeBits 8192 20660224 sieveRows flagsBase
def tab2522 : ℕ := eval% bytePrefixes bits2522 0 1024
theorem raw2522 : primeBits 8192 20660224 sieveRows flagsBase=bits2522 := by decide +kernel
theorem tabs2522 : tab2522=bytePrefixes bits2522 0 1024 := by decide +kernel
def leaf2522 : CountRange 20660224 20668416 1309774 1310241 := by
  apply makeRange (bytes:=1024) (mask:=bits2522) (tab:=tab2522) _ tabs2522 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20660224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2522
def bits2523 : ℕ := eval% primeBits 8192 20668416 sieveRows flagsBase
def tab2523 : ℕ := eval% bytePrefixes bits2523 0 1024
theorem raw2523 : primeBits 8192 20668416 sieveRows flagsBase=bits2523 := by decide +kernel
theorem tabs2523 : tab2523=bytePrefixes bits2523 0 1024 := by decide +kernel
def leaf2523 : CountRange 20668416 20676608 1310241 1310753 := by
  apply makeRange (bytes:=1024) (mask:=bits2523) (tab:=tab2523) _ tabs2523 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20668416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2523
def bits2524 : ℕ := eval% primeBits 8192 20676608 sieveRows flagsBase
def tab2524 : ℕ := eval% bytePrefixes bits2524 0 1024
theorem raw2524 : primeBits 8192 20676608 sieveRows flagsBase=bits2524 := by decide +kernel
theorem tabs2524 : tab2524=bytePrefixes bits2524 0 1024 := by decide +kernel
def leaf2524 : CountRange 20676608 20684800 1310753 1311267 := by
  apply makeRange (bytes:=1024) (mask:=bits2524) (tab:=tab2524) _ tabs2524 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20676608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2524
def bits2525 : ℕ := eval% primeBits 8192 20684800 sieveRows flagsBase
def tab2525 : ℕ := eval% bytePrefixes bits2525 0 1024
theorem raw2525 : primeBits 8192 20684800 sieveRows flagsBase=bits2525 := by decide +kernel
theorem tabs2525 : tab2525=bytePrefixes bits2525 0 1024 := by decide +kernel
def leaf2525 : CountRange 20684800 20692992 1311267 1311757 := by
  apply makeRange (bytes:=1024) (mask:=bits2525) (tab:=tab2525) _ tabs2525 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20684800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2525
def bits2526 : ℕ := eval% primeBits 8192 20692992 sieveRows flagsBase
def tab2526 : ℕ := eval% bytePrefixes bits2526 0 1024
theorem raw2526 : primeBits 8192 20692992 sieveRows flagsBase=bits2526 := by decide +kernel
theorem tabs2526 : tab2526=bytePrefixes bits2526 0 1024 := by decide +kernel
def leaf2526 : CountRange 20692992 20701184 1311757 1312249 := by
  apply makeRange (bytes:=1024) (mask:=bits2526) (tab:=tab2526) _ tabs2526 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20692992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2526
def bits2527 : ℕ := eval% primeBits 8192 20701184 sieveRows flagsBase
def tab2527 : ℕ := eval% bytePrefixes bits2527 0 1024
theorem raw2527 : primeBits 8192 20701184 sieveRows flagsBase=bits2527 := by decide +kernel
theorem tabs2527 : tab2527=bytePrefixes bits2527 0 1024 := by decide +kernel
def leaf2527 : CountRange 20701184 20709376 1312249 1312746 := by
  apply makeRange (bytes:=1024) (mask:=bits2527) (tab:=tab2527) _ tabs2527 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20701184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2527
def group78 : CountRange 20447232 20709376 1297106 1312746 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2496 leaf2497) (joinRange leaf2498 leaf2499)) (joinRange (joinRange leaf2500 leaf2501) (joinRange leaf2502 leaf2503))) (joinRange (joinRange (joinRange leaf2504 leaf2505) (joinRange leaf2506 leaf2507)) (joinRange (joinRange leaf2508 leaf2509) (joinRange leaf2510 leaf2511)))) (joinRange (joinRange (joinRange (joinRange leaf2512 leaf2513) (joinRange leaf2514 leaf2515)) (joinRange (joinRange leaf2516 leaf2517) (joinRange leaf2518 leaf2519))) (joinRange (joinRange (joinRange leaf2520 leaf2521) (joinRange leaf2522 leaf2523)) (joinRange (joinRange leaf2524 leaf2525) (joinRange leaf2526 leaf2527)))))
end FiroozCount.R11
