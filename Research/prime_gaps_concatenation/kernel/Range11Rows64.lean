import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2048 : ℕ := eval% primeBits 8192 16777216 sieveRows flagsBase
def tab2048 : ℕ := eval% bytePrefixes bits2048 0 1024
theorem raw2048 : primeBits 8192 16777216 sieveRows flagsBase=bits2048 := by decide +kernel
theorem tabs2048 : tab2048=bytePrefixes bits2048 0 1024 := by decide +kernel
def leaf2048 : CountRange 16777216 16785408 1077871 1078362 := by
  apply makeRange (bytes:=1024) (mask:=bits2048) (tab:=tab2048) _ tabs2048 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16777216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2048
def bits2049 : ℕ := eval% primeBits 8192 16785408 sieveRows flagsBase
def tab2049 : ℕ := eval% bytePrefixes bits2049 0 1024
theorem raw2049 : primeBits 8192 16785408 sieveRows flagsBase=bits2049 := by decide +kernel
theorem tabs2049 : tab2049=bytePrefixes bits2049 0 1024 := by decide +kernel
def leaf2049 : CountRange 16785408 16793600 1078362 1078872 := by
  apply makeRange (bytes:=1024) (mask:=bits2049) (tab:=tab2049) _ tabs2049 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16785408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2049
def bits2050 : ℕ := eval% primeBits 8192 16793600 sieveRows flagsBase
def tab2050 : ℕ := eval% bytePrefixes bits2050 0 1024
theorem raw2050 : primeBits 8192 16793600 sieveRows flagsBase=bits2050 := by decide +kernel
theorem tabs2050 : tab2050=bytePrefixes bits2050 0 1024 := by decide +kernel
def leaf2050 : CountRange 16793600 16801792 1078872 1079375 := by
  apply makeRange (bytes:=1024) (mask:=bits2050) (tab:=tab2050) _ tabs2050 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16793600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2050
def bits2051 : ℕ := eval% primeBits 8192 16801792 sieveRows flagsBase
def tab2051 : ℕ := eval% bytePrefixes bits2051 0 1024
theorem raw2051 : primeBits 8192 16801792 sieveRows flagsBase=bits2051 := by decide +kernel
theorem tabs2051 : tab2051=bytePrefixes bits2051 0 1024 := by decide +kernel
def leaf2051 : CountRange 16801792 16809984 1079375 1079853 := by
  apply makeRange (bytes:=1024) (mask:=bits2051) (tab:=tab2051) _ tabs2051 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16801792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2051
def bits2052 : ℕ := eval% primeBits 8192 16809984 sieveRows flagsBase
def tab2052 : ℕ := eval% bytePrefixes bits2052 0 1024
theorem raw2052 : primeBits 8192 16809984 sieveRows flagsBase=bits2052 := by decide +kernel
theorem tabs2052 : tab2052=bytePrefixes bits2052 0 1024 := by decide +kernel
def leaf2052 : CountRange 16809984 16818176 1079853 1080367 := by
  apply makeRange (bytes:=1024) (mask:=bits2052) (tab:=tab2052) _ tabs2052 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16809984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2052
def bits2053 : ℕ := eval% primeBits 8192 16818176 sieveRows flagsBase
def tab2053 : ℕ := eval% bytePrefixes bits2053 0 1024
theorem raw2053 : primeBits 8192 16818176 sieveRows flagsBase=bits2053 := by decide +kernel
theorem tabs2053 : tab2053=bytePrefixes bits2053 0 1024 := by decide +kernel
def leaf2053 : CountRange 16818176 16826368 1080367 1080855 := by
  apply makeRange (bytes:=1024) (mask:=bits2053) (tab:=tab2053) _ tabs2053 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16818176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2053
def bits2054 : ℕ := eval% primeBits 8192 16826368 sieveRows flagsBase
def tab2054 : ℕ := eval% bytePrefixes bits2054 0 1024
theorem raw2054 : primeBits 8192 16826368 sieveRows flagsBase=bits2054 := by decide +kernel
theorem tabs2054 : tab2054=bytePrefixes bits2054 0 1024 := by decide +kernel
def leaf2054 : CountRange 16826368 16834560 1080855 1081331 := by
  apply makeRange (bytes:=1024) (mask:=bits2054) (tab:=tab2054) _ tabs2054 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16826368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2054
def bits2055 : ℕ := eval% primeBits 8192 16834560 sieveRows flagsBase
def tab2055 : ℕ := eval% bytePrefixes bits2055 0 1024
theorem raw2055 : primeBits 8192 16834560 sieveRows flagsBase=bits2055 := by decide +kernel
theorem tabs2055 : tab2055=bytePrefixes bits2055 0 1024 := by decide +kernel
def leaf2055 : CountRange 16834560 16842752 1081331 1081828 := by
  apply makeRange (bytes:=1024) (mask:=bits2055) (tab:=tab2055) _ tabs2055 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16834560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2055
def bits2056 : ℕ := eval% primeBits 8192 16842752 sieveRows flagsBase
def tab2056 : ℕ := eval% bytePrefixes bits2056 0 1024
theorem raw2056 : primeBits 8192 16842752 sieveRows flagsBase=bits2056 := by decide +kernel
theorem tabs2056 : tab2056=bytePrefixes bits2056 0 1024 := by decide +kernel
def leaf2056 : CountRange 16842752 16850944 1081828 1082311 := by
  apply makeRange (bytes:=1024) (mask:=bits2056) (tab:=tab2056) _ tabs2056 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16842752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2056
def bits2057 : ℕ := eval% primeBits 8192 16850944 sieveRows flagsBase
def tab2057 : ℕ := eval% bytePrefixes bits2057 0 1024
theorem raw2057 : primeBits 8192 16850944 sieveRows flagsBase=bits2057 := by decide +kernel
theorem tabs2057 : tab2057=bytePrefixes bits2057 0 1024 := by decide +kernel
def leaf2057 : CountRange 16850944 16859136 1082311 1082790 := by
  apply makeRange (bytes:=1024) (mask:=bits2057) (tab:=tab2057) _ tabs2057 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16850944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2057
def bits2058 : ℕ := eval% primeBits 8192 16859136 sieveRows flagsBase
def tab2058 : ℕ := eval% bytePrefixes bits2058 0 1024
theorem raw2058 : primeBits 8192 16859136 sieveRows flagsBase=bits2058 := by decide +kernel
theorem tabs2058 : tab2058=bytePrefixes bits2058 0 1024 := by decide +kernel
def leaf2058 : CountRange 16859136 16867328 1082790 1083290 := by
  apply makeRange (bytes:=1024) (mask:=bits2058) (tab:=tab2058) _ tabs2058 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16859136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2058
def bits2059 : ℕ := eval% primeBits 8192 16867328 sieveRows flagsBase
def tab2059 : ℕ := eval% bytePrefixes bits2059 0 1024
theorem raw2059 : primeBits 8192 16867328 sieveRows flagsBase=bits2059 := by decide +kernel
theorem tabs2059 : tab2059=bytePrefixes bits2059 0 1024 := by decide +kernel
def leaf2059 : CountRange 16867328 16875520 1083290 1083794 := by
  apply makeRange (bytes:=1024) (mask:=bits2059) (tab:=tab2059) _ tabs2059 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16867328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2059
def bits2060 : ℕ := eval% primeBits 8192 16875520 sieveRows flagsBase
def tab2060 : ℕ := eval% bytePrefixes bits2060 0 1024
theorem raw2060 : primeBits 8192 16875520 sieveRows flagsBase=bits2060 := by decide +kernel
theorem tabs2060 : tab2060=bytePrefixes bits2060 0 1024 := by decide +kernel
def leaf2060 : CountRange 16875520 16883712 1083794 1084274 := by
  apply makeRange (bytes:=1024) (mask:=bits2060) (tab:=tab2060) _ tabs2060 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16875520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2060
def bits2061 : ℕ := eval% primeBits 8192 16883712 sieveRows flagsBase
def tab2061 : ℕ := eval% bytePrefixes bits2061 0 1024
theorem raw2061 : primeBits 8192 16883712 sieveRows flagsBase=bits2061 := by decide +kernel
theorem tabs2061 : tab2061=bytePrefixes bits2061 0 1024 := by decide +kernel
def leaf2061 : CountRange 16883712 16891904 1084274 1084750 := by
  apply makeRange (bytes:=1024) (mask:=bits2061) (tab:=tab2061) _ tabs2061 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16883712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2061
def bits2062 : ℕ := eval% primeBits 8192 16891904 sieveRows flagsBase
def tab2062 : ℕ := eval% bytePrefixes bits2062 0 1024
theorem raw2062 : primeBits 8192 16891904 sieveRows flagsBase=bits2062 := by decide +kernel
theorem tabs2062 : tab2062=bytePrefixes bits2062 0 1024 := by decide +kernel
def leaf2062 : CountRange 16891904 16900096 1084750 1085250 := by
  apply makeRange (bytes:=1024) (mask:=bits2062) (tab:=tab2062) _ tabs2062 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16891904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2062
def bits2063 : ℕ := eval% primeBits 8192 16900096 sieveRows flagsBase
def tab2063 : ℕ := eval% bytePrefixes bits2063 0 1024
theorem raw2063 : primeBits 8192 16900096 sieveRows flagsBase=bits2063 := by decide +kernel
theorem tabs2063 : tab2063=bytePrefixes bits2063 0 1024 := by decide +kernel
def leaf2063 : CountRange 16900096 16908288 1085250 1085756 := by
  apply makeRange (bytes:=1024) (mask:=bits2063) (tab:=tab2063) _ tabs2063 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16900096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2063
def bits2064 : ℕ := eval% primeBits 8192 16908288 sieveRows flagsBase
def tab2064 : ℕ := eval% bytePrefixes bits2064 0 1024
theorem raw2064 : primeBits 8192 16908288 sieveRows flagsBase=bits2064 := by decide +kernel
theorem tabs2064 : tab2064=bytePrefixes bits2064 0 1024 := by decide +kernel
def leaf2064 : CountRange 16908288 16916480 1085756 1086238 := by
  apply makeRange (bytes:=1024) (mask:=bits2064) (tab:=tab2064) _ tabs2064 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16908288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2064
def bits2065 : ℕ := eval% primeBits 8192 16916480 sieveRows flagsBase
def tab2065 : ℕ := eval% bytePrefixes bits2065 0 1024
theorem raw2065 : primeBits 8192 16916480 sieveRows flagsBase=bits2065 := by decide +kernel
theorem tabs2065 : tab2065=bytePrefixes bits2065 0 1024 := by decide +kernel
def leaf2065 : CountRange 16916480 16924672 1086238 1086725 := by
  apply makeRange (bytes:=1024) (mask:=bits2065) (tab:=tab2065) _ tabs2065 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16916480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2065
def bits2066 : ℕ := eval% primeBits 8192 16924672 sieveRows flagsBase
def tab2066 : ℕ := eval% bytePrefixes bits2066 0 1024
theorem raw2066 : primeBits 8192 16924672 sieveRows flagsBase=bits2066 := by decide +kernel
theorem tabs2066 : tab2066=bytePrefixes bits2066 0 1024 := by decide +kernel
def leaf2066 : CountRange 16924672 16932864 1086725 1087225 := by
  apply makeRange (bytes:=1024) (mask:=bits2066) (tab:=tab2066) _ tabs2066 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16924672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2066
def bits2067 : ℕ := eval% primeBits 8192 16932864 sieveRows flagsBase
def tab2067 : ℕ := eval% bytePrefixes bits2067 0 1024
theorem raw2067 : primeBits 8192 16932864 sieveRows flagsBase=bits2067 := by decide +kernel
theorem tabs2067 : tab2067=bytePrefixes bits2067 0 1024 := by decide +kernel
def leaf2067 : CountRange 16932864 16941056 1087225 1087718 := by
  apply makeRange (bytes:=1024) (mask:=bits2067) (tab:=tab2067) _ tabs2067 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16932864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2067
def bits2068 : ℕ := eval% primeBits 8192 16941056 sieveRows flagsBase
def tab2068 : ℕ := eval% bytePrefixes bits2068 0 1024
theorem raw2068 : primeBits 8192 16941056 sieveRows flagsBase=bits2068 := by decide +kernel
theorem tabs2068 : tab2068=bytePrefixes bits2068 0 1024 := by decide +kernel
def leaf2068 : CountRange 16941056 16949248 1087718 1088227 := by
  apply makeRange (bytes:=1024) (mask:=bits2068) (tab:=tab2068) _ tabs2068 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16941056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2068
def bits2069 : ℕ := eval% primeBits 8192 16949248 sieveRows flagsBase
def tab2069 : ℕ := eval% bytePrefixes bits2069 0 1024
theorem raw2069 : primeBits 8192 16949248 sieveRows flagsBase=bits2069 := by decide +kernel
theorem tabs2069 : tab2069=bytePrefixes bits2069 0 1024 := by decide +kernel
def leaf2069 : CountRange 16949248 16957440 1088227 1088753 := by
  apply makeRange (bytes:=1024) (mask:=bits2069) (tab:=tab2069) _ tabs2069 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16949248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2069
def bits2070 : ℕ := eval% primeBits 8192 16957440 sieveRows flagsBase
def tab2070 : ℕ := eval% bytePrefixes bits2070 0 1024
theorem raw2070 : primeBits 8192 16957440 sieveRows flagsBase=bits2070 := by decide +kernel
theorem tabs2070 : tab2070=bytePrefixes bits2070 0 1024 := by decide +kernel
def leaf2070 : CountRange 16957440 16965632 1088753 1089246 := by
  apply makeRange (bytes:=1024) (mask:=bits2070) (tab:=tab2070) _ tabs2070 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16957440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2070
def bits2071 : ℕ := eval% primeBits 8192 16965632 sieveRows flagsBase
def tab2071 : ℕ := eval% bytePrefixes bits2071 0 1024
theorem raw2071 : primeBits 8192 16965632 sieveRows flagsBase=bits2071 := by decide +kernel
theorem tabs2071 : tab2071=bytePrefixes bits2071 0 1024 := by decide +kernel
def leaf2071 : CountRange 16965632 16973824 1089246 1089738 := by
  apply makeRange (bytes:=1024) (mask:=bits2071) (tab:=tab2071) _ tabs2071 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16965632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2071
def bits2072 : ℕ := eval% primeBits 8192 16973824 sieveRows flagsBase
def tab2072 : ℕ := eval% bytePrefixes bits2072 0 1024
theorem raw2072 : primeBits 8192 16973824 sieveRows flagsBase=bits2072 := by decide +kernel
theorem tabs2072 : tab2072=bytePrefixes bits2072 0 1024 := by decide +kernel
def leaf2072 : CountRange 16973824 16982016 1089738 1090241 := by
  apply makeRange (bytes:=1024) (mask:=bits2072) (tab:=tab2072) _ tabs2072 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16973824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2072
def bits2073 : ℕ := eval% primeBits 8192 16982016 sieveRows flagsBase
def tab2073 : ℕ := eval% bytePrefixes bits2073 0 1024
theorem raw2073 : primeBits 8192 16982016 sieveRows flagsBase=bits2073 := by decide +kernel
theorem tabs2073 : tab2073=bytePrefixes bits2073 0 1024 := by decide +kernel
def leaf2073 : CountRange 16982016 16990208 1090241 1090718 := by
  apply makeRange (bytes:=1024) (mask:=bits2073) (tab:=tab2073) _ tabs2073 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16982016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2073
def bits2074 : ℕ := eval% primeBits 8192 16990208 sieveRows flagsBase
def tab2074 : ℕ := eval% bytePrefixes bits2074 0 1024
theorem raw2074 : primeBits 8192 16990208 sieveRows flagsBase=bits2074 := by decide +kernel
theorem tabs2074 : tab2074=bytePrefixes bits2074 0 1024 := by decide +kernel
def leaf2074 : CountRange 16990208 16998400 1090718 1091231 := by
  apply makeRange (bytes:=1024) (mask:=bits2074) (tab:=tab2074) _ tabs2074 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16990208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2074
def bits2075 : ℕ := eval% primeBits 8192 16998400 sieveRows flagsBase
def tab2075 : ℕ := eval% bytePrefixes bits2075 0 1024
theorem raw2075 : primeBits 8192 16998400 sieveRows flagsBase=bits2075 := by decide +kernel
theorem tabs2075 : tab2075=bytePrefixes bits2075 0 1024 := by decide +kernel
def leaf2075 : CountRange 16998400 17006592 1091231 1091713 := by
  apply makeRange (bytes:=1024) (mask:=bits2075) (tab:=tab2075) _ tabs2075 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=16998400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2075
def bits2076 : ℕ := eval% primeBits 8192 17006592 sieveRows flagsBase
def tab2076 : ℕ := eval% bytePrefixes bits2076 0 1024
theorem raw2076 : primeBits 8192 17006592 sieveRows flagsBase=bits2076 := by decide +kernel
theorem tabs2076 : tab2076=bytePrefixes bits2076 0 1024 := by decide +kernel
def leaf2076 : CountRange 17006592 17014784 1091713 1092223 := by
  apply makeRange (bytes:=1024) (mask:=bits2076) (tab:=tab2076) _ tabs2076 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17006592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2076
def bits2077 : ℕ := eval% primeBits 8192 17014784 sieveRows flagsBase
def tab2077 : ℕ := eval% bytePrefixes bits2077 0 1024
theorem raw2077 : primeBits 8192 17014784 sieveRows flagsBase=bits2077 := by decide +kernel
theorem tabs2077 : tab2077=bytePrefixes bits2077 0 1024 := by decide +kernel
def leaf2077 : CountRange 17014784 17022976 1092223 1092709 := by
  apply makeRange (bytes:=1024) (mask:=bits2077) (tab:=tab2077) _ tabs2077 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17014784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2077
def bits2078 : ℕ := eval% primeBits 8192 17022976 sieveRows flagsBase
def tab2078 : ℕ := eval% bytePrefixes bits2078 0 1024
theorem raw2078 : primeBits 8192 17022976 sieveRows flagsBase=bits2078 := by decide +kernel
theorem tabs2078 : tab2078=bytePrefixes bits2078 0 1024 := by decide +kernel
def leaf2078 : CountRange 17022976 17031168 1092709 1093223 := by
  apply makeRange (bytes:=1024) (mask:=bits2078) (tab:=tab2078) _ tabs2078 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17022976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2078
def bits2079 : ℕ := eval% primeBits 8192 17031168 sieveRows flagsBase
def tab2079 : ℕ := eval% bytePrefixes bits2079 0 1024
theorem raw2079 : primeBits 8192 17031168 sieveRows flagsBase=bits2079 := by decide +kernel
theorem tabs2079 : tab2079=bytePrefixes bits2079 0 1024 := by decide +kernel
def leaf2079 : CountRange 17031168 17039360 1093223 1093705 := by
  apply makeRange (bytes:=1024) (mask:=bits2079) (tab:=tab2079) _ tabs2079 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17031168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2079
def group64 : CountRange 16777216 17039360 1077871 1093705 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2048 leaf2049) (joinRange leaf2050 leaf2051)) (joinRange (joinRange leaf2052 leaf2053) (joinRange leaf2054 leaf2055))) (joinRange (joinRange (joinRange leaf2056 leaf2057) (joinRange leaf2058 leaf2059)) (joinRange (joinRange leaf2060 leaf2061) (joinRange leaf2062 leaf2063)))) (joinRange (joinRange (joinRange (joinRange leaf2064 leaf2065) (joinRange leaf2066 leaf2067)) (joinRange (joinRange leaf2068 leaf2069) (joinRange leaf2070 leaf2071))) (joinRange (joinRange (joinRange leaf2072 leaf2073) (joinRange leaf2074 leaf2075)) (joinRange (joinRange leaf2076 leaf2077) (joinRange leaf2078 leaf2079)))))
end FiroozCount.R11
