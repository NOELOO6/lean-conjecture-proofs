module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c2080 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961827840=1339852792 :=
  positive_midpoint (a:=30958387200) (b:=30961827840) (c:=30965391360) (lo:=1339710033) (mid:=1339852792) (hi:=1340000133) (u:=142759) (v:=147341) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959984640=1339776219 :=
  positive_midpoint (a:=30958387200) (b:=30959984640) (c:=30961827840) (lo:=1339710033) (mid:=1339776219) (hi:=1339852792) (u:=66186) (v:=76573) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959247360=1339745846 :=
  positive_midpoint (a:=30958387200) (b:=30959247360) (c:=30959984640) (lo:=1339710033) (mid:=1339745846) (hi:=1339776219) (u:=35813) (v:=30373) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30958878720=1339730534 :=
  positive_midpoint (a:=30958387200) (b:=30958878720) (c:=30959247360) (lo:=1339710033) (mid:=1339730534) (hi:=1339745846) (u:=20501) (v:=15312) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30958632960=1339720356 :=
  positive_midpoint (a:=30958387200) (b:=30958632960) (c:=30958878720) (lo:=1339710033) (mid:=1339720356) (hi:=1339730534) (u:=10323) (v:=10178) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30958510080=1339715177 :=
  positive_midpoint (a:=30958387200) (b:=30958510080) (c:=30958632960) (lo:=1339710033) (mid:=1339715177) (hi:=1339720356) (u:=5144) (v:=5179) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30958755840=1339725476 :=
  positive_midpoint (a:=30958632960) (b:=30958755840) (c:=30958878720) (lo:=1339720356) (mid:=1339725476) (hi:=1339730534) (u:=5120) (v:=5058) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959001600=1339735654 :=
  positive_midpoint (a:=30958878720) (b:=30959001600) (c:=30959247360) (lo:=1339730534) (mid:=1339735654) (hi:=1339745846) (u:=5120) (v:=10192) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30958889691=1339731004 :=
  positive_midpoint (a:=30958878720) (b:=30958889691) (c:=30959001600) (lo:=1339730534) (mid:=1339731004) (hi:=1339735654) (u:=470) (v:=4650) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959124480=1339740692 :=
  positive_midpoint (a:=30959001600) (b:=30959124480) (c:=30959247360) (lo:=1339735654) (mid:=1339740692) (hi:=1339745846) (u:=5038) (v:=5154) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959616000=1339760971 :=
  positive_midpoint (a:=30959247360) (b:=30959616000) (c:=30959984640) (lo:=1339745846) (mid:=1339760971) (hi:=1339776219) (u:=15125) (v:=15248) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959464773=1339754760 :=
  positive_midpoint (a:=30959247360) (b:=30959464773) (c:=30959616000) (lo:=1339745846) (mid:=1339754760) (hi:=1339760971) (u:=8914) (v:=6211) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959370240=1339750828 :=
  positive_midpoint (a:=30959247360) (b:=30959370240) (c:=30959464773) (lo:=1339745846) (mid:=1339750828) (hi:=1339754760) (u:=4982) (v:=3932) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959493120=1339755913 :=
  positive_midpoint (a:=30959464773) (b:=30959493120) (c:=30959616000) (lo:=1339754760) (mid:=1339755913) (hi:=1339760971) (u:=1153) (v:=5058) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959848173=1339770602 :=
  positive_midpoint (a:=30959616000) (b:=30959848173) (c:=30959984640) (lo:=1339760971) (mid:=1339770602) (hi:=1339776219) (u:=9631) (v:=5617) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959738880=1339765997 :=
  positive_midpoint (a:=30959616000) (b:=30959738880) (c:=30959848173) (lo:=1339760971) (mid:=1339765997) (hi:=1339770602) (u:=5026) (v:=4605) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30959861760=1339771120 :=
  positive_midpoint (a:=30959848173) (b:=30959861760) (c:=30959984640) (lo:=1339770602) (mid:=1339771120) (hi:=1339776219) (u:=518) (v:=5099) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960844800=1339811957 :=
  positive_midpoint (a:=30959984640) (b:=30960844800) (c:=30961827840) (lo:=1339776219) (mid:=1339811957) (hi:=1339852792) (u:=35738) (v:=40835) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960353280=1339791530 :=
  positive_midpoint (a:=30959984640) (b:=30960353280) (c:=30960844800) (lo:=1339776219) (mid:=1339791530) (hi:=1339811957) (u:=15311) (v:=20427) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960107520=1339781306 :=
  positive_midpoint (a:=30959984640) (b:=30960107520) (c:=30960353280) (lo:=1339776219) (mid:=1339781306) (hi:=1339791530) (u:=5087) (v:=10224) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960039877=1339778520 :=
  positive_midpoint (a:=30959984640) (b:=30960039877) (c:=30960107520) (lo:=1339776219) (mid:=1339778520) (hi:=1339781306) (u:=2301) (v:=2786) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960230400=1339786513 :=
  positive_midpoint (a:=30960107520) (b:=30960230400) (c:=30960353280) (lo:=1339781306) (mid:=1339786513) (hi:=1339791530) (u:=5207) (v:=5017) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960599040=1339801764 :=
  positive_midpoint (a:=30960353280) (b:=30960599040) (c:=30960844800) (lo:=1339791530) (mid:=1339801764) (hi:=1339811957) (u:=10234) (v:=10193) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960476160=1339796690 :=
  positive_midpoint (a:=30960353280) (b:=30960476160) (c:=30960599040) (lo:=1339791530) (mid:=1339796690) (hi:=1339801764) (u:=5160) (v:=5074) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960721920=1339806931 :=
  positive_midpoint (a:=30960599040) (b:=30960721920) (c:=30960844800) (lo:=1339801764) (mid:=1339806931) (hi:=1339811957) (u:=5167) (v:=5026) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961336320=1339832315 :=
  positive_midpoint (a:=30960844800) (b:=30961336320) (c:=30961827840) (lo:=1339811957) (mid:=1339832315) (hi:=1339852792) (u:=20358) (v:=20477) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961090560=1339822163 :=
  positive_midpoint (a:=30960844800) (b:=30961090560) (c:=30961336320) (lo:=1339811957) (mid:=1339822163) (hi:=1339832315) (u:=10206) (v:=10152) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30960967680=1339817020 :=
  positive_midpoint (a:=30960844800) (b:=30960967680) (c:=30961090560) (lo:=1339811957) (mid:=1339817020) (hi:=1339822163) (u:=5063) (v:=5143) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961213440=1339827229 :=
  positive_midpoint (a:=30961090560) (b:=30961213440) (c:=30961336320) (lo:=1339822163) (mid:=1339827229) (hi:=1339832315) (u:=5066) (v:=5086) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961582080=1339842589 :=
  positive_midpoint (a:=30961336320) (b:=30961582080) (c:=30961827840) (lo:=1339832315) (mid:=1339842589) (hi:=1339852792) (u:=10274) (v:=10203) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961459200=1339837482 :=
  positive_midpoint (a:=30961336320) (b:=30961459200) (c:=30961582080) (lo:=1339832315) (mid:=1339837482) (hi:=1339842589) (u:=5167) (v:=5107) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961704960=1339847689 :=
  positive_midpoint (a:=30961582080) (b:=30961704960) (c:=30961827840) (lo:=1339842589) (mid:=1339847689) (hi:=1339852792) (u:=5100) (v:=5103) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963548160=1339923920 :=
  positive_midpoint (a:=30961827840) (b:=30963548160) (c:=30965391360) (lo:=1339852792) (mid:=1339923920) (hi:=1340000133) (u:=71128) (v:=76213) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962723977=1339889901 :=
  positive_midpoint (a:=30961827840) (b:=30962723977) (c:=30963548160) (lo:=1339852792) (mid:=1339889901) (hi:=1339923920) (u:=37109) (v:=34019) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962319360=1339873132 :=
  positive_midpoint (a:=30961827840) (b:=30962319360) (c:=30962723977) (lo:=1339852792) (mid:=1339873132) (hi:=1339889901) (u:=20340) (v:=16769) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962073600=1339862960 :=
  positive_midpoint (a:=30961827840) (b:=30962073600) (c:=30962319360) (lo:=1339852792) (mid:=1339862960) (hi:=1339873132) (u:=10168) (v:=10172) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30961950720=1339857858 :=
  positive_midpoint (a:=30961827840) (b:=30961950720) (c:=30962073600) (lo:=1339852792) (mid:=1339857858) (hi:=1339862960) (u:=5066) (v:=5102) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962196480=1339868016 :=
  positive_midpoint (a:=30962073600) (b:=30962196480) (c:=30962319360) (lo:=1339862960) (mid:=1339868016) (hi:=1339873132) (u:=5056) (v:=5116) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962565120=1339883292 :=
  positive_midpoint (a:=30962319360) (b:=30962565120) (c:=30962723977) (lo:=1339873132) (mid:=1339883292) (hi:=1339889901) (u:=10160) (v:=6609) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962442240=1339878181 :=
  positive_midpoint (a:=30962319360) (b:=30962442240) (c:=30962565120) (lo:=1339873132) (mid:=1339878181) (hi:=1339883292) (u:=5049) (v:=5111) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962688000=1339888439 :=
  positive_midpoint (a:=30962565120) (b:=30962688000) (c:=30962723977) (lo:=1339883292) (mid:=1339888439) (hi:=1339889901) (u:=5147) (v:=1462) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963179520=1339908698 :=
  positive_midpoint (a:=30962723977) (b:=30963179520) (c:=30963548160) (lo:=1339889901) (mid:=1339908698) (hi:=1339923920) (u:=18797) (v:=15222) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962933760=1339898545 :=
  positive_midpoint (a:=30962723977) (b:=30962933760) (c:=30963179520) (lo:=1339889901) (mid:=1339898545) (hi:=1339908698) (u:=8644) (v:=10153) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30962810880=1339893473 :=
  positive_midpoint (a:=30962723977) (b:=30962810880) (c:=30962933760) (lo:=1339889901) (mid:=1339893473) (hi:=1339898545) (u:=3572) (v:=5072) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963056640=1339903590 :=
  positive_midpoint (a:=30962933760) (b:=30963056640) (c:=30963179520) (lo:=1339898545) (mid:=1339903590) (hi:=1339908698) (u:=5045) (v:=5108) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963302400=1339913774 :=
  positive_midpoint (a:=30963179520) (b:=30963302400) (c:=30963548160) (lo:=1339908698) (mid:=1339913774) (hi:=1339923920) (u:=5076) (v:=10146) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963299202=1339913652 :=
  positive_midpoint (a:=30963179520) (b:=30963299202) (c:=30963302400) (lo:=1339908698) (mid:=1339913652) (hi:=1339913774) (u:=4954) (v:=122) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963425280=1339918850 :=
  positive_midpoint (a:=30963302400) (b:=30963425280) (c:=30963548160) (lo:=1339913774) (mid:=1339918850) (hi:=1339923920) (u:=5076) (v:=5070) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964449716=1339961092 :=
  positive_midpoint (a:=30963548160) (b:=30964449716) (c:=30965391360) (lo:=1339923920) (mid:=1339961092) (hi:=1340000133) (u:=37172) (v:=39041) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964039680=1339944210 :=
  positive_midpoint (a:=30963548160) (b:=30964039680) (c:=30964449716) (lo:=1339923920) (mid:=1339944210) (hi:=1339961092) (u:=20290) (v:=16882) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963793920=1339934082 :=
  positive_midpoint (a:=30963548160) (b:=30963793920) (c:=30964039680) (lo:=1339923920) (mid:=1339934082) (hi:=1339944210) (u:=10162) (v:=10128) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963671040=1339929000 :=
  positive_midpoint (a:=30963548160) (b:=30963671040) (c:=30963793920) (lo:=1339923920) (mid:=1339929000) (hi:=1339934082) (u:=5080) (v:=5082) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30963916800=1339939150 :=
  positive_midpoint (a:=30963793920) (b:=30963916800) (c:=30964039680) (lo:=1339934082) (mid:=1339939150) (hi:=1339944210) (u:=5068) (v:=5060) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964285440=1339954357 :=
  positive_midpoint (a:=30964039680) (b:=30964285440) (c:=30964449716) (lo:=1339944210) (mid:=1339954357) (hi:=1339961092) (u:=10147) (v:=6735) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964162560=1339949305 :=
  positive_midpoint (a:=30964039680) (b:=30964162560) (c:=30964285440) (lo:=1339944210) (mid:=1339949305) (hi:=1339954357) (u:=5095) (v:=5052) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964408320=1339959388 :=
  positive_midpoint (a:=30964285440) (b:=30964408320) (c:=30964449716) (lo:=1339954357) (mid:=1339959388) (hi:=1339961092) (u:=5031) (v:=1704) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964899840=1339979858 :=
  positive_midpoint (a:=30964449716) (b:=30964899840) (c:=30965391360) (lo:=1339961092) (mid:=1339979858) (hi:=1340000133) (u:=18766) (v:=20275) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964654080=1339969605 :=
  positive_midpoint (a:=30964449716) (b:=30964654080) (c:=30964899840) (lo:=1339961092) (mid:=1339969605) (hi:=1339979858) (u:=8513) (v:=10253) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964531200=1339964506 :=
  positive_midpoint (a:=30964449716) (b:=30964531200) (c:=30964654080) (lo:=1339961092) (mid:=1339964506) (hi:=1339969605) (u:=3414) (v:=5099) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30964776960=1339974734 :=
  positive_midpoint (a:=30964654080) (b:=30964776960) (c:=30964899840) (lo:=1339969605) (mid:=1339974734) (hi:=1339979858) (u:=5129) (v:=5124) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30965145600=1339989934 :=
  positive_midpoint (a:=30964899840) (b:=30965145600) (c:=30965391360) (lo:=1339979858) (mid:=1339989934) (hi:=1340000133) (u:=10076) (v:=10199) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30965022720=1339984868 :=
  positive_midpoint (a:=30964899840) (b:=30965022720) (c:=30965145600) (lo:=1339979858) (mid:=1339984868) (hi:=1339989934) (u:=5010) (v:=5066) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30965268480=1339994918 :=
  positive_midpoint (a:=30965145600) (b:=30965268480) (c:=30965391360) (lo:=1339989934) (mid:=1339994918) (hi:=1340000133) (u:=4984) (v:=5215) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank323009FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30958889690:ℕ).primeCounting=1339731004 := c2053 h0 h1
theorem rank323003FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30959464772:ℕ).primeCounting=1339754760 := c2058 h0 h1
theorem rank322999FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30959848172:ℕ).primeCounting=1339770602 := c2062 h0 h1
theorem rank322997FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30960039876:ℕ).primeCounting=1339778520 := c2065 h0 h1
theorem rank322969FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30962723976:ℕ).primeCounting=1339889901 := c2088 h0 h1
theorem rank322963FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30963299201:ℕ).primeCounting=1339913652 := c2093 h0 h1
theorem rank322951FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30964449715:ℕ).primeCounting=1339961092 := c2104 h0 h1
end ConfirmedCensus30729953280To31233269760
