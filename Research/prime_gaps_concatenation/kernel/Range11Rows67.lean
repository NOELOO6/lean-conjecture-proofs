import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2144 : ℕ := eval% primeBits 8192 17563648 sieveRows flagsBase
def tab2144 : ℕ := eval% bytePrefixes bits2144 0 1024
theorem raw2144 : primeBits 8192 17563648 sieveRows flagsBase=bits2144 := by decide +kernel
theorem tabs2144 : tab2144=bytePrefixes bits2144 0 1024 := by decide +kernel
def leaf2144 : CountRange 17563648 17571840 1125209 1125715 := by
  apply makeRange (bytes:=1024) (mask:=bits2144) (tab:=tab2144) _ tabs2144 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17563648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2144
def bits2145 : ℕ := eval% primeBits 8192 17571840 sieveRows flagsBase
def tab2145 : ℕ := eval% bytePrefixes bits2145 0 1024
theorem raw2145 : primeBits 8192 17571840 sieveRows flagsBase=bits2145 := by decide +kernel
theorem tabs2145 : tab2145=bytePrefixes bits2145 0 1024 := by decide +kernel
def leaf2145 : CountRange 17571840 17580032 1125715 1126214 := by
  apply makeRange (bytes:=1024) (mask:=bits2145) (tab:=tab2145) _ tabs2145 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17571840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2145
def bits2146 : ℕ := eval% primeBits 8192 17580032 sieveRows flagsBase
def tab2146 : ℕ := eval% bytePrefixes bits2146 0 1024
theorem raw2146 : primeBits 8192 17580032 sieveRows flagsBase=bits2146 := by decide +kernel
theorem tabs2146 : tab2146=bytePrefixes bits2146 0 1024 := by decide +kernel
def leaf2146 : CountRange 17580032 17588224 1126214 1126707 := by
  apply makeRange (bytes:=1024) (mask:=bits2146) (tab:=tab2146) _ tabs2146 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17580032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2146
def bits2147 : ℕ := eval% primeBits 8192 17588224 sieveRows flagsBase
def tab2147 : ℕ := eval% bytePrefixes bits2147 0 1024
theorem raw2147 : primeBits 8192 17588224 sieveRows flagsBase=bits2147 := by decide +kernel
theorem tabs2147 : tab2147=bytePrefixes bits2147 0 1024 := by decide +kernel
def leaf2147 : CountRange 17588224 17596416 1126707 1127192 := by
  apply makeRange (bytes:=1024) (mask:=bits2147) (tab:=tab2147) _ tabs2147 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17588224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2147
def bits2148 : ℕ := eval% primeBits 8192 17596416 sieveRows flagsBase
def tab2148 : ℕ := eval% bytePrefixes bits2148 0 1024
theorem raw2148 : primeBits 8192 17596416 sieveRows flagsBase=bits2148 := by decide +kernel
theorem tabs2148 : tab2148=bytePrefixes bits2148 0 1024 := by decide +kernel
def leaf2148 : CountRange 17596416 17604608 1127192 1127664 := by
  apply makeRange (bytes:=1024) (mask:=bits2148) (tab:=tab2148) _ tabs2148 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17596416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2148
def bits2149 : ℕ := eval% primeBits 8192 17604608 sieveRows flagsBase
def tab2149 : ℕ := eval% bytePrefixes bits2149 0 1024
theorem raw2149 : primeBits 8192 17604608 sieveRows flagsBase=bits2149 := by decide +kernel
theorem tabs2149 : tab2149=bytePrefixes bits2149 0 1024 := by decide +kernel
def leaf2149 : CountRange 17604608 17612800 1127664 1128153 := by
  apply makeRange (bytes:=1024) (mask:=bits2149) (tab:=tab2149) _ tabs2149 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17604608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2149
def bits2150 : ℕ := eval% primeBits 8192 17612800 sieveRows flagsBase
def tab2150 : ℕ := eval% bytePrefixes bits2150 0 1024
theorem raw2150 : primeBits 8192 17612800 sieveRows flagsBase=bits2150 := by decide +kernel
theorem tabs2150 : tab2150=bytePrefixes bits2150 0 1024 := by decide +kernel
def leaf2150 : CountRange 17612800 17620992 1128153 1128639 := by
  apply makeRange (bytes:=1024) (mask:=bits2150) (tab:=tab2150) _ tabs2150 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17612800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2150
def bits2151 : ℕ := eval% primeBits 8192 17620992 sieveRows flagsBase
def tab2151 : ℕ := eval% bytePrefixes bits2151 0 1024
theorem raw2151 : primeBits 8192 17620992 sieveRows flagsBase=bits2151 := by decide +kernel
theorem tabs2151 : tab2151=bytePrefixes bits2151 0 1024 := by decide +kernel
def leaf2151 : CountRange 17620992 17629184 1128639 1129142 := by
  apply makeRange (bytes:=1024) (mask:=bits2151) (tab:=tab2151) _ tabs2151 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17620992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2151
def bits2152 : ℕ := eval% primeBits 8192 17629184 sieveRows flagsBase
def tab2152 : ℕ := eval% bytePrefixes bits2152 0 1024
theorem raw2152 : primeBits 8192 17629184 sieveRows flagsBase=bits2152 := by decide +kernel
theorem tabs2152 : tab2152=bytePrefixes bits2152 0 1024 := by decide +kernel
def leaf2152 : CountRange 17629184 17637376 1129142 1129644 := by
  apply makeRange (bytes:=1024) (mask:=bits2152) (tab:=tab2152) _ tabs2152 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17629184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2152
def bits2153 : ℕ := eval% primeBits 8192 17637376 sieveRows flagsBase
def tab2153 : ℕ := eval% bytePrefixes bits2153 0 1024
theorem raw2153 : primeBits 8192 17637376 sieveRows flagsBase=bits2153 := by decide +kernel
theorem tabs2153 : tab2153=bytePrefixes bits2153 0 1024 := by decide +kernel
def leaf2153 : CountRange 17637376 17645568 1129644 1130143 := by
  apply makeRange (bytes:=1024) (mask:=bits2153) (tab:=tab2153) _ tabs2153 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17637376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2153
def bits2154 : ℕ := eval% primeBits 8192 17645568 sieveRows flagsBase
def tab2154 : ℕ := eval% bytePrefixes bits2154 0 1024
theorem raw2154 : primeBits 8192 17645568 sieveRows flagsBase=bits2154 := by decide +kernel
theorem tabs2154 : tab2154=bytePrefixes bits2154 0 1024 := by decide +kernel
def leaf2154 : CountRange 17645568 17653760 1130143 1130611 := by
  apply makeRange (bytes:=1024) (mask:=bits2154) (tab:=tab2154) _ tabs2154 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17645568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2154
def bits2155 : ℕ := eval% primeBits 8192 17653760 sieveRows flagsBase
def tab2155 : ℕ := eval% bytePrefixes bits2155 0 1024
theorem raw2155 : primeBits 8192 17653760 sieveRows flagsBase=bits2155 := by decide +kernel
theorem tabs2155 : tab2155=bytePrefixes bits2155 0 1024 := by decide +kernel
def leaf2155 : CountRange 17653760 17661952 1130611 1131093 := by
  apply makeRange (bytes:=1024) (mask:=bits2155) (tab:=tab2155) _ tabs2155 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17653760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2155
def bits2156 : ℕ := eval% primeBits 8192 17661952 sieveRows flagsBase
def tab2156 : ℕ := eval% bytePrefixes bits2156 0 1024
theorem raw2156 : primeBits 8192 17661952 sieveRows flagsBase=bits2156 := by decide +kernel
theorem tabs2156 : tab2156=bytePrefixes bits2156 0 1024 := by decide +kernel
def leaf2156 : CountRange 17661952 17670144 1131093 1131570 := by
  apply makeRange (bytes:=1024) (mask:=bits2156) (tab:=tab2156) _ tabs2156 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17661952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2156
def bits2157 : ℕ := eval% primeBits 8192 17670144 sieveRows flagsBase
def tab2157 : ℕ := eval% bytePrefixes bits2157 0 1024
theorem raw2157 : primeBits 8192 17670144 sieveRows flagsBase=bits2157 := by decide +kernel
theorem tabs2157 : tab2157=bytePrefixes bits2157 0 1024 := by decide +kernel
def leaf2157 : CountRange 17670144 17678336 1131570 1132050 := by
  apply makeRange (bytes:=1024) (mask:=bits2157) (tab:=tab2157) _ tabs2157 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17670144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2157
def bits2158 : ℕ := eval% primeBits 8192 17678336 sieveRows flagsBase
def tab2158 : ℕ := eval% bytePrefixes bits2158 0 1024
theorem raw2158 : primeBits 8192 17678336 sieveRows flagsBase=bits2158 := by decide +kernel
theorem tabs2158 : tab2158=bytePrefixes bits2158 0 1024 := by decide +kernel
def leaf2158 : CountRange 17678336 17686528 1132050 1132553 := by
  apply makeRange (bytes:=1024) (mask:=bits2158) (tab:=tab2158) _ tabs2158 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17678336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2158
def bits2159 : ℕ := eval% primeBits 8192 17686528 sieveRows flagsBase
def tab2159 : ℕ := eval% bytePrefixes bits2159 0 1024
theorem raw2159 : primeBits 8192 17686528 sieveRows flagsBase=bits2159 := by decide +kernel
theorem tabs2159 : tab2159=bytePrefixes bits2159 0 1024 := by decide +kernel
def leaf2159 : CountRange 17686528 17694720 1132553 1133049 := by
  apply makeRange (bytes:=1024) (mask:=bits2159) (tab:=tab2159) _ tabs2159 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17686528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2159
def bits2160 : ℕ := eval% primeBits 8192 17694720 sieveRows flagsBase
def tab2160 : ℕ := eval% bytePrefixes bits2160 0 1024
theorem raw2160 : primeBits 8192 17694720 sieveRows flagsBase=bits2160 := by decide +kernel
theorem tabs2160 : tab2160=bytePrefixes bits2160 0 1024 := by decide +kernel
def leaf2160 : CountRange 17694720 17702912 1133049 1133539 := by
  apply makeRange (bytes:=1024) (mask:=bits2160) (tab:=tab2160) _ tabs2160 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17694720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2160
def bits2161 : ℕ := eval% primeBits 8192 17702912 sieveRows flagsBase
def tab2161 : ℕ := eval% bytePrefixes bits2161 0 1024
theorem raw2161 : primeBits 8192 17702912 sieveRows flagsBase=bits2161 := by decide +kernel
theorem tabs2161 : tab2161=bytePrefixes bits2161 0 1024 := by decide +kernel
def leaf2161 : CountRange 17702912 17711104 1133539 1134030 := by
  apply makeRange (bytes:=1024) (mask:=bits2161) (tab:=tab2161) _ tabs2161 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17702912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2161
def bits2162 : ℕ := eval% primeBits 8192 17711104 sieveRows flagsBase
def tab2162 : ℕ := eval% bytePrefixes bits2162 0 1024
theorem raw2162 : primeBits 8192 17711104 sieveRows flagsBase=bits2162 := by decide +kernel
theorem tabs2162 : tab2162=bytePrefixes bits2162 0 1024 := by decide +kernel
def leaf2162 : CountRange 17711104 17719296 1134030 1134504 := by
  apply makeRange (bytes:=1024) (mask:=bits2162) (tab:=tab2162) _ tabs2162 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17711104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2162
def bits2163 : ℕ := eval% primeBits 8192 17719296 sieveRows flagsBase
def tab2163 : ℕ := eval% bytePrefixes bits2163 0 1024
theorem raw2163 : primeBits 8192 17719296 sieveRows flagsBase=bits2163 := by decide +kernel
theorem tabs2163 : tab2163=bytePrefixes bits2163 0 1024 := by decide +kernel
def leaf2163 : CountRange 17719296 17727488 1134504 1134994 := by
  apply makeRange (bytes:=1024) (mask:=bits2163) (tab:=tab2163) _ tabs2163 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17719296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2163
def bits2164 : ℕ := eval% primeBits 8192 17727488 sieveRows flagsBase
def tab2164 : ℕ := eval% bytePrefixes bits2164 0 1024
theorem raw2164 : primeBits 8192 17727488 sieveRows flagsBase=bits2164 := by decide +kernel
theorem tabs2164 : tab2164=bytePrefixes bits2164 0 1024 := by decide +kernel
def leaf2164 : CountRange 17727488 17735680 1134994 1135494 := by
  apply makeRange (bytes:=1024) (mask:=bits2164) (tab:=tab2164) _ tabs2164 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17727488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2164
def bits2165 : ℕ := eval% primeBits 8192 17735680 sieveRows flagsBase
def tab2165 : ℕ := eval% bytePrefixes bits2165 0 1024
theorem raw2165 : primeBits 8192 17735680 sieveRows flagsBase=bits2165 := by decide +kernel
theorem tabs2165 : tab2165=bytePrefixes bits2165 0 1024 := by decide +kernel
def leaf2165 : CountRange 17735680 17743872 1135494 1135979 := by
  apply makeRange (bytes:=1024) (mask:=bits2165) (tab:=tab2165) _ tabs2165 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17735680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2165
def bits2166 : ℕ := eval% primeBits 8192 17743872 sieveRows flagsBase
def tab2166 : ℕ := eval% bytePrefixes bits2166 0 1024
theorem raw2166 : primeBits 8192 17743872 sieveRows flagsBase=bits2166 := by decide +kernel
theorem tabs2166 : tab2166=bytePrefixes bits2166 0 1024 := by decide +kernel
def leaf2166 : CountRange 17743872 17752064 1135979 1136438 := by
  apply makeRange (bytes:=1024) (mask:=bits2166) (tab:=tab2166) _ tabs2166 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17743872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2166
def bits2167 : ℕ := eval% primeBits 8192 17752064 sieveRows flagsBase
def tab2167 : ℕ := eval% bytePrefixes bits2167 0 1024
theorem raw2167 : primeBits 8192 17752064 sieveRows flagsBase=bits2167 := by decide +kernel
theorem tabs2167 : tab2167=bytePrefixes bits2167 0 1024 := by decide +kernel
def leaf2167 : CountRange 17752064 17760256 1136438 1136932 := by
  apply makeRange (bytes:=1024) (mask:=bits2167) (tab:=tab2167) _ tabs2167 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17752064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2167
def bits2168 : ℕ := eval% primeBits 8192 17760256 sieveRows flagsBase
def tab2168 : ℕ := eval% bytePrefixes bits2168 0 1024
theorem raw2168 : primeBits 8192 17760256 sieveRows flagsBase=bits2168 := by decide +kernel
theorem tabs2168 : tab2168=bytePrefixes bits2168 0 1024 := by decide +kernel
def leaf2168 : CountRange 17760256 17768448 1136932 1137408 := by
  apply makeRange (bytes:=1024) (mask:=bits2168) (tab:=tab2168) _ tabs2168 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17760256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2168
def bits2169 : ℕ := eval% primeBits 8192 17768448 sieveRows flagsBase
def tab2169 : ℕ := eval% bytePrefixes bits2169 0 1024
theorem raw2169 : primeBits 8192 17768448 sieveRows flagsBase=bits2169 := by decide +kernel
theorem tabs2169 : tab2169=bytePrefixes bits2169 0 1024 := by decide +kernel
def leaf2169 : CountRange 17768448 17776640 1137408 1137921 := by
  apply makeRange (bytes:=1024) (mask:=bits2169) (tab:=tab2169) _ tabs2169 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17768448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2169
def bits2170 : ℕ := eval% primeBits 8192 17776640 sieveRows flagsBase
def tab2170 : ℕ := eval% bytePrefixes bits2170 0 1024
theorem raw2170 : primeBits 8192 17776640 sieveRows flagsBase=bits2170 := by decide +kernel
theorem tabs2170 : tab2170=bytePrefixes bits2170 0 1024 := by decide +kernel
def leaf2170 : CountRange 17776640 17784832 1137921 1138411 := by
  apply makeRange (bytes:=1024) (mask:=bits2170) (tab:=tab2170) _ tabs2170 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17776640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2170
def bits2171 : ℕ := eval% primeBits 8192 17784832 sieveRows flagsBase
def tab2171 : ℕ := eval% bytePrefixes bits2171 0 1024
theorem raw2171 : primeBits 8192 17784832 sieveRows flagsBase=bits2171 := by decide +kernel
theorem tabs2171 : tab2171=bytePrefixes bits2171 0 1024 := by decide +kernel
def leaf2171 : CountRange 17784832 17793024 1138411 1138931 := by
  apply makeRange (bytes:=1024) (mask:=bits2171) (tab:=tab2171) _ tabs2171 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17784832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2171
def bits2172 : ℕ := eval% primeBits 8192 17793024 sieveRows flagsBase
def tab2172 : ℕ := eval% bytePrefixes bits2172 0 1024
theorem raw2172 : primeBits 8192 17793024 sieveRows flagsBase=bits2172 := by decide +kernel
theorem tabs2172 : tab2172=bytePrefixes bits2172 0 1024 := by decide +kernel
def leaf2172 : CountRange 17793024 17801216 1138931 1139407 := by
  apply makeRange (bytes:=1024) (mask:=bits2172) (tab:=tab2172) _ tabs2172 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17793024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2172
def bits2173 : ℕ := eval% primeBits 8192 17801216 sieveRows flagsBase
def tab2173 : ℕ := eval% bytePrefixes bits2173 0 1024
theorem raw2173 : primeBits 8192 17801216 sieveRows flagsBase=bits2173 := by decide +kernel
theorem tabs2173 : tab2173=bytePrefixes bits2173 0 1024 := by decide +kernel
def leaf2173 : CountRange 17801216 17809408 1139407 1139917 := by
  apply makeRange (bytes:=1024) (mask:=bits2173) (tab:=tab2173) _ tabs2173 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17801216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2173
def bits2174 : ℕ := eval% primeBits 8192 17809408 sieveRows flagsBase
def tab2174 : ℕ := eval% bytePrefixes bits2174 0 1024
theorem raw2174 : primeBits 8192 17809408 sieveRows flagsBase=bits2174 := by decide +kernel
theorem tabs2174 : tab2174=bytePrefixes bits2174 0 1024 := by decide +kernel
def leaf2174 : CountRange 17809408 17817600 1139917 1140396 := by
  apply makeRange (bytes:=1024) (mask:=bits2174) (tab:=tab2174) _ tabs2174 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17809408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2174
def bits2175 : ℕ := eval% primeBits 8192 17817600 sieveRows flagsBase
def tab2175 : ℕ := eval% bytePrefixes bits2175 0 1024
theorem raw2175 : primeBits 8192 17817600 sieveRows flagsBase=bits2175 := by decide +kernel
theorem tabs2175 : tab2175=bytePrefixes bits2175 0 1024 := by decide +kernel
def leaf2175 : CountRange 17817600 17825792 1140396 1140879 := by
  apply makeRange (bytes:=1024) (mask:=bits2175) (tab:=tab2175) _ tabs2175 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=17817600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2175
def group67 : CountRange 17563648 17825792 1125209 1140879 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2144 leaf2145) (joinRange leaf2146 leaf2147)) (joinRange (joinRange leaf2148 leaf2149) (joinRange leaf2150 leaf2151))) (joinRange (joinRange (joinRange leaf2152 leaf2153) (joinRange leaf2154 leaf2155)) (joinRange (joinRange leaf2156 leaf2157) (joinRange leaf2158 leaf2159)))) (joinRange (joinRange (joinRange (joinRange leaf2160 leaf2161) (joinRange leaf2162 leaf2163)) (joinRange (joinRange leaf2164 leaf2165) (joinRange leaf2166 leaf2167))) (joinRange (joinRange (joinRange leaf2168 leaf2169) (joinRange leaf2170 leaf2171)) (joinRange (joinRange leaf2172 leaf2173) (joinRange leaf2174 leaf2175)))))
end FiroozCount.R11
