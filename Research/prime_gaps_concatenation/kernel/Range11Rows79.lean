import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2528 : ℕ := eval% primeBits 8192 20709376 sieveRows flagsBase
def tab2528 : ℕ := eval% bytePrefixes bits2528 0 1024
theorem raw2528 : primeBits 8192 20709376 sieveRows flagsBase=bits2528 := by decide +kernel
theorem tabs2528 : tab2528=bytePrefixes bits2528 0 1024 := by decide +kernel
def leaf2528 : CountRange 20709376 20717568 1312746 1313246 := by
  apply makeRange (bytes:=1024) (mask:=bits2528) (tab:=tab2528) _ tabs2528 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20709376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2528
def bits2529 : ℕ := eval% primeBits 8192 20717568 sieveRows flagsBase
def tab2529 : ℕ := eval% bytePrefixes bits2529 0 1024
theorem raw2529 : primeBits 8192 20717568 sieveRows flagsBase=bits2529 := by decide +kernel
theorem tabs2529 : tab2529=bytePrefixes bits2529 0 1024 := by decide +kernel
def leaf2529 : CountRange 20717568 20725760 1313246 1313731 := by
  apply makeRange (bytes:=1024) (mask:=bits2529) (tab:=tab2529) _ tabs2529 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20717568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2529
def bits2530 : ℕ := eval% primeBits 8192 20725760 sieveRows flagsBase
def tab2530 : ℕ := eval% bytePrefixes bits2530 0 1024
theorem raw2530 : primeBits 8192 20725760 sieveRows flagsBase=bits2530 := by decide +kernel
theorem tabs2530 : tab2530=bytePrefixes bits2530 0 1024 := by decide +kernel
def leaf2530 : CountRange 20725760 20733952 1313731 1314211 := by
  apply makeRange (bytes:=1024) (mask:=bits2530) (tab:=tab2530) _ tabs2530 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20725760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2530
def bits2531 : ℕ := eval% primeBits 8192 20733952 sieveRows flagsBase
def tab2531 : ℕ := eval% bytePrefixes bits2531 0 1024
theorem raw2531 : primeBits 8192 20733952 sieveRows flagsBase=bits2531 := by decide +kernel
theorem tabs2531 : tab2531=bytePrefixes bits2531 0 1024 := by decide +kernel
def leaf2531 : CountRange 20733952 20742144 1314211 1314697 := by
  apply makeRange (bytes:=1024) (mask:=bits2531) (tab:=tab2531) _ tabs2531 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20733952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2531
def bits2532 : ℕ := eval% primeBits 8192 20742144 sieveRows flagsBase
def tab2532 : ℕ := eval% bytePrefixes bits2532 0 1024
theorem raw2532 : primeBits 8192 20742144 sieveRows flagsBase=bits2532 := by decide +kernel
theorem tabs2532 : tab2532=bytePrefixes bits2532 0 1024 := by decide +kernel
def leaf2532 : CountRange 20742144 20750336 1314697 1315187 := by
  apply makeRange (bytes:=1024) (mask:=bits2532) (tab:=tab2532) _ tabs2532 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20742144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2532
def bits2533 : ℕ := eval% primeBits 8192 20750336 sieveRows flagsBase
def tab2533 : ℕ := eval% bytePrefixes bits2533 0 1024
theorem raw2533 : primeBits 8192 20750336 sieveRows flagsBase=bits2533 := by decide +kernel
theorem tabs2533 : tab2533=bytePrefixes bits2533 0 1024 := by decide +kernel
def leaf2533 : CountRange 20750336 20758528 1315187 1315667 := by
  apply makeRange (bytes:=1024) (mask:=bits2533) (tab:=tab2533) _ tabs2533 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20750336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2533
def bits2534 : ℕ := eval% primeBits 8192 20758528 sieveRows flagsBase
def tab2534 : ℕ := eval% bytePrefixes bits2534 0 1024
theorem raw2534 : primeBits 8192 20758528 sieveRows flagsBase=bits2534 := by decide +kernel
theorem tabs2534 : tab2534=bytePrefixes bits2534 0 1024 := by decide +kernel
def leaf2534 : CountRange 20758528 20766720 1315667 1316158 := by
  apply makeRange (bytes:=1024) (mask:=bits2534) (tab:=tab2534) _ tabs2534 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20758528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2534
def bits2535 : ℕ := eval% primeBits 8192 20766720 sieveRows flagsBase
def tab2535 : ℕ := eval% bytePrefixes bits2535 0 1024
theorem raw2535 : primeBits 8192 20766720 sieveRows flagsBase=bits2535 := by decide +kernel
theorem tabs2535 : tab2535=bytePrefixes bits2535 0 1024 := by decide +kernel
def leaf2535 : CountRange 20766720 20774912 1316158 1316631 := by
  apply makeRange (bytes:=1024) (mask:=bits2535) (tab:=tab2535) _ tabs2535 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20766720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2535
def bits2536 : ℕ := eval% primeBits 8192 20774912 sieveRows flagsBase
def tab2536 : ℕ := eval% bytePrefixes bits2536 0 1024
theorem raw2536 : primeBits 8192 20774912 sieveRows flagsBase=bits2536 := by decide +kernel
theorem tabs2536 : tab2536=bytePrefixes bits2536 0 1024 := by decide +kernel
def leaf2536 : CountRange 20774912 20783104 1316631 1317117 := by
  apply makeRange (bytes:=1024) (mask:=bits2536) (tab:=tab2536) _ tabs2536 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20774912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2536
def bits2537 : ℕ := eval% primeBits 8192 20783104 sieveRows flagsBase
def tab2537 : ℕ := eval% bytePrefixes bits2537 0 1024
theorem raw2537 : primeBits 8192 20783104 sieveRows flagsBase=bits2537 := by decide +kernel
theorem tabs2537 : tab2537=bytePrefixes bits2537 0 1024 := by decide +kernel
def leaf2537 : CountRange 20783104 20791296 1317117 1317613 := by
  apply makeRange (bytes:=1024) (mask:=bits2537) (tab:=tab2537) _ tabs2537 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20783104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2537
def bits2538 : ℕ := eval% primeBits 8192 20791296 sieveRows flagsBase
def tab2538 : ℕ := eval% bytePrefixes bits2538 0 1024
theorem raw2538 : primeBits 8192 20791296 sieveRows flagsBase=bits2538 := by decide +kernel
theorem tabs2538 : tab2538=bytePrefixes bits2538 0 1024 := by decide +kernel
def leaf2538 : CountRange 20791296 20799488 1317613 1318096 := by
  apply makeRange (bytes:=1024) (mask:=bits2538) (tab:=tab2538) _ tabs2538 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20791296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2538
def bits2539 : ℕ := eval% primeBits 8192 20799488 sieveRows flagsBase
def tab2539 : ℕ := eval% bytePrefixes bits2539 0 1024
theorem raw2539 : primeBits 8192 20799488 sieveRows flagsBase=bits2539 := by decide +kernel
theorem tabs2539 : tab2539=bytePrefixes bits2539 0 1024 := by decide +kernel
def leaf2539 : CountRange 20799488 20807680 1318096 1318577 := by
  apply makeRange (bytes:=1024) (mask:=bits2539) (tab:=tab2539) _ tabs2539 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20799488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2539
def bits2540 : ℕ := eval% primeBits 8192 20807680 sieveRows flagsBase
def tab2540 : ℕ := eval% bytePrefixes bits2540 0 1024
theorem raw2540 : primeBits 8192 20807680 sieveRows flagsBase=bits2540 := by decide +kernel
theorem tabs2540 : tab2540=bytePrefixes bits2540 0 1024 := by decide +kernel
def leaf2540 : CountRange 20807680 20815872 1318577 1319054 := by
  apply makeRange (bytes:=1024) (mask:=bits2540) (tab:=tab2540) _ tabs2540 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20807680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2540
def bits2541 : ℕ := eval% primeBits 8192 20815872 sieveRows flagsBase
def tab2541 : ℕ := eval% bytePrefixes bits2541 0 1024
theorem raw2541 : primeBits 8192 20815872 sieveRows flagsBase=bits2541 := by decide +kernel
theorem tabs2541 : tab2541=bytePrefixes bits2541 0 1024 := by decide +kernel
def leaf2541 : CountRange 20815872 20824064 1319054 1319516 := by
  apply makeRange (bytes:=1024) (mask:=bits2541) (tab:=tab2541) _ tabs2541 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20815872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2541
def bits2542 : ℕ := eval% primeBits 8192 20824064 sieveRows flagsBase
def tab2542 : ℕ := eval% bytePrefixes bits2542 0 1024
theorem raw2542 : primeBits 8192 20824064 sieveRows flagsBase=bits2542 := by decide +kernel
theorem tabs2542 : tab2542=bytePrefixes bits2542 0 1024 := by decide +kernel
def leaf2542 : CountRange 20824064 20832256 1319516 1319987 := by
  apply makeRange (bytes:=1024) (mask:=bits2542) (tab:=tab2542) _ tabs2542 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20824064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2542
def bits2543 : ℕ := eval% primeBits 8192 20832256 sieveRows flagsBase
def tab2543 : ℕ := eval% bytePrefixes bits2543 0 1024
theorem raw2543 : primeBits 8192 20832256 sieveRows flagsBase=bits2543 := by decide +kernel
theorem tabs2543 : tab2543=bytePrefixes bits2543 0 1024 := by decide +kernel
def leaf2543 : CountRange 20832256 20840448 1319987 1320482 := by
  apply makeRange (bytes:=1024) (mask:=bits2543) (tab:=tab2543) _ tabs2543 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20832256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2543
def bits2544 : ℕ := eval% primeBits 8192 20840448 sieveRows flagsBase
def tab2544 : ℕ := eval% bytePrefixes bits2544 0 1024
theorem raw2544 : primeBits 8192 20840448 sieveRows flagsBase=bits2544 := by decide +kernel
theorem tabs2544 : tab2544=bytePrefixes bits2544 0 1024 := by decide +kernel
def leaf2544 : CountRange 20840448 20848640 1320482 1320988 := by
  apply makeRange (bytes:=1024) (mask:=bits2544) (tab:=tab2544) _ tabs2544 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20840448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2544
def bits2545 : ℕ := eval% primeBits 8192 20848640 sieveRows flagsBase
def tab2545 : ℕ := eval% bytePrefixes bits2545 0 1024
theorem raw2545 : primeBits 8192 20848640 sieveRows flagsBase=bits2545 := by decide +kernel
theorem tabs2545 : tab2545=bytePrefixes bits2545 0 1024 := by decide +kernel
def leaf2545 : CountRange 20848640 20856832 1320988 1321459 := by
  apply makeRange (bytes:=1024) (mask:=bits2545) (tab:=tab2545) _ tabs2545 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20848640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2545
def bits2546 : ℕ := eval% primeBits 8192 20856832 sieveRows flagsBase
def tab2546 : ℕ := eval% bytePrefixes bits2546 0 1024
theorem raw2546 : primeBits 8192 20856832 sieveRows flagsBase=bits2546 := by decide +kernel
theorem tabs2546 : tab2546=bytePrefixes bits2546 0 1024 := by decide +kernel
def leaf2546 : CountRange 20856832 20865024 1321459 1321963 := by
  apply makeRange (bytes:=1024) (mask:=bits2546) (tab:=tab2546) _ tabs2546 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20856832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2546
def bits2547 : ℕ := eval% primeBits 8192 20865024 sieveRows flagsBase
def tab2547 : ℕ := eval% bytePrefixes bits2547 0 1024
theorem raw2547 : primeBits 8192 20865024 sieveRows flagsBase=bits2547 := by decide +kernel
theorem tabs2547 : tab2547=bytePrefixes bits2547 0 1024 := by decide +kernel
def leaf2547 : CountRange 20865024 20873216 1321963 1322445 := by
  apply makeRange (bytes:=1024) (mask:=bits2547) (tab:=tab2547) _ tabs2547 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20865024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2547
def bits2548 : ℕ := eval% primeBits 8192 20873216 sieveRows flagsBase
def tab2548 : ℕ := eval% bytePrefixes bits2548 0 1024
theorem raw2548 : primeBits 8192 20873216 sieveRows flagsBase=bits2548 := by decide +kernel
theorem tabs2548 : tab2548=bytePrefixes bits2548 0 1024 := by decide +kernel
def leaf2548 : CountRange 20873216 20881408 1322445 1322946 := by
  apply makeRange (bytes:=1024) (mask:=bits2548) (tab:=tab2548) _ tabs2548 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20873216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2548
def bits2549 : ℕ := eval% primeBits 8192 20881408 sieveRows flagsBase
def tab2549 : ℕ := eval% bytePrefixes bits2549 0 1024
theorem raw2549 : primeBits 8192 20881408 sieveRows flagsBase=bits2549 := by decide +kernel
theorem tabs2549 : tab2549=bytePrefixes bits2549 0 1024 := by decide +kernel
def leaf2549 : CountRange 20881408 20889600 1322946 1323436 := by
  apply makeRange (bytes:=1024) (mask:=bits2549) (tab:=tab2549) _ tabs2549 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20881408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2549
def bits2550 : ℕ := eval% primeBits 8192 20889600 sieveRows flagsBase
def tab2550 : ℕ := eval% bytePrefixes bits2550 0 1024
theorem raw2550 : primeBits 8192 20889600 sieveRows flagsBase=bits2550 := by decide +kernel
theorem tabs2550 : tab2550=bytePrefixes bits2550 0 1024 := by decide +kernel
def leaf2550 : CountRange 20889600 20897792 1323436 1323909 := by
  apply makeRange (bytes:=1024) (mask:=bits2550) (tab:=tab2550) _ tabs2550 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20889600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2550
def bits2551 : ℕ := eval% primeBits 8192 20897792 sieveRows flagsBase
def tab2551 : ℕ := eval% bytePrefixes bits2551 0 1024
theorem raw2551 : primeBits 8192 20897792 sieveRows flagsBase=bits2551 := by decide +kernel
theorem tabs2551 : tab2551=bytePrefixes bits2551 0 1024 := by decide +kernel
def leaf2551 : CountRange 20897792 20905984 1323909 1324390 := by
  apply makeRange (bytes:=1024) (mask:=bits2551) (tab:=tab2551) _ tabs2551 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20897792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2551
def bits2552 : ℕ := eval% primeBits 8192 20905984 sieveRows flagsBase
def tab2552 : ℕ := eval% bytePrefixes bits2552 0 1024
theorem raw2552 : primeBits 8192 20905984 sieveRows flagsBase=bits2552 := by decide +kernel
theorem tabs2552 : tab2552=bytePrefixes bits2552 0 1024 := by decide +kernel
def leaf2552 : CountRange 20905984 20914176 1324390 1324865 := by
  apply makeRange (bytes:=1024) (mask:=bits2552) (tab:=tab2552) _ tabs2552 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20905984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2552
def bits2553 : ℕ := eval% primeBits 8192 20914176 sieveRows flagsBase
def tab2553 : ℕ := eval% bytePrefixes bits2553 0 1024
theorem raw2553 : primeBits 8192 20914176 sieveRows flagsBase=bits2553 := by decide +kernel
theorem tabs2553 : tab2553=bytePrefixes bits2553 0 1024 := by decide +kernel
def leaf2553 : CountRange 20914176 20922368 1324865 1325356 := by
  apply makeRange (bytes:=1024) (mask:=bits2553) (tab:=tab2553) _ tabs2553 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20914176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2553
def bits2554 : ℕ := eval% primeBits 8192 20922368 sieveRows flagsBase
def tab2554 : ℕ := eval% bytePrefixes bits2554 0 1024
theorem raw2554 : primeBits 8192 20922368 sieveRows flagsBase=bits2554 := by decide +kernel
theorem tabs2554 : tab2554=bytePrefixes bits2554 0 1024 := by decide +kernel
def leaf2554 : CountRange 20922368 20930560 1325356 1325844 := by
  apply makeRange (bytes:=1024) (mask:=bits2554) (tab:=tab2554) _ tabs2554 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20922368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2554
def bits2555 : ℕ := eval% primeBits 8192 20930560 sieveRows flagsBase
def tab2555 : ℕ := eval% bytePrefixes bits2555 0 1024
theorem raw2555 : primeBits 8192 20930560 sieveRows flagsBase=bits2555 := by decide +kernel
theorem tabs2555 : tab2555=bytePrefixes bits2555 0 1024 := by decide +kernel
def leaf2555 : CountRange 20930560 20938752 1325844 1326324 := by
  apply makeRange (bytes:=1024) (mask:=bits2555) (tab:=tab2555) _ tabs2555 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20930560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2555
def bits2556 : ℕ := eval% primeBits 8192 20938752 sieveRows flagsBase
def tab2556 : ℕ := eval% bytePrefixes bits2556 0 1024
theorem raw2556 : primeBits 8192 20938752 sieveRows flagsBase=bits2556 := by decide +kernel
theorem tabs2556 : tab2556=bytePrefixes bits2556 0 1024 := by decide +kernel
def leaf2556 : CountRange 20938752 20946944 1326324 1326790 := by
  apply makeRange (bytes:=1024) (mask:=bits2556) (tab:=tab2556) _ tabs2556 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20938752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2556
def bits2557 : ℕ := eval% primeBits 8192 20946944 sieveRows flagsBase
def tab2557 : ℕ := eval% bytePrefixes bits2557 0 1024
theorem raw2557 : primeBits 8192 20946944 sieveRows flagsBase=bits2557 := by decide +kernel
theorem tabs2557 : tab2557=bytePrefixes bits2557 0 1024 := by decide +kernel
def leaf2557 : CountRange 20946944 20955136 1326790 1327287 := by
  apply makeRange (bytes:=1024) (mask:=bits2557) (tab:=tab2557) _ tabs2557 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20946944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2557
def bits2558 : ℕ := eval% primeBits 8192 20955136 sieveRows flagsBase
def tab2558 : ℕ := eval% bytePrefixes bits2558 0 1024
theorem raw2558 : primeBits 8192 20955136 sieveRows flagsBase=bits2558 := by decide +kernel
theorem tabs2558 : tab2558=bytePrefixes bits2558 0 1024 := by decide +kernel
def leaf2558 : CountRange 20955136 20963328 1327287 1327767 := by
  apply makeRange (bytes:=1024) (mask:=bits2558) (tab:=tab2558) _ tabs2558 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20955136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2558
def bits2559 : ℕ := eval% primeBits 8192 20963328 sieveRows flagsBase
def tab2559 : ℕ := eval% bytePrefixes bits2559 0 1024
theorem raw2559 : primeBits 8192 20963328 sieveRows flagsBase=bits2559 := by decide +kernel
theorem tabs2559 : tab2559=bytePrefixes bits2559 0 1024 := by decide +kernel
def leaf2559 : CountRange 20963328 20971520 1327767 1328230 := by
  apply makeRange (bytes:=1024) (mask:=bits2559) (tab:=tab2559) _ tabs2559 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20963328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2559
def group79 : CountRange 20709376 20971520 1312746 1328230 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2528 leaf2529) (joinRange leaf2530 leaf2531)) (joinRange (joinRange leaf2532 leaf2533) (joinRange leaf2534 leaf2535))) (joinRange (joinRange (joinRange leaf2536 leaf2537) (joinRange leaf2538 leaf2539)) (joinRange (joinRange leaf2540 leaf2541) (joinRange leaf2542 leaf2543)))) (joinRange (joinRange (joinRange (joinRange leaf2544 leaf2545) (joinRange leaf2546 leaf2547)) (joinRange (joinRange leaf2548 leaf2549) (joinRange leaf2550 leaf2551))) (joinRange (joinRange (joinRange leaf2552 leaf2553) (joinRange leaf2554 leaf2555)) (joinRange (joinRange leaf2556 leaf2557) (joinRange leaf2558 leaf2559)))))
end FiroozCount.R11
