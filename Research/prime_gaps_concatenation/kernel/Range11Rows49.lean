import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1568 : ℕ := eval% primeBits 8192 12845056 sieveRows flagsBase
def tab1568 : ℕ := eval% bytePrefixes bits1568 0 1024
theorem raw1568 : primeBits 8192 12845056 sieveRows flagsBase=bits1568 := by decide +kernel
theorem tabs1568 : tab1568=bytePrefixes bits1568 0 1024 := by decide +kernel
def leaf1568 : CountRange 12845056 12853248 839845 840358 := by
  apply makeRange (bytes:=1024) (mask:=bits1568) (tab:=tab1568) _ tabs1568 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12845056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1568
def bits1569 : ℕ := eval% primeBits 8192 12853248 sieveRows flagsBase
def tab1569 : ℕ := eval% bytePrefixes bits1569 0 1024
theorem raw1569 : primeBits 8192 12853248 sieveRows flagsBase=bits1569 := by decide +kernel
theorem tabs1569 : tab1569=bytePrefixes bits1569 0 1024 := by decide +kernel
def leaf1569 : CountRange 12853248 12861440 840358 840867 := by
  apply makeRange (bytes:=1024) (mask:=bits1569) (tab:=tab1569) _ tabs1569 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12853248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1569
def bits1570 : ℕ := eval% primeBits 8192 12861440 sieveRows flagsBase
def tab1570 : ℕ := eval% bytePrefixes bits1570 0 1024
theorem raw1570 : primeBits 8192 12861440 sieveRows flagsBase=bits1570 := by decide +kernel
theorem tabs1570 : tab1570=bytePrefixes bits1570 0 1024 := by decide +kernel
def leaf1570 : CountRange 12861440 12869632 840867 841375 := by
  apply makeRange (bytes:=1024) (mask:=bits1570) (tab:=tab1570) _ tabs1570 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12861440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1570
def bits1571 : ℕ := eval% primeBits 8192 12869632 sieveRows flagsBase
def tab1571 : ℕ := eval% bytePrefixes bits1571 0 1024
theorem raw1571 : primeBits 8192 12869632 sieveRows flagsBase=bits1571 := by decide +kernel
theorem tabs1571 : tab1571=bytePrefixes bits1571 0 1024 := by decide +kernel
def leaf1571 : CountRange 12869632 12877824 841375 841864 := by
  apply makeRange (bytes:=1024) (mask:=bits1571) (tab:=tab1571) _ tabs1571 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12869632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1571
def bits1572 : ℕ := eval% primeBits 8192 12877824 sieveRows flagsBase
def tab1572 : ℕ := eval% bytePrefixes bits1572 0 1024
theorem raw1572 : primeBits 8192 12877824 sieveRows flagsBase=bits1572 := by decide +kernel
theorem tabs1572 : tab1572=bytePrefixes bits1572 0 1024 := by decide +kernel
def leaf1572 : CountRange 12877824 12886016 841864 842344 := by
  apply makeRange (bytes:=1024) (mask:=bits1572) (tab:=tab1572) _ tabs1572 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12877824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1572
def bits1573 : ℕ := eval% primeBits 8192 12886016 sieveRows flagsBase
def tab1573 : ℕ := eval% bytePrefixes bits1573 0 1024
theorem raw1573 : primeBits 8192 12886016 sieveRows flagsBase=bits1573 := by decide +kernel
theorem tabs1573 : tab1573=bytePrefixes bits1573 0 1024 := by decide +kernel
def leaf1573 : CountRange 12886016 12894208 842344 842861 := by
  apply makeRange (bytes:=1024) (mask:=bits1573) (tab:=tab1573) _ tabs1573 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12886016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1573
def bits1574 : ℕ := eval% primeBits 8192 12894208 sieveRows flagsBase
def tab1574 : ℕ := eval% bytePrefixes bits1574 0 1024
theorem raw1574 : primeBits 8192 12894208 sieveRows flagsBase=bits1574 := by decide +kernel
theorem tabs1574 : tab1574=bytePrefixes bits1574 0 1024 := by decide +kernel
def leaf1574 : CountRange 12894208 12902400 842861 843330 := by
  apply makeRange (bytes:=1024) (mask:=bits1574) (tab:=tab1574) _ tabs1574 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12894208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1574
def bits1575 : ℕ := eval% primeBits 8192 12902400 sieveRows flagsBase
def tab1575 : ℕ := eval% bytePrefixes bits1575 0 1024
theorem raw1575 : primeBits 8192 12902400 sieveRows flagsBase=bits1575 := by decide +kernel
theorem tabs1575 : tab1575=bytePrefixes bits1575 0 1024 := by decide +kernel
def leaf1575 : CountRange 12902400 12910592 843330 843828 := by
  apply makeRange (bytes:=1024) (mask:=bits1575) (tab:=tab1575) _ tabs1575 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12902400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1575
def bits1576 : ℕ := eval% primeBits 8192 12910592 sieveRows flagsBase
def tab1576 : ℕ := eval% bytePrefixes bits1576 0 1024
theorem raw1576 : primeBits 8192 12910592 sieveRows flagsBase=bits1576 := by decide +kernel
theorem tabs1576 : tab1576=bytePrefixes bits1576 0 1024 := by decide +kernel
def leaf1576 : CountRange 12910592 12918784 843828 844321 := by
  apply makeRange (bytes:=1024) (mask:=bits1576) (tab:=tab1576) _ tabs1576 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12910592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1576
def bits1577 : ℕ := eval% primeBits 8192 12918784 sieveRows flagsBase
def tab1577 : ℕ := eval% bytePrefixes bits1577 0 1024
theorem raw1577 : primeBits 8192 12918784 sieveRows flagsBase=bits1577 := by decide +kernel
theorem tabs1577 : tab1577=bytePrefixes bits1577 0 1024 := by decide +kernel
def leaf1577 : CountRange 12918784 12926976 844321 844809 := by
  apply makeRange (bytes:=1024) (mask:=bits1577) (tab:=tab1577) _ tabs1577 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12918784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1577
def bits1578 : ℕ := eval% primeBits 8192 12926976 sieveRows flagsBase
def tab1578 : ℕ := eval% bytePrefixes bits1578 0 1024
theorem raw1578 : primeBits 8192 12926976 sieveRows flagsBase=bits1578 := by decide +kernel
theorem tabs1578 : tab1578=bytePrefixes bits1578 0 1024 := by decide +kernel
def leaf1578 : CountRange 12926976 12935168 844809 845309 := by
  apply makeRange (bytes:=1024) (mask:=bits1578) (tab:=tab1578) _ tabs1578 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12926976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1578
def bits1579 : ℕ := eval% primeBits 8192 12935168 sieveRows flagsBase
def tab1579 : ℕ := eval% bytePrefixes bits1579 0 1024
theorem raw1579 : primeBits 8192 12935168 sieveRows flagsBase=bits1579 := by decide +kernel
theorem tabs1579 : tab1579=bytePrefixes bits1579 0 1024 := by decide +kernel
def leaf1579 : CountRange 12935168 12943360 845309 845800 := by
  apply makeRange (bytes:=1024) (mask:=bits1579) (tab:=tab1579) _ tabs1579 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12935168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1579
def bits1580 : ℕ := eval% primeBits 8192 12943360 sieveRows flagsBase
def tab1580 : ℕ := eval% bytePrefixes bits1580 0 1024
theorem raw1580 : primeBits 8192 12943360 sieveRows flagsBase=bits1580 := by decide +kernel
theorem tabs1580 : tab1580=bytePrefixes bits1580 0 1024 := by decide +kernel
def leaf1580 : CountRange 12943360 12951552 845800 846301 := by
  apply makeRange (bytes:=1024) (mask:=bits1580) (tab:=tab1580) _ tabs1580 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12943360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1580
def bits1581 : ℕ := eval% primeBits 8192 12951552 sieveRows flagsBase
def tab1581 : ℕ := eval% bytePrefixes bits1581 0 1024
theorem raw1581 : primeBits 8192 12951552 sieveRows flagsBase=bits1581 := by decide +kernel
theorem tabs1581 : tab1581=bytePrefixes bits1581 0 1024 := by decide +kernel
def leaf1581 : CountRange 12951552 12959744 846301 846798 := by
  apply makeRange (bytes:=1024) (mask:=bits1581) (tab:=tab1581) _ tabs1581 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12951552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1581
def bits1582 : ℕ := eval% primeBits 8192 12959744 sieveRows flagsBase
def tab1582 : ℕ := eval% bytePrefixes bits1582 0 1024
theorem raw1582 : primeBits 8192 12959744 sieveRows flagsBase=bits1582 := by decide +kernel
theorem tabs1582 : tab1582=bytePrefixes bits1582 0 1024 := by decide +kernel
def leaf1582 : CountRange 12959744 12967936 846798 847300 := by
  apply makeRange (bytes:=1024) (mask:=bits1582) (tab:=tab1582) _ tabs1582 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12959744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1582
def bits1583 : ℕ := eval% primeBits 8192 12967936 sieveRows flagsBase
def tab1583 : ℕ := eval% bytePrefixes bits1583 0 1024
theorem raw1583 : primeBits 8192 12967936 sieveRows flagsBase=bits1583 := by decide +kernel
theorem tabs1583 : tab1583=bytePrefixes bits1583 0 1024 := by decide +kernel
def leaf1583 : CountRange 12967936 12976128 847300 847799 := by
  apply makeRange (bytes:=1024) (mask:=bits1583) (tab:=tab1583) _ tabs1583 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12967936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1583
def bits1584 : ℕ := eval% primeBits 8192 12976128 sieveRows flagsBase
def tab1584 : ℕ := eval% bytePrefixes bits1584 0 1024
theorem raw1584 : primeBits 8192 12976128 sieveRows flagsBase=bits1584 := by decide +kernel
theorem tabs1584 : tab1584=bytePrefixes bits1584 0 1024 := by decide +kernel
def leaf1584 : CountRange 12976128 12984320 847799 848272 := by
  apply makeRange (bytes:=1024) (mask:=bits1584) (tab:=tab1584) _ tabs1584 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12976128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1584
def bits1585 : ℕ := eval% primeBits 8192 12984320 sieveRows flagsBase
def tab1585 : ℕ := eval% bytePrefixes bits1585 0 1024
theorem raw1585 : primeBits 8192 12984320 sieveRows flagsBase=bits1585 := by decide +kernel
theorem tabs1585 : tab1585=bytePrefixes bits1585 0 1024 := by decide +kernel
def leaf1585 : CountRange 12984320 12992512 848272 848777 := by
  apply makeRange (bytes:=1024) (mask:=bits1585) (tab:=tab1585) _ tabs1585 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12984320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1585
def bits1586 : ℕ := eval% primeBits 8192 12992512 sieveRows flagsBase
def tab1586 : ℕ := eval% bytePrefixes bits1586 0 1024
theorem raw1586 : primeBits 8192 12992512 sieveRows flagsBase=bits1586 := by decide +kernel
theorem tabs1586 : tab1586=bytePrefixes bits1586 0 1024 := by decide +kernel
def leaf1586 : CountRange 12992512 13000704 848777 849295 := by
  apply makeRange (bytes:=1024) (mask:=bits1586) (tab:=tab1586) _ tabs1586 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12992512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1586
def bits1587 : ℕ := eval% primeBits 8192 13000704 sieveRows flagsBase
def tab1587 : ℕ := eval% bytePrefixes bits1587 0 1024
theorem raw1587 : primeBits 8192 13000704 sieveRows flagsBase=bits1587 := by decide +kernel
theorem tabs1587 : tab1587=bytePrefixes bits1587 0 1024 := by decide +kernel
def leaf1587 : CountRange 13000704 13008896 849295 849802 := by
  apply makeRange (bytes:=1024) (mask:=bits1587) (tab:=tab1587) _ tabs1587 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13000704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1587
def bits1588 : ℕ := eval% primeBits 8192 13008896 sieveRows flagsBase
def tab1588 : ℕ := eval% bytePrefixes bits1588 0 1024
theorem raw1588 : primeBits 8192 13008896 sieveRows flagsBase=bits1588 := by decide +kernel
theorem tabs1588 : tab1588=bytePrefixes bits1588 0 1024 := by decide +kernel
def leaf1588 : CountRange 13008896 13017088 849802 850291 := by
  apply makeRange (bytes:=1024) (mask:=bits1588) (tab:=tab1588) _ tabs1588 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13008896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1588
def bits1589 : ℕ := eval% primeBits 8192 13017088 sieveRows flagsBase
def tab1589 : ℕ := eval% bytePrefixes bits1589 0 1024
theorem raw1589 : primeBits 8192 13017088 sieveRows flagsBase=bits1589 := by decide +kernel
theorem tabs1589 : tab1589=bytePrefixes bits1589 0 1024 := by decide +kernel
def leaf1589 : CountRange 13017088 13025280 850291 850804 := by
  apply makeRange (bytes:=1024) (mask:=bits1589) (tab:=tab1589) _ tabs1589 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13017088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1589
def bits1590 : ℕ := eval% primeBits 8192 13025280 sieveRows flagsBase
def tab1590 : ℕ := eval% bytePrefixes bits1590 0 1024
theorem raw1590 : primeBits 8192 13025280 sieveRows flagsBase=bits1590 := by decide +kernel
theorem tabs1590 : tab1590=bytePrefixes bits1590 0 1024 := by decide +kernel
def leaf1590 : CountRange 13025280 13033472 850804 851282 := by
  apply makeRange (bytes:=1024) (mask:=bits1590) (tab:=tab1590) _ tabs1590 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13025280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1590
def bits1591 : ℕ := eval% primeBits 8192 13033472 sieveRows flagsBase
def tab1591 : ℕ := eval% bytePrefixes bits1591 0 1024
theorem raw1591 : primeBits 8192 13033472 sieveRows flagsBase=bits1591 := by decide +kernel
theorem tabs1591 : tab1591=bytePrefixes bits1591 0 1024 := by decide +kernel
def leaf1591 : CountRange 13033472 13041664 851282 851788 := by
  apply makeRange (bytes:=1024) (mask:=bits1591) (tab:=tab1591) _ tabs1591 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13033472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1591
def bits1592 : ℕ := eval% primeBits 8192 13041664 sieveRows flagsBase
def tab1592 : ℕ := eval% bytePrefixes bits1592 0 1024
theorem raw1592 : primeBits 8192 13041664 sieveRows flagsBase=bits1592 := by decide +kernel
theorem tabs1592 : tab1592=bytePrefixes bits1592 0 1024 := by decide +kernel
def leaf1592 : CountRange 13041664 13049856 851788 852284 := by
  apply makeRange (bytes:=1024) (mask:=bits1592) (tab:=tab1592) _ tabs1592 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13041664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1592
def bits1593 : ℕ := eval% primeBits 8192 13049856 sieveRows flagsBase
def tab1593 : ℕ := eval% bytePrefixes bits1593 0 1024
theorem raw1593 : primeBits 8192 13049856 sieveRows flagsBase=bits1593 := by decide +kernel
theorem tabs1593 : tab1593=bytePrefixes bits1593 0 1024 := by decide +kernel
def leaf1593 : CountRange 13049856 13058048 852284 852777 := by
  apply makeRange (bytes:=1024) (mask:=bits1593) (tab:=tab1593) _ tabs1593 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13049856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1593
def bits1594 : ℕ := eval% primeBits 8192 13058048 sieveRows flagsBase
def tab1594 : ℕ := eval% bytePrefixes bits1594 0 1024
theorem raw1594 : primeBits 8192 13058048 sieveRows flagsBase=bits1594 := by decide +kernel
theorem tabs1594 : tab1594=bytePrefixes bits1594 0 1024 := by decide +kernel
def leaf1594 : CountRange 13058048 13066240 852777 853252 := by
  apply makeRange (bytes:=1024) (mask:=bits1594) (tab:=tab1594) _ tabs1594 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13058048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1594
def bits1595 : ℕ := eval% primeBits 8192 13066240 sieveRows flagsBase
def tab1595 : ℕ := eval% bytePrefixes bits1595 0 1024
theorem raw1595 : primeBits 8192 13066240 sieveRows flagsBase=bits1595 := by decide +kernel
theorem tabs1595 : tab1595=bytePrefixes bits1595 0 1024 := by decide +kernel
def leaf1595 : CountRange 13066240 13074432 853252 853752 := by
  apply makeRange (bytes:=1024) (mask:=bits1595) (tab:=tab1595) _ tabs1595 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13066240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1595
def bits1596 : ℕ := eval% primeBits 8192 13074432 sieveRows flagsBase
def tab1596 : ℕ := eval% bytePrefixes bits1596 0 1024
theorem raw1596 : primeBits 8192 13074432 sieveRows flagsBase=bits1596 := by decide +kernel
theorem tabs1596 : tab1596=bytePrefixes bits1596 0 1024 := by decide +kernel
def leaf1596 : CountRange 13074432 13082624 853752 854246 := by
  apply makeRange (bytes:=1024) (mask:=bits1596) (tab:=tab1596) _ tabs1596 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13074432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1596
def bits1597 : ℕ := eval% primeBits 8192 13082624 sieveRows flagsBase
def tab1597 : ℕ := eval% bytePrefixes bits1597 0 1024
theorem raw1597 : primeBits 8192 13082624 sieveRows flagsBase=bits1597 := by decide +kernel
theorem tabs1597 : tab1597=bytePrefixes bits1597 0 1024 := by decide +kernel
def leaf1597 : CountRange 13082624 13090816 854246 854735 := by
  apply makeRange (bytes:=1024) (mask:=bits1597) (tab:=tab1597) _ tabs1597 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13082624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1597
def bits1598 : ℕ := eval% primeBits 8192 13090816 sieveRows flagsBase
def tab1598 : ℕ := eval% bytePrefixes bits1598 0 1024
theorem raw1598 : primeBits 8192 13090816 sieveRows flagsBase=bits1598 := by decide +kernel
theorem tabs1598 : tab1598=bytePrefixes bits1598 0 1024 := by decide +kernel
def leaf1598 : CountRange 13090816 13099008 854735 855227 := by
  apply makeRange (bytes:=1024) (mask:=bits1598) (tab:=tab1598) _ tabs1598 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13090816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1598
def bits1599 : ℕ := eval% primeBits 8192 13099008 sieveRows flagsBase
def tab1599 : ℕ := eval% bytePrefixes bits1599 0 1024
theorem raw1599 : primeBits 8192 13099008 sieveRows flagsBase=bits1599 := by decide +kernel
theorem tabs1599 : tab1599=bytePrefixes bits1599 0 1024 := by decide +kernel
def leaf1599 : CountRange 13099008 13107200 855227 855732 := by
  apply makeRange (bytes:=1024) (mask:=bits1599) (tab:=tab1599) _ tabs1599 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13099008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1599
def group49 : CountRange 12845056 13107200 839845 855732 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1568 leaf1569) (joinRange leaf1570 leaf1571)) (joinRange (joinRange leaf1572 leaf1573) (joinRange leaf1574 leaf1575))) (joinRange (joinRange (joinRange leaf1576 leaf1577) (joinRange leaf1578 leaf1579)) (joinRange (joinRange leaf1580 leaf1581) (joinRange leaf1582 leaf1583)))) (joinRange (joinRange (joinRange (joinRange leaf1584 leaf1585) (joinRange leaf1586 leaf1587)) (joinRange (joinRange leaf1588 leaf1589) (joinRange leaf1590 leaf1591))) (joinRange (joinRange (joinRange leaf1592 leaf1593) (joinRange leaf1594 leaf1595)) (joinRange (joinRange leaf1596 leaf1597) (joinRange leaf1598 leaf1599)))))
end FiroozCount.R11
