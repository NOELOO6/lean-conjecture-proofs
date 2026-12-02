module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20663623680To21166940160Boundaries
import ConfirmedCensus20663623680To21166940160Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20663623680To21166940160
theorem c32 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666941440=910306476 :=
  positive_midpoint (a:=20663623680) (b:=20666941440) (c:=20670013440) (lo:=910166351) (mid:=910306476) (hi:=910435391) (u:=140125) (v:=128915) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665221120=910233828 :=
  positive_midpoint (a:=20663623680) (b:=20665221120) (c:=20666941440) (lo:=910166351) (mid:=910233828) (hi:=910306476) (u:=67477) (v:=72648) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664360960=910197644 :=
  positive_midpoint (a:=20663623680) (b:=20664360960) (c:=20665221120) (lo:=910166351) (mid:=910197644) (hi:=910233828) (u:=31293) (v:=36184) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20663992320=910182017 :=
  positive_midpoint (a:=20663623680) (b:=20663992320) (c:=20664360960) (lo:=910166351) (mid:=910182017) (hi:=910197644) (u:=15666) (v:=15627) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20663846741=910175838 :=
  positive_midpoint (a:=20663623680) (b:=20663846741) (c:=20663992320) (lo:=910166351) (mid:=910175838) (hi:=910182017) (u:=9487) (v:=6179) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20663746560=910171609 :=
  positive_midpoint (a:=20663623680) (b:=20663746560) (c:=20663846741) (lo:=910166351) (mid:=910171609) (hi:=910175838) (u:=5258) (v:=4229) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20663869440=910176818 :=
  positive_midpoint (a:=20663846741) (b:=20663869440) (c:=20663992320) (lo:=910175838) (mid:=910176818) (hi:=910182017) (u:=980) (v:=5199) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664188342=910190344 :=
  positive_midpoint (a:=20663992320) (b:=20664188342) (c:=20664360960) (lo:=910182017) (mid:=910190344) (hi:=910197644) (u:=8327) (v:=7300) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664115200=910187242 :=
  positive_midpoint (a:=20663992320) (b:=20664115200) (c:=20664188342) (lo:=910182017) (mid:=910187242) (hi:=910190344) (u:=5225) (v:=3102) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664238080=910192421 :=
  positive_midpoint (a:=20664188342) (b:=20664238080) (c:=20664360960) (lo:=910190344) (mid:=910192421) (hi:=910197644) (u:=2077) (v:=5223) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664852480=910218187 :=
  positive_midpoint (a:=20664360960) (b:=20664852480) (c:=20665221120) (lo:=910197644) (mid:=910218187) (hi:=910233828) (u:=20543) (v:=15641) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664606720=910207911 :=
  positive_midpoint (a:=20664360960) (b:=20664606720) (c:=20664852480) (lo:=910197644) (mid:=910207911) (hi:=910218187) (u:=10267) (v:=10276) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664483840=910202780 :=
  positive_midpoint (a:=20664360960) (b:=20664483840) (c:=20664606720) (lo:=910197644) (mid:=910202780) (hi:=910207911) (u:=5136) (v:=5131) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664729600=910213063 :=
  positive_midpoint (a:=20664606720) (b:=20664729600) (c:=20664852480) (lo:=910207911) (mid:=910213063) (hi:=910218187) (u:=5152) (v:=5124) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665098240=910228624 :=
  positive_midpoint (a:=20664852480) (b:=20665098240) (c:=20665221120) (lo:=910218187) (mid:=910228624) (hi:=910233828) (u:=10437) (v:=5204) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20664975360=910223434 :=
  positive_midpoint (a:=20664852480) (b:=20664975360) (c:=20665098240) (lo:=910218187) (mid:=910223434) (hi:=910228624) (u:=5247) (v:=5190) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665127804=910229864 :=
  positive_midpoint (a:=20665098240) (b:=20665127804) (c:=20665221120) (lo:=910228624) (mid:=910229864) (hi:=910233828) (u:=1240) (v:=3964) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666152769=910273210 :=
  positive_midpoint (a:=20665221120) (b:=20666152769) (c:=20666941440) (lo:=910233828) (mid:=910273210) (hi:=910306476) (u:=39382) (v:=33266) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665712640=910254545 :=
  positive_midpoint (a:=20665221120) (b:=20665712640) (c:=20666152769) (lo:=910233828) (mid:=910254545) (hi:=910273210) (u:=20717) (v:=18665) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665466880=910244201 :=
  positive_midpoint (a:=20665221120) (b:=20665466880) (c:=20665712640) (lo:=910233828) (mid:=910244201) (hi:=910254545) (u:=10373) (v:=10344) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665344000=910238999 :=
  positive_midpoint (a:=20665221120) (b:=20665344000) (c:=20665466880) (lo:=910233828) (mid:=910238999) (hi:=910244201) (u:=5171) (v:=5202) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665589760=910249349 :=
  positive_midpoint (a:=20665466880) (b:=20665589760) (c:=20665712640) (lo:=910244201) (mid:=910249349) (hi:=910254545) (u:=5148) (v:=5196) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665958400=910264883 :=
  positive_midpoint (a:=20665712640) (b:=20665958400) (c:=20666152769) (lo:=910254545) (mid:=910264883) (hi:=910273210) (u:=10338) (v:=8327) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20665835520=910259687 :=
  positive_midpoint (a:=20665712640) (b:=20665835520) (c:=20665958400) (lo:=910254545) (mid:=910259687) (hi:=910264883) (u:=5142) (v:=5196) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666081280=910270140 :=
  positive_midpoint (a:=20665958400) (b:=20666081280) (c:=20666152769) (lo:=910264883) (mid:=910270140) (hi:=910273210) (u:=5257) (v:=3070) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666572800=910290850 :=
  positive_midpoint (a:=20666152769) (b:=20666572800) (c:=20666941440) (lo:=910273210) (mid:=910290850) (hi:=910306476) (u:=17640) (v:=15626) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666327040=910280506 :=
  positive_midpoint (a:=20666152769) (b:=20666327040) (c:=20666572800) (lo:=910273210) (mid:=910280506) (hi:=910290850) (u:=7296) (v:=10344) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666204160=910275360 :=
  positive_midpoint (a:=20666152769) (b:=20666204160) (c:=20666327040) (lo:=910273210) (mid:=910275360) (hi:=910280506) (u:=2150) (v:=5146) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666449920=910285694 :=
  positive_midpoint (a:=20666327040) (b:=20666449920) (c:=20666572800) (lo:=910280506) (mid:=910285694) (hi:=910290850) (u:=5188) (v:=5156) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666750712=910298335 :=
  positive_midpoint (a:=20666572800) (b:=20666750712) (c:=20666941440) (lo:=910290850) (mid:=910298335) (hi:=910306476) (u:=7485) (v:=8141) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666695680=910295997 :=
  positive_midpoint (a:=20666572800) (b:=20666695680) (c:=20666750712) (lo:=910290850) (mid:=910295997) (hi:=910298335) (u:=5147) (v:=2338) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20666818560=910301206 :=
  positive_midpoint (a:=20666750712) (b:=20666818560) (c:=20666941440) (lo:=910298335) (mid:=910301206) (hi:=910306476) (u:=2871) (v:=5270) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668459312=910370118 :=
  positive_midpoint (a:=20666941440) (b:=20668459312) (c:=20670013440) (lo:=910306476) (mid:=910370118) (hi:=910435391) (u:=63642) (v:=65273) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667678720=910337343 :=
  positive_midpoint (a:=20666941440) (b:=20667678720) (c:=20668459312) (lo:=910306476) (mid:=910337343) (hi:=910370118) (u:=30867) (v:=32775) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667310080=910321927 :=
  positive_midpoint (a:=20666941440) (b:=20667310080) (c:=20667678720) (lo:=910306476) (mid:=910321927) (hi:=910337343) (u:=15451) (v:=15416) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667064320=910311602 :=
  positive_midpoint (a:=20666941440) (b:=20667064320) (c:=20667310080) (lo:=910306476) (mid:=910311602) (hi:=910321927) (u:=5126) (v:=10325) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667006984=910309217 :=
  positive_midpoint (a:=20666941440) (b:=20667006984) (c:=20667064320) (lo:=910306476) (mid:=910309217) (hi:=910311602) (u:=2741) (v:=2385) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667187200=910316780 :=
  positive_midpoint (a:=20667064320) (b:=20667187200) (c:=20667310080) (lo:=910311602) (mid:=910316780) (hi:=910321927) (u:=5178) (v:=5147) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667434118=910327056 :=
  positive_midpoint (a:=20667310080) (b:=20667434118) (c:=20667678720) (lo:=910321927) (mid:=910327056) (hi:=910337343) (u:=5129) (v:=10287) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667432960=910327008 :=
  positive_midpoint (a:=20667310080) (b:=20667432960) (c:=20667434118) (lo:=910321927) (mid:=910327008) (hi:=910327056) (u:=5081) (v:=48) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667555840=910332125 :=
  positive_midpoint (a:=20667434118) (b:=20667555840) (c:=20667678720) (lo:=910327056) (mid:=910332125) (hi:=910337343) (u:=5069) (v:=5218) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668047360=910352816 :=
  positive_midpoint (a:=20667678720) (b:=20668047360) (c:=20668459312) (lo:=910337343) (mid:=910352816) (hi:=910370118) (u:=15473) (v:=17302) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667924480=910347607 :=
  positive_midpoint (a:=20667678720) (b:=20667924480) (c:=20668047360) (lo:=910337343) (mid:=910347607) (hi:=910352816) (u:=10264) (v:=5209) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20667801600=910342489 :=
  positive_midpoint (a:=20667678720) (b:=20667801600) (c:=20667924480) (lo:=910337343) (mid:=910342489) (hi:=910347607) (u:=5146) (v:=5118) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668032135=910352186 :=
  positive_midpoint (a:=20667924480) (b:=20668032135) (c:=20668047360) (lo:=910347607) (mid:=910352186) (hi:=910352816) (u:=4579) (v:=630) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668293120=910363175 :=
  positive_midpoint (a:=20668047360) (b:=20668293120) (c:=20668459312) (lo:=910352816) (mid:=910363175) (hi:=910370118) (u:=10359) (v:=6943) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668170240=910358005 :=
  positive_midpoint (a:=20668047360) (b:=20668170240) (c:=20668293120) (lo:=910352816) (mid:=910358005) (hi:=910363175) (u:=5189) (v:=5170) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668416000=910368312 :=
  positive_midpoint (a:=20668293120) (b:=20668416000) (c:=20668459312) (lo:=910363175) (mid:=910368312) (hi:=910370118) (u:=5137) (v:=1806) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669228274=910402557 :=
  positive_midpoint (a:=20668459312) (b:=20669228274) (c:=20670013440) (lo:=910370118) (mid:=910402557) (hi:=910435391) (u:=32439) (v:=32834) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668784640=910383795 :=
  positive_midpoint (a:=20668459312) (b:=20668784640) (c:=20669228274) (lo:=910370118) (mid:=910383795) (hi:=910402557) (u:=13677) (v:=18762) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668544749=910373718 :=
  positive_midpoint (a:=20668459312) (b:=20668544749) (c:=20668784640) (lo:=910370118) (mid:=910373718) (hi:=910383795) (u:=3600) (v:=10077) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668538880=910373464 :=
  positive_midpoint (a:=20668459312) (b:=20668538880) (c:=20668544749) (lo:=910370118) (mid:=910373464) (hi:=910373718) (u:=3346) (v:=254) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668661760=910378665 :=
  positive_midpoint (a:=20668544749) (b:=20668661760) (c:=20668784640) (lo:=910373718) (mid:=910378665) (hi:=910383795) (u:=4947) (v:=5130) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669030400=910394196 :=
  positive_midpoint (a:=20668784640) (b:=20669030400) (c:=20669228274) (lo:=910383795) (mid:=910394196) (hi:=910402557) (u:=10401) (v:=8361) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20668907520=910388985 :=
  positive_midpoint (a:=20668784640) (b:=20668907520) (c:=20669030400) (lo:=910383795) (mid:=910388985) (hi:=910394196) (u:=5190) (v:=5211) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669153280=910399346 :=
  positive_midpoint (a:=20669030400) (b:=20669153280) (c:=20669228274) (lo:=910394196) (mid:=910399346) (hi:=910402557) (u:=5150) (v:=3211) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669521920=910414817 :=
  positive_midpoint (a:=20669228274) (b:=20669521920) (c:=20670013440) (lo:=910402557) (mid:=910414817) (hi:=910435391) (u:=12260) (v:=20574) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669313717=910406097 :=
  positive_midpoint (a:=20669228274) (b:=20669313717) (c:=20669521920) (lo:=910402557) (mid:=910406097) (hi:=910414817) (u:=3540) (v:=8720) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669276160=910404516 :=
  positive_midpoint (a:=20669228274) (b:=20669276160) (c:=20669313717) (lo:=910402557) (mid:=910404516) (hi:=910406097) (u:=1959) (v:=1581) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669399040=910409645 :=
  positive_midpoint (a:=20669313717) (b:=20669399040) (c:=20669521920) (lo:=910406097) (mid:=910409645) (hi:=910414817) (u:=3548) (v:=5172) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669767680=910425078 :=
  positive_midpoint (a:=20669521920) (b:=20669767680) (c:=20670013440) (lo:=910414817) (mid:=910425078) (hi:=910435391) (u:=10261) (v:=10313) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669644800=910419912 :=
  positive_midpoint (a:=20669521920) (b:=20669644800) (c:=20669767680) (lo:=910414817) (mid:=910419912) (hi:=910425078) (u:=5095) (v:=5166) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : Nat.count Nat.Prime 20669890560=910430218 :=
  positive_midpoint (a:=20669767680) (b:=20669890560) (c:=20670013440) (lo:=910425078) (mid:=910430218) (hi:=910435391) (u:=5140) (v:=5173) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank483937FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20663846740:ℕ).primeCounting=910175838 := c2 h0 h1
theorem rank483929FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20664188341:ℕ).primeCounting=910190344 := c6 h0 h1
theorem rank483907FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20665127803:ℕ).primeCounting=910229864 := c15 h0 h1
theorem rank483883FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20666152768:ℕ).primeCounting=910273210 := c24 h0 h1
theorem rank483869FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20666750711:ℕ).primeCounting=910298335 := c30 h0 h1
theorem rank483863FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20667006983:ℕ).primeCounting=910309217 := c33 h0 h1
theorem rank483853FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20667434117:ℕ).primeCounting=910327056 := c38 h0 h1
theorem rank483839FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20668032134:ℕ).primeCounting=910352186 := c43 h0 h1
theorem rank483829FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20668459311:ℕ).primeCounting=910370118 := c48 h0 h1
theorem rank483827FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20668544748:ℕ).primeCounting=910373718 := c50 h0 h1
theorem rank483811FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20669228273:ℕ).primeCounting=910402557 := c56 h0 h1
theorem rank483809FromCounts (h0 : Nat.count Nat.Prime 20663623680=910166351) (h1 : Nat.count Nat.Prime 21166940160=931348210) : (20669313716:ℕ).primeCounting=910406097 := c58 h0 h1
end ConfirmedCensus20663623680To21166940160
