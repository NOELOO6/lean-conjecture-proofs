import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1632 : ℕ := eval% primeBits 8192 13369344 sieveRows flagsBase
def tab1632 : ℕ := eval% bytePrefixes bits1632 0 1024
theorem raw1632 : primeBits 8192 13369344 sieveRows flagsBase=bits1632 := by decide +kernel
theorem tabs1632 : tab1632=bytePrefixes bits1632 0 1024 := by decide +kernel
def leaf1632 : CountRange 13369344 13377536 871735 872227 := by
  apply makeRange (bytes:=1024) (mask:=bits1632) (tab:=tab1632) _ tabs1632 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13369344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1632
def bits1633 : ℕ := eval% primeBits 8192 13377536 sieveRows flagsBase
def tab1633 : ℕ := eval% bytePrefixes bits1633 0 1024
theorem raw1633 : primeBits 8192 13377536 sieveRows flagsBase=bits1633 := by decide +kernel
theorem tabs1633 : tab1633=bytePrefixes bits1633 0 1024 := by decide +kernel
def leaf1633 : CountRange 13377536 13385728 872227 872717 := by
  apply makeRange (bytes:=1024) (mask:=bits1633) (tab:=tab1633) _ tabs1633 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13377536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1633
def bits1634 : ℕ := eval% primeBits 8192 13385728 sieveRows flagsBase
def tab1634 : ℕ := eval% bytePrefixes bits1634 0 1024
theorem raw1634 : primeBits 8192 13385728 sieveRows flagsBase=bits1634 := by decide +kernel
theorem tabs1634 : tab1634=bytePrefixes bits1634 0 1024 := by decide +kernel
def leaf1634 : CountRange 13385728 13393920 872717 873218 := by
  apply makeRange (bytes:=1024) (mask:=bits1634) (tab:=tab1634) _ tabs1634 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13385728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1634
def bits1635 : ℕ := eval% primeBits 8192 13393920 sieveRows flagsBase
def tab1635 : ℕ := eval% bytePrefixes bits1635 0 1024
theorem raw1635 : primeBits 8192 13393920 sieveRows flagsBase=bits1635 := by decide +kernel
theorem tabs1635 : tab1635=bytePrefixes bits1635 0 1024 := by decide +kernel
def leaf1635 : CountRange 13393920 13402112 873218 873728 := by
  apply makeRange (bytes:=1024) (mask:=bits1635) (tab:=tab1635) _ tabs1635 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13393920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1635
def bits1636 : ℕ := eval% primeBits 8192 13402112 sieveRows flagsBase
def tab1636 : ℕ := eval% bytePrefixes bits1636 0 1024
theorem raw1636 : primeBits 8192 13402112 sieveRows flagsBase=bits1636 := by decide +kernel
theorem tabs1636 : tab1636=bytePrefixes bits1636 0 1024 := by decide +kernel
def leaf1636 : CountRange 13402112 13410304 873728 874208 := by
  apply makeRange (bytes:=1024) (mask:=bits1636) (tab:=tab1636) _ tabs1636 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13402112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1636
def bits1637 : ℕ := eval% primeBits 8192 13410304 sieveRows flagsBase
def tab1637 : ℕ := eval% bytePrefixes bits1637 0 1024
theorem raw1637 : primeBits 8192 13410304 sieveRows flagsBase=bits1637 := by decide +kernel
theorem tabs1637 : tab1637=bytePrefixes bits1637 0 1024 := by decide +kernel
def leaf1637 : CountRange 13410304 13418496 874208 874707 := by
  apply makeRange (bytes:=1024) (mask:=bits1637) (tab:=tab1637) _ tabs1637 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13410304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1637
def bits1638 : ℕ := eval% primeBits 8192 13418496 sieveRows flagsBase
def tab1638 : ℕ := eval% bytePrefixes bits1638 0 1024
theorem raw1638 : primeBits 8192 13418496 sieveRows flagsBase=bits1638 := by decide +kernel
theorem tabs1638 : tab1638=bytePrefixes bits1638 0 1024 := by decide +kernel
def leaf1638 : CountRange 13418496 13426688 874707 875211 := by
  apply makeRange (bytes:=1024) (mask:=bits1638) (tab:=tab1638) _ tabs1638 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13418496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1638
def bits1639 : ℕ := eval% primeBits 8192 13426688 sieveRows flagsBase
def tab1639 : ℕ := eval% bytePrefixes bits1639 0 1024
theorem raw1639 : primeBits 8192 13426688 sieveRows flagsBase=bits1639 := by decide +kernel
theorem tabs1639 : tab1639=bytePrefixes bits1639 0 1024 := by decide +kernel
def leaf1639 : CountRange 13426688 13434880 875211 875703 := by
  apply makeRange (bytes:=1024) (mask:=bits1639) (tab:=tab1639) _ tabs1639 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13426688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1639
def bits1640 : ℕ := eval% primeBits 8192 13434880 sieveRows flagsBase
def tab1640 : ℕ := eval% bytePrefixes bits1640 0 1024
theorem raw1640 : primeBits 8192 13434880 sieveRows flagsBase=bits1640 := by decide +kernel
theorem tabs1640 : tab1640=bytePrefixes bits1640 0 1024 := by decide +kernel
def leaf1640 : CountRange 13434880 13443072 875703 876200 := by
  apply makeRange (bytes:=1024) (mask:=bits1640) (tab:=tab1640) _ tabs1640 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13434880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1640
def bits1641 : ℕ := eval% primeBits 8192 13443072 sieveRows flagsBase
def tab1641 : ℕ := eval% bytePrefixes bits1641 0 1024
theorem raw1641 : primeBits 8192 13443072 sieveRows flagsBase=bits1641 := by decide +kernel
theorem tabs1641 : tab1641=bytePrefixes bits1641 0 1024 := by decide +kernel
def leaf1641 : CountRange 13443072 13451264 876200 876692 := by
  apply makeRange (bytes:=1024) (mask:=bits1641) (tab:=tab1641) _ tabs1641 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13443072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1641
def bits1642 : ℕ := eval% primeBits 8192 13451264 sieveRows flagsBase
def tab1642 : ℕ := eval% bytePrefixes bits1642 0 1024
theorem raw1642 : primeBits 8192 13451264 sieveRows flagsBase=bits1642 := by decide +kernel
theorem tabs1642 : tab1642=bytePrefixes bits1642 0 1024 := by decide +kernel
def leaf1642 : CountRange 13451264 13459456 876692 877179 := by
  apply makeRange (bytes:=1024) (mask:=bits1642) (tab:=tab1642) _ tabs1642 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13451264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1642
def bits1643 : ℕ := eval% primeBits 8192 13459456 sieveRows flagsBase
def tab1643 : ℕ := eval% bytePrefixes bits1643 0 1024
theorem raw1643 : primeBits 8192 13459456 sieveRows flagsBase=bits1643 := by decide +kernel
theorem tabs1643 : tab1643=bytePrefixes bits1643 0 1024 := by decide +kernel
def leaf1643 : CountRange 13459456 13467648 877179 877667 := by
  apply makeRange (bytes:=1024) (mask:=bits1643) (tab:=tab1643) _ tabs1643 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13459456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1643
def bits1644 : ℕ := eval% primeBits 8192 13467648 sieveRows flagsBase
def tab1644 : ℕ := eval% bytePrefixes bits1644 0 1024
theorem raw1644 : primeBits 8192 13467648 sieveRows flagsBase=bits1644 := by decide +kernel
theorem tabs1644 : tab1644=bytePrefixes bits1644 0 1024 := by decide +kernel
def leaf1644 : CountRange 13467648 13475840 877667 878159 := by
  apply makeRange (bytes:=1024) (mask:=bits1644) (tab:=tab1644) _ tabs1644 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13467648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1644
def bits1645 : ℕ := eval% primeBits 8192 13475840 sieveRows flagsBase
def tab1645 : ℕ := eval% bytePrefixes bits1645 0 1024
theorem raw1645 : primeBits 8192 13475840 sieveRows flagsBase=bits1645 := by decide +kernel
theorem tabs1645 : tab1645=bytePrefixes bits1645 0 1024 := by decide +kernel
def leaf1645 : CountRange 13475840 13484032 878159 878665 := by
  apply makeRange (bytes:=1024) (mask:=bits1645) (tab:=tab1645) _ tabs1645 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13475840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1645
def bits1646 : ℕ := eval% primeBits 8192 13484032 sieveRows flagsBase
def tab1646 : ℕ := eval% bytePrefixes bits1646 0 1024
theorem raw1646 : primeBits 8192 13484032 sieveRows flagsBase=bits1646 := by decide +kernel
theorem tabs1646 : tab1646=bytePrefixes bits1646 0 1024 := by decide +kernel
def leaf1646 : CountRange 13484032 13492224 878665 879163 := by
  apply makeRange (bytes:=1024) (mask:=bits1646) (tab:=tab1646) _ tabs1646 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13484032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1646
def bits1647 : ℕ := eval% primeBits 8192 13492224 sieveRows flagsBase
def tab1647 : ℕ := eval% bytePrefixes bits1647 0 1024
theorem raw1647 : primeBits 8192 13492224 sieveRows flagsBase=bits1647 := by decide +kernel
theorem tabs1647 : tab1647=bytePrefixes bits1647 0 1024 := by decide +kernel
def leaf1647 : CountRange 13492224 13500416 879163 879662 := by
  apply makeRange (bytes:=1024) (mask:=bits1647) (tab:=tab1647) _ tabs1647 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13492224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1647
def bits1648 : ℕ := eval% primeBits 8192 13500416 sieveRows flagsBase
def tab1648 : ℕ := eval% bytePrefixes bits1648 0 1024
theorem raw1648 : primeBits 8192 13500416 sieveRows flagsBase=bits1648 := by decide +kernel
theorem tabs1648 : tab1648=bytePrefixes bits1648 0 1024 := by decide +kernel
def leaf1648 : CountRange 13500416 13508608 879662 880154 := by
  apply makeRange (bytes:=1024) (mask:=bits1648) (tab:=tab1648) _ tabs1648 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13500416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1648
def bits1649 : ℕ := eval% primeBits 8192 13508608 sieveRows flagsBase
def tab1649 : ℕ := eval% bytePrefixes bits1649 0 1024
theorem raw1649 : primeBits 8192 13508608 sieveRows flagsBase=bits1649 := by decide +kernel
theorem tabs1649 : tab1649=bytePrefixes bits1649 0 1024 := by decide +kernel
def leaf1649 : CountRange 13508608 13516800 880154 880642 := by
  apply makeRange (bytes:=1024) (mask:=bits1649) (tab:=tab1649) _ tabs1649 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13508608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1649
def bits1650 : ℕ := eval% primeBits 8192 13516800 sieveRows flagsBase
def tab1650 : ℕ := eval% bytePrefixes bits1650 0 1024
theorem raw1650 : primeBits 8192 13516800 sieveRows flagsBase=bits1650 := by decide +kernel
theorem tabs1650 : tab1650=bytePrefixes bits1650 0 1024 := by decide +kernel
def leaf1650 : CountRange 13516800 13524992 880642 881141 := by
  apply makeRange (bytes:=1024) (mask:=bits1650) (tab:=tab1650) _ tabs1650 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13516800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1650
def bits1651 : ℕ := eval% primeBits 8192 13524992 sieveRows flagsBase
def tab1651 : ℕ := eval% bytePrefixes bits1651 0 1024
theorem raw1651 : primeBits 8192 13524992 sieveRows flagsBase=bits1651 := by decide +kernel
theorem tabs1651 : tab1651=bytePrefixes bits1651 0 1024 := by decide +kernel
def leaf1651 : CountRange 13524992 13533184 881141 881639 := by
  apply makeRange (bytes:=1024) (mask:=bits1651) (tab:=tab1651) _ tabs1651 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13524992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1651
def bits1652 : ℕ := eval% primeBits 8192 13533184 sieveRows flagsBase
def tab1652 : ℕ := eval% bytePrefixes bits1652 0 1024
theorem raw1652 : primeBits 8192 13533184 sieveRows flagsBase=bits1652 := by decide +kernel
theorem tabs1652 : tab1652=bytePrefixes bits1652 0 1024 := by decide +kernel
def leaf1652 : CountRange 13533184 13541376 881639 882146 := by
  apply makeRange (bytes:=1024) (mask:=bits1652) (tab:=tab1652) _ tabs1652 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13533184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1652
def bits1653 : ℕ := eval% primeBits 8192 13541376 sieveRows flagsBase
def tab1653 : ℕ := eval% bytePrefixes bits1653 0 1024
theorem raw1653 : primeBits 8192 13541376 sieveRows flagsBase=bits1653 := by decide +kernel
theorem tabs1653 : tab1653=bytePrefixes bits1653 0 1024 := by decide +kernel
def leaf1653 : CountRange 13541376 13549568 882146 882625 := by
  apply makeRange (bytes:=1024) (mask:=bits1653) (tab:=tab1653) _ tabs1653 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13541376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1653
def bits1654 : ℕ := eval% primeBits 8192 13549568 sieveRows flagsBase
def tab1654 : ℕ := eval% bytePrefixes bits1654 0 1024
theorem raw1654 : primeBits 8192 13549568 sieveRows flagsBase=bits1654 := by decide +kernel
theorem tabs1654 : tab1654=bytePrefixes bits1654 0 1024 := by decide +kernel
def leaf1654 : CountRange 13549568 13557760 882625 883127 := by
  apply makeRange (bytes:=1024) (mask:=bits1654) (tab:=tab1654) _ tabs1654 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13549568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1654
def bits1655 : ℕ := eval% primeBits 8192 13557760 sieveRows flagsBase
def tab1655 : ℕ := eval% bytePrefixes bits1655 0 1024
theorem raw1655 : primeBits 8192 13557760 sieveRows flagsBase=bits1655 := by decide +kernel
theorem tabs1655 : tab1655=bytePrefixes bits1655 0 1024 := by decide +kernel
def leaf1655 : CountRange 13557760 13565952 883127 883619 := by
  apply makeRange (bytes:=1024) (mask:=bits1655) (tab:=tab1655) _ tabs1655 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13557760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1655
def bits1656 : ℕ := eval% primeBits 8192 13565952 sieveRows flagsBase
def tab1656 : ℕ := eval% bytePrefixes bits1656 0 1024
theorem raw1656 : primeBits 8192 13565952 sieveRows flagsBase=bits1656 := by decide +kernel
theorem tabs1656 : tab1656=bytePrefixes bits1656 0 1024 := by decide +kernel
def leaf1656 : CountRange 13565952 13574144 883619 884121 := by
  apply makeRange (bytes:=1024) (mask:=bits1656) (tab:=tab1656) _ tabs1656 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13565952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1656
def bits1657 : ℕ := eval% primeBits 8192 13574144 sieveRows flagsBase
def tab1657 : ℕ := eval% bytePrefixes bits1657 0 1024
theorem raw1657 : primeBits 8192 13574144 sieveRows flagsBase=bits1657 := by decide +kernel
theorem tabs1657 : tab1657=bytePrefixes bits1657 0 1024 := by decide +kernel
def leaf1657 : CountRange 13574144 13582336 884121 884622 := by
  apply makeRange (bytes:=1024) (mask:=bits1657) (tab:=tab1657) _ tabs1657 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13574144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1657
def bits1658 : ℕ := eval% primeBits 8192 13582336 sieveRows flagsBase
def tab1658 : ℕ := eval% bytePrefixes bits1658 0 1024
theorem raw1658 : primeBits 8192 13582336 sieveRows flagsBase=bits1658 := by decide +kernel
theorem tabs1658 : tab1658=bytePrefixes bits1658 0 1024 := by decide +kernel
def leaf1658 : CountRange 13582336 13590528 884622 885141 := by
  apply makeRange (bytes:=1024) (mask:=bits1658) (tab:=tab1658) _ tabs1658 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13582336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1658
def bits1659 : ℕ := eval% primeBits 8192 13590528 sieveRows flagsBase
def tab1659 : ℕ := eval% bytePrefixes bits1659 0 1024
theorem raw1659 : primeBits 8192 13590528 sieveRows flagsBase=bits1659 := by decide +kernel
theorem tabs1659 : tab1659=bytePrefixes bits1659 0 1024 := by decide +kernel
def leaf1659 : CountRange 13590528 13598720 885141 885626 := by
  apply makeRange (bytes:=1024) (mask:=bits1659) (tab:=tab1659) _ tabs1659 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13590528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1659
def bits1660 : ℕ := eval% primeBits 8192 13598720 sieveRows flagsBase
def tab1660 : ℕ := eval% bytePrefixes bits1660 0 1024
theorem raw1660 : primeBits 8192 13598720 sieveRows flagsBase=bits1660 := by decide +kernel
theorem tabs1660 : tab1660=bytePrefixes bits1660 0 1024 := by decide +kernel
def leaf1660 : CountRange 13598720 13606912 885626 886140 := by
  apply makeRange (bytes:=1024) (mask:=bits1660) (tab:=tab1660) _ tabs1660 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13598720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1660
def bits1661 : ℕ := eval% primeBits 8192 13606912 sieveRows flagsBase
def tab1661 : ℕ := eval% bytePrefixes bits1661 0 1024
theorem raw1661 : primeBits 8192 13606912 sieveRows flagsBase=bits1661 := by decide +kernel
theorem tabs1661 : tab1661=bytePrefixes bits1661 0 1024 := by decide +kernel
def leaf1661 : CountRange 13606912 13615104 886140 886658 := by
  apply makeRange (bytes:=1024) (mask:=bits1661) (tab:=tab1661) _ tabs1661 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13606912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1661
def bits1662 : ℕ := eval% primeBits 8192 13615104 sieveRows flagsBase
def tab1662 : ℕ := eval% bytePrefixes bits1662 0 1024
theorem raw1662 : primeBits 8192 13615104 sieveRows flagsBase=bits1662 := by decide +kernel
theorem tabs1662 : tab1662=bytePrefixes bits1662 0 1024 := by decide +kernel
def leaf1662 : CountRange 13615104 13623296 886658 887145 := by
  apply makeRange (bytes:=1024) (mask:=bits1662) (tab:=tab1662) _ tabs1662 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13615104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1662
def bits1663 : ℕ := eval% primeBits 8192 13623296 sieveRows flagsBase
def tab1663 : ℕ := eval% bytePrefixes bits1663 0 1024
theorem raw1663 : primeBits 8192 13623296 sieveRows flagsBase=bits1663 := by decide +kernel
theorem tabs1663 : tab1663=bytePrefixes bits1663 0 1024 := by decide +kernel
def leaf1663 : CountRange 13623296 13631488 887145 887642 := by
  apply makeRange (bytes:=1024) (mask:=bits1663) (tab:=tab1663) _ tabs1663 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13623296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1663
def group51 : CountRange 13369344 13631488 871735 887642 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1632 leaf1633) (joinRange leaf1634 leaf1635)) (joinRange (joinRange leaf1636 leaf1637) (joinRange leaf1638 leaf1639))) (joinRange (joinRange (joinRange leaf1640 leaf1641) (joinRange leaf1642 leaf1643)) (joinRange (joinRange leaf1644 leaf1645) (joinRange leaf1646 leaf1647)))) (joinRange (joinRange (joinRange (joinRange leaf1648 leaf1649) (joinRange leaf1650 leaf1651)) (joinRange (joinRange leaf1652 leaf1653) (joinRange leaf1654 leaf1655))) (joinRange (joinRange (joinRange leaf1656 leaf1657) (joinRange leaf1658 leaf1659)) (joinRange (joinRange leaf1660 leaf1661) (joinRange leaf1662 leaf1663)))))
end FiroozCount.R11
