module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c2080 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496837120=1527048105 :=
  positive_midpoint (a:=35493273600) (b:=35496837120) (c:=35500769280) (lo:=1526901166) (mid:=1527048105) (hi:=1527210116) (u:=146939) (v:=162011) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495116800=1526977244 :=
  positive_midpoint (a:=35493273600) (b:=35495116800) (c:=35496837120) (lo:=1526901166) (mid:=1526977244) (hi:=1527048105) (u:=76078) (v:=70861) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494133760=1526936554 :=
  positive_midpoint (a:=35493273600) (b:=35494133760) (c:=35495116800) (lo:=1526901166) (mid:=1526936554) (hi:=1526977244) (u:=35388) (v:=40690) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493765120=1526921403 :=
  positive_midpoint (a:=35493273600) (b:=35493765120) (c:=35494133760) (lo:=1526901166) (mid:=1526921403) (hi:=1526936554) (u:=20237) (v:=15151) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493519360=1526911283 :=
  positive_midpoint (a:=35493273600) (b:=35493519360) (c:=35493765120) (lo:=1526901166) (mid:=1526911283) (hi:=1526921403) (u:=10117) (v:=10120) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493396480=1526906241 :=
  positive_midpoint (a:=35493273600) (b:=35493396480) (c:=35493519360) (lo:=1526901166) (mid:=1526906241) (hi:=1526911283) (u:=5075) (v:=5042) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493642240=1526916347 :=
  positive_midpoint (a:=35493519360) (b:=35493642240) (c:=35493765120) (lo:=1526911283) (mid:=1526916347) (hi:=1526921403) (u:=5064) (v:=5056) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494010880=1526931499 :=
  positive_midpoint (a:=35493765120) (b:=35494010880) (c:=35494133760) (lo:=1526921403) (mid:=1526931499) (hi:=1526936554) (u:=10096) (v:=5055) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493888000=1526926461 :=
  positive_midpoint (a:=35493765120) (b:=35493888000) (c:=35494010880) (lo:=1526921403) (mid:=1526926461) (hi:=1526931499) (u:=5058) (v:=5038) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494095558=1526934973 :=
  positive_midpoint (a:=35494010880) (b:=35494095558) (c:=35494133760) (lo:=1526931499) (mid:=1526934973) (hi:=1526936554) (u:=3474) (v:=1581) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494625280=1526956912 :=
  positive_midpoint (a:=35494133760) (b:=35494625280) (c:=35495116800) (lo:=1526936554) (mid:=1526956912) (hi:=1526977244) (u:=20358) (v:=20332) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494379520=1526946890 :=
  positive_midpoint (a:=35494133760) (b:=35494379520) (c:=35494625280) (lo:=1526936554) (mid:=1526946890) (hi:=1526956912) (u:=10336) (v:=10022) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494256640=1526941750 :=
  positive_midpoint (a:=35494133760) (b:=35494256640) (c:=35494379520) (lo:=1526936554) (mid:=1526941750) (hi:=1526946890) (u:=5196) (v:=5140) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494502400=1526951865 :=
  positive_midpoint (a:=35494379520) (b:=35494502400) (c:=35494625280) (lo:=1526946890) (mid:=1526951865) (hi:=1526956912) (u:=4975) (v:=5047) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494871040=1526967096 :=
  positive_midpoint (a:=35494625280) (b:=35494871040) (c:=35495116800) (lo:=1526956912) (mid:=1526967096) (hi:=1526977244) (u:=10184) (v:=10148) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494748160=1526962034 :=
  positive_midpoint (a:=35494625280) (b:=35494748160) (c:=35494871040) (lo:=1526956912) (mid:=1526962034) (hi:=1526967096) (u:=5122) (v:=5062) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35494993920=1526972155 :=
  positive_midpoint (a:=35494871040) (b:=35494993920) (c:=35495116800) (lo:=1526967096) (mid:=1526972155) (hi:=1526977244) (u:=5059) (v:=5089) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496099840=1527017816 :=
  positive_midpoint (a:=35495116800) (b:=35496099840) (c:=35496837120) (lo:=1526977244) (mid:=1527017816) (hi:=1527048105) (u:=40572) (v:=30289) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495608320=1526997459 :=
  positive_midpoint (a:=35495116800) (b:=35495608320) (c:=35496099840) (lo:=1526977244) (mid:=1526997459) (hi:=1527017816) (u:=20215) (v:=20357) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495362560=1526987402 :=
  positive_midpoint (a:=35495116800) (b:=35495362560) (c:=35495608320) (lo:=1526977244) (mid:=1526987402) (hi:=1526997459) (u:=10158) (v:=10057) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495239680=1526982274 :=
  positive_midpoint (a:=35495116800) (b:=35495239680) (c:=35495362560) (lo:=1526977244) (mid:=1526982274) (hi:=1526987402) (u:=5030) (v:=5128) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495485440=1526992440 :=
  positive_midpoint (a:=35495362560) (b:=35495485440) (c:=35495608320) (lo:=1526987402) (mid:=1526992440) (hi:=1526997459) (u:=5038) (v:=5019) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495854080=1527007658 :=
  positive_midpoint (a:=35495608320) (b:=35495854080) (c:=35496099840) (lo:=1526997459) (mid:=1527007658) (hi:=1527017816) (u:=10199) (v:=10158) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495731200=1527002524 :=
  positive_midpoint (a:=35495608320) (b:=35495731200) (c:=35495854080) (lo:=1526997459) (mid:=1527002524) (hi:=1527007658) (u:=5065) (v:=5134) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35495976960=1527012745 :=
  positive_midpoint (a:=35495854080) (b:=35495976960) (c:=35496099840) (lo:=1527007658) (mid:=1527012745) (hi:=1527017816) (u:=5087) (v:=5071) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496468480=1527033055 :=
  positive_midpoint (a:=35496099840) (b:=35496468480) (c:=35496837120) (lo:=1527017816) (mid:=1527033055) (hi:=1527048105) (u:=15239) (v:=15050) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496345600=1527027994 :=
  positive_midpoint (a:=35496099840) (b:=35496345600) (c:=35496468480) (lo:=1527017816) (mid:=1527027994) (hi:=1527033055) (u:=10178) (v:=5061) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496222720=1527022836 :=
  positive_midpoint (a:=35496099840) (b:=35496222720) (c:=35496345600) (lo:=1527017816) (mid:=1527022836) (hi:=1527027994) (u:=5020) (v:=5158) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496363398=1527028704 :=
  positive_midpoint (a:=35496345600) (b:=35496363398) (c:=35496468480) (lo:=1527027994) (mid:=1527028704) (hi:=1527033055) (u:=710) (v:=4351) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496615398=1527039060 :=
  positive_midpoint (a:=35496468480) (b:=35496615398) (c:=35496837120) (lo:=1527033055) (mid:=1527039060) (hi:=1527048105) (u:=6005) (v:=9045) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496591360=1527038041 :=
  positive_midpoint (a:=35496468480) (b:=35496591360) (c:=35496615398) (lo:=1527033055) (mid:=1527038041) (hi:=1527039060) (u:=4986) (v:=1019) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496714240=1527043101 :=
  positive_midpoint (a:=35496615398) (b:=35496714240) (c:=35496837120) (lo:=1527039060) (mid:=1527043101) (hi:=1527048105) (u:=4041) (v:=5004) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498803200=1527128963 :=
  positive_midpoint (a:=35496837120) (b:=35498803200) (c:=35500769280) (lo:=1527048105) (mid:=1527128963) (hi:=1527210116) (u:=80858) (v:=81153) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497820160=1527088444 :=
  positive_midpoint (a:=35496837120) (b:=35497820160) (c:=35498803200) (lo:=1527048105) (mid:=1527088444) (hi:=1527128963) (u:=40339) (v:=40519) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497328640=1527068317 :=
  positive_midpoint (a:=35496837120) (b:=35497328640) (c:=35497820160) (lo:=1527048105) (mid:=1527068317) (hi:=1527088444) (u:=20212) (v:=20127) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497082880=1527058240 :=
  positive_midpoint (a:=35496837120) (b:=35497082880) (c:=35497328640) (lo:=1527048105) (mid:=1527058240) (hi:=1527068317) (u:=10135) (v:=10077) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35496960000=1527053155 :=
  positive_midpoint (a:=35496837120) (b:=35496960000) (c:=35497082880) (lo:=1527048105) (mid:=1527053155) (hi:=1527058240) (u:=5050) (v:=5085) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497205760=1527063273 :=
  positive_midpoint (a:=35497082880) (b:=35497205760) (c:=35497328640) (lo:=1527058240) (mid:=1527063273) (hi:=1527068317) (u:=5033) (v:=5044) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497574400=1527078423 :=
  positive_midpoint (a:=35497328640) (b:=35497574400) (c:=35497820160) (lo:=1527068317) (mid:=1527078423) (hi:=1527088444) (u:=10106) (v:=10021) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497451520=1527073401 :=
  positive_midpoint (a:=35497328640) (b:=35497451520) (c:=35497574400) (lo:=1527068317) (mid:=1527073401) (hi:=1527078423) (u:=5084) (v:=5022) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497697280=1527083456 :=
  positive_midpoint (a:=35497574400) (b:=35497697280) (c:=35497820160) (lo:=1527078423) (mid:=1527083456) (hi:=1527088444) (u:=5033) (v:=4988) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498311680=1527108733 :=
  positive_midpoint (a:=35497820160) (b:=35498311680) (c:=35498803200) (lo:=1527088444) (mid:=1527108733) (hi:=1527128963) (u:=20289) (v:=20230) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498065920=1527098596 :=
  positive_midpoint (a:=35497820160) (b:=35498065920) (c:=35498311680) (lo:=1527088444) (mid:=1527098596) (hi:=1527108733) (u:=10152) (v:=10137) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35497943040=1527093482 :=
  positive_midpoint (a:=35497820160) (b:=35497943040) (c:=35498065920) (lo:=1527088444) (mid:=1527093482) (hi:=1527098596) (u:=5038) (v:=5114) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498188800=1527103703 :=
  positive_midpoint (a:=35498065920) (b:=35498188800) (c:=35498311680) (lo:=1527098596) (mid:=1527103703) (hi:=1527108733) (u:=5107) (v:=5030) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498557440=1527118876 :=
  positive_midpoint (a:=35498311680) (b:=35498557440) (c:=35498803200) (lo:=1527108733) (mid:=1527118876) (hi:=1527128963) (u:=10143) (v:=10087) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498434560=1527113814 :=
  positive_midpoint (a:=35498311680) (b:=35498434560) (c:=35498557440) (lo:=1527108733) (mid:=1527113814) (hi:=1527118876) (u:=5081) (v:=5062) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498680320=1527123950 :=
  positive_midpoint (a:=35498557440) (b:=35498680320) (c:=35498803200) (lo:=1527118876) (mid:=1527123950) (hi:=1527128963) (u:=5074) (v:=5013) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499786240=1527169557 :=
  positive_midpoint (a:=35498803200) (b:=35499786240) (c:=35500769280) (lo:=1527128963) (mid:=1527169557) (hi:=1527210116) (u:=40594) (v:=40559) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499294720=1527149308 :=
  positive_midpoint (a:=35498803200) (b:=35499294720) (c:=35499786240) (lo:=1527128963) (mid:=1527149308) (hi:=1527169557) (u:=20345) (v:=20249) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499048960=1527139150 :=
  positive_midpoint (a:=35498803200) (b:=35499048960) (c:=35499294720) (lo:=1527128963) (mid:=1527139150) (hi:=1527149308) (u:=10187) (v:=10158) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35498926080=1527134075 :=
  positive_midpoint (a:=35498803200) (b:=35498926080) (c:=35499048960) (lo:=1527128963) (mid:=1527134075) (hi:=1527139150) (u:=5112) (v:=5075) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499171840=1527144209 :=
  positive_midpoint (a:=35499048960) (b:=35499171840) (c:=35499294720) (lo:=1527139150) (mid:=1527144209) (hi:=1527149308) (u:=5059) (v:=5099) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499540480=1527159581 :=
  positive_midpoint (a:=35499294720) (b:=35499540480) (c:=35499786240) (lo:=1527149308) (mid:=1527159581) (hi:=1527169557) (u:=10273) (v:=9976) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499417600=1527154443 :=
  positive_midpoint (a:=35499294720) (b:=35499417600) (c:=35499540480) (lo:=1527149308) (mid:=1527154443) (hi:=1527159581) (u:=5135) (v:=5138) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499663360=1527164546 :=
  positive_midpoint (a:=35499540480) (b:=35499663360) (c:=35499786240) (lo:=1527159581) (mid:=1527164546) (hi:=1527169557) (u:=4965) (v:=5011) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35500277760=1527189835 :=
  positive_midpoint (a:=35499786240) (b:=35500277760) (c:=35500769280) (lo:=1527169557) (mid:=1527189835) (hi:=1527210116) (u:=20278) (v:=20281) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35500032000=1527179623 :=
  positive_midpoint (a:=35499786240) (b:=35500032000) (c:=35500277760) (lo:=1527169557) (mid:=1527179623) (hi:=1527189835) (u:=10066) (v:=10212) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35499909120=1527174634 :=
  positive_midpoint (a:=35499786240) (b:=35499909120) (c:=35500032000) (lo:=1527169557) (mid:=1527174634) (hi:=1527179623) (u:=5077) (v:=4989) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35500154880=1527184695 :=
  positive_midpoint (a:=35500032000) (b:=35500154880) (c:=35500277760) (lo:=1527179623) (mid:=1527184695) (hi:=1527189835) (u:=5072) (v:=5140) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35500523520=1527199836 :=
  positive_midpoint (a:=35500277760) (b:=35500523520) (c:=35500769280) (lo:=1527189835) (mid:=1527199836) (hi:=1527210116) (u:=10001) (v:=10280) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35500400640=1527194814 :=
  positive_midpoint (a:=35500277760) (b:=35500400640) (c:=35500523520) (lo:=1527189835) (mid:=1527194814) (hi:=1527199836) (u:=4979) (v:=5022) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35500646400=1527204919 :=
  positive_midpoint (a:=35500523520) (b:=35500646400) (c:=35500769280) (lo:=1527199836) (mid:=1527204919) (hi:=1527210116) (u:=5083) (v:=5197) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank281737FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35494095557:ℕ).primeCounting=1526934973 := c2055 h0 h1
theorem rank281719FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35496363397:ℕ).primeCounting=1527028704 := c2075 h0 h1
theorem rank281717FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35496615397:ℕ).primeCounting=1527039060 := c2078 h0 h1
end ConfirmedCensus35259801600To35763118080
