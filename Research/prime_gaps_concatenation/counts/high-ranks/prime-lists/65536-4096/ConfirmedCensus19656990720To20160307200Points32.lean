module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c2080 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863183360=876438119 :=
  positive_midpoint (a:=19859619840) (b:=19863183360) (c:=19866132480) (lo:=876287643) (mid:=876438119) (hi:=876562387) (u:=150476) (v:=124268) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861463040=876365468 :=
  positive_midpoint (a:=19859619840) (b:=19861463040) (c:=19863183360) (lo:=876287643) (mid:=876365468) (hi:=876438119) (u:=77825) (v:=72651) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860602880=876328973 :=
  positive_midpoint (a:=19859619840) (b:=19860602880) (c:=19861463040) (lo:=876287643) (mid:=876328973) (hi:=876365468) (u:=41330) (v:=36495) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860111360=876308479 :=
  positive_midpoint (a:=19859619840) (b:=19860111360) (c:=19860602880) (lo:=876287643) (mid:=876308479) (hi:=876328973) (u:=20836) (v:=20494) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859865600=876298048 :=
  positive_midpoint (a:=19859619840) (b:=19859865600) (c:=19860111360) (lo:=876287643) (mid:=876298048) (hi:=876308479) (u:=10405) (v:=10431) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859742720=876292881 :=
  positive_midpoint (a:=19859619840) (b:=19859742720) (c:=19859865600) (lo:=876287643) (mid:=876292881) (hi:=876298048) (u:=5238) (v:=5167) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859988480=876303266 :=
  positive_midpoint (a:=19859865600) (b:=19859988480) (c:=19860111360) (lo:=876298048) (mid:=876303266) (hi:=876308479) (u:=5218) (v:=5213) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860357120=876318805 :=
  positive_midpoint (a:=19860111360) (b:=19860357120) (c:=19860602880) (lo:=876308479) (mid:=876318805) (hi:=876328973) (u:=10326) (v:=10168) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860234240=876313623 :=
  positive_midpoint (a:=19860111360) (b:=19860234240) (c:=19860357120) (lo:=876308479) (mid:=876313623) (hi:=876318805) (u:=5144) (v:=5182) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860480000=876323862 :=
  positive_midpoint (a:=19860357120) (b:=19860480000) (c:=19860602880) (lo:=876318805) (mid:=876323862) (hi:=876328973) (u:=5057) (v:=5111) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860971520=876344753 :=
  positive_midpoint (a:=19860602880) (b:=19860971520) (c:=19861463040) (lo:=876328973) (mid:=876344753) (hi:=876365468) (u:=15780) (v:=20715) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860848640=876339493 :=
  positive_midpoint (a:=19860602880) (b:=19860848640) (c:=19860971520) (lo:=876328973) (mid:=876339493) (hi:=876344753) (u:=10520) (v:=5260) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860725760=876334249 :=
  positive_midpoint (a:=19860602880) (b:=19860725760) (c:=19860848640) (lo:=876328973) (mid:=876334249) (hi:=876339493) (u:=5276) (v:=5244) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19860933742=876343153 :=
  positive_midpoint (a:=19860848640) (b:=19860933742) (c:=19860971520) (lo:=876339493) (mid:=876343153) (hi:=876344753) (u:=3660) (v:=1600) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861217280=876355014 :=
  positive_midpoint (a:=19860971520) (b:=19861217280) (c:=19861463040) (lo:=876344753) (mid:=876355014) (hi:=876365468) (u:=10261) (v:=10454) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861094400=876349898 :=
  positive_midpoint (a:=19860971520) (b:=19861094400) (c:=19861217280) (lo:=876344753) (mid:=876349898) (hi:=876355014) (u:=5145) (v:=5116) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861340160=876360224 :=
  positive_midpoint (a:=19861217280) (b:=19861340160) (c:=19861463040) (lo:=876355014) (mid:=876360224) (hi:=876365468) (u:=5210) (v:=5244) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862323200=876401671 :=
  positive_midpoint (a:=19861463040) (b:=19862323200) (c:=19863183360) (lo:=876365468) (mid:=876401671) (hi:=876438119) (u:=36203) (v:=36448) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861831680=876380969 :=
  positive_midpoint (a:=19861463040) (b:=19861831680) (c:=19862323200) (lo:=876365468) (mid:=876380969) (hi:=876401671) (u:=15501) (v:=20702) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861643790=876373063 :=
  positive_midpoint (a:=19861463040) (b:=19861643790) (c:=19861831680) (lo:=876365468) (mid:=876373063) (hi:=876380969) (u:=7595) (v:=7906) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861585920=876370585 :=
  positive_midpoint (a:=19861463040) (b:=19861585920) (c:=19861643790) (lo:=876365468) (mid:=876370585) (hi:=876373063) (u:=5117) (v:=2478) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861708800=876375816 :=
  positive_midpoint (a:=19861643790) (b:=19861708800) (c:=19861831680) (lo:=876373063) (mid:=876375816) (hi:=876380969) (u:=2753) (v:=5153) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862077440=876391338 :=
  positive_midpoint (a:=19861831680) (b:=19862077440) (c:=19862323200) (lo:=876380969) (mid:=876391338) (hi:=876401671) (u:=10369) (v:=10333) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19861954560=876386178 :=
  positive_midpoint (a:=19861831680) (b:=19861954560) (c:=19862077440) (lo:=876380969) (mid:=876386178) (hi:=876391338) (u:=5209) (v:=5160) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862200320=876396479 :=
  positive_midpoint (a:=19862077440) (b:=19862200320) (c:=19862323200) (lo:=876391338) (mid:=876396479) (hi:=876401671) (u:=5141) (v:=5192) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862814720=876422498 :=
  positive_midpoint (a:=19862323200) (b:=19862814720) (c:=19863183360) (lo:=876401671) (mid:=876422498) (hi:=876438119) (u:=20827) (v:=15621) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862568960=876412193 :=
  positive_midpoint (a:=19862323200) (b:=19862568960) (c:=19862814720) (lo:=876401671) (mid:=876412193) (hi:=876422498) (u:=10522) (v:=10305) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862446080=876406898 :=
  positive_midpoint (a:=19862323200) (b:=19862446080) (c:=19862568960) (lo:=876401671) (mid:=876406898) (hi:=876412193) (u:=5227) (v:=5295) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862691840=876417341 :=
  positive_midpoint (a:=19862568960) (b:=19862691840) (c:=19862814720) (lo:=876412193) (mid:=876417341) (hi:=876422498) (u:=5148) (v:=5157) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862937600=876427720 :=
  positive_midpoint (a:=19862814720) (b:=19862937600) (c:=19863183360) (lo:=876422498) (mid:=876427720) (hi:=876438119) (u:=5222) (v:=10399) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19862827315=876423036 :=
  positive_midpoint (a:=19862814720) (b:=19862827315) (c:=19862937600) (lo:=876422498) (mid:=876423036) (hi:=876427720) (u:=538) (v:=4684) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863060480=876432924 :=
  positive_midpoint (a:=19862937600) (b:=19863060480) (c:=19863183360) (lo:=876427720) (mid:=876432924) (hi:=876438119) (u:=5204) (v:=5195) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864642328=876499784 :=
  positive_midpoint (a:=19863183360) (b:=19864642328) (c:=19866132480) (lo:=876438119) (mid:=876499784) (hi:=876562387) (u:=61665) (v:=62603) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863920640=876469324 :=
  positive_midpoint (a:=19863183360) (b:=19863920640) (c:=19864642328) (lo:=876438119) (mid:=876469324) (hi:=876499784) (u:=31205) (v:=30460) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863552000=876453692 :=
  positive_midpoint (a:=19863183360) (b:=19863552000) (c:=19863920640) (lo:=876438119) (mid:=876453692) (hi:=876469324) (u:=15573) (v:=15632) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863306240=876443364 :=
  positive_midpoint (a:=19863183360) (b:=19863306240) (c:=19863552000) (lo:=876438119) (mid:=876443364) (hi:=876453692) (u:=5245) (v:=10328) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863300765=876443128 :=
  positive_midpoint (a:=19863183360) (b:=19863300765) (c:=19863306240) (lo:=876438119) (mid:=876443128) (hi:=876443364) (u:=5009) (v:=236) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863429120=876448585 :=
  positive_midpoint (a:=19863306240) (b:=19863429120) (c:=19863552000) (lo:=876443364) (mid:=876448585) (hi:=876453692) (u:=5221) (v:=5107) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863695323=876459777 :=
  positive_midpoint (a:=19863552000) (b:=19863695323) (c:=19863920640) (lo:=876453692) (mid:=876459777) (hi:=876469324) (u:=6085) (v:=9547) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863674880=876458916 :=
  positive_midpoint (a:=19863552000) (b:=19863674880) (c:=19863695323) (lo:=876453692) (mid:=876458916) (hi:=876459777) (u:=5224) (v:=861) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19863797760=876464122 :=
  positive_midpoint (a:=19863695323) (b:=19863797760) (c:=19863920640) (lo:=876459777) (mid:=876464122) (hi:=876469324) (u:=4345) (v:=5202) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864289280=876484890 :=
  positive_midpoint (a:=19863920640) (b:=19864289280) (c:=19864642328) (lo:=876469324) (mid:=876484890) (hi:=876499784) (u:=15566) (v:=14894) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864043520=876474477 :=
  positive_midpoint (a:=19863920640) (b:=19864043520) (c:=19864289280) (lo:=876469324) (mid:=876474477) (hi:=876484890) (u:=5153) (v:=10413) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864010981=876473122 :=
  positive_midpoint (a:=19863920640) (b:=19864010981) (c:=19864043520) (lo:=876469324) (mid:=876473122) (hi:=876474477) (u:=3798) (v:=1355) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864166400=876479681 :=
  positive_midpoint (a:=19864043520) (b:=19864166400) (c:=19864289280) (lo:=876474477) (mid:=876479681) (hi:=876484890) (u:=5204) (v:=5209) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864412160=876490039 :=
  positive_midpoint (a:=19864289280) (b:=19864412160) (c:=19864642328) (lo:=876484890) (mid:=876490039) (hi:=876499784) (u:=5149) (v:=9745) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864405568=876489751 :=
  positive_midpoint (a:=19864289280) (b:=19864405568) (c:=19864412160) (lo:=876484890) (mid:=876489751) (hi:=876490039) (u:=4861) (v:=288) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864535040=876495248 :=
  positive_midpoint (a:=19864412160) (b:=19864535040) (c:=19864642328) (lo:=876490039) (mid:=876495248) (hi:=876499784) (u:=5209) (v:=4536) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865395200=876531354 :=
  positive_midpoint (a:=19864642328) (b:=19865395200) (c:=19866132480) (lo:=876499784) (mid:=876531354) (hi:=876562387) (u:=31570) (v:=31033) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865026560=876515862 :=
  positive_midpoint (a:=19864642328) (b:=19865026560) (c:=19865395200) (lo:=876499784) (mid:=876515862) (hi:=876531354) (u:=16078) (v:=15492) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864780800=876505587 :=
  positive_midpoint (a:=19864642328) (b:=19864780800) (c:=19865026560) (lo:=876499784) (mid:=876505587) (hi:=876515862) (u:=5803) (v:=10275) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864657920=876500429 :=
  positive_midpoint (a:=19864642328) (b:=19864657920) (c:=19864780800) (lo:=876499784) (mid:=876500429) (hi:=876505587) (u:=645) (v:=5158) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19864903680=876510688 :=
  positive_midpoint (a:=19864780800) (b:=19864903680) (c:=19865026560) (lo:=876505587) (mid:=876510688) (hi:=876515862) (u:=5101) (v:=5174) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865272320=876526159 :=
  positive_midpoint (a:=19865026560) (b:=19865272320) (c:=19865395200) (lo:=876515862) (mid:=876526159) (hi:=876531354) (u:=10297) (v:=5195) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865149440=876520974 :=
  positive_midpoint (a:=19865026560) (b:=19865149440) (c:=19865272320) (lo:=876515862) (mid:=876520974) (hi:=876526159) (u:=5112) (v:=5185) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865352640=876529531 :=
  positive_midpoint (a:=19865272320) (b:=19865352640) (c:=19865395200) (lo:=876526159) (mid:=876529531) (hi:=876531354) (u:=3372) (v:=1823) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865668351=876542791 :=
  positive_midpoint (a:=19865395200) (b:=19865668351) (c:=19866132480) (lo:=876531354) (mid:=876542791) (hi:=876562387) (u:=11437) (v:=19596) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865589422=876539457 :=
  positive_midpoint (a:=19865395200) (b:=19865589422) (c:=19865668351) (lo:=876531354) (mid:=876539457) (hi:=876542791) (u:=8103) (v:=3334) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865518080=876536523 :=
  positive_midpoint (a:=19865395200) (b:=19865518080) (c:=19865589422) (lo:=876531354) (mid:=876536523) (hi:=876539457) (u:=5169) (v:=2934) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865640960=876541611 :=
  positive_midpoint (a:=19865589422) (b:=19865640960) (c:=19865668351) (lo:=876539457) (mid:=876541611) (hi:=876542791) (u:=2154) (v:=1180) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865886720=876552012 :=
  positive_midpoint (a:=19865668351) (b:=19865886720) (c:=19866132480) (lo:=876542791) (mid:=876552012) (hi:=876562387) (u:=9221) (v:=10375) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19865763840=876546785 :=
  positive_midpoint (a:=19865668351) (b:=19865763840) (c:=19865886720) (lo:=876542791) (mid:=876546785) (hi:=876552012) (u:=3994) (v:=5227) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866009600=876557199 :=
  positive_midpoint (a:=19865886720) (b:=19866009600) (c:=19866132480) (lo:=876552012) (mid:=876557199) (hi:=876562387) (u:=5187) (v:=5188) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank503501FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19860933741:ℕ).primeCounting=876343153 := c2059 h0 h1
theorem rank503483FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19861643789:ℕ).primeCounting=876373063 := c2066 h0 h1
theorem rank503453FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19862827314:ℕ).primeCounting=876423036 := c2077 h0 h1
theorem rank503441FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19863300764:ℕ).primeCounting=876443128 := c2081 h0 h1
theorem rank503431FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19863695322:ℕ).primeCounting=876459777 := c2086 h0 h1
theorem rank503423FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19864010980:ℕ).primeCounting=876473122 := c2089 h0 h1
theorem rank503413FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19864405567:ℕ).primeCounting=876489751 := c2093 h0 h1
theorem rank503407FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19864642327:ℕ).primeCounting=876499784 := c2096 h0 h1
theorem rank503389FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19865352639:ℕ).primeCounting=876529531 := c2103 h0 h1
theorem rank503383FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19865589421:ℕ).primeCounting=876539457 := c2106 h0 h1
theorem rank503381FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19865668350:ℕ).primeCounting=876542791 := c2108 h0 h1
end ConfirmedCensus19656990720To20160307200
