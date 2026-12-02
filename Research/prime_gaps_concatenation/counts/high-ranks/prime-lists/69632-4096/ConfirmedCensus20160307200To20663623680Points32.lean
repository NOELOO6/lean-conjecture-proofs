module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c2080 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367237120=897683346 :=
  positive_midpoint (a:=20364042240) (b:=20367237120) (c:=20370186240) (lo:=897548746) (mid:=897683346) (hi:=897807789) (u:=134600) (v:=124443) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365639680=897616137 :=
  positive_midpoint (a:=20364042240) (b:=20365639680) (c:=20367237120) (lo:=897548746) (mid:=897616137) (hi:=897683346) (u:=67391) (v:=67209) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364898247=897584964 :=
  positive_midpoint (a:=20364042240) (b:=20364898247) (c:=20365639680) (lo:=897548746) (mid:=897584964) (hi:=897616137) (u:=36218) (v:=31173) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364410880=897564365 :=
  positive_midpoint (a:=20364042240) (b:=20364410880) (c:=20364898247) (lo:=897548746) (mid:=897564365) (hi:=897584964) (u:=15619) (v:=20599) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364165120=897553920 :=
  positive_midpoint (a:=20364042240) (b:=20364165120) (c:=20364410880) (lo:=897548746) (mid:=897553920) (hi:=897564365) (u:=5174) (v:=10445) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364151762=897553349 :=
  positive_midpoint (a:=20364042240) (b:=20364151762) (c:=20364165120) (lo:=897548746) (mid:=897553349) (hi:=897553920) (u:=4603) (v:=571) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364288000=897559194 :=
  positive_midpoint (a:=20364165120) (b:=20364288000) (c:=20364410880) (lo:=897553920) (mid:=897559194) (hi:=897564365) (u:=5274) (v:=5171) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364656640=897574631 :=
  positive_midpoint (a:=20364410880) (b:=20364656640) (c:=20364898247) (lo:=897564365) (mid:=897574631) (hi:=897584964) (u:=10266) (v:=10333) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364533760=897569434 :=
  positive_midpoint (a:=20364410880) (b:=20364533760) (c:=20364656640) (lo:=897564365) (mid:=897569434) (hi:=897574631) (u:=5069) (v:=5197) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364779520=897579941 :=
  positive_midpoint (a:=20364656640) (b:=20364779520) (c:=20364898247) (lo:=897574631) (mid:=897579941) (hi:=897584964) (u:=5310) (v:=5023) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365148160=897595575 :=
  positive_midpoint (a:=20364898247) (b:=20365148160) (c:=20365639680) (lo:=897584964) (mid:=897595575) (hi:=897616137) (u:=10611) (v:=20562) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364981193=897588518 :=
  positive_midpoint (a:=20364898247) (b:=20364981193) (c:=20365148160) (lo:=897584964) (mid:=897588518) (hi:=897595575) (u:=3554) (v:=7057) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364902400=897585135 :=
  positive_midpoint (a:=20364898247) (b:=20364902400) (c:=20364981193) (lo:=897584964) (mid:=897585135) (hi:=897588518) (u:=171) (v:=3383) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365025280=897590351 :=
  positive_midpoint (a:=20364981193) (b:=20365025280) (c:=20365148160) (lo:=897588518) (mid:=897590351) (hi:=897595575) (u:=1833) (v:=5224) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365393920=897605807 :=
  positive_midpoint (a:=20365148160) (b:=20365393920) (c:=20365639680) (lo:=897595575) (mid:=897605807) (hi:=897616137) (u:=10232) (v:=10330) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365271040=897600694 :=
  positive_midpoint (a:=20365148160) (b:=20365271040) (c:=20365393920) (lo:=897595575) (mid:=897600694) (hi:=897605807) (u:=5119) (v:=5113) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365516800=897610985 :=
  positive_midpoint (a:=20365393920) (b:=20365516800) (c:=20365639680) (lo:=897605807) (mid:=897610985) (hi:=897616137) (u:=5178) (v:=5152) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366499840=897652197 :=
  positive_midpoint (a:=20365639680) (b:=20366499840) (c:=20367237120) (lo:=897616137) (mid:=897652197) (hi:=897683346) (u:=36060) (v:=31149) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366131200=897636642 :=
  positive_midpoint (a:=20365639680) (b:=20366131200) (c:=20366499840) (lo:=897616137) (mid:=897636642) (hi:=897652197) (u:=20505) (v:=15555) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365885440=897626367 :=
  positive_midpoint (a:=20365639680) (b:=20365885440) (c:=20366131200) (lo:=897616137) (mid:=897626367) (hi:=897636642) (u:=10230) (v:=10275) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20365762560=897621240 :=
  positive_midpoint (a:=20365639680) (b:=20365762560) (c:=20365885440) (lo:=897616137) (mid:=897621240) (hi:=897626367) (u:=5103) (v:=5127) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366008320=897631435 :=
  positive_midpoint (a:=20365885440) (b:=20366008320) (c:=20366131200) (lo:=897626367) (mid:=897631435) (hi:=897636642) (u:=5068) (v:=5207) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366376960=897646952 :=
  positive_midpoint (a:=20366131200) (b:=20366376960) (c:=20366499840) (lo:=897636642) (mid:=897646952) (hi:=897652197) (u:=10310) (v:=5245) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366254080=897641863 :=
  positive_midpoint (a:=20366131200) (b:=20366254080) (c:=20366376960) (lo:=897636642) (mid:=897641863) (hi:=897646952) (u:=5221) (v:=5089) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366474340=897651096 :=
  positive_midpoint (a:=20366376960) (b:=20366474340) (c:=20366499840) (lo:=897646952) (mid:=897651096) (hi:=897652197) (u:=4144) (v:=1101) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366889141=897668710 :=
  positive_midpoint (a:=20366499840) (b:=20366889141) (c:=20367237120) (lo:=897652197) (mid:=897668710) (hi:=897683346) (u:=16513) (v:=14636) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366745600=897662606 :=
  positive_midpoint (a:=20366499840) (b:=20366745600) (c:=20366889141) (lo:=897652197) (mid:=897662606) (hi:=897668710) (u:=10409) (v:=6104) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366622720=897657432 :=
  positive_midpoint (a:=20366499840) (b:=20366622720) (c:=20366745600) (lo:=897652197) (mid:=897657432) (hi:=897662606) (u:=5235) (v:=5174) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366868480=897667824 :=
  positive_midpoint (a:=20366745600) (b:=20366868480) (c:=20366889141) (lo:=897662606) (mid:=897667824) (hi:=897668710) (u:=5218) (v:=886) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366991360=897672990 :=
  positive_midpoint (a:=20366889141) (b:=20366991360) (c:=20367237120) (lo:=897668710) (mid:=897672990) (hi:=897683346) (u:=4280) (v:=10356) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20366972104=897672178 :=
  positive_midpoint (a:=20366889141) (b:=20366972104) (c:=20366991360) (lo:=897668710) (mid:=897672178) (hi:=897672990) (u:=3468) (v:=812) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367114240=897678177 :=
  positive_midpoint (a:=20366991360) (b:=20367114240) (c:=20367237120) (lo:=897672990) (mid:=897678177) (hi:=897683346) (u:=5187) (v:=5169) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368711680=897745654 :=
  positive_midpoint (a:=20367237120) (b:=20368711680) (c:=20370186240) (lo:=897683346) (mid:=897745654) (hi:=897807789) (u:=62308) (v:=62135) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367974400=897714442 :=
  positive_midpoint (a:=20367237120) (b:=20367974400) (c:=20368711680) (lo:=897683346) (mid:=897714442) (hi:=897745654) (u:=31096) (v:=31212) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367728640=897704104 :=
  positive_midpoint (a:=20367237120) (b:=20367728640) (c:=20367974400) (lo:=897683346) (mid:=897704104) (hi:=897714442) (u:=20758) (v:=10338) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367482880=897693801 :=
  positive_midpoint (a:=20367237120) (b:=20367482880) (c:=20367728640) (lo:=897683346) (mid:=897693801) (hi:=897704104) (u:=10455) (v:=10303) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367360000=897688592 :=
  positive_midpoint (a:=20367237120) (b:=20367360000) (c:=20367482880) (lo:=897683346) (mid:=897688592) (hi:=897693801) (u:=5246) (v:=5209) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367605760=897698939 :=
  positive_midpoint (a:=20367482880) (b:=20367605760) (c:=20367728640) (lo:=897693801) (mid:=897698939) (hi:=897704104) (u:=5138) (v:=5165) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367884735=897710639 :=
  positive_midpoint (a:=20367728640) (b:=20367884735) (c:=20367974400) (lo:=897704104) (mid:=897710639) (hi:=897714442) (u:=6535) (v:=3803) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367851520=897709264 :=
  positive_midpoint (a:=20367728640) (b:=20367851520) (c:=20367884735) (lo:=897704104) (mid:=897709264) (hi:=897710639) (u:=5160) (v:=1375) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20367967705=897714160 :=
  positive_midpoint (a:=20367884735) (b:=20367967705) (c:=20367974400) (lo:=897710639) (mid:=897714160) (hi:=897714442) (u:=3521) (v:=282) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368382568=897731726 :=
  positive_midpoint (a:=20367974400) (b:=20368382568) (c:=20368711680) (lo:=897714442) (mid:=897731726) (hi:=897745654) (u:=17284) (v:=13928) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368220160=897724836 :=
  positive_midpoint (a:=20367974400) (b:=20368220160) (c:=20368382568) (lo:=897714442) (mid:=897724836) (hi:=897731726) (u:=10394) (v:=6890) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368097280=897719561 :=
  positive_midpoint (a:=20367974400) (b:=20368097280) (c:=20368220160) (lo:=897714442) (mid:=897719561) (hi:=897724836) (u:=5119) (v:=5275) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368343040=897730025 :=
  positive_midpoint (a:=20368220160) (b:=20368343040) (c:=20368382568) (lo:=897724836) (mid:=897730025) (hi:=897731726) (u:=5189) (v:=1701) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368588800=897740455 :=
  positive_midpoint (a:=20368382568) (b:=20368588800) (c:=20368711680) (lo:=897731726) (mid:=897740455) (hi:=897745654) (u:=8729) (v:=5199) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368465920=897735257 :=
  positive_midpoint (a:=20368382568) (b:=20368465920) (c:=20368588800) (lo:=897731726) (mid:=897735257) (hi:=897740455) (u:=3531) (v:=5198) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368631493=897742297 :=
  positive_midpoint (a:=20368588800) (b:=20368631493) (c:=20368711680) (lo:=897740455) (mid:=897742297) (hi:=897745654) (u:=1842) (v:=3357) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369448960=897776676 :=
  positive_midpoint (a:=20368711680) (b:=20369448960) (c:=20370186240) (lo:=897745654) (mid:=897776676) (hi:=897807789) (u:=31022) (v:=31113) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369080320=897761114 :=
  positive_midpoint (a:=20368711680) (b:=20369080320) (c:=20369448960) (lo:=897745654) (mid:=897761114) (hi:=897776676) (u:=15460) (v:=15562) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368834560=897750832 :=
  positive_midpoint (a:=20368711680) (b:=20368834560) (c:=20369080320) (lo:=897745654) (mid:=897750832) (hi:=897761114) (u:=5178) (v:=10282) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368714470=897745776 :=
  positive_midpoint (a:=20368711680) (b:=20368714470) (c:=20368834560) (lo:=897745654) (mid:=897745776) (hi:=897750832) (u:=122) (v:=5056) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20368957440=897755933 :=
  positive_midpoint (a:=20368834560) (b:=20368957440) (c:=20369080320) (lo:=897750832) (mid:=897755933) (hi:=897761114) (u:=5101) (v:=5181) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369212343=897766689 :=
  positive_midpoint (a:=20369080320) (b:=20369212343) (c:=20369448960) (lo:=897761114) (mid:=897766689) (hi:=897776676) (u:=5575) (v:=9987) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369203200=897766324 :=
  positive_midpoint (a:=20369080320) (b:=20369203200) (c:=20369212343) (lo:=897761114) (mid:=897766324) (hi:=897766689) (u:=5210) (v:=365) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369326080=897771468 :=
  positive_midpoint (a:=20369212343) (b:=20369326080) (c:=20369448960) (lo:=897766689) (mid:=897771468) (hi:=897776676) (u:=4779) (v:=5208) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369817600=897792196 :=
  positive_midpoint (a:=20369448960) (b:=20369817600) (c:=20370186240) (lo:=897776676) (mid:=897792196) (hi:=897807789) (u:=15520) (v:=15593) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369627257=897784168 :=
  positive_midpoint (a:=20369448960) (b:=20369627257) (c:=20369817600) (lo:=897776676) (mid:=897784168) (hi:=897792196) (u:=7492) (v:=8028) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369571840=897781807 :=
  positive_midpoint (a:=20369448960) (b:=20369571840) (c:=20369627257) (lo:=897776676) (mid:=897781807) (hi:=897784168) (u:=5131) (v:=2361) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369694720=897786984 :=
  positive_midpoint (a:=20369627257) (b:=20369694720) (c:=20369817600) (lo:=897784168) (mid:=897786984) (hi:=897792196) (u:=2816) (v:=5212) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369940480=897797365 :=
  positive_midpoint (a:=20369817600) (b:=20369940480) (c:=20370186240) (lo:=897792196) (mid:=897797365) (hi:=897807789) (u:=5169) (v:=10424) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20369876213=897794677 :=
  positive_midpoint (a:=20369817600) (b:=20369876213) (c:=20369940480) (lo:=897792196) (mid:=897794677) (hi:=897797365) (u:=2481) (v:=2688) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370063360=897802540 :=
  positive_midpoint (a:=20369940480) (b:=20370063360) (c:=20370186240) (lo:=897797365) (mid:=897802540) (hi:=897807789) (u:=5175) (v:=5249) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank491059FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20364151761:ℕ).primeCounting=897553349 := c2049 h0 h1
theorem rank491041FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20364898246:ℕ).primeCounting=897584964 := c2056 h0 h1
theorem rank491039FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20364981192:ℕ).primeCounting=897588518 := c2058 h0 h1
theorem rank491003FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20366474339:ℕ).primeCounting=897651096 := c2071 h0 h1
theorem rank490993FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20366889140:ℕ).primeCounting=897668710 := c2076 h0 h1
theorem rank490991FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20366972103:ℕ).primeCounting=897672178 := c2077 h0 h1
theorem rank490969FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20367884734:ℕ).primeCounting=897710639 := c2086 h0 h1
theorem rank490967FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20367967704:ℕ).primeCounting=897714160 := c2087 h0 h1
theorem rank490957FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20368382567:ℕ).primeCounting=897731726 := c2092 h0 h1
theorem rank490951FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20368631492:ℕ).primeCounting=897742297 := c2095 h0 h1
theorem rank490949FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20368714469:ℕ).primeCounting=897745776 := c2097 h0 h1
theorem rank490937FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20369212342:ℕ).primeCounting=897766689 := c2102 h0 h1
theorem rank490927FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20369627256:ℕ).primeCounting=897784168 := c2106 h0 h1
theorem rank490921FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20369876212:ℕ).primeCounting=897794677 := c2109 h0 h1
end ConfirmedCensus20160307200To20663623680
