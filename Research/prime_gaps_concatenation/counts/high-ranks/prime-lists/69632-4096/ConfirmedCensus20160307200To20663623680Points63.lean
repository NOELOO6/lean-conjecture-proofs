module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds63
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c4064 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564705280=906002134 :=
  positive_midpoint (a:=20561704648) (b:=20564705280) (c:=20568023040) (lo:=905875972) (mid:=906002134) (hi:=906141619) (u:=126162) (v:=139485) b4032_4064 b4064_4096 (c4032 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4048 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563107840=905935012 :=
  positive_midpoint (a:=20561704648) (b:=20563107840) (c:=20564705280) (lo:=905875972) (mid:=905935012) (hi:=906002134) (u:=59040) (v:=67122) b4032_4048 b4048_4064 (c4032 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4040 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562370560=905903884 :=
  positive_midpoint (a:=20561704648) (b:=20562370560) (c:=20563107840) (lo:=905875972) (mid:=905903884) (hi:=905935012) (u:=27912) (v:=31128) b4032_4040 b4040_4048 (c4032 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4036 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562124800=905893544 :=
  positive_midpoint (a:=20561704648) (b:=20562124800) (c:=20562370560) (lo:=905875972) (mid:=905893544) (hi:=905903884) (u:=17572) (v:=10340) b4032_4036 b4036_4040 (c4032 h0 h1) (c4040 h0 h1) (by decide) (by decide)
theorem c4034 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20561879040=905883233 :=
  positive_midpoint (a:=20561704648) (b:=20561879040) (c:=20562124800) (lo:=905875972) (mid:=905883233) (hi:=905893544) (u:=7261) (v:=10311) b4032_4034 b4034_4036 (c4032 h0 h1) (c4036 h0 h1) (by decide) (by decide)
theorem c4033 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20561756160=905878147 :=
  positive_midpoint (a:=20561704648) (b:=20561756160) (c:=20561879040) (lo:=905875972) (mid:=905878147) (hi:=905883233) (u:=2175) (v:=5086) delta4032 delta4033 (c4032 h0 h1) (c4034 h0 h1) (by decide) (by decide)
theorem c4035 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562001920=905888398 :=
  positive_midpoint (a:=20561879040) (b:=20562001920) (c:=20562124800) (lo:=905883233) (mid:=905888398) (hi:=905893544) (u:=5165) (v:=5146) delta4034 delta4035 (c4034 h0 h1) (c4036 h0 h1) (by decide) (by decide)
theorem c4038 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562212001=905897259 :=
  positive_midpoint (a:=20562124800) (b:=20562212001) (c:=20562370560) (lo:=905893544) (mid:=905897259) (hi:=905903884) (u:=3715) (v:=6625) b4036_4038 b4038_4040 (c4036 h0 h1) (c4040 h0 h1) (by decide) (by decide)
theorem c4037 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562127440=905893661 :=
  positive_midpoint (a:=20562124800) (b:=20562127440) (c:=20562212001) (lo:=905893544) (mid:=905893661) (hi:=905897259) (u:=117) (v:=3598) delta4036 delta4037 (c4036 h0 h1) (c4038 h0 h1) (by decide) (by decide)
theorem c4039 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562247680=905898768 :=
  positive_midpoint (a:=20562212001) (b:=20562247680) (c:=20562370560) (lo:=905897259) (mid:=905898768) (hi:=905903884) (u:=1509) (v:=5116) delta4038 delta4039 (c4038 h0 h1) (c4040 h0 h1) (by decide) (by decide)
theorem c4044 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562739200=905919424 :=
  positive_midpoint (a:=20562370560) (b:=20562739200) (c:=20563107840) (lo:=905903884) (mid:=905919424) (hi:=905935012) (u:=15540) (v:=15588) b4040_4044 b4044_4048 (c4040 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4042 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562493440=905909024 :=
  positive_midpoint (a:=20562370560) (b:=20562493440) (c:=20562739200) (lo:=905903884) (mid:=905909024) (hi:=905919424) (u:=5140) (v:=10400) b4040_4042 b4042_4044 (c4040 h0 h1) (c4044 h0 h1) (by decide) (by decide)
theorem c4041 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562465687=905907858 :=
  positive_midpoint (a:=20562370560) (b:=20562465687) (c:=20562493440) (lo:=905903884) (mid:=905907858) (hi:=905909024) (u:=3974) (v:=1166) delta4040 delta4041 (c4040 h0 h1) (c4042 h0 h1) (by decide) (by decide)
theorem c4043 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562616320=905914257 :=
  positive_midpoint (a:=20562493440) (b:=20562616320) (c:=20562739200) (lo:=905909024) (mid:=905914257) (hi:=905919424) (u:=5233) (v:=5167) delta4042 delta4043 (c4042 h0 h1) (c4044 h0 h1) (by decide) (by decide)
theorem c4046 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562888511=905925748 :=
  positive_midpoint (a:=20562739200) (b:=20562888511) (c:=20563107840) (lo:=905919424) (mid:=905925748) (hi:=905935012) (u:=6324) (v:=9264) b4044_4046 b4046_4048 (c4044 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4045 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562862080=905924605 :=
  positive_midpoint (a:=20562739200) (b:=20562862080) (c:=20562888511) (lo:=905919424) (mid:=905924605) (hi:=905925748) (u:=5181) (v:=1143) delta4044 delta4045 (c4044 h0 h1) (c4046 h0 h1) (by decide) (by decide)
theorem c4047 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20562984960=905929799 :=
  positive_midpoint (a:=20562888511) (b:=20562984960) (c:=20563107840) (lo:=905925748) (mid:=905929799) (hi:=905935012) (u:=4051) (v:=5213) delta4046 delta4047 (c4046 h0 h1) (c4048 h0 h1) (by decide) (by decide)
theorem c4056 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563845120=905965829 :=
  positive_midpoint (a:=20563107840) (b:=20563845120) (c:=20564705280) (lo:=905935012) (mid:=905965829) (hi:=906002134) (u:=30817) (v:=36305) b4048_4056 b4056_4064 (c4048 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4052 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563476480=905950392 :=
  positive_midpoint (a:=20563107840) (b:=20563476480) (c:=20563845120) (lo:=905935012) (mid:=905950392) (hi:=905965829) (u:=15380) (v:=15437) b4048_4052 b4052_4056 (c4048 h0 h1) (c4056 h0 h1) (by decide) (by decide)
theorem c4050 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563230720=905940070 :=
  positive_midpoint (a:=20563107840) (b:=20563230720) (c:=20563476480) (lo:=905935012) (mid:=905940070) (hi:=905950392) (u:=5058) (v:=10322) b4048_4050 b4050_4052 (c4048 h0 h1) (c4052 h0 h1) (by decide) (by decide)
theorem c4049 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563142213=905936402 :=
  positive_midpoint (a:=20563107840) (b:=20563142213) (c:=20563230720) (lo:=905935012) (mid:=905936402) (hi:=905940070) (u:=1390) (v:=3668) delta4048 delta4049 (c4048 h0 h1) (c4050 h0 h1) (by decide) (by decide)
theorem c4051 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563353600=905945180 :=
  positive_midpoint (a:=20563230720) (b:=20563353600) (c:=20563476480) (lo:=905940070) (mid:=905945180) (hi:=905950392) (u:=5110) (v:=5212) delta4050 delta4051 (c4050 h0 h1) (c4052 h0 h1) (by decide) (by decide)
theorem c4054 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563722240=905960716 :=
  positive_midpoint (a:=20563476480) (b:=20563722240) (c:=20563845120) (lo:=905950392) (mid:=905960716) (hi:=905965829) (u:=10324) (v:=5113) b4052_4054 b4054_4056 (c4052 h0 h1) (c4056 h0 h1) (by decide) (by decide)
theorem c4053 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563599360=905955574 :=
  positive_midpoint (a:=20563476480) (b:=20563599360) (c:=20563722240) (lo:=905950392) (mid:=905955574) (hi:=905960716) (u:=5182) (v:=5142) delta4052 delta4053 (c4052 h0 h1) (c4054 h0 h1) (by decide) (by decide)
theorem c4055 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563734210=905961233 :=
  positive_midpoint (a:=20563722240) (b:=20563734210) (c:=20563845120) (lo:=905960716) (mid:=905961233) (hi:=905965829) (u:=517) (v:=4596) delta4054 delta4055 (c4054 h0 h1) (c4056 h0 h1) (by decide) (by decide)
theorem c4060 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564241663=905982623 :=
  positive_midpoint (a:=20563845120) (b:=20564241663) (c:=20564705280) (lo:=905965829) (mid:=905982623) (hi:=906002134) (u:=16794) (v:=19511) b4056_4060 b4060_4064 (c4056 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4058 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564090880=905976276 :=
  positive_midpoint (a:=20563845120) (b:=20564090880) (c:=20564241663) (lo:=905965829) (mid:=905976276) (hi:=905982623) (u:=10447) (v:=6347) b4056_4058 b4058_4060 (c4056 h0 h1) (c4060 h0 h1) (by decide) (by decide)
theorem c4057 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20563968000=905971052 :=
  positive_midpoint (a:=20563845120) (b:=20563968000) (c:=20564090880) (lo:=905965829) (mid:=905971052) (hi:=905976276) (u:=5223) (v:=5224) delta4056 delta4057 (c4056 h0 h1) (c4058 h0 h1) (by decide) (by decide)
theorem c4059 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564213760=905981454 :=
  positive_midpoint (a:=20564090880) (b:=20564213760) (c:=20564241663) (lo:=905976276) (mid:=905981454) (hi:=905982623) (u:=5178) (v:=1169) delta4058 delta4059 (c4058 h0 h1) (c4060 h0 h1) (by decide) (by decide)
theorem c4062 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564459520=905991739 :=
  positive_midpoint (a:=20564241663) (b:=20564459520) (c:=20564705280) (lo:=905982623) (mid:=905991739) (hi:=906002134) (u:=9116) (v:=10395) b4060_4062 b4062_4064 (c4060 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4061 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564336640=905986647 :=
  positive_midpoint (a:=20564241663) (b:=20564336640) (c:=20564459520) (lo:=905982623) (mid:=905986647) (hi:=905991739) (u:=4024) (v:=5092) delta4060 delta4061 (c4060 h0 h1) (c4062 h0 h1) (by decide) (by decide)
theorem c4063 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564582400=905996941 :=
  positive_midpoint (a:=20564459520) (b:=20564582400) (c:=20564705280) (lo:=905991739) (mid:=905996941) (hi:=906002134) (u:=5202) (v:=5193) delta4062 delta4063 (c4062 h0 h1) (c4064 h0 h1) (by decide) (by decide)
theorem c4080 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566548480=906079813 :=
  positive_midpoint (a:=20564705280) (b:=20566548480) (c:=20568023040) (lo:=906002134) (mid:=906079813) (hi:=906141619) (u:=77679) (v:=61806) b4064_4080 b4080_4096 (c4064 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4072 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565679583=906043248 :=
  positive_midpoint (a:=20564705280) (b:=20565679583) (c:=20566548480) (lo:=906002134) (mid:=906043248) (hi:=906079813) (u:=41114) (v:=36565) b4064_4072 b4072_4080 (c4064 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4068 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565196800=906022977 :=
  positive_midpoint (a:=20564705280) (b:=20565196800) (c:=20565679583) (lo:=906002134) (mid:=906022977) (hi:=906043248) (u:=20843) (v:=20271) b4064_4068 b4068_4072 (c4064 h0 h1) (c4072 h0 h1) (by decide) (by decide)
theorem c4066 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564951040=906012502 :=
  positive_midpoint (a:=20564705280) (b:=20564951040) (c:=20565196800) (lo:=906002134) (mid:=906012502) (hi:=906022977) (u:=10368) (v:=10475) b4064_4066 b4066_4068 (c4064 h0 h1) (c4068 h0 h1) (by decide) (by decide)
theorem c4065 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20564828160=906007300 :=
  positive_midpoint (a:=20564705280) (b:=20564828160) (c:=20564951040) (lo:=906002134) (mid:=906007300) (hi:=906012502) (u:=5166) (v:=5202) delta4064 delta4065 (c4064 h0 h1) (c4066 h0 h1) (by decide) (by decide)
theorem c4067 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565073920=906017790 :=
  positive_midpoint (a:=20564951040) (b:=20565073920) (c:=20565196800) (lo:=906012502) (mid:=906017790) (hi:=906022977) (u:=5288) (v:=5187) delta4066 delta4067 (c4066 h0 h1) (c4068 h0 h1) (by decide) (by decide)
theorem c4070 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565442560=906033381 :=
  positive_midpoint (a:=20565196800) (b:=20565442560) (c:=20565679583) (lo:=906022977) (mid:=906033381) (hi:=906043248) (u:=10404) (v:=9867) b4068_4070 b4070_4072 (c4068 h0 h1) (c4072 h0 h1) (by decide) (by decide)
theorem c4069 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565319680=906028181 :=
  positive_midpoint (a:=20565196800) (b:=20565319680) (c:=20565442560) (lo:=906022977) (mid:=906028181) (hi:=906033381) (u:=5204) (v:=5200) delta4068 delta4069 (c4068 h0 h1) (c4070 h0 h1) (by decide) (by decide)
theorem c4071 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565565440=906038543 :=
  positive_midpoint (a:=20565442560) (b:=20565565440) (c:=20565679583) (lo:=906033381) (mid:=906038543) (hi:=906043248) (u:=5162) (v:=4705) delta4070 delta4071 (c4070 h0 h1) (c4072 h0 h1) (by decide) (by decide)
theorem c4076 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566056960=906059027 :=
  positive_midpoint (a:=20565679583) (b:=20566056960) (c:=20566548480) (lo:=906043248) (mid:=906059027) (hi:=906079813) (u:=15779) (v:=20786) b4072_4076 b4076_4080 (c4072 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4074 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565811200=906048750 :=
  positive_midpoint (a:=20565679583) (b:=20565811200) (c:=20566056960) (lo:=906043248) (mid:=906048750) (hi:=906059027) (u:=5502) (v:=10277) b4072_4074 b4074_4076 (c4072 h0 h1) (c4076 h0 h1) (by decide) (by decide)
theorem c4073 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565688320=906043595 :=
  positive_midpoint (a:=20565679583) (b:=20565688320) (c:=20565811200) (lo:=906043248) (mid:=906043595) (hi:=906048750) (u:=347) (v:=5155) delta4072 delta4073 (c4072 h0 h1) (c4074 h0 h1) (by decide) (by decide)
theorem c4075 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20565934080=906053851 :=
  positive_midpoint (a:=20565811200) (b:=20565934080) (c:=20566056960) (lo:=906048750) (mid:=906053851) (hi:=906059027) (u:=5101) (v:=5176) delta4074 delta4075 (c4074 h0 h1) (c4076 h0 h1) (by decide) (by decide)
theorem c4078 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566302720=906069367 :=
  positive_midpoint (a:=20566056960) (b:=20566302720) (c:=20566548480) (lo:=906059027) (mid:=906069367) (hi:=906079813) (u:=10340) (v:=10446) b4076_4078 b4078_4080 (c4076 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4077 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566179840=906064231 :=
  positive_midpoint (a:=20566056960) (b:=20566179840) (c:=20566302720) (lo:=906059027) (mid:=906064231) (hi:=906069367) (u:=5204) (v:=5136) delta4076 delta4077 (c4076 h0 h1) (c4078 h0 h1) (by decide) (by decide)
theorem c4079 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566425600=906074578 :=
  positive_midpoint (a:=20566302720) (b:=20566425600) (c:=20566548480) (lo:=906069367) (mid:=906074578) (hi:=906079813) (u:=5211) (v:=5235) delta4078 delta4079 (c4078 h0 h1) (c4080 h0 h1) (by decide) (by decide)
theorem c4088 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567285760=906110621 :=
  positive_midpoint (a:=20566548480) (b:=20567285760) (c:=20568023040) (lo:=906079813) (mid:=906110621) (hi:=906141619) (u:=30808) (v:=30998) b4080_4088 b4088_4096 (c4080 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4084 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566794240=906090050 :=
  positive_midpoint (a:=20566548480) (b:=20566794240) (c:=20567285760) (lo:=906079813) (mid:=906090050) (hi:=906110621) (u:=10237) (v:=20571) b4080_4084 b4084_4088 (c4080 h0 h1) (c4088 h0 h1) (by decide) (by decide)
theorem c4082 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566694706=906085891 :=
  positive_midpoint (a:=20566548480) (b:=20566694706) (c:=20566794240) (lo:=906079813) (mid:=906085891) (hi:=906090050) (u:=6078) (v:=4159) b4080_4082 b4082_4084 (c4080 h0 h1) (c4084 h0 h1) (by decide) (by decide)
theorem c4081 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566671360=906084928 :=
  positive_midpoint (a:=20566548480) (b:=20566671360) (c:=20566694706) (lo:=906079813) (mid:=906084928) (hi:=906085891) (u:=5115) (v:=963) delta4080 delta4081 (c4080 h0 h1) (c4082 h0 h1) (by decide) (by decide)
theorem c4083 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566779305=906089447 :=
  positive_midpoint (a:=20566694706) (b:=20566779305) (c:=20566794240) (lo:=906085891) (mid:=906089447) (hi:=906090050) (u:=3556) (v:=603) delta4082 delta4083 (c4082 h0 h1) (c4084 h0 h1) (by decide) (by decide)
theorem c4086 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567040000=906100370 :=
  positive_midpoint (a:=20566794240) (b:=20567040000) (c:=20567285760) (lo:=906090050) (mid:=906100370) (hi:=906110621) (u:=10320) (v:=10251) b4084_4086 b4086_4088 (c4084 h0 h1) (c4088 h0 h1) (by decide) (by decide)
theorem c4085 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20566917120=906095198 :=
  positive_midpoint (a:=20566794240) (b:=20566917120) (c:=20567040000) (lo:=906090050) (mid:=906095198) (hi:=906100370) (u:=5148) (v:=5172) delta4084 delta4085 (c4084 h0 h1) (c4086 h0 h1) (by decide) (by decide)
theorem c4087 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567162880=906105557 :=
  positive_midpoint (a:=20567040000) (b:=20567162880) (c:=20567285760) (lo:=906100370) (mid:=906105557) (hi:=906110621) (u:=5187) (v:=5064) delta4086 delta4087 (c4086 h0 h1) (c4088 h0 h1) (by decide) (by decide)
theorem c4092 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567654400=906126109 :=
  positive_midpoint (a:=20567285760) (b:=20567654400) (c:=20568023040) (lo:=906110621) (mid:=906126109) (hi:=906141619) (u:=15488) (v:=15510) b4088_4092 b4092_4096 (c4088 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4090 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567531520=906120954 :=
  positive_midpoint (a:=20567285760) (b:=20567531520) (c:=20567654400) (lo:=906110621) (mid:=906120954) (hi:=906126109) (u:=10333) (v:=5155) b4088_4090 b4090_4092 (c4088 h0 h1) (c4092 h0 h1) (by decide) (by decide)
theorem c4089 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567408640=906115827 :=
  positive_midpoint (a:=20567285760) (b:=20567408640) (c:=20567531520) (lo:=906110621) (mid:=906115827) (hi:=906120954) (u:=5206) (v:=5127) delta4088 delta4089 (c4088 h0 h1) (c4090 h0 h1) (by decide) (by decide)
theorem c4091 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567540719=906121339 :=
  positive_midpoint (a:=20567531520) (b:=20567540719) (c:=20567654400) (lo:=906120954) (mid:=906121339) (hi:=906126109) (u:=385) (v:=4770) delta4090 delta4091 (c4090 h0 h1) (c4092 h0 h1) (by decide) (by decide)
theorem c4094 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567900160=906136446 :=
  positive_midpoint (a:=20567654400) (b:=20567900160) (c:=20568023040) (lo:=906126109) (mid:=906136446) (hi:=906141619) (u:=10337) (v:=5173) b4092_4094 b4094_4096 (c4092 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4093 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567777280=906131255 :=
  positive_midpoint (a:=20567654400) (b:=20567777280) (c:=20567900160) (lo:=906126109) (mid:=906131255) (hi:=906136446) (u:=5146) (v:=5191) delta4092 delta4093 (c4092 h0 h1) (c4094 h0 h1) (by decide) (by decide)
theorem c4095 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20567963752=906139086 :=
  positive_midpoint (a:=20567900160) (b:=20567963752) (c:=20568023040) (lo:=906136446) (mid:=906139086) (hi:=906141619) (u:=2640) (v:=2533) delta4094 delta4095 (c4094 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem rank486341FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20561704647:ℕ).primeCounting=905875972 := c4032 h0 h1
theorem rank486331FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20562127439:ℕ).primeCounting=905893661 := c4037 h0 h1
theorem rank486329FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20562212000:ℕ).primeCounting=905897259 := c4038 h0 h1
theorem rank486323FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20562465686:ℕ).primeCounting=905907858 := c4041 h0 h1
theorem rank486313FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20562888510:ℕ).primeCounting=905925748 := c4046 h0 h1
theorem rank486307FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20563142212:ℕ).primeCounting=905936402 := c4049 h0 h1
theorem rank486293FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20563734209:ℕ).primeCounting=905961233 := c4055 h0 h1
theorem rank486281FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20564241662:ℕ).primeCounting=905982623 := c4060 h0 h1
theorem rank486247FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20565679582:ℕ).primeCounting=906043248 := c4072 h0 h1
theorem rank486223FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20566694705:ℕ).primeCounting=906085891 := c4082 h0 h1
theorem rank486221FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20566779304:ℕ).primeCounting=906089447 := c4083 h0 h1
theorem rank486203FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20567540718:ℕ).primeCounting=906121339 := c4091 h0 h1
theorem rank486193FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20567963751:ℕ).primeCounting=906139086 := c4095 h0 h1
end ConfirmedCensus20160307200To20663623680
