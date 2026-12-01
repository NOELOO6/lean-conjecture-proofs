import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1888 : ℕ := eval% primeBits 8192 15466496 sieveRows flagsBase
def tab1888 : ℕ := eval% bytePrefixes bits1888 0 1024
theorem raw1888 : primeBits 8192 15466496 sieveRows flagsBase=bits1888 := by decide +kernel
theorem tabs1888 : tab1888=bytePrefixes bits1888 0 1024 := by decide +kernel
def leaf1888 : CountRange 15466496 15474688 998840 999326 := by
  apply makeRange (bytes:=1024) (mask:=bits1888) (tab:=tab1888) _ tabs1888 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15466496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1888
def bits1889 : ℕ := eval% primeBits 8192 15474688 sieveRows flagsBase
def tab1889 : ℕ := eval% bytePrefixes bits1889 0 1024
theorem raw1889 : primeBits 8192 15474688 sieveRows flagsBase=bits1889 := by decide +kernel
theorem tabs1889 : tab1889=bytePrefixes bits1889 0 1024 := by decide +kernel
def leaf1889 : CountRange 15474688 15482880 999326 999822 := by
  apply makeRange (bytes:=1024) (mask:=bits1889) (tab:=tab1889) _ tabs1889 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15474688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1889
def bits1890 : ℕ := eval% primeBits 8192 15482880 sieveRows flagsBase
def tab1890 : ℕ := eval% bytePrefixes bits1890 0 1024
theorem raw1890 : primeBits 8192 15482880 sieveRows flagsBase=bits1890 := by decide +kernel
theorem tabs1890 : tab1890=bytePrefixes bits1890 0 1024 := by decide +kernel
def leaf1890 : CountRange 15482880 15491072 999822 1000316 := by
  apply makeRange (bytes:=1024) (mask:=bits1890) (tab:=tab1890) _ tabs1890 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15482880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1890
def bits1891 : ℕ := eval% primeBits 8192 15491072 sieveRows flagsBase
def tab1891 : ℕ := eval% bytePrefixes bits1891 0 1024
theorem raw1891 : primeBits 8192 15491072 sieveRows flagsBase=bits1891 := by decide +kernel
theorem tabs1891 : tab1891=bytePrefixes bits1891 0 1024 := by decide +kernel
def leaf1891 : CountRange 15491072 15499264 1000316 1000811 := by
  apply makeRange (bytes:=1024) (mask:=bits1891) (tab:=tab1891) _ tabs1891 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15491072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1891
def bits1892 : ℕ := eval% primeBits 8192 15499264 sieveRows flagsBase
def tab1892 : ℕ := eval% bytePrefixes bits1892 0 1024
theorem raw1892 : primeBits 8192 15499264 sieveRows flagsBase=bits1892 := by decide +kernel
theorem tabs1892 : tab1892=bytePrefixes bits1892 0 1024 := by decide +kernel
def leaf1892 : CountRange 15499264 15507456 1000811 1001326 := by
  apply makeRange (bytes:=1024) (mask:=bits1892) (tab:=tab1892) _ tabs1892 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15499264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1892
def bits1893 : ℕ := eval% primeBits 8192 15507456 sieveRows flagsBase
def tab1893 : ℕ := eval% bytePrefixes bits1893 0 1024
theorem raw1893 : primeBits 8192 15507456 sieveRows flagsBase=bits1893 := by decide +kernel
theorem tabs1893 : tab1893=bytePrefixes bits1893 0 1024 := by decide +kernel
def leaf1893 : CountRange 15507456 15515648 1001326 1001841 := by
  apply makeRange (bytes:=1024) (mask:=bits1893) (tab:=tab1893) _ tabs1893 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15507456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1893
def bits1894 : ℕ := eval% primeBits 8192 15515648 sieveRows flagsBase
def tab1894 : ℕ := eval% bytePrefixes bits1894 0 1024
theorem raw1894 : primeBits 8192 15515648 sieveRows flagsBase=bits1894 := by decide +kernel
theorem tabs1894 : tab1894=bytePrefixes bits1894 0 1024 := by decide +kernel
def leaf1894 : CountRange 15515648 15523840 1001841 1002338 := by
  apply makeRange (bytes:=1024) (mask:=bits1894) (tab:=tab1894) _ tabs1894 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15515648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1894
def bits1895 : ℕ := eval% primeBits 8192 15523840 sieveRows flagsBase
def tab1895 : ℕ := eval% bytePrefixes bits1895 0 1024
theorem raw1895 : primeBits 8192 15523840 sieveRows flagsBase=bits1895 := by decide +kernel
theorem tabs1895 : tab1895=bytePrefixes bits1895 0 1024 := by decide +kernel
def leaf1895 : CountRange 15523840 15532032 1002338 1002831 := by
  apply makeRange (bytes:=1024) (mask:=bits1895) (tab:=tab1895) _ tabs1895 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15523840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1895
def bits1896 : ℕ := eval% primeBits 8192 15532032 sieveRows flagsBase
def tab1896 : ℕ := eval% bytePrefixes bits1896 0 1024
theorem raw1896 : primeBits 8192 15532032 sieveRows flagsBase=bits1896 := by decide +kernel
theorem tabs1896 : tab1896=bytePrefixes bits1896 0 1024 := by decide +kernel
def leaf1896 : CountRange 15532032 15540224 1002831 1003335 := by
  apply makeRange (bytes:=1024) (mask:=bits1896) (tab:=tab1896) _ tabs1896 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15532032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1896
def bits1897 : ℕ := eval% primeBits 8192 15540224 sieveRows flagsBase
def tab1897 : ℕ := eval% bytePrefixes bits1897 0 1024
theorem raw1897 : primeBits 8192 15540224 sieveRows flagsBase=bits1897 := by decide +kernel
theorem tabs1897 : tab1897=bytePrefixes bits1897 0 1024 := by decide +kernel
def leaf1897 : CountRange 15540224 15548416 1003335 1003822 := by
  apply makeRange (bytes:=1024) (mask:=bits1897) (tab:=tab1897) _ tabs1897 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15540224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1897
def bits1898 : ℕ := eval% primeBits 8192 15548416 sieveRows flagsBase
def tab1898 : ℕ := eval% bytePrefixes bits1898 0 1024
theorem raw1898 : primeBits 8192 15548416 sieveRows flagsBase=bits1898 := by decide +kernel
theorem tabs1898 : tab1898=bytePrefixes bits1898 0 1024 := by decide +kernel
def leaf1898 : CountRange 15548416 15556608 1003822 1004342 := by
  apply makeRange (bytes:=1024) (mask:=bits1898) (tab:=tab1898) _ tabs1898 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15548416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1898
def bits1899 : ℕ := eval% primeBits 8192 15556608 sieveRows flagsBase
def tab1899 : ℕ := eval% bytePrefixes bits1899 0 1024
theorem raw1899 : primeBits 8192 15556608 sieveRows flagsBase=bits1899 := by decide +kernel
theorem tabs1899 : tab1899=bytePrefixes bits1899 0 1024 := by decide +kernel
def leaf1899 : CountRange 15556608 15564800 1004342 1004846 := by
  apply makeRange (bytes:=1024) (mask:=bits1899) (tab:=tab1899) _ tabs1899 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15556608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1899
def bits1900 : ℕ := eval% primeBits 8192 15564800 sieveRows flagsBase
def tab1900 : ℕ := eval% bytePrefixes bits1900 0 1024
theorem raw1900 : primeBits 8192 15564800 sieveRows flagsBase=bits1900 := by decide +kernel
theorem tabs1900 : tab1900=bytePrefixes bits1900 0 1024 := by decide +kernel
def leaf1900 : CountRange 15564800 15572992 1004846 1005336 := by
  apply makeRange (bytes:=1024) (mask:=bits1900) (tab:=tab1900) _ tabs1900 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15564800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1900
def bits1901 : ℕ := eval% primeBits 8192 15572992 sieveRows flagsBase
def tab1901 : ℕ := eval% bytePrefixes bits1901 0 1024
theorem raw1901 : primeBits 8192 15572992 sieveRows flagsBase=bits1901 := by decide +kernel
theorem tabs1901 : tab1901=bytePrefixes bits1901 0 1024 := by decide +kernel
def leaf1901 : CountRange 15572992 15581184 1005336 1005826 := by
  apply makeRange (bytes:=1024) (mask:=bits1901) (tab:=tab1901) _ tabs1901 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15572992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1901
def bits1902 : ℕ := eval% primeBits 8192 15581184 sieveRows flagsBase
def tab1902 : ℕ := eval% bytePrefixes bits1902 0 1024
theorem raw1902 : primeBits 8192 15581184 sieveRows flagsBase=bits1902 := by decide +kernel
theorem tabs1902 : tab1902=bytePrefixes bits1902 0 1024 := by decide +kernel
def leaf1902 : CountRange 15581184 15589376 1005826 1006330 := by
  apply makeRange (bytes:=1024) (mask:=bits1902) (tab:=tab1902) _ tabs1902 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15581184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1902
def bits1903 : ℕ := eval% primeBits 8192 15589376 sieveRows flagsBase
def tab1903 : ℕ := eval% bytePrefixes bits1903 0 1024
theorem raw1903 : primeBits 8192 15589376 sieveRows flagsBase=bits1903 := by decide +kernel
theorem tabs1903 : tab1903=bytePrefixes bits1903 0 1024 := by decide +kernel
def leaf1903 : CountRange 15589376 15597568 1006330 1006840 := by
  apply makeRange (bytes:=1024) (mask:=bits1903) (tab:=tab1903) _ tabs1903 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15589376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1903
def bits1904 : ℕ := eval% primeBits 8192 15597568 sieveRows flagsBase
def tab1904 : ℕ := eval% bytePrefixes bits1904 0 1024
theorem raw1904 : primeBits 8192 15597568 sieveRows flagsBase=bits1904 := by decide +kernel
theorem tabs1904 : tab1904=bytePrefixes bits1904 0 1024 := by decide +kernel
def leaf1904 : CountRange 15597568 15605760 1006840 1007319 := by
  apply makeRange (bytes:=1024) (mask:=bits1904) (tab:=tab1904) _ tabs1904 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15597568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1904
def bits1905 : ℕ := eval% primeBits 8192 15605760 sieveRows flagsBase
def tab1905 : ℕ := eval% bytePrefixes bits1905 0 1024
theorem raw1905 : primeBits 8192 15605760 sieveRows flagsBase=bits1905 := by decide +kernel
theorem tabs1905 : tab1905=bytePrefixes bits1905 0 1024 := by decide +kernel
def leaf1905 : CountRange 15605760 15613952 1007319 1007822 := by
  apply makeRange (bytes:=1024) (mask:=bits1905) (tab:=tab1905) _ tabs1905 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15605760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1905
def bits1906 : ℕ := eval% primeBits 8192 15613952 sieveRows flagsBase
def tab1906 : ℕ := eval% bytePrefixes bits1906 0 1024
theorem raw1906 : primeBits 8192 15613952 sieveRows flagsBase=bits1906 := by decide +kernel
theorem tabs1906 : tab1906=bytePrefixes bits1906 0 1024 := by decide +kernel
def leaf1906 : CountRange 15613952 15622144 1007822 1008312 := by
  apply makeRange (bytes:=1024) (mask:=bits1906) (tab:=tab1906) _ tabs1906 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15613952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1906
def bits1907 : ℕ := eval% primeBits 8192 15622144 sieveRows flagsBase
def tab1907 : ℕ := eval% bytePrefixes bits1907 0 1024
theorem raw1907 : primeBits 8192 15622144 sieveRows flagsBase=bits1907 := by decide +kernel
theorem tabs1907 : tab1907=bytePrefixes bits1907 0 1024 := by decide +kernel
def leaf1907 : CountRange 15622144 15630336 1008312 1008804 := by
  apply makeRange (bytes:=1024) (mask:=bits1907) (tab:=tab1907) _ tabs1907 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15622144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1907
def bits1908 : ℕ := eval% primeBits 8192 15630336 sieveRows flagsBase
def tab1908 : ℕ := eval% bytePrefixes bits1908 0 1024
theorem raw1908 : primeBits 8192 15630336 sieveRows flagsBase=bits1908 := by decide +kernel
theorem tabs1908 : tab1908=bytePrefixes bits1908 0 1024 := by decide +kernel
def leaf1908 : CountRange 15630336 15638528 1008804 1009305 := by
  apply makeRange (bytes:=1024) (mask:=bits1908) (tab:=tab1908) _ tabs1908 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15630336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1908
def bits1909 : ℕ := eval% primeBits 8192 15638528 sieveRows flagsBase
def tab1909 : ℕ := eval% bytePrefixes bits1909 0 1024
theorem raw1909 : primeBits 8192 15638528 sieveRows flagsBase=bits1909 := by decide +kernel
theorem tabs1909 : tab1909=bytePrefixes bits1909 0 1024 := by decide +kernel
def leaf1909 : CountRange 15638528 15646720 1009305 1009786 := by
  apply makeRange (bytes:=1024) (mask:=bits1909) (tab:=tab1909) _ tabs1909 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15638528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1909
def bits1910 : ℕ := eval% primeBits 8192 15646720 sieveRows flagsBase
def tab1910 : ℕ := eval% bytePrefixes bits1910 0 1024
theorem raw1910 : primeBits 8192 15646720 sieveRows flagsBase=bits1910 := by decide +kernel
theorem tabs1910 : tab1910=bytePrefixes bits1910 0 1024 := by decide +kernel
def leaf1910 : CountRange 15646720 15654912 1009786 1010280 := by
  apply makeRange (bytes:=1024) (mask:=bits1910) (tab:=tab1910) _ tabs1910 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15646720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1910
def bits1911 : ℕ := eval% primeBits 8192 15654912 sieveRows flagsBase
def tab1911 : ℕ := eval% bytePrefixes bits1911 0 1024
theorem raw1911 : primeBits 8192 15654912 sieveRows flagsBase=bits1911 := by decide +kernel
theorem tabs1911 : tab1911=bytePrefixes bits1911 0 1024 := by decide +kernel
def leaf1911 : CountRange 15654912 15663104 1010280 1010777 := by
  apply makeRange (bytes:=1024) (mask:=bits1911) (tab:=tab1911) _ tabs1911 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15654912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1911
def bits1912 : ℕ := eval% primeBits 8192 15663104 sieveRows flagsBase
def tab1912 : ℕ := eval% bytePrefixes bits1912 0 1024
theorem raw1912 : primeBits 8192 15663104 sieveRows flagsBase=bits1912 := by decide +kernel
theorem tabs1912 : tab1912=bytePrefixes bits1912 0 1024 := by decide +kernel
def leaf1912 : CountRange 15663104 15671296 1010777 1011296 := by
  apply makeRange (bytes:=1024) (mask:=bits1912) (tab:=tab1912) _ tabs1912 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15663104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1912
def bits1913 : ℕ := eval% primeBits 8192 15671296 sieveRows flagsBase
def tab1913 : ℕ := eval% bytePrefixes bits1913 0 1024
theorem raw1913 : primeBits 8192 15671296 sieveRows flagsBase=bits1913 := by decide +kernel
theorem tabs1913 : tab1913=bytePrefixes bits1913 0 1024 := by decide +kernel
def leaf1913 : CountRange 15671296 15679488 1011296 1011776 := by
  apply makeRange (bytes:=1024) (mask:=bits1913) (tab:=tab1913) _ tabs1913 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15671296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1913
def bits1914 : ℕ := eval% primeBits 8192 15679488 sieveRows flagsBase
def tab1914 : ℕ := eval% bytePrefixes bits1914 0 1024
theorem raw1914 : primeBits 8192 15679488 sieveRows flagsBase=bits1914 := by decide +kernel
theorem tabs1914 : tab1914=bytePrefixes bits1914 0 1024 := by decide +kernel
def leaf1914 : CountRange 15679488 15687680 1011776 1012271 := by
  apply makeRange (bytes:=1024) (mask:=bits1914) (tab:=tab1914) _ tabs1914 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15679488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1914
def bits1915 : ℕ := eval% primeBits 8192 15687680 sieveRows flagsBase
def tab1915 : ℕ := eval% bytePrefixes bits1915 0 1024
theorem raw1915 : primeBits 8192 15687680 sieveRows flagsBase=bits1915 := by decide +kernel
theorem tabs1915 : tab1915=bytePrefixes bits1915 0 1024 := by decide +kernel
def leaf1915 : CountRange 15687680 15695872 1012271 1012754 := by
  apply makeRange (bytes:=1024) (mask:=bits1915) (tab:=tab1915) _ tabs1915 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15687680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1915
def bits1916 : ℕ := eval% primeBits 8192 15695872 sieveRows flagsBase
def tab1916 : ℕ := eval% bytePrefixes bits1916 0 1024
theorem raw1916 : primeBits 8192 15695872 sieveRows flagsBase=bits1916 := by decide +kernel
theorem tabs1916 : tab1916=bytePrefixes bits1916 0 1024 := by decide +kernel
def leaf1916 : CountRange 15695872 15704064 1012754 1013248 := by
  apply makeRange (bytes:=1024) (mask:=bits1916) (tab:=tab1916) _ tabs1916 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15695872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1916
def bits1917 : ℕ := eval% primeBits 8192 15704064 sieveRows flagsBase
def tab1917 : ℕ := eval% bytePrefixes bits1917 0 1024
theorem raw1917 : primeBits 8192 15704064 sieveRows flagsBase=bits1917 := by decide +kernel
theorem tabs1917 : tab1917=bytePrefixes bits1917 0 1024 := by decide +kernel
def leaf1917 : CountRange 15704064 15712256 1013248 1013762 := by
  apply makeRange (bytes:=1024) (mask:=bits1917) (tab:=tab1917) _ tabs1917 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15704064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1917
def bits1918 : ℕ := eval% primeBits 8192 15712256 sieveRows flagsBase
def tab1918 : ℕ := eval% bytePrefixes bits1918 0 1024
theorem raw1918 : primeBits 8192 15712256 sieveRows flagsBase=bits1918 := by decide +kernel
theorem tabs1918 : tab1918=bytePrefixes bits1918 0 1024 := by decide +kernel
def leaf1918 : CountRange 15712256 15720448 1013762 1014248 := by
  apply makeRange (bytes:=1024) (mask:=bits1918) (tab:=tab1918) _ tabs1918 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15712256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1918
def bits1919 : ℕ := eval% primeBits 8192 15720448 sieveRows flagsBase
def tab1919 : ℕ := eval% bytePrefixes bits1919 0 1024
theorem raw1919 : primeBits 8192 15720448 sieveRows flagsBase=bits1919 := by decide +kernel
theorem tabs1919 : tab1919=bytePrefixes bits1919 0 1024 := by decide +kernel
def leaf1919 : CountRange 15720448 15728640 1014248 1014733 := by
  apply makeRange (bytes:=1024) (mask:=bits1919) (tab:=tab1919) _ tabs1919 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15720448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1919
def group59 : CountRange 15466496 15728640 998840 1014733 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1888 leaf1889) (joinRange leaf1890 leaf1891)) (joinRange (joinRange leaf1892 leaf1893) (joinRange leaf1894 leaf1895))) (joinRange (joinRange (joinRange leaf1896 leaf1897) (joinRange leaf1898 leaf1899)) (joinRange (joinRange leaf1900 leaf1901) (joinRange leaf1902 leaf1903)))) (joinRange (joinRange (joinRange (joinRange leaf1904 leaf1905) (joinRange leaf1906 leaf1907)) (joinRange (joinRange leaf1908 leaf1909) (joinRange leaf1910 leaf1911))) (joinRange (joinRange (joinRange leaf1912 leaf1913) (joinRange leaf1914 leaf1915)) (joinRange (joinRange leaf1916 leaf1917) (joinRange leaf1918 leaf1919)))))
end FiroozCount.R11
