import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2464 : ℕ := eval% primeBits 8192 20185088 sieveRows flagsBase
def tab2464 : ℕ := eval% bytePrefixes bits2464 0 1024
theorem raw2464 : primeBits 8192 20185088 sieveRows flagsBase=bits2464 := by decide +kernel
theorem tabs2464 : tab2464=bytePrefixes bits2464 0 1024 := by decide +kernel
def leaf2464 : CountRange 20185088 20193280 1281651 1282125 := by
  apply makeRange (bytes:=1024) (mask:=bits2464) (tab:=tab2464) _ tabs2464 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20185088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2464
def bits2465 : ℕ := eval% primeBits 8192 20193280 sieveRows flagsBase
def tab2465 : ℕ := eval% bytePrefixes bits2465 0 1024
theorem raw2465 : primeBits 8192 20193280 sieveRows flagsBase=bits2465 := by decide +kernel
theorem tabs2465 : tab2465=bytePrefixes bits2465 0 1024 := by decide +kernel
def leaf2465 : CountRange 20193280 20201472 1282125 1282605 := by
  apply makeRange (bytes:=1024) (mask:=bits2465) (tab:=tab2465) _ tabs2465 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20193280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2465
def bits2466 : ℕ := eval% primeBits 8192 20201472 sieveRows flagsBase
def tab2466 : ℕ := eval% bytePrefixes bits2466 0 1024
theorem raw2466 : primeBits 8192 20201472 sieveRows flagsBase=bits2466 := by decide +kernel
theorem tabs2466 : tab2466=bytePrefixes bits2466 0 1024 := by decide +kernel
def leaf2466 : CountRange 20201472 20209664 1282605 1283076 := by
  apply makeRange (bytes:=1024) (mask:=bits2466) (tab:=tab2466) _ tabs2466 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20201472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2466
def bits2467 : ℕ := eval% primeBits 8192 20209664 sieveRows flagsBase
def tab2467 : ℕ := eval% bytePrefixes bits2467 0 1024
theorem raw2467 : primeBits 8192 20209664 sieveRows flagsBase=bits2467 := by decide +kernel
theorem tabs2467 : tab2467=bytePrefixes bits2467 0 1024 := by decide +kernel
def leaf2467 : CountRange 20209664 20217856 1283076 1283537 := by
  apply makeRange (bytes:=1024) (mask:=bits2467) (tab:=tab2467) _ tabs2467 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20209664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2467
def bits2468 : ℕ := eval% primeBits 8192 20217856 sieveRows flagsBase
def tab2468 : ℕ := eval% bytePrefixes bits2468 0 1024
theorem raw2468 : primeBits 8192 20217856 sieveRows flagsBase=bits2468 := by decide +kernel
theorem tabs2468 : tab2468=bytePrefixes bits2468 0 1024 := by decide +kernel
def leaf2468 : CountRange 20217856 20226048 1283537 1284025 := by
  apply makeRange (bytes:=1024) (mask:=bits2468) (tab:=tab2468) _ tabs2468 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20217856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2468
def bits2469 : ℕ := eval% primeBits 8192 20226048 sieveRows flagsBase
def tab2469 : ℕ := eval% bytePrefixes bits2469 0 1024
theorem raw2469 : primeBits 8192 20226048 sieveRows flagsBase=bits2469 := by decide +kernel
theorem tabs2469 : tab2469=bytePrefixes bits2469 0 1024 := by decide +kernel
def leaf2469 : CountRange 20226048 20234240 1284025 1284516 := by
  apply makeRange (bytes:=1024) (mask:=bits2469) (tab:=tab2469) _ tabs2469 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20226048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2469
def bits2470 : ℕ := eval% primeBits 8192 20234240 sieveRows flagsBase
def tab2470 : ℕ := eval% bytePrefixes bits2470 0 1024
theorem raw2470 : primeBits 8192 20234240 sieveRows flagsBase=bits2470 := by decide +kernel
theorem tabs2470 : tab2470=bytePrefixes bits2470 0 1024 := by decide +kernel
def leaf2470 : CountRange 20234240 20242432 1284516 1285008 := by
  apply makeRange (bytes:=1024) (mask:=bits2470) (tab:=tab2470) _ tabs2470 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20234240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2470
def bits2471 : ℕ := eval% primeBits 8192 20242432 sieveRows flagsBase
def tab2471 : ℕ := eval% bytePrefixes bits2471 0 1024
theorem raw2471 : primeBits 8192 20242432 sieveRows flagsBase=bits2471 := by decide +kernel
theorem tabs2471 : tab2471=bytePrefixes bits2471 0 1024 := by decide +kernel
def leaf2471 : CountRange 20242432 20250624 1285008 1285500 := by
  apply makeRange (bytes:=1024) (mask:=bits2471) (tab:=tab2471) _ tabs2471 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20242432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2471
def bits2472 : ℕ := eval% primeBits 8192 20250624 sieveRows flagsBase
def tab2472 : ℕ := eval% bytePrefixes bits2472 0 1024
theorem raw2472 : primeBits 8192 20250624 sieveRows flagsBase=bits2472 := by decide +kernel
theorem tabs2472 : tab2472=bytePrefixes bits2472 0 1024 := by decide +kernel
def leaf2472 : CountRange 20250624 20258816 1285500 1285973 := by
  apply makeRange (bytes:=1024) (mask:=bits2472) (tab:=tab2472) _ tabs2472 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20250624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2472
def bits2473 : ℕ := eval% primeBits 8192 20258816 sieveRows flagsBase
def tab2473 : ℕ := eval% bytePrefixes bits2473 0 1024
theorem raw2473 : primeBits 8192 20258816 sieveRows flagsBase=bits2473 := by decide +kernel
theorem tabs2473 : tab2473=bytePrefixes bits2473 0 1024 := by decide +kernel
def leaf2473 : CountRange 20258816 20267008 1285973 1286475 := by
  apply makeRange (bytes:=1024) (mask:=bits2473) (tab:=tab2473) _ tabs2473 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20258816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2473
def bits2474 : ℕ := eval% primeBits 8192 20267008 sieveRows flagsBase
def tab2474 : ℕ := eval% bytePrefixes bits2474 0 1024
theorem raw2474 : primeBits 8192 20267008 sieveRows flagsBase=bits2474 := by decide +kernel
theorem tabs2474 : tab2474=bytePrefixes bits2474 0 1024 := by decide +kernel
def leaf2474 : CountRange 20267008 20275200 1286475 1286943 := by
  apply makeRange (bytes:=1024) (mask:=bits2474) (tab:=tab2474) _ tabs2474 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20267008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2474
def bits2475 : ℕ := eval% primeBits 8192 20275200 sieveRows flagsBase
def tab2475 : ℕ := eval% bytePrefixes bits2475 0 1024
theorem raw2475 : primeBits 8192 20275200 sieveRows flagsBase=bits2475 := by decide +kernel
theorem tabs2475 : tab2475=bytePrefixes bits2475 0 1024 := by decide +kernel
def leaf2475 : CountRange 20275200 20283392 1286943 1287444 := by
  apply makeRange (bytes:=1024) (mask:=bits2475) (tab:=tab2475) _ tabs2475 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20275200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2475
def bits2476 : ℕ := eval% primeBits 8192 20283392 sieveRows flagsBase
def tab2476 : ℕ := eval% bytePrefixes bits2476 0 1024
theorem raw2476 : primeBits 8192 20283392 sieveRows flagsBase=bits2476 := by decide +kernel
theorem tabs2476 : tab2476=bytePrefixes bits2476 0 1024 := by decide +kernel
def leaf2476 : CountRange 20283392 20291584 1287444 1287917 := by
  apply makeRange (bytes:=1024) (mask:=bits2476) (tab:=tab2476) _ tabs2476 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20283392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2476
def bits2477 : ℕ := eval% primeBits 8192 20291584 sieveRows flagsBase
def tab2477 : ℕ := eval% bytePrefixes bits2477 0 1024
theorem raw2477 : primeBits 8192 20291584 sieveRows flagsBase=bits2477 := by decide +kernel
theorem tabs2477 : tab2477=bytePrefixes bits2477 0 1024 := by decide +kernel
def leaf2477 : CountRange 20291584 20299776 1287917 1288396 := by
  apply makeRange (bytes:=1024) (mask:=bits2477) (tab:=tab2477) _ tabs2477 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20291584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2477
def bits2478 : ℕ := eval% primeBits 8192 20299776 sieveRows flagsBase
def tab2478 : ℕ := eval% bytePrefixes bits2478 0 1024
theorem raw2478 : primeBits 8192 20299776 sieveRows flagsBase=bits2478 := by decide +kernel
theorem tabs2478 : tab2478=bytePrefixes bits2478 0 1024 := by decide +kernel
def leaf2478 : CountRange 20299776 20307968 1288396 1288888 := by
  apply makeRange (bytes:=1024) (mask:=bits2478) (tab:=tab2478) _ tabs2478 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20299776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2478
def bits2479 : ℕ := eval% primeBits 8192 20307968 sieveRows flagsBase
def tab2479 : ℕ := eval% bytePrefixes bits2479 0 1024
theorem raw2479 : primeBits 8192 20307968 sieveRows flagsBase=bits2479 := by decide +kernel
theorem tabs2479 : tab2479=bytePrefixes bits2479 0 1024 := by decide +kernel
def leaf2479 : CountRange 20307968 20316160 1288888 1289383 := by
  apply makeRange (bytes:=1024) (mask:=bits2479) (tab:=tab2479) _ tabs2479 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20307968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2479
def bits2480 : ℕ := eval% primeBits 8192 20316160 sieveRows flagsBase
def tab2480 : ℕ := eval% bytePrefixes bits2480 0 1024
theorem raw2480 : primeBits 8192 20316160 sieveRows flagsBase=bits2480 := by decide +kernel
theorem tabs2480 : tab2480=bytePrefixes bits2480 0 1024 := by decide +kernel
def leaf2480 : CountRange 20316160 20324352 1289383 1289875 := by
  apply makeRange (bytes:=1024) (mask:=bits2480) (tab:=tab2480) _ tabs2480 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20316160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2480
def bits2481 : ℕ := eval% primeBits 8192 20324352 sieveRows flagsBase
def tab2481 : ℕ := eval% bytePrefixes bits2481 0 1024
theorem raw2481 : primeBits 8192 20324352 sieveRows flagsBase=bits2481 := by decide +kernel
theorem tabs2481 : tab2481=bytePrefixes bits2481 0 1024 := by decide +kernel
def leaf2481 : CountRange 20324352 20332544 1289875 1290337 := by
  apply makeRange (bytes:=1024) (mask:=bits2481) (tab:=tab2481) _ tabs2481 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20324352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2481
def bits2482 : ℕ := eval% primeBits 8192 20332544 sieveRows flagsBase
def tab2482 : ℕ := eval% bytePrefixes bits2482 0 1024
theorem raw2482 : primeBits 8192 20332544 sieveRows flagsBase=bits2482 := by decide +kernel
theorem tabs2482 : tab2482=bytePrefixes bits2482 0 1024 := by decide +kernel
def leaf2482 : CountRange 20332544 20340736 1290337 1290813 := by
  apply makeRange (bytes:=1024) (mask:=bits2482) (tab:=tab2482) _ tabs2482 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20332544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2482
def bits2483 : ℕ := eval% primeBits 8192 20340736 sieveRows flagsBase
def tab2483 : ℕ := eval% bytePrefixes bits2483 0 1024
theorem raw2483 : primeBits 8192 20340736 sieveRows flagsBase=bits2483 := by decide +kernel
theorem tabs2483 : tab2483=bytePrefixes bits2483 0 1024 := by decide +kernel
def leaf2483 : CountRange 20340736 20348928 1290813 1291308 := by
  apply makeRange (bytes:=1024) (mask:=bits2483) (tab:=tab2483) _ tabs2483 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20340736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2483
def bits2484 : ℕ := eval% primeBits 8192 20348928 sieveRows flagsBase
def tab2484 : ℕ := eval% bytePrefixes bits2484 0 1024
theorem raw2484 : primeBits 8192 20348928 sieveRows flagsBase=bits2484 := by decide +kernel
theorem tabs2484 : tab2484=bytePrefixes bits2484 0 1024 := by decide +kernel
def leaf2484 : CountRange 20348928 20357120 1291308 1291795 := by
  apply makeRange (bytes:=1024) (mask:=bits2484) (tab:=tab2484) _ tabs2484 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20348928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2484
def bits2485 : ℕ := eval% primeBits 8192 20357120 sieveRows flagsBase
def tab2485 : ℕ := eval% bytePrefixes bits2485 0 1024
theorem raw2485 : primeBits 8192 20357120 sieveRows flagsBase=bits2485 := by decide +kernel
theorem tabs2485 : tab2485=bytePrefixes bits2485 0 1024 := by decide +kernel
def leaf2485 : CountRange 20357120 20365312 1291795 1292304 := by
  apply makeRange (bytes:=1024) (mask:=bits2485) (tab:=tab2485) _ tabs2485 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20357120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2485
def bits2486 : ℕ := eval% primeBits 8192 20365312 sieveRows flagsBase
def tab2486 : ℕ := eval% bytePrefixes bits2486 0 1024
theorem raw2486 : primeBits 8192 20365312 sieveRows flagsBase=bits2486 := by decide +kernel
theorem tabs2486 : tab2486=bytePrefixes bits2486 0 1024 := by decide +kernel
def leaf2486 : CountRange 20365312 20373504 1292304 1292775 := by
  apply makeRange (bytes:=1024) (mask:=bits2486) (tab:=tab2486) _ tabs2486 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20365312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2486
def bits2487 : ℕ := eval% primeBits 8192 20373504 sieveRows flagsBase
def tab2487 : ℕ := eval% bytePrefixes bits2487 0 1024
theorem raw2487 : primeBits 8192 20373504 sieveRows flagsBase=bits2487 := by decide +kernel
theorem tabs2487 : tab2487=bytePrefixes bits2487 0 1024 := by decide +kernel
def leaf2487 : CountRange 20373504 20381696 1292775 1293278 := by
  apply makeRange (bytes:=1024) (mask:=bits2487) (tab:=tab2487) _ tabs2487 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20373504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2487
def bits2488 : ℕ := eval% primeBits 8192 20381696 sieveRows flagsBase
def tab2488 : ℕ := eval% bytePrefixes bits2488 0 1024
theorem raw2488 : primeBits 8192 20381696 sieveRows flagsBase=bits2488 := by decide +kernel
theorem tabs2488 : tab2488=bytePrefixes bits2488 0 1024 := by decide +kernel
def leaf2488 : CountRange 20381696 20389888 1293278 1293773 := by
  apply makeRange (bytes:=1024) (mask:=bits2488) (tab:=tab2488) _ tabs2488 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20381696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2488
def bits2489 : ℕ := eval% primeBits 8192 20389888 sieveRows flagsBase
def tab2489 : ℕ := eval% bytePrefixes bits2489 0 1024
theorem raw2489 : primeBits 8192 20389888 sieveRows flagsBase=bits2489 := by decide +kernel
theorem tabs2489 : tab2489=bytePrefixes bits2489 0 1024 := by decide +kernel
def leaf2489 : CountRange 20389888 20398080 1293773 1294244 := by
  apply makeRange (bytes:=1024) (mask:=bits2489) (tab:=tab2489) _ tabs2489 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20389888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2489
def bits2490 : ℕ := eval% primeBits 8192 20398080 sieveRows flagsBase
def tab2490 : ℕ := eval% bytePrefixes bits2490 0 1024
theorem raw2490 : primeBits 8192 20398080 sieveRows flagsBase=bits2490 := by decide +kernel
theorem tabs2490 : tab2490=bytePrefixes bits2490 0 1024 := by decide +kernel
def leaf2490 : CountRange 20398080 20406272 1294244 1294729 := by
  apply makeRange (bytes:=1024) (mask:=bits2490) (tab:=tab2490) _ tabs2490 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20398080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2490
def bits2491 : ℕ := eval% primeBits 8192 20406272 sieveRows flagsBase
def tab2491 : ℕ := eval% bytePrefixes bits2491 0 1024
theorem raw2491 : primeBits 8192 20406272 sieveRows flagsBase=bits2491 := by decide +kernel
theorem tabs2491 : tab2491=bytePrefixes bits2491 0 1024 := by decide +kernel
def leaf2491 : CountRange 20406272 20414464 1294729 1295182 := by
  apply makeRange (bytes:=1024) (mask:=bits2491) (tab:=tab2491) _ tabs2491 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20406272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2491
def bits2492 : ℕ := eval% primeBits 8192 20414464 sieveRows flagsBase
def tab2492 : ℕ := eval% bytePrefixes bits2492 0 1024
theorem raw2492 : primeBits 8192 20414464 sieveRows flagsBase=bits2492 := by decide +kernel
theorem tabs2492 : tab2492=bytePrefixes bits2492 0 1024 := by decide +kernel
def leaf2492 : CountRange 20414464 20422656 1295182 1295669 := by
  apply makeRange (bytes:=1024) (mask:=bits2492) (tab:=tab2492) _ tabs2492 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20414464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2492
def bits2493 : ℕ := eval% primeBits 8192 20422656 sieveRows flagsBase
def tab2493 : ℕ := eval% bytePrefixes bits2493 0 1024
theorem raw2493 : primeBits 8192 20422656 sieveRows flagsBase=bits2493 := by decide +kernel
theorem tabs2493 : tab2493=bytePrefixes bits2493 0 1024 := by decide +kernel
def leaf2493 : CountRange 20422656 20430848 1295669 1296163 := by
  apply makeRange (bytes:=1024) (mask:=bits2493) (tab:=tab2493) _ tabs2493 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20422656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2493
def bits2494 : ℕ := eval% primeBits 8192 20430848 sieveRows flagsBase
def tab2494 : ℕ := eval% bytePrefixes bits2494 0 1024
theorem raw2494 : primeBits 8192 20430848 sieveRows flagsBase=bits2494 := by decide +kernel
theorem tabs2494 : tab2494=bytePrefixes bits2494 0 1024 := by decide +kernel
def leaf2494 : CountRange 20430848 20439040 1296163 1296629 := by
  apply makeRange (bytes:=1024) (mask:=bits2494) (tab:=tab2494) _ tabs2494 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20430848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2494
def bits2495 : ℕ := eval% primeBits 8192 20439040 sieveRows flagsBase
def tab2495 : ℕ := eval% bytePrefixes bits2495 0 1024
theorem raw2495 : primeBits 8192 20439040 sieveRows flagsBase=bits2495 := by decide +kernel
theorem tabs2495 : tab2495=bytePrefixes bits2495 0 1024 := by decide +kernel
def leaf2495 : CountRange 20439040 20447232 1296629 1297106 := by
  apply makeRange (bytes:=1024) (mask:=bits2495) (tab:=tab2495) _ tabs2495 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20439040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2495
def group77 : CountRange 20185088 20447232 1281651 1297106 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2464 leaf2465) (joinRange leaf2466 leaf2467)) (joinRange (joinRange leaf2468 leaf2469) (joinRange leaf2470 leaf2471))) (joinRange (joinRange (joinRange leaf2472 leaf2473) (joinRange leaf2474 leaf2475)) (joinRange (joinRange leaf2476 leaf2477) (joinRange leaf2478 leaf2479)))) (joinRange (joinRange (joinRange (joinRange leaf2480 leaf2481) (joinRange leaf2482 leaf2483)) (joinRange (joinRange leaf2484 leaf2485) (joinRange leaf2486 leaf2487))) (joinRange (joinRange (joinRange leaf2488 leaf2489) (joinRange leaf2490 leaf2491)) (joinRange (joinRange leaf2492 leaf2493) (joinRange leaf2494 leaf2495)))))
end FiroozCount.R11
