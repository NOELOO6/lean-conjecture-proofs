import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1440 : ℕ := eval% primeBits 8192 11796480 sieveRows flagsBase
def tab1440 : ℕ := eval% bytePrefixes bits1440 0 1024
theorem raw1440 : primeBits 8192 11796480 sieveRows flagsBase=bits1440 := by decide +kernel
theorem tabs1440 : tab1440=bytePrefixes bits1440 0 1024 := by decide +kernel
def leaf1440 : CountRange 11796480 11804672 775549 776073 := by
  apply makeRange (bytes:=1024) (mask:=bits1440) (tab:=tab1440) _ tabs1440 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11796480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1440
def bits1441 : ℕ := eval% primeBits 8192 11804672 sieveRows flagsBase
def tab1441 : ℕ := eval% bytePrefixes bits1441 0 1024
theorem raw1441 : primeBits 8192 11804672 sieveRows flagsBase=bits1441 := by decide +kernel
theorem tabs1441 : tab1441=bytePrefixes bits1441 0 1024 := by decide +kernel
def leaf1441 : CountRange 11804672 11812864 776073 776559 := by
  apply makeRange (bytes:=1024) (mask:=bits1441) (tab:=tab1441) _ tabs1441 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11804672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1441
def bits1442 : ℕ := eval% primeBits 8192 11812864 sieveRows flagsBase
def tab1442 : ℕ := eval% bytePrefixes bits1442 0 1024
theorem raw1442 : primeBits 8192 11812864 sieveRows flagsBase=bits1442 := by decide +kernel
theorem tabs1442 : tab1442=bytePrefixes bits1442 0 1024 := by decide +kernel
def leaf1442 : CountRange 11812864 11821056 776559 777069 := by
  apply makeRange (bytes:=1024) (mask:=bits1442) (tab:=tab1442) _ tabs1442 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11812864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1442
def bits1443 : ℕ := eval% primeBits 8192 11821056 sieveRows flagsBase
def tab1443 : ℕ := eval% bytePrefixes bits1443 0 1024
theorem raw1443 : primeBits 8192 11821056 sieveRows flagsBase=bits1443 := by decide +kernel
theorem tabs1443 : tab1443=bytePrefixes bits1443 0 1024 := by decide +kernel
def leaf1443 : CountRange 11821056 11829248 777069 777578 := by
  apply makeRange (bytes:=1024) (mask:=bits1443) (tab:=tab1443) _ tabs1443 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11821056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1443
def bits1444 : ℕ := eval% primeBits 8192 11829248 sieveRows flagsBase
def tab1444 : ℕ := eval% bytePrefixes bits1444 0 1024
theorem raw1444 : primeBits 8192 11829248 sieveRows flagsBase=bits1444 := by decide +kernel
theorem tabs1444 : tab1444=bytePrefixes bits1444 0 1024 := by decide +kernel
def leaf1444 : CountRange 11829248 11837440 777578 778063 := by
  apply makeRange (bytes:=1024) (mask:=bits1444) (tab:=tab1444) _ tabs1444 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11829248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1444
def bits1445 : ℕ := eval% primeBits 8192 11837440 sieveRows flagsBase
def tab1445 : ℕ := eval% bytePrefixes bits1445 0 1024
theorem raw1445 : primeBits 8192 11837440 sieveRows flagsBase=bits1445 := by decide +kernel
theorem tabs1445 : tab1445=bytePrefixes bits1445 0 1024 := by decide +kernel
def leaf1445 : CountRange 11837440 11845632 778063 778539 := by
  apply makeRange (bytes:=1024) (mask:=bits1445) (tab:=tab1445) _ tabs1445 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11837440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1445
def bits1446 : ℕ := eval% primeBits 8192 11845632 sieveRows flagsBase
def tab1446 : ℕ := eval% bytePrefixes bits1446 0 1024
theorem raw1446 : primeBits 8192 11845632 sieveRows flagsBase=bits1446 := by decide +kernel
theorem tabs1446 : tab1446=bytePrefixes bits1446 0 1024 := by decide +kernel
def leaf1446 : CountRange 11845632 11853824 778539 779044 := by
  apply makeRange (bytes:=1024) (mask:=bits1446) (tab:=tab1446) _ tabs1446 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11845632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1446
def bits1447 : ℕ := eval% primeBits 8192 11853824 sieveRows flagsBase
def tab1447 : ℕ := eval% bytePrefixes bits1447 0 1024
theorem raw1447 : primeBits 8192 11853824 sieveRows flagsBase=bits1447 := by decide +kernel
theorem tabs1447 : tab1447=bytePrefixes bits1447 0 1024 := by decide +kernel
def leaf1447 : CountRange 11853824 11862016 779044 779563 := by
  apply makeRange (bytes:=1024) (mask:=bits1447) (tab:=tab1447) _ tabs1447 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11853824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1447
def bits1448 : ℕ := eval% primeBits 8192 11862016 sieveRows flagsBase
def tab1448 : ℕ := eval% bytePrefixes bits1448 0 1024
theorem raw1448 : primeBits 8192 11862016 sieveRows flagsBase=bits1448 := by decide +kernel
theorem tabs1448 : tab1448=bytePrefixes bits1448 0 1024 := by decide +kernel
def leaf1448 : CountRange 11862016 11870208 779563 780081 := by
  apply makeRange (bytes:=1024) (mask:=bits1448) (tab:=tab1448) _ tabs1448 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11862016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1448
def bits1449 : ℕ := eval% primeBits 8192 11870208 sieveRows flagsBase
def tab1449 : ℕ := eval% bytePrefixes bits1449 0 1024
theorem raw1449 : primeBits 8192 11870208 sieveRows flagsBase=bits1449 := by decide +kernel
theorem tabs1449 : tab1449=bytePrefixes bits1449 0 1024 := by decide +kernel
def leaf1449 : CountRange 11870208 11878400 780081 780581 := by
  apply makeRange (bytes:=1024) (mask:=bits1449) (tab:=tab1449) _ tabs1449 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11870208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1449
def bits1450 : ℕ := eval% primeBits 8192 11878400 sieveRows flagsBase
def tab1450 : ℕ := eval% bytePrefixes bits1450 0 1024
theorem raw1450 : primeBits 8192 11878400 sieveRows flagsBase=bits1450 := by decide +kernel
theorem tabs1450 : tab1450=bytePrefixes bits1450 0 1024 := by decide +kernel
def leaf1450 : CountRange 11878400 11886592 780581 781084 := by
  apply makeRange (bytes:=1024) (mask:=bits1450) (tab:=tab1450) _ tabs1450 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11878400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1450
def bits1451 : ℕ := eval% primeBits 8192 11886592 sieveRows flagsBase
def tab1451 : ℕ := eval% bytePrefixes bits1451 0 1024
theorem raw1451 : primeBits 8192 11886592 sieveRows flagsBase=bits1451 := by decide +kernel
theorem tabs1451 : tab1451=bytePrefixes bits1451 0 1024 := by decide +kernel
def leaf1451 : CountRange 11886592 11894784 781084 781575 := by
  apply makeRange (bytes:=1024) (mask:=bits1451) (tab:=tab1451) _ tabs1451 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11886592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1451
def bits1452 : ℕ := eval% primeBits 8192 11894784 sieveRows flagsBase
def tab1452 : ℕ := eval% bytePrefixes bits1452 0 1024
theorem raw1452 : primeBits 8192 11894784 sieveRows flagsBase=bits1452 := by decide +kernel
theorem tabs1452 : tab1452=bytePrefixes bits1452 0 1024 := by decide +kernel
def leaf1452 : CountRange 11894784 11902976 781575 782085 := by
  apply makeRange (bytes:=1024) (mask:=bits1452) (tab:=tab1452) _ tabs1452 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11894784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1452
def bits1453 : ℕ := eval% primeBits 8192 11902976 sieveRows flagsBase
def tab1453 : ℕ := eval% bytePrefixes bits1453 0 1024
theorem raw1453 : primeBits 8192 11902976 sieveRows flagsBase=bits1453 := by decide +kernel
theorem tabs1453 : tab1453=bytePrefixes bits1453 0 1024 := by decide +kernel
def leaf1453 : CountRange 11902976 11911168 782085 782592 := by
  apply makeRange (bytes:=1024) (mask:=bits1453) (tab:=tab1453) _ tabs1453 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11902976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1453
def bits1454 : ℕ := eval% primeBits 8192 11911168 sieveRows flagsBase
def tab1454 : ℕ := eval% bytePrefixes bits1454 0 1024
theorem raw1454 : primeBits 8192 11911168 sieveRows flagsBase=bits1454 := by decide +kernel
theorem tabs1454 : tab1454=bytePrefixes bits1454 0 1024 := by decide +kernel
def leaf1454 : CountRange 11911168 11919360 782592 783097 := by
  apply makeRange (bytes:=1024) (mask:=bits1454) (tab:=tab1454) _ tabs1454 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11911168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1454
def bits1455 : ℕ := eval% primeBits 8192 11919360 sieveRows flagsBase
def tab1455 : ℕ := eval% bytePrefixes bits1455 0 1024
theorem raw1455 : primeBits 8192 11919360 sieveRows flagsBase=bits1455 := by decide +kernel
theorem tabs1455 : tab1455=bytePrefixes bits1455 0 1024 := by decide +kernel
def leaf1455 : CountRange 11919360 11927552 783097 783618 := by
  apply makeRange (bytes:=1024) (mask:=bits1455) (tab:=tab1455) _ tabs1455 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11919360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1455
def bits1456 : ℕ := eval% primeBits 8192 11927552 sieveRows flagsBase
def tab1456 : ℕ := eval% bytePrefixes bits1456 0 1024
theorem raw1456 : primeBits 8192 11927552 sieveRows flagsBase=bits1456 := by decide +kernel
theorem tabs1456 : tab1456=bytePrefixes bits1456 0 1024 := by decide +kernel
def leaf1456 : CountRange 11927552 11935744 783618 784108 := by
  apply makeRange (bytes:=1024) (mask:=bits1456) (tab:=tab1456) _ tabs1456 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11927552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1456
def bits1457 : ℕ := eval% primeBits 8192 11935744 sieveRows flagsBase
def tab1457 : ℕ := eval% bytePrefixes bits1457 0 1024
theorem raw1457 : primeBits 8192 11935744 sieveRows flagsBase=bits1457 := by decide +kernel
theorem tabs1457 : tab1457=bytePrefixes bits1457 0 1024 := by decide +kernel
def leaf1457 : CountRange 11935744 11943936 784108 784612 := by
  apply makeRange (bytes:=1024) (mask:=bits1457) (tab:=tab1457) _ tabs1457 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11935744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1457
def bits1458 : ℕ := eval% primeBits 8192 11943936 sieveRows flagsBase
def tab1458 : ℕ := eval% bytePrefixes bits1458 0 1024
theorem raw1458 : primeBits 8192 11943936 sieveRows flagsBase=bits1458 := by decide +kernel
theorem tabs1458 : tab1458=bytePrefixes bits1458 0 1024 := by decide +kernel
def leaf1458 : CountRange 11943936 11952128 784612 785128 := by
  apply makeRange (bytes:=1024) (mask:=bits1458) (tab:=tab1458) _ tabs1458 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11943936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1458
def bits1459 : ℕ := eval% primeBits 8192 11952128 sieveRows flagsBase
def tab1459 : ℕ := eval% bytePrefixes bits1459 0 1024
theorem raw1459 : primeBits 8192 11952128 sieveRows flagsBase=bits1459 := by decide +kernel
theorem tabs1459 : tab1459=bytePrefixes bits1459 0 1024 := by decide +kernel
def leaf1459 : CountRange 11952128 11960320 785128 785647 := by
  apply makeRange (bytes:=1024) (mask:=bits1459) (tab:=tab1459) _ tabs1459 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11952128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1459
def bits1460 : ℕ := eval% primeBits 8192 11960320 sieveRows flagsBase
def tab1460 : ℕ := eval% bytePrefixes bits1460 0 1024
theorem raw1460 : primeBits 8192 11960320 sieveRows flagsBase=bits1460 := by decide +kernel
theorem tabs1460 : tab1460=bytePrefixes bits1460 0 1024 := by decide +kernel
def leaf1460 : CountRange 11960320 11968512 785647 786141 := by
  apply makeRange (bytes:=1024) (mask:=bits1460) (tab:=tab1460) _ tabs1460 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11960320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1460
def bits1461 : ℕ := eval% primeBits 8192 11968512 sieveRows flagsBase
def tab1461 : ℕ := eval% bytePrefixes bits1461 0 1024
theorem raw1461 : primeBits 8192 11968512 sieveRows flagsBase=bits1461 := by decide +kernel
theorem tabs1461 : tab1461=bytePrefixes bits1461 0 1024 := by decide +kernel
def leaf1461 : CountRange 11968512 11976704 786141 786640 := by
  apply makeRange (bytes:=1024) (mask:=bits1461) (tab:=tab1461) _ tabs1461 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11968512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1461
def bits1462 : ℕ := eval% primeBits 8192 11976704 sieveRows flagsBase
def tab1462 : ℕ := eval% bytePrefixes bits1462 0 1024
theorem raw1462 : primeBits 8192 11976704 sieveRows flagsBase=bits1462 := by decide +kernel
theorem tabs1462 : tab1462=bytePrefixes bits1462 0 1024 := by decide +kernel
def leaf1462 : CountRange 11976704 11984896 786640 787148 := by
  apply makeRange (bytes:=1024) (mask:=bits1462) (tab:=tab1462) _ tabs1462 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11976704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1462
def bits1463 : ℕ := eval% primeBits 8192 11984896 sieveRows flagsBase
def tab1463 : ℕ := eval% bytePrefixes bits1463 0 1024
theorem raw1463 : primeBits 8192 11984896 sieveRows flagsBase=bits1463 := by decide +kernel
theorem tabs1463 : tab1463=bytePrefixes bits1463 0 1024 := by decide +kernel
def leaf1463 : CountRange 11984896 11993088 787148 787643 := by
  apply makeRange (bytes:=1024) (mask:=bits1463) (tab:=tab1463) _ tabs1463 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11984896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1463
def bits1464 : ℕ := eval% primeBits 8192 11993088 sieveRows flagsBase
def tab1464 : ℕ := eval% bytePrefixes bits1464 0 1024
theorem raw1464 : primeBits 8192 11993088 sieveRows flagsBase=bits1464 := by decide +kernel
theorem tabs1464 : tab1464=bytePrefixes bits1464 0 1024 := by decide +kernel
def leaf1464 : CountRange 11993088 12001280 787643 788139 := by
  apply makeRange (bytes:=1024) (mask:=bits1464) (tab:=tab1464) _ tabs1464 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11993088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1464
def bits1465 : ℕ := eval% primeBits 8192 12001280 sieveRows flagsBase
def tab1465 : ℕ := eval% bytePrefixes bits1465 0 1024
theorem raw1465 : primeBits 8192 12001280 sieveRows flagsBase=bits1465 := by decide +kernel
theorem tabs1465 : tab1465=bytePrefixes bits1465 0 1024 := by decide +kernel
def leaf1465 : CountRange 12001280 12009472 788139 788622 := by
  apply makeRange (bytes:=1024) (mask:=bits1465) (tab:=tab1465) _ tabs1465 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12001280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1465
def bits1466 : ℕ := eval% primeBits 8192 12009472 sieveRows flagsBase
def tab1466 : ℕ := eval% bytePrefixes bits1466 0 1024
theorem raw1466 : primeBits 8192 12009472 sieveRows flagsBase=bits1466 := by decide +kernel
theorem tabs1466 : tab1466=bytePrefixes bits1466 0 1024 := by decide +kernel
def leaf1466 : CountRange 12009472 12017664 788622 789148 := by
  apply makeRange (bytes:=1024) (mask:=bits1466) (tab:=tab1466) _ tabs1466 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12009472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1466
def bits1467 : ℕ := eval% primeBits 8192 12017664 sieveRows flagsBase
def tab1467 : ℕ := eval% bytePrefixes bits1467 0 1024
theorem raw1467 : primeBits 8192 12017664 sieveRows flagsBase=bits1467 := by decide +kernel
theorem tabs1467 : tab1467=bytePrefixes bits1467 0 1024 := by decide +kernel
def leaf1467 : CountRange 12017664 12025856 789148 789635 := by
  apply makeRange (bytes:=1024) (mask:=bits1467) (tab:=tab1467) _ tabs1467 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12017664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1467
def bits1468 : ℕ := eval% primeBits 8192 12025856 sieveRows flagsBase
def tab1468 : ℕ := eval% bytePrefixes bits1468 0 1024
theorem raw1468 : primeBits 8192 12025856 sieveRows flagsBase=bits1468 := by decide +kernel
theorem tabs1468 : tab1468=bytePrefixes bits1468 0 1024 := by decide +kernel
def leaf1468 : CountRange 12025856 12034048 789635 790123 := by
  apply makeRange (bytes:=1024) (mask:=bits1468) (tab:=tab1468) _ tabs1468 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12025856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1468
def bits1469 : ℕ := eval% primeBits 8192 12034048 sieveRows flagsBase
def tab1469 : ℕ := eval% bytePrefixes bits1469 0 1024
theorem raw1469 : primeBits 8192 12034048 sieveRows flagsBase=bits1469 := by decide +kernel
theorem tabs1469 : tab1469=bytePrefixes bits1469 0 1024 := by decide +kernel
def leaf1469 : CountRange 12034048 12042240 790123 790634 := by
  apply makeRange (bytes:=1024) (mask:=bits1469) (tab:=tab1469) _ tabs1469 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12034048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1469
def bits1470 : ℕ := eval% primeBits 8192 12042240 sieveRows flagsBase
def tab1470 : ℕ := eval% bytePrefixes bits1470 0 1024
theorem raw1470 : primeBits 8192 12042240 sieveRows flagsBase=bits1470 := by decide +kernel
theorem tabs1470 : tab1470=bytePrefixes bits1470 0 1024 := by decide +kernel
def leaf1470 : CountRange 12042240 12050432 790634 791144 := by
  apply makeRange (bytes:=1024) (mask:=bits1470) (tab:=tab1470) _ tabs1470 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12042240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1470
def bits1471 : ℕ := eval% primeBits 8192 12050432 sieveRows flagsBase
def tab1471 : ℕ := eval% bytePrefixes bits1471 0 1024
theorem raw1471 : primeBits 8192 12050432 sieveRows flagsBase=bits1471 := by decide +kernel
theorem tabs1471 : tab1471=bytePrefixes bits1471 0 1024 := by decide +kernel
def leaf1471 : CountRange 12050432 12058624 791144 791652 := by
  apply makeRange (bytes:=1024) (mask:=bits1471) (tab:=tab1471) _ tabs1471 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12050432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1471
def group45 : CountRange 11796480 12058624 775549 791652 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1440 leaf1441) (joinRange leaf1442 leaf1443)) (joinRange (joinRange leaf1444 leaf1445) (joinRange leaf1446 leaf1447))) (joinRange (joinRange (joinRange leaf1448 leaf1449) (joinRange leaf1450 leaf1451)) (joinRange (joinRange leaf1452 leaf1453) (joinRange leaf1454 leaf1455)))) (joinRange (joinRange (joinRange (joinRange leaf1456 leaf1457) (joinRange leaf1458 leaf1459)) (joinRange (joinRange leaf1460 leaf1461) (joinRange leaf1462 leaf1463))) (joinRange (joinRange (joinRange leaf1464 leaf1465) (joinRange leaf1466 leaf1467)) (joinRange (joinRange leaf1468 leaf1469) (joinRange leaf1470 leaf1471)))))
end FiroozCount.R11
