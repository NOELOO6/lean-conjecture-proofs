import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2112 : ℕ := eval% primeBits 8192 17301504 sieveRows flagsBase
def tab2112 : ℕ := eval% bytePrefixes bits2112 0 1024
theorem raw2112 : primeBits 8192 17301504 sieveRows flagsBase=bits2112 := by decide +kernel
theorem tabs2112 : tab2112=bytePrefixes bits2112 0 1024 := by decide +kernel
def leaf2112 : CountRange 17301504 17309696 1109376 1109871 := by
  apply makeRange (bytes:=1024) (mask:=bits2112) (tab:=tab2112) _ tabs2112 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17301504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2112
def bits2113 : ℕ := eval% primeBits 8192 17309696 sieveRows flagsBase
def tab2113 : ℕ := eval% bytePrefixes bits2113 0 1024
theorem raw2113 : primeBits 8192 17309696 sieveRows flagsBase=bits2113 := by decide +kernel
theorem tabs2113 : tab2113=bytePrefixes bits2113 0 1024 := by decide +kernel
def leaf2113 : CountRange 17309696 17317888 1109871 1110374 := by
  apply makeRange (bytes:=1024) (mask:=bits2113) (tab:=tab2113) _ tabs2113 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17309696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2113
def bits2114 : ℕ := eval% primeBits 8192 17317888 sieveRows flagsBase
def tab2114 : ℕ := eval% bytePrefixes bits2114 0 1024
theorem raw2114 : primeBits 8192 17317888 sieveRows flagsBase=bits2114 := by decide +kernel
theorem tabs2114 : tab2114=bytePrefixes bits2114 0 1024 := by decide +kernel
def leaf2114 : CountRange 17317888 17326080 1110374 1110900 := by
  apply makeRange (bytes:=1024) (mask:=bits2114) (tab:=tab2114) _ tabs2114 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17317888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2114
def bits2115 : ℕ := eval% primeBits 8192 17326080 sieveRows flagsBase
def tab2115 : ℕ := eval% bytePrefixes bits2115 0 1024
theorem raw2115 : primeBits 8192 17326080 sieveRows flagsBase=bits2115 := by decide +kernel
theorem tabs2115 : tab2115=bytePrefixes bits2115 0 1024 := by decide +kernel
def leaf2115 : CountRange 17326080 17334272 1110900 1111405 := by
  apply makeRange (bytes:=1024) (mask:=bits2115) (tab:=tab2115) _ tabs2115 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17326080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2115
def bits2116 : ℕ := eval% primeBits 8192 17334272 sieveRows flagsBase
def tab2116 : ℕ := eval% bytePrefixes bits2116 0 1024
theorem raw2116 : primeBits 8192 17334272 sieveRows flagsBase=bits2116 := by decide +kernel
theorem tabs2116 : tab2116=bytePrefixes bits2116 0 1024 := by decide +kernel
def leaf2116 : CountRange 17334272 17342464 1111405 1111895 := by
  apply makeRange (bytes:=1024) (mask:=bits2116) (tab:=tab2116) _ tabs2116 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17334272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2116
def bits2117 : ℕ := eval% primeBits 8192 17342464 sieveRows flagsBase
def tab2117 : ℕ := eval% bytePrefixes bits2117 0 1024
theorem raw2117 : primeBits 8192 17342464 sieveRows flagsBase=bits2117 := by decide +kernel
theorem tabs2117 : tab2117=bytePrefixes bits2117 0 1024 := by decide +kernel
def leaf2117 : CountRange 17342464 17350656 1111895 1112368 := by
  apply makeRange (bytes:=1024) (mask:=bits2117) (tab:=tab2117) _ tabs2117 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17342464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2117
def bits2118 : ℕ := eval% primeBits 8192 17350656 sieveRows flagsBase
def tab2118 : ℕ := eval% bytePrefixes bits2118 0 1024
theorem raw2118 : primeBits 8192 17350656 sieveRows flagsBase=bits2118 := by decide +kernel
theorem tabs2118 : tab2118=bytePrefixes bits2118 0 1024 := by decide +kernel
def leaf2118 : CountRange 17350656 17358848 1112368 1112855 := by
  apply makeRange (bytes:=1024) (mask:=bits2118) (tab:=tab2118) _ tabs2118 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17350656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2118
def bits2119 : ℕ := eval% primeBits 8192 17358848 sieveRows flagsBase
def tab2119 : ℕ := eval% bytePrefixes bits2119 0 1024
theorem raw2119 : primeBits 8192 17358848 sieveRows flagsBase=bits2119 := by decide +kernel
theorem tabs2119 : tab2119=bytePrefixes bits2119 0 1024 := by decide +kernel
def leaf2119 : CountRange 17358848 17367040 1112855 1113334 := by
  apply makeRange (bytes:=1024) (mask:=bits2119) (tab:=tab2119) _ tabs2119 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17358848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2119
def bits2120 : ℕ := eval% primeBits 8192 17367040 sieveRows flagsBase
def tab2120 : ℕ := eval% bytePrefixes bits2120 0 1024
theorem raw2120 : primeBits 8192 17367040 sieveRows flagsBase=bits2120 := by decide +kernel
theorem tabs2120 : tab2120=bytePrefixes bits2120 0 1024 := by decide +kernel
def leaf2120 : CountRange 17367040 17375232 1113334 1113826 := by
  apply makeRange (bytes:=1024) (mask:=bits2120) (tab:=tab2120) _ tabs2120 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17367040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2120
def bits2121 : ℕ := eval% primeBits 8192 17375232 sieveRows flagsBase
def tab2121 : ℕ := eval% bytePrefixes bits2121 0 1024
theorem raw2121 : primeBits 8192 17375232 sieveRows flagsBase=bits2121 := by decide +kernel
theorem tabs2121 : tab2121=bytePrefixes bits2121 0 1024 := by decide +kernel
def leaf2121 : CountRange 17375232 17383424 1113826 1114318 := by
  apply makeRange (bytes:=1024) (mask:=bits2121) (tab:=tab2121) _ tabs2121 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17375232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2121
def bits2122 : ℕ := eval% primeBits 8192 17383424 sieveRows flagsBase
def tab2122 : ℕ := eval% bytePrefixes bits2122 0 1024
theorem raw2122 : primeBits 8192 17383424 sieveRows flagsBase=bits2122 := by decide +kernel
theorem tabs2122 : tab2122=bytePrefixes bits2122 0 1024 := by decide +kernel
def leaf2122 : CountRange 17383424 17391616 1114318 1114812 := by
  apply makeRange (bytes:=1024) (mask:=bits2122) (tab:=tab2122) _ tabs2122 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17383424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2122
def bits2123 : ℕ := eval% primeBits 8192 17391616 sieveRows flagsBase
def tab2123 : ℕ := eval% bytePrefixes bits2123 0 1024
theorem raw2123 : primeBits 8192 17391616 sieveRows flagsBase=bits2123 := by decide +kernel
theorem tabs2123 : tab2123=bytePrefixes bits2123 0 1024 := by decide +kernel
def leaf2123 : CountRange 17391616 17399808 1114812 1115310 := by
  apply makeRange (bytes:=1024) (mask:=bits2123) (tab:=tab2123) _ tabs2123 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17391616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2123
def bits2124 : ℕ := eval% primeBits 8192 17399808 sieveRows flagsBase
def tab2124 : ℕ := eval% bytePrefixes bits2124 0 1024
theorem raw2124 : primeBits 8192 17399808 sieveRows flagsBase=bits2124 := by decide +kernel
theorem tabs2124 : tab2124=bytePrefixes bits2124 0 1024 := by decide +kernel
def leaf2124 : CountRange 17399808 17408000 1115310 1115821 := by
  apply makeRange (bytes:=1024) (mask:=bits2124) (tab:=tab2124) _ tabs2124 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17399808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2124
def bits2125 : ℕ := eval% primeBits 8192 17408000 sieveRows flagsBase
def tab2125 : ℕ := eval% bytePrefixes bits2125 0 1024
theorem raw2125 : primeBits 8192 17408000 sieveRows flagsBase=bits2125 := by decide +kernel
theorem tabs2125 : tab2125=bytePrefixes bits2125 0 1024 := by decide +kernel
def leaf2125 : CountRange 17408000 17416192 1115821 1116338 := by
  apply makeRange (bytes:=1024) (mask:=bits2125) (tab:=tab2125) _ tabs2125 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17408000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2125
def bits2126 : ℕ := eval% primeBits 8192 17416192 sieveRows flagsBase
def tab2126 : ℕ := eval% bytePrefixes bits2126 0 1024
theorem raw2126 : primeBits 8192 17416192 sieveRows flagsBase=bits2126 := by decide +kernel
theorem tabs2126 : tab2126=bytePrefixes bits2126 0 1024 := by decide +kernel
def leaf2126 : CountRange 17416192 17424384 1116338 1116828 := by
  apply makeRange (bytes:=1024) (mask:=bits2126) (tab:=tab2126) _ tabs2126 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17416192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2126
def bits2127 : ℕ := eval% primeBits 8192 17424384 sieveRows flagsBase
def tab2127 : ℕ := eval% bytePrefixes bits2127 0 1024
theorem raw2127 : primeBits 8192 17424384 sieveRows flagsBase=bits2127 := by decide +kernel
theorem tabs2127 : tab2127=bytePrefixes bits2127 0 1024 := by decide +kernel
def leaf2127 : CountRange 17424384 17432576 1116828 1117304 := by
  apply makeRange (bytes:=1024) (mask:=bits2127) (tab:=tab2127) _ tabs2127 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17424384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2127
def bits2128 : ℕ := eval% primeBits 8192 17432576 sieveRows flagsBase
def tab2128 : ℕ := eval% bytePrefixes bits2128 0 1024
theorem raw2128 : primeBits 8192 17432576 sieveRows flagsBase=bits2128 := by decide +kernel
theorem tabs2128 : tab2128=bytePrefixes bits2128 0 1024 := by decide +kernel
def leaf2128 : CountRange 17432576 17440768 1117304 1117790 := by
  apply makeRange (bytes:=1024) (mask:=bits2128) (tab:=tab2128) _ tabs2128 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17432576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2128
def bits2129 : ℕ := eval% primeBits 8192 17440768 sieveRows flagsBase
def tab2129 : ℕ := eval% bytePrefixes bits2129 0 1024
theorem raw2129 : primeBits 8192 17440768 sieveRows flagsBase=bits2129 := by decide +kernel
theorem tabs2129 : tab2129=bytePrefixes bits2129 0 1024 := by decide +kernel
def leaf2129 : CountRange 17440768 17448960 1117790 1118299 := by
  apply makeRange (bytes:=1024) (mask:=bits2129) (tab:=tab2129) _ tabs2129 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17440768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2129
def bits2130 : ℕ := eval% primeBits 8192 17448960 sieveRows flagsBase
def tab2130 : ℕ := eval% bytePrefixes bits2130 0 1024
theorem raw2130 : primeBits 8192 17448960 sieveRows flagsBase=bits2130 := by decide +kernel
theorem tabs2130 : tab2130=bytePrefixes bits2130 0 1024 := by decide +kernel
def leaf2130 : CountRange 17448960 17457152 1118299 1118771 := by
  apply makeRange (bytes:=1024) (mask:=bits2130) (tab:=tab2130) _ tabs2130 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17448960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2130
def bits2131 : ℕ := eval% primeBits 8192 17457152 sieveRows flagsBase
def tab2131 : ℕ := eval% bytePrefixes bits2131 0 1024
theorem raw2131 : primeBits 8192 17457152 sieveRows flagsBase=bits2131 := by decide +kernel
theorem tabs2131 : tab2131=bytePrefixes bits2131 0 1024 := by decide +kernel
def leaf2131 : CountRange 17457152 17465344 1118771 1119253 := by
  apply makeRange (bytes:=1024) (mask:=bits2131) (tab:=tab2131) _ tabs2131 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17457152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2131
def bits2132 : ℕ := eval% primeBits 8192 17465344 sieveRows flagsBase
def tab2132 : ℕ := eval% bytePrefixes bits2132 0 1024
theorem raw2132 : primeBits 8192 17465344 sieveRows flagsBase=bits2132 := by decide +kernel
theorem tabs2132 : tab2132=bytePrefixes bits2132 0 1024 := by decide +kernel
def leaf2132 : CountRange 17465344 17473536 1119253 1119756 := by
  apply makeRange (bytes:=1024) (mask:=bits2132) (tab:=tab2132) _ tabs2132 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17465344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2132
def bits2133 : ℕ := eval% primeBits 8192 17473536 sieveRows flagsBase
def tab2133 : ℕ := eval% bytePrefixes bits2133 0 1024
theorem raw2133 : primeBits 8192 17473536 sieveRows flagsBase=bits2133 := by decide +kernel
theorem tabs2133 : tab2133=bytePrefixes bits2133 0 1024 := by decide +kernel
def leaf2133 : CountRange 17473536 17481728 1119756 1120278 := by
  apply makeRange (bytes:=1024) (mask:=bits2133) (tab:=tab2133) _ tabs2133 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17473536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2133
def bits2134 : ℕ := eval% primeBits 8192 17481728 sieveRows flagsBase
def tab2134 : ℕ := eval% bytePrefixes bits2134 0 1024
theorem raw2134 : primeBits 8192 17481728 sieveRows flagsBase=bits2134 := by decide +kernel
theorem tabs2134 : tab2134=bytePrefixes bits2134 0 1024 := by decide +kernel
def leaf2134 : CountRange 17481728 17489920 1120278 1120770 := by
  apply makeRange (bytes:=1024) (mask:=bits2134) (tab:=tab2134) _ tabs2134 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17481728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2134
def bits2135 : ℕ := eval% primeBits 8192 17489920 sieveRows flagsBase
def tab2135 : ℕ := eval% bytePrefixes bits2135 0 1024
theorem raw2135 : primeBits 8192 17489920 sieveRows flagsBase=bits2135 := by decide +kernel
theorem tabs2135 : tab2135=bytePrefixes bits2135 0 1024 := by decide +kernel
def leaf2135 : CountRange 17489920 17498112 1120770 1121271 := by
  apply makeRange (bytes:=1024) (mask:=bits2135) (tab:=tab2135) _ tabs2135 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17489920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2135
def bits2136 : ℕ := eval% primeBits 8192 17498112 sieveRows flagsBase
def tab2136 : ℕ := eval% bytePrefixes bits2136 0 1024
theorem raw2136 : primeBits 8192 17498112 sieveRows flagsBase=bits2136 := by decide +kernel
theorem tabs2136 : tab2136=bytePrefixes bits2136 0 1024 := by decide +kernel
def leaf2136 : CountRange 17498112 17506304 1121271 1121797 := by
  apply makeRange (bytes:=1024) (mask:=bits2136) (tab:=tab2136) _ tabs2136 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17498112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2136
def bits2137 : ℕ := eval% primeBits 8192 17506304 sieveRows flagsBase
def tab2137 : ℕ := eval% bytePrefixes bits2137 0 1024
theorem raw2137 : primeBits 8192 17506304 sieveRows flagsBase=bits2137 := by decide +kernel
theorem tabs2137 : tab2137=bytePrefixes bits2137 0 1024 := by decide +kernel
def leaf2137 : CountRange 17506304 17514496 1121797 1122274 := by
  apply makeRange (bytes:=1024) (mask:=bits2137) (tab:=tab2137) _ tabs2137 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17506304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2137
def bits2138 : ℕ := eval% primeBits 8192 17514496 sieveRows flagsBase
def tab2138 : ℕ := eval% bytePrefixes bits2138 0 1024
theorem raw2138 : primeBits 8192 17514496 sieveRows flagsBase=bits2138 := by decide +kernel
theorem tabs2138 : tab2138=bytePrefixes bits2138 0 1024 := by decide +kernel
def leaf2138 : CountRange 17514496 17522688 1122274 1122748 := by
  apply makeRange (bytes:=1024) (mask:=bits2138) (tab:=tab2138) _ tabs2138 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17514496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2138
def bits2139 : ℕ := eval% primeBits 8192 17522688 sieveRows flagsBase
def tab2139 : ℕ := eval% bytePrefixes bits2139 0 1024
theorem raw2139 : primeBits 8192 17522688 sieveRows flagsBase=bits2139 := by decide +kernel
theorem tabs2139 : tab2139=bytePrefixes bits2139 0 1024 := by decide +kernel
def leaf2139 : CountRange 17522688 17530880 1122748 1123240 := by
  apply makeRange (bytes:=1024) (mask:=bits2139) (tab:=tab2139) _ tabs2139 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17522688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2139
def bits2140 : ℕ := eval% primeBits 8192 17530880 sieveRows flagsBase
def tab2140 : ℕ := eval% bytePrefixes bits2140 0 1024
theorem raw2140 : primeBits 8192 17530880 sieveRows flagsBase=bits2140 := by decide +kernel
theorem tabs2140 : tab2140=bytePrefixes bits2140 0 1024 := by decide +kernel
def leaf2140 : CountRange 17530880 17539072 1123240 1123726 := by
  apply makeRange (bytes:=1024) (mask:=bits2140) (tab:=tab2140) _ tabs2140 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17530880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2140
def bits2141 : ℕ := eval% primeBits 8192 17539072 sieveRows flagsBase
def tab2141 : ℕ := eval% bytePrefixes bits2141 0 1024
theorem raw2141 : primeBits 8192 17539072 sieveRows flagsBase=bits2141 := by decide +kernel
theorem tabs2141 : tab2141=bytePrefixes bits2141 0 1024 := by decide +kernel
def leaf2141 : CountRange 17539072 17547264 1123726 1124232 := by
  apply makeRange (bytes:=1024) (mask:=bits2141) (tab:=tab2141) _ tabs2141 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17539072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2141
def bits2142 : ℕ := eval% primeBits 8192 17547264 sieveRows flagsBase
def tab2142 : ℕ := eval% bytePrefixes bits2142 0 1024
theorem raw2142 : primeBits 8192 17547264 sieveRows flagsBase=bits2142 := by decide +kernel
theorem tabs2142 : tab2142=bytePrefixes bits2142 0 1024 := by decide +kernel
def leaf2142 : CountRange 17547264 17555456 1124232 1124730 := by
  apply makeRange (bytes:=1024) (mask:=bits2142) (tab:=tab2142) _ tabs2142 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17547264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2142
def bits2143 : ℕ := eval% primeBits 8192 17555456 sieveRows flagsBase
def tab2143 : ℕ := eval% bytePrefixes bits2143 0 1024
theorem raw2143 : primeBits 8192 17555456 sieveRows flagsBase=bits2143 := by decide +kernel
theorem tabs2143 : tab2143=bytePrefixes bits2143 0 1024 := by decide +kernel
def leaf2143 : CountRange 17555456 17563648 1124730 1125209 := by
  apply makeRange (bytes:=1024) (mask:=bits2143) (tab:=tab2143) _ tabs2143 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17555456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2143
def group66 : CountRange 17301504 17563648 1109376 1125209 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2112 leaf2113) (joinRange leaf2114 leaf2115)) (joinRange (joinRange leaf2116 leaf2117) (joinRange leaf2118 leaf2119))) (joinRange (joinRange (joinRange leaf2120 leaf2121) (joinRange leaf2122 leaf2123)) (joinRange (joinRange leaf2124 leaf2125) (joinRange leaf2126 leaf2127)))) (joinRange (joinRange (joinRange (joinRange leaf2128 leaf2129) (joinRange leaf2130 leaf2131)) (joinRange (joinRange leaf2132 leaf2133) (joinRange leaf2134 leaf2135))) (joinRange (joinRange (joinRange leaf2136 leaf2137) (joinRange leaf2138 leaf2139)) (joinRange (joinRange leaf2140 leaf2141) (joinRange leaf2142 leaf2143)))))
end FiroozCount.R11
