import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2080 : ℕ := eval% primeBits 8192 17039360 sieveRows flagsBase
def tab2080 : ℕ := eval% bytePrefixes bits2080 0 1024
theorem raw2080 : primeBits 8192 17039360 sieveRows flagsBase=bits2080 := by decide +kernel
theorem tabs2080 : tab2080=bytePrefixes bits2080 0 1024 := by decide +kernel
def leaf2080 : CountRange 17039360 17047552 1093705 1094189 := by
  apply makeRange (bytes:=1024) (mask:=bits2080) (tab:=tab2080) _ tabs2080 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17039360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2080
def bits2081 : ℕ := eval% primeBits 8192 17047552 sieveRows flagsBase
def tab2081 : ℕ := eval% bytePrefixes bits2081 0 1024
theorem raw2081 : primeBits 8192 17047552 sieveRows flagsBase=bits2081 := by decide +kernel
theorem tabs2081 : tab2081=bytePrefixes bits2081 0 1024 := by decide +kernel
def leaf2081 : CountRange 17047552 17055744 1094189 1094650 := by
  apply makeRange (bytes:=1024) (mask:=bits2081) (tab:=tab2081) _ tabs2081 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17047552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2081
def bits2082 : ℕ := eval% primeBits 8192 17055744 sieveRows flagsBase
def tab2082 : ℕ := eval% bytePrefixes bits2082 0 1024
theorem raw2082 : primeBits 8192 17055744 sieveRows flagsBase=bits2082 := by decide +kernel
theorem tabs2082 : tab2082=bytePrefixes bits2082 0 1024 := by decide +kernel
def leaf2082 : CountRange 17055744 17063936 1094650 1095163 := by
  apply makeRange (bytes:=1024) (mask:=bits2082) (tab:=tab2082) _ tabs2082 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17055744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2082
def bits2083 : ℕ := eval% primeBits 8192 17063936 sieveRows flagsBase
def tab2083 : ℕ := eval% bytePrefixes bits2083 0 1024
theorem raw2083 : primeBits 8192 17063936 sieveRows flagsBase=bits2083 := by decide +kernel
theorem tabs2083 : tab2083=bytePrefixes bits2083 0 1024 := by decide +kernel
def leaf2083 : CountRange 17063936 17072128 1095163 1095675 := by
  apply makeRange (bytes:=1024) (mask:=bits2083) (tab:=tab2083) _ tabs2083 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17063936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2083
def bits2084 : ℕ := eval% primeBits 8192 17072128 sieveRows flagsBase
def tab2084 : ℕ := eval% bytePrefixes bits2084 0 1024
theorem raw2084 : primeBits 8192 17072128 sieveRows flagsBase=bits2084 := by decide +kernel
theorem tabs2084 : tab2084=bytePrefixes bits2084 0 1024 := by decide +kernel
def leaf2084 : CountRange 17072128 17080320 1095675 1096167 := by
  apply makeRange (bytes:=1024) (mask:=bits2084) (tab:=tab2084) _ tabs2084 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17072128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2084
def bits2085 : ℕ := eval% primeBits 8192 17080320 sieveRows flagsBase
def tab2085 : ℕ := eval% bytePrefixes bits2085 0 1024
theorem raw2085 : primeBits 8192 17080320 sieveRows flagsBase=bits2085 := by decide +kernel
theorem tabs2085 : tab2085=bytePrefixes bits2085 0 1024 := by decide +kernel
def leaf2085 : CountRange 17080320 17088512 1096167 1096641 := by
  apply makeRange (bytes:=1024) (mask:=bits2085) (tab:=tab2085) _ tabs2085 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17080320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2085
def bits2086 : ℕ := eval% primeBits 8192 17088512 sieveRows flagsBase
def tab2086 : ℕ := eval% bytePrefixes bits2086 0 1024
theorem raw2086 : primeBits 8192 17088512 sieveRows flagsBase=bits2086 := by decide +kernel
theorem tabs2086 : tab2086=bytePrefixes bits2086 0 1024 := by decide +kernel
def leaf2086 : CountRange 17088512 17096704 1096641 1097154 := by
  apply makeRange (bytes:=1024) (mask:=bits2086) (tab:=tab2086) _ tabs2086 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17088512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2086
def bits2087 : ℕ := eval% primeBits 8192 17096704 sieveRows flagsBase
def tab2087 : ℕ := eval% bytePrefixes bits2087 0 1024
theorem raw2087 : primeBits 8192 17096704 sieveRows flagsBase=bits2087 := by decide +kernel
theorem tabs2087 : tab2087=bytePrefixes bits2087 0 1024 := by decide +kernel
def leaf2087 : CountRange 17096704 17104896 1097154 1097638 := by
  apply makeRange (bytes:=1024) (mask:=bits2087) (tab:=tab2087) _ tabs2087 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17096704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2087
def bits2088 : ℕ := eval% primeBits 8192 17104896 sieveRows flagsBase
def tab2088 : ℕ := eval% bytePrefixes bits2088 0 1024
theorem raw2088 : primeBits 8192 17104896 sieveRows flagsBase=bits2088 := by decide +kernel
theorem tabs2088 : tab2088=bytePrefixes bits2088 0 1024 := by decide +kernel
def leaf2088 : CountRange 17104896 17113088 1097638 1098123 := by
  apply makeRange (bytes:=1024) (mask:=bits2088) (tab:=tab2088) _ tabs2088 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17104896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2088
def bits2089 : ℕ := eval% primeBits 8192 17113088 sieveRows flagsBase
def tab2089 : ℕ := eval% bytePrefixes bits2089 0 1024
theorem raw2089 : primeBits 8192 17113088 sieveRows flagsBase=bits2089 := by decide +kernel
theorem tabs2089 : tab2089=bytePrefixes bits2089 0 1024 := by decide +kernel
def leaf2089 : CountRange 17113088 17121280 1098123 1098616 := by
  apply makeRange (bytes:=1024) (mask:=bits2089) (tab:=tab2089) _ tabs2089 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17113088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2089
def bits2090 : ℕ := eval% primeBits 8192 17121280 sieveRows flagsBase
def tab2090 : ℕ := eval% bytePrefixes bits2090 0 1024
theorem raw2090 : primeBits 8192 17121280 sieveRows flagsBase=bits2090 := by decide +kernel
theorem tabs2090 : tab2090=bytePrefixes bits2090 0 1024 := by decide +kernel
def leaf2090 : CountRange 17121280 17129472 1098616 1099108 := by
  apply makeRange (bytes:=1024) (mask:=bits2090) (tab:=tab2090) _ tabs2090 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17121280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2090
def bits2091 : ℕ := eval% primeBits 8192 17129472 sieveRows flagsBase
def tab2091 : ℕ := eval% bytePrefixes bits2091 0 1024
theorem raw2091 : primeBits 8192 17129472 sieveRows flagsBase=bits2091 := by decide +kernel
theorem tabs2091 : tab2091=bytePrefixes bits2091 0 1024 := by decide +kernel
def leaf2091 : CountRange 17129472 17137664 1099108 1099601 := by
  apply makeRange (bytes:=1024) (mask:=bits2091) (tab:=tab2091) _ tabs2091 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17129472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2091
def bits2092 : ℕ := eval% primeBits 8192 17137664 sieveRows flagsBase
def tab2092 : ℕ := eval% bytePrefixes bits2092 0 1024
theorem raw2092 : primeBits 8192 17137664 sieveRows flagsBase=bits2092 := by decide +kernel
theorem tabs2092 : tab2092=bytePrefixes bits2092 0 1024 := by decide +kernel
def leaf2092 : CountRange 17137664 17145856 1099601 1100081 := by
  apply makeRange (bytes:=1024) (mask:=bits2092) (tab:=tab2092) _ tabs2092 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17137664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2092
def bits2093 : ℕ := eval% primeBits 8192 17145856 sieveRows flagsBase
def tab2093 : ℕ := eval% bytePrefixes bits2093 0 1024
theorem raw2093 : primeBits 8192 17145856 sieveRows flagsBase=bits2093 := by decide +kernel
theorem tabs2093 : tab2093=bytePrefixes bits2093 0 1024 := by decide +kernel
def leaf2093 : CountRange 17145856 17154048 1100081 1100563 := by
  apply makeRange (bytes:=1024) (mask:=bits2093) (tab:=tab2093) _ tabs2093 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17145856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2093
def bits2094 : ℕ := eval% primeBits 8192 17154048 sieveRows flagsBase
def tab2094 : ℕ := eval% bytePrefixes bits2094 0 1024
theorem raw2094 : primeBits 8192 17154048 sieveRows flagsBase=bits2094 := by decide +kernel
theorem tabs2094 : tab2094=bytePrefixes bits2094 0 1024 := by decide +kernel
def leaf2094 : CountRange 17154048 17162240 1100563 1101052 := by
  apply makeRange (bytes:=1024) (mask:=bits2094) (tab:=tab2094) _ tabs2094 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17154048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2094
def bits2095 : ℕ := eval% primeBits 8192 17162240 sieveRows flagsBase
def tab2095 : ℕ := eval% bytePrefixes bits2095 0 1024
theorem raw2095 : primeBits 8192 17162240 sieveRows flagsBase=bits2095 := by decide +kernel
theorem tabs2095 : tab2095=bytePrefixes bits2095 0 1024 := by decide +kernel
def leaf2095 : CountRange 17162240 17170432 1101052 1101525 := by
  apply makeRange (bytes:=1024) (mask:=bits2095) (tab:=tab2095) _ tabs2095 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17162240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2095
def bits2096 : ℕ := eval% primeBits 8192 17170432 sieveRows flagsBase
def tab2096 : ℕ := eval% bytePrefixes bits2096 0 1024
theorem raw2096 : primeBits 8192 17170432 sieveRows flagsBase=bits2096 := by decide +kernel
theorem tabs2096 : tab2096=bytePrefixes bits2096 0 1024 := by decide +kernel
def leaf2096 : CountRange 17170432 17178624 1101525 1101999 := by
  apply makeRange (bytes:=1024) (mask:=bits2096) (tab:=tab2096) _ tabs2096 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17170432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2096
def bits2097 : ℕ := eval% primeBits 8192 17178624 sieveRows flagsBase
def tab2097 : ℕ := eval% bytePrefixes bits2097 0 1024
theorem raw2097 : primeBits 8192 17178624 sieveRows flagsBase=bits2097 := by decide +kernel
theorem tabs2097 : tab2097=bytePrefixes bits2097 0 1024 := by decide +kernel
def leaf2097 : CountRange 17178624 17186816 1101999 1102482 := by
  apply makeRange (bytes:=1024) (mask:=bits2097) (tab:=tab2097) _ tabs2097 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17178624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2097
def bits2098 : ℕ := eval% primeBits 8192 17186816 sieveRows flagsBase
def tab2098 : ℕ := eval% bytePrefixes bits2098 0 1024
theorem raw2098 : primeBits 8192 17186816 sieveRows flagsBase=bits2098 := by decide +kernel
theorem tabs2098 : tab2098=bytePrefixes bits2098 0 1024 := by decide +kernel
def leaf2098 : CountRange 17186816 17195008 1102482 1102972 := by
  apply makeRange (bytes:=1024) (mask:=bits2098) (tab:=tab2098) _ tabs2098 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17186816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2098
def bits2099 : ℕ := eval% primeBits 8192 17195008 sieveRows flagsBase
def tab2099 : ℕ := eval% bytePrefixes bits2099 0 1024
theorem raw2099 : primeBits 8192 17195008 sieveRows flagsBase=bits2099 := by decide +kernel
theorem tabs2099 : tab2099=bytePrefixes bits2099 0 1024 := by decide +kernel
def leaf2099 : CountRange 17195008 17203200 1102972 1103454 := by
  apply makeRange (bytes:=1024) (mask:=bits2099) (tab:=tab2099) _ tabs2099 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17195008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2099
def bits2100 : ℕ := eval% primeBits 8192 17203200 sieveRows flagsBase
def tab2100 : ℕ := eval% bytePrefixes bits2100 0 1024
theorem raw2100 : primeBits 8192 17203200 sieveRows flagsBase=bits2100 := by decide +kernel
theorem tabs2100 : tab2100=bytePrefixes bits2100 0 1024 := by decide +kernel
def leaf2100 : CountRange 17203200 17211392 1103454 1103941 := by
  apply makeRange (bytes:=1024) (mask:=bits2100) (tab:=tab2100) _ tabs2100 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17203200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2100
def bits2101 : ℕ := eval% primeBits 8192 17211392 sieveRows flagsBase
def tab2101 : ℕ := eval% bytePrefixes bits2101 0 1024
theorem raw2101 : primeBits 8192 17211392 sieveRows flagsBase=bits2101 := by decide +kernel
theorem tabs2101 : tab2101=bytePrefixes bits2101 0 1024 := by decide +kernel
def leaf2101 : CountRange 17211392 17219584 1103941 1104424 := by
  apply makeRange (bytes:=1024) (mask:=bits2101) (tab:=tab2101) _ tabs2101 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17211392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2101
def bits2102 : ℕ := eval% primeBits 8192 17219584 sieveRows flagsBase
def tab2102 : ℕ := eval% bytePrefixes bits2102 0 1024
theorem raw2102 : primeBits 8192 17219584 sieveRows flagsBase=bits2102 := by decide +kernel
theorem tabs2102 : tab2102=bytePrefixes bits2102 0 1024 := by decide +kernel
def leaf2102 : CountRange 17219584 17227776 1104424 1104913 := by
  apply makeRange (bytes:=1024) (mask:=bits2102) (tab:=tab2102) _ tabs2102 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17219584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2102
def bits2103 : ℕ := eval% primeBits 8192 17227776 sieveRows flagsBase
def tab2103 : ℕ := eval% bytePrefixes bits2103 0 1024
theorem raw2103 : primeBits 8192 17227776 sieveRows flagsBase=bits2103 := by decide +kernel
theorem tabs2103 : tab2103=bytePrefixes bits2103 0 1024 := by decide +kernel
def leaf2103 : CountRange 17227776 17235968 1104913 1105436 := by
  apply makeRange (bytes:=1024) (mask:=bits2103) (tab:=tab2103) _ tabs2103 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17227776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2103
def bits2104 : ℕ := eval% primeBits 8192 17235968 sieveRows flagsBase
def tab2104 : ℕ := eval% bytePrefixes bits2104 0 1024
theorem raw2104 : primeBits 8192 17235968 sieveRows flagsBase=bits2104 := by decide +kernel
theorem tabs2104 : tab2104=bytePrefixes bits2104 0 1024 := by decide +kernel
def leaf2104 : CountRange 17235968 17244160 1105436 1105928 := by
  apply makeRange (bytes:=1024) (mask:=bits2104) (tab:=tab2104) _ tabs2104 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17235968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2104
def bits2105 : ℕ := eval% primeBits 8192 17244160 sieveRows flagsBase
def tab2105 : ℕ := eval% bytePrefixes bits2105 0 1024
theorem raw2105 : primeBits 8192 17244160 sieveRows flagsBase=bits2105 := by decide +kernel
theorem tabs2105 : tab2105=bytePrefixes bits2105 0 1024 := by decide +kernel
def leaf2105 : CountRange 17244160 17252352 1105928 1106399 := by
  apply makeRange (bytes:=1024) (mask:=bits2105) (tab:=tab2105) _ tabs2105 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17244160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2105
def bits2106 : ℕ := eval% primeBits 8192 17252352 sieveRows flagsBase
def tab2106 : ℕ := eval% bytePrefixes bits2106 0 1024
theorem raw2106 : primeBits 8192 17252352 sieveRows flagsBase=bits2106 := by decide +kernel
theorem tabs2106 : tab2106=bytePrefixes bits2106 0 1024 := by decide +kernel
def leaf2106 : CountRange 17252352 17260544 1106399 1106898 := by
  apply makeRange (bytes:=1024) (mask:=bits2106) (tab:=tab2106) _ tabs2106 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17252352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2106
def bits2107 : ℕ := eval% primeBits 8192 17260544 sieveRows flagsBase
def tab2107 : ℕ := eval% bytePrefixes bits2107 0 1024
theorem raw2107 : primeBits 8192 17260544 sieveRows flagsBase=bits2107 := by decide +kernel
theorem tabs2107 : tab2107=bytePrefixes bits2107 0 1024 := by decide +kernel
def leaf2107 : CountRange 17260544 17268736 1106898 1107377 := by
  apply makeRange (bytes:=1024) (mask:=bits2107) (tab:=tab2107) _ tabs2107 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17260544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2107
def bits2108 : ℕ := eval% primeBits 8192 17268736 sieveRows flagsBase
def tab2108 : ℕ := eval% bytePrefixes bits2108 0 1024
theorem raw2108 : primeBits 8192 17268736 sieveRows flagsBase=bits2108 := by decide +kernel
theorem tabs2108 : tab2108=bytePrefixes bits2108 0 1024 := by decide +kernel
def leaf2108 : CountRange 17268736 17276928 1107377 1107871 := by
  apply makeRange (bytes:=1024) (mask:=bits2108) (tab:=tab2108) _ tabs2108 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17268736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2108
def bits2109 : ℕ := eval% primeBits 8192 17276928 sieveRows flagsBase
def tab2109 : ℕ := eval% bytePrefixes bits2109 0 1024
theorem raw2109 : primeBits 8192 17276928 sieveRows flagsBase=bits2109 := by decide +kernel
theorem tabs2109 : tab2109=bytePrefixes bits2109 0 1024 := by decide +kernel
def leaf2109 : CountRange 17276928 17285120 1107871 1108370 := by
  apply makeRange (bytes:=1024) (mask:=bits2109) (tab:=tab2109) _ tabs2109 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17276928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2109
def bits2110 : ℕ := eval% primeBits 8192 17285120 sieveRows flagsBase
def tab2110 : ℕ := eval% bytePrefixes bits2110 0 1024
theorem raw2110 : primeBits 8192 17285120 sieveRows flagsBase=bits2110 := by decide +kernel
theorem tabs2110 : tab2110=bytePrefixes bits2110 0 1024 := by decide +kernel
def leaf2110 : CountRange 17285120 17293312 1108370 1108873 := by
  apply makeRange (bytes:=1024) (mask:=bits2110) (tab:=tab2110) _ tabs2110 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17285120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2110
def bits2111 : ℕ := eval% primeBits 8192 17293312 sieveRows flagsBase
def tab2111 : ℕ := eval% bytePrefixes bits2111 0 1024
theorem raw2111 : primeBits 8192 17293312 sieveRows flagsBase=bits2111 := by decide +kernel
theorem tabs2111 : tab2111=bytePrefixes bits2111 0 1024 := by decide +kernel
def leaf2111 : CountRange 17293312 17301504 1108873 1109376 := by
  apply makeRange (bytes:=1024) (mask:=bits2111) (tab:=tab2111) _ tabs2111 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17293312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2111
def group65 : CountRange 17039360 17301504 1093705 1109376 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2080 leaf2081) (joinRange leaf2082 leaf2083)) (joinRange (joinRange leaf2084 leaf2085) (joinRange leaf2086 leaf2087))) (joinRange (joinRange (joinRange leaf2088 leaf2089) (joinRange leaf2090 leaf2091)) (joinRange (joinRange leaf2092 leaf2093) (joinRange leaf2094 leaf2095)))) (joinRange (joinRange (joinRange (joinRange leaf2096 leaf2097) (joinRange leaf2098 leaf2099)) (joinRange (joinRange leaf2100 leaf2101) (joinRange leaf2102 leaf2103))) (joinRange (joinRange (joinRange leaf2104 leaf2105) (joinRange leaf2106 leaf2107)) (joinRange (joinRange leaf2108 leaf2109) (joinRange leaf2110 leaf2111)))))
end FiroozCount.R11
