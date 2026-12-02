module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11729756160To12107243520Boundaries
import ConfirmedCensus11729756160To12107243520Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11729756160To12107243520
theorem c2080 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885936640=536641141 :=
  positive_midpoint (a:=11883233280) (b:=11885936640) (c:=11887902720) (lo:=536524709) (mid:=536641141) (hi:=536725826) (u:=116432) (v:=84685) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884707840=536588344 :=
  positive_midpoint (a:=11883233280) (b:=11884707840) (c:=11885936640) (lo:=536524709) (mid:=536588344) (hi:=536641141) (u:=63635) (v:=52797) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884120320=536563066 :=
  positive_midpoint (a:=11883233280) (b:=11884120320) (c:=11884707840) (lo:=536524709) (mid:=536563066) (hi:=536588344) (u:=38357) (v:=25278) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11883724800=536546014 :=
  positive_midpoint (a:=11883233280) (b:=11883724800) (c:=11884120320) (lo:=536524709) (mid:=536546014) (hi:=536563066) (u:=21305) (v:=17052) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11883479040=536535411 :=
  positive_midpoint (a:=11883233280) (b:=11883479040) (c:=11883724800) (lo:=536524709) (mid:=536535411) (hi:=536546014) (u:=10702) (v:=10603) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11883356160=536530044 :=
  positive_midpoint (a:=11883233280) (b:=11883356160) (c:=11883479040) (lo:=536524709) (mid:=536530044) (hi:=536535411) (u:=5335) (v:=5367) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11883601920=536540750 :=
  positive_midpoint (a:=11883479040) (b:=11883601920) (c:=11883724800) (lo:=536535411) (mid:=536540750) (hi:=536546014) (u:=5339) (v:=5264) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11883970560=536556561 :=
  positive_midpoint (a:=11883724800) (b:=11883970560) (c:=11884120320) (lo:=536546014) (mid:=536556561) (hi:=536563066) (u:=10547) (v:=6505) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11883847680=536551261 :=
  positive_midpoint (a:=11883724800) (b:=11883847680) (c:=11883970560) (lo:=536546014) (mid:=536551261) (hi:=536556561) (u:=5247) (v:=5300) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884093440=536561883 :=
  positive_midpoint (a:=11883970560) (b:=11884093440) (c:=11884120320) (lo:=536556561) (mid:=536561883) (hi:=536563066) (u:=5322) (v:=1183) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884339200=536572532 :=
  positive_midpoint (a:=11884120320) (b:=11884339200) (c:=11884707840) (lo:=536563066) (mid:=536572532) (hi:=536588344) (u:=9466) (v:=15812) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884216320=536567219 :=
  positive_midpoint (a:=11884120320) (b:=11884216320) (c:=11884339200) (lo:=536563066) (mid:=536567219) (hi:=536572532) (u:=4153) (v:=5313) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884148567=536564329 :=
  positive_midpoint (a:=11884120320) (b:=11884148567) (c:=11884216320) (lo:=536563066) (mid:=536564329) (hi:=536567219) (u:=1263) (v:=2890) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884289801=536570388 :=
  positive_midpoint (a:=11884216320) (b:=11884289801) (c:=11884339200) (lo:=536567219) (mid:=536570388) (hi:=536572532) (u:=3169) (v:=2144) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884572281=536582560 :=
  positive_midpoint (a:=11884339200) (b:=11884572281) (c:=11884707840) (lo:=536572532) (mid:=536582560) (hi:=536588344) (u:=10028) (v:=5784) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884462080=536577883 :=
  positive_midpoint (a:=11884339200) (b:=11884462080) (c:=11884572281) (lo:=536572532) (mid:=536577883) (hi:=536582560) (u:=5351) (v:=4677) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884584960=536583063 :=
  positive_midpoint (a:=11884572281) (b:=11884584960) (c:=11884707840) (lo:=536582560) (mid:=536583063) (hi:=536588344) (u:=503) (v:=5281) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885322240=536614677 :=
  positive_midpoint (a:=11884707840) (b:=11885322240) (c:=11885936640) (lo:=536588344) (mid:=536614677) (hi:=536641141) (u:=26333) (v:=26464) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884996025=536600715 :=
  positive_midpoint (a:=11884707840) (b:=11884996025) (c:=11885322240) (lo:=536588344) (mid:=536600715) (hi:=536614677) (u:=12371) (v:=13962) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884830720=536593596 :=
  positive_midpoint (a:=11884707840) (b:=11884830720) (c:=11884996025) (lo:=536588344) (mid:=536593596) (hi:=536600715) (u:=5252) (v:=7119) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884798274=536592210 :=
  positive_midpoint (a:=11884707840) (b:=11884798274) (c:=11884830720) (lo:=536588344) (mid:=536592210) (hi:=536593596) (u:=3866) (v:=1386) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11884953600=536598838 :=
  positive_midpoint (a:=11884830720) (b:=11884953600) (c:=11884996025) (lo:=536593596) (mid:=536598838) (hi:=536600715) (u:=5242) (v:=1877) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885080777=536604289 :=
  positive_midpoint (a:=11884996025) (b:=11885080777) (c:=11885322240) (lo:=536600715) (mid:=536604289) (hi:=536614677) (u:=3574) (v:=10388) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885076480=536604112 :=
  positive_midpoint (a:=11884996025) (b:=11885076480) (c:=11885080777) (lo:=536600715) (mid:=536604112) (hi:=536604289) (u:=3397) (v:=177) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885199360=536609349 :=
  positive_midpoint (a:=11885080777) (b:=11885199360) (c:=11885322240) (lo:=536604289) (mid:=536609349) (hi:=536614677) (u:=5060) (v:=5328) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885674079=536629872 :=
  positive_midpoint (a:=11885322240) (b:=11885674079) (c:=11885936640) (lo:=536614677) (mid:=536629872) (hi:=536641141) (u:=15195) (v:=11269) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885445120=536619996 :=
  positive_midpoint (a:=11885322240) (b:=11885445120) (c:=11885674079) (lo:=536614677) (mid:=536619996) (hi:=536629872) (u:=5319) (v:=9876) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885391547=536617659 :=
  positive_midpoint (a:=11885322240) (b:=11885391547) (c:=11885445120) (lo:=536614677) (mid:=536617659) (hi:=536619996) (u:=2982) (v:=2337) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885568000=536625303 :=
  positive_midpoint (a:=11885445120) (b:=11885568000) (c:=11885674079) (lo:=536619996) (mid:=536625303) (hi:=536629872) (u:=5307) (v:=4569) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885813760=536635889 :=
  positive_midpoint (a:=11885674079) (b:=11885813760) (c:=11885936640) (lo:=536629872) (mid:=536635889) (hi:=536641141) (u:=6017) (v:=5252) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885690880=536630596 :=
  positive_midpoint (a:=11885674079) (b:=11885690880) (c:=11885813760) (lo:=536629872) (mid:=536630596) (hi:=536635889) (u:=724) (v:=5293) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885900114=536639626 :=
  positive_midpoint (a:=11885813760) (b:=11885900114) (c:=11885936640) (lo:=536635889) (mid:=536639626) (hi:=536641141) (u:=3737) (v:=1515) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886945638=536684766 :=
  positive_midpoint (a:=11885936640) (b:=11886945638) (c:=11887902720) (lo:=536641141) (mid:=536684766) (hi:=536725826) (u:=43625) (v:=41060) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886521755=536666400 :=
  positive_midpoint (a:=11885936640) (b:=11886521755) (c:=11886945638) (lo:=536641141) (mid:=536666400) (hi:=536684766) (u:=25259) (v:=18366) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886267439=536655474 :=
  positive_midpoint (a:=11885936640) (b:=11886267439) (c:=11886521755) (lo:=536641141) (mid:=536655474) (hi:=536666400) (u:=14333) (v:=10926) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886059520=536646518 :=
  positive_midpoint (a:=11885936640) (b:=11886059520) (c:=11886267439) (lo:=536641141) (mid:=536646518) (hi:=536655474) (u:=5377) (v:=8956) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11885984879=536643211 :=
  positive_midpoint (a:=11885936640) (b:=11885984879) (c:=11886059520) (lo:=536641141) (mid:=536643211) (hi:=536646518) (u:=2070) (v:=3307) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886182400=536651828 :=
  positive_midpoint (a:=11886059520) (b:=11886182400) (c:=11886267439) (lo:=536646518) (mid:=536651828) (hi:=536655474) (u:=5310) (v:=3646) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886408724=536661569 :=
  positive_midpoint (a:=11886267439) (b:=11886408724) (c:=11886521755) (lo:=536655474) (mid:=536661569) (hi:=536666400) (u:=6095) (v:=4831) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886305280=536657093 :=
  positive_midpoint (a:=11886267439) (b:=11886305280) (c:=11886408724) (lo:=536655474) (mid:=536657093) (hi:=536661569) (u:=1619) (v:=4476) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886428160=536662385 :=
  positive_midpoint (a:=11886408724) (b:=11886428160) (c:=11886521755) (lo:=536661569) (mid:=536662385) (hi:=536666400) (u:=816) (v:=4015) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886691304=536673712 :=
  positive_midpoint (a:=11886521755) (b:=11886691304) (c:=11886945638) (lo:=536666400) (mid:=536673712) (hi:=536684766) (u:=7312) (v:=11054) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886606529=536670070 :=
  positive_midpoint (a:=11886521755) (b:=11886606529) (c:=11886691304) (lo:=536666400) (mid:=536670070) (hi:=536673712) (u:=3670) (v:=3642) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886551040=536667638 :=
  positive_midpoint (a:=11886521755) (b:=11886551040) (c:=11886606529) (lo:=536666400) (mid:=536667638) (hi:=536670070) (u:=1238) (v:=2432) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886673920=536672947 :=
  positive_midpoint (a:=11886606529) (b:=11886673920) (c:=11886691304) (lo:=536670070) (mid:=536672947) (hi:=536673712) (u:=2877) (v:=765) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886796800=536678310 :=
  positive_midpoint (a:=11886691304) (b:=11886796800) (c:=11886945638) (lo:=536673712) (mid:=536678310) (hi:=536684766) (u:=4598) (v:=6456) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886747822=536676172 :=
  positive_midpoint (a:=11886691304) (b:=11886747822) (c:=11886796800) (lo:=536673712) (mid:=536676172) (hi:=536678310) (u:=2460) (v:=2138) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11886919680=536683629 :=
  positive_midpoint (a:=11886796800) (b:=11886919680) (c:=11886945638) (lo:=536678310) (mid:=536683629) (hi:=536684766) (u:=5319) (v:=1137) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887454338=536706584 :=
  positive_midpoint (a:=11886945638) (b:=11887454338) (c:=11887902720) (lo:=536684766) (mid:=536706584) (hi:=536725826) (u:=21818) (v:=19242) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887256505=536698013 :=
  positive_midpoint (a:=11886945638) (b:=11887256505) (c:=11887454338) (lo:=536684766) (mid:=536698013) (hi:=536706584) (u:=13247) (v:=8571) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887165440=536694128 :=
  positive_midpoint (a:=11886945638) (b:=11887165440) (c:=11887256505) (lo:=536684766) (mid:=536694128) (hi:=536698013) (u:=9362) (v:=3885) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887042560=536688830 :=
  positive_midpoint (a:=11886945638) (b:=11887042560) (c:=11887165440) (lo:=536684766) (mid:=536688830) (hi:=536694128) (u:=4064) (v:=5298) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887199982=536695588 :=
  positive_midpoint (a:=11887165440) (b:=11887199982) (c:=11887256505) (lo:=536694128) (mid:=536695588) (hi:=536698013) (u:=1460) (v:=2425) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887341290=536701699 :=
  positive_midpoint (a:=11887256505) (b:=11887341290) (c:=11887454338) (lo:=536698013) (mid:=536701699) (hi:=536706584) (u:=3686) (v:=4885) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887288320=536699392 :=
  positive_midpoint (a:=11887256505) (b:=11887288320) (c:=11887341290) (lo:=536698013) (mid:=536699392) (hi:=536701699) (u:=1379) (v:=2307) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887411200=536704748 :=
  positive_midpoint (a:=11887341290) (b:=11887411200) (c:=11887454338) (lo:=536701699) (mid:=536704748) (hi:=536706584) (u:=3049) (v:=1836) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887656960=536715345 :=
  positive_midpoint (a:=11887454338) (b:=11887656960) (c:=11887902720) (lo:=536706584) (mid:=536715345) (hi:=536725826) (u:=8761) (v:=10481) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887534080=536709970 :=
  positive_midpoint (a:=11887454338) (b:=11887534080) (c:=11887656960) (lo:=536706584) (mid:=536709970) (hi:=536715345) (u:=3386) (v:=5375) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887510863=536708982 :=
  positive_midpoint (a:=11887454338) (b:=11887510863) (c:=11887534080) (lo:=536706584) (mid:=536708982) (hi:=536709970) (u:=2398) (v:=988) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887595651=536712681 :=
  positive_midpoint (a:=11887534080) (b:=11887595651) (c:=11887656960) (lo:=536709970) (mid:=536712681) (hi:=536715345) (u:=2711) (v:=2664) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887779840=536720551 :=
  positive_midpoint (a:=11887656960) (b:=11887779840) (c:=11887902720) (lo:=536715345) (mid:=536720551) (hi:=536725826) (u:=5206) (v:=5275) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887680441=536716338 :=
  positive_midpoint (a:=11887656960) (b:=11887680441) (c:=11887779840) (lo:=536715345) (mid:=536716338) (hi:=536720551) (u:=993) (v:=4213) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11887878288=536724780 :=
  positive_midpoint (a:=11887779840) (b:=11887878288) (c:=11887902720) (lo:=536720551) (mid:=536724780) (hi:=536725826) (u:=4229) (v:=1046) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank841459FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11884120319:ℕ).primeCounting=536563066 := c2056 h0 h1
theorem rank841457FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11884148566:ℕ).primeCounting=536564329 := c2057 h0 h1
theorem rank841447FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11884289800:ℕ).primeCounting=536570388 := c2059 h0 h1
theorem rank841427FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11884572280:ℕ).primeCounting=536582560 := c2062 h0 h1
theorem rank841411FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11884798273:ℕ).primeCounting=536592210 := c2065 h0 h1
theorem rank841397FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11884996024:ℕ).primeCounting=536600715 := c2068 h0 h1
theorem rank841391FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11885080776:ℕ).primeCounting=536604289 := c2070 h0 h1
theorem rank841369FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11885391546:ℕ).primeCounting=536617659 := c2073 h0 h1
theorem rank841349FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11885674078:ℕ).primeCounting=536629872 := c2076 h0 h1
theorem rank841333FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11885900113:ℕ).primeCounting=536639626 := c2079 h0 h1
theorem rank841327FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11885984878:ℕ).primeCounting=536643211 := c2081 h0 h1
theorem rank841307FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11886267438:ℕ).primeCounting=536655474 := c2084 h0 h1
theorem rank841297FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11886408723:ℕ).primeCounting=536661569 := c2086 h0 h1
theorem rank841289FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11886521754:ℕ).primeCounting=536666400 := c2088 h0 h1
theorem rank841283FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11886606528:ℕ).primeCounting=536670070 := c2090 h0 h1
theorem rank841277FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11886691303:ℕ).primeCounting=536673712 := c2092 h0 h1
theorem rank841273FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11886747821:ℕ).primeCounting=536676172 := c2093 h0 h1
theorem rank841259FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11886945637:ℕ).primeCounting=536684766 := c2096 h0 h1
theorem rank841241FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887199981:ℕ).primeCounting=536695588 := c2099 h0 h1
theorem rank841237FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887256504:ℕ).primeCounting=536698013 := c2100 h0 h1
theorem rank841231FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887341289:ℕ).primeCounting=536701699 := c2102 h0 h1
theorem rank841223FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887454337:ℕ).primeCounting=536706584 := c2104 h0 h1
theorem rank841219FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887510862:ℕ).primeCounting=536708982 := c2105 h0 h1
theorem rank841213FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887595650:ℕ).primeCounting=536712681 := c2107 h0 h1
theorem rank841207FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887680440:ℕ).primeCounting=536716338 := c2109 h0 h1
theorem rank841193FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11887878287:ℕ).primeCounting=536724780 := c2111 h0 h1
end ConfirmedCensus11729756160To12107243520
