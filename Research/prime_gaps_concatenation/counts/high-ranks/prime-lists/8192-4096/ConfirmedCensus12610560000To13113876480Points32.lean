module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c2080 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773376000=574835203 :=
  positive_midpoint (a:=12770918400) (b:=12773376000) (c:=12776202240) (lo:=574729456) (mid:=574835203) (hi:=574956383) (u:=105747) (v:=121180) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771995612=574775788 :=
  positive_midpoint (a:=12770918400) (b:=12771995612) (c:=12773376000) (lo:=574729456) (mid:=574775788) (hi:=574835203) (u:=46332) (v:=59415) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771409920=574750559 :=
  positive_midpoint (a:=12770918400) (b:=12771409920) (c:=12771995612) (lo:=574729456) (mid:=574750559) (hi:=574775788) (u:=21103) (v:=25229) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771164160=574739914 :=
  positive_midpoint (a:=12770918400) (b:=12771164160) (c:=12771409920) (lo:=574729456) (mid:=574739914) (hi:=574750559) (u:=10458) (v:=10645) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771041280=574734655 :=
  positive_midpoint (a:=12770918400) (b:=12771041280) (c:=12771164160) (lo:=574729456) (mid:=574734655) (hi:=574739914) (u:=5199) (v:=5259) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771016944=574733629 :=
  positive_midpoint (a:=12770918400) (b:=12771016944) (c:=12771041280) (lo:=574729456) (mid:=574733629) (hi:=574734655) (u:=4173) (v:=1026) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771082184=574736429 :=
  positive_midpoint (a:=12771041280) (b:=12771082184) (c:=12771164160) (lo:=574734655) (mid:=574736429) (hi:=574739914) (u:=1774) (v:=3485) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771277907=574744911 :=
  positive_midpoint (a:=12771164160) (b:=12771277907) (c:=12771409920) (lo:=574739914) (mid:=574744911) (hi:=574750559) (u:=4997) (v:=5648) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771212665=574742091 :=
  positive_midpoint (a:=12771164160) (b:=12771212665) (c:=12771277907) (lo:=574739914) (mid:=574742091) (hi:=574744911) (u:=2177) (v:=2820) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771287040=574745298 :=
  positive_midpoint (a:=12771277907) (b:=12771287040) (c:=12771409920) (lo:=574744911) (mid:=574745298) (hi:=574750559) (u:=387) (v:=5261) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771669373=574761721 :=
  positive_midpoint (a:=12771409920) (b:=12771669373) (c:=12771995612) (lo:=574750559) (mid:=574761721) (hi:=574775788) (u:=11162) (v:=14067) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771532800=574755858 :=
  positive_midpoint (a:=12771409920) (b:=12771532800) (c:=12771669373) (lo:=574750559) (mid:=574755858) (hi:=574761721) (u:=5299) (v:=5863) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771506259=574754680 :=
  positive_midpoint (a:=12771409920) (b:=12771506259) (c:=12771532800) (lo:=574750559) (mid:=574754680) (hi:=574755858) (u:=4121) (v:=1178) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771655680=574761122 :=
  positive_midpoint (a:=12771532800) (b:=12771655680) (c:=12771669373) (lo:=574755858) (mid:=574761122) (hi:=574761721) (u:=5264) (v:=599) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771778560=574766383 :=
  positive_midpoint (a:=12771669373) (b:=12771778560) (c:=12771995612) (lo:=574761721) (mid:=574766383) (hi:=574775788) (u:=4662) (v:=9405) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771701996=574763138 :=
  positive_midpoint (a:=12771669373) (b:=12771701996) (c:=12771778560) (lo:=574761721) (mid:=574763138) (hi:=574766383) (u:=1417) (v:=3245) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12771901440=574771786 :=
  positive_midpoint (a:=12771778560) (b:=12771901440) (c:=12771995612) (lo:=574766383) (mid:=574771786) (hi:=574775788) (u:=5403) (v:=4002) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772680769=574805221 :=
  positive_midpoint (a:=12771995612) (b:=12772680769) (c:=12773376000) (lo:=574775788) (mid:=574805221) (hi:=574835203) (u:=29433) (v:=29982) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772354495=574791128 :=
  positive_midpoint (a:=12771995612) (b:=12772354495) (c:=12772680769) (lo:=574775788) (mid:=574791128) (hi:=574805221) (u:=15340) (v:=14093) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772147200=574782201 :=
  positive_midpoint (a:=12771995612) (b:=12772147200) (c:=12772354495) (lo:=574775788) (mid:=574782201) (hi:=574791128) (u:=6413) (v:=8927) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772024320=574777022 :=
  positive_midpoint (a:=12771995612) (b:=12772024320) (c:=12772147200) (lo:=574775788) (mid:=574777022) (hi:=574782201) (u:=1234) (v:=5179) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772270080=574787527 :=
  positive_midpoint (a:=12772147200) (b:=12772270080) (c:=12772354495) (lo:=574782201) (mid:=574787527) (hi:=574791128) (u:=5326) (v:=3601) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772515840=574798138 :=
  positive_midpoint (a:=12772354495) (b:=12772515840) (c:=12772680769) (lo:=574791128) (mid:=574798138) (hi:=574805221) (u:=7010) (v:=7083) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772392960=574792774 :=
  positive_midpoint (a:=12772354495) (b:=12772392960) (c:=12772515840) (lo:=574791128) (mid:=574792774) (hi:=574798138) (u:=1646) (v:=5364) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772638720=574803399 :=
  positive_midpoint (a:=12772515840) (b:=12772638720) (c:=12772680769) (lo:=574798138) (mid:=574803399) (hi:=574805221) (u:=5261) (v:=1822) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773007360=574819275 :=
  positive_midpoint (a:=12772680769) (b:=12773007360) (c:=12773376000) (lo:=574805221) (mid:=574819275) (hi:=574835203) (u:=14054) (v:=15928) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772843913=574812284 :=
  positive_midpoint (a:=12772680769) (b:=12772843913) (c:=12773007360) (lo:=574805221) (mid:=574812284) (hi:=574819275) (u:=7063) (v:=6991) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772761600=574808707 :=
  positive_midpoint (a:=12772680769) (b:=12772761600) (c:=12772843913) (lo:=574805221) (mid:=574808707) (hi:=574812284) (u:=3486) (v:=3577) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12772884480=574814001 :=
  positive_midpoint (a:=12772843913) (b:=12772884480) (c:=12773007360) (lo:=574812284) (mid:=574814001) (hi:=574819275) (u:=1717) (v:=5274) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773170212=574826319 :=
  positive_midpoint (a:=12773007360) (b:=12773170212) (c:=12773376000) (lo:=574819275) (mid:=574826319) (hi:=574835203) (u:=7044) (v:=8884) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773130240=574824594 :=
  positive_midpoint (a:=12773007360) (b:=12773130240) (c:=12773170212) (lo:=574819275) (mid:=574824594) (hi:=574826319) (u:=5319) (v:=1725) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773253120=574829850 :=
  positive_midpoint (a:=12773170212) (b:=12773253120) (c:=12773376000) (lo:=574826319) (mid:=574829850) (hi:=574835203) (u:=3531) (v:=5353) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774850560=574898243 :=
  positive_midpoint (a:=12773376000) (b:=12774850560) (c:=12776202240) (lo:=574835203) (mid:=574898243) (hi:=574956383) (u:=63040) (v:=58140) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774018668=574862517 :=
  positive_midpoint (a:=12773376000) (b:=12774018668) (c:=12774850560) (lo:=574835203) (mid:=574862517) (hi:=574898243) (u:=27314) (v:=35726) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773744640=574850900 :=
  positive_midpoint (a:=12773376000) (b:=12773744640) (c:=12774018668) (lo:=574835203) (mid:=574850900) (hi:=574862517) (u:=15697) (v:=11617) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773621760=574845672 :=
  positive_midpoint (a:=12773376000) (b:=12773621760) (c:=12773744640) (lo:=574835203) (mid:=574845672) (hi:=574850900) (u:=10469) (v:=5228) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773498880=574840507 :=
  positive_midpoint (a:=12773376000) (b:=12773498880) (c:=12773621760) (lo:=574835203) (mid:=574840507) (hi:=574845672) (u:=5304) (v:=5165) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773659692=574847286 :=
  positive_midpoint (a:=12773621760) (b:=12773659692) (c:=12773744640) (lo:=574845672) (mid:=574847286) (hi:=574850900) (u:=1614) (v:=3614) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773867520=574856094 :=
  positive_midpoint (a:=12773744640) (b:=12773867520) (c:=12774018668) (lo:=574850900) (mid:=574856094) (hi:=574862517) (u:=5194) (v:=6423) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773855495=574855611 :=
  positive_midpoint (a:=12773744640) (b:=12773855495) (c:=12773867520) (lo:=574850900) (mid:=574855611) (hi:=574856094) (u:=4711) (v:=483) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12773990400=574861361 :=
  positive_midpoint (a:=12773867520) (b:=12773990400) (c:=12774018668) (lo:=574856094) (mid:=574861361) (hi:=574862517) (u:=5267) (v:=1156) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774481920=574882477 :=
  positive_midpoint (a:=12774018668) (b:=12774481920) (c:=12774850560) (lo:=574862517) (mid:=574882477) (hi:=574898243) (u:=19960) (v:=15766) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774236160=574871846 :=
  positive_midpoint (a:=12774018668) (b:=12774236160) (c:=12774481920) (lo:=574862517) (mid:=574871846) (hi:=574882477) (u:=9329) (v:=10631) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774113280=574866582 :=
  positive_midpoint (a:=12774018668) (b:=12774113280) (c:=12774236160) (lo:=574862517) (mid:=574866582) (hi:=574871846) (u:=4065) (v:=5264) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774359040=574877135 :=
  positive_midpoint (a:=12774236160) (b:=12774359040) (c:=12774481920) (lo:=574871846) (mid:=574877135) (hi:=574882477) (u:=5289) (v:=5342) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774727680=574893041 :=
  positive_midpoint (a:=12774481920) (b:=12774727680) (c:=12774850560) (lo:=574882477) (mid:=574893041) (hi:=574898243) (u:=10564) (v:=5202) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774604800=574887733 :=
  positive_midpoint (a:=12774481920) (b:=12774604800) (c:=12774727680) (lo:=574882477) (mid:=574887733) (hi:=574893041) (u:=5256) (v:=5308) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774801959=574896191 :=
  positive_midpoint (a:=12774727680) (b:=12774801959) (c:=12774850560) (lo:=574893041) (mid:=574896191) (hi:=574898243) (u:=3150) (v:=2052) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775587840=574930024 :=
  positive_midpoint (a:=12774850560) (b:=12775587840) (c:=12776202240) (lo:=574898243) (mid:=574930024) (hi:=574956383) (u:=31781) (v:=26359) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775096320=574908814 :=
  positive_midpoint (a:=12774850560) (b:=12775096320) (c:=12775587840) (lo:=574898243) (mid:=574908814) (hi:=574930024) (u:=10571) (v:=21210) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774973440=574903508 :=
  positive_midpoint (a:=12774850560) (b:=12774973440) (c:=12775096320) (lo:=574898243) (mid:=574903508) (hi:=574908814) (u:=5265) (v:=5306) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12774932517=574901775 :=
  positive_midpoint (a:=12774850560) (b:=12774932517) (c:=12774973440) (lo:=574898243) (mid:=574901775) (hi:=574903508) (u:=3532) (v:=1733) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775030437=574905934 :=
  positive_midpoint (a:=12774973440) (b:=12775030437) (c:=12775096320) (lo:=574903508) (mid:=574905934) (hi:=574908814) (u:=2426) (v:=2880) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775342080=574919261 :=
  positive_midpoint (a:=12775096320) (b:=12775342080) (c:=12775587840) (lo:=574908814) (mid:=574919261) (hi:=574930024) (u:=10447) (v:=10763) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775219200=574914020 :=
  positive_midpoint (a:=12775096320) (b:=12775219200) (c:=12775342080) (lo:=574908814) (mid:=574914020) (hi:=574919261) (u:=5206) (v:=5241) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775464960=574924590 :=
  positive_midpoint (a:=12775342080) (b:=12775464960) (c:=12775587840) (lo:=574919261) (mid:=574924590) (hi:=574930024) (u:=5329) (v:=5434) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775956480=574945880 :=
  positive_midpoint (a:=12775587840) (b:=12775956480) (c:=12776202240) (lo:=574930024) (mid:=574945880) (hi:=574956383) (u:=15856) (v:=10503) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775833600=574940640 :=
  positive_midpoint (a:=12775587840) (b:=12775833600) (c:=12775956480) (lo:=574930024) (mid:=574940640) (hi:=574945880) (u:=10616) (v:=5240) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775710720=574935348 :=
  positive_midpoint (a:=12775587840) (b:=12775710720) (c:=12775833600) (lo:=574930024) (mid:=574935348) (hi:=574940640) (u:=5324) (v:=5292) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12775911785=574944032 :=
  positive_midpoint (a:=12775833600) (b:=12775911785) (c:=12775956480) (lo:=574940640) (mid:=574944032) (hi:=574945880) (u:=3392) (v:=1848) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12776107657=574952298 :=
  positive_midpoint (a:=12775956480) (b:=12776107657) (c:=12776202240) (lo:=574945880) (mid:=574952298) (hi:=574956383) (u:=6418) (v:=4085) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12776079360=574951100 :=
  positive_midpoint (a:=12775956480) (b:=12776079360) (c:=12776107657) (lo:=574945880) (mid:=574951100) (hi:=574952298) (u:=5220) (v:=1198) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12776172949=574955132 :=
  positive_midpoint (a:=12776107657) (b:=12776172949) (c:=12776202240) (lo:=574952298) (mid:=574955132) (hi:=574956383) (u:=2834) (v:=1251) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank783023FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771016943:ℕ).primeCounting=574733629 := c2049 h0 h1
theorem rank783019FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771082183:ℕ).primeCounting=574736429 := c2051 h0 h1
theorem rank783011FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771212664:ℕ).primeCounting=574742091 := c2053 h0 h1
theorem rank783007FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771277906:ℕ).primeCounting=574744911 := c2054 h0 h1
theorem rank782993FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771506258:ℕ).primeCounting=574754680 := c2057 h0 h1
theorem rank782983FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771669372:ℕ).primeCounting=574761721 := c2060 h0 h1
theorem rank782981FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771701995:ℕ).primeCounting=574763138 := c2061 h0 h1
theorem rank782963FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12771995611:ℕ).primeCounting=574775788 := c2064 h0 h1
theorem rank782941FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12772354494:ℕ).primeCounting=574791128 := c2068 h0 h1
theorem rank782921FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12772680768:ℕ).primeCounting=574805221 := c2072 h0 h1
theorem rank782911FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12772843912:ℕ).primeCounting=574812284 := c2074 h0 h1
theorem rank782891FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12773170211:ℕ).primeCounting=574826319 := c2078 h0 h1
theorem rank782861FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12773659691:ℕ).primeCounting=574847286 := c2083 h0 h1
theorem rank782849FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12773855494:ℕ).primeCounting=574855611 := c2085 h0 h1
theorem rank782839FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12774018667:ℕ).primeCounting=574862517 := c2088 h0 h1
theorem rank782791FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12774801958:ℕ).primeCounting=574896191 := c2095 h0 h1
theorem rank782783FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12774932516:ℕ).primeCounting=574901775 := c2097 h0 h1
theorem rank782777FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12775030436:ℕ).primeCounting=574905934 := c2099 h0 h1
theorem rank782723FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12775911784:ℕ).primeCounting=574944032 := c2107 h0 h1
theorem rank782711FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12776107656:ℕ).primeCounting=574952298 := c2110 h0 h1
theorem rank782707FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12776172948:ℕ).primeCounting=574955132 := c2111 h0 h1
end ConfirmedCensus12610560000To13113876480
