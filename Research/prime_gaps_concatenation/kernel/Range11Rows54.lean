import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1728 : ℕ := eval% primeBits 8192 14155776 sieveRows flagsBase
def tab1728 : ℕ := eval% bytePrefixes bits1728 0 1024
theorem raw1728 : primeBits 8192 14155776 sieveRows flagsBase=bits1728 := by decide +kernel
theorem tabs1728 : tab1728=bytePrefixes bits1728 0 1024 := by decide +kernel
def leaf1728 : CountRange 14155776 14163968 919552 920054 := by
  apply makeRange (bytes:=1024) (mask:=bits1728) (tab:=tab1728) _ tabs1728 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14155776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1728
def bits1729 : ℕ := eval% primeBits 8192 14163968 sieveRows flagsBase
def tab1729 : ℕ := eval% bytePrefixes bits1729 0 1024
theorem raw1729 : primeBits 8192 14163968 sieveRows flagsBase=bits1729 := by decide +kernel
theorem tabs1729 : tab1729=bytePrefixes bits1729 0 1024 := by decide +kernel
def leaf1729 : CountRange 14163968 14172160 920054 920541 := by
  apply makeRange (bytes:=1024) (mask:=bits1729) (tab:=tab1729) _ tabs1729 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14163968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1729
def bits1730 : ℕ := eval% primeBits 8192 14172160 sieveRows flagsBase
def tab1730 : ℕ := eval% bytePrefixes bits1730 0 1024
theorem raw1730 : primeBits 8192 14172160 sieveRows flagsBase=bits1730 := by decide +kernel
theorem tabs1730 : tab1730=bytePrefixes bits1730 0 1024 := by decide +kernel
def leaf1730 : CountRange 14172160 14180352 920541 921037 := by
  apply makeRange (bytes:=1024) (mask:=bits1730) (tab:=tab1730) _ tabs1730 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14172160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1730
def bits1731 : ℕ := eval% primeBits 8192 14180352 sieveRows flagsBase
def tab1731 : ℕ := eval% bytePrefixes bits1731 0 1024
theorem raw1731 : primeBits 8192 14180352 sieveRows flagsBase=bits1731 := by decide +kernel
theorem tabs1731 : tab1731=bytePrefixes bits1731 0 1024 := by decide +kernel
def leaf1731 : CountRange 14180352 14188544 921037 921520 := by
  apply makeRange (bytes:=1024) (mask:=bits1731) (tab:=tab1731) _ tabs1731 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14180352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1731
def bits1732 : ℕ := eval% primeBits 8192 14188544 sieveRows flagsBase
def tab1732 : ℕ := eval% bytePrefixes bits1732 0 1024
theorem raw1732 : primeBits 8192 14188544 sieveRows flagsBase=bits1732 := by decide +kernel
theorem tabs1732 : tab1732=bytePrefixes bits1732 0 1024 := by decide +kernel
def leaf1732 : CountRange 14188544 14196736 921520 922000 := by
  apply makeRange (bytes:=1024) (mask:=bits1732) (tab:=tab1732) _ tabs1732 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14188544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1732
def bits1733 : ℕ := eval% primeBits 8192 14196736 sieveRows flagsBase
def tab1733 : ℕ := eval% bytePrefixes bits1733 0 1024
theorem raw1733 : primeBits 8192 14196736 sieveRows flagsBase=bits1733 := by decide +kernel
theorem tabs1733 : tab1733=bytePrefixes bits1733 0 1024 := by decide +kernel
def leaf1733 : CountRange 14196736 14204928 922000 922481 := by
  apply makeRange (bytes:=1024) (mask:=bits1733) (tab:=tab1733) _ tabs1733 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14196736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1733
def bits1734 : ℕ := eval% primeBits 8192 14204928 sieveRows flagsBase
def tab1734 : ℕ := eval% bytePrefixes bits1734 0 1024
theorem raw1734 : primeBits 8192 14204928 sieveRows flagsBase=bits1734 := by decide +kernel
theorem tabs1734 : tab1734=bytePrefixes bits1734 0 1024 := by decide +kernel
def leaf1734 : CountRange 14204928 14213120 922481 922989 := by
  apply makeRange (bytes:=1024) (mask:=bits1734) (tab:=tab1734) _ tabs1734 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14204928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1734
def bits1735 : ℕ := eval% primeBits 8192 14213120 sieveRows flagsBase
def tab1735 : ℕ := eval% bytePrefixes bits1735 0 1024
theorem raw1735 : primeBits 8192 14213120 sieveRows flagsBase=bits1735 := by decide +kernel
theorem tabs1735 : tab1735=bytePrefixes bits1735 0 1024 := by decide +kernel
def leaf1735 : CountRange 14213120 14221312 922989 923486 := by
  apply makeRange (bytes:=1024) (mask:=bits1735) (tab:=tab1735) _ tabs1735 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14213120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1735
def bits1736 : ℕ := eval% primeBits 8192 14221312 sieveRows flagsBase
def tab1736 : ℕ := eval% bytePrefixes bits1736 0 1024
theorem raw1736 : primeBits 8192 14221312 sieveRows flagsBase=bits1736 := by decide +kernel
theorem tabs1736 : tab1736=bytePrefixes bits1736 0 1024 := by decide +kernel
def leaf1736 : CountRange 14221312 14229504 923486 923970 := by
  apply makeRange (bytes:=1024) (mask:=bits1736) (tab:=tab1736) _ tabs1736 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14221312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1736
def bits1737 : ℕ := eval% primeBits 8192 14229504 sieveRows flagsBase
def tab1737 : ℕ := eval% bytePrefixes bits1737 0 1024
theorem raw1737 : primeBits 8192 14229504 sieveRows flagsBase=bits1737 := by decide +kernel
theorem tabs1737 : tab1737=bytePrefixes bits1737 0 1024 := by decide +kernel
def leaf1737 : CountRange 14229504 14237696 923970 924490 := by
  apply makeRange (bytes:=1024) (mask:=bits1737) (tab:=tab1737) _ tabs1737 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14229504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1737
def bits1738 : ℕ := eval% primeBits 8192 14237696 sieveRows flagsBase
def tab1738 : ℕ := eval% bytePrefixes bits1738 0 1024
theorem raw1738 : primeBits 8192 14237696 sieveRows flagsBase=bits1738 := by decide +kernel
theorem tabs1738 : tab1738=bytePrefixes bits1738 0 1024 := by decide +kernel
def leaf1738 : CountRange 14237696 14245888 924490 924986 := by
  apply makeRange (bytes:=1024) (mask:=bits1738) (tab:=tab1738) _ tabs1738 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14237696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1738
def bits1739 : ℕ := eval% primeBits 8192 14245888 sieveRows flagsBase
def tab1739 : ℕ := eval% bytePrefixes bits1739 0 1024
theorem raw1739 : primeBits 8192 14245888 sieveRows flagsBase=bits1739 := by decide +kernel
theorem tabs1739 : tab1739=bytePrefixes bits1739 0 1024 := by decide +kernel
def leaf1739 : CountRange 14245888 14254080 924986 925477 := by
  apply makeRange (bytes:=1024) (mask:=bits1739) (tab:=tab1739) _ tabs1739 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14245888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1739
def bits1740 : ℕ := eval% primeBits 8192 14254080 sieveRows flagsBase
def tab1740 : ℕ := eval% bytePrefixes bits1740 0 1024
theorem raw1740 : primeBits 8192 14254080 sieveRows flagsBase=bits1740 := by decide +kernel
theorem tabs1740 : tab1740=bytePrefixes bits1740 0 1024 := by decide +kernel
def leaf1740 : CountRange 14254080 14262272 925477 925990 := by
  apply makeRange (bytes:=1024) (mask:=bits1740) (tab:=tab1740) _ tabs1740 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14254080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1740
def bits1741 : ℕ := eval% primeBits 8192 14262272 sieveRows flagsBase
def tab1741 : ℕ := eval% bytePrefixes bits1741 0 1024
theorem raw1741 : primeBits 8192 14262272 sieveRows flagsBase=bits1741 := by decide +kernel
theorem tabs1741 : tab1741=bytePrefixes bits1741 0 1024 := by decide +kernel
def leaf1741 : CountRange 14262272 14270464 925990 926478 := by
  apply makeRange (bytes:=1024) (mask:=bits1741) (tab:=tab1741) _ tabs1741 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14262272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1741
def bits1742 : ℕ := eval% primeBits 8192 14270464 sieveRows flagsBase
def tab1742 : ℕ := eval% bytePrefixes bits1742 0 1024
theorem raw1742 : primeBits 8192 14270464 sieveRows flagsBase=bits1742 := by decide +kernel
theorem tabs1742 : tab1742=bytePrefixes bits1742 0 1024 := by decide +kernel
def leaf1742 : CountRange 14270464 14278656 926478 926997 := by
  apply makeRange (bytes:=1024) (mask:=bits1742) (tab:=tab1742) _ tabs1742 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14270464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1742
def bits1743 : ℕ := eval% primeBits 8192 14278656 sieveRows flagsBase
def tab1743 : ℕ := eval% bytePrefixes bits1743 0 1024
theorem raw1743 : primeBits 8192 14278656 sieveRows flagsBase=bits1743 := by decide +kernel
theorem tabs1743 : tab1743=bytePrefixes bits1743 0 1024 := by decide +kernel
def leaf1743 : CountRange 14278656 14286848 926997 927496 := by
  apply makeRange (bytes:=1024) (mask:=bits1743) (tab:=tab1743) _ tabs1743 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14278656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1743
def bits1744 : ℕ := eval% primeBits 8192 14286848 sieveRows flagsBase
def tab1744 : ℕ := eval% bytePrefixes bits1744 0 1024
theorem raw1744 : primeBits 8192 14286848 sieveRows flagsBase=bits1744 := by decide +kernel
theorem tabs1744 : tab1744=bytePrefixes bits1744 0 1024 := by decide +kernel
def leaf1744 : CountRange 14286848 14295040 927496 927997 := by
  apply makeRange (bytes:=1024) (mask:=bits1744) (tab:=tab1744) _ tabs1744 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14286848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1744
def bits1745 : ℕ := eval% primeBits 8192 14295040 sieveRows flagsBase
def tab1745 : ℕ := eval% bytePrefixes bits1745 0 1024
theorem raw1745 : primeBits 8192 14295040 sieveRows flagsBase=bits1745 := by decide +kernel
theorem tabs1745 : tab1745=bytePrefixes bits1745 0 1024 := by decide +kernel
def leaf1745 : CountRange 14295040 14303232 927997 928482 := by
  apply makeRange (bytes:=1024) (mask:=bits1745) (tab:=tab1745) _ tabs1745 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14295040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1745
def bits1746 : ℕ := eval% primeBits 8192 14303232 sieveRows flagsBase
def tab1746 : ℕ := eval% bytePrefixes bits1746 0 1024
theorem raw1746 : primeBits 8192 14303232 sieveRows flagsBase=bits1746 := by decide +kernel
theorem tabs1746 : tab1746=bytePrefixes bits1746 0 1024 := by decide +kernel
def leaf1746 : CountRange 14303232 14311424 928482 928984 := by
  apply makeRange (bytes:=1024) (mask:=bits1746) (tab:=tab1746) _ tabs1746 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14303232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1746
def bits1747 : ℕ := eval% primeBits 8192 14311424 sieveRows flagsBase
def tab1747 : ℕ := eval% bytePrefixes bits1747 0 1024
theorem raw1747 : primeBits 8192 14311424 sieveRows flagsBase=bits1747 := by decide +kernel
theorem tabs1747 : tab1747=bytePrefixes bits1747 0 1024 := by decide +kernel
def leaf1747 : CountRange 14311424 14319616 928984 929500 := by
  apply makeRange (bytes:=1024) (mask:=bits1747) (tab:=tab1747) _ tabs1747 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14311424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1747
def bits1748 : ℕ := eval% primeBits 8192 14319616 sieveRows flagsBase
def tab1748 : ℕ := eval% bytePrefixes bits1748 0 1024
theorem raw1748 : primeBits 8192 14319616 sieveRows flagsBase=bits1748 := by decide +kernel
theorem tabs1748 : tab1748=bytePrefixes bits1748 0 1024 := by decide +kernel
def leaf1748 : CountRange 14319616 14327808 929500 929976 := by
  apply makeRange (bytes:=1024) (mask:=bits1748) (tab:=tab1748) _ tabs1748 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14319616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1748
def bits1749 : ℕ := eval% primeBits 8192 14327808 sieveRows flagsBase
def tab1749 : ℕ := eval% bytePrefixes bits1749 0 1024
theorem raw1749 : primeBits 8192 14327808 sieveRows flagsBase=bits1749 := by decide +kernel
theorem tabs1749 : tab1749=bytePrefixes bits1749 0 1024 := by decide +kernel
def leaf1749 : CountRange 14327808 14336000 929976 930477 := by
  apply makeRange (bytes:=1024) (mask:=bits1749) (tab:=tab1749) _ tabs1749 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14327808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1749
def bits1750 : ℕ := eval% primeBits 8192 14336000 sieveRows flagsBase
def tab1750 : ℕ := eval% bytePrefixes bits1750 0 1024
theorem raw1750 : primeBits 8192 14336000 sieveRows flagsBase=bits1750 := by decide +kernel
theorem tabs1750 : tab1750=bytePrefixes bits1750 0 1024 := by decide +kernel
def leaf1750 : CountRange 14336000 14344192 930477 930980 := by
  apply makeRange (bytes:=1024) (mask:=bits1750) (tab:=tab1750) _ tabs1750 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14336000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1750
def bits1751 : ℕ := eval% primeBits 8192 14344192 sieveRows flagsBase
def tab1751 : ℕ := eval% bytePrefixes bits1751 0 1024
theorem raw1751 : primeBits 8192 14344192 sieveRows flagsBase=bits1751 := by decide +kernel
theorem tabs1751 : tab1751=bytePrefixes bits1751 0 1024 := by decide +kernel
def leaf1751 : CountRange 14344192 14352384 930980 931494 := by
  apply makeRange (bytes:=1024) (mask:=bits1751) (tab:=tab1751) _ tabs1751 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14344192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1751
def bits1752 : ℕ := eval% primeBits 8192 14352384 sieveRows flagsBase
def tab1752 : ℕ := eval% bytePrefixes bits1752 0 1024
theorem raw1752 : primeBits 8192 14352384 sieveRows flagsBase=bits1752 := by decide +kernel
theorem tabs1752 : tab1752=bytePrefixes bits1752 0 1024 := by decide +kernel
def leaf1752 : CountRange 14352384 14360576 931494 932017 := by
  apply makeRange (bytes:=1024) (mask:=bits1752) (tab:=tab1752) _ tabs1752 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14352384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1752
def bits1753 : ℕ := eval% primeBits 8192 14360576 sieveRows flagsBase
def tab1753 : ℕ := eval% bytePrefixes bits1753 0 1024
theorem raw1753 : primeBits 8192 14360576 sieveRows flagsBase=bits1753 := by decide +kernel
theorem tabs1753 : tab1753=bytePrefixes bits1753 0 1024 := by decide +kernel
def leaf1753 : CountRange 14360576 14368768 932017 932505 := by
  apply makeRange (bytes:=1024) (mask:=bits1753) (tab:=tab1753) _ tabs1753 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14360576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1753
def bits1754 : ℕ := eval% primeBits 8192 14368768 sieveRows flagsBase
def tab1754 : ℕ := eval% bytePrefixes bits1754 0 1024
theorem raw1754 : primeBits 8192 14368768 sieveRows flagsBase=bits1754 := by decide +kernel
theorem tabs1754 : tab1754=bytePrefixes bits1754 0 1024 := by decide +kernel
def leaf1754 : CountRange 14368768 14376960 932505 933005 := by
  apply makeRange (bytes:=1024) (mask:=bits1754) (tab:=tab1754) _ tabs1754 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14368768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1754
def bits1755 : ℕ := eval% primeBits 8192 14376960 sieveRows flagsBase
def tab1755 : ℕ := eval% bytePrefixes bits1755 0 1024
theorem raw1755 : primeBits 8192 14376960 sieveRows flagsBase=bits1755 := by decide +kernel
theorem tabs1755 : tab1755=bytePrefixes bits1755 0 1024 := by decide +kernel
def leaf1755 : CountRange 14376960 14385152 933005 933520 := by
  apply makeRange (bytes:=1024) (mask:=bits1755) (tab:=tab1755) _ tabs1755 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14376960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1755
def bits1756 : ℕ := eval% primeBits 8192 14385152 sieveRows flagsBase
def tab1756 : ℕ := eval% bytePrefixes bits1756 0 1024
theorem raw1756 : primeBits 8192 14385152 sieveRows flagsBase=bits1756 := by decide +kernel
theorem tabs1756 : tab1756=bytePrefixes bits1756 0 1024 := by decide +kernel
def leaf1756 : CountRange 14385152 14393344 933520 934029 := by
  apply makeRange (bytes:=1024) (mask:=bits1756) (tab:=tab1756) _ tabs1756 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14385152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1756
def bits1757 : ℕ := eval% primeBits 8192 14393344 sieveRows flagsBase
def tab1757 : ℕ := eval% bytePrefixes bits1757 0 1024
theorem raw1757 : primeBits 8192 14393344 sieveRows flagsBase=bits1757 := by decide +kernel
theorem tabs1757 : tab1757=bytePrefixes bits1757 0 1024 := by decide +kernel
def leaf1757 : CountRange 14393344 14401536 934029 934529 := by
  apply makeRange (bytes:=1024) (mask:=bits1757) (tab:=tab1757) _ tabs1757 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14393344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1757
def bits1758 : ℕ := eval% primeBits 8192 14401536 sieveRows flagsBase
def tab1758 : ℕ := eval% bytePrefixes bits1758 0 1024
theorem raw1758 : primeBits 8192 14401536 sieveRows flagsBase=bits1758 := by decide +kernel
theorem tabs1758 : tab1758=bytePrefixes bits1758 0 1024 := by decide +kernel
def leaf1758 : CountRange 14401536 14409728 934529 935017 := by
  apply makeRange (bytes:=1024) (mask:=bits1758) (tab:=tab1758) _ tabs1758 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14401536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1758
def bits1759 : ℕ := eval% primeBits 8192 14409728 sieveRows flagsBase
def tab1759 : ℕ := eval% bytePrefixes bits1759 0 1024
theorem raw1759 : primeBits 8192 14409728 sieveRows flagsBase=bits1759 := by decide +kernel
theorem tabs1759 : tab1759=bytePrefixes bits1759 0 1024 := by decide +kernel
def leaf1759 : CountRange 14409728 14417920 935017 935512 := by
  apply makeRange (bytes:=1024) (mask:=bits1759) (tab:=tab1759) _ tabs1759 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14409728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1759
def group54 : CountRange 14155776 14417920 919552 935512 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1728 leaf1729) (joinRange leaf1730 leaf1731)) (joinRange (joinRange leaf1732 leaf1733) (joinRange leaf1734 leaf1735))) (joinRange (joinRange (joinRange leaf1736 leaf1737) (joinRange leaf1738 leaf1739)) (joinRange (joinRange leaf1740 leaf1741) (joinRange leaf1742 leaf1743)))) (joinRange (joinRange (joinRange (joinRange leaf1744 leaf1745) (joinRange leaf1746 leaf1747)) (joinRange (joinRange leaf1748 leaf1749) (joinRange leaf1750 leaf1751))) (joinRange (joinRange (joinRange leaf1752 leaf1753) (joinRange leaf1754 leaf1755)) (joinRange (joinRange leaf1756 leaf1757) (joinRange leaf1758 leaf1759)))))
end FiroozCount.R11
