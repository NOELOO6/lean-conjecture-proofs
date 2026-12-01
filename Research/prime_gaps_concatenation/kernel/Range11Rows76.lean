import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2432 : ℕ := eval% primeBits 8192 19922944 sieveRows flagsBase
def tab2432 : ℕ := eval% bytePrefixes bits2432 0 1024
theorem raw2432 : primeBits 8192 19922944 sieveRows flagsBase=bits2432 := by decide +kernel
theorem tabs2432 : tab2432=bytePrefixes bits2432 0 1024 := by decide +kernel
def leaf2432 : CountRange 19922944 19931136 1266011 1266493 := by
  apply makeRange (bytes:=1024) (mask:=bits2432) (tab:=tab2432) _ tabs2432 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19922944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2432
def bits2433 : ℕ := eval% primeBits 8192 19931136 sieveRows flagsBase
def tab2433 : ℕ := eval% bytePrefixes bits2433 0 1024
theorem raw2433 : primeBits 8192 19931136 sieveRows flagsBase=bits2433 := by decide +kernel
theorem tabs2433 : tab2433=bytePrefixes bits2433 0 1024 := by decide +kernel
def leaf2433 : CountRange 19931136 19939328 1266493 1266997 := by
  apply makeRange (bytes:=1024) (mask:=bits2433) (tab:=tab2433) _ tabs2433 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19931136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2433
def bits2434 : ℕ := eval% primeBits 8192 19939328 sieveRows flagsBase
def tab2434 : ℕ := eval% bytePrefixes bits2434 0 1024
theorem raw2434 : primeBits 8192 19939328 sieveRows flagsBase=bits2434 := by decide +kernel
theorem tabs2434 : tab2434=bytePrefixes bits2434 0 1024 := by decide +kernel
def leaf2434 : CountRange 19939328 19947520 1266997 1267487 := by
  apply makeRange (bytes:=1024) (mask:=bits2434) (tab:=tab2434) _ tabs2434 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19939328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2434
def bits2435 : ℕ := eval% primeBits 8192 19947520 sieveRows flagsBase
def tab2435 : ℕ := eval% bytePrefixes bits2435 0 1024
theorem raw2435 : primeBits 8192 19947520 sieveRows flagsBase=bits2435 := by decide +kernel
theorem tabs2435 : tab2435=bytePrefixes bits2435 0 1024 := by decide +kernel
def leaf2435 : CountRange 19947520 19955712 1267487 1267965 := by
  apply makeRange (bytes:=1024) (mask:=bits2435) (tab:=tab2435) _ tabs2435 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19947520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2435
def bits2436 : ℕ := eval% primeBits 8192 19955712 sieveRows flagsBase
def tab2436 : ℕ := eval% bytePrefixes bits2436 0 1024
theorem raw2436 : primeBits 8192 19955712 sieveRows flagsBase=bits2436 := by decide +kernel
theorem tabs2436 : tab2436=bytePrefixes bits2436 0 1024 := by decide +kernel
def leaf2436 : CountRange 19955712 19963904 1267965 1268469 := by
  apply makeRange (bytes:=1024) (mask:=bits2436) (tab:=tab2436) _ tabs2436 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19955712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2436
def bits2437 : ℕ := eval% primeBits 8192 19963904 sieveRows flagsBase
def tab2437 : ℕ := eval% bytePrefixes bits2437 0 1024
theorem raw2437 : primeBits 8192 19963904 sieveRows flagsBase=bits2437 := by decide +kernel
theorem tabs2437 : tab2437=bytePrefixes bits2437 0 1024 := by decide +kernel
def leaf2437 : CountRange 19963904 19972096 1268469 1268937 := by
  apply makeRange (bytes:=1024) (mask:=bits2437) (tab:=tab2437) _ tabs2437 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19963904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2437
def bits2438 : ℕ := eval% primeBits 8192 19972096 sieveRows flagsBase
def tab2438 : ℕ := eval% bytePrefixes bits2438 0 1024
theorem raw2438 : primeBits 8192 19972096 sieveRows flagsBase=bits2438 := by decide +kernel
theorem tabs2438 : tab2438=bytePrefixes bits2438 0 1024 := by decide +kernel
def leaf2438 : CountRange 19972096 19980288 1268937 1269428 := by
  apply makeRange (bytes:=1024) (mask:=bits2438) (tab:=tab2438) _ tabs2438 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19972096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2438
def bits2439 : ℕ := eval% primeBits 8192 19980288 sieveRows flagsBase
def tab2439 : ℕ := eval% bytePrefixes bits2439 0 1024
theorem raw2439 : primeBits 8192 19980288 sieveRows flagsBase=bits2439 := by decide +kernel
theorem tabs2439 : tab2439=bytePrefixes bits2439 0 1024 := by decide +kernel
def leaf2439 : CountRange 19980288 19988480 1269428 1269912 := by
  apply makeRange (bytes:=1024) (mask:=bits2439) (tab:=tab2439) _ tabs2439 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19980288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2439
def bits2440 : ℕ := eval% primeBits 8192 19988480 sieveRows flagsBase
def tab2440 : ℕ := eval% bytePrefixes bits2440 0 1024
theorem raw2440 : primeBits 8192 19988480 sieveRows flagsBase=bits2440 := by decide +kernel
theorem tabs2440 : tab2440=bytePrefixes bits2440 0 1024 := by decide +kernel
def leaf2440 : CountRange 19988480 19996672 1269912 1270415 := by
  apply makeRange (bytes:=1024) (mask:=bits2440) (tab:=tab2440) _ tabs2440 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19988480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2440
def bits2441 : ℕ := eval% primeBits 8192 19996672 sieveRows flagsBase
def tab2441 : ℕ := eval% bytePrefixes bits2441 0 1024
theorem raw2441 : primeBits 8192 19996672 sieveRows flagsBase=bits2441 := by decide +kernel
theorem tabs2441 : tab2441=bytePrefixes bits2441 0 1024 := by decide +kernel
def leaf2441 : CountRange 19996672 20004864 1270415 1270895 := by
  apply makeRange (bytes:=1024) (mask:=bits2441) (tab:=tab2441) _ tabs2441 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=19996672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2441
def bits2442 : ℕ := eval% primeBits 8192 20004864 sieveRows flagsBase
def tab2442 : ℕ := eval% bytePrefixes bits2442 0 1024
theorem raw2442 : primeBits 8192 20004864 sieveRows flagsBase=bits2442 := by decide +kernel
theorem tabs2442 : tab2442=bytePrefixes bits2442 0 1024 := by decide +kernel
def leaf2442 : CountRange 20004864 20013056 1270895 1271372 := by
  apply makeRange (bytes:=1024) (mask:=bits2442) (tab:=tab2442) _ tabs2442 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20004864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2442
def bits2443 : ℕ := eval% primeBits 8192 20013056 sieveRows flagsBase
def tab2443 : ℕ := eval% bytePrefixes bits2443 0 1024
theorem raw2443 : primeBits 8192 20013056 sieveRows flagsBase=bits2443 := by decide +kernel
theorem tabs2443 : tab2443=bytePrefixes bits2443 0 1024 := by decide +kernel
def leaf2443 : CountRange 20013056 20021248 1271372 1271873 := by
  apply makeRange (bytes:=1024) (mask:=bits2443) (tab:=tab2443) _ tabs2443 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20013056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2443
def bits2444 : ℕ := eval% primeBits 8192 20021248 sieveRows flagsBase
def tab2444 : ℕ := eval% bytePrefixes bits2444 0 1024
theorem raw2444 : primeBits 8192 20021248 sieveRows flagsBase=bits2444 := by decide +kernel
theorem tabs2444 : tab2444=bytePrefixes bits2444 0 1024 := by decide +kernel
def leaf2444 : CountRange 20021248 20029440 1271873 1272377 := by
  apply makeRange (bytes:=1024) (mask:=bits2444) (tab:=tab2444) _ tabs2444 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20021248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2444
def bits2445 : ℕ := eval% primeBits 8192 20029440 sieveRows flagsBase
def tab2445 : ℕ := eval% bytePrefixes bits2445 0 1024
theorem raw2445 : primeBits 8192 20029440 sieveRows flagsBase=bits2445 := by decide +kernel
theorem tabs2445 : tab2445=bytePrefixes bits2445 0 1024 := by decide +kernel
def leaf2445 : CountRange 20029440 20037632 1272377 1272869 := by
  apply makeRange (bytes:=1024) (mask:=bits2445) (tab:=tab2445) _ tabs2445 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20029440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2445
def bits2446 : ℕ := eval% primeBits 8192 20037632 sieveRows flagsBase
def tab2446 : ℕ := eval% bytePrefixes bits2446 0 1024
theorem raw2446 : primeBits 8192 20037632 sieveRows flagsBase=bits2446 := by decide +kernel
theorem tabs2446 : tab2446=bytePrefixes bits2446 0 1024 := by decide +kernel
def leaf2446 : CountRange 20037632 20045824 1272869 1273357 := by
  apply makeRange (bytes:=1024) (mask:=bits2446) (tab:=tab2446) _ tabs2446 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20037632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2446
def bits2447 : ℕ := eval% primeBits 8192 20045824 sieveRows flagsBase
def tab2447 : ℕ := eval% bytePrefixes bits2447 0 1024
theorem raw2447 : primeBits 8192 20045824 sieveRows flagsBase=bits2447 := by decide +kernel
theorem tabs2447 : tab2447=bytePrefixes bits2447 0 1024 := by decide +kernel
def leaf2447 : CountRange 20045824 20054016 1273357 1273837 := by
  apply makeRange (bytes:=1024) (mask:=bits2447) (tab:=tab2447) _ tabs2447 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20045824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2447
def bits2448 : ℕ := eval% primeBits 8192 20054016 sieveRows flagsBase
def tab2448 : ℕ := eval% bytePrefixes bits2448 0 1024
theorem raw2448 : primeBits 8192 20054016 sieveRows flagsBase=bits2448 := by decide +kernel
theorem tabs2448 : tab2448=bytePrefixes bits2448 0 1024 := by decide +kernel
def leaf2448 : CountRange 20054016 20062208 1273837 1274325 := by
  apply makeRange (bytes:=1024) (mask:=bits2448) (tab:=tab2448) _ tabs2448 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20054016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2448
def bits2449 : ℕ := eval% primeBits 8192 20062208 sieveRows flagsBase
def tab2449 : ℕ := eval% bytePrefixes bits2449 0 1024
theorem raw2449 : primeBits 8192 20062208 sieveRows flagsBase=bits2449 := by decide +kernel
theorem tabs2449 : tab2449=bytePrefixes bits2449 0 1024 := by decide +kernel
def leaf2449 : CountRange 20062208 20070400 1274325 1274812 := by
  apply makeRange (bytes:=1024) (mask:=bits2449) (tab:=tab2449) _ tabs2449 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20062208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2449
def bits2450 : ℕ := eval% primeBits 8192 20070400 sieveRows flagsBase
def tab2450 : ℕ := eval% bytePrefixes bits2450 0 1024
theorem raw2450 : primeBits 8192 20070400 sieveRows flagsBase=bits2450 := by decide +kernel
theorem tabs2450 : tab2450=bytePrefixes bits2450 0 1024 := by decide +kernel
def leaf2450 : CountRange 20070400 20078592 1274812 1275312 := by
  apply makeRange (bytes:=1024) (mask:=bits2450) (tab:=tab2450) _ tabs2450 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20070400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2450
def bits2451 : ℕ := eval% primeBits 8192 20078592 sieveRows flagsBase
def tab2451 : ℕ := eval% bytePrefixes bits2451 0 1024
theorem raw2451 : primeBits 8192 20078592 sieveRows flagsBase=bits2451 := by decide +kernel
theorem tabs2451 : tab2451=bytePrefixes bits2451 0 1024 := by decide +kernel
def leaf2451 : CountRange 20078592 20086784 1275312 1275795 := by
  apply makeRange (bytes:=1024) (mask:=bits2451) (tab:=tab2451) _ tabs2451 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20078592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2451
def bits2452 : ℕ := eval% primeBits 8192 20086784 sieveRows flagsBase
def tab2452 : ℕ := eval% bytePrefixes bits2452 0 1024
theorem raw2452 : primeBits 8192 20086784 sieveRows flagsBase=bits2452 := by decide +kernel
theorem tabs2452 : tab2452=bytePrefixes bits2452 0 1024 := by decide +kernel
def leaf2452 : CountRange 20086784 20094976 1275795 1276283 := by
  apply makeRange (bytes:=1024) (mask:=bits2452) (tab:=tab2452) _ tabs2452 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20086784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2452
def bits2453 : ℕ := eval% primeBits 8192 20094976 sieveRows flagsBase
def tab2453 : ℕ := eval% bytePrefixes bits2453 0 1024
theorem raw2453 : primeBits 8192 20094976 sieveRows flagsBase=bits2453 := by decide +kernel
theorem tabs2453 : tab2453=bytePrefixes bits2453 0 1024 := by decide +kernel
def leaf2453 : CountRange 20094976 20103168 1276283 1276766 := by
  apply makeRange (bytes:=1024) (mask:=bits2453) (tab:=tab2453) _ tabs2453 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20094976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2453
def bits2454 : ℕ := eval% primeBits 8192 20103168 sieveRows flagsBase
def tab2454 : ℕ := eval% bytePrefixes bits2454 0 1024
theorem raw2454 : primeBits 8192 20103168 sieveRows flagsBase=bits2454 := by decide +kernel
theorem tabs2454 : tab2454=bytePrefixes bits2454 0 1024 := by decide +kernel
def leaf2454 : CountRange 20103168 20111360 1276766 1277264 := by
  apply makeRange (bytes:=1024) (mask:=bits2454) (tab:=tab2454) _ tabs2454 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20103168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2454
def bits2455 : ℕ := eval% primeBits 8192 20111360 sieveRows flagsBase
def tab2455 : ℕ := eval% bytePrefixes bits2455 0 1024
theorem raw2455 : primeBits 8192 20111360 sieveRows flagsBase=bits2455 := by decide +kernel
theorem tabs2455 : tab2455=bytePrefixes bits2455 0 1024 := by decide +kernel
def leaf2455 : CountRange 20111360 20119552 1277264 1277733 := by
  apply makeRange (bytes:=1024) (mask:=bits2455) (tab:=tab2455) _ tabs2455 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20111360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2455
def bits2456 : ℕ := eval% primeBits 8192 20119552 sieveRows flagsBase
def tab2456 : ℕ := eval% bytePrefixes bits2456 0 1024
theorem raw2456 : primeBits 8192 20119552 sieveRows flagsBase=bits2456 := by decide +kernel
theorem tabs2456 : tab2456=bytePrefixes bits2456 0 1024 := by decide +kernel
def leaf2456 : CountRange 20119552 20127744 1277733 1278212 := by
  apply makeRange (bytes:=1024) (mask:=bits2456) (tab:=tab2456) _ tabs2456 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20119552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2456
def bits2457 : ℕ := eval% primeBits 8192 20127744 sieveRows flagsBase
def tab2457 : ℕ := eval% bytePrefixes bits2457 0 1024
theorem raw2457 : primeBits 8192 20127744 sieveRows flagsBase=bits2457 := by decide +kernel
theorem tabs2457 : tab2457=bytePrefixes bits2457 0 1024 := by decide +kernel
def leaf2457 : CountRange 20127744 20135936 1278212 1278700 := by
  apply makeRange (bytes:=1024) (mask:=bits2457) (tab:=tab2457) _ tabs2457 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20127744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2457
def bits2458 : ℕ := eval% primeBits 8192 20135936 sieveRows flagsBase
def tab2458 : ℕ := eval% bytePrefixes bits2458 0 1024
theorem raw2458 : primeBits 8192 20135936 sieveRows flagsBase=bits2458 := by decide +kernel
theorem tabs2458 : tab2458=bytePrefixes bits2458 0 1024 := by decide +kernel
def leaf2458 : CountRange 20135936 20144128 1278700 1279174 := by
  apply makeRange (bytes:=1024) (mask:=bits2458) (tab:=tab2458) _ tabs2458 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20135936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2458
def bits2459 : ℕ := eval% primeBits 8192 20144128 sieveRows flagsBase
def tab2459 : ℕ := eval% bytePrefixes bits2459 0 1024
theorem raw2459 : primeBits 8192 20144128 sieveRows flagsBase=bits2459 := by decide +kernel
theorem tabs2459 : tab2459=bytePrefixes bits2459 0 1024 := by decide +kernel
def leaf2459 : CountRange 20144128 20152320 1279174 1279663 := by
  apply makeRange (bytes:=1024) (mask:=bits2459) (tab:=tab2459) _ tabs2459 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20144128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2459
def bits2460 : ℕ := eval% primeBits 8192 20152320 sieveRows flagsBase
def tab2460 : ℕ := eval% bytePrefixes bits2460 0 1024
theorem raw2460 : primeBits 8192 20152320 sieveRows flagsBase=bits2460 := by decide +kernel
theorem tabs2460 : tab2460=bytePrefixes bits2460 0 1024 := by decide +kernel
def leaf2460 : CountRange 20152320 20160512 1279663 1280140 := by
  apply makeRange (bytes:=1024) (mask:=bits2460) (tab:=tab2460) _ tabs2460 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20152320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2460
def bits2461 : ℕ := eval% primeBits 8192 20160512 sieveRows flagsBase
def tab2461 : ℕ := eval% bytePrefixes bits2461 0 1024
theorem raw2461 : primeBits 8192 20160512 sieveRows flagsBase=bits2461 := by decide +kernel
theorem tabs2461 : tab2461=bytePrefixes bits2461 0 1024 := by decide +kernel
def leaf2461 : CountRange 20160512 20168704 1280140 1280646 := by
  apply makeRange (bytes:=1024) (mask:=bits2461) (tab:=tab2461) _ tabs2461 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20160512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2461
def bits2462 : ℕ := eval% primeBits 8192 20168704 sieveRows flagsBase
def tab2462 : ℕ := eval% bytePrefixes bits2462 0 1024
theorem raw2462 : primeBits 8192 20168704 sieveRows flagsBase=bits2462 := by decide +kernel
theorem tabs2462 : tab2462=bytePrefixes bits2462 0 1024 := by decide +kernel
def leaf2462 : CountRange 20168704 20176896 1280646 1281150 := by
  apply makeRange (bytes:=1024) (mask:=bits2462) (tab:=tab2462) _ tabs2462 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20168704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2462
def bits2463 : ℕ := eval% primeBits 8192 20176896 sieveRows flagsBase
def tab2463 : ℕ := eval% bytePrefixes bits2463 0 1024
theorem raw2463 : primeBits 8192 20176896 sieveRows flagsBase=bits2463 := by decide +kernel
theorem tabs2463 : tab2463=bytePrefixes bits2463 0 1024 := by decide +kernel
def leaf2463 : CountRange 20176896 20185088 1281150 1281651 := by
  apply makeRange (bytes:=1024) (mask:=bits2463) (tab:=tab2463) _ tabs2463 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=20176896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2463
def group76 : CountRange 19922944 20185088 1266011 1281651 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2432 leaf2433) (joinRange leaf2434 leaf2435)) (joinRange (joinRange leaf2436 leaf2437) (joinRange leaf2438 leaf2439))) (joinRange (joinRange (joinRange leaf2440 leaf2441) (joinRange leaf2442 leaf2443)) (joinRange (joinRange leaf2444 leaf2445) (joinRange leaf2446 leaf2447)))) (joinRange (joinRange (joinRange (joinRange leaf2448 leaf2449) (joinRange leaf2450 leaf2451)) (joinRange (joinRange leaf2452 leaf2453) (joinRange leaf2454 leaf2455))) (joinRange (joinRange (joinRange leaf2456 leaf2457) (joinRange leaf2458 leaf2459)) (joinRange (joinRange leaf2460 leaf2461) (joinRange leaf2462 leaf2463)))))
end FiroozCount.R11
