import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1824 : ℕ := eval% primeBits 8192 14942208 sieveRows flagsBase
def tab1824 : ℕ := eval% bytePrefixes bits1824 0 1024
theorem raw1824 : primeBits 8192 14942208 sieveRows flagsBase=bits1824 := by decide +kernel
theorem tabs1824 : tab1824=bytePrefixes bits1824 0 1024 := by decide +kernel
def leaf1824 : CountRange 14942208 14950400 967230 967750 := by
  apply makeRange (bytes:=1024) (mask:=bits1824) (tab:=tab1824) _ tabs1824 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14942208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1824
def bits1825 : ℕ := eval% primeBits 8192 14950400 sieveRows flagsBase
def tab1825 : ℕ := eval% bytePrefixes bits1825 0 1024
theorem raw1825 : primeBits 8192 14950400 sieveRows flagsBase=bits1825 := by decide +kernel
theorem tabs1825 : tab1825=bytePrefixes bits1825 0 1024 := by decide +kernel
def leaf1825 : CountRange 14950400 14958592 967750 968238 := by
  apply makeRange (bytes:=1024) (mask:=bits1825) (tab:=tab1825) _ tabs1825 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14950400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1825
def bits1826 : ℕ := eval% primeBits 8192 14958592 sieveRows flagsBase
def tab1826 : ℕ := eval% bytePrefixes bits1826 0 1024
theorem raw1826 : primeBits 8192 14958592 sieveRows flagsBase=bits1826 := by decide +kernel
theorem tabs1826 : tab1826=bytePrefixes bits1826 0 1024 := by decide +kernel
def leaf1826 : CountRange 14958592 14966784 968238 968702 := by
  apply makeRange (bytes:=1024) (mask:=bits1826) (tab:=tab1826) _ tabs1826 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14958592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1826
def bits1827 : ℕ := eval% primeBits 8192 14966784 sieveRows flagsBase
def tab1827 : ℕ := eval% bytePrefixes bits1827 0 1024
theorem raw1827 : primeBits 8192 14966784 sieveRows flagsBase=bits1827 := by decide +kernel
theorem tabs1827 : tab1827=bytePrefixes bits1827 0 1024 := by decide +kernel
def leaf1827 : CountRange 14966784 14974976 968702 969196 := by
  apply makeRange (bytes:=1024) (mask:=bits1827) (tab:=tab1827) _ tabs1827 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14966784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1827
def bits1828 : ℕ := eval% primeBits 8192 14974976 sieveRows flagsBase
def tab1828 : ℕ := eval% bytePrefixes bits1828 0 1024
theorem raw1828 : primeBits 8192 14974976 sieveRows flagsBase=bits1828 := by decide +kernel
theorem tabs1828 : tab1828=bytePrefixes bits1828 0 1024 := by decide +kernel
def leaf1828 : CountRange 14974976 14983168 969196 969679 := by
  apply makeRange (bytes:=1024) (mask:=bits1828) (tab:=tab1828) _ tabs1828 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14974976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1828
def bits1829 : ℕ := eval% primeBits 8192 14983168 sieveRows flagsBase
def tab1829 : ℕ := eval% bytePrefixes bits1829 0 1024
theorem raw1829 : primeBits 8192 14983168 sieveRows flagsBase=bits1829 := by decide +kernel
theorem tabs1829 : tab1829=bytePrefixes bits1829 0 1024 := by decide +kernel
def leaf1829 : CountRange 14983168 14991360 969679 970175 := by
  apply makeRange (bytes:=1024) (mask:=bits1829) (tab:=tab1829) _ tabs1829 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14983168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1829
def bits1830 : ℕ := eval% primeBits 8192 14991360 sieveRows flagsBase
def tab1830 : ℕ := eval% bytePrefixes bits1830 0 1024
theorem raw1830 : primeBits 8192 14991360 sieveRows flagsBase=bits1830 := by decide +kernel
theorem tabs1830 : tab1830=bytePrefixes bits1830 0 1024 := by decide +kernel
def leaf1830 : CountRange 14991360 14999552 970175 970678 := by
  apply makeRange (bytes:=1024) (mask:=bits1830) (tab:=tab1830) _ tabs1830 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14991360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1830
def bits1831 : ℕ := eval% primeBits 8192 14999552 sieveRows flagsBase
def tab1831 : ℕ := eval% bytePrefixes bits1831 0 1024
theorem raw1831 : primeBits 8192 14999552 sieveRows flagsBase=bits1831 := by decide +kernel
theorem tabs1831 : tab1831=bytePrefixes bits1831 0 1024 := by decide +kernel
def leaf1831 : CountRange 14999552 15007744 970678 971173 := by
  apply makeRange (bytes:=1024) (mask:=bits1831) (tab:=tab1831) _ tabs1831 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=14999552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1831
def bits1832 : ℕ := eval% primeBits 8192 15007744 sieveRows flagsBase
def tab1832 : ℕ := eval% bytePrefixes bits1832 0 1024
theorem raw1832 : primeBits 8192 15007744 sieveRows flagsBase=bits1832 := by decide +kernel
theorem tabs1832 : tab1832=bytePrefixes bits1832 0 1024 := by decide +kernel
def leaf1832 : CountRange 15007744 15015936 971173 971654 := by
  apply makeRange (bytes:=1024) (mask:=bits1832) (tab:=tab1832) _ tabs1832 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15007744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1832
def bits1833 : ℕ := eval% primeBits 8192 15015936 sieveRows flagsBase
def tab1833 : ℕ := eval% bytePrefixes bits1833 0 1024
theorem raw1833 : primeBits 8192 15015936 sieveRows flagsBase=bits1833 := by decide +kernel
theorem tabs1833 : tab1833=bytePrefixes bits1833 0 1024 := by decide +kernel
def leaf1833 : CountRange 15015936 15024128 971654 972164 := by
  apply makeRange (bytes:=1024) (mask:=bits1833) (tab:=tab1833) _ tabs1833 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15015936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1833
def bits1834 : ℕ := eval% primeBits 8192 15024128 sieveRows flagsBase
def tab1834 : ℕ := eval% bytePrefixes bits1834 0 1024
theorem raw1834 : primeBits 8192 15024128 sieveRows flagsBase=bits1834 := by decide +kernel
theorem tabs1834 : tab1834=bytePrefixes bits1834 0 1024 := by decide +kernel
def leaf1834 : CountRange 15024128 15032320 972164 972666 := by
  apply makeRange (bytes:=1024) (mask:=bits1834) (tab:=tab1834) _ tabs1834 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15024128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1834
def bits1835 : ℕ := eval% primeBits 8192 15032320 sieveRows flagsBase
def tab1835 : ℕ := eval% bytePrefixes bits1835 0 1024
theorem raw1835 : primeBits 8192 15032320 sieveRows flagsBase=bits1835 := by decide +kernel
theorem tabs1835 : tab1835=bytePrefixes bits1835 0 1024 := by decide +kernel
def leaf1835 : CountRange 15032320 15040512 972666 973168 := by
  apply makeRange (bytes:=1024) (mask:=bits1835) (tab:=tab1835) _ tabs1835 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15032320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1835
def bits1836 : ℕ := eval% primeBits 8192 15040512 sieveRows flagsBase
def tab1836 : ℕ := eval% bytePrefixes bits1836 0 1024
theorem raw1836 : primeBits 8192 15040512 sieveRows flagsBase=bits1836 := by decide +kernel
theorem tabs1836 : tab1836=bytePrefixes bits1836 0 1024 := by decide +kernel
def leaf1836 : CountRange 15040512 15048704 973168 973659 := by
  apply makeRange (bytes:=1024) (mask:=bits1836) (tab:=tab1836) _ tabs1836 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15040512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1836
def bits1837 : ℕ := eval% primeBits 8192 15048704 sieveRows flagsBase
def tab1837 : ℕ := eval% bytePrefixes bits1837 0 1024
theorem raw1837 : primeBits 8192 15048704 sieveRows flagsBase=bits1837 := by decide +kernel
theorem tabs1837 : tab1837=bytePrefixes bits1837 0 1024 := by decide +kernel
def leaf1837 : CountRange 15048704 15056896 973659 974159 := by
  apply makeRange (bytes:=1024) (mask:=bits1837) (tab:=tab1837) _ tabs1837 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15048704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1837
def bits1838 : ℕ := eval% primeBits 8192 15056896 sieveRows flagsBase
def tab1838 : ℕ := eval% bytePrefixes bits1838 0 1024
theorem raw1838 : primeBits 8192 15056896 sieveRows flagsBase=bits1838 := by decide +kernel
theorem tabs1838 : tab1838=bytePrefixes bits1838 0 1024 := by decide +kernel
def leaf1838 : CountRange 15056896 15065088 974159 974648 := by
  apply makeRange (bytes:=1024) (mask:=bits1838) (tab:=tab1838) _ tabs1838 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15056896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1838
def bits1839 : ℕ := eval% primeBits 8192 15065088 sieveRows flagsBase
def tab1839 : ℕ := eval% bytePrefixes bits1839 0 1024
theorem raw1839 : primeBits 8192 15065088 sieveRows flagsBase=bits1839 := by decide +kernel
theorem tabs1839 : tab1839=bytePrefixes bits1839 0 1024 := by decide +kernel
def leaf1839 : CountRange 15065088 15073280 974648 975129 := by
  apply makeRange (bytes:=1024) (mask:=bits1839) (tab:=tab1839) _ tabs1839 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15065088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1839
def bits1840 : ℕ := eval% primeBits 8192 15073280 sieveRows flagsBase
def tab1840 : ℕ := eval% bytePrefixes bits1840 0 1024
theorem raw1840 : primeBits 8192 15073280 sieveRows flagsBase=bits1840 := by decide +kernel
theorem tabs1840 : tab1840=bytePrefixes bits1840 0 1024 := by decide +kernel
def leaf1840 : CountRange 15073280 15081472 975129 975621 := by
  apply makeRange (bytes:=1024) (mask:=bits1840) (tab:=tab1840) _ tabs1840 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15073280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1840
def bits1841 : ℕ := eval% primeBits 8192 15081472 sieveRows flagsBase
def tab1841 : ℕ := eval% bytePrefixes bits1841 0 1024
theorem raw1841 : primeBits 8192 15081472 sieveRows flagsBase=bits1841 := by decide +kernel
theorem tabs1841 : tab1841=bytePrefixes bits1841 0 1024 := by decide +kernel
def leaf1841 : CountRange 15081472 15089664 975621 976131 := by
  apply makeRange (bytes:=1024) (mask:=bits1841) (tab:=tab1841) _ tabs1841 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15081472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1841
def bits1842 : ℕ := eval% primeBits 8192 15089664 sieveRows flagsBase
def tab1842 : ℕ := eval% bytePrefixes bits1842 0 1024
theorem raw1842 : primeBits 8192 15089664 sieveRows flagsBase=bits1842 := by decide +kernel
theorem tabs1842 : tab1842=bytePrefixes bits1842 0 1024 := by decide +kernel
def leaf1842 : CountRange 15089664 15097856 976131 976622 := by
  apply makeRange (bytes:=1024) (mask:=bits1842) (tab:=tab1842) _ tabs1842 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15089664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1842
def bits1843 : ℕ := eval% primeBits 8192 15097856 sieveRows flagsBase
def tab1843 : ℕ := eval% bytePrefixes bits1843 0 1024
theorem raw1843 : primeBits 8192 15097856 sieveRows flagsBase=bits1843 := by decide +kernel
theorem tabs1843 : tab1843=bytePrefixes bits1843 0 1024 := by decide +kernel
def leaf1843 : CountRange 15097856 15106048 976622 977117 := by
  apply makeRange (bytes:=1024) (mask:=bits1843) (tab:=tab1843) _ tabs1843 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15097856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1843
def bits1844 : ℕ := eval% primeBits 8192 15106048 sieveRows flagsBase
def tab1844 : ℕ := eval% bytePrefixes bits1844 0 1024
theorem raw1844 : primeBits 8192 15106048 sieveRows flagsBase=bits1844 := by decide +kernel
theorem tabs1844 : tab1844=bytePrefixes bits1844 0 1024 := by decide +kernel
def leaf1844 : CountRange 15106048 15114240 977117 977611 := by
  apply makeRange (bytes:=1024) (mask:=bits1844) (tab:=tab1844) _ tabs1844 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15106048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1844
def bits1845 : ℕ := eval% primeBits 8192 15114240 sieveRows flagsBase
def tab1845 : ℕ := eval% bytePrefixes bits1845 0 1024
theorem raw1845 : primeBits 8192 15114240 sieveRows flagsBase=bits1845 := by decide +kernel
theorem tabs1845 : tab1845=bytePrefixes bits1845 0 1024 := by decide +kernel
def leaf1845 : CountRange 15114240 15122432 977611 978099 := by
  apply makeRange (bytes:=1024) (mask:=bits1845) (tab:=tab1845) _ tabs1845 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15114240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1845
def bits1846 : ℕ := eval% primeBits 8192 15122432 sieveRows flagsBase
def tab1846 : ℕ := eval% bytePrefixes bits1846 0 1024
theorem raw1846 : primeBits 8192 15122432 sieveRows flagsBase=bits1846 := by decide +kernel
theorem tabs1846 : tab1846=bytePrefixes bits1846 0 1024 := by decide +kernel
def leaf1846 : CountRange 15122432 15130624 978099 978595 := by
  apply makeRange (bytes:=1024) (mask:=bits1846) (tab:=tab1846) _ tabs1846 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15122432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1846
def bits1847 : ℕ := eval% primeBits 8192 15130624 sieveRows flagsBase
def tab1847 : ℕ := eval% bytePrefixes bits1847 0 1024
theorem raw1847 : primeBits 8192 15130624 sieveRows flagsBase=bits1847 := by decide +kernel
theorem tabs1847 : tab1847=bytePrefixes bits1847 0 1024 := by decide +kernel
def leaf1847 : CountRange 15130624 15138816 978595 979097 := by
  apply makeRange (bytes:=1024) (mask:=bits1847) (tab:=tab1847) _ tabs1847 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15130624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1847
def bits1848 : ℕ := eval% primeBits 8192 15138816 sieveRows flagsBase
def tab1848 : ℕ := eval% bytePrefixes bits1848 0 1024
theorem raw1848 : primeBits 8192 15138816 sieveRows flagsBase=bits1848 := by decide +kernel
theorem tabs1848 : tab1848=bytePrefixes bits1848 0 1024 := by decide +kernel
def leaf1848 : CountRange 15138816 15147008 979097 979585 := by
  apply makeRange (bytes:=1024) (mask:=bits1848) (tab:=tab1848) _ tabs1848 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15138816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1848
def bits1849 : ℕ := eval% primeBits 8192 15147008 sieveRows flagsBase
def tab1849 : ℕ := eval% bytePrefixes bits1849 0 1024
theorem raw1849 : primeBits 8192 15147008 sieveRows flagsBase=bits1849 := by decide +kernel
theorem tabs1849 : tab1849=bytePrefixes bits1849 0 1024 := by decide +kernel
def leaf1849 : CountRange 15147008 15155200 979585 980074 := by
  apply makeRange (bytes:=1024) (mask:=bits1849) (tab:=tab1849) _ tabs1849 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15147008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1849
def bits1850 : ℕ := eval% primeBits 8192 15155200 sieveRows flagsBase
def tab1850 : ℕ := eval% bytePrefixes bits1850 0 1024
theorem raw1850 : primeBits 8192 15155200 sieveRows flagsBase=bits1850 := by decide +kernel
theorem tabs1850 : tab1850=bytePrefixes bits1850 0 1024 := by decide +kernel
def leaf1850 : CountRange 15155200 15163392 980074 980580 := by
  apply makeRange (bytes:=1024) (mask:=bits1850) (tab:=tab1850) _ tabs1850 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15155200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1850
def bits1851 : ℕ := eval% primeBits 8192 15163392 sieveRows flagsBase
def tab1851 : ℕ := eval% bytePrefixes bits1851 0 1024
theorem raw1851 : primeBits 8192 15163392 sieveRows flagsBase=bits1851 := by decide +kernel
theorem tabs1851 : tab1851=bytePrefixes bits1851 0 1024 := by decide +kernel
def leaf1851 : CountRange 15163392 15171584 980580 981100 := by
  apply makeRange (bytes:=1024) (mask:=bits1851) (tab:=tab1851) _ tabs1851 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15163392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1851
def bits1852 : ℕ := eval% primeBits 8192 15171584 sieveRows flagsBase
def tab1852 : ℕ := eval% bytePrefixes bits1852 0 1024
theorem raw1852 : primeBits 8192 15171584 sieveRows flagsBase=bits1852 := by decide +kernel
theorem tabs1852 : tab1852=bytePrefixes bits1852 0 1024 := by decide +kernel
def leaf1852 : CountRange 15171584 15179776 981100 981583 := by
  apply makeRange (bytes:=1024) (mask:=bits1852) (tab:=tab1852) _ tabs1852 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15171584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1852
def bits1853 : ℕ := eval% primeBits 8192 15179776 sieveRows flagsBase
def tab1853 : ℕ := eval% bytePrefixes bits1853 0 1024
theorem raw1853 : primeBits 8192 15179776 sieveRows flagsBase=bits1853 := by decide +kernel
theorem tabs1853 : tab1853=bytePrefixes bits1853 0 1024 := by decide +kernel
def leaf1853 : CountRange 15179776 15187968 981583 982056 := by
  apply makeRange (bytes:=1024) (mask:=bits1853) (tab:=tab1853) _ tabs1853 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15179776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1853
def bits1854 : ℕ := eval% primeBits 8192 15187968 sieveRows flagsBase
def tab1854 : ℕ := eval% bytePrefixes bits1854 0 1024
theorem raw1854 : primeBits 8192 15187968 sieveRows flagsBase=bits1854 := by decide +kernel
theorem tabs1854 : tab1854=bytePrefixes bits1854 0 1024 := by decide +kernel
def leaf1854 : CountRange 15187968 15196160 982056 982546 := by
  apply makeRange (bytes:=1024) (mask:=bits1854) (tab:=tab1854) _ tabs1854 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15187968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1854
def bits1855 : ℕ := eval% primeBits 8192 15196160 sieveRows flagsBase
def tab1855 : ℕ := eval% bytePrefixes bits1855 0 1024
theorem raw1855 : primeBits 8192 15196160 sieveRows flagsBase=bits1855 := by decide +kernel
theorem tabs1855 : tab1855=bytePrefixes bits1855 0 1024 := by decide +kernel
def leaf1855 : CountRange 15196160 15204352 982546 983029 := by
  apply makeRange (bytes:=1024) (mask:=bits1855) (tab:=tab1855) _ tabs1855 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15196160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1855
def group57 : CountRange 14942208 15204352 967230 983029 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1824 leaf1825) (joinRange leaf1826 leaf1827)) (joinRange (joinRange leaf1828 leaf1829) (joinRange leaf1830 leaf1831))) (joinRange (joinRange (joinRange leaf1832 leaf1833) (joinRange leaf1834 leaf1835)) (joinRange (joinRange leaf1836 leaf1837) (joinRange leaf1838 leaf1839)))) (joinRange (joinRange (joinRange (joinRange leaf1840 leaf1841) (joinRange leaf1842 leaf1843)) (joinRange (joinRange leaf1844 leaf1845) (joinRange leaf1846 leaf1847))) (joinRange (joinRange (joinRange leaf1848 leaf1849) (joinRange leaf1850 leaf1851)) (joinRange (joinRange leaf1852 leaf1853) (joinRange leaf1854 leaf1855)))))
end FiroozCount.R11
