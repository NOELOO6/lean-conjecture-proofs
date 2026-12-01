import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1472 : ℕ := eval% primeBits 8192 12058624 sieveRows flagsBase
def tab1472 : ℕ := eval% bytePrefixes bits1472 0 1024
theorem raw1472 : primeBits 8192 12058624 sieveRows flagsBase=bits1472 := by decide +kernel
theorem tabs1472 : tab1472=bytePrefixes bits1472 0 1024 := by decide +kernel
def leaf1472 : CountRange 12058624 12066816 791652 792164 := by
  apply makeRange (bytes:=1024) (mask:=bits1472) (tab:=tab1472) _ tabs1472 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12058624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1472
def bits1473 : ℕ := eval% primeBits 8192 12066816 sieveRows flagsBase
def tab1473 : ℕ := eval% bytePrefixes bits1473 0 1024
theorem raw1473 : primeBits 8192 12066816 sieveRows flagsBase=bits1473 := by decide +kernel
theorem tabs1473 : tab1473=bytePrefixes bits1473 0 1024 := by decide +kernel
def leaf1473 : CountRange 12066816 12075008 792164 792661 := by
  apply makeRange (bytes:=1024) (mask:=bits1473) (tab:=tab1473) _ tabs1473 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12066816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1473
def bits1474 : ℕ := eval% primeBits 8192 12075008 sieveRows flagsBase
def tab1474 : ℕ := eval% bytePrefixes bits1474 0 1024
theorem raw1474 : primeBits 8192 12075008 sieveRows flagsBase=bits1474 := by decide +kernel
theorem tabs1474 : tab1474=bytePrefixes bits1474 0 1024 := by decide +kernel
def leaf1474 : CountRange 12075008 12083200 792661 793149 := by
  apply makeRange (bytes:=1024) (mask:=bits1474) (tab:=tab1474) _ tabs1474 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12075008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1474
def bits1475 : ℕ := eval% primeBits 8192 12083200 sieveRows flagsBase
def tab1475 : ℕ := eval% bytePrefixes bits1475 0 1024
theorem raw1475 : primeBits 8192 12083200 sieveRows flagsBase=bits1475 := by decide +kernel
theorem tabs1475 : tab1475=bytePrefixes bits1475 0 1024 := by decide +kernel
def leaf1475 : CountRange 12083200 12091392 793149 793650 := by
  apply makeRange (bytes:=1024) (mask:=bits1475) (tab:=tab1475) _ tabs1475 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12083200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1475
def bits1476 : ℕ := eval% primeBits 8192 12091392 sieveRows flagsBase
def tab1476 : ℕ := eval% bytePrefixes bits1476 0 1024
theorem raw1476 : primeBits 8192 12091392 sieveRows flagsBase=bits1476 := by decide +kernel
theorem tabs1476 : tab1476=bytePrefixes bits1476 0 1024 := by decide +kernel
def leaf1476 : CountRange 12091392 12099584 793650 794126 := by
  apply makeRange (bytes:=1024) (mask:=bits1476) (tab:=tab1476) _ tabs1476 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12091392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1476
def bits1477 : ℕ := eval% primeBits 8192 12099584 sieveRows flagsBase
def tab1477 : ℕ := eval% bytePrefixes bits1477 0 1024
theorem raw1477 : primeBits 8192 12099584 sieveRows flagsBase=bits1477 := by decide +kernel
theorem tabs1477 : tab1477=bytePrefixes bits1477 0 1024 := by decide +kernel
def leaf1477 : CountRange 12099584 12107776 794126 794640 := by
  apply makeRange (bytes:=1024) (mask:=bits1477) (tab:=tab1477) _ tabs1477 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12099584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1477
def bits1478 : ℕ := eval% primeBits 8192 12107776 sieveRows flagsBase
def tab1478 : ℕ := eval% bytePrefixes bits1478 0 1024
theorem raw1478 : primeBits 8192 12107776 sieveRows flagsBase=bits1478 := by decide +kernel
theorem tabs1478 : tab1478=bytePrefixes bits1478 0 1024 := by decide +kernel
def leaf1478 : CountRange 12107776 12115968 794640 795152 := by
  apply makeRange (bytes:=1024) (mask:=bits1478) (tab:=tab1478) _ tabs1478 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12107776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1478
def bits1479 : ℕ := eval% primeBits 8192 12115968 sieveRows flagsBase
def tab1479 : ℕ := eval% bytePrefixes bits1479 0 1024
theorem raw1479 : primeBits 8192 12115968 sieveRows flagsBase=bits1479 := by decide +kernel
theorem tabs1479 : tab1479=bytePrefixes bits1479 0 1024 := by decide +kernel
def leaf1479 : CountRange 12115968 12124160 795152 795652 := by
  apply makeRange (bytes:=1024) (mask:=bits1479) (tab:=tab1479) _ tabs1479 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12115968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1479
def bits1480 : ℕ := eval% primeBits 8192 12124160 sieveRows flagsBase
def tab1480 : ℕ := eval% bytePrefixes bits1480 0 1024
theorem raw1480 : primeBits 8192 12124160 sieveRows flagsBase=bits1480 := by decide +kernel
theorem tabs1480 : tab1480=bytePrefixes bits1480 0 1024 := by decide +kernel
def leaf1480 : CountRange 12124160 12132352 795652 796134 := by
  apply makeRange (bytes:=1024) (mask:=bits1480) (tab:=tab1480) _ tabs1480 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12124160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1480
def bits1481 : ℕ := eval% primeBits 8192 12132352 sieveRows flagsBase
def tab1481 : ℕ := eval% bytePrefixes bits1481 0 1024
theorem raw1481 : primeBits 8192 12132352 sieveRows flagsBase=bits1481 := by decide +kernel
theorem tabs1481 : tab1481=bytePrefixes bits1481 0 1024 := by decide +kernel
def leaf1481 : CountRange 12132352 12140544 796134 796654 := by
  apply makeRange (bytes:=1024) (mask:=bits1481) (tab:=tab1481) _ tabs1481 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12132352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1481
def bits1482 : ℕ := eval% primeBits 8192 12140544 sieveRows flagsBase
def tab1482 : ℕ := eval% bytePrefixes bits1482 0 1024
theorem raw1482 : primeBits 8192 12140544 sieveRows flagsBase=bits1482 := by decide +kernel
theorem tabs1482 : tab1482=bytePrefixes bits1482 0 1024 := by decide +kernel
def leaf1482 : CountRange 12140544 12148736 796654 797176 := by
  apply makeRange (bytes:=1024) (mask:=bits1482) (tab:=tab1482) _ tabs1482 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12140544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1482
def bits1483 : ℕ := eval% primeBits 8192 12148736 sieveRows flagsBase
def tab1483 : ℕ := eval% bytePrefixes bits1483 0 1024
theorem raw1483 : primeBits 8192 12148736 sieveRows flagsBase=bits1483 := by decide +kernel
theorem tabs1483 : tab1483=bytePrefixes bits1483 0 1024 := by decide +kernel
def leaf1483 : CountRange 12148736 12156928 797176 797672 := by
  apply makeRange (bytes:=1024) (mask:=bits1483) (tab:=tab1483) _ tabs1483 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12148736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1483
def bits1484 : ℕ := eval% primeBits 8192 12156928 sieveRows flagsBase
def tab1484 : ℕ := eval% bytePrefixes bits1484 0 1024
theorem raw1484 : primeBits 8192 12156928 sieveRows flagsBase=bits1484 := by decide +kernel
theorem tabs1484 : tab1484=bytePrefixes bits1484 0 1024 := by decide +kernel
def leaf1484 : CountRange 12156928 12165120 797672 798159 := by
  apply makeRange (bytes:=1024) (mask:=bits1484) (tab:=tab1484) _ tabs1484 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12156928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1484
def bits1485 : ℕ := eval% primeBits 8192 12165120 sieveRows flagsBase
def tab1485 : ℕ := eval% bytePrefixes bits1485 0 1024
theorem raw1485 : primeBits 8192 12165120 sieveRows flagsBase=bits1485 := by decide +kernel
theorem tabs1485 : tab1485=bytePrefixes bits1485 0 1024 := by decide +kernel
def leaf1485 : CountRange 12165120 12173312 798159 798664 := by
  apply makeRange (bytes:=1024) (mask:=bits1485) (tab:=tab1485) _ tabs1485 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12165120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1485
def bits1486 : ℕ := eval% primeBits 8192 12173312 sieveRows flagsBase
def tab1486 : ℕ := eval% bytePrefixes bits1486 0 1024
theorem raw1486 : primeBits 8192 12173312 sieveRows flagsBase=bits1486 := by decide +kernel
theorem tabs1486 : tab1486=bytePrefixes bits1486 0 1024 := by decide +kernel
def leaf1486 : CountRange 12173312 12181504 798664 799152 := by
  apply makeRange (bytes:=1024) (mask:=bits1486) (tab:=tab1486) _ tabs1486 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12173312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1486
def bits1487 : ℕ := eval% primeBits 8192 12181504 sieveRows flagsBase
def tab1487 : ℕ := eval% bytePrefixes bits1487 0 1024
theorem raw1487 : primeBits 8192 12181504 sieveRows flagsBase=bits1487 := by decide +kernel
theorem tabs1487 : tab1487=bytePrefixes bits1487 0 1024 := by decide +kernel
def leaf1487 : CountRange 12181504 12189696 799152 799658 := by
  apply makeRange (bytes:=1024) (mask:=bits1487) (tab:=tab1487) _ tabs1487 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12181504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1487
def bits1488 : ℕ := eval% primeBits 8192 12189696 sieveRows flagsBase
def tab1488 : ℕ := eval% bytePrefixes bits1488 0 1024
theorem raw1488 : primeBits 8192 12189696 sieveRows flagsBase=bits1488 := by decide +kernel
theorem tabs1488 : tab1488=bytePrefixes bits1488 0 1024 := by decide +kernel
def leaf1488 : CountRange 12189696 12197888 799658 800141 := by
  apply makeRange (bytes:=1024) (mask:=bits1488) (tab:=tab1488) _ tabs1488 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12189696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1488
def bits1489 : ℕ := eval% primeBits 8192 12197888 sieveRows flagsBase
def tab1489 : ℕ := eval% bytePrefixes bits1489 0 1024
theorem raw1489 : primeBits 8192 12197888 sieveRows flagsBase=bits1489 := by decide +kernel
theorem tabs1489 : tab1489=bytePrefixes bits1489 0 1024 := by decide +kernel
def leaf1489 : CountRange 12197888 12206080 800141 800645 := by
  apply makeRange (bytes:=1024) (mask:=bits1489) (tab:=tab1489) _ tabs1489 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12197888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1489
def bits1490 : ℕ := eval% primeBits 8192 12206080 sieveRows flagsBase
def tab1490 : ℕ := eval% bytePrefixes bits1490 0 1024
theorem raw1490 : primeBits 8192 12206080 sieveRows flagsBase=bits1490 := by decide +kernel
theorem tabs1490 : tab1490=bytePrefixes bits1490 0 1024 := by decide +kernel
def leaf1490 : CountRange 12206080 12214272 800645 801171 := by
  apply makeRange (bytes:=1024) (mask:=bits1490) (tab:=tab1490) _ tabs1490 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12206080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1490
def bits1491 : ℕ := eval% primeBits 8192 12214272 sieveRows flagsBase
def tab1491 : ℕ := eval% bytePrefixes bits1491 0 1024
theorem raw1491 : primeBits 8192 12214272 sieveRows flagsBase=bits1491 := by decide +kernel
theorem tabs1491 : tab1491=bytePrefixes bits1491 0 1024 := by decide +kernel
def leaf1491 : CountRange 12214272 12222464 801171 801664 := by
  apply makeRange (bytes:=1024) (mask:=bits1491) (tab:=tab1491) _ tabs1491 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12214272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1491
def bits1492 : ℕ := eval% primeBits 8192 12222464 sieveRows flagsBase
def tab1492 : ℕ := eval% bytePrefixes bits1492 0 1024
theorem raw1492 : primeBits 8192 12222464 sieveRows flagsBase=bits1492 := by decide +kernel
theorem tabs1492 : tab1492=bytePrefixes bits1492 0 1024 := by decide +kernel
def leaf1492 : CountRange 12222464 12230656 801664 802184 := by
  apply makeRange (bytes:=1024) (mask:=bits1492) (tab:=tab1492) _ tabs1492 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12222464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1492
def bits1493 : ℕ := eval% primeBits 8192 12230656 sieveRows flagsBase
def tab1493 : ℕ := eval% bytePrefixes bits1493 0 1024
theorem raw1493 : primeBits 8192 12230656 sieveRows flagsBase=bits1493 := by decide +kernel
theorem tabs1493 : tab1493=bytePrefixes bits1493 0 1024 := by decide +kernel
def leaf1493 : CountRange 12230656 12238848 802184 802685 := by
  apply makeRange (bytes:=1024) (mask:=bits1493) (tab:=tab1493) _ tabs1493 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12230656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1493
def bits1494 : ℕ := eval% primeBits 8192 12238848 sieveRows flagsBase
def tab1494 : ℕ := eval% bytePrefixes bits1494 0 1024
theorem raw1494 : primeBits 8192 12238848 sieveRows flagsBase=bits1494 := by decide +kernel
theorem tabs1494 : tab1494=bytePrefixes bits1494 0 1024 := by decide +kernel
def leaf1494 : CountRange 12238848 12247040 802685 803177 := by
  apply makeRange (bytes:=1024) (mask:=bits1494) (tab:=tab1494) _ tabs1494 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12238848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1494
def bits1495 : ℕ := eval% primeBits 8192 12247040 sieveRows flagsBase
def tab1495 : ℕ := eval% bytePrefixes bits1495 0 1024
theorem raw1495 : primeBits 8192 12247040 sieveRows flagsBase=bits1495 := by decide +kernel
theorem tabs1495 : tab1495=bytePrefixes bits1495 0 1024 := by decide +kernel
def leaf1495 : CountRange 12247040 12255232 803177 803671 := by
  apply makeRange (bytes:=1024) (mask:=bits1495) (tab:=tab1495) _ tabs1495 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12247040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1495
def bits1496 : ℕ := eval% primeBits 8192 12255232 sieveRows flagsBase
def tab1496 : ℕ := eval% bytePrefixes bits1496 0 1024
theorem raw1496 : primeBits 8192 12255232 sieveRows flagsBase=bits1496 := by decide +kernel
theorem tabs1496 : tab1496=bytePrefixes bits1496 0 1024 := by decide +kernel
def leaf1496 : CountRange 12255232 12263424 803671 804171 := by
  apply makeRange (bytes:=1024) (mask:=bits1496) (tab:=tab1496) _ tabs1496 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12255232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1496
def bits1497 : ℕ := eval% primeBits 8192 12263424 sieveRows flagsBase
def tab1497 : ℕ := eval% bytePrefixes bits1497 0 1024
theorem raw1497 : primeBits 8192 12263424 sieveRows flagsBase=bits1497 := by decide +kernel
theorem tabs1497 : tab1497=bytePrefixes bits1497 0 1024 := by decide +kernel
def leaf1497 : CountRange 12263424 12271616 804171 804683 := by
  apply makeRange (bytes:=1024) (mask:=bits1497) (tab:=tab1497) _ tabs1497 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12263424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1497
def bits1498 : ℕ := eval% primeBits 8192 12271616 sieveRows flagsBase
def tab1498 : ℕ := eval% bytePrefixes bits1498 0 1024
theorem raw1498 : primeBits 8192 12271616 sieveRows flagsBase=bits1498 := by decide +kernel
theorem tabs1498 : tab1498=bytePrefixes bits1498 0 1024 := by decide +kernel
def leaf1498 : CountRange 12271616 12279808 804683 805182 := by
  apply makeRange (bytes:=1024) (mask:=bits1498) (tab:=tab1498) _ tabs1498 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12271616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1498
def bits1499 : ℕ := eval% primeBits 8192 12279808 sieveRows flagsBase
def tab1499 : ℕ := eval% bytePrefixes bits1499 0 1024
theorem raw1499 : primeBits 8192 12279808 sieveRows flagsBase=bits1499 := by decide +kernel
theorem tabs1499 : tab1499=bytePrefixes bits1499 0 1024 := by decide +kernel
def leaf1499 : CountRange 12279808 12288000 805182 805680 := by
  apply makeRange (bytes:=1024) (mask:=bits1499) (tab:=tab1499) _ tabs1499 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12279808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1499
def bits1500 : ℕ := eval% primeBits 8192 12288000 sieveRows flagsBase
def tab1500 : ℕ := eval% bytePrefixes bits1500 0 1024
theorem raw1500 : primeBits 8192 12288000 sieveRows flagsBase=bits1500 := by decide +kernel
theorem tabs1500 : tab1500=bytePrefixes bits1500 0 1024 := by decide +kernel
def leaf1500 : CountRange 12288000 12296192 805680 806191 := by
  apply makeRange (bytes:=1024) (mask:=bits1500) (tab:=tab1500) _ tabs1500 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12288000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1500
def bits1501 : ℕ := eval% primeBits 8192 12296192 sieveRows flagsBase
def tab1501 : ℕ := eval% bytePrefixes bits1501 0 1024
theorem raw1501 : primeBits 8192 12296192 sieveRows flagsBase=bits1501 := by decide +kernel
theorem tabs1501 : tab1501=bytePrefixes bits1501 0 1024 := by decide +kernel
def leaf1501 : CountRange 12296192 12304384 806191 806702 := by
  apply makeRange (bytes:=1024) (mask:=bits1501) (tab:=tab1501) _ tabs1501 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12296192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1501
def bits1502 : ℕ := eval% primeBits 8192 12304384 sieveRows flagsBase
def tab1502 : ℕ := eval% bytePrefixes bits1502 0 1024
theorem raw1502 : primeBits 8192 12304384 sieveRows flagsBase=bits1502 := by decide +kernel
theorem tabs1502 : tab1502=bytePrefixes bits1502 0 1024 := by decide +kernel
def leaf1502 : CountRange 12304384 12312576 806702 807239 := by
  apply makeRange (bytes:=1024) (mask:=bits1502) (tab:=tab1502) _ tabs1502 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12304384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1502
def bits1503 : ℕ := eval% primeBits 8192 12312576 sieveRows flagsBase
def tab1503 : ℕ := eval% bytePrefixes bits1503 0 1024
theorem raw1503 : primeBits 8192 12312576 sieveRows flagsBase=bits1503 := by decide +kernel
theorem tabs1503 : tab1503=bytePrefixes bits1503 0 1024 := by decide +kernel
def leaf1503 : CountRange 12312576 12320768 807239 807738 := by
  apply makeRange (bytes:=1024) (mask:=bits1503) (tab:=tab1503) _ tabs1503 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12312576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1503
def group46 : CountRange 12058624 12320768 791652 807738 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1472 leaf1473) (joinRange leaf1474 leaf1475)) (joinRange (joinRange leaf1476 leaf1477) (joinRange leaf1478 leaf1479))) (joinRange (joinRange (joinRange leaf1480 leaf1481) (joinRange leaf1482 leaf1483)) (joinRange (joinRange leaf1484 leaf1485) (joinRange leaf1486 leaf1487)))) (joinRange (joinRange (joinRange (joinRange leaf1488 leaf1489) (joinRange leaf1490 leaf1491)) (joinRange (joinRange leaf1492 leaf1493) (joinRange leaf1494 leaf1495))) (joinRange (joinRange (joinRange leaf1496 leaf1497) (joinRange leaf1498 leaf1499)) (joinRange (joinRange leaf1500 leaf1501) (joinRange leaf1502 leaf1503)))))
end FiroozCount.R11
