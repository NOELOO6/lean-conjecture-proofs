import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1856 : ℕ := eval% primeBits 8192 15204352 sieveRows flagsBase
def tab1856 : ℕ := eval% bytePrefixes bits1856 0 1024
theorem raw1856 : primeBits 8192 15204352 sieveRows flagsBase=bits1856 := by decide +kernel
theorem tabs1856 : tab1856=bytePrefixes bits1856 0 1024 := by decide +kernel
def leaf1856 : CountRange 15204352 15212544 983029 983517 := by
  apply makeRange (bytes:=1024) (mask:=bits1856) (tab:=tab1856) _ tabs1856 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15204352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1856
def bits1857 : ℕ := eval% primeBits 8192 15212544 sieveRows flagsBase
def tab1857 : ℕ := eval% bytePrefixes bits1857 0 1024
theorem raw1857 : primeBits 8192 15212544 sieveRows flagsBase=bits1857 := by decide +kernel
theorem tabs1857 : tab1857=bytePrefixes bits1857 0 1024 := by decide +kernel
def leaf1857 : CountRange 15212544 15220736 983517 984023 := by
  apply makeRange (bytes:=1024) (mask:=bits1857) (tab:=tab1857) _ tabs1857 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15212544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1857
def bits1858 : ℕ := eval% primeBits 8192 15220736 sieveRows flagsBase
def tab1858 : ℕ := eval% bytePrefixes bits1858 0 1024
theorem raw1858 : primeBits 8192 15220736 sieveRows flagsBase=bits1858 := by decide +kernel
theorem tabs1858 : tab1858=bytePrefixes bits1858 0 1024 := by decide +kernel
def leaf1858 : CountRange 15220736 15228928 984023 984509 := by
  apply makeRange (bytes:=1024) (mask:=bits1858) (tab:=tab1858) _ tabs1858 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15220736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1858
def bits1859 : ℕ := eval% primeBits 8192 15228928 sieveRows flagsBase
def tab1859 : ℕ := eval% bytePrefixes bits1859 0 1024
theorem raw1859 : primeBits 8192 15228928 sieveRows flagsBase=bits1859 := by decide +kernel
theorem tabs1859 : tab1859=bytePrefixes bits1859 0 1024 := by decide +kernel
def leaf1859 : CountRange 15228928 15237120 984509 985022 := by
  apply makeRange (bytes:=1024) (mask:=bits1859) (tab:=tab1859) _ tabs1859 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15228928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1859
def bits1860 : ℕ := eval% primeBits 8192 15237120 sieveRows flagsBase
def tab1860 : ℕ := eval% bytePrefixes bits1860 0 1024
theorem raw1860 : primeBits 8192 15237120 sieveRows flagsBase=bits1860 := by decide +kernel
theorem tabs1860 : tab1860=bytePrefixes bits1860 0 1024 := by decide +kernel
def leaf1860 : CountRange 15237120 15245312 985022 985530 := by
  apply makeRange (bytes:=1024) (mask:=bits1860) (tab:=tab1860) _ tabs1860 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15237120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1860
def bits1861 : ℕ := eval% primeBits 8192 15245312 sieveRows flagsBase
def tab1861 : ℕ := eval% bytePrefixes bits1861 0 1024
theorem raw1861 : primeBits 8192 15245312 sieveRows flagsBase=bits1861 := by decide +kernel
theorem tabs1861 : tab1861=bytePrefixes bits1861 0 1024 := by decide +kernel
def leaf1861 : CountRange 15245312 15253504 985530 986024 := by
  apply makeRange (bytes:=1024) (mask:=bits1861) (tab:=tab1861) _ tabs1861 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15245312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1861
def bits1862 : ℕ := eval% primeBits 8192 15253504 sieveRows flagsBase
def tab1862 : ℕ := eval% bytePrefixes bits1862 0 1024
theorem raw1862 : primeBits 8192 15253504 sieveRows flagsBase=bits1862 := by decide +kernel
theorem tabs1862 : tab1862=bytePrefixes bits1862 0 1024 := by decide +kernel
def leaf1862 : CountRange 15253504 15261696 986024 986516 := by
  apply makeRange (bytes:=1024) (mask:=bits1862) (tab:=tab1862) _ tabs1862 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15253504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1862
def bits1863 : ℕ := eval% primeBits 8192 15261696 sieveRows flagsBase
def tab1863 : ℕ := eval% bytePrefixes bits1863 0 1024
theorem raw1863 : primeBits 8192 15261696 sieveRows flagsBase=bits1863 := by decide +kernel
theorem tabs1863 : tab1863=bytePrefixes bits1863 0 1024 := by decide +kernel
def leaf1863 : CountRange 15261696 15269888 986516 987026 := by
  apply makeRange (bytes:=1024) (mask:=bits1863) (tab:=tab1863) _ tabs1863 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15261696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1863
def bits1864 : ℕ := eval% primeBits 8192 15269888 sieveRows flagsBase
def tab1864 : ℕ := eval% bytePrefixes bits1864 0 1024
theorem raw1864 : primeBits 8192 15269888 sieveRows flagsBase=bits1864 := by decide +kernel
theorem tabs1864 : tab1864=bytePrefixes bits1864 0 1024 := by decide +kernel
def leaf1864 : CountRange 15269888 15278080 987026 987527 := by
  apply makeRange (bytes:=1024) (mask:=bits1864) (tab:=tab1864) _ tabs1864 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15269888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1864
def bits1865 : ℕ := eval% primeBits 8192 15278080 sieveRows flagsBase
def tab1865 : ℕ := eval% bytePrefixes bits1865 0 1024
theorem raw1865 : primeBits 8192 15278080 sieveRows flagsBase=bits1865 := by decide +kernel
theorem tabs1865 : tab1865=bytePrefixes bits1865 0 1024 := by decide +kernel
def leaf1865 : CountRange 15278080 15286272 987527 988021 := by
  apply makeRange (bytes:=1024) (mask:=bits1865) (tab:=tab1865) _ tabs1865 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15278080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1865
def bits1866 : ℕ := eval% primeBits 8192 15286272 sieveRows flagsBase
def tab1866 : ℕ := eval% bytePrefixes bits1866 0 1024
theorem raw1866 : primeBits 8192 15286272 sieveRows flagsBase=bits1866 := by decide +kernel
theorem tabs1866 : tab1866=bytePrefixes bits1866 0 1024 := by decide +kernel
def leaf1866 : CountRange 15286272 15294464 988021 988522 := by
  apply makeRange (bytes:=1024) (mask:=bits1866) (tab:=tab1866) _ tabs1866 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15286272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1866
def bits1867 : ℕ := eval% primeBits 8192 15294464 sieveRows flagsBase
def tab1867 : ℕ := eval% bytePrefixes bits1867 0 1024
theorem raw1867 : primeBits 8192 15294464 sieveRows flagsBase=bits1867 := by decide +kernel
theorem tabs1867 : tab1867=bytePrefixes bits1867 0 1024 := by decide +kernel
def leaf1867 : CountRange 15294464 15302656 988522 989015 := by
  apply makeRange (bytes:=1024) (mask:=bits1867) (tab:=tab1867) _ tabs1867 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15294464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1867
def bits1868 : ℕ := eval% primeBits 8192 15302656 sieveRows flagsBase
def tab1868 : ℕ := eval% bytePrefixes bits1868 0 1024
theorem raw1868 : primeBits 8192 15302656 sieveRows flagsBase=bits1868 := by decide +kernel
theorem tabs1868 : tab1868=bytePrefixes bits1868 0 1024 := by decide +kernel
def leaf1868 : CountRange 15302656 15310848 989015 989508 := by
  apply makeRange (bytes:=1024) (mask:=bits1868) (tab:=tab1868) _ tabs1868 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15302656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1868
def bits1869 : ℕ := eval% primeBits 8192 15310848 sieveRows flagsBase
def tab1869 : ℕ := eval% bytePrefixes bits1869 0 1024
theorem raw1869 : primeBits 8192 15310848 sieveRows flagsBase=bits1869 := by decide +kernel
theorem tabs1869 : tab1869=bytePrefixes bits1869 0 1024 := by decide +kernel
def leaf1869 : CountRange 15310848 15319040 989508 990007 := by
  apply makeRange (bytes:=1024) (mask:=bits1869) (tab:=tab1869) _ tabs1869 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15310848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1869
def bits1870 : ℕ := eval% primeBits 8192 15319040 sieveRows flagsBase
def tab1870 : ℕ := eval% bytePrefixes bits1870 0 1024
theorem raw1870 : primeBits 8192 15319040 sieveRows flagsBase=bits1870 := by decide +kernel
theorem tabs1870 : tab1870=bytePrefixes bits1870 0 1024 := by decide +kernel
def leaf1870 : CountRange 15319040 15327232 990007 990504 := by
  apply makeRange (bytes:=1024) (mask:=bits1870) (tab:=tab1870) _ tabs1870 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15319040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1870
def bits1871 : ℕ := eval% primeBits 8192 15327232 sieveRows flagsBase
def tab1871 : ℕ := eval% bytePrefixes bits1871 0 1024
theorem raw1871 : primeBits 8192 15327232 sieveRows flagsBase=bits1871 := by decide +kernel
theorem tabs1871 : tab1871=bytePrefixes bits1871 0 1024 := by decide +kernel
def leaf1871 : CountRange 15327232 15335424 990504 990984 := by
  apply makeRange (bytes:=1024) (mask:=bits1871) (tab:=tab1871) _ tabs1871 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15327232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1871
def bits1872 : ℕ := eval% primeBits 8192 15335424 sieveRows flagsBase
def tab1872 : ℕ := eval% bytePrefixes bits1872 0 1024
theorem raw1872 : primeBits 8192 15335424 sieveRows flagsBase=bits1872 := by decide +kernel
theorem tabs1872 : tab1872=bytePrefixes bits1872 0 1024 := by decide +kernel
def leaf1872 : CountRange 15335424 15343616 990984 991484 := by
  apply makeRange (bytes:=1024) (mask:=bits1872) (tab:=tab1872) _ tabs1872 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15335424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1872
def bits1873 : ℕ := eval% primeBits 8192 15343616 sieveRows flagsBase
def tab1873 : ℕ := eval% bytePrefixes bits1873 0 1024
theorem raw1873 : primeBits 8192 15343616 sieveRows flagsBase=bits1873 := by decide +kernel
theorem tabs1873 : tab1873=bytePrefixes bits1873 0 1024 := by decide +kernel
def leaf1873 : CountRange 15343616 15351808 991484 991988 := by
  apply makeRange (bytes:=1024) (mask:=bits1873) (tab:=tab1873) _ tabs1873 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15343616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1873
def bits1874 : ℕ := eval% primeBits 8192 15351808 sieveRows flagsBase
def tab1874 : ℕ := eval% bytePrefixes bits1874 0 1024
theorem raw1874 : primeBits 8192 15351808 sieveRows flagsBase=bits1874 := by decide +kernel
theorem tabs1874 : tab1874=bytePrefixes bits1874 0 1024 := by decide +kernel
def leaf1874 : CountRange 15351808 15360000 991988 992489 := by
  apply makeRange (bytes:=1024) (mask:=bits1874) (tab:=tab1874) _ tabs1874 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15351808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1874
def bits1875 : ℕ := eval% primeBits 8192 15360000 sieveRows flagsBase
def tab1875 : ℕ := eval% bytePrefixes bits1875 0 1024
theorem raw1875 : primeBits 8192 15360000 sieveRows flagsBase=bits1875 := by decide +kernel
theorem tabs1875 : tab1875=bytePrefixes bits1875 0 1024 := by decide +kernel
def leaf1875 : CountRange 15360000 15368192 992489 992985 := by
  apply makeRange (bytes:=1024) (mask:=bits1875) (tab:=tab1875) _ tabs1875 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15360000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1875
def bits1876 : ℕ := eval% primeBits 8192 15368192 sieveRows flagsBase
def tab1876 : ℕ := eval% bytePrefixes bits1876 0 1024
theorem raw1876 : primeBits 8192 15368192 sieveRows flagsBase=bits1876 := by decide +kernel
theorem tabs1876 : tab1876=bytePrefixes bits1876 0 1024 := by decide +kernel
def leaf1876 : CountRange 15368192 15376384 992985 993446 := by
  apply makeRange (bytes:=1024) (mask:=bits1876) (tab:=tab1876) _ tabs1876 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15368192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1876
def bits1877 : ℕ := eval% primeBits 8192 15376384 sieveRows flagsBase
def tab1877 : ℕ := eval% bytePrefixes bits1877 0 1024
theorem raw1877 : primeBits 8192 15376384 sieveRows flagsBase=bits1877 := by decide +kernel
theorem tabs1877 : tab1877=bytePrefixes bits1877 0 1024 := by decide +kernel
def leaf1877 : CountRange 15376384 15384576 993446 993929 := by
  apply makeRange (bytes:=1024) (mask:=bits1877) (tab:=tab1877) _ tabs1877 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15376384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1877
def bits1878 : ℕ := eval% primeBits 8192 15384576 sieveRows flagsBase
def tab1878 : ℕ := eval% bytePrefixes bits1878 0 1024
theorem raw1878 : primeBits 8192 15384576 sieveRows flagsBase=bits1878 := by decide +kernel
theorem tabs1878 : tab1878=bytePrefixes bits1878 0 1024 := by decide +kernel
def leaf1878 : CountRange 15384576 15392768 993929 994420 := by
  apply makeRange (bytes:=1024) (mask:=bits1878) (tab:=tab1878) _ tabs1878 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15384576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1878
def bits1879 : ℕ := eval% primeBits 8192 15392768 sieveRows flagsBase
def tab1879 : ℕ := eval% bytePrefixes bits1879 0 1024
theorem raw1879 : primeBits 8192 15392768 sieveRows flagsBase=bits1879 := by decide +kernel
theorem tabs1879 : tab1879=bytePrefixes bits1879 0 1024 := by decide +kernel
def leaf1879 : CountRange 15392768 15400960 994420 994889 := by
  apply makeRange (bytes:=1024) (mask:=bits1879) (tab:=tab1879) _ tabs1879 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15392768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1879
def bits1880 : ℕ := eval% primeBits 8192 15400960 sieveRows flagsBase
def tab1880 : ℕ := eval% bytePrefixes bits1880 0 1024
theorem raw1880 : primeBits 8192 15400960 sieveRows flagsBase=bits1880 := by decide +kernel
theorem tabs1880 : tab1880=bytePrefixes bits1880 0 1024 := by decide +kernel
def leaf1880 : CountRange 15400960 15409152 994889 995382 := by
  apply makeRange (bytes:=1024) (mask:=bits1880) (tab:=tab1880) _ tabs1880 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15400960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1880
def bits1881 : ℕ := eval% primeBits 8192 15409152 sieveRows flagsBase
def tab1881 : ℕ := eval% bytePrefixes bits1881 0 1024
theorem raw1881 : primeBits 8192 15409152 sieveRows flagsBase=bits1881 := by decide +kernel
theorem tabs1881 : tab1881=bytePrefixes bits1881 0 1024 := by decide +kernel
def leaf1881 : CountRange 15409152 15417344 995382 995873 := by
  apply makeRange (bytes:=1024) (mask:=bits1881) (tab:=tab1881) _ tabs1881 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15409152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1881
def bits1882 : ℕ := eval% primeBits 8192 15417344 sieveRows flagsBase
def tab1882 : ℕ := eval% bytePrefixes bits1882 0 1024
theorem raw1882 : primeBits 8192 15417344 sieveRows flagsBase=bits1882 := by decide +kernel
theorem tabs1882 : tab1882=bytePrefixes bits1882 0 1024 := by decide +kernel
def leaf1882 : CountRange 15417344 15425536 995873 996372 := by
  apply makeRange (bytes:=1024) (mask:=bits1882) (tab:=tab1882) _ tabs1882 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15417344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1882
def bits1883 : ℕ := eval% primeBits 8192 15425536 sieveRows flagsBase
def tab1883 : ℕ := eval% bytePrefixes bits1883 0 1024
theorem raw1883 : primeBits 8192 15425536 sieveRows flagsBase=bits1883 := by decide +kernel
theorem tabs1883 : tab1883=bytePrefixes bits1883 0 1024 := by decide +kernel
def leaf1883 : CountRange 15425536 15433728 996372 996862 := by
  apply makeRange (bytes:=1024) (mask:=bits1883) (tab:=tab1883) _ tabs1883 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15425536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1883
def bits1884 : ℕ := eval% primeBits 8192 15433728 sieveRows flagsBase
def tab1884 : ℕ := eval% bytePrefixes bits1884 0 1024
theorem raw1884 : primeBits 8192 15433728 sieveRows flagsBase=bits1884 := by decide +kernel
theorem tabs1884 : tab1884=bytePrefixes bits1884 0 1024 := by decide +kernel
def leaf1884 : CountRange 15433728 15441920 996862 997348 := by
  apply makeRange (bytes:=1024) (mask:=bits1884) (tab:=tab1884) _ tabs1884 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15433728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1884
def bits1885 : ℕ := eval% primeBits 8192 15441920 sieveRows flagsBase
def tab1885 : ℕ := eval% bytePrefixes bits1885 0 1024
theorem raw1885 : primeBits 8192 15441920 sieveRows flagsBase=bits1885 := by decide +kernel
theorem tabs1885 : tab1885=bytePrefixes bits1885 0 1024 := by decide +kernel
def leaf1885 : CountRange 15441920 15450112 997348 997827 := by
  apply makeRange (bytes:=1024) (mask:=bits1885) (tab:=tab1885) _ tabs1885 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15441920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1885
def bits1886 : ℕ := eval% primeBits 8192 15450112 sieveRows flagsBase
def tab1886 : ℕ := eval% bytePrefixes bits1886 0 1024
theorem raw1886 : primeBits 8192 15450112 sieveRows flagsBase=bits1886 := by decide +kernel
theorem tabs1886 : tab1886=bytePrefixes bits1886 0 1024 := by decide +kernel
def leaf1886 : CountRange 15450112 15458304 997827 998339 := by
  apply makeRange (bytes:=1024) (mask:=bits1886) (tab:=tab1886) _ tabs1886 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15450112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1886
def bits1887 : ℕ := eval% primeBits 8192 15458304 sieveRows flagsBase
def tab1887 : ℕ := eval% bytePrefixes bits1887 0 1024
theorem raw1887 : primeBits 8192 15458304 sieveRows flagsBase=bits1887 := by decide +kernel
theorem tabs1887 : tab1887=bytePrefixes bits1887 0 1024 := by decide +kernel
def leaf1887 : CountRange 15458304 15466496 998339 998840 := by
  apply makeRange (bytes:=1024) (mask:=bits1887) (tab:=tab1887) _ tabs1887 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15458304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1887
def group58 : CountRange 15204352 15466496 983029 998840 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1856 leaf1857) (joinRange leaf1858 leaf1859)) (joinRange (joinRange leaf1860 leaf1861) (joinRange leaf1862 leaf1863))) (joinRange (joinRange (joinRange leaf1864 leaf1865) (joinRange leaf1866 leaf1867)) (joinRange (joinRange leaf1868 leaf1869) (joinRange leaf1870 leaf1871)))) (joinRange (joinRange (joinRange (joinRange leaf1872 leaf1873) (joinRange leaf1874 leaf1875)) (joinRange (joinRange leaf1876 leaf1877) (joinRange leaf1878 leaf1879))) (joinRange (joinRange (joinRange leaf1880 leaf1881) (joinRange leaf1882 leaf1883)) (joinRange (joinRange leaf1884 leaf1885) (joinRange leaf1886 leaf1887)))))
end FiroozCount.R11
