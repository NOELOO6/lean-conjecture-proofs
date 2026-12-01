module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c2080 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309864960=683399318 :=
  positive_midpoint (a:=15306915840) (b:=15309864960) (c:=15312936960) (lo:=683273692) (mid:=683399318) (hi:=683530544) (u:=125626) (v:=131226) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308390400=683336534 :=
  positive_midpoint (a:=15306915840) (b:=15308390400) (c:=15309864960) (lo:=683273692) (mid:=683336534) (hi:=683399318) (u:=62842) (v:=62784) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307653120=683305164 :=
  positive_midpoint (a:=15306915840) (b:=15307653120) (c:=15308390400) (lo:=683273692) (mid:=683305164) (hi:=683336534) (u:=31472) (v:=31370) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307348599=683292071 :=
  positive_midpoint (a:=15306915840) (b:=15307348599) (c:=15307653120) (lo:=683273692) (mid:=683292071) (hi:=683305164) (u:=18379) (v:=13093) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307161600=683284071 :=
  positive_midpoint (a:=15306915840) (b:=15307161600) (c:=15307348599) (lo:=683273692) (mid:=683284071) (hi:=683292071) (u:=10379) (v:=8000) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307038720=683278878 :=
  positive_midpoint (a:=15306915840) (b:=15307038720) (c:=15307161600) (lo:=683273692) (mid:=683278878) (hi:=683284071) (u:=5186) (v:=5193) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307284480=683289340 :=
  positive_midpoint (a:=15307161600) (b:=15307284480) (c:=15307348599) (lo:=683284071) (mid:=683289340) (hi:=683292071) (u:=5269) (v:=2731) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307530240=683299867 :=
  positive_midpoint (a:=15307348599) (b:=15307530240) (c:=15307653120) (lo:=683292071) (mid:=683299867) (hi:=683305164) (u:=7796) (v:=5297) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307407360=683294559 :=
  positive_midpoint (a:=15307348599) (b:=15307407360) (c:=15307530240) (lo:=683292071) (mid:=683294559) (hi:=683299867) (u:=2488) (v:=5308) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307536054=683300122 :=
  positive_midpoint (a:=15307530240) (b:=15307536054) (c:=15307653120) (lo:=683299867) (mid:=683300122) (hi:=683305164) (u:=255) (v:=5042) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308021760=683320790 :=
  positive_midpoint (a:=15307653120) (b:=15308021760) (c:=15308390400) (lo:=683305164) (mid:=683320790) (hi:=683336534) (u:=15626) (v:=15744) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307776000=683310403 :=
  positive_midpoint (a:=15307653120) (b:=15307776000) (c:=15308021760) (lo:=683305164) (mid:=683310403) (hi:=683320790) (u:=5239) (v:=10387) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307676647=683306193 :=
  positive_midpoint (a:=15307653120) (b:=15307676647) (c:=15307776000) (lo:=683305164) (mid:=683306193) (hi:=683310403) (u:=1029) (v:=4210) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15307898880=683315605 :=
  positive_midpoint (a:=15307776000) (b:=15307898880) (c:=15308021760) (lo:=683310403) (mid:=683315605) (hi:=683320790) (u:=5202) (v:=5185) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308239048=683330060 :=
  positive_midpoint (a:=15308021760) (b:=15308239048) (c:=15308390400) (lo:=683320790) (mid:=683330060) (hi:=683336534) (u:=9270) (v:=6474) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308144640=683326030 :=
  positive_midpoint (a:=15308021760) (b:=15308144640) (c:=15308239048) (lo:=683320790) (mid:=683326030) (hi:=683330060) (u:=5240) (v:=4030) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308267520=683331249 :=
  positive_midpoint (a:=15308239048) (b:=15308267520) (c:=15308390400) (lo:=683330060) (mid:=683331249) (hi:=683336534) (u:=1189) (v:=5285) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309127680=683368052 :=
  positive_midpoint (a:=15308390400) (b:=15309127680) (c:=15309864960) (lo:=683336534) (mid:=683368052) (hi:=683399318) (u:=31518) (v:=31266) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308881920=683357541 :=
  positive_midpoint (a:=15308390400) (b:=15308881920) (c:=15309127680) (lo:=683336534) (mid:=683357541) (hi:=683368052) (u:=21007) (v:=10511) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308636160=683347081 :=
  positive_midpoint (a:=15308390400) (b:=15308636160) (c:=15308881920) (lo:=683336534) (mid:=683347081) (hi:=683357541) (u:=10547) (v:=10460) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308513280=683341767 :=
  positive_midpoint (a:=15308390400) (b:=15308513280) (c:=15308636160) (lo:=683336534) (mid:=683341767) (hi:=683347081) (u:=5233) (v:=5314) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15308759040=683352284 :=
  positive_midpoint (a:=15308636160) (b:=15308759040) (c:=15308881920) (lo:=683347081) (mid:=683352284) (hi:=683357541) (u:=5203) (v:=5257) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309035853=683364093 :=
  positive_midpoint (a:=15308881920) (b:=15309035853) (c:=15309127680) (lo:=683357541) (mid:=683364093) (hi:=683368052) (u:=6552) (v:=3959) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309004800=683362799 :=
  positive_midpoint (a:=15308881920) (b:=15309004800) (c:=15309035853) (lo:=683357541) (mid:=683362799) (hi:=683364093) (u:=5258) (v:=1294) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309082726=683366110 :=
  positive_midpoint (a:=15309035853) (b:=15309082726) (c:=15309127680) (lo:=683364093) (mid:=683366110) (hi:=683368052) (u:=2017) (v:=1942) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309373440=683378389 :=
  positive_midpoint (a:=15309127680) (b:=15309373440) (c:=15309864960) (lo:=683368052) (mid:=683378389) (hi:=683399318) (u:=10337) (v:=20929) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309250560=683373215 :=
  positive_midpoint (a:=15309127680) (b:=15309250560) (c:=15309373440) (lo:=683368052) (mid:=683373215) (hi:=683378389) (u:=5163) (v:=5174) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309176474=683370149 :=
  positive_midpoint (a:=15309127680) (b:=15309176474) (c:=15309250560) (lo:=683368052) (mid:=683370149) (hi:=683373215) (u:=2097) (v:=3066) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309317098=683376030 :=
  positive_midpoint (a:=15309250560) (b:=15309317098) (c:=15309373440) (lo:=683373215) (mid:=683376030) (hi:=683378389) (u:=2815) (v:=2359) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309619200=683388854 :=
  positive_midpoint (a:=15309373440) (b:=15309619200) (c:=15309864960) (lo:=683378389) (mid:=683388854) (hi:=683399318) (u:=10465) (v:=10464) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309496320=683383554 :=
  positive_midpoint (a:=15309373440) (b:=15309496320) (c:=15309619200) (lo:=683378389) (mid:=683383554) (hi:=683388854) (u:=5165) (v:=5300) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309742080=683394116 :=
  positive_midpoint (a:=15309619200) (b:=15309742080) (c:=15309864960) (lo:=683388854) (mid:=683394116) (hi:=683399318) (u:=5262) (v:=5202) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311332990=683461875 :=
  positive_midpoint (a:=15309864960) (b:=15311332990) (c:=15312936960) (lo:=683399318) (mid:=683461875) (hi:=683530544) (u:=62557) (v:=68669) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310602240=683430632 :=
  positive_midpoint (a:=15309864960) (b:=15310602240) (c:=15311332990) (lo:=683399318) (mid:=683430632) (hi:=683461875) (u:=31314) (v:=31243) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310348418=683419879 :=
  positive_midpoint (a:=15309864960) (b:=15310348418) (c:=15310602240) (lo:=683399318) (mid:=683419879) (hi:=683430632) (u:=20561) (v:=10753) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310110720=683409741 :=
  positive_midpoint (a:=15309864960) (b:=15310110720) (c:=15310348418) (lo:=683399318) (mid:=683409741) (hi:=683419879) (u:=10423) (v:=10138) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15309987840=683404610 :=
  positive_midpoint (a:=15309864960) (b:=15309987840) (c:=15310110720) (lo:=683399318) (mid:=683404610) (hi:=683409741) (u:=5292) (v:=5131) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310233600=683415029 :=
  positive_midpoint (a:=15310110720) (b:=15310233600) (c:=15310348418) (lo:=683409741) (mid:=683415029) (hi:=683419879) (u:=5288) (v:=4850) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310479360=683425403 :=
  positive_midpoint (a:=15310348418) (b:=15310479360) (c:=15310602240) (lo:=683419879) (mid:=683425403) (hi:=683430632) (u:=5524) (v:=5229) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310356480=683420217 :=
  positive_midpoint (a:=15310348418) (b:=15310356480) (c:=15310479360) (lo:=683419879) (mid:=683420217) (hi:=683425403) (u:=338) (v:=5186) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310582828=683429785 :=
  positive_midpoint (a:=15310479360) (b:=15310582828) (c:=15310602240) (lo:=683425403) (mid:=683429785) (hi:=683430632) (u:=4382) (v:=847) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311093760=683451740 :=
  positive_midpoint (a:=15310602240) (b:=15311093760) (c:=15311332990) (lo:=683430632) (mid:=683451740) (hi:=683461875) (u:=21108) (v:=10135) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310848000=683441145 :=
  positive_midpoint (a:=15310602240) (b:=15310848000) (c:=15311093760) (lo:=683430632) (mid:=683441145) (hi:=683451740) (u:=10513) (v:=10595) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310725120=683435935 :=
  positive_midpoint (a:=15310602240) (b:=15310725120) (c:=15310848000) (lo:=683430632) (mid:=683435935) (hi:=683441145) (u:=5303) (v:=5210) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15310970880=683446385 :=
  positive_midpoint (a:=15310848000) (b:=15310970880) (c:=15311093760) (lo:=683441145) (mid:=683446385) (hi:=683451740) (u:=5240) (v:=5355) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311216640=683456962 :=
  positive_midpoint (a:=15311093760) (b:=15311216640) (c:=15311332990) (lo:=683451740) (mid:=683456962) (hi:=683461875) (u:=5222) (v:=4913) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311192329=683455921 :=
  positive_midpoint (a:=15311093760) (b:=15311192329) (c:=15311216640) (lo:=683451740) (mid:=683455921) (hi:=683456962) (u:=4181) (v:=1041) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311286103=683459874 :=
  positive_midpoint (a:=15311216640) (b:=15311286103) (c:=15311332990) (lo:=683456962) (mid:=683459874) (hi:=683461875) (u:=2912) (v:=2001) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312076800=683493810 :=
  positive_midpoint (a:=15311332990) (b:=15312076800) (c:=15312936960) (lo:=683461875) (mid:=683493810) (hi:=683530544) (u:=31935) (v:=36734) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311708160=683477813 :=
  positive_midpoint (a:=15311332990) (b:=15311708160) (c:=15312076800) (lo:=683461875) (mid:=683477813) (hi:=683493810) (u:=15938) (v:=15997) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311462400=683467352 :=
  positive_midpoint (a:=15311332990) (b:=15311462400) (c:=15311708160) (lo:=683461875) (mid:=683467352) (hi:=683477813) (u:=5477) (v:=10461) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311339520=683462154 :=
  positive_midpoint (a:=15311332990) (b:=15311339520) (c:=15311462400) (lo:=683461875) (mid:=683462154) (hi:=683467352) (u:=279) (v:=5198) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311585280=683472556 :=
  positive_midpoint (a:=15311462400) (b:=15311585280) (c:=15311708160) (lo:=683467352) (mid:=683472556) (hi:=683477813) (u:=5204) (v:=5257) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311953920=683488467 :=
  positive_midpoint (a:=15311708160) (b:=15311953920) (c:=15312076800) (lo:=683477813) (mid:=683488467) (hi:=683493810) (u:=10654) (v:=5343) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311831040=683483173 :=
  positive_midpoint (a:=15311708160) (b:=15311831040) (c:=15311953920) (lo:=683477813) (mid:=683483173) (hi:=683488467) (u:=5360) (v:=5294) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15311989441=683490037 :=
  positive_midpoint (a:=15311953920) (b:=15311989441) (c:=15312076800) (lo:=683488467) (mid:=683490037) (hi:=683493810) (u:=1570) (v:=3773) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312568320=683514743 :=
  positive_midpoint (a:=15312076800) (b:=15312568320) (c:=15312936960) (lo:=683493810) (mid:=683514743) (hi:=683530544) (u:=20933) (v:=15801) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312322560=683504230 :=
  positive_midpoint (a:=15312076800) (b:=15312322560) (c:=15312568320) (lo:=683493810) (mid:=683504230) (hi:=683514743) (u:=10420) (v:=10513) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312199680=683499103 :=
  positive_midpoint (a:=15312076800) (b:=15312199680) (c:=15312322560) (lo:=683493810) (mid:=683499103) (hi:=683504230) (u:=5293) (v:=5127) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312445440=683509494 :=
  positive_midpoint (a:=15312322560) (b:=15312445440) (c:=15312568320) (lo:=683504230) (mid:=683509494) (hi:=683514743) (u:=5264) (v:=5249) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312691200=683519997 :=
  positive_midpoint (a:=15312568320) (b:=15312691200) (c:=15312936960) (lo:=683514743) (mid:=683519997) (hi:=683530544) (u:=5254) (v:=10547) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312599054=683516061 :=
  positive_midpoint (a:=15312568320) (b:=15312599054) (c:=15312691200) (lo:=683514743) (mid:=683516061) (hi:=683519997) (u:=1318) (v:=3936) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312814080=683525261 :=
  positive_midpoint (a:=15312691200) (b:=15312814080) (c:=15312936960) (lo:=683519997) (mid:=683525261) (hi:=683530544) (u:=5264) (v:=5283) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank653281FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15307348598:ℕ).primeCounting=683292071 := c2052 h0 h1
theorem rank653273FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15307536053:ℕ).primeCounting=683300122 := c2055 h0 h1
theorem rank653267FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15307676646:ℕ).primeCounting=683306193 := c2057 h0 h1
theorem rank653243FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15308239047:ℕ).primeCounting=683330060 := c2062 h0 h1
theorem rank653209FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15309035852:ℕ).primeCounting=683364093 := c2070 h0 h1
theorem rank653207FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15309082725:ℕ).primeCounting=683366110 := c2071 h0 h1
theorem rank653203FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15309176473:ℕ).primeCounting=683370149 := c2073 h0 h1
theorem rank653197FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15309317097:ℕ).primeCounting=683376030 := c2075 h0 h1
theorem rank653153FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15310348417:ℕ).primeCounting=683419879 := c2084 h0 h1
theorem rank653143FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15310582827:ℕ).primeCounting=683429785 := c2087 h0 h1
theorem rank653117FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15311192328:ℕ).primeCounting=683455921 := c2093 h0 h1
theorem rank653113FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15311286102:ℕ).primeCounting=683459874 := c2095 h0 h1
theorem rank653111FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15311332989:ℕ).primeCounting=683461875 := c2096 h0 h1
theorem rank653083FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15311989440:ℕ).primeCounting=683490037 := c2103 h0 h1
theorem rank653057FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15312599053:ℕ).primeCounting=683516061 := c2109 h0 h1
end ConfirmedCensus15127142400To15630458880
