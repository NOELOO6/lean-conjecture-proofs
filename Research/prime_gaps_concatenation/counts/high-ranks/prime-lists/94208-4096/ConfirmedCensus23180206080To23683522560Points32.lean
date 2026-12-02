module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c2080 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396966400=1024940285 :=
  positive_midpoint (a:=23394140160) (b:=23396966400) (c:=23400284160) (lo:=1024822195) (mid:=1024940285) (hi:=1025079043) (u:=118090) (v:=138758) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395491840=1024878658 :=
  positive_midpoint (a:=23394140160) (b:=23395491840) (c:=23396966400) (lo:=1024822195) (mid:=1024878658) (hi:=1024940285) (u:=56463) (v:=61627) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394754560=1024847687 :=
  positive_midpoint (a:=23394140160) (b:=23394754560) (c:=23395491840) (lo:=1024822195) (mid:=1024847687) (hi:=1024878658) (u:=25492) (v:=30971) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394494340=1024837015 :=
  positive_midpoint (a:=23394140160) (b:=23394494340) (c:=23394754560) (lo:=1024822195) (mid:=1024837015) (hi:=1024847687) (u:=14820) (v:=10672) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394263040=1024827291 :=
  positive_midpoint (a:=23394140160) (b:=23394263040) (c:=23394494340) (lo:=1024822195) (mid:=1024827291) (hi:=1024837015) (u:=5096) (v:=9724) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394165963=1024823300 :=
  positive_midpoint (a:=23394140160) (b:=23394165963) (c:=23394263040) (lo:=1024822195) (mid:=1024823300) (hi:=1024827291) (u:=1105) (v:=3991) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394385920=1024832497 :=
  positive_midpoint (a:=23394263040) (b:=23394385920) (c:=23394494340) (lo:=1024827291) (mid:=1024832497) (hi:=1024837015) (u:=5206) (v:=4518) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394631680=1024842718 :=
  positive_midpoint (a:=23394494340) (b:=23394631680) (c:=23394754560) (lo:=1024837015) (mid:=1024842718) (hi:=1024847687) (u:=5703) (v:=4969) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394508800=1024837610 :=
  positive_midpoint (a:=23394494340) (b:=23394508800) (c:=23394631680) (lo:=1024837015) (mid:=1024837610) (hi:=1024842718) (u:=595) (v:=5108) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394713263=1024846020 :=
  positive_midpoint (a:=23394631680) (b:=23394713263) (c:=23394754560) (lo:=1024842718) (mid:=1024846020) (hi:=1024847687) (u:=3302) (v:=1667) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395151121=1024864344 :=
  positive_midpoint (a:=23394754560) (b:=23395151121) (c:=23395491840) (lo:=1024847687) (mid:=1024864344) (hi:=1024878658) (u:=16657) (v:=14314) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395000320=1024858051 :=
  positive_midpoint (a:=23394754560) (b:=23395000320) (c:=23395151121) (lo:=1024847687) (mid:=1024858051) (hi:=1024864344) (u:=10364) (v:=6293) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394877440=1024852919 :=
  positive_midpoint (a:=23394754560) (b:=23394877440) (c:=23395000320) (lo:=1024847687) (mid:=1024852919) (hi:=1024858051) (u:=5232) (v:=5132) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395123200=1024863197 :=
  positive_midpoint (a:=23395000320) (b:=23395123200) (c:=23395151121) (lo:=1024858051) (mid:=1024863197) (hi:=1024864344) (u:=5146) (v:=1147) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395368960=1024873574 :=
  positive_midpoint (a:=23395151121) (b:=23395368960) (c:=23395491840) (lo:=1024864344) (mid:=1024873574) (hi:=1024878658) (u:=9230) (v:=5084) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395246080=1024868345 :=
  positive_midpoint (a:=23395151121) (b:=23395246080) (c:=23395368960) (lo:=1024864344) (mid:=1024868345) (hi:=1024873574) (u:=4001) (v:=5229) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395479526=1024878134 :=
  positive_midpoint (a:=23395368960) (b:=23395479526) (c:=23395491840) (lo:=1024873574) (mid:=1024878134) (hi:=1024878658) (u:=4560) (v:=524) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396136363=1024905570 :=
  positive_midpoint (a:=23395491840) (b:=23396136363) (c:=23396966400) (lo:=1024878658) (mid:=1024905570) (hi:=1024940285) (u:=26912) (v:=34715) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395860480=1024894082 :=
  positive_midpoint (a:=23395491840) (b:=23395860480) (c:=23396136363) (lo:=1024878658) (mid:=1024894082) (hi:=1024905570) (u:=15424) (v:=11488) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395698467=1024887281 :=
  positive_midpoint (a:=23395491840) (b:=23395698467) (c:=23395860480) (lo:=1024878658) (mid:=1024887281) (hi:=1024894082) (u:=8623) (v:=6801) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395614720=1024883808 :=
  positive_midpoint (a:=23395491840) (b:=23395614720) (c:=23395698467) (lo:=1024878658) (mid:=1024883808) (hi:=1024887281) (u:=5150) (v:=3473) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395737600=1024888912 :=
  positive_midpoint (a:=23395698467) (b:=23395737600) (c:=23395860480) (lo:=1024887281) (mid:=1024888912) (hi:=1024894082) (u:=1631) (v:=5170) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396026887=1024901014 :=
  positive_midpoint (a:=23395860480) (b:=23396026887) (c:=23396136363) (lo:=1024894082) (mid:=1024901014) (hi:=1024905570) (u:=6932) (v:=4556) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23395983360=1024899225 :=
  positive_midpoint (a:=23395860480) (b:=23395983360) (c:=23396026887) (lo:=1024894082) (mid:=1024899225) (hi:=1024901014) (u:=5143) (v:=1789) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396106240=1024904291 :=
  positive_midpoint (a:=23396026887) (b:=23396106240) (c:=23396136363) (lo:=1024901014) (mid:=1024904291) (hi:=1024905570) (u:=3277) (v:=1279) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396474880=1024919736 :=
  positive_midpoint (a:=23396136363) (b:=23396474880) (c:=23396966400) (lo:=1024905570) (mid:=1024919736) (hi:=1024940285) (u:=14166) (v:=20549) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396352000=1024914569 :=
  positive_midpoint (a:=23396136363) (b:=23396352000) (c:=23396474880) (lo:=1024905570) (mid:=1024914569) (hi:=1024919736) (u:=8999) (v:=5167) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396229120=1024909471 :=
  positive_midpoint (a:=23396136363) (b:=23396229120) (c:=23396352000) (lo:=1024905570) (mid:=1024909471) (hi:=1024914569) (u:=3901) (v:=5098) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396355316=1024914701 :=
  positive_midpoint (a:=23396352000) (b:=23396355316) (c:=23396474880) (lo:=1024914569) (mid:=1024914701) (hi:=1024919736) (u:=132) (v:=5035) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396720640=1024930009 :=
  positive_midpoint (a:=23396474880) (b:=23396720640) (c:=23396966400) (lo:=1024919736) (mid:=1024930009) (hi:=1024940285) (u:=10273) (v:=10276) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396597760=1024924879 :=
  positive_midpoint (a:=23396474880) (b:=23396597760) (c:=23396720640) (lo:=1024919736) (mid:=1024924879) (hi:=1024930009) (u:=5143) (v:=5130) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23396843520=1024935139 :=
  positive_midpoint (a:=23396720640) (b:=23396843520) (c:=23396966400) (lo:=1024930009) (mid:=1024935139) (hi:=1024940285) (u:=5130) (v:=5146) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398563840=1025007125 :=
  positive_midpoint (a:=23396966400) (b:=23398563840) (c:=23400284160) (lo:=1024940285) (mid:=1025007125) (hi:=1025079043) (u:=66840) (v:=71918) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397826560=1024976352 :=
  positive_midpoint (a:=23396966400) (b:=23397826560) (c:=23398563840) (lo:=1024940285) (mid:=1024976352) (hi:=1025007125) (u:=36067) (v:=30773) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397335040=1024955724 :=
  positive_midpoint (a:=23396966400) (b:=23397335040) (c:=23397826560) (lo:=1024940285) (mid:=1024955724) (hi:=1024976352) (u:=15439) (v:=20628) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397121687=1024946855 :=
  positive_midpoint (a:=23396966400) (b:=23397121687) (c:=23397335040) (lo:=1024940285) (mid:=1024946855) (hi:=1024955724) (u:=6570) (v:=8869) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397089280=1024945524 :=
  positive_midpoint (a:=23396966400) (b:=23397089280) (c:=23397121687) (lo:=1024940285) (mid:=1024945524) (hi:=1024946855) (u:=5239) (v:=1331) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397212160=1024950608 :=
  positive_midpoint (a:=23397121687) (b:=23397212160) (c:=23397335040) (lo:=1024946855) (mid:=1024950608) (hi:=1024955724) (u:=3753) (v:=5116) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397580800=1024966075 :=
  positive_midpoint (a:=23397335040) (b:=23397580800) (c:=23397826560) (lo:=1024955724) (mid:=1024966075) (hi:=1024976352) (u:=10351) (v:=10277) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397457920=1024960896 :=
  positive_midpoint (a:=23397335040) (b:=23397457920) (c:=23397580800) (lo:=1024955724) (mid:=1024960896) (hi:=1024966075) (u:=5172) (v:=5179) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397703680=1024971264 :=
  positive_midpoint (a:=23397580800) (b:=23397703680) (c:=23397826560) (lo:=1024966075) (mid:=1024971264) (hi:=1024976352) (u:=5189) (v:=5088) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398318080=1024996904 :=
  positive_midpoint (a:=23397826560) (b:=23398318080) (c:=23398563840) (lo:=1024976352) (mid:=1024996904) (hi:=1025007125) (u:=20552) (v:=10221) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398072320=1024986586 :=
  positive_midpoint (a:=23397826560) (b:=23398072320) (c:=23398318080) (lo:=1024976352) (mid:=1024986586) (hi:=1024996904) (u:=10234) (v:=10318) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23397949440=1024981447 :=
  positive_midpoint (a:=23397826560) (b:=23397949440) (c:=23398072320) (lo:=1024976352) (mid:=1024981447) (hi:=1024986586) (u:=5095) (v:=5139) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398195200=1024991746 :=
  positive_midpoint (a:=23398072320) (b:=23398195200) (c:=23398318080) (lo:=1024986586) (mid:=1024991746) (hi:=1024996904) (u:=5160) (v:=5158) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398435581=1025001871 :=
  positive_midpoint (a:=23398318080) (b:=23398435581) (c:=23398563840) (lo:=1024996904) (mid:=1025001871) (hi:=1025007125) (u:=4967) (v:=5254) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398326084=1024997232 :=
  positive_midpoint (a:=23398318080) (b:=23398326084) (c:=23398435581) (lo:=1024996904) (mid:=1024997232) (hi:=1025001871) (u:=328) (v:=4639) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398440960=1025002078 :=
  positive_midpoint (a:=23398435581) (b:=23398440960) (c:=23398563840) (lo:=1025001871) (mid:=1025002078) (hi:=1025007125) (u:=207) (v:=5047) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399424000=1025043078 :=
  positive_midpoint (a:=23398563840) (b:=23399424000) (c:=23400284160) (lo:=1025007125) (mid:=1025043078) (hi:=1025079043) (u:=35953) (v:=35965) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398983081=1025024663 :=
  positive_midpoint (a:=23398563840) (b:=23398983081) (c:=23399424000) (lo:=1025007125) (mid:=1025024663) (hi:=1025043078) (u:=17538) (v:=18415) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398809600=1025017425 :=
  positive_midpoint (a:=23398563840) (b:=23398809600) (c:=23398983081) (lo:=1025007125) (mid:=1025017425) (hi:=1025024663) (u:=10300) (v:=7238) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398686720=1025012275 :=
  positive_midpoint (a:=23398563840) (b:=23398686720) (c:=23398809600) (lo:=1025007125) (mid:=1025012275) (hi:=1025017425) (u:=5150) (v:=5150) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23398932480=1025022560 :=
  positive_midpoint (a:=23398809600) (b:=23398932480) (c:=23398983081) (lo:=1025017425) (mid:=1025022560) (hi:=1025024663) (u:=5135) (v:=2103) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399178240=1025032757 :=
  positive_midpoint (a:=23398983081) (b:=23399178240) (c:=23399424000) (lo:=1025024663) (mid:=1025032757) (hi:=1025043078) (u:=8094) (v:=10321) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399055360=1025027708 :=
  positive_midpoint (a:=23398983081) (b:=23399055360) (c:=23399178240) (lo:=1025024663) (mid:=1025027708) (hi:=1025032757) (u:=3045) (v:=5049) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399301120=1025037905 :=
  positive_midpoint (a:=23399178240) (b:=23399301120) (c:=23399424000) (lo:=1025032757) (mid:=1025037905) (hi:=1025043078) (u:=5148) (v:=5173) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399915520=1025063604 :=
  positive_midpoint (a:=23399424000) (b:=23399915520) (c:=23400284160) (lo:=1025043078) (mid:=1025063604) (hi:=1025079043) (u:=20526) (v:=15439) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399669760=1025053299 :=
  positive_midpoint (a:=23399424000) (b:=23399669760) (c:=23399915520) (lo:=1025043078) (mid:=1025053299) (hi:=1025063604) (u:=10221) (v:=10305) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399546880=1025048170 :=
  positive_midpoint (a:=23399424000) (b:=23399546880) (c:=23399669760) (lo:=1025043078) (mid:=1025048170) (hi:=1025053299) (u:=5092) (v:=5129) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399792640=1025058444 :=
  positive_midpoint (a:=23399669760) (b:=23399792640) (c:=23399915520) (lo:=1025053299) (mid:=1025058444) (hi:=1025063604) (u:=5145) (v:=5160) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23400038400=1025068791 :=
  positive_midpoint (a:=23399915520) (b:=23400038400) (c:=23400284160) (lo:=1025063604) (mid:=1025068791) (hi:=1025079043) (u:=5187) (v:=10252) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23399968645=1025065841 :=
  positive_midpoint (a:=23399915520) (b:=23399968645) (c:=23400038400) (lo:=1025063604) (mid:=1025065841) (hi:=1025068791) (u:=2237) (v:=2950) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23400161280=1025073871 :=
  positive_midpoint (a:=23400038400) (b:=23400161280) (c:=23400284160) (lo:=1025068791) (mid:=1025073871) (hi:=1025079043) (u:=5080) (v:=5172) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank427457FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23394165962:ℕ).primeCounting=1024823300 := c2049 h0 h1
theorem rank427451FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23394494339:ℕ).primeCounting=1024837015 := c2052 h0 h1
theorem rank427447FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23394713262:ℕ).primeCounting=1024846020 := c2055 h0 h1
theorem rank427439FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23395151120:ℕ).primeCounting=1024864344 := c2060 h0 h1
theorem rank427433FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23395479525:ℕ).primeCounting=1024878134 := c2063 h0 h1
theorem rank427429FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23395698466:ℕ).primeCounting=1024887281 := c2066 h0 h1
theorem rank427423FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23396026886:ℕ).primeCounting=1024901014 := c2070 h0 h1
theorem rank427421FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23396136362:ℕ).primeCounting=1024905570 := c2072 h0 h1
theorem rank427417FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23396355315:ℕ).primeCounting=1024914701 := c2075 h0 h1
theorem rank427403FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23397121686:ℕ).primeCounting=1024946855 := c2082 h0 h1
theorem rank427381FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23398326083:ℕ).primeCounting=1024997232 := c2093 h0 h1
theorem rank427379FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23398435580:ℕ).primeCounting=1025001871 := c2094 h0 h1
theorem rank427369FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23398983080:ℕ).primeCounting=1025024663 := c2100 h0 h1
theorem rank427351FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23399968644:ℕ).primeCounting=1025065841 := c2109 h0 h1
end ConfirmedCensus23180206080To23683522560
