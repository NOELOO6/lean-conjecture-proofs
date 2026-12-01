import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1664 : ℕ := eval% primeBits 8192 13631488 sieveRows flagsBase
def tab1664 : ℕ := eval% bytePrefixes bits1664 0 1024
theorem raw1664 : primeBits 8192 13631488 sieveRows flagsBase=bits1664 := by decide +kernel
theorem tabs1664 : tab1664=bytePrefixes bits1664 0 1024 := by decide +kernel
def leaf1664 : CountRange 13631488 13639680 887642 888140 := by
  apply makeRange (bytes:=1024) (mask:=bits1664) (tab:=tab1664) _ tabs1664 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13631488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1664
def bits1665 : ℕ := eval% primeBits 8192 13639680 sieveRows flagsBase
def tab1665 : ℕ := eval% bytePrefixes bits1665 0 1024
theorem raw1665 : primeBits 8192 13639680 sieveRows flagsBase=bits1665 := by decide +kernel
theorem tabs1665 : tab1665=bytePrefixes bits1665 0 1024 := by decide +kernel
def leaf1665 : CountRange 13639680 13647872 888140 888640 := by
  apply makeRange (bytes:=1024) (mask:=bits1665) (tab:=tab1665) _ tabs1665 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13639680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1665
def bits1666 : ℕ := eval% primeBits 8192 13647872 sieveRows flagsBase
def tab1666 : ℕ := eval% bytePrefixes bits1666 0 1024
theorem raw1666 : primeBits 8192 13647872 sieveRows flagsBase=bits1666 := by decide +kernel
theorem tabs1666 : tab1666=bytePrefixes bits1666 0 1024 := by decide +kernel
def leaf1666 : CountRange 13647872 13656064 888640 889145 := by
  apply makeRange (bytes:=1024) (mask:=bits1666) (tab:=tab1666) _ tabs1666 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13647872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1666
def bits1667 : ℕ := eval% primeBits 8192 13656064 sieveRows flagsBase
def tab1667 : ℕ := eval% bytePrefixes bits1667 0 1024
theorem raw1667 : primeBits 8192 13656064 sieveRows flagsBase=bits1667 := by decide +kernel
theorem tabs1667 : tab1667=bytePrefixes bits1667 0 1024 := by decide +kernel
def leaf1667 : CountRange 13656064 13664256 889145 889642 := by
  apply makeRange (bytes:=1024) (mask:=bits1667) (tab:=tab1667) _ tabs1667 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13656064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1667
def bits1668 : ℕ := eval% primeBits 8192 13664256 sieveRows flagsBase
def tab1668 : ℕ := eval% bytePrefixes bits1668 0 1024
theorem raw1668 : primeBits 8192 13664256 sieveRows flagsBase=bits1668 := by decide +kernel
theorem tabs1668 : tab1668=bytePrefixes bits1668 0 1024 := by decide +kernel
def leaf1668 : CountRange 13664256 13672448 889642 890169 := by
  apply makeRange (bytes:=1024) (mask:=bits1668) (tab:=tab1668) _ tabs1668 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13664256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1668
def bits1669 : ℕ := eval% primeBits 8192 13672448 sieveRows flagsBase
def tab1669 : ℕ := eval% bytePrefixes bits1669 0 1024
theorem raw1669 : primeBits 8192 13672448 sieveRows flagsBase=bits1669 := by decide +kernel
theorem tabs1669 : tab1669=bytePrefixes bits1669 0 1024 := by decide +kernel
def leaf1669 : CountRange 13672448 13680640 890169 890670 := by
  apply makeRange (bytes:=1024) (mask:=bits1669) (tab:=tab1669) _ tabs1669 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13672448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1669
def bits1670 : ℕ := eval% primeBits 8192 13680640 sieveRows flagsBase
def tab1670 : ℕ := eval% bytePrefixes bits1670 0 1024
theorem raw1670 : primeBits 8192 13680640 sieveRows flagsBase=bits1670 := by decide +kernel
theorem tabs1670 : tab1670=bytePrefixes bits1670 0 1024 := by decide +kernel
def leaf1670 : CountRange 13680640 13688832 890670 891170 := by
  apply makeRange (bytes:=1024) (mask:=bits1670) (tab:=tab1670) _ tabs1670 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13680640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1670
def bits1671 : ℕ := eval% primeBits 8192 13688832 sieveRows flagsBase
def tab1671 : ℕ := eval% bytePrefixes bits1671 0 1024
theorem raw1671 : primeBits 8192 13688832 sieveRows flagsBase=bits1671 := by decide +kernel
theorem tabs1671 : tab1671=bytePrefixes bits1671 0 1024 := by decide +kernel
def leaf1671 : CountRange 13688832 13697024 891170 891663 := by
  apply makeRange (bytes:=1024) (mask:=bits1671) (tab:=tab1671) _ tabs1671 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13688832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1671
def bits1672 : ℕ := eval% primeBits 8192 13697024 sieveRows flagsBase
def tab1672 : ℕ := eval% bytePrefixes bits1672 0 1024
theorem raw1672 : primeBits 8192 13697024 sieveRows flagsBase=bits1672 := by decide +kernel
theorem tabs1672 : tab1672=bytePrefixes bits1672 0 1024 := by decide +kernel
def leaf1672 : CountRange 13697024 13705216 891663 892159 := by
  apply makeRange (bytes:=1024) (mask:=bits1672) (tab:=tab1672) _ tabs1672 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13697024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1672
def bits1673 : ℕ := eval% primeBits 8192 13705216 sieveRows flagsBase
def tab1673 : ℕ := eval% bytePrefixes bits1673 0 1024
theorem raw1673 : primeBits 8192 13705216 sieveRows flagsBase=bits1673 := by decide +kernel
theorem tabs1673 : tab1673=bytePrefixes bits1673 0 1024 := by decide +kernel
def leaf1673 : CountRange 13705216 13713408 892159 892651 := by
  apply makeRange (bytes:=1024) (mask:=bits1673) (tab:=tab1673) _ tabs1673 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13705216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1673
def bits1674 : ℕ := eval% primeBits 8192 13713408 sieveRows flagsBase
def tab1674 : ℕ := eval% bytePrefixes bits1674 0 1024
theorem raw1674 : primeBits 8192 13713408 sieveRows flagsBase=bits1674 := by decide +kernel
theorem tabs1674 : tab1674=bytePrefixes bits1674 0 1024 := by decide +kernel
def leaf1674 : CountRange 13713408 13721600 892651 893172 := by
  apply makeRange (bytes:=1024) (mask:=bits1674) (tab:=tab1674) _ tabs1674 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13713408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1674
def bits1675 : ℕ := eval% primeBits 8192 13721600 sieveRows flagsBase
def tab1675 : ℕ := eval% bytePrefixes bits1675 0 1024
theorem raw1675 : primeBits 8192 13721600 sieveRows flagsBase=bits1675 := by decide +kernel
theorem tabs1675 : tab1675=bytePrefixes bits1675 0 1024 := by decide +kernel
def leaf1675 : CountRange 13721600 13729792 893172 893652 := by
  apply makeRange (bytes:=1024) (mask:=bits1675) (tab:=tab1675) _ tabs1675 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13721600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1675
def bits1676 : ℕ := eval% primeBits 8192 13729792 sieveRows flagsBase
def tab1676 : ℕ := eval% bytePrefixes bits1676 0 1024
theorem raw1676 : primeBits 8192 13729792 sieveRows flagsBase=bits1676 := by decide +kernel
theorem tabs1676 : tab1676=bytePrefixes bits1676 0 1024 := by decide +kernel
def leaf1676 : CountRange 13729792 13737984 893652 894149 := by
  apply makeRange (bytes:=1024) (mask:=bits1676) (tab:=tab1676) _ tabs1676 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13729792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1676
def bits1677 : ℕ := eval% primeBits 8192 13737984 sieveRows flagsBase
def tab1677 : ℕ := eval% bytePrefixes bits1677 0 1024
theorem raw1677 : primeBits 8192 13737984 sieveRows flagsBase=bits1677 := by decide +kernel
theorem tabs1677 : tab1677=bytePrefixes bits1677 0 1024 := by decide +kernel
def leaf1677 : CountRange 13737984 13746176 894149 894632 := by
  apply makeRange (bytes:=1024) (mask:=bits1677) (tab:=tab1677) _ tabs1677 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13737984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1677
def bits1678 : ℕ := eval% primeBits 8192 13746176 sieveRows flagsBase
def tab1678 : ℕ := eval% bytePrefixes bits1678 0 1024
theorem raw1678 : primeBits 8192 13746176 sieveRows flagsBase=bits1678 := by decide +kernel
theorem tabs1678 : tab1678=bytePrefixes bits1678 0 1024 := by decide +kernel
def leaf1678 : CountRange 13746176 13754368 894632 895154 := by
  apply makeRange (bytes:=1024) (mask:=bits1678) (tab:=tab1678) _ tabs1678 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13746176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1678
def bits1679 : ℕ := eval% primeBits 8192 13754368 sieveRows flagsBase
def tab1679 : ℕ := eval% bytePrefixes bits1679 0 1024
theorem raw1679 : primeBits 8192 13754368 sieveRows flagsBase=bits1679 := by decide +kernel
theorem tabs1679 : tab1679=bytePrefixes bits1679 0 1024 := by decide +kernel
def leaf1679 : CountRange 13754368 13762560 895154 895638 := by
  apply makeRange (bytes:=1024) (mask:=bits1679) (tab:=tab1679) _ tabs1679 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13754368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1679
def bits1680 : ℕ := eval% primeBits 8192 13762560 sieveRows flagsBase
def tab1680 : ℕ := eval% bytePrefixes bits1680 0 1024
theorem raw1680 : primeBits 8192 13762560 sieveRows flagsBase=bits1680 := by decide +kernel
theorem tabs1680 : tab1680=bytePrefixes bits1680 0 1024 := by decide +kernel
def leaf1680 : CountRange 13762560 13770752 895638 896140 := by
  apply makeRange (bytes:=1024) (mask:=bits1680) (tab:=tab1680) _ tabs1680 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13762560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1680
def bits1681 : ℕ := eval% primeBits 8192 13770752 sieveRows flagsBase
def tab1681 : ℕ := eval% bytePrefixes bits1681 0 1024
theorem raw1681 : primeBits 8192 13770752 sieveRows flagsBase=bits1681 := by decide +kernel
theorem tabs1681 : tab1681=bytePrefixes bits1681 0 1024 := by decide +kernel
def leaf1681 : CountRange 13770752 13778944 896140 896615 := by
  apply makeRange (bytes:=1024) (mask:=bits1681) (tab:=tab1681) _ tabs1681 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13770752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1681
def bits1682 : ℕ := eval% primeBits 8192 13778944 sieveRows flagsBase
def tab1682 : ℕ := eval% bytePrefixes bits1682 0 1024
theorem raw1682 : primeBits 8192 13778944 sieveRows flagsBase=bits1682 := by decide +kernel
theorem tabs1682 : tab1682=bytePrefixes bits1682 0 1024 := by decide +kernel
def leaf1682 : CountRange 13778944 13787136 896615 897148 := by
  apply makeRange (bytes:=1024) (mask:=bits1682) (tab:=tab1682) _ tabs1682 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13778944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1682
def bits1683 : ℕ := eval% primeBits 8192 13787136 sieveRows flagsBase
def tab1683 : ℕ := eval% bytePrefixes bits1683 0 1024
theorem raw1683 : primeBits 8192 13787136 sieveRows flagsBase=bits1683 := by decide +kernel
theorem tabs1683 : tab1683=bytePrefixes bits1683 0 1024 := by decide +kernel
def leaf1683 : CountRange 13787136 13795328 897148 897665 := by
  apply makeRange (bytes:=1024) (mask:=bits1683) (tab:=tab1683) _ tabs1683 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13787136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1683
def bits1684 : ℕ := eval% primeBits 8192 13795328 sieveRows flagsBase
def tab1684 : ℕ := eval% bytePrefixes bits1684 0 1024
theorem raw1684 : primeBits 8192 13795328 sieveRows flagsBase=bits1684 := by decide +kernel
theorem tabs1684 : tab1684=bytePrefixes bits1684 0 1024 := by decide +kernel
def leaf1684 : CountRange 13795328 13803520 897665 898129 := by
  apply makeRange (bytes:=1024) (mask:=bits1684) (tab:=tab1684) _ tabs1684 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13795328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1684
def bits1685 : ℕ := eval% primeBits 8192 13803520 sieveRows flagsBase
def tab1685 : ℕ := eval% bytePrefixes bits1685 0 1024
theorem raw1685 : primeBits 8192 13803520 sieveRows flagsBase=bits1685 := by decide +kernel
theorem tabs1685 : tab1685=bytePrefixes bits1685 0 1024 := by decide +kernel
def leaf1685 : CountRange 13803520 13811712 898129 898651 := by
  apply makeRange (bytes:=1024) (mask:=bits1685) (tab:=tab1685) _ tabs1685 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13803520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1685
def bits1686 : ℕ := eval% primeBits 8192 13811712 sieveRows flagsBase
def tab1686 : ℕ := eval% bytePrefixes bits1686 0 1024
theorem raw1686 : primeBits 8192 13811712 sieveRows flagsBase=bits1686 := by decide +kernel
theorem tabs1686 : tab1686=bytePrefixes bits1686 0 1024 := by decide +kernel
def leaf1686 : CountRange 13811712 13819904 898651 899152 := by
  apply makeRange (bytes:=1024) (mask:=bits1686) (tab:=tab1686) _ tabs1686 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13811712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1686
def bits1687 : ℕ := eval% primeBits 8192 13819904 sieveRows flagsBase
def tab1687 : ℕ := eval% bytePrefixes bits1687 0 1024
theorem raw1687 : primeBits 8192 13819904 sieveRows flagsBase=bits1687 := by decide +kernel
theorem tabs1687 : tab1687=bytePrefixes bits1687 0 1024 := by decide +kernel
def leaf1687 : CountRange 13819904 13828096 899152 899638 := by
  apply makeRange (bytes:=1024) (mask:=bits1687) (tab:=tab1687) _ tabs1687 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13819904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1687
def bits1688 : ℕ := eval% primeBits 8192 13828096 sieveRows flagsBase
def tab1688 : ℕ := eval% bytePrefixes bits1688 0 1024
theorem raw1688 : primeBits 8192 13828096 sieveRows flagsBase=bits1688 := by decide +kernel
theorem tabs1688 : tab1688=bytePrefixes bits1688 0 1024 := by decide +kernel
def leaf1688 : CountRange 13828096 13836288 899638 900128 := by
  apply makeRange (bytes:=1024) (mask:=bits1688) (tab:=tab1688) _ tabs1688 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13828096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1688
def bits1689 : ℕ := eval% primeBits 8192 13836288 sieveRows flagsBase
def tab1689 : ℕ := eval% bytePrefixes bits1689 0 1024
theorem raw1689 : primeBits 8192 13836288 sieveRows flagsBase=bits1689 := by decide +kernel
theorem tabs1689 : tab1689=bytePrefixes bits1689 0 1024 := by decide +kernel
def leaf1689 : CountRange 13836288 13844480 900128 900646 := by
  apply makeRange (bytes:=1024) (mask:=bits1689) (tab:=tab1689) _ tabs1689 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13836288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1689
def bits1690 : ℕ := eval% primeBits 8192 13844480 sieveRows flagsBase
def tab1690 : ℕ := eval% bytePrefixes bits1690 0 1024
theorem raw1690 : primeBits 8192 13844480 sieveRows flagsBase=bits1690 := by decide +kernel
theorem tabs1690 : tab1690=bytePrefixes bits1690 0 1024 := by decide +kernel
def leaf1690 : CountRange 13844480 13852672 900646 901152 := by
  apply makeRange (bytes:=1024) (mask:=bits1690) (tab:=tab1690) _ tabs1690 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13844480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1690
def bits1691 : ℕ := eval% primeBits 8192 13852672 sieveRows flagsBase
def tab1691 : ℕ := eval% bytePrefixes bits1691 0 1024
theorem raw1691 : primeBits 8192 13852672 sieveRows flagsBase=bits1691 := by decide +kernel
theorem tabs1691 : tab1691=bytePrefixes bits1691 0 1024 := by decide +kernel
def leaf1691 : CountRange 13852672 13860864 901152 901652 := by
  apply makeRange (bytes:=1024) (mask:=bits1691) (tab:=tab1691) _ tabs1691 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13852672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1691
def bits1692 : ℕ := eval% primeBits 8192 13860864 sieveRows flagsBase
def tab1692 : ℕ := eval% bytePrefixes bits1692 0 1024
theorem raw1692 : primeBits 8192 13860864 sieveRows flagsBase=bits1692 := by decide +kernel
theorem tabs1692 : tab1692=bytePrefixes bits1692 0 1024 := by decide +kernel
def leaf1692 : CountRange 13860864 13869056 901652 902141 := by
  apply makeRange (bytes:=1024) (mask:=bits1692) (tab:=tab1692) _ tabs1692 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13860864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1692
def bits1693 : ℕ := eval% primeBits 8192 13869056 sieveRows flagsBase
def tab1693 : ℕ := eval% bytePrefixes bits1693 0 1024
theorem raw1693 : primeBits 8192 13869056 sieveRows flagsBase=bits1693 := by decide +kernel
theorem tabs1693 : tab1693=bytePrefixes bits1693 0 1024 := by decide +kernel
def leaf1693 : CountRange 13869056 13877248 902141 902654 := by
  apply makeRange (bytes:=1024) (mask:=bits1693) (tab:=tab1693) _ tabs1693 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13869056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1693
def bits1694 : ℕ := eval% primeBits 8192 13877248 sieveRows flagsBase
def tab1694 : ℕ := eval% bytePrefixes bits1694 0 1024
theorem raw1694 : primeBits 8192 13877248 sieveRows flagsBase=bits1694 := by decide +kernel
theorem tabs1694 : tab1694=bytePrefixes bits1694 0 1024 := by decide +kernel
def leaf1694 : CountRange 13877248 13885440 902654 903154 := by
  apply makeRange (bytes:=1024) (mask:=bits1694) (tab:=tab1694) _ tabs1694 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13877248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1694
def bits1695 : ℕ := eval% primeBits 8192 13885440 sieveRows flagsBase
def tab1695 : ℕ := eval% bytePrefixes bits1695 0 1024
theorem raw1695 : primeBits 8192 13885440 sieveRows flagsBase=bits1695 := by decide +kernel
theorem tabs1695 : tab1695=bytePrefixes bits1695 0 1024 := by decide +kernel
def leaf1695 : CountRange 13885440 13893632 903154 903648 := by
  apply makeRange (bytes:=1024) (mask:=bits1695) (tab:=tab1695) _ tabs1695 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=13885440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1695
def group52 : CountRange 13631488 13893632 887642 903648 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1664 leaf1665) (joinRange leaf1666 leaf1667)) (joinRange (joinRange leaf1668 leaf1669) (joinRange leaf1670 leaf1671))) (joinRange (joinRange (joinRange leaf1672 leaf1673) (joinRange leaf1674 leaf1675)) (joinRange (joinRange leaf1676 leaf1677) (joinRange leaf1678 leaf1679)))) (joinRange (joinRange (joinRange (joinRange leaf1680 leaf1681) (joinRange leaf1682 leaf1683)) (joinRange (joinRange leaf1684 leaf1685) (joinRange leaf1686 leaf1687))) (joinRange (joinRange (joinRange leaf1688 leaf1689) (joinRange leaf1690 leaf1691)) (joinRange (joinRange leaf1692 leaf1693) (joinRange leaf1694 leaf1695)))))
end FiroozCount.R11
