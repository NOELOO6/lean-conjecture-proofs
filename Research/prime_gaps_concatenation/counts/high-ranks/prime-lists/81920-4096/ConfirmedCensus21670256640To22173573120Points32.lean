module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21670256640To22173573120Boundaries
import ConfirmedCensus21670256640To22173573120Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21670256640To22173573120
theorem c2080 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884436480=961505098 :=
  positive_midpoint (a:=21881241600) (b:=21884436480) (c:=21887754240) (lo:=961371086) (mid:=961505098) (hi:=961644434) (u:=134012) (v:=139336) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882839040=961438161 :=
  positive_midpoint (a:=21881241600) (b:=21882839040) (c:=21884436480) (lo:=961371086) (mid:=961438161) (hi:=961505098) (u:=67075) (v:=66937) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881978880=961402066 :=
  positive_midpoint (a:=21881241600) (b:=21881978880) (c:=21882839040) (lo:=961371086) (mid:=961402066) (hi:=961438161) (u:=30980) (v:=36095) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881694431=961390051 :=
  positive_midpoint (a:=21881241600) (b:=21881694431) (c:=21881978880) (lo:=961371086) (mid:=961390051) (hi:=961402066) (u:=18965) (v:=12015) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881487360=961381490 :=
  positive_midpoint (a:=21881241600) (b:=21881487360) (c:=21881694431) (lo:=961371086) (mid:=961381490) (hi:=961390051) (u:=10404) (v:=8561) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881364480=961376287 :=
  positive_midpoint (a:=21881241600) (b:=21881364480) (c:=21881487360) (lo:=961371086) (mid:=961376287) (hi:=961381490) (u:=5201) (v:=5203) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881610240=961386571 :=
  positive_midpoint (a:=21881487360) (b:=21881610240) (c:=21881694431) (lo:=961381490) (mid:=961386571) (hi:=961390051) (u:=5081) (v:=3480) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881790194=961394112 :=
  positive_midpoint (a:=21881694431) (b:=21881790194) (c:=21881978880) (lo:=961390051) (mid:=961394112) (hi:=961402066) (u:=4061) (v:=7954) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881733120=961391709 :=
  positive_midpoint (a:=21881694431) (b:=21881733120) (c:=21881790194) (lo:=961390051) (mid:=961391709) (hi:=961394112) (u:=1658) (v:=2403) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21881856000=961396925 :=
  positive_midpoint (a:=21881790194) (b:=21881856000) (c:=21881978880) (lo:=961394112) (mid:=961396925) (hi:=961402066) (u:=2813) (v:=5141) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882347520=961417520 :=
  positive_midpoint (a:=21881978880) (b:=21882347520) (c:=21882839040) (lo:=961402066) (mid:=961417520) (hi:=961438161) (u:=15454) (v:=20641) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882224640=961412337 :=
  positive_midpoint (a:=21881978880) (b:=21882224640) (c:=21882347520) (lo:=961402066) (mid:=961412337) (hi:=961417520) (u:=10271) (v:=5183) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882101760=961407179 :=
  positive_midpoint (a:=21881978880) (b:=21882101760) (c:=21882224640) (lo:=961402066) (mid:=961407179) (hi:=961412337) (u:=5113) (v:=5158) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882269017=961414224 :=
  positive_midpoint (a:=21882224640) (b:=21882269017) (c:=21882347520) (lo:=961412337) (mid:=961414224) (hi:=961417520) (u:=1887) (v:=3296) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882593280=961427879 :=
  positive_midpoint (a:=21882347520) (b:=21882593280) (c:=21882839040) (lo:=961417520) (mid:=961427879) (hi:=961438161) (u:=10359) (v:=10282) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882470400=961422658 :=
  positive_midpoint (a:=21882347520) (b:=21882470400) (c:=21882593280) (lo:=961417520) (mid:=961422658) (hi:=961427879) (u:=5138) (v:=5221) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882716160=961433064 :=
  positive_midpoint (a:=21882593280) (b:=21882716160) (c:=21882839040) (lo:=961427879) (mid:=961433064) (hi:=961438161) (u:=5185) (v:=5097) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883699200=961474265 :=
  positive_midpoint (a:=21882839040) (b:=21883699200) (c:=21884436480) (lo:=961438161) (mid:=961474265) (hi:=961505098) (u:=36104) (v:=30833) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883207680=961453698 :=
  positive_midpoint (a:=21882839040) (b:=21883207680) (c:=21883699200) (lo:=961438161) (mid:=961453698) (hi:=961474265) (u:=15537) (v:=20567) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882961920=961443292 :=
  positive_midpoint (a:=21882839040) (b:=21882961920) (c:=21883207680) (lo:=961438161) (mid:=961443292) (hi:=961453698) (u:=5131) (v:=10406) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21882843632=961438367 :=
  positive_midpoint (a:=21882839040) (b:=21882843632) (c:=21882961920) (lo:=961438161) (mid:=961438367) (hi:=961443292) (u:=206) (v:=4925) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883084800=961448457 :=
  positive_midpoint (a:=21882961920) (b:=21883084800) (c:=21883207680) (lo:=961443292) (mid:=961448457) (hi:=961453698) (u:=5165) (v:=5241) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883453440=961463984 :=
  positive_midpoint (a:=21883207680) (b:=21883453440) (c:=21883699200) (lo:=961453698) (mid:=961463984) (hi:=961474265) (u:=10286) (v:=10281) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883330560=961458826 :=
  positive_midpoint (a:=21883207680) (b:=21883330560) (c:=21883453440) (lo:=961453698) (mid:=961458826) (hi:=961463984) (u:=5128) (v:=5158) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883576320=961469062 :=
  positive_midpoint (a:=21883453440) (b:=21883576320) (c:=21883699200) (lo:=961463984) (mid:=961469062) (hi:=961474265) (u:=5078) (v:=5203) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884067840=961489680 :=
  positive_midpoint (a:=21883699200) (b:=21884067840) (c:=21884436480) (lo:=961474265) (mid:=961489680) (hi:=961505098) (u:=15415) (v:=15418) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883822080=961479425 :=
  positive_midpoint (a:=21883699200) (b:=21883822080) (c:=21884067840) (lo:=961474265) (mid:=961479425) (hi:=961489680) (u:=5160) (v:=10255) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883801392=961478572 :=
  positive_midpoint (a:=21883699200) (b:=21883801392) (c:=21883822080) (lo:=961474265) (mid:=961478572) (hi:=961479425) (u:=4307) (v:=853) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21883944960=961484553 :=
  positive_midpoint (a:=21883822080) (b:=21883944960) (c:=21884067840) (lo:=961479425) (mid:=961484553) (hi:=961489680) (u:=5128) (v:=5127) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884280303=961498590 :=
  positive_midpoint (a:=21884067840) (b:=21884280303) (c:=21884436480) (lo:=961489680) (mid:=961498590) (hi:=961505098) (u:=8910) (v:=6508) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884190720=961494805 :=
  positive_midpoint (a:=21884067840) (b:=21884190720) (c:=21884280303) (lo:=961489680) (mid:=961494805) (hi:=961498590) (u:=5125) (v:=3785) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884313600=961499973 :=
  positive_midpoint (a:=21884280303) (b:=21884313600) (c:=21884436480) (lo:=961498590) (mid:=961499973) (hi:=961505098) (u:=1383) (v:=5125) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886279680=961582465 :=
  positive_midpoint (a:=21884436480) (b:=21886279680) (c:=21887754240) (lo:=961505098) (mid:=961582465) (hi:=961644434) (u:=77367) (v:=61969) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885419520=961546282 :=
  positive_midpoint (a:=21884436480) (b:=21885419520) (c:=21886279680) (lo:=961505098) (mid:=961546282) (hi:=961582465) (u:=41184) (v:=36183) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884928000=961525744 :=
  positive_midpoint (a:=21884436480) (b:=21884928000) (c:=21885419520) (lo:=961505098) (mid:=961525744) (hi:=961546282) (u:=20646) (v:=20538) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884682240=961515406 :=
  positive_midpoint (a:=21884436480) (b:=21884682240) (c:=21884928000) (lo:=961505098) (mid:=961515406) (hi:=961525744) (u:=10308) (v:=10338) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884559360=961510270 :=
  positive_midpoint (a:=21884436480) (b:=21884559360) (c:=21884682240) (lo:=961505098) (mid:=961510270) (hi:=961515406) (u:=5172) (v:=5136) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21884805120=961520599 :=
  positive_midpoint (a:=21884682240) (b:=21884805120) (c:=21884928000) (lo:=961515406) (mid:=961520599) (hi:=961525744) (u:=5193) (v:=5145) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885173760=961535985 :=
  positive_midpoint (a:=21884928000) (b:=21885173760) (c:=21885419520) (lo:=961525744) (mid:=961535985) (hi:=961546282) (u:=10241) (v:=10297) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885050880=961530863 :=
  positive_midpoint (a:=21884928000) (b:=21885050880) (c:=21885173760) (lo:=961525744) (mid:=961530863) (hi:=961535985) (u:=5119) (v:=5122) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885296640=961541151 :=
  positive_midpoint (a:=21885173760) (b:=21885296640) (c:=21885419520) (lo:=961535985) (mid:=961541151) (hi:=961546282) (u:=5166) (v:=5131) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885788160=961561834 :=
  positive_midpoint (a:=21885419520) (b:=21885788160) (c:=21886279680) (lo:=961546282) (mid:=961561834) (hi:=961582465) (u:=15552) (v:=20631) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885542400=961551503 :=
  positive_midpoint (a:=21885419520) (b:=21885542400) (c:=21885788160) (lo:=961546282) (mid:=961551503) (hi:=961561834) (u:=5221) (v:=10331) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885525570=961550802 :=
  positive_midpoint (a:=21885419520) (b:=21885525570) (c:=21885542400) (lo:=961546282) (mid:=961550802) (hi:=961551503) (u:=4520) (v:=701) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885665280=961556679 :=
  positive_midpoint (a:=21885542400) (b:=21885665280) (c:=21885788160) (lo:=961551503) (mid:=961556679) (hi:=961561834) (u:=5176) (v:=5155) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886033920=961572082 :=
  positive_midpoint (a:=21885788160) (b:=21886033920) (c:=21886279680) (lo:=961561834) (mid:=961572082) (hi:=961582465) (u:=10248) (v:=10383) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21885911040=961566944 :=
  positive_midpoint (a:=21885788160) (b:=21885911040) (c:=21886033920) (lo:=961561834) (mid:=961566944) (hi:=961572082) (u:=5110) (v:=5138) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886156800=961577258 :=
  positive_midpoint (a:=21886033920) (b:=21886156800) (c:=21886279680) (lo:=961572082) (mid:=961577258) (hi:=961582465) (u:=5176) (v:=5207) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887016960=961613406 :=
  positive_midpoint (a:=21886279680) (b:=21887016960) (c:=21887754240) (lo:=961582465) (mid:=961613406) (hi:=961644434) (u:=30941) (v:=31028) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886648320=961597876 :=
  positive_midpoint (a:=21886279680) (b:=21886648320) (c:=21887016960) (lo:=961582465) (mid:=961597876) (hi:=961613406) (u:=15411) (v:=15530) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886525440=961592645 :=
  positive_midpoint (a:=21886279680) (b:=21886525440) (c:=21886648320) (lo:=961582465) (mid:=961592645) (hi:=961597876) (u:=10180) (v:=5231) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886402560=961587604 :=
  positive_midpoint (a:=21886279680) (b:=21886402560) (c:=21886525440) (lo:=961582465) (mid:=961587604) (hi:=961592645) (u:=5139) (v:=5041) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886579369=961594918 :=
  positive_midpoint (a:=21886525440) (b:=21886579369) (c:=21886648320) (lo:=961592645) (mid:=961594918) (hi:=961597876) (u:=2273) (v:=2958) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886771200=961603097 :=
  positive_midpoint (a:=21886648320) (b:=21886771200) (c:=21887016960) (lo:=961597876) (mid:=961603097) (hi:=961613406) (u:=5221) (v:=10309) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886675174=961598990 :=
  positive_midpoint (a:=21886648320) (b:=21886675174) (c:=21886771200) (lo:=961597876) (mid:=961598990) (hi:=961603097) (u:=1114) (v:=4107) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21886894080=961608232 :=
  positive_midpoint (a:=21886771200) (b:=21886894080) (c:=21887016960) (lo:=961603097) (mid:=961608232) (hi:=961613406) (u:=5135) (v:=5174) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887508480=961634113 :=
  positive_midpoint (a:=21887016960) (b:=21887508480) (c:=21887754240) (lo:=961613406) (mid:=961634113) (hi:=961644434) (u:=20707) (v:=10321) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887262720=961623818 :=
  positive_midpoint (a:=21887016960) (b:=21887262720) (c:=21887508480) (lo:=961613406) (mid:=961623818) (hi:=961634113) (u:=10412) (v:=10295) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887139840=961618599 :=
  positive_midpoint (a:=21887016960) (b:=21887139840) (c:=21887262720) (lo:=961613406) (mid:=961618599) (hi:=961623818) (u:=5193) (v:=5219) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887385600=961628993 :=
  positive_midpoint (a:=21887262720) (b:=21887385600) (c:=21887508480) (lo:=961623818) (mid:=961628993) (hi:=961634113) (u:=5175) (v:=5120) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887631360=961639273 :=
  positive_midpoint (a:=21887508480) (b:=21887631360) (c:=21887754240) (lo:=961634113) (mid:=961639273) (hi:=961644434) (u:=5160) (v:=5161) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887537456=961635358 :=
  positive_midpoint (a:=21887508480) (b:=21887537456) (c:=21887631360) (lo:=961634113) (mid:=961635358) (hi:=961639273) (u:=1245) (v:=3915) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 21887729083=961643378 :=
  positive_midpoint (a:=21887631360) (b:=21887729083) (c:=21887754240) (lo:=961639273) (mid:=961643378) (hi:=961644434) (u:=4105) (v:=1056) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank457003FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21881694430:ℕ).primeCounting=961390051 := c2052 h0 h1
theorem rank457001FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21881790193:ℕ).primeCounting=961394112 := c2054 h0 h1
theorem rank456991FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21882269016:ℕ).primeCounting=961414224 := c2059 h0 h1
theorem rank456979FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21882843631:ℕ).primeCounting=961438367 := c2065 h0 h1
theorem rank456959FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21883801391:ℕ).primeCounting=961478572 := c2073 h0 h1
theorem rank456949FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21884280302:ℕ).primeCounting=961498590 := c2078 h0 h1
theorem rank456923FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21885525569:ℕ).primeCounting=961550802 := c2089 h0 h1
theorem rank456901FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21886579368:ℕ).primeCounting=961594918 := c2099 h0 h1
theorem rank456899FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21886675173:ℕ).primeCounting=961598990 := c2101 h0 h1
theorem rank456881FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21887537455:ℕ).primeCounting=961635358 := c2109 h0 h1
theorem rank456877FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (21887729082:ℕ).primeCounting=961643378 := c2111 h0 h1
end ConfirmedCensus21670256640To22173573120
