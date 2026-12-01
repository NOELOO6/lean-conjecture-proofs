import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1536 : ℕ := eval% primeBits 8192 12582912 sieveRows flagsBase
def tab1536 : ℕ := eval% bytePrefixes bits1536 0 1024
theorem raw1536 : primeBits 8192 12582912 sieveRows flagsBase=bits1536 := by decide +kernel
theorem tabs1536 : tab1536=bytePrefixes bits1536 0 1024 := by decide +kernel
def leaf1536 : CountRange 12582912 12591104 823749 824260 := by
  apply makeRange (bytes:=1024) (mask:=bits1536) (tab:=tab1536) _ tabs1536 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12582912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1536
def bits1537 : ℕ := eval% primeBits 8192 12591104 sieveRows flagsBase
def tab1537 : ℕ := eval% bytePrefixes bits1537 0 1024
theorem raw1537 : primeBits 8192 12591104 sieveRows flagsBase=bits1537 := by decide +kernel
theorem tabs1537 : tab1537=bytePrefixes bits1537 0 1024 := by decide +kernel
def leaf1537 : CountRange 12591104 12599296 824260 824752 := by
  apply makeRange (bytes:=1024) (mask:=bits1537) (tab:=tab1537) _ tabs1537 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12591104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1537
def bits1538 : ℕ := eval% primeBits 8192 12599296 sieveRows flagsBase
def tab1538 : ℕ := eval% bytePrefixes bits1538 0 1024
theorem raw1538 : primeBits 8192 12599296 sieveRows flagsBase=bits1538 := by decide +kernel
theorem tabs1538 : tab1538=bytePrefixes bits1538 0 1024 := by decide +kernel
def leaf1538 : CountRange 12599296 12607488 824752 825276 := by
  apply makeRange (bytes:=1024) (mask:=bits1538) (tab:=tab1538) _ tabs1538 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12599296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1538
def bits1539 : ℕ := eval% primeBits 8192 12607488 sieveRows flagsBase
def tab1539 : ℕ := eval% bytePrefixes bits1539 0 1024
theorem raw1539 : primeBits 8192 12607488 sieveRows flagsBase=bits1539 := by decide +kernel
theorem tabs1539 : tab1539=bytePrefixes bits1539 0 1024 := by decide +kernel
def leaf1539 : CountRange 12607488 12615680 825276 825769 := by
  apply makeRange (bytes:=1024) (mask:=bits1539) (tab:=tab1539) _ tabs1539 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12607488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1539
def bits1540 : ℕ := eval% primeBits 8192 12615680 sieveRows flagsBase
def tab1540 : ℕ := eval% bytePrefixes bits1540 0 1024
theorem raw1540 : primeBits 8192 12615680 sieveRows flagsBase=bits1540 := by decide +kernel
theorem tabs1540 : tab1540=bytePrefixes bits1540 0 1024 := by decide +kernel
def leaf1540 : CountRange 12615680 12623872 825769 826275 := by
  apply makeRange (bytes:=1024) (mask:=bits1540) (tab:=tab1540) _ tabs1540 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12615680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1540
def bits1541 : ℕ := eval% primeBits 8192 12623872 sieveRows flagsBase
def tab1541 : ℕ := eval% bytePrefixes bits1541 0 1024
theorem raw1541 : primeBits 8192 12623872 sieveRows flagsBase=bits1541 := by decide +kernel
theorem tabs1541 : tab1541=bytePrefixes bits1541 0 1024 := by decide +kernel
def leaf1541 : CountRange 12623872 12632064 826275 826788 := by
  apply makeRange (bytes:=1024) (mask:=bits1541) (tab:=tab1541) _ tabs1541 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12623872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1541
def bits1542 : ℕ := eval% primeBits 8192 12632064 sieveRows flagsBase
def tab1542 : ℕ := eval% bytePrefixes bits1542 0 1024
theorem raw1542 : primeBits 8192 12632064 sieveRows flagsBase=bits1542 := by decide +kernel
theorem tabs1542 : tab1542=bytePrefixes bits1542 0 1024 := by decide +kernel
def leaf1542 : CountRange 12632064 12640256 826788 827289 := by
  apply makeRange (bytes:=1024) (mask:=bits1542) (tab:=tab1542) _ tabs1542 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12632064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1542
def bits1543 : ℕ := eval% primeBits 8192 12640256 sieveRows flagsBase
def tab1543 : ℕ := eval% bytePrefixes bits1543 0 1024
theorem raw1543 : primeBits 8192 12640256 sieveRows flagsBase=bits1543 := by decide +kernel
theorem tabs1543 : tab1543=bytePrefixes bits1543 0 1024 := by decide +kernel
def leaf1543 : CountRange 12640256 12648448 827289 827785 := by
  apply makeRange (bytes:=1024) (mask:=bits1543) (tab:=tab1543) _ tabs1543 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12640256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1543
def bits1544 : ℕ := eval% primeBits 8192 12648448 sieveRows flagsBase
def tab1544 : ℕ := eval% bytePrefixes bits1544 0 1024
theorem raw1544 : primeBits 8192 12648448 sieveRows flagsBase=bits1544 := by decide +kernel
theorem tabs1544 : tab1544=bytePrefixes bits1544 0 1024 := by decide +kernel
def leaf1544 : CountRange 12648448 12656640 827785 828276 := by
  apply makeRange (bytes:=1024) (mask:=bits1544) (tab:=tab1544) _ tabs1544 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12648448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1544
def bits1545 : ℕ := eval% primeBits 8192 12656640 sieveRows flagsBase
def tab1545 : ℕ := eval% bytePrefixes bits1545 0 1024
theorem raw1545 : primeBits 8192 12656640 sieveRows flagsBase=bits1545 := by decide +kernel
theorem tabs1545 : tab1545=bytePrefixes bits1545 0 1024 := by decide +kernel
def leaf1545 : CountRange 12656640 12664832 828276 828770 := by
  apply makeRange (bytes:=1024) (mask:=bits1545) (tab:=tab1545) _ tabs1545 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12656640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1545
def bits1546 : ℕ := eval% primeBits 8192 12664832 sieveRows flagsBase
def tab1546 : ℕ := eval% bytePrefixes bits1546 0 1024
theorem raw1546 : primeBits 8192 12664832 sieveRows flagsBase=bits1546 := by decide +kernel
theorem tabs1546 : tab1546=bytePrefixes bits1546 0 1024 := by decide +kernel
def leaf1546 : CountRange 12664832 12673024 828770 829263 := by
  apply makeRange (bytes:=1024) (mask:=bits1546) (tab:=tab1546) _ tabs1546 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12664832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1546
def bits1547 : ℕ := eval% primeBits 8192 12673024 sieveRows flagsBase
def tab1547 : ℕ := eval% bytePrefixes bits1547 0 1024
theorem raw1547 : primeBits 8192 12673024 sieveRows flagsBase=bits1547 := by decide +kernel
theorem tabs1547 : tab1547=bytePrefixes bits1547 0 1024 := by decide +kernel
def leaf1547 : CountRange 12673024 12681216 829263 829785 := by
  apply makeRange (bytes:=1024) (mask:=bits1547) (tab:=tab1547) _ tabs1547 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12673024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1547
def bits1548 : ℕ := eval% primeBits 8192 12681216 sieveRows flagsBase
def tab1548 : ℕ := eval% bytePrefixes bits1548 0 1024
theorem raw1548 : primeBits 8192 12681216 sieveRows flagsBase=bits1548 := by decide +kernel
theorem tabs1548 : tab1548=bytePrefixes bits1548 0 1024 := by decide +kernel
def leaf1548 : CountRange 12681216 12689408 829785 830280 := by
  apply makeRange (bytes:=1024) (mask:=bits1548) (tab:=tab1548) _ tabs1548 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12681216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1548
def bits1549 : ℕ := eval% primeBits 8192 12689408 sieveRows flagsBase
def tab1549 : ℕ := eval% bytePrefixes bits1549 0 1024
theorem raw1549 : primeBits 8192 12689408 sieveRows flagsBase=bits1549 := by decide +kernel
theorem tabs1549 : tab1549=bytePrefixes bits1549 0 1024 := by decide +kernel
def leaf1549 : CountRange 12689408 12697600 830280 830774 := by
  apply makeRange (bytes:=1024) (mask:=bits1549) (tab:=tab1549) _ tabs1549 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12689408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1549
def bits1550 : ℕ := eval% primeBits 8192 12697600 sieveRows flagsBase
def tab1550 : ℕ := eval% bytePrefixes bits1550 0 1024
theorem raw1550 : primeBits 8192 12697600 sieveRows flagsBase=bits1550 := by decide +kernel
theorem tabs1550 : tab1550=bytePrefixes bits1550 0 1024 := by decide +kernel
def leaf1550 : CountRange 12697600 12705792 830774 831277 := by
  apply makeRange (bytes:=1024) (mask:=bits1550) (tab:=tab1550) _ tabs1550 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12697600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1550
def bits1551 : ℕ := eval% primeBits 8192 12705792 sieveRows flagsBase
def tab1551 : ℕ := eval% bytePrefixes bits1551 0 1024
theorem raw1551 : primeBits 8192 12705792 sieveRows flagsBase=bits1551 := by decide +kernel
theorem tabs1551 : tab1551=bytePrefixes bits1551 0 1024 := by decide +kernel
def leaf1551 : CountRange 12705792 12713984 831277 831786 := by
  apply makeRange (bytes:=1024) (mask:=bits1551) (tab:=tab1551) _ tabs1551 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12705792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1551
def bits1552 : ℕ := eval% primeBits 8192 12713984 sieveRows flagsBase
def tab1552 : ℕ := eval% bytePrefixes bits1552 0 1024
theorem raw1552 : primeBits 8192 12713984 sieveRows flagsBase=bits1552 := by decide +kernel
theorem tabs1552 : tab1552=bytePrefixes bits1552 0 1024 := by decide +kernel
def leaf1552 : CountRange 12713984 12722176 831786 832298 := by
  apply makeRange (bytes:=1024) (mask:=bits1552) (tab:=tab1552) _ tabs1552 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12713984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1552
def bits1553 : ℕ := eval% primeBits 8192 12722176 sieveRows flagsBase
def tab1553 : ℕ := eval% bytePrefixes bits1553 0 1024
theorem raw1553 : primeBits 8192 12722176 sieveRows flagsBase=bits1553 := by decide +kernel
theorem tabs1553 : tab1553=bytePrefixes bits1553 0 1024 := by decide +kernel
def leaf1553 : CountRange 12722176 12730368 832298 832799 := by
  apply makeRange (bytes:=1024) (mask:=bits1553) (tab:=tab1553) _ tabs1553 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12722176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1553
def bits1554 : ℕ := eval% primeBits 8192 12730368 sieveRows flagsBase
def tab1554 : ℕ := eval% bytePrefixes bits1554 0 1024
theorem raw1554 : primeBits 8192 12730368 sieveRows flagsBase=bits1554 := by decide +kernel
theorem tabs1554 : tab1554=bytePrefixes bits1554 0 1024 := by decide +kernel
def leaf1554 : CountRange 12730368 12738560 832799 833325 := by
  apply makeRange (bytes:=1024) (mask:=bits1554) (tab:=tab1554) _ tabs1554 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12730368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1554
def bits1555 : ℕ := eval% primeBits 8192 12738560 sieveRows flagsBase
def tab1555 : ℕ := eval% bytePrefixes bits1555 0 1024
theorem raw1555 : primeBits 8192 12738560 sieveRows flagsBase=bits1555 := by decide +kernel
theorem tabs1555 : tab1555=bytePrefixes bits1555 0 1024 := by decide +kernel
def leaf1555 : CountRange 12738560 12746752 833325 833832 := by
  apply makeRange (bytes:=1024) (mask:=bits1555) (tab:=tab1555) _ tabs1555 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12738560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1555
def bits1556 : ℕ := eval% primeBits 8192 12746752 sieveRows flagsBase
def tab1556 : ℕ := eval% bytePrefixes bits1556 0 1024
theorem raw1556 : primeBits 8192 12746752 sieveRows flagsBase=bits1556 := by decide +kernel
theorem tabs1556 : tab1556=bytePrefixes bits1556 0 1024 := by decide +kernel
def leaf1556 : CountRange 12746752 12754944 833832 834321 := by
  apply makeRange (bytes:=1024) (mask:=bits1556) (tab:=tab1556) _ tabs1556 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12746752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1556
def bits1557 : ℕ := eval% primeBits 8192 12754944 sieveRows flagsBase
def tab1557 : ℕ := eval% bytePrefixes bits1557 0 1024
theorem raw1557 : primeBits 8192 12754944 sieveRows flagsBase=bits1557 := by decide +kernel
theorem tabs1557 : tab1557=bytePrefixes bits1557 0 1024 := by decide +kernel
def leaf1557 : CountRange 12754944 12763136 834321 834840 := by
  apply makeRange (bytes:=1024) (mask:=bits1557) (tab:=tab1557) _ tabs1557 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12754944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1557
def bits1558 : ℕ := eval% primeBits 8192 12763136 sieveRows flagsBase
def tab1558 : ℕ := eval% bytePrefixes bits1558 0 1024
theorem raw1558 : primeBits 8192 12763136 sieveRows flagsBase=bits1558 := by decide +kernel
theorem tabs1558 : tab1558=bytePrefixes bits1558 0 1024 := by decide +kernel
def leaf1558 : CountRange 12763136 12771328 834840 835338 := by
  apply makeRange (bytes:=1024) (mask:=bits1558) (tab:=tab1558) _ tabs1558 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12763136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1558
def bits1559 : ℕ := eval% primeBits 8192 12771328 sieveRows flagsBase
def tab1559 : ℕ := eval% bytePrefixes bits1559 0 1024
theorem raw1559 : primeBits 8192 12771328 sieveRows flagsBase=bits1559 := by decide +kernel
theorem tabs1559 : tab1559=bytePrefixes bits1559 0 1024 := by decide +kernel
def leaf1559 : CountRange 12771328 12779520 835338 835855 := by
  apply makeRange (bytes:=1024) (mask:=bits1559) (tab:=tab1559) _ tabs1559 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12771328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1559
def bits1560 : ℕ := eval% primeBits 8192 12779520 sieveRows flagsBase
def tab1560 : ℕ := eval% bytePrefixes bits1560 0 1024
theorem raw1560 : primeBits 8192 12779520 sieveRows flagsBase=bits1560 := by decide +kernel
theorem tabs1560 : tab1560=bytePrefixes bits1560 0 1024 := by decide +kernel
def leaf1560 : CountRange 12779520 12787712 835855 836340 := by
  apply makeRange (bytes:=1024) (mask:=bits1560) (tab:=tab1560) _ tabs1560 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12779520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1560
def bits1561 : ℕ := eval% primeBits 8192 12787712 sieveRows flagsBase
def tab1561 : ℕ := eval% bytePrefixes bits1561 0 1024
theorem raw1561 : primeBits 8192 12787712 sieveRows flagsBase=bits1561 := by decide +kernel
theorem tabs1561 : tab1561=bytePrefixes bits1561 0 1024 := by decide +kernel
def leaf1561 : CountRange 12787712 12795904 836340 836832 := by
  apply makeRange (bytes:=1024) (mask:=bits1561) (tab:=tab1561) _ tabs1561 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12787712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1561
def bits1562 : ℕ := eval% primeBits 8192 12795904 sieveRows flagsBase
def tab1562 : ℕ := eval% bytePrefixes bits1562 0 1024
theorem raw1562 : primeBits 8192 12795904 sieveRows flagsBase=bits1562 := by decide +kernel
theorem tabs1562 : tab1562=bytePrefixes bits1562 0 1024 := by decide +kernel
def leaf1562 : CountRange 12795904 12804096 836832 837340 := by
  apply makeRange (bytes:=1024) (mask:=bits1562) (tab:=tab1562) _ tabs1562 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12795904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1562
def bits1563 : ℕ := eval% primeBits 8192 12804096 sieveRows flagsBase
def tab1563 : ℕ := eval% bytePrefixes bits1563 0 1024
theorem raw1563 : primeBits 8192 12804096 sieveRows flagsBase=bits1563 := by decide +kernel
theorem tabs1563 : tab1563=bytePrefixes bits1563 0 1024 := by decide +kernel
def leaf1563 : CountRange 12804096 12812288 837340 837842 := by
  apply makeRange (bytes:=1024) (mask:=bits1563) (tab:=tab1563) _ tabs1563 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12804096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1563
def bits1564 : ℕ := eval% primeBits 8192 12812288 sieveRows flagsBase
def tab1564 : ℕ := eval% bytePrefixes bits1564 0 1024
theorem raw1564 : primeBits 8192 12812288 sieveRows flagsBase=bits1564 := by decide +kernel
theorem tabs1564 : tab1564=bytePrefixes bits1564 0 1024 := by decide +kernel
def leaf1564 : CountRange 12812288 12820480 837842 838327 := by
  apply makeRange (bytes:=1024) (mask:=bits1564) (tab:=tab1564) _ tabs1564 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12812288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1564
def bits1565 : ℕ := eval% primeBits 8192 12820480 sieveRows flagsBase
def tab1565 : ℕ := eval% bytePrefixes bits1565 0 1024
theorem raw1565 : primeBits 8192 12820480 sieveRows flagsBase=bits1565 := by decide +kernel
theorem tabs1565 : tab1565=bytePrefixes bits1565 0 1024 := by decide +kernel
def leaf1565 : CountRange 12820480 12828672 838327 838845 := by
  apply makeRange (bytes:=1024) (mask:=bits1565) (tab:=tab1565) _ tabs1565 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12820480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1565
def bits1566 : ℕ := eval% primeBits 8192 12828672 sieveRows flagsBase
def tab1566 : ℕ := eval% bytePrefixes bits1566 0 1024
theorem raw1566 : primeBits 8192 12828672 sieveRows flagsBase=bits1566 := by decide +kernel
theorem tabs1566 : tab1566=bytePrefixes bits1566 0 1024 := by decide +kernel
def leaf1566 : CountRange 12828672 12836864 838845 839350 := by
  apply makeRange (bytes:=1024) (mask:=bits1566) (tab:=tab1566) _ tabs1566 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12828672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1566
def bits1567 : ℕ := eval% primeBits 8192 12836864 sieveRows flagsBase
def tab1567 : ℕ := eval% bytePrefixes bits1567 0 1024
theorem raw1567 : primeBits 8192 12836864 sieveRows flagsBase=bits1567 := by decide +kernel
theorem tabs1567 : tab1567=bytePrefixes bits1567 0 1024 := by decide +kernel
def leaf1567 : CountRange 12836864 12845056 839350 839845 := by
  apply makeRange (bytes:=1024) (mask:=bits1567) (tab:=tab1567) _ tabs1567 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12836864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1567
def group48 : CountRange 12582912 12845056 823749 839845 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1536 leaf1537) (joinRange leaf1538 leaf1539)) (joinRange (joinRange leaf1540 leaf1541) (joinRange leaf1542 leaf1543))) (joinRange (joinRange (joinRange leaf1544 leaf1545) (joinRange leaf1546 leaf1547)) (joinRange (joinRange leaf1548 leaf1549) (joinRange leaf1550 leaf1551)))) (joinRange (joinRange (joinRange (joinRange leaf1552 leaf1553) (joinRange leaf1554 leaf1555)) (joinRange (joinRange leaf1556 leaf1557) (joinRange leaf1558 leaf1559))) (joinRange (joinRange (joinRange leaf1560 leaf1561) (joinRange leaf1562 leaf1563)) (joinRange (joinRange leaf1564 leaf1565) (joinRange leaf1566 leaf1567)))))
end FiroozCount.R11
