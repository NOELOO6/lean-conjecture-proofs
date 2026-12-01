import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1920 : ℕ := eval% primeBits 8192 15728640 sieveRows flagsBase
def tab1920 : ℕ := eval% bytePrefixes bits1920 0 1024
theorem raw1920 : primeBits 8192 15728640 sieveRows flagsBase=bits1920 := by decide +kernel
theorem tabs1920 : tab1920=bytePrefixes bits1920 0 1024 := by decide +kernel
def leaf1920 : CountRange 15728640 15736832 1014733 1015222 := by
  apply makeRange (bytes:=1024) (mask:=bits1920) (tab:=tab1920) _ tabs1920 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15728640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1920
def bits1921 : ℕ := eval% primeBits 8192 15736832 sieveRows flagsBase
def tab1921 : ℕ := eval% bytePrefixes bits1921 0 1024
theorem raw1921 : primeBits 8192 15736832 sieveRows flagsBase=bits1921 := by decide +kernel
theorem tabs1921 : tab1921=bytePrefixes bits1921 0 1024 := by decide +kernel
def leaf1921 : CountRange 15736832 15745024 1015222 1015728 := by
  apply makeRange (bytes:=1024) (mask:=bits1921) (tab:=tab1921) _ tabs1921 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15736832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1921
def bits1922 : ℕ := eval% primeBits 8192 15745024 sieveRows flagsBase
def tab1922 : ℕ := eval% bytePrefixes bits1922 0 1024
theorem raw1922 : primeBits 8192 15745024 sieveRows flagsBase=bits1922 := by decide +kernel
theorem tabs1922 : tab1922=bytePrefixes bits1922 0 1024 := by decide +kernel
def leaf1922 : CountRange 15745024 15753216 1015728 1016219 := by
  apply makeRange (bytes:=1024) (mask:=bits1922) (tab:=tab1922) _ tabs1922 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15745024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1922
def bits1923 : ℕ := eval% primeBits 8192 15753216 sieveRows flagsBase
def tab1923 : ℕ := eval% bytePrefixes bits1923 0 1024
theorem raw1923 : primeBits 8192 15753216 sieveRows flagsBase=bits1923 := by decide +kernel
theorem tabs1923 : tab1923=bytePrefixes bits1923 0 1024 := by decide +kernel
def leaf1923 : CountRange 15753216 15761408 1016219 1016719 := by
  apply makeRange (bytes:=1024) (mask:=bits1923) (tab:=tab1923) _ tabs1923 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15753216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1923
def bits1924 : ℕ := eval% primeBits 8192 15761408 sieveRows flagsBase
def tab1924 : ℕ := eval% bytePrefixes bits1924 0 1024
theorem raw1924 : primeBits 8192 15761408 sieveRows flagsBase=bits1924 := by decide +kernel
theorem tabs1924 : tab1924=bytePrefixes bits1924 0 1024 := by decide +kernel
def leaf1924 : CountRange 15761408 15769600 1016719 1017199 := by
  apply makeRange (bytes:=1024) (mask:=bits1924) (tab:=tab1924) _ tabs1924 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15761408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1924
def bits1925 : ℕ := eval% primeBits 8192 15769600 sieveRows flagsBase
def tab1925 : ℕ := eval% bytePrefixes bits1925 0 1024
theorem raw1925 : primeBits 8192 15769600 sieveRows flagsBase=bits1925 := by decide +kernel
theorem tabs1925 : tab1925=bytePrefixes bits1925 0 1024 := by decide +kernel
def leaf1925 : CountRange 15769600 15777792 1017199 1017677 := by
  apply makeRange (bytes:=1024) (mask:=bits1925) (tab:=tab1925) _ tabs1925 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15769600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1925
def bits1926 : ℕ := eval% primeBits 8192 15777792 sieveRows flagsBase
def tab1926 : ℕ := eval% bytePrefixes bits1926 0 1024
theorem raw1926 : primeBits 8192 15777792 sieveRows flagsBase=bits1926 := by decide +kernel
theorem tabs1926 : tab1926=bytePrefixes bits1926 0 1024 := by decide +kernel
def leaf1926 : CountRange 15777792 15785984 1017677 1018186 := by
  apply makeRange (bytes:=1024) (mask:=bits1926) (tab:=tab1926) _ tabs1926 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15777792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1926
def bits1927 : ℕ := eval% primeBits 8192 15785984 sieveRows flagsBase
def tab1927 : ℕ := eval% bytePrefixes bits1927 0 1024
theorem raw1927 : primeBits 8192 15785984 sieveRows flagsBase=bits1927 := by decide +kernel
theorem tabs1927 : tab1927=bytePrefixes bits1927 0 1024 := by decide +kernel
def leaf1927 : CountRange 15785984 15794176 1018186 1018669 := by
  apply makeRange (bytes:=1024) (mask:=bits1927) (tab:=tab1927) _ tabs1927 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15785984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1927
def bits1928 : ℕ := eval% primeBits 8192 15794176 sieveRows flagsBase
def tab1928 : ℕ := eval% bytePrefixes bits1928 0 1024
theorem raw1928 : primeBits 8192 15794176 sieveRows flagsBase=bits1928 := by decide +kernel
theorem tabs1928 : tab1928=bytePrefixes bits1928 0 1024 := by decide +kernel
def leaf1928 : CountRange 15794176 15802368 1018669 1019147 := by
  apply makeRange (bytes:=1024) (mask:=bits1928) (tab:=tab1928) _ tabs1928 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15794176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1928
def bits1929 : ℕ := eval% primeBits 8192 15802368 sieveRows flagsBase
def tab1929 : ℕ := eval% bytePrefixes bits1929 0 1024
theorem raw1929 : primeBits 8192 15802368 sieveRows flagsBase=bits1929 := by decide +kernel
theorem tabs1929 : tab1929=bytePrefixes bits1929 0 1024 := by decide +kernel
def leaf1929 : CountRange 15802368 15810560 1019147 1019650 := by
  apply makeRange (bytes:=1024) (mask:=bits1929) (tab:=tab1929) _ tabs1929 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15802368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1929
def bits1930 : ℕ := eval% primeBits 8192 15810560 sieveRows flagsBase
def tab1930 : ℕ := eval% bytePrefixes bits1930 0 1024
theorem raw1930 : primeBits 8192 15810560 sieveRows flagsBase=bits1930 := by decide +kernel
theorem tabs1930 : tab1930=bytePrefixes bits1930 0 1024 := by decide +kernel
def leaf1930 : CountRange 15810560 15818752 1019650 1020127 := by
  apply makeRange (bytes:=1024) (mask:=bits1930) (tab:=tab1930) _ tabs1930 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15810560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1930
def bits1931 : ℕ := eval% primeBits 8192 15818752 sieveRows flagsBase
def tab1931 : ℕ := eval% bytePrefixes bits1931 0 1024
theorem raw1931 : primeBits 8192 15818752 sieveRows flagsBase=bits1931 := by decide +kernel
theorem tabs1931 : tab1931=bytePrefixes bits1931 0 1024 := by decide +kernel
def leaf1931 : CountRange 15818752 15826944 1020127 1020644 := by
  apply makeRange (bytes:=1024) (mask:=bits1931) (tab:=tab1931) _ tabs1931 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15818752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1931
def bits1932 : ℕ := eval% primeBits 8192 15826944 sieveRows flagsBase
def tab1932 : ℕ := eval% bytePrefixes bits1932 0 1024
theorem raw1932 : primeBits 8192 15826944 sieveRows flagsBase=bits1932 := by decide +kernel
theorem tabs1932 : tab1932=bytePrefixes bits1932 0 1024 := by decide +kernel
def leaf1932 : CountRange 15826944 15835136 1020644 1021139 := by
  apply makeRange (bytes:=1024) (mask:=bits1932) (tab:=tab1932) _ tabs1932 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15826944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1932
def bits1933 : ℕ := eval% primeBits 8192 15835136 sieveRows flagsBase
def tab1933 : ℕ := eval% bytePrefixes bits1933 0 1024
theorem raw1933 : primeBits 8192 15835136 sieveRows flagsBase=bits1933 := by decide +kernel
theorem tabs1933 : tab1933=bytePrefixes bits1933 0 1024 := by decide +kernel
def leaf1933 : CountRange 15835136 15843328 1021139 1021633 := by
  apply makeRange (bytes:=1024) (mask:=bits1933) (tab:=tab1933) _ tabs1933 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15835136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1933
def bits1934 : ℕ := eval% primeBits 8192 15843328 sieveRows flagsBase
def tab1934 : ℕ := eval% bytePrefixes bits1934 0 1024
theorem raw1934 : primeBits 8192 15843328 sieveRows flagsBase=bits1934 := by decide +kernel
theorem tabs1934 : tab1934=bytePrefixes bits1934 0 1024 := by decide +kernel
def leaf1934 : CountRange 15843328 15851520 1021633 1022148 := by
  apply makeRange (bytes:=1024) (mask:=bits1934) (tab:=tab1934) _ tabs1934 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15843328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1934
def bits1935 : ℕ := eval% primeBits 8192 15851520 sieveRows flagsBase
def tab1935 : ℕ := eval% bytePrefixes bits1935 0 1024
theorem raw1935 : primeBits 8192 15851520 sieveRows flagsBase=bits1935 := by decide +kernel
theorem tabs1935 : tab1935=bytePrefixes bits1935 0 1024 := by decide +kernel
def leaf1935 : CountRange 15851520 15859712 1022148 1022661 := by
  apply makeRange (bytes:=1024) (mask:=bits1935) (tab:=tab1935) _ tabs1935 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15851520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1935
def bits1936 : ℕ := eval% primeBits 8192 15859712 sieveRows flagsBase
def tab1936 : ℕ := eval% bytePrefixes bits1936 0 1024
theorem raw1936 : primeBits 8192 15859712 sieveRows flagsBase=bits1936 := by decide +kernel
theorem tabs1936 : tab1936=bytePrefixes bits1936 0 1024 := by decide +kernel
def leaf1936 : CountRange 15859712 15867904 1022661 1023163 := by
  apply makeRange (bytes:=1024) (mask:=bits1936) (tab:=tab1936) _ tabs1936 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15859712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1936
def bits1937 : ℕ := eval% primeBits 8192 15867904 sieveRows flagsBase
def tab1937 : ℕ := eval% bytePrefixes bits1937 0 1024
theorem raw1937 : primeBits 8192 15867904 sieveRows flagsBase=bits1937 := by decide +kernel
theorem tabs1937 : tab1937=bytePrefixes bits1937 0 1024 := by decide +kernel
def leaf1937 : CountRange 15867904 15876096 1023163 1023656 := by
  apply makeRange (bytes:=1024) (mask:=bits1937) (tab:=tab1937) _ tabs1937 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15867904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1937
def bits1938 : ℕ := eval% primeBits 8192 15876096 sieveRows flagsBase
def tab1938 : ℕ := eval% bytePrefixes bits1938 0 1024
theorem raw1938 : primeBits 8192 15876096 sieveRows flagsBase=bits1938 := by decide +kernel
theorem tabs1938 : tab1938=bytePrefixes bits1938 0 1024 := by decide +kernel
def leaf1938 : CountRange 15876096 15884288 1023656 1024162 := by
  apply makeRange (bytes:=1024) (mask:=bits1938) (tab:=tab1938) _ tabs1938 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15876096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1938
def bits1939 : ℕ := eval% primeBits 8192 15884288 sieveRows flagsBase
def tab1939 : ℕ := eval% bytePrefixes bits1939 0 1024
theorem raw1939 : primeBits 8192 15884288 sieveRows flagsBase=bits1939 := by decide +kernel
theorem tabs1939 : tab1939=bytePrefixes bits1939 0 1024 := by decide +kernel
def leaf1939 : CountRange 15884288 15892480 1024162 1024650 := by
  apply makeRange (bytes:=1024) (mask:=bits1939) (tab:=tab1939) _ tabs1939 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15884288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1939
def bits1940 : ℕ := eval% primeBits 8192 15892480 sieveRows flagsBase
def tab1940 : ℕ := eval% bytePrefixes bits1940 0 1024
theorem raw1940 : primeBits 8192 15892480 sieveRows flagsBase=bits1940 := by decide +kernel
theorem tabs1940 : tab1940=bytePrefixes bits1940 0 1024 := by decide +kernel
def leaf1940 : CountRange 15892480 15900672 1024650 1025137 := by
  apply makeRange (bytes:=1024) (mask:=bits1940) (tab:=tab1940) _ tabs1940 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15892480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1940
def bits1941 : ℕ := eval% primeBits 8192 15900672 sieveRows flagsBase
def tab1941 : ℕ := eval% bytePrefixes bits1941 0 1024
theorem raw1941 : primeBits 8192 15900672 sieveRows flagsBase=bits1941 := by decide +kernel
theorem tabs1941 : tab1941=bytePrefixes bits1941 0 1024 := by decide +kernel
def leaf1941 : CountRange 15900672 15908864 1025137 1025634 := by
  apply makeRange (bytes:=1024) (mask:=bits1941) (tab:=tab1941) _ tabs1941 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15900672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1941
def bits1942 : ℕ := eval% primeBits 8192 15908864 sieveRows flagsBase
def tab1942 : ℕ := eval% bytePrefixes bits1942 0 1024
theorem raw1942 : primeBits 8192 15908864 sieveRows flagsBase=bits1942 := by decide +kernel
theorem tabs1942 : tab1942=bytePrefixes bits1942 0 1024 := by decide +kernel
def leaf1942 : CountRange 15908864 15917056 1025634 1026106 := by
  apply makeRange (bytes:=1024) (mask:=bits1942) (tab:=tab1942) _ tabs1942 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15908864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1942
def bits1943 : ℕ := eval% primeBits 8192 15917056 sieveRows flagsBase
def tab1943 : ℕ := eval% bytePrefixes bits1943 0 1024
theorem raw1943 : primeBits 8192 15917056 sieveRows flagsBase=bits1943 := by decide +kernel
theorem tabs1943 : tab1943=bytePrefixes bits1943 0 1024 := by decide +kernel
def leaf1943 : CountRange 15917056 15925248 1026106 1026621 := by
  apply makeRange (bytes:=1024) (mask:=bits1943) (tab:=tab1943) _ tabs1943 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15917056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1943
def bits1944 : ℕ := eval% primeBits 8192 15925248 sieveRows flagsBase
def tab1944 : ℕ := eval% bytePrefixes bits1944 0 1024
theorem raw1944 : primeBits 8192 15925248 sieveRows flagsBase=bits1944 := by decide +kernel
theorem tabs1944 : tab1944=bytePrefixes bits1944 0 1024 := by decide +kernel
def leaf1944 : CountRange 15925248 15933440 1026621 1027125 := by
  apply makeRange (bytes:=1024) (mask:=bits1944) (tab:=tab1944) _ tabs1944 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15925248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1944
def bits1945 : ℕ := eval% primeBits 8192 15933440 sieveRows flagsBase
def tab1945 : ℕ := eval% bytePrefixes bits1945 0 1024
theorem raw1945 : primeBits 8192 15933440 sieveRows flagsBase=bits1945 := by decide +kernel
theorem tabs1945 : tab1945=bytePrefixes bits1945 0 1024 := by decide +kernel
def leaf1945 : CountRange 15933440 15941632 1027125 1027612 := by
  apply makeRange (bytes:=1024) (mask:=bits1945) (tab:=tab1945) _ tabs1945 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15933440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1945
def bits1946 : ℕ := eval% primeBits 8192 15941632 sieveRows flagsBase
def tab1946 : ℕ := eval% bytePrefixes bits1946 0 1024
theorem raw1946 : primeBits 8192 15941632 sieveRows flagsBase=bits1946 := by decide +kernel
theorem tabs1946 : tab1946=bytePrefixes bits1946 0 1024 := by decide +kernel
def leaf1946 : CountRange 15941632 15949824 1027612 1028078 := by
  apply makeRange (bytes:=1024) (mask:=bits1946) (tab:=tab1946) _ tabs1946 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15941632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1946
def bits1947 : ℕ := eval% primeBits 8192 15949824 sieveRows flagsBase
def tab1947 : ℕ := eval% bytePrefixes bits1947 0 1024
theorem raw1947 : primeBits 8192 15949824 sieveRows flagsBase=bits1947 := by decide +kernel
theorem tabs1947 : tab1947=bytePrefixes bits1947 0 1024 := by decide +kernel
def leaf1947 : CountRange 15949824 15958016 1028078 1028587 := by
  apply makeRange (bytes:=1024) (mask:=bits1947) (tab:=tab1947) _ tabs1947 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15949824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1947
def bits1948 : ℕ := eval% primeBits 8192 15958016 sieveRows flagsBase
def tab1948 : ℕ := eval% bytePrefixes bits1948 0 1024
theorem raw1948 : primeBits 8192 15958016 sieveRows flagsBase=bits1948 := by decide +kernel
theorem tabs1948 : tab1948=bytePrefixes bits1948 0 1024 := by decide +kernel
def leaf1948 : CountRange 15958016 15966208 1028587 1029086 := by
  apply makeRange (bytes:=1024) (mask:=bits1948) (tab:=tab1948) _ tabs1948 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15958016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1948
def bits1949 : ℕ := eval% primeBits 8192 15966208 sieveRows flagsBase
def tab1949 : ℕ := eval% bytePrefixes bits1949 0 1024
theorem raw1949 : primeBits 8192 15966208 sieveRows flagsBase=bits1949 := by decide +kernel
theorem tabs1949 : tab1949=bytePrefixes bits1949 0 1024 := by decide +kernel
def leaf1949 : CountRange 15966208 15974400 1029086 1029574 := by
  apply makeRange (bytes:=1024) (mask:=bits1949) (tab:=tab1949) _ tabs1949 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15966208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1949
def bits1950 : ℕ := eval% primeBits 8192 15974400 sieveRows flagsBase
def tab1950 : ℕ := eval% bytePrefixes bits1950 0 1024
theorem raw1950 : primeBits 8192 15974400 sieveRows flagsBase=bits1950 := by decide +kernel
theorem tabs1950 : tab1950=bytePrefixes bits1950 0 1024 := by decide +kernel
def leaf1950 : CountRange 15974400 15982592 1029574 1030069 := by
  apply makeRange (bytes:=1024) (mask:=bits1950) (tab:=tab1950) _ tabs1950 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15974400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1950
def bits1951 : ℕ := eval% primeBits 8192 15982592 sieveRows flagsBase
def tab1951 : ℕ := eval% bytePrefixes bits1951 0 1024
theorem raw1951 : primeBits 8192 15982592 sieveRows flagsBase=bits1951 := by decide +kernel
theorem tabs1951 : tab1951=bytePrefixes bits1951 0 1024 := by decide +kernel
def leaf1951 : CountRange 15982592 15990784 1030069 1030567 := by
  apply makeRange (bytes:=1024) (mask:=bits1951) (tab:=tab1951) _ tabs1951 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=15982592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1951
def group60 : CountRange 15728640 15990784 1014733 1030567 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1920 leaf1921) (joinRange leaf1922 leaf1923)) (joinRange (joinRange leaf1924 leaf1925) (joinRange leaf1926 leaf1927))) (joinRange (joinRange (joinRange leaf1928 leaf1929) (joinRange leaf1930 leaf1931)) (joinRange (joinRange leaf1932 leaf1933) (joinRange leaf1934 leaf1935)))) (joinRange (joinRange (joinRange (joinRange leaf1936 leaf1937) (joinRange leaf1938 leaf1939)) (joinRange (joinRange leaf1940 leaf1941) (joinRange leaf1942 leaf1943))) (joinRange (joinRange (joinRange leaf1944 leaf1945) (joinRange leaf1946 leaf1947)) (joinRange (joinRange leaf1948 leaf1949) (joinRange leaf1950 leaf1951)))))
end FiroozCount.R11
