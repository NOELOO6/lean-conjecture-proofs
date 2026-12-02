module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18147041280To18650357760Boundaries
import ConfirmedCensus18147041280To18650357760Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18147041280To18650357760
theorem c2080 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346967040=812388888 :=
  positive_midpoint (a:=18343895040) (b:=18346967040) (c:=18350161920) (lo:=812258819) (mid:=812388888) (hi:=812523987) (u:=130069) (v:=135099) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345493338=812326534 :=
  positive_midpoint (a:=18343895040) (b:=18345493338) (c:=18346967040) (lo:=812258819) (mid:=812326534) (hi:=812388888) (u:=67715) (v:=62354) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344685637=812292443 :=
  positive_midpoint (a:=18343895040) (b:=18344685637) (c:=18345493338) (lo:=812258819) (mid:=812292443) (hi:=812326534) (u:=33624) (v:=34091) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344263680=812274465 :=
  positive_midpoint (a:=18343895040) (b:=18344263680) (c:=18344685637) (lo:=812258819) (mid:=812274465) (hi:=812292443) (u:=15646) (v:=17978) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344140800=812269267 :=
  positive_midpoint (a:=18343895040) (b:=18344140800) (c:=18344263680) (lo:=812258819) (mid:=812269267) (hi:=812274465) (u:=10448) (v:=5198) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344017920=812264021 :=
  positive_midpoint (a:=18343895040) (b:=18344017920) (c:=18344140800) (lo:=812258819) (mid:=812264021) (hi:=812269267) (u:=5202) (v:=5246) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344214510=812272370 :=
  positive_midpoint (a:=18344140800) (b:=18344214510) (c:=18344263680) (lo:=812269267) (mid:=812272370) (hi:=812274465) (u:=3103) (v:=2095) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344509440=812284915 :=
  positive_midpoint (a:=18344263680) (b:=18344509440) (c:=18344685637) (lo:=812274465) (mid:=812284915) (hi:=812292443) (u:=10450) (v:=7528) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344386560=812279666 :=
  positive_midpoint (a:=18344263680) (b:=18344386560) (c:=18344509440) (lo:=812274465) (mid:=812279666) (hi:=812284915) (u:=5201) (v:=5249) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344632320=812290166 :=
  positive_midpoint (a:=18344509440) (b:=18344632320) (c:=18344685637) (lo:=812284915) (mid:=812290166) (hi:=812292443) (u:=5251) (v:=2277) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345123840=812310880 :=
  positive_midpoint (a:=18344685637) (b:=18345123840) (c:=18345493338) (lo:=812292443) (mid:=812310880) (hi:=812326534) (u:=18437) (v:=15654) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344878080=812300521 :=
  positive_midpoint (a:=18344685637) (b:=18344878080) (c:=18345123840) (lo:=812292443) (mid:=812300521) (hi:=812310880) (u:=8078) (v:=10359) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18344755200=812295324 :=
  positive_midpoint (a:=18344685637) (b:=18344755200) (c:=18344878080) (lo:=812292443) (mid:=812295324) (hi:=812300521) (u:=2881) (v:=5197) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345000960=812305732 :=
  positive_midpoint (a:=18344878080) (b:=18345000960) (c:=18345123840) (lo:=812300521) (mid:=812305732) (hi:=812310880) (u:=5211) (v:=5148) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345369600=812321379 :=
  positive_midpoint (a:=18345123840) (b:=18345369600) (c:=18345493338) (lo:=812310880) (mid:=812321379) (hi:=812326534) (u:=10499) (v:=5155) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345246720=812316103 :=
  positive_midpoint (a:=18345123840) (b:=18345246720) (c:=18345369600) (lo:=812310880) (mid:=812316103) (hi:=812321379) (u:=5223) (v:=5276) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345492480=812326492 :=
  positive_midpoint (a:=18345369600) (b:=18345492480) (c:=18345493338) (lo:=812321379) (mid:=812326492) (hi:=812326534) (u:=5113) (v:=42) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346229760=812357871 :=
  positive_midpoint (a:=18345493338) (b:=18346229760) (c:=18346967040) (lo:=812326534) (mid:=812357871) (hi:=812388888) (u:=31337) (v:=31017) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345738240=812336880 :=
  positive_midpoint (a:=18345493338) (b:=18345738240) (c:=18346229760) (lo:=812326534) (mid:=812336880) (hi:=812357871) (u:=10346) (v:=20991) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345627962=812332240 :=
  positive_midpoint (a:=18345493338) (b:=18345627962) (c:=18345738240) (lo:=812326534) (mid:=812332240) (hi:=812336880) (u:=5706) (v:=4640) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345615360=812331695 :=
  positive_midpoint (a:=18345493338) (b:=18345615360) (c:=18345627962) (lo:=812326534) (mid:=812331695) (hi:=812332240) (u:=5161) (v:=545) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345695275=812335054 :=
  positive_midpoint (a:=18345627962) (b:=18345695275) (c:=18345738240) (lo:=812332240) (mid:=812335054) (hi:=812336880) (u:=2814) (v:=1826) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345984000=812347396 :=
  positive_midpoint (a:=18345738240) (b:=18345984000) (c:=18346229760) (lo:=812336880) (mid:=812347396) (hi:=812357871) (u:=10516) (v:=10475) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18345861120=812342100 :=
  positive_midpoint (a:=18345738240) (b:=18345861120) (c:=18345984000) (lo:=812336880) (mid:=812342100) (hi:=812347396) (u:=5220) (v:=5296) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346106880=812352632 :=
  positive_midpoint (a:=18345984000) (b:=18346106880) (c:=18346229760) (lo:=812347396) (mid:=812352632) (hi:=812357871) (u:=5236) (v:=5239) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346598400=812373440 :=
  positive_midpoint (a:=18346229760) (b:=18346598400) (c:=18346967040) (lo:=812357871) (mid:=812373440) (hi:=812388888) (u:=15569) (v:=15448) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346475520=812368306 :=
  positive_midpoint (a:=18346229760) (b:=18346475520) (c:=18346598400) (lo:=812357871) (mid:=812368306) (hi:=812373440) (u:=10435) (v:=5134) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346352640=812363137 :=
  positive_midpoint (a:=18346229760) (b:=18346352640) (c:=18346475520) (lo:=812357871) (mid:=812363137) (hi:=812368306) (u:=5266) (v:=5169) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346503065=812369483 :=
  positive_midpoint (a:=18346475520) (b:=18346503065) (c:=18346598400) (lo:=812368306) (mid:=812369483) (hi:=812373440) (u:=1177) (v:=3957) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346721280=812378529 :=
  positive_midpoint (a:=18346598400) (b:=18346721280) (c:=18346967040) (lo:=812373440) (mid:=812378529) (hi:=812388888) (u:=5089) (v:=10359) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346705024=812377854 :=
  positive_midpoint (a:=18346598400) (b:=18346705024) (c:=18346721280) (lo:=812373440) (mid:=812377854) (hi:=812378529) (u:=4414) (v:=675) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18346844160=812383695 :=
  positive_midpoint (a:=18346721280) (b:=18346844160) (c:=18346967040) (lo:=812378529) (mid:=812383695) (hi:=812388888) (u:=5166) (v:=5193) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348564480=812456285 :=
  positive_midpoint (a:=18346967040) (b:=18348564480) (c:=18350161920) (lo:=812388888) (mid:=812456285) (hi:=812523987) (u:=67397) (v:=67702) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347704320=812420093 :=
  positive_midpoint (a:=18346967040) (b:=18347704320) (c:=18348564480) (lo:=812388888) (mid:=812420093) (hi:=812456285) (u:=31205) (v:=36192) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347458560=812409729 :=
  positive_midpoint (a:=18346967040) (b:=18347458560) (c:=18347704320) (lo:=812388888) (mid:=812409729) (hi:=812420093) (u:=20841) (v:=10364) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347212800=812399349 :=
  positive_midpoint (a:=18346967040) (b:=18347212800) (c:=18347458560) (lo:=812388888) (mid:=812399349) (hi:=812409729) (u:=10461) (v:=10380) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347089920=812394156 :=
  positive_midpoint (a:=18346967040) (b:=18347089920) (c:=18347212800) (lo:=812388888) (mid:=812394156) (hi:=812399349) (u:=5268) (v:=5193) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347335680=812404528 :=
  positive_midpoint (a:=18347212800) (b:=18347335680) (c:=18347458560) (lo:=812399349) (mid:=812404528) (hi:=812409729) (u:=5179) (v:=5201) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347581440=812415018 :=
  positive_midpoint (a:=18347458560) (b:=18347581440) (c:=18347704320) (lo:=812409729) (mid:=812415018) (hi:=812420093) (u:=5289) (v:=5075) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347512903=812412055 :=
  positive_midpoint (a:=18347458560) (b:=18347512903) (c:=18347581440) (lo:=812409729) (mid:=812412055) (hi:=812415018) (u:=2326) (v:=2963) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347647557=812417753 :=
  positive_midpoint (a:=18347581440) (b:=18347647557) (c:=18347704320) (lo:=812415018) (mid:=812417753) (hi:=812420093) (u:=2735) (v:=2340) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348072960=812435625 :=
  positive_midpoint (a:=18347704320) (b:=18348072960) (c:=18348564480) (lo:=812420093) (mid:=812435625) (hi:=812456285) (u:=15532) (v:=20660) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347849541=812426250 :=
  positive_midpoint (a:=18347704320) (b:=18347849541) (c:=18348072960) (lo:=812420093) (mid:=812426250) (hi:=812435625) (u:=6157) (v:=9375) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347827200=812425292 :=
  positive_midpoint (a:=18347704320) (b:=18347827200) (c:=18347849541) (lo:=812420093) (mid:=812425292) (hi:=812426250) (u:=5199) (v:=958) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18347950080=812430402 :=
  positive_midpoint (a:=18347849541) (b:=18347950080) (c:=18348072960) (lo:=812426250) (mid:=812430402) (hi:=812435625) (u:=4152) (v:=5223) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348318720=812445980 :=
  positive_midpoint (a:=18348072960) (b:=18348318720) (c:=18348564480) (lo:=812435625) (mid:=812445980) (hi:=812456285) (u:=10355) (v:=10305) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348195840=812440774 :=
  positive_midpoint (a:=18348072960) (b:=18348195840) (c:=18348318720) (lo:=812435625) (mid:=812440774) (hi:=812445980) (u:=5149) (v:=5206) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348441600=812451115 :=
  positive_midpoint (a:=18348318720) (b:=18348441600) (c:=18348564480) (lo:=812445980) (mid:=812451115) (hi:=812456285) (u:=5135) (v:=5170) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349424640=812492909 :=
  positive_midpoint (a:=18348564480) (b:=18349424640) (c:=18350161920) (lo:=812456285) (mid:=812492909) (hi:=812523987) (u:=36624) (v:=31078) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349056000=812477296 :=
  positive_midpoint (a:=18348564480) (b:=18349056000) (c:=18349424640) (lo:=812456285) (mid:=812477296) (hi:=812492909) (u:=21011) (v:=15613) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348810240=812466788 :=
  positive_midpoint (a:=18348564480) (b:=18348810240) (c:=18349056000) (lo:=812456285) (mid:=812466788) (hi:=812477296) (u:=10503) (v:=10508) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348687360=812461547 :=
  positive_midpoint (a:=18348564480) (b:=18348687360) (c:=18348810240) (lo:=812456285) (mid:=812461547) (hi:=812466788) (u:=5262) (v:=5241) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18348933120=812472011 :=
  positive_midpoint (a:=18348810240) (b:=18348933120) (c:=18349056000) (lo:=812466788) (mid:=812472011) (hi:=812477296) (u:=5223) (v:=5285) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349301760=812487677 :=
  positive_midpoint (a:=18349056000) (b:=18349301760) (c:=18349424640) (lo:=812477296) (mid:=812487677) (hi:=812492909) (u:=10381) (v:=5232) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349178880=812482516 :=
  positive_midpoint (a:=18349056000) (b:=18349178880) (c:=18349301760) (lo:=812477296) (mid:=812482516) (hi:=812487677) (u:=5220) (v:=5161) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349330892=812488873 :=
  positive_midpoint (a:=18349301760) (b:=18349330892) (c:=18349424640) (lo:=812487677) (mid:=812488873) (hi:=812492909) (u:=1196) (v:=4036) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349869625=812511724 :=
  positive_midpoint (a:=18349424640) (b:=18349869625) (c:=18350161920) (lo:=812492909) (mid:=812511724) (hi:=812523987) (u:=18815) (v:=12263) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349670400=812503352 :=
  positive_midpoint (a:=18349424640) (b:=18349670400) (c:=18349869625) (lo:=812492909) (mid:=812503352) (hi:=812511724) (u:=10443) (v:=8372) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349547520=812498139 :=
  positive_midpoint (a:=18349424640) (b:=18349547520) (c:=18349670400) (lo:=812492909) (mid:=812498139) (hi:=812503352) (u:=5230) (v:=5213) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349793280=812508500 :=
  positive_midpoint (a:=18349670400) (b:=18349793280) (c:=18349869625) (lo:=812503352) (mid:=812508500) (hi:=812511724) (u:=5148) (v:=3224) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349936968=812514516 :=
  positive_midpoint (a:=18349869625) (b:=18349936968) (c:=18350161920) (lo:=812511724) (mid:=812514516) (hi:=812523987) (u:=2792) (v:=9471) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18349916160=812513669 :=
  positive_midpoint (a:=18349869625) (b:=18349916160) (c:=18349936968) (lo:=812511724) (mid:=812513669) (hi:=812514516) (u:=1945) (v:=847) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18350039040=812518779 :=
  positive_midpoint (a:=18349936968) (b:=18350039040) (c:=18350161920) (lo:=812514516) (mid:=812518779) (hi:=812523987) (u:=4263) (v:=5208) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank545131FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18344214509:ℕ).primeCounting=812272370 := c2051 h0 h1
theorem rank545117FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18344685636:ℕ).primeCounting=812292443 := c2056 h0 h1
theorem rank545093FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18345493337:ℕ).primeCounting=812326534 := c2064 h0 h1
theorem rank545089FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18345627961:ℕ).primeCounting=812332240 := c2066 h0 h1
theorem rank545087FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18345695274:ℕ).primeCounting=812335054 := c2067 h0 h1
theorem rank545063FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18346503064:ℕ).primeCounting=812369483 := c2075 h0 h1
theorem rank545057FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18346705023:ℕ).primeCounting=812377854 := c2077 h0 h1
theorem rank545033FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18347512902:ℕ).primeCounting=812412055 := c2085 h0 h1
theorem rank545029FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18347647556:ℕ).primeCounting=812417753 := c2087 h0 h1
theorem rank545023FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18347849540:ℕ).primeCounting=812426250 := c2090 h0 h1
theorem rank544979FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18349330891:ℕ).primeCounting=812488873 := c2103 h0 h1
theorem rank544963FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18349869624:ℕ).primeCounting=812511724 := c2108 h0 h1
theorem rank544961FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18349936967:ℕ).primeCounting=812514516 := c2110 h0 h1
end ConfirmedCensus18147041280To18650357760
