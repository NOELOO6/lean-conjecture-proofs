import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2560 : ℕ := eval% primeBits 8192 20971520 sieveRows flagsBase
def tab2560 : ℕ := eval% bytePrefixes bits2560 0 1024
theorem raw2560 : primeBits 8192 20971520 sieveRows flagsBase=bits2560 := by decide +kernel
theorem tabs2560 : tab2560=bytePrefixes bits2560 0 1024 := by decide +kernel
def leaf2560 : CountRange 20971520 20979712 1328230 1328734 := by
  apply makeRange (bytes:=1024) (mask:=bits2560) (tab:=tab2560) _ tabs2560 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20971520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2560
def bits2561 : ℕ := eval% primeBits 8192 20979712 sieveRows flagsBase
def tab2561 : ℕ := eval% bytePrefixes bits2561 0 1024
theorem raw2561 : primeBits 8192 20979712 sieveRows flagsBase=bits2561 := by decide +kernel
theorem tabs2561 : tab2561=bytePrefixes bits2561 0 1024 := by decide +kernel
def leaf2561 : CountRange 20979712 20987904 1328734 1329236 := by
  apply makeRange (bytes:=1024) (mask:=bits2561) (tab:=tab2561) _ tabs2561 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20979712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2561
def bits2562 : ℕ := eval% primeBits 8192 20987904 sieveRows flagsBase
def tab2562 : ℕ := eval% bytePrefixes bits2562 0 1024
theorem raw2562 : primeBits 8192 20987904 sieveRows flagsBase=bits2562 := by decide +kernel
theorem tabs2562 : tab2562=bytePrefixes bits2562 0 1024 := by decide +kernel
def leaf2562 : CountRange 20987904 20996096 1329236 1329730 := by
  apply makeRange (bytes:=1024) (mask:=bits2562) (tab:=tab2562) _ tabs2562 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20987904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2562
def bits2563 : ℕ := eval% primeBits 8192 20996096 sieveRows flagsBase
def tab2563 : ℕ := eval% bytePrefixes bits2563 0 1024
theorem raw2563 : primeBits 8192 20996096 sieveRows flagsBase=bits2563 := by decide +kernel
theorem tabs2563 : tab2563=bytePrefixes bits2563 0 1024 := by decide +kernel
def leaf2563 : CountRange 20996096 21004288 1329730 1330204 := by
  apply makeRange (bytes:=1024) (mask:=bits2563) (tab:=tab2563) _ tabs2563 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20996096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2563
def bits2564 : ℕ := eval% primeBits 8192 21004288 sieveRows flagsBase
def tab2564 : ℕ := eval% bytePrefixes bits2564 0 1024
theorem raw2564 : primeBits 8192 21004288 sieveRows flagsBase=bits2564 := by decide +kernel
theorem tabs2564 : tab2564=bytePrefixes bits2564 0 1024 := by decide +kernel
def leaf2564 : CountRange 21004288 21012480 1330204 1330714 := by
  apply makeRange (bytes:=1024) (mask:=bits2564) (tab:=tab2564) _ tabs2564 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21004288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2564
def bits2565 : ℕ := eval% primeBits 8192 21012480 sieveRows flagsBase
def tab2565 : ℕ := eval% bytePrefixes bits2565 0 1024
theorem raw2565 : primeBits 8192 21012480 sieveRows flagsBase=bits2565 := by decide +kernel
theorem tabs2565 : tab2565=bytePrefixes bits2565 0 1024 := by decide +kernel
def leaf2565 : CountRange 21012480 21020672 1330714 1331214 := by
  apply makeRange (bytes:=1024) (mask:=bits2565) (tab:=tab2565) _ tabs2565 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21012480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2565
def bits2566 : ℕ := eval% primeBits 8192 21020672 sieveRows flagsBase
def tab2566 : ℕ := eval% bytePrefixes bits2566 0 1024
theorem raw2566 : primeBits 8192 21020672 sieveRows flagsBase=bits2566 := by decide +kernel
theorem tabs2566 : tab2566=bytePrefixes bits2566 0 1024 := by decide +kernel
def leaf2566 : CountRange 21020672 21028864 1331214 1331698 := by
  apply makeRange (bytes:=1024) (mask:=bits2566) (tab:=tab2566) _ tabs2566 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21020672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2566
def bits2567 : ℕ := eval% primeBits 8192 21028864 sieveRows flagsBase
def tab2567 : ℕ := eval% bytePrefixes bits2567 0 1024
theorem raw2567 : primeBits 8192 21028864 sieveRows flagsBase=bits2567 := by decide +kernel
theorem tabs2567 : tab2567=bytePrefixes bits2567 0 1024 := by decide +kernel
def leaf2567 : CountRange 21028864 21037056 1331698 1332174 := by
  apply makeRange (bytes:=1024) (mask:=bits2567) (tab:=tab2567) _ tabs2567 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21028864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2567
def bits2568 : ℕ := eval% primeBits 8192 21037056 sieveRows flagsBase
def tab2568 : ℕ := eval% bytePrefixes bits2568 0 1024
theorem raw2568 : primeBits 8192 21037056 sieveRows flagsBase=bits2568 := by decide +kernel
theorem tabs2568 : tab2568=bytePrefixes bits2568 0 1024 := by decide +kernel
def leaf2568 : CountRange 21037056 21045248 1332174 1332665 := by
  apply makeRange (bytes:=1024) (mask:=bits2568) (tab:=tab2568) _ tabs2568 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21037056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2568
def bits2569 : ℕ := eval% primeBits 8192 21045248 sieveRows flagsBase
def tab2569 : ℕ := eval% bytePrefixes bits2569 0 1024
theorem raw2569 : primeBits 8192 21045248 sieveRows flagsBase=bits2569 := by decide +kernel
theorem tabs2569 : tab2569=bytePrefixes bits2569 0 1024 := by decide +kernel
def leaf2569 : CountRange 21045248 21053440 1332665 1333151 := by
  apply makeRange (bytes:=1024) (mask:=bits2569) (tab:=tab2569) _ tabs2569 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21045248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2569
def bits2570 : ℕ := eval% primeBits 8192 21053440 sieveRows flagsBase
def tab2570 : ℕ := eval% bytePrefixes bits2570 0 1024
theorem raw2570 : primeBits 8192 21053440 sieveRows flagsBase=bits2570 := by decide +kernel
theorem tabs2570 : tab2570=bytePrefixes bits2570 0 1024 := by decide +kernel
def leaf2570 : CountRange 21053440 21061632 1333151 1333647 := by
  apply makeRange (bytes:=1024) (mask:=bits2570) (tab:=tab2570) _ tabs2570 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21053440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2570
def bits2571 : ℕ := eval% primeBits 8192 21061632 sieveRows flagsBase
def tab2571 : ℕ := eval% bytePrefixes bits2571 0 1024
theorem raw2571 : primeBits 8192 21061632 sieveRows flagsBase=bits2571 := by decide +kernel
theorem tabs2571 : tab2571=bytePrefixes bits2571 0 1024 := by decide +kernel
def leaf2571 : CountRange 21061632 21069824 1333647 1334120 := by
  apply makeRange (bytes:=1024) (mask:=bits2571) (tab:=tab2571) _ tabs2571 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21061632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2571
def bits2572 : ℕ := eval% primeBits 8192 21069824 sieveRows flagsBase
def tab2572 : ℕ := eval% bytePrefixes bits2572 0 1024
theorem raw2572 : primeBits 8192 21069824 sieveRows flagsBase=bits2572 := by decide +kernel
theorem tabs2572 : tab2572=bytePrefixes bits2572 0 1024 := by decide +kernel
def leaf2572 : CountRange 21069824 21078016 1334120 1334604 := by
  apply makeRange (bytes:=1024) (mask:=bits2572) (tab:=tab2572) _ tabs2572 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21069824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2572
def bits2573 : ℕ := eval% primeBits 8192 21078016 sieveRows flagsBase
def tab2573 : ℕ := eval% bytePrefixes bits2573 0 1024
theorem raw2573 : primeBits 8192 21078016 sieveRows flagsBase=bits2573 := by decide +kernel
theorem tabs2573 : tab2573=bytePrefixes bits2573 0 1024 := by decide +kernel
def leaf2573 : CountRange 21078016 21086208 1334604 1335083 := by
  apply makeRange (bytes:=1024) (mask:=bits2573) (tab:=tab2573) _ tabs2573 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21078016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2573
def bits2574 : ℕ := eval% primeBits 8192 21086208 sieveRows flagsBase
def tab2574 : ℕ := eval% bytePrefixes bits2574 0 1024
theorem raw2574 : primeBits 8192 21086208 sieveRows flagsBase=bits2574 := by decide +kernel
theorem tabs2574 : tab2574=bytePrefixes bits2574 0 1024 := by decide +kernel
def leaf2574 : CountRange 21086208 21094400 1335083 1335550 := by
  apply makeRange (bytes:=1024) (mask:=bits2574) (tab:=tab2574) _ tabs2574 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21086208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2574
def bits2575 : ℕ := eval% primeBits 8192 21094400 sieveRows flagsBase
def tab2575 : ℕ := eval% bytePrefixes bits2575 0 1024
theorem raw2575 : primeBits 8192 21094400 sieveRows flagsBase=bits2575 := by decide +kernel
theorem tabs2575 : tab2575=bytePrefixes bits2575 0 1024 := by decide +kernel
def leaf2575 : CountRange 21094400 21102592 1335550 1336041 := by
  apply makeRange (bytes:=1024) (mask:=bits2575) (tab:=tab2575) _ tabs2575 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21094400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2575
def bits2576 : ℕ := eval% primeBits 8192 21102592 sieveRows flagsBase
def tab2576 : ℕ := eval% bytePrefixes bits2576 0 1024
theorem raw2576 : primeBits 8192 21102592 sieveRows flagsBase=bits2576 := by decide +kernel
theorem tabs2576 : tab2576=bytePrefixes bits2576 0 1024 := by decide +kernel
def leaf2576 : CountRange 21102592 21110784 1336041 1336518 := by
  apply makeRange (bytes:=1024) (mask:=bits2576) (tab:=tab2576) _ tabs2576 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21102592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2576
def bits2577 : ℕ := eval% primeBits 8192 21110784 sieveRows flagsBase
def tab2577 : ℕ := eval% bytePrefixes bits2577 0 1024
theorem raw2577 : primeBits 8192 21110784 sieveRows flagsBase=bits2577 := by decide +kernel
theorem tabs2577 : tab2577=bytePrefixes bits2577 0 1024 := by decide +kernel
def leaf2577 : CountRange 21110784 21118976 1336518 1337011 := by
  apply makeRange (bytes:=1024) (mask:=bits2577) (tab:=tab2577) _ tabs2577 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21110784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2577
def bits2578 : ℕ := eval% primeBits 8192 21118976 sieveRows flagsBase
def tab2578 : ℕ := eval% bytePrefixes bits2578 0 1024
theorem raw2578 : primeBits 8192 21118976 sieveRows flagsBase=bits2578 := by decide +kernel
theorem tabs2578 : tab2578=bytePrefixes bits2578 0 1024 := by decide +kernel
def leaf2578 : CountRange 21118976 21127168 1337011 1337503 := by
  apply makeRange (bytes:=1024) (mask:=bits2578) (tab:=tab2578) _ tabs2578 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21118976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2578
def bits2579 : ℕ := eval% primeBits 8192 21127168 sieveRows flagsBase
def tab2579 : ℕ := eval% bytePrefixes bits2579 0 1024
theorem raw2579 : primeBits 8192 21127168 sieveRows flagsBase=bits2579 := by decide +kernel
theorem tabs2579 : tab2579=bytePrefixes bits2579 0 1024 := by decide +kernel
def leaf2579 : CountRange 21127168 21135360 1337503 1337983 := by
  apply makeRange (bytes:=1024) (mask:=bits2579) (tab:=tab2579) _ tabs2579 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21127168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2579
def bits2580 : ℕ := eval% primeBits 8192 21135360 sieveRows flagsBase
def tab2580 : ℕ := eval% bytePrefixes bits2580 0 1024
theorem raw2580 : primeBits 8192 21135360 sieveRows flagsBase=bits2580 := by decide +kernel
theorem tabs2580 : tab2580=bytePrefixes bits2580 0 1024 := by decide +kernel
def leaf2580 : CountRange 21135360 21143552 1337983 1338479 := by
  apply makeRange (bytes:=1024) (mask:=bits2580) (tab:=tab2580) _ tabs2580 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21135360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2580
def bits2581 : ℕ := eval% primeBits 8192 21143552 sieveRows flagsBase
def tab2581 : ℕ := eval% bytePrefixes bits2581 0 1024
theorem raw2581 : primeBits 8192 21143552 sieveRows flagsBase=bits2581 := by decide +kernel
theorem tabs2581 : tab2581=bytePrefixes bits2581 0 1024 := by decide +kernel
def leaf2581 : CountRange 21143552 21151744 1338479 1338961 := by
  apply makeRange (bytes:=1024) (mask:=bits2581) (tab:=tab2581) _ tabs2581 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21143552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2581
def bits2582 : ℕ := eval% primeBits 8192 21151744 sieveRows flagsBase
def tab2582 : ℕ := eval% bytePrefixes bits2582 0 1024
theorem raw2582 : primeBits 8192 21151744 sieveRows flagsBase=bits2582 := by decide +kernel
theorem tabs2582 : tab2582=bytePrefixes bits2582 0 1024 := by decide +kernel
def leaf2582 : CountRange 21151744 21159936 1338961 1339416 := by
  apply makeRange (bytes:=1024) (mask:=bits2582) (tab:=tab2582) _ tabs2582 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21151744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2582
def bits2583 : ℕ := eval% primeBits 8192 21159936 sieveRows flagsBase
def tab2583 : ℕ := eval% bytePrefixes bits2583 0 1024
theorem raw2583 : primeBits 8192 21159936 sieveRows flagsBase=bits2583 := by decide +kernel
theorem tabs2583 : tab2583=bytePrefixes bits2583 0 1024 := by decide +kernel
def leaf2583 : CountRange 21159936 21168128 1339416 1339893 := by
  apply makeRange (bytes:=1024) (mask:=bits2583) (tab:=tab2583) _ tabs2583 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21159936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2583
def bits2584 : ℕ := eval% primeBits 8192 21168128 sieveRows flagsBase
def tab2584 : ℕ := eval% bytePrefixes bits2584 0 1024
theorem raw2584 : primeBits 8192 21168128 sieveRows flagsBase=bits2584 := by decide +kernel
theorem tabs2584 : tab2584=bytePrefixes bits2584 0 1024 := by decide +kernel
def leaf2584 : CountRange 21168128 21176320 1339893 1340390 := by
  apply makeRange (bytes:=1024) (mask:=bits2584) (tab:=tab2584) _ tabs2584 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21168128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2584
def bits2585 : ℕ := eval% primeBits 8192 21176320 sieveRows flagsBase
def tab2585 : ℕ := eval% bytePrefixes bits2585 0 1024
theorem raw2585 : primeBits 8192 21176320 sieveRows flagsBase=bits2585 := by decide +kernel
theorem tabs2585 : tab2585=bytePrefixes bits2585 0 1024 := by decide +kernel
def leaf2585 : CountRange 21176320 21184512 1340390 1340878 := by
  apply makeRange (bytes:=1024) (mask:=bits2585) (tab:=tab2585) _ tabs2585 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21176320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2585
def bits2586 : ℕ := eval% primeBits 8192 21184512 sieveRows flagsBase
def tab2586 : ℕ := eval% bytePrefixes bits2586 0 1024
theorem raw2586 : primeBits 8192 21184512 sieveRows flagsBase=bits2586 := by decide +kernel
theorem tabs2586 : tab2586=bytePrefixes bits2586 0 1024 := by decide +kernel
def leaf2586 : CountRange 21184512 21192704 1340878 1341354 := by
  apply makeRange (bytes:=1024) (mask:=bits2586) (tab:=tab2586) _ tabs2586 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21184512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2586
def bits2587 : ℕ := eval% primeBits 8192 21192704 sieveRows flagsBase
def tab2587 : ℕ := eval% bytePrefixes bits2587 0 1024
theorem raw2587 : primeBits 8192 21192704 sieveRows flagsBase=bits2587 := by decide +kernel
theorem tabs2587 : tab2587=bytePrefixes bits2587 0 1024 := by decide +kernel
def leaf2587 : CountRange 21192704 21200896 1341354 1341843 := by
  apply makeRange (bytes:=1024) (mask:=bits2587) (tab:=tab2587) _ tabs2587 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21192704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2587
def bits2588 : ℕ := eval% primeBits 8192 21200896 sieveRows flagsBase
def tab2588 : ℕ := eval% bytePrefixes bits2588 0 1024
theorem raw2588 : primeBits 8192 21200896 sieveRows flagsBase=bits2588 := by decide +kernel
theorem tabs2588 : tab2588=bytePrefixes bits2588 0 1024 := by decide +kernel
def leaf2588 : CountRange 21200896 21209088 1341843 1342329 := by
  apply makeRange (bytes:=1024) (mask:=bits2588) (tab:=tab2588) _ tabs2588 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21200896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2588
def bits2589 : ℕ := eval% primeBits 8192 21209088 sieveRows flagsBase
def tab2589 : ℕ := eval% bytePrefixes bits2589 0 1024
theorem raw2589 : primeBits 8192 21209088 sieveRows flagsBase=bits2589 := by decide +kernel
theorem tabs2589 : tab2589=bytePrefixes bits2589 0 1024 := by decide +kernel
def leaf2589 : CountRange 21209088 21217280 1342329 1342803 := by
  apply makeRange (bytes:=1024) (mask:=bits2589) (tab:=tab2589) _ tabs2589 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21209088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2589
def bits2590 : ℕ := eval% primeBits 8192 21217280 sieveRows flagsBase
def tab2590 : ℕ := eval% bytePrefixes bits2590 0 1024
theorem raw2590 : primeBits 8192 21217280 sieveRows flagsBase=bits2590 := by decide +kernel
theorem tabs2590 : tab2590=bytePrefixes bits2590 0 1024 := by decide +kernel
def leaf2590 : CountRange 21217280 21225472 1342803 1343274 := by
  apply makeRange (bytes:=1024) (mask:=bits2590) (tab:=tab2590) _ tabs2590 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21217280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2590
def bits2591 : ℕ := eval% primeBits 8192 21225472 sieveRows flagsBase
def tab2591 : ℕ := eval% bytePrefixes bits2591 0 1024
theorem raw2591 : primeBits 8192 21225472 sieveRows flagsBase=bits2591 := by decide +kernel
theorem tabs2591 : tab2591=bytePrefixes bits2591 0 1024 := by decide +kernel
def leaf2591 : CountRange 21225472 21233664 1343274 1343756 := by
  apply makeRange (bytes:=1024) (mask:=bits2591) (tab:=tab2591) _ tabs2591 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21225472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2591
def group80 : CountRange 20971520 21233664 1328230 1343756 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2560 leaf2561) (joinRange leaf2562 leaf2563)) (joinRange (joinRange leaf2564 leaf2565) (joinRange leaf2566 leaf2567))) (joinRange (joinRange (joinRange leaf2568 leaf2569) (joinRange leaf2570 leaf2571)) (joinRange (joinRange leaf2572 leaf2573) (joinRange leaf2574 leaf2575)))) (joinRange (joinRange (joinRange (joinRange leaf2576 leaf2577) (joinRange leaf2578 leaf2579)) (joinRange (joinRange leaf2580 leaf2581) (joinRange leaf2582 leaf2583))) (joinRange (joinRange (joinRange leaf2584 leaf2585) (joinRange leaf2586 leaf2587)) (joinRange (joinRange leaf2588 leaf2589) (joinRange leaf2590 leaf2591)))))
end FiroozCount.R11
