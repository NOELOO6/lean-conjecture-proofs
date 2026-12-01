module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14623825920To15127142400Boundaries
import ConfirmedCensus14623825920To15127142400Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14623825920To15127142400
theorem c2080 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803476480=661791701 :=
  positive_midpoint (a:=14801022455) (b:=14803476480) (c:=14806302720) (lo:=661686777) (mid:=661791701) (hi:=661912208) (u:=104924) (v:=120507) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802247680=661739143 :=
  positive_midpoint (a:=14801022455) (b:=14802247680) (c:=14803476480) (lo:=661686777) (mid:=661739143) (hi:=661791701) (u:=52366) (v:=52558) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801633280=661712890 :=
  positive_midpoint (a:=14801022455) (b:=14801633280) (c:=14802247680) (lo:=661686777) (mid:=661712890) (hi:=661739143) (u:=26113) (v:=26253) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801387520=661702402 :=
  positive_midpoint (a:=14801022455) (b:=14801387520) (c:=14801633280) (lo:=661686777) (mid:=661702402) (hi:=661712890) (u:=15625) (v:=10488) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801264640=661697166 :=
  positive_midpoint (a:=14801022455) (b:=14801264640) (c:=14801387520) (lo:=661686777) (mid:=661697166) (hi:=661702402) (u:=10389) (v:=5236) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801141760=661691908 :=
  positive_midpoint (a:=14801022455) (b:=14801141760) (c:=14801264640) (lo:=661686777) (mid:=661691908) (hi:=661697166) (u:=5131) (v:=5258) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801285344=661698046 :=
  positive_midpoint (a:=14801264640) (b:=14801285344) (c:=14801387520) (lo:=661697166) (mid:=661698046) (hi:=661702402) (u:=880) (v:=4356) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801504425=661707390 :=
  positive_midpoint (a:=14801387520) (b:=14801504425) (c:=14801633280) (lo:=661702402) (mid:=661707390) (hi:=661712890) (u:=4988) (v:=5500) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801416792=661703650 :=
  positive_midpoint (a:=14801387520) (b:=14801416792) (c:=14801504425) (lo:=661702402) (mid:=661703650) (hi:=661707390) (u:=1248) (v:=3740) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801510400=661707632 :=
  positive_midpoint (a:=14801504425) (b:=14801510400) (c:=14801633280) (lo:=661707390) (mid:=661707632) (hi:=661712890) (u:=242) (v:=5258) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801879040=661723381 :=
  positive_midpoint (a:=14801633280) (b:=14801879040) (c:=14802247680) (lo:=661712890) (mid:=661723381) (hi:=661739143) (u:=10491) (v:=15762) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801756160=661718134 :=
  positive_midpoint (a:=14801633280) (b:=14801756160) (c:=14801879040) (lo:=661712890) (mid:=661718134) (hi:=661723381) (u:=5244) (v:=5247) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801635877=661712998 :=
  positive_midpoint (a:=14801633280) (b:=14801635877) (c:=14801756160) (lo:=661712890) (mid:=661712998) (hi:=661718134) (u:=108) (v:=5136) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14801811150=661720499 :=
  positive_midpoint (a:=14801756160) (b:=14801811150) (c:=14801879040) (lo:=661718134) (mid:=661720499) (hi:=661723381) (u:=2365) (v:=2882) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802074067=661731644 :=
  positive_midpoint (a:=14801879040) (b:=14802074067) (c:=14802247680) (lo:=661723381) (mid:=661731644) (hi:=661739143) (u:=8263) (v:=7499) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802001920=661728581 :=
  positive_midpoint (a:=14801879040) (b:=14802001920) (c:=14802074067) (lo:=661723381) (mid:=661728581) (hi:=661731644) (u:=5200) (v:=3063) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802124800=661733860 :=
  positive_midpoint (a:=14802074067) (b:=14802124800) (c:=14802247680) (lo:=661731644) (mid:=661733860) (hi:=661739143) (u:=2216) (v:=5283) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802739200=661760186 :=
  positive_midpoint (a:=14802247680) (b:=14802739200) (c:=14803476480) (lo:=661739143) (mid:=661760186) (hi:=661791701) (u:=21043) (v:=31515) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802556106=661752284 :=
  positive_midpoint (a:=14802247680) (b:=14802556106) (c:=14802739200) (lo:=661739143) (mid:=661752284) (hi:=661760186) (u:=13141) (v:=7902) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802370560=661744388 :=
  positive_midpoint (a:=14802247680) (b:=14802370560) (c:=14802556106) (lo:=661739143) (mid:=661744388) (hi:=661752284) (u:=5245) (v:=7896) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802336993=661742963 :=
  positive_midpoint (a:=14802247680) (b:=14802336993) (c:=14802370560) (lo:=661739143) (mid:=661742963) (hi:=661744388) (u:=3820) (v:=1425) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802493440=661749626 :=
  positive_midpoint (a:=14802370560) (b:=14802493440) (c:=14802556106) (lo:=661744388) (mid:=661749626) (hi:=661752284) (u:=5238) (v:=2658) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802687576=661757877 :=
  positive_midpoint (a:=14802556106) (b:=14802687576) (c:=14802739200) (lo:=661752284) (mid:=661757877) (hi:=661760186) (u:=5593) (v:=2309) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802616320=661754860 :=
  positive_midpoint (a:=14802556106) (b:=14802616320) (c:=14802687576) (lo:=661752284) (mid:=661754860) (hi:=661757877) (u:=2576) (v:=3017) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802731400=661759848 :=
  positive_midpoint (a:=14802687576) (b:=14802731400) (c:=14802739200) (lo:=661757877) (mid:=661759848) (hi:=661760186) (u:=1971) (v:=338) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802994350=661771054 :=
  positive_midpoint (a:=14802739200) (b:=14802994350) (c:=14803476480) (lo:=661760186) (mid:=661771054) (hi:=661791701) (u:=10868) (v:=20647) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802950525=661769163 :=
  positive_midpoint (a:=14802739200) (b:=14802950525) (c:=14802994350) (lo:=661760186) (mid:=661769163) (hi:=661771054) (u:=8977) (v:=1891) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802862080=661765404 :=
  positive_midpoint (a:=14802739200) (b:=14802862080) (c:=14802950525) (lo:=661760186) (mid:=661765404) (hi:=661769163) (u:=5218) (v:=3759) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14802984960=661770641 :=
  positive_midpoint (a:=14802950525) (b:=14802984960) (c:=14802994350) (lo:=661769163) (mid:=661770641) (hi:=661771054) (u:=1478) (v:=413) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803230720=661781337 :=
  positive_midpoint (a:=14802994350) (b:=14803230720) (c:=14803476480) (lo:=661771054) (mid:=661781337) (hi:=661791701) (u:=10283) (v:=10364) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803107840=661776008 :=
  positive_midpoint (a:=14802994350) (b:=14803107840) (c:=14803230720) (lo:=661771054) (mid:=661776008) (hi:=661781337) (u:=4954) (v:=5329) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803353600=661786475 :=
  positive_midpoint (a:=14803230720) (b:=14803353600) (c:=14803476480) (lo:=661781337) (mid:=661786475) (hi:=661791701) (u:=5138) (v:=5226) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804951040=661854560 :=
  positive_midpoint (a:=14803476480) (b:=14804951040) (c:=14806302720) (lo:=661791701) (mid:=661854560) (hi:=661912208) (u:=62859) (v:=57648) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804265405=661825395 :=
  positive_midpoint (a:=14803476480) (b:=14804265405) (c:=14804951040) (lo:=661791701) (mid:=661825395) (hi:=661854560) (u:=33694) (v:=29165) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803845120=661807436 :=
  positive_midpoint (a:=14803476480) (b:=14803845120) (c:=14804265405) (lo:=661791701) (mid:=661807436) (hi:=661825395) (u:=15735) (v:=17959) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803607936=661797371 :=
  positive_midpoint (a:=14803476480) (b:=14803607936) (c:=14803845120) (lo:=661791701) (mid:=661797371) (hi:=661807436) (u:=5670) (v:=10065) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803599360=661796989 :=
  positive_midpoint (a:=14803476480) (b:=14803599360) (c:=14803607936) (lo:=661791701) (mid:=661796989) (hi:=661797371) (u:=5288) (v:=382) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803722240=661802232 :=
  positive_midpoint (a:=14803607936) (b:=14803722240) (c:=14803845120) (lo:=661797371) (mid:=661802232) (hi:=661807436) (u:=4861) (v:=5204) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804090880=661817911 :=
  positive_midpoint (a:=14803845120) (b:=14804090880) (c:=14804265405) (lo:=661807436) (mid:=661817911) (hi:=661825395) (u:=10475) (v:=7484) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14803968000=661812694 :=
  positive_midpoint (a:=14803845120) (b:=14803968000) (c:=14804090880) (lo:=661807436) (mid:=661812694) (hi:=661817911) (u:=5258) (v:=5217) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804213760=661823171 :=
  positive_midpoint (a:=14804090880) (b:=14804213760) (c:=14804265405) (lo:=661817911) (mid:=661823171) (hi:=661825395) (u:=5260) (v:=2224) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804659915=661842165 :=
  positive_midpoint (a:=14804265405) (b:=14804659915) (c:=14804951040) (lo:=661825395) (mid:=661842165) (hi:=661854560) (u:=16770) (v:=12395) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804459520=661833608 :=
  positive_midpoint (a:=14804265405) (b:=14804459520) (c:=14804659915) (lo:=661825395) (mid:=661833608) (hi:=661842165) (u:=8213) (v:=8557) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804336640=661828379 :=
  positive_midpoint (a:=14804265405) (b:=14804336640) (c:=14804459520) (lo:=661825395) (mid:=661828379) (hi:=661833608) (u:=2984) (v:=5229) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804582400=661838933 :=
  positive_midpoint (a:=14804459520) (b:=14804582400) (c:=14804659915) (lo:=661833608) (mid:=661838933) (hi:=661842165) (u:=5325) (v:=3232) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804791423=661847828 :=
  positive_midpoint (a:=14804659915) (b:=14804791423) (c:=14804951040) (lo:=661842165) (mid:=661847828) (hi:=661854560) (u:=5663) (v:=6732) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804705280=661844091 :=
  positive_midpoint (a:=14804659915) (b:=14804705280) (c:=14804791423) (lo:=661842165) (mid:=661844091) (hi:=661847828) (u:=1926) (v:=3737) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804828160=661849395 :=
  positive_midpoint (a:=14804791423) (b:=14804828160) (c:=14804951040) (lo:=661847828) (mid:=661849395) (hi:=661854560) (u:=1567) (v:=5165) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805688320=661886000 :=
  positive_midpoint (a:=14804951040) (b:=14805688320) (c:=14806302720) (lo:=661854560) (mid:=661886000) (hi:=661912208) (u:=31440) (v:=26208) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805319680=661870290 :=
  positive_midpoint (a:=14804951040) (b:=14805319680) (c:=14805688320) (lo:=661854560) (mid:=661870290) (hi:=661886000) (u:=15730) (v:=15710) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805073920=661859812 :=
  positive_midpoint (a:=14804951040) (b:=14805073920) (c:=14805319680) (lo:=661854560) (mid:=661859812) (hi:=661870290) (u:=5252) (v:=10478) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14804966771=661855240 :=
  positive_midpoint (a:=14804951040) (b:=14804966771) (c:=14805073920) (lo:=661854560) (mid:=661855240) (hi:=661859812) (u:=680) (v:=4572) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805196800=661865026 :=
  positive_midpoint (a:=14805073920) (b:=14805196800) (c:=14805319680) (lo:=661859812) (mid:=661865026) (hi:=661870290) (u:=5214) (v:=5264) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805565440=661880779 :=
  positive_midpoint (a:=14805319680) (b:=14805565440) (c:=14805688320) (lo:=661870290) (mid:=661880779) (hi:=661886000) (u:=10489) (v:=5221) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805442560=661875493 :=
  positive_midpoint (a:=14805319680) (b:=14805442560) (c:=14805565440) (lo:=661870290) (mid:=661875493) (hi:=661880779) (u:=5203) (v:=5286) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805624361=661883293 :=
  positive_midpoint (a:=14805565440) (b:=14805624361) (c:=14805688320) (lo:=661880779) (mid:=661883293) (hi:=661886000) (u:=2514) (v:=2707) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805934080=661896425 :=
  positive_midpoint (a:=14805688320) (b:=14805934080) (c:=14806302720) (lo:=661886000) (mid:=661896425) (hi:=661912208) (u:=10425) (v:=15783) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805811200=661891195 :=
  positive_midpoint (a:=14805688320) (b:=14805811200) (c:=14805934080) (lo:=661886000) (mid:=661891195) (hi:=661896425) (u:=5195) (v:=5230) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805755886=661888831 :=
  positive_midpoint (a:=14805688320) (b:=14805755886) (c:=14805811200) (lo:=661886000) (mid:=661888831) (hi:=661891195) (u:=2831) (v:=2364) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14805887414=661894428 :=
  positive_midpoint (a:=14805811200) (b:=14805887414) (c:=14805934080) (lo:=661891195) (mid:=661894428) (hi:=661896425) (u:=3233) (v:=1997) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14806179840=661906991 :=
  positive_midpoint (a:=14805934080) (b:=14806179840) (c:=14806302720) (lo:=661896425) (mid:=661906991) (hi:=661912208) (u:=10566) (v:=5217) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14806056960=661901647 :=
  positive_midpoint (a:=14805934080) (b:=14806056960) (c:=14806179840) (lo:=661896425) (mid:=661901647) (hi:=661906991) (u:=5222) (v:=5344) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14806238165=661909482 :=
  positive_midpoint (a:=14806179840) (b:=14806238165) (c:=14806302720) (lo:=661906991) (mid:=661909482) (hi:=661912208) (u:=2491) (v:=2726) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank675629FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14801022454:ℕ).primeCounting=661686777 := c2048 h0 h1
theorem rank675617FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14801285343:ℕ).primeCounting=661698046 := c2051 h0 h1
theorem rank675611FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14801416791:ℕ).primeCounting=661703650 := c2053 h0 h1
theorem rank675607FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14801504424:ℕ).primeCounting=661707390 := c2054 h0 h1
theorem rank675601FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14801635876:ℕ).primeCounting=661712998 := c2057 h0 h1
theorem rank675593FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14801811149:ℕ).primeCounting=661720499 := c2059 h0 h1
theorem rank675581FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14802074066:ℕ).primeCounting=661731644 := c2062 h0 h1
theorem rank675569FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14802336992:ℕ).primeCounting=661742963 := c2065 h0 h1
theorem rank675559FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14802556105:ℕ).primeCounting=661752284 := c2068 h0 h1
theorem rank675553FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14802687575:ℕ).primeCounting=661757877 := c2070 h0 h1
theorem rank675551FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14802731399:ℕ).primeCounting=661759848 := c2071 h0 h1
theorem rank675541FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14802950524:ℕ).primeCounting=661769163 := c2074 h0 h1
theorem rank675539FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14802994349:ℕ).primeCounting=661771054 := c2076 h0 h1
theorem rank675511FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14803607935:ℕ).primeCounting=661797371 := c2082 h0 h1
theorem rank675481FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14804265404:ℕ).primeCounting=661825395 := c2088 h0 h1
theorem rank675463FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14804659914:ℕ).primeCounting=661842165 := c2092 h0 h1
theorem rank675457FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14804791422:ℕ).primeCounting=661847828 := c2094 h0 h1
theorem rank675449FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14804966770:ℕ).primeCounting=661855240 := c2097 h0 h1
theorem rank675419FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14805624360:ℕ).primeCounting=661883293 := c2103 h0 h1
theorem rank675413FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14805755885:ℕ).primeCounting=661888831 := c2105 h0 h1
theorem rank675407FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14805887413:ℕ).primeCounting=661894428 := c2107 h0 h1
theorem rank675391FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14806238164:ℕ).primeCounting=661909482 := c2111 h0 h1
end ConfirmedCensus14623825920To15127142400
