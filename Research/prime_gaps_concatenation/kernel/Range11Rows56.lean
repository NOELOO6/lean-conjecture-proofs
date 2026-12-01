import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1792 : ℕ := eval% primeBits 8192 14680064 sieveRows flagsBase
def tab1792 : ℕ := eval% bytePrefixes bits1792 0 1024
theorem raw1792 : primeBits 8192 14680064 sieveRows flagsBase=bits1792 := by decide +kernel
theorem tabs1792 : tab1792=bytePrefixes bits1792 0 1024 := by decide +kernel
def leaf1792 : CountRange 14680064 14688256 951351 951859 := by
  apply makeRange (bytes:=1024) (mask:=bits1792) (tab:=tab1792) _ tabs1792 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14680064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1792
def bits1793 : ℕ := eval% primeBits 8192 14688256 sieveRows flagsBase
def tab1793 : ℕ := eval% bytePrefixes bits1793 0 1024
theorem raw1793 : primeBits 8192 14688256 sieveRows flagsBase=bits1793 := by decide +kernel
theorem tabs1793 : tab1793=bytePrefixes bits1793 0 1024 := by decide +kernel
def leaf1793 : CountRange 14688256 14696448 951859 952365 := by
  apply makeRange (bytes:=1024) (mask:=bits1793) (tab:=tab1793) _ tabs1793 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14688256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1793
def bits1794 : ℕ := eval% primeBits 8192 14696448 sieveRows flagsBase
def tab1794 : ℕ := eval% bytePrefixes bits1794 0 1024
theorem raw1794 : primeBits 8192 14696448 sieveRows flagsBase=bits1794 := by decide +kernel
theorem tabs1794 : tab1794=bytePrefixes bits1794 0 1024 := by decide +kernel
def leaf1794 : CountRange 14696448 14704640 952365 952838 := by
  apply makeRange (bytes:=1024) (mask:=bits1794) (tab:=tab1794) _ tabs1794 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14696448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1794
def bits1795 : ℕ := eval% primeBits 8192 14704640 sieveRows flagsBase
def tab1795 : ℕ := eval% bytePrefixes bits1795 0 1024
theorem raw1795 : primeBits 8192 14704640 sieveRows flagsBase=bits1795 := by decide +kernel
theorem tabs1795 : tab1795=bytePrefixes bits1795 0 1024 := by decide +kernel
def leaf1795 : CountRange 14704640 14712832 952838 953342 := by
  apply makeRange (bytes:=1024) (mask:=bits1795) (tab:=tab1795) _ tabs1795 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14704640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1795
def bits1796 : ℕ := eval% primeBits 8192 14712832 sieveRows flagsBase
def tab1796 : ℕ := eval% bytePrefixes bits1796 0 1024
theorem raw1796 : primeBits 8192 14712832 sieveRows flagsBase=bits1796 := by decide +kernel
theorem tabs1796 : tab1796=bytePrefixes bits1796 0 1024 := by decide +kernel
def leaf1796 : CountRange 14712832 14721024 953342 953855 := by
  apply makeRange (bytes:=1024) (mask:=bits1796) (tab:=tab1796) _ tabs1796 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14712832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1796
def bits1797 : ℕ := eval% primeBits 8192 14721024 sieveRows flagsBase
def tab1797 : ℕ := eval% bytePrefixes bits1797 0 1024
theorem raw1797 : primeBits 8192 14721024 sieveRows flagsBase=bits1797 := by decide +kernel
theorem tabs1797 : tab1797=bytePrefixes bits1797 0 1024 := by decide +kernel
def leaf1797 : CountRange 14721024 14729216 953855 954339 := by
  apply makeRange (bytes:=1024) (mask:=bits1797) (tab:=tab1797) _ tabs1797 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14721024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1797
def bits1798 : ℕ := eval% primeBits 8192 14729216 sieveRows flagsBase
def tab1798 : ℕ := eval% bytePrefixes bits1798 0 1024
theorem raw1798 : primeBits 8192 14729216 sieveRows flagsBase=bits1798 := by decide +kernel
theorem tabs1798 : tab1798=bytePrefixes bits1798 0 1024 := by decide +kernel
def leaf1798 : CountRange 14729216 14737408 954339 954844 := by
  apply makeRange (bytes:=1024) (mask:=bits1798) (tab:=tab1798) _ tabs1798 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14729216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1798
def bits1799 : ℕ := eval% primeBits 8192 14737408 sieveRows flagsBase
def tab1799 : ℕ := eval% bytePrefixes bits1799 0 1024
theorem raw1799 : primeBits 8192 14737408 sieveRows flagsBase=bits1799 := by decide +kernel
theorem tabs1799 : tab1799=bytePrefixes bits1799 0 1024 := by decide +kernel
def leaf1799 : CountRange 14737408 14745600 954844 955332 := by
  apply makeRange (bytes:=1024) (mask:=bits1799) (tab:=tab1799) _ tabs1799 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14737408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1799
def bits1800 : ℕ := eval% primeBits 8192 14745600 sieveRows flagsBase
def tab1800 : ℕ := eval% bytePrefixes bits1800 0 1024
theorem raw1800 : primeBits 8192 14745600 sieveRows flagsBase=bits1800 := by decide +kernel
theorem tabs1800 : tab1800=bytePrefixes bits1800 0 1024 := by decide +kernel
def leaf1800 : CountRange 14745600 14753792 955332 955834 := by
  apply makeRange (bytes:=1024) (mask:=bits1800) (tab:=tab1800) _ tabs1800 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14745600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1800
def bits1801 : ℕ := eval% primeBits 8192 14753792 sieveRows flagsBase
def tab1801 : ℕ := eval% bytePrefixes bits1801 0 1024
theorem raw1801 : primeBits 8192 14753792 sieveRows flagsBase=bits1801 := by decide +kernel
theorem tabs1801 : tab1801=bytePrefixes bits1801 0 1024 := by decide +kernel
def leaf1801 : CountRange 14753792 14761984 955834 956333 := by
  apply makeRange (bytes:=1024) (mask:=bits1801) (tab:=tab1801) _ tabs1801 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14753792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1801
def bits1802 : ℕ := eval% primeBits 8192 14761984 sieveRows flagsBase
def tab1802 : ℕ := eval% bytePrefixes bits1802 0 1024
theorem raw1802 : primeBits 8192 14761984 sieveRows flagsBase=bits1802 := by decide +kernel
theorem tabs1802 : tab1802=bytePrefixes bits1802 0 1024 := by decide +kernel
def leaf1802 : CountRange 14761984 14770176 956333 956841 := by
  apply makeRange (bytes:=1024) (mask:=bits1802) (tab:=tab1802) _ tabs1802 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14761984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1802
def bits1803 : ℕ := eval% primeBits 8192 14770176 sieveRows flagsBase
def tab1803 : ℕ := eval% bytePrefixes bits1803 0 1024
theorem raw1803 : primeBits 8192 14770176 sieveRows flagsBase=bits1803 := by decide +kernel
theorem tabs1803 : tab1803=bytePrefixes bits1803 0 1024 := by decide +kernel
def leaf1803 : CountRange 14770176 14778368 956841 957356 := by
  apply makeRange (bytes:=1024) (mask:=bits1803) (tab:=tab1803) _ tabs1803 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14770176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1803
def bits1804 : ℕ := eval% primeBits 8192 14778368 sieveRows flagsBase
def tab1804 : ℕ := eval% bytePrefixes bits1804 0 1024
theorem raw1804 : primeBits 8192 14778368 sieveRows flagsBase=bits1804 := by decide +kernel
theorem tabs1804 : tab1804=bytePrefixes bits1804 0 1024 := by decide +kernel
def leaf1804 : CountRange 14778368 14786560 957356 957836 := by
  apply makeRange (bytes:=1024) (mask:=bits1804) (tab:=tab1804) _ tabs1804 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14778368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1804
def bits1805 : ℕ := eval% primeBits 8192 14786560 sieveRows flagsBase
def tab1805 : ℕ := eval% bytePrefixes bits1805 0 1024
theorem raw1805 : primeBits 8192 14786560 sieveRows flagsBase=bits1805 := by decide +kernel
theorem tabs1805 : tab1805=bytePrefixes bits1805 0 1024 := by decide +kernel
def leaf1805 : CountRange 14786560 14794752 957836 958332 := by
  apply makeRange (bytes:=1024) (mask:=bits1805) (tab:=tab1805) _ tabs1805 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14786560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1805
def bits1806 : ℕ := eval% primeBits 8192 14794752 sieveRows flagsBase
def tab1806 : ℕ := eval% bytePrefixes bits1806 0 1024
theorem raw1806 : primeBits 8192 14794752 sieveRows flagsBase=bits1806 := by decide +kernel
theorem tabs1806 : tab1806=bytePrefixes bits1806 0 1024 := by decide +kernel
def leaf1806 : CountRange 14794752 14802944 958332 958830 := by
  apply makeRange (bytes:=1024) (mask:=bits1806) (tab:=tab1806) _ tabs1806 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14794752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1806
def bits1807 : ℕ := eval% primeBits 8192 14802944 sieveRows flagsBase
def tab1807 : ℕ := eval% bytePrefixes bits1807 0 1024
theorem raw1807 : primeBits 8192 14802944 sieveRows flagsBase=bits1807 := by decide +kernel
theorem tabs1807 : tab1807=bytePrefixes bits1807 0 1024 := by decide +kernel
def leaf1807 : CountRange 14802944 14811136 958830 959333 := by
  apply makeRange (bytes:=1024) (mask:=bits1807) (tab:=tab1807) _ tabs1807 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14802944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1807
def bits1808 : ℕ := eval% primeBits 8192 14811136 sieveRows flagsBase
def tab1808 : ℕ := eval% bytePrefixes bits1808 0 1024
theorem raw1808 : primeBits 8192 14811136 sieveRows flagsBase=bits1808 := by decide +kernel
theorem tabs1808 : tab1808=bytePrefixes bits1808 0 1024 := by decide +kernel
def leaf1808 : CountRange 14811136 14819328 959333 959825 := by
  apply makeRange (bytes:=1024) (mask:=bits1808) (tab:=tab1808) _ tabs1808 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14811136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1808
def bits1809 : ℕ := eval% primeBits 8192 14819328 sieveRows flagsBase
def tab1809 : ℕ := eval% bytePrefixes bits1809 0 1024
theorem raw1809 : primeBits 8192 14819328 sieveRows flagsBase=bits1809 := by decide +kernel
theorem tabs1809 : tab1809=bytePrefixes bits1809 0 1024 := by decide +kernel
def leaf1809 : CountRange 14819328 14827520 959825 960315 := by
  apply makeRange (bytes:=1024) (mask:=bits1809) (tab:=tab1809) _ tabs1809 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14819328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1809
def bits1810 : ℕ := eval% primeBits 8192 14827520 sieveRows flagsBase
def tab1810 : ℕ := eval% bytePrefixes bits1810 0 1024
theorem raw1810 : primeBits 8192 14827520 sieveRows flagsBase=bits1810 := by decide +kernel
theorem tabs1810 : tab1810=bytePrefixes bits1810 0 1024 := by decide +kernel
def leaf1810 : CountRange 14827520 14835712 960315 960816 := by
  apply makeRange (bytes:=1024) (mask:=bits1810) (tab:=tab1810) _ tabs1810 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14827520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1810
def bits1811 : ℕ := eval% primeBits 8192 14835712 sieveRows flagsBase
def tab1811 : ℕ := eval% bytePrefixes bits1811 0 1024
theorem raw1811 : primeBits 8192 14835712 sieveRows flagsBase=bits1811 := by decide +kernel
theorem tabs1811 : tab1811=bytePrefixes bits1811 0 1024 := by decide +kernel
def leaf1811 : CountRange 14835712 14843904 960816 961333 := by
  apply makeRange (bytes:=1024) (mask:=bits1811) (tab:=tab1811) _ tabs1811 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14835712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1811
def bits1812 : ℕ := eval% primeBits 8192 14843904 sieveRows flagsBase
def tab1812 : ℕ := eval% bytePrefixes bits1812 0 1024
theorem raw1812 : primeBits 8192 14843904 sieveRows flagsBase=bits1812 := by decide +kernel
theorem tabs1812 : tab1812=bytePrefixes bits1812 0 1024 := by decide +kernel
def leaf1812 : CountRange 14843904 14852096 961333 961812 := by
  apply makeRange (bytes:=1024) (mask:=bits1812) (tab:=tab1812) _ tabs1812 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14843904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1812
def bits1813 : ℕ := eval% primeBits 8192 14852096 sieveRows flagsBase
def tab1813 : ℕ := eval% bytePrefixes bits1813 0 1024
theorem raw1813 : primeBits 8192 14852096 sieveRows flagsBase=bits1813 := by decide +kernel
theorem tabs1813 : tab1813=bytePrefixes bits1813 0 1024 := by decide +kernel
def leaf1813 : CountRange 14852096 14860288 961812 962307 := by
  apply makeRange (bytes:=1024) (mask:=bits1813) (tab:=tab1813) _ tabs1813 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14852096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1813
def bits1814 : ℕ := eval% primeBits 8192 14860288 sieveRows flagsBase
def tab1814 : ℕ := eval% bytePrefixes bits1814 0 1024
theorem raw1814 : primeBits 8192 14860288 sieveRows flagsBase=bits1814 := by decide +kernel
theorem tabs1814 : tab1814=bytePrefixes bits1814 0 1024 := by decide +kernel
def leaf1814 : CountRange 14860288 14868480 962307 962799 := by
  apply makeRange (bytes:=1024) (mask:=bits1814) (tab:=tab1814) _ tabs1814 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14860288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1814
def bits1815 : ℕ := eval% primeBits 8192 14868480 sieveRows flagsBase
def tab1815 : ℕ := eval% bytePrefixes bits1815 0 1024
theorem raw1815 : primeBits 8192 14868480 sieveRows flagsBase=bits1815 := by decide +kernel
theorem tabs1815 : tab1815=bytePrefixes bits1815 0 1024 := by decide +kernel
def leaf1815 : CountRange 14868480 14876672 962799 963301 := by
  apply makeRange (bytes:=1024) (mask:=bits1815) (tab:=tab1815) _ tabs1815 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14868480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1815
def bits1816 : ℕ := eval% primeBits 8192 14876672 sieveRows flagsBase
def tab1816 : ℕ := eval% bytePrefixes bits1816 0 1024
theorem raw1816 : primeBits 8192 14876672 sieveRows flagsBase=bits1816 := by decide +kernel
theorem tabs1816 : tab1816=bytePrefixes bits1816 0 1024 := by decide +kernel
def leaf1816 : CountRange 14876672 14884864 963301 963768 := by
  apply makeRange (bytes:=1024) (mask:=bits1816) (tab:=tab1816) _ tabs1816 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14876672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1816
def bits1817 : ℕ := eval% primeBits 8192 14884864 sieveRows flagsBase
def tab1817 : ℕ := eval% bytePrefixes bits1817 0 1024
theorem raw1817 : primeBits 8192 14884864 sieveRows flagsBase=bits1817 := by decide +kernel
theorem tabs1817 : tab1817=bytePrefixes bits1817 0 1024 := by decide +kernel
def leaf1817 : CountRange 14884864 14893056 963768 964274 := by
  apply makeRange (bytes:=1024) (mask:=bits1817) (tab:=tab1817) _ tabs1817 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14884864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1817
def bits1818 : ℕ := eval% primeBits 8192 14893056 sieveRows flagsBase
def tab1818 : ℕ := eval% bytePrefixes bits1818 0 1024
theorem raw1818 : primeBits 8192 14893056 sieveRows flagsBase=bits1818 := by decide +kernel
theorem tabs1818 : tab1818=bytePrefixes bits1818 0 1024 := by decide +kernel
def leaf1818 : CountRange 14893056 14901248 964274 964763 := by
  apply makeRange (bytes:=1024) (mask:=bits1818) (tab:=tab1818) _ tabs1818 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14893056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1818
def bits1819 : ℕ := eval% primeBits 8192 14901248 sieveRows flagsBase
def tab1819 : ℕ := eval% bytePrefixes bits1819 0 1024
theorem raw1819 : primeBits 8192 14901248 sieveRows flagsBase=bits1819 := by decide +kernel
theorem tabs1819 : tab1819=bytePrefixes bits1819 0 1024 := by decide +kernel
def leaf1819 : CountRange 14901248 14909440 964763 965250 := by
  apply makeRange (bytes:=1024) (mask:=bits1819) (tab:=tab1819) _ tabs1819 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14901248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1819
def bits1820 : ℕ := eval% primeBits 8192 14909440 sieveRows flagsBase
def tab1820 : ℕ := eval% bytePrefixes bits1820 0 1024
theorem raw1820 : primeBits 8192 14909440 sieveRows flagsBase=bits1820 := by decide +kernel
theorem tabs1820 : tab1820=bytePrefixes bits1820 0 1024 := by decide +kernel
def leaf1820 : CountRange 14909440 14917632 965250 965741 := by
  apply makeRange (bytes:=1024) (mask:=bits1820) (tab:=tab1820) _ tabs1820 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14909440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1820
def bits1821 : ℕ := eval% primeBits 8192 14917632 sieveRows flagsBase
def tab1821 : ℕ := eval% bytePrefixes bits1821 0 1024
theorem raw1821 : primeBits 8192 14917632 sieveRows flagsBase=bits1821 := by decide +kernel
theorem tabs1821 : tab1821=bytePrefixes bits1821 0 1024 := by decide +kernel
def leaf1821 : CountRange 14917632 14925824 965741 966233 := by
  apply makeRange (bytes:=1024) (mask:=bits1821) (tab:=tab1821) _ tabs1821 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14917632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1821
def bits1822 : ℕ := eval% primeBits 8192 14925824 sieveRows flagsBase
def tab1822 : ℕ := eval% bytePrefixes bits1822 0 1024
theorem raw1822 : primeBits 8192 14925824 sieveRows flagsBase=bits1822 := by decide +kernel
theorem tabs1822 : tab1822=bytePrefixes bits1822 0 1024 := by decide +kernel
def leaf1822 : CountRange 14925824 14934016 966233 966731 := by
  apply makeRange (bytes:=1024) (mask:=bits1822) (tab:=tab1822) _ tabs1822 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14925824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1822
def bits1823 : ℕ := eval% primeBits 8192 14934016 sieveRows flagsBase
def tab1823 : ℕ := eval% bytePrefixes bits1823 0 1024
theorem raw1823 : primeBits 8192 14934016 sieveRows flagsBase=bits1823 := by decide +kernel
theorem tabs1823 : tab1823=bytePrefixes bits1823 0 1024 := by decide +kernel
def leaf1823 : CountRange 14934016 14942208 966731 967230 := by
  apply makeRange (bytes:=1024) (mask:=bits1823) (tab:=tab1823) _ tabs1823 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14934016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1823
def group56 : CountRange 14680064 14942208 951351 967230 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1792 leaf1793) (joinRange leaf1794 leaf1795)) (joinRange (joinRange leaf1796 leaf1797) (joinRange leaf1798 leaf1799))) (joinRange (joinRange (joinRange leaf1800 leaf1801) (joinRange leaf1802 leaf1803)) (joinRange (joinRange leaf1804 leaf1805) (joinRange leaf1806 leaf1807)))) (joinRange (joinRange (joinRange (joinRange leaf1808 leaf1809) (joinRange leaf1810 leaf1811)) (joinRange (joinRange leaf1812 leaf1813) (joinRange leaf1814 leaf1815))) (joinRange (joinRange (joinRange leaf1816 leaf1817) (joinRange leaf1818 leaf1819)) (joinRange (joinRange leaf1820 leaf1821) (joinRange leaf1822 leaf1823)))))
end FiroozCount.R11
