module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c2080 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376696320=940168308 :=
  positive_midpoint (a:=21373378560) (b:=21376696320) (c:=21379901610) (lo:=940028682) (mid:=940168308) (hi:=940302647) (u:=139626) (v:=134339) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375098880=940100905 :=
  positive_midpoint (a:=21373378560) (b:=21375098880) (c:=21376696320) (lo:=940028682) (mid:=940100905) (hi:=940168308) (u:=72223) (v:=67403) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374115840=940059741 :=
  positive_midpoint (a:=21373378560) (b:=21374115840) (c:=21375098880) (lo:=940028682) (mid:=940059741) (hi:=940100905) (u:=31059) (v:=41164) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373624320=940039022 :=
  positive_midpoint (a:=21373378560) (b:=21373624320) (c:=21374115840) (lo:=940028682) (mid:=940039022) (hi:=940059741) (u:=10340) (v:=20719) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373504122=940033930 :=
  positive_midpoint (a:=21373378560) (b:=21373504122) (c:=21373624320) (lo:=940028682) (mid:=940033930) (hi:=940039022) (u:=5248) (v:=5092) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373501440=940033816 :=
  positive_midpoint (a:=21373378560) (b:=21373501440) (c:=21373504122) (lo:=940028682) (mid:=940033816) (hi:=940033930) (u:=5134) (v:=114) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373595488=940037822 :=
  positive_midpoint (a:=21373504122) (b:=21373595488) (c:=21373624320) (lo:=940033930) (mid:=940037822) (hi:=940039022) (u:=3892) (v:=1200) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373870080=940049423 :=
  positive_midpoint (a:=21373624320) (b:=21373870080) (c:=21374115840) (lo:=940039022) (mid:=940049423) (hi:=940059741) (u:=10401) (v:=10318) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373747200=940044199 :=
  positive_midpoint (a:=21373624320) (b:=21373747200) (c:=21373870080) (lo:=940039022) (mid:=940044199) (hi:=940049423) (u:=5177) (v:=5224) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373992960=940054607 :=
  positive_midpoint (a:=21373870080) (b:=21373992960) (c:=21374115840) (lo:=940049423) (mid:=940054607) (hi:=940059741) (u:=5184) (v:=5134) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374607360=940080363 :=
  positive_midpoint (a:=21374115840) (b:=21374607360) (c:=21375098880) (lo:=940059741) (mid:=940080363) (hi:=940100905) (u:=20622) (v:=20542) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374361600=940070127 :=
  positive_midpoint (a:=21374115840) (b:=21374361600) (c:=21374607360) (lo:=940059741) (mid:=940070127) (hi:=940080363) (u:=10386) (v:=10236) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374238720=940064919 :=
  positive_midpoint (a:=21374115840) (b:=21374238720) (c:=21374361600) (lo:=940059741) (mid:=940064919) (hi:=940070127) (u:=5178) (v:=5208) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374484480=940075269 :=
  positive_midpoint (a:=21374361600) (b:=21374484480) (c:=21374607360) (lo:=940070127) (mid:=940075269) (hi:=940080363) (u:=5142) (v:=5094) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374853120=940090676 :=
  positive_midpoint (a:=21374607360) (b:=21374853120) (c:=21375098880) (lo:=940080363) (mid:=940090676) (hi:=940100905) (u:=10313) (v:=10229) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374730240=940085493 :=
  positive_midpoint (a:=21374607360) (b:=21374730240) (c:=21374853120) (lo:=940080363) (mid:=940085493) (hi:=940090676) (u:=5130) (v:=5183) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21374976000=940095768 :=
  positive_midpoint (a:=21374853120) (b:=21374976000) (c:=21375098880) (lo:=940090676) (mid:=940095768) (hi:=940100905) (u:=5092) (v:=5137) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375836160=940132013 :=
  positive_midpoint (a:=21375098880) (b:=21375836160) (c:=21376696320) (lo:=940100905) (mid:=940132013) (hi:=940168308) (u:=31108) (v:=36295) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375422967=940114499 :=
  positive_midpoint (a:=21375098880) (b:=21375422967) (c:=21375836160) (lo:=940100905) (mid:=940114499) (hi:=940132013) (u:=13594) (v:=17514) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375221760=940105998 :=
  positive_midpoint (a:=21375098880) (b:=21375221760) (c:=21375422967) (lo:=940100905) (mid:=940105998) (hi:=940114499) (u:=5093) (v:=8501) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375148825=940102969 :=
  positive_midpoint (a:=21375098880) (b:=21375148825) (c:=21375221760) (lo:=940100905) (mid:=940102969) (hi:=940105998) (u:=2064) (v:=3029) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375344640=940111169 :=
  positive_midpoint (a:=21375221760) (b:=21375344640) (c:=21375422967) (lo:=940105998) (mid:=940111169) (hi:=940114499) (u:=5171) (v:=3330) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375590400=940121610 :=
  positive_midpoint (a:=21375422967) (b:=21375590400) (c:=21375836160) (lo:=940114499) (mid:=940121610) (hi:=940132013) (u:=7111) (v:=10403) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375467520=940116395 :=
  positive_midpoint (a:=21375422967) (b:=21375467520) (c:=21375590400) (lo:=940114499) (mid:=940116395) (hi:=940121610) (u:=1896) (v:=5215) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375713280=940126858 :=
  positive_midpoint (a:=21375590400) (b:=21375713280) (c:=21375836160) (lo:=940121610) (mid:=940126858) (hi:=940132013) (u:=5248) (v:=5155) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376204800=940147609 :=
  positive_midpoint (a:=21375836160) (b:=21376204800) (c:=21376696320) (lo:=940132013) (mid:=940147609) (hi:=940168308) (u:=15596) (v:=20699) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376062658=940141663 :=
  positive_midpoint (a:=21375836160) (b:=21376062658) (c:=21376204800) (lo:=940132013) (mid:=940141663) (hi:=940147609) (u:=9650) (v:=5946) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21375959040=940137258 :=
  positive_midpoint (a:=21375836160) (b:=21375959040) (c:=21376062658) (lo:=940132013) (mid:=940137258) (hi:=940141663) (u:=5245) (v:=4405) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376081920=940142458 :=
  positive_midpoint (a:=21376062658) (b:=21376081920) (c:=21376204800) (lo:=940141663) (mid:=940142458) (hi:=940147609) (u:=795) (v:=5151) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376450560=940157953 :=
  positive_midpoint (a:=21376204800) (b:=21376450560) (c:=21376696320) (lo:=940147609) (mid:=940157953) (hi:=940168308) (u:=10344) (v:=10355) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376327680=940152806 :=
  positive_midpoint (a:=21376204800) (b:=21376327680) (c:=21376450560) (lo:=940147609) (mid:=940152806) (hi:=940157953) (u:=5197) (v:=5147) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376573440=940163091 :=
  positive_midpoint (a:=21376450560) (b:=21376573440) (c:=21376696320) (lo:=940157953) (mid:=940163091) (hi:=940168308) (u:=5138) (v:=5217) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378416640=940240402 :=
  positive_midpoint (a:=21376696320) (b:=21378416640) (c:=21379901610) (lo:=940168308) (mid:=940240402) (hi:=940302647) (u:=72094) (v:=62245) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377556480=940204481 :=
  positive_midpoint (a:=21376696320) (b:=21377556480) (c:=21378416640) (lo:=940168308) (mid:=940204481) (hi:=940240402) (u:=36173) (v:=35921) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377187840=940188972 :=
  positive_midpoint (a:=21376696320) (b:=21377187840) (c:=21377556480) (lo:=940168308) (mid:=940188972) (hi:=940204481) (u:=20664) (v:=15509) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376942080=940178664 :=
  positive_midpoint (a:=21376696320) (b:=21376942080) (c:=21377187840) (lo:=940168308) (mid:=940178664) (hi:=940188972) (u:=10356) (v:=10308) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21376819200=940173467 :=
  positive_midpoint (a:=21376696320) (b:=21376819200) (c:=21376942080) (lo:=940168308) (mid:=940173467) (hi:=940178664) (u:=5159) (v:=5197) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377064960=940183807 :=
  positive_midpoint (a:=21376942080) (b:=21377064960) (c:=21377187840) (lo:=940178664) (mid:=940183807) (hi:=940188972) (u:=5143) (v:=5165) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377433554=940199369 :=
  positive_midpoint (a:=21377187840) (b:=21377433554) (c:=21377556480) (lo:=940188972) (mid:=940199369) (hi:=940204481) (u:=10397) (v:=5112) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377310720=940194167 :=
  positive_midpoint (a:=21377187840) (b:=21377310720) (c:=21377433554) (lo:=940188972) (mid:=940194167) (hi:=940199369) (u:=5195) (v:=5202) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377433600=940199370 :=
  positive_midpoint (a:=21377433554) (b:=21377433600) (c:=21377556480) (lo:=940199369) (mid:=940199370) (hi:=940204481) (u:=1) (v:=5111) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377925120=940219793 :=
  positive_midpoint (a:=21377556480) (b:=21377925120) (c:=21378416640) (lo:=940204481) (mid:=940219793) (hi:=940240402) (u:=15312) (v:=20609) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377802240=940214779 :=
  positive_midpoint (a:=21377556480) (b:=21377802240) (c:=21377925120) (lo:=940204481) (mid:=940214779) (hi:=940219793) (u:=10298) (v:=5014) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377679360=940209621 :=
  positive_midpoint (a:=21377556480) (b:=21377679360) (c:=21377802240) (lo:=940204481) (mid:=940209621) (hi:=940214779) (u:=5140) (v:=5158) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21377890559=940218396 :=
  positive_midpoint (a:=21377802240) (b:=21377890559) (c:=21377925120) (lo:=940214779) (mid:=940218396) (hi:=940219793) (u:=3617) (v:=1397) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378170880=940230068 :=
  positive_midpoint (a:=21377925120) (b:=21378170880) (c:=21378416640) (lo:=940219793) (mid:=940230068) (hi:=940240402) (u:=10275) (v:=10334) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378048000=940224923 :=
  positive_midpoint (a:=21377925120) (b:=21378048000) (c:=21378170880) (lo:=940219793) (mid:=940224923) (hi:=940230068) (u:=5130) (v:=5145) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378293760=940235251 :=
  positive_midpoint (a:=21378170880) (b:=21378293760) (c:=21378416640) (lo:=940230068) (mid:=940235251) (hi:=940240402) (u:=5183) (v:=5151) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379261689=940275830 :=
  positive_midpoint (a:=21378416640) (b:=21379261689) (c:=21379901610) (lo:=940240402) (mid:=940275830) (hi:=940302647) (u:=35428) (v:=26817) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378908160=940261018 :=
  positive_midpoint (a:=21378416640) (b:=21378908160) (c:=21379261689) (lo:=940240402) (mid:=940261018) (hi:=940275830) (u:=20616) (v:=14812) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378662400=940250712 :=
  positive_midpoint (a:=21378416640) (b:=21378662400) (c:=21378908160) (lo:=940240402) (mid:=940250712) (hi:=940261018) (u:=10310) (v:=10306) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378539520=940245567 :=
  positive_midpoint (a:=21378416640) (b:=21378539520) (c:=21378662400) (lo:=940240402) (mid:=940245567) (hi:=940250712) (u:=5165) (v:=5145) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378785280=940255825 :=
  positive_midpoint (a:=21378662400) (b:=21378785280) (c:=21378908160) (lo:=940250712) (mid:=940255825) (hi:=940261018) (u:=5113) (v:=5193) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379031040=940266139 :=
  positive_midpoint (a:=21378908160) (b:=21379031040) (c:=21379261689) (lo:=940261018) (mid:=940266139) (hi:=940275830) (u:=5121) (v:=9691) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21378987449=940264324 :=
  positive_midpoint (a:=21378908160) (b:=21378987449) (c:=21379031040) (lo:=940261018) (mid:=940264324) (hi:=940266139) (u:=3306) (v:=1815) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379153920=940271350 :=
  positive_midpoint (a:=21379031040) (b:=21379153920) (c:=21379261689) (lo:=940266139) (mid:=940271350) (hi:=940275830) (u:=5211) (v:=4480) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379535936=940287327 :=
  positive_midpoint (a:=21379261689) (b:=21379535936) (c:=21379901610) (lo:=940275830) (mid:=940287327) (hi:=940302647) (u:=11497) (v:=15320) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379399680=940281617 :=
  positive_midpoint (a:=21379261689) (b:=21379399680) (c:=21379535936) (lo:=940275830) (mid:=940281617) (hi:=940287327) (u:=5787) (v:=5710) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379276800=940276436 :=
  positive_midpoint (a:=21379261689) (b:=21379276800) (c:=21379399680) (lo:=940275830) (mid:=940276436) (hi:=940281617) (u:=606) (v:=5181) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379522560=940286788 :=
  positive_midpoint (a:=21379399680) (b:=21379522560) (c:=21379535936) (lo:=940281617) (mid:=940286788) (hi:=940287327) (u:=5171) (v:=539) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379768320=940297067 :=
  positive_midpoint (a:=21379535936) (b:=21379768320) (c:=21379901610) (lo:=940287327) (mid:=940297067) (hi:=940302647) (u:=9740) (v:=5580) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379645440=940291926 :=
  positive_midpoint (a:=21379535936) (b:=21379645440) (c:=21379768320) (lo:=940287327) (mid:=940291926) (hi:=940297067) (u:=4599) (v:=5141) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379891200=940302194 :=
  positive_midpoint (a:=21379768320) (b:=21379891200) (c:=21379901610) (lo:=940297067) (mid:=940302194) (hi:=940302647) (u:=5127) (v:=453) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank467869FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21373504121:ℕ).primeCounting=940033930 := c2050 h0 h1
theorem rank467867FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21373595487:ℕ).primeCounting=940037822 := c2051 h0 h1
theorem rank467833FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21375148824:ℕ).primeCounting=940102969 := c2065 h0 h1
theorem rank467827FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21375422966:ℕ).primeCounting=940114499 := c2068 h0 h1
theorem rank467813FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21376062657:ℕ).primeCounting=940141663 := c2074 h0 h1
theorem rank467783FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21377433553:ℕ).primeCounting=940199369 := c2086 h0 h1
theorem rank467773FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21377890558:ℕ).primeCounting=940218396 := c2091 h0 h1
theorem rank467749FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21378987448:ℕ).primeCounting=940264324 := c2101 h0 h1
theorem rank467743FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21379261688:ℕ).primeCounting=940275830 := c2104 h0 h1
theorem rank467737FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21379535935:ℕ).primeCounting=940287327 := c2108 h0 h1
end ConfirmedCensus21166940160To21670256640
