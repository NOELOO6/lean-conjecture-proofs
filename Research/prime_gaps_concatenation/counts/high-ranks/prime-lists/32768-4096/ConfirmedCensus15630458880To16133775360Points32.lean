module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c2080 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817554006=705033641 :=
  positive_midpoint (a:=15814778880) (b:=15817554006) (c:=15820554240) (lo:=704915336) (mid:=705033641) (hi:=705161371) (u:=118305) (v:=127730) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816253440=704978150 :=
  positive_midpoint (a:=15814778880) (b:=15816253440) (c:=15817554006) (lo:=704915336) (mid:=704978150) (hi:=705033641) (u:=62814) (v:=55491) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815516160=704946821 :=
  positive_midpoint (a:=15814778880) (b:=15815516160) (c:=15816253440) (lo:=704915336) (mid:=704946821) (hi:=704978150) (u:=31485) (v:=31329) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815270400=704936277 :=
  positive_midpoint (a:=15814778880) (b:=15815270400) (c:=15815516160) (lo:=704915336) (mid:=704936277) (hi:=704946821) (u:=20941) (v:=10544) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815024640=704925841 :=
  positive_midpoint (a:=15814778880) (b:=15815024640) (c:=15815270400) (lo:=704915336) (mid:=704925841) (hi:=704936277) (u:=10505) (v:=10436) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814901760=704920549 :=
  positive_midpoint (a:=15814778880) (b:=15814901760) (c:=15815024640) (lo:=704915336) (mid:=704920549) (hi:=704925841) (u:=5213) (v:=5292) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815147520=704931079 :=
  positive_midpoint (a:=15815024640) (b:=15815147520) (c:=15815270400) (lo:=704925841) (mid:=704931079) (hi:=704936277) (u:=5238) (v:=5198) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815352596=704939832 :=
  positive_midpoint (a:=15815270400) (b:=15815352596) (c:=15815516160) (lo:=704936277) (mid:=704939832) (hi:=704946821) (u:=3555) (v:=6989) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815302571=704937659 :=
  positive_midpoint (a:=15815270400) (b:=15815302571) (c:=15815352596) (lo:=704936277) (mid:=704937659) (hi:=704939832) (u:=1382) (v:=2173) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815393280=704941578 :=
  positive_midpoint (a:=15815352596) (b:=15815393280) (c:=15815516160) (lo:=704939832) (mid:=704941578) (hi:=704946821) (u:=1746) (v:=5243) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815952920=704965378 :=
  positive_midpoint (a:=15815516160) (b:=15815952920) (c:=15816253440) (lo:=704946821) (mid:=704965378) (hi:=704978150) (u:=18557) (v:=12772) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815761920=704957301 :=
  positive_midpoint (a:=15815516160) (b:=15815761920) (c:=15815952920) (lo:=704946821) (mid:=704957301) (hi:=704965378) (u:=10480) (v:=8077) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815639040=704952064 :=
  positive_midpoint (a:=15815516160) (b:=15815639040) (c:=15815761920) (lo:=704946821) (mid:=704952064) (hi:=704957301) (u:=5243) (v:=5237) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15815884800=704962456 :=
  positive_midpoint (a:=15815761920) (b:=15815884800) (c:=15815952920) (lo:=704957301) (mid:=704962456) (hi:=704965378) (u:=5155) (v:=2922) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816103008=704971803 :=
  positive_midpoint (a:=15815952920) (b:=15816103008) (c:=15816253440) (lo:=704965378) (mid:=704971803) (hi:=704978150) (u:=6425) (v:=6347) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816007680=704967716 :=
  positive_midpoint (a:=15815952920) (b:=15816007680) (c:=15816103008) (lo:=704965378) (mid:=704967716) (hi:=704971803) (u:=2338) (v:=4087) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816130560=704972943 :=
  positive_midpoint (a:=15816103008) (b:=15816130560) (c:=15816253440) (lo:=704971803) (mid:=704972943) (hi:=704978150) (u:=1140) (v:=5207) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816990720=705009547 :=
  positive_midpoint (a:=15816253440) (b:=15816990720) (c:=15817554006) (lo:=704978150) (mid:=705009547) (hi:=705033641) (u:=31397) (v:=24094) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816503256=704988848 :=
  positive_midpoint (a:=15816253440) (b:=15816503256) (c:=15816990720) (lo:=704978150) (mid:=704988848) (hi:=705009547) (u:=10698) (v:=20699) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816376320=704983406 :=
  positive_midpoint (a:=15816253440) (b:=15816376320) (c:=15816503256) (lo:=704978150) (mid:=704983406) (hi:=704988848) (u:=5256) (v:=5442) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816353161=704982421 :=
  positive_midpoint (a:=15816253440) (b:=15816353161) (c:=15816376320) (lo:=704978150) (mid:=704982421) (hi:=704983406) (u:=4271) (v:=985) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816499200=704988670 :=
  positive_midpoint (a:=15816376320) (b:=15816499200) (c:=15816503256) (lo:=704983406) (mid:=704988670) (hi:=704988848) (u:=5264) (v:=178) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816744960=704999177 :=
  positive_midpoint (a:=15816503256) (b:=15816744960) (c:=15816990720) (lo:=704988848) (mid:=704999177) (hi:=705009547) (u:=10329) (v:=10370) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816622080=704993937 :=
  positive_midpoint (a:=15816503256) (b:=15816622080) (c:=15816744960) (lo:=704988848) (mid:=704993937) (hi:=704999177) (u:=5089) (v:=5240) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15816867840=705004339 :=
  positive_midpoint (a:=15816744960) (b:=15816867840) (c:=15816990720) (lo:=704999177) (mid:=705004339) (hi:=705009547) (u:=5162) (v:=5208) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817236480=705020025 :=
  positive_midpoint (a:=15816990720) (b:=15817236480) (c:=15817554006) (lo:=705009547) (mid:=705020025) (hi:=705033641) (u:=10478) (v:=13616) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817103667=705014390 :=
  positive_midpoint (a:=15816990720) (b:=15817103667) (c:=15817236480) (lo:=705009547) (mid:=705014390) (hi:=705020025) (u:=4843) (v:=5635) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817003596=705010101 :=
  positive_midpoint (a:=15816990720) (b:=15817003596) (c:=15817103667) (lo:=705009547) (mid:=705010101) (hi:=705014390) (u:=554) (v:=4289) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817113600=705014814 :=
  positive_midpoint (a:=15817103667) (b:=15817113600) (c:=15817236480) (lo:=705014390) (mid:=705014814) (hi:=705020025) (u:=424) (v:=5211) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817359360=705025313 :=
  positive_midpoint (a:=15817236480) (b:=15817359360) (c:=15817554006) (lo:=705020025) (mid:=705025313) (hi:=705033641) (u:=5288) (v:=8328) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817253777=705020757 :=
  positive_midpoint (a:=15817236480) (b:=15817253777) (c:=15817359360) (lo:=705020025) (mid:=705020757) (hi:=705025313) (u:=732) (v:=4556) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817482240=705030557 :=
  positive_midpoint (a:=15817359360) (b:=15817482240) (c:=15817554006) (lo:=705025313) (mid:=705030557) (hi:=705033641) (u:=5244) (v:=3084) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819105367=705099652 :=
  positive_midpoint (a:=15817554006) (b:=15819105367) (c:=15820554240) (lo:=705033641) (mid:=705099652) (hi:=705161371) (u:=66011) (v:=61719) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818342400=705067217 :=
  positive_midpoint (a:=15817554006) (b:=15818342400) (c:=15819105367) (lo:=705033641) (mid:=705067217) (hi:=705099652) (u:=33576) (v:=32435) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817973760=705051409 :=
  positive_midpoint (a:=15817554006) (b:=15817973760) (c:=15818342400) (lo:=705033641) (mid:=705051409) (hi:=705067217) (u:=17768) (v:=15808) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817728000=705041021 :=
  positive_midpoint (a:=15817554006) (b:=15817728000) (c:=15817973760) (lo:=705033641) (mid:=705041021) (hi:=705051409) (u:=7380) (v:=10388) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817605120=705035828 :=
  positive_midpoint (a:=15817554006) (b:=15817605120) (c:=15817728000) (lo:=705033641) (mid:=705035828) (hi:=705041021) (u:=2187) (v:=5193) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15817850880=705046196 :=
  positive_midpoint (a:=15817728000) (b:=15817850880) (c:=15817973760) (lo:=705041021) (mid:=705046196) (hi:=705051409) (u:=5175) (v:=5213) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818096640=705056682 :=
  positive_midpoint (a:=15817973760) (b:=15818096640) (c:=15818342400) (lo:=705051409) (mid:=705056682) (hi:=705067217) (u:=5273) (v:=10535) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818054411=705054850 :=
  positive_midpoint (a:=15817973760) (b:=15818054411) (c:=15818096640) (lo:=705051409) (mid:=705054850) (hi:=705056682) (u:=3441) (v:=1832) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818219520=705061932 :=
  positive_midpoint (a:=15818096640) (b:=15818219520) (c:=15818342400) (lo:=705056682) (mid:=705061932) (hi:=705067217) (u:=5250) (v:=5285) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818833920=705088031 :=
  positive_midpoint (a:=15818342400) (b:=15818833920) (c:=15819105367) (lo:=705067217) (mid:=705088031) (hi:=705099652) (u:=20814) (v:=11621) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818588160=705077725 :=
  positive_midpoint (a:=15818342400) (b:=15818588160) (c:=15818833920) (lo:=705067217) (mid:=705077725) (hi:=705088031) (u:=10508) (v:=10306) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818465280=705072458 :=
  positive_midpoint (a:=15818342400) (b:=15818465280) (c:=15818588160) (lo:=705067217) (mid:=705072458) (hi:=705077725) (u:=5241) (v:=5267) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818711040=705082857 :=
  positive_midpoint (a:=15818588160) (b:=15818711040) (c:=15818833920) (lo:=705077725) (mid:=705082857) (hi:=705088031) (u:=5132) (v:=5174) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818956800=705093296 :=
  positive_midpoint (a:=15818833920) (b:=15818956800) (c:=15819105367) (lo:=705088031) (mid:=705093296) (hi:=705099652) (u:=5265) (v:=6356) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15818955222=705093221 :=
  positive_midpoint (a:=15818833920) (b:=15818955222) (c:=15818956800) (lo:=705088031) (mid:=705093221) (hi:=705093296) (u:=5190) (v:=75) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819079680=705098532 :=
  positive_midpoint (a:=15818956800) (b:=15819079680) (c:=15819105367) (lo:=705093296) (mid:=705098532) (hi:=705099652) (u:=5236) (v:=1120) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819816960=705129918 :=
  positive_midpoint (a:=15819105367) (b:=15819816960) (c:=15820554240) (lo:=705099652) (mid:=705129918) (hi:=705161371) (u:=30266) (v:=31453) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819448320=705114248 :=
  positive_midpoint (a:=15819105367) (b:=15819448320) (c:=15819816960) (lo:=705099652) (mid:=705114248) (hi:=705129918) (u:=14596) (v:=15670) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819255515=705106049 :=
  positive_midpoint (a:=15819105367) (b:=15819255515) (c:=15819448320) (lo:=705099652) (mid:=705106049) (hi:=705114248) (u:=6397) (v:=8199) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819202560=705103789 :=
  positive_midpoint (a:=15819105367) (b:=15819202560) (c:=15819255515) (lo:=705099652) (mid:=705103789) (hi:=705106049) (u:=4137) (v:=2260) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819325440=705109047 :=
  positive_midpoint (a:=15819255515) (b:=15819325440) (c:=15819448320) (lo:=705106049) (mid:=705109047) (hi:=705114248) (u:=2998) (v:=5201) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819694080=705124680 :=
  positive_midpoint (a:=15819448320) (b:=15819694080) (c:=15819816960) (lo:=705114248) (mid:=705124680) (hi:=705129918) (u:=10432) (v:=5238) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819571200=705119436 :=
  positive_midpoint (a:=15819448320) (b:=15819571200) (c:=15819694080) (lo:=705114248) (mid:=705119436) (hi:=705124680) (u:=5188) (v:=5244) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819705975=705125202 :=
  positive_midpoint (a:=15819694080) (b:=15819705975) (c:=15819816960) (lo:=705124680) (mid:=705125202) (hi:=705129918) (u:=522) (v:=4716) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15820185600=705145718 :=
  positive_midpoint (a:=15819816960) (b:=15820185600) (c:=15820554240) (lo:=705129918) (mid:=705145718) (hi:=705161371) (u:=15800) (v:=15653) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819939840=705135156 :=
  positive_midpoint (a:=15819816960) (b:=15819939840) (c:=15820185600) (lo:=705129918) (mid:=705135156) (hi:=705145718) (u:=5238) (v:=10562) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15819856135=705131602 :=
  positive_midpoint (a:=15819816960) (b:=15819856135) (c:=15819939840) (lo:=705129918) (mid:=705131602) (hi:=705135156) (u:=1684) (v:=3554) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15820062720=705140481 :=
  positive_midpoint (a:=15819939840) (b:=15820062720) (c:=15820185600) (lo:=705135156) (mid:=705140481) (hi:=705145718) (u:=5325) (v:=5237) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15820308480=705150917 :=
  positive_midpoint (a:=15820185600) (b:=15820308480) (c:=15820554240) (lo:=705145718) (mid:=705150917) (hi:=705161371) (u:=5199) (v:=10454) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15820256573=705148715 :=
  positive_midpoint (a:=15820185600) (b:=15820256573) (c:=15820308480) (lo:=705145718) (mid:=705148715) (hi:=705150917) (u:=2997) (v:=2202) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15820431360=705156119 :=
  positive_midpoint (a:=15820308480) (b:=15820431360) (c:=15820554240) (lo:=705150917) (mid:=705156119) (hi:=705161371) (u:=5202) (v:=5252) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank632299FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15815302570:ℕ).primeCounting=704937659 := c2053 h0 h1
theorem rank632297FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15815352595:ℕ).primeCounting=704939832 := c2054 h0 h1
theorem rank632273FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15815952919:ℕ).primeCounting=704965378 := c2060 h0 h1
theorem rank632267FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15816103007:ℕ).primeCounting=704971803 := c2062 h0 h1
theorem rank632257FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15816353160:ℕ).primeCounting=704982421 := c2065 h0 h1
theorem rank632251FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15816503255:ℕ).primeCounting=704988848 := c2068 h0 h1
theorem rank632231FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15817003595:ℕ).primeCounting=705010101 := c2073 h0 h1
theorem rank632227FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15817103666:ℕ).primeCounting=705014390 := c2074 h0 h1
theorem rank632221FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15817253776:ℕ).primeCounting=705020757 := c2077 h0 h1
theorem rank632209FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15817554005:ℕ).primeCounting=705033641 := c2080 h0 h1
theorem rank632189FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15818054410:ℕ).primeCounting=705054850 := c2085 h0 h1
theorem rank632153FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15818955221:ℕ).primeCounting=705093221 := c2093 h0 h1
theorem rank632147FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15819105366:ℕ).primeCounting=705099652 := c2096 h0 h1
theorem rank632141FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15819255514:ℕ).primeCounting=705106049 := c2098 h0 h1
theorem rank632123FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15819705974:ℕ).primeCounting=705125202 := c2103 h0 h1
theorem rank632117FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15819856134:ℕ).primeCounting=705131602 := c2105 h0 h1
theorem rank632101FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15820256572:ℕ).primeCounting=705148715 := c2109 h0 h1
end ConfirmedCensus15630458880To16133775360
