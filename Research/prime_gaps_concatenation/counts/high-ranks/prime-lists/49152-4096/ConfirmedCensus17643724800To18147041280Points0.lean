module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c32 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646551040=782728574 :=
  positive_midpoint (a:=17643724800) (b:=17646551040) (c:=17649623040) (lo:=782608710) (mid:=782728574) (hi:=782858790) (u:=119864) (v:=130216) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645304673=782675660 :=
  positive_midpoint (a:=17643724800) (b:=17645304673) (c:=17646551040) (lo:=782608710) (mid:=782675660) (hi:=782728574) (u:=66950) (v:=52914) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644462080=782639893 :=
  positive_midpoint (a:=17643724800) (b:=17644462080) (c:=17645304673) (lo:=782608710) (mid:=782639893) (hi:=782675660) (u:=31183) (v:=35767) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644093440=782624312 :=
  positive_midpoint (a:=17643724800) (b:=17644093440) (c:=17644462080) (lo:=782608710) (mid:=782624312) (hi:=782639893) (u:=15602) (v:=15581) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17643934810=782617580 :=
  positive_midpoint (a:=17643724800) (b:=17643934810) (c:=17644093440) (lo:=782608710) (mid:=782617580) (hi:=782624312) (u:=8870) (v:=6732) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17643847680=782613913 :=
  positive_midpoint (a:=17643724800) (b:=17643847680) (c:=17643934810) (lo:=782608710) (mid:=782613913) (hi:=782617580) (u:=5203) (v:=3667) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17643970560=782619110 :=
  positive_midpoint (a:=17643934810) (b:=17643970560) (c:=17644093440) (lo:=782617580) (mid:=782619110) (hi:=782624312) (u:=1530) (v:=5202) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644216320=782629522 :=
  positive_midpoint (a:=17644093440) (b:=17644216320) (c:=17644462080) (lo:=782624312) (mid:=782629522) (hi:=782639893) (u:=5210) (v:=10371) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644183860=782628153 :=
  positive_midpoint (a:=17644093440) (b:=17644183860) (c:=17644216320) (lo:=782624312) (mid:=782628153) (hi:=782629522) (u:=3841) (v:=1369) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644339200=782634723 :=
  positive_midpoint (a:=17644216320) (b:=17644339200) (c:=17644462080) (lo:=782629522) (mid:=782634723) (hi:=782639893) (u:=5201) (v:=5170) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644868784=782657113 :=
  positive_midpoint (a:=17644462080) (b:=17644868784) (c:=17645304673) (lo:=782639893) (mid:=782657113) (hi:=782675660) (u:=17220) (v:=18547) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644707840=782650220 :=
  positive_midpoint (a:=17644462080) (b:=17644707840) (c:=17644868784) (lo:=782639893) (mid:=782650220) (hi:=782657113) (u:=10327) (v:=6893) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644584960=782645012 :=
  positive_midpoint (a:=17644462080) (b:=17644584960) (c:=17644707840) (lo:=782639893) (mid:=782645012) (hi:=782650220) (u:=5119) (v:=5208) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644830720=782655540 :=
  positive_midpoint (a:=17644707840) (b:=17644830720) (c:=17644868784) (lo:=782650220) (mid:=782655540) (hi:=782657113) (u:=5320) (v:=1573) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645076480=782665951 :=
  positive_midpoint (a:=17644868784) (b:=17645076480) (c:=17645304673) (lo:=782657113) (mid:=782665951) (hi:=782675660) (u:=8838) (v:=9709) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17644953600=782660707 :=
  positive_midpoint (a:=17644868784) (b:=17644953600) (c:=17645076480) (lo:=782657113) (mid:=782660707) (hi:=782665951) (u:=3594) (v:=5244) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645199360=782671177 :=
  positive_midpoint (a:=17645076480) (b:=17645199360) (c:=17645304673) (lo:=782665951) (mid:=782671177) (hi:=782675660) (u:=5226) (v:=4483) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645813760=782697355 :=
  positive_midpoint (a:=17645304673) (b:=17645813760) (c:=17646551040) (lo:=782675660) (mid:=782697355) (hi:=782728574) (u:=21695) (v:=31219) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645491489=782683667 :=
  positive_midpoint (a:=17645304673) (b:=17645491489) (c:=17645813760) (lo:=782675660) (mid:=782683667) (hi:=782697355) (u:=8007) (v:=13688) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645429217=782681016 :=
  positive_midpoint (a:=17645304673) (b:=17645429217) (c:=17645491489) (lo:=782675660) (mid:=782681016) (hi:=782683667) (u:=5356) (v:=2651) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645322240=782676400 :=
  positive_midpoint (a:=17645304673) (b:=17645322240) (c:=17645429217) (lo:=782675660) (mid:=782676400) (hi:=782681016) (u:=740) (v:=4616) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645445120=782681692 :=
  positive_midpoint (a:=17645429217) (b:=17645445120) (c:=17645491489) (lo:=782681016) (mid:=782681692) (hi:=782683667) (u:=676) (v:=1975) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645690880=782692131 :=
  positive_midpoint (a:=17645491489) (b:=17645690880) (c:=17645813760) (lo:=782683667) (mid:=782692131) (hi:=782697355) (u:=8464) (v:=5224) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645568000=782686954 :=
  positive_midpoint (a:=17645491489) (b:=17645568000) (c:=17645690880) (lo:=782683667) (mid:=782686954) (hi:=782692131) (u:=3287) (v:=5177) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645802858=782696901 :=
  positive_midpoint (a:=17645690880) (b:=17645802858) (c:=17645813760) (lo:=782692131) (mid:=782696901) (hi:=782697355) (u:=4770) (v:=454) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646182400=782712996 :=
  positive_midpoint (a:=17645813760) (b:=17646182400) (c:=17646551040) (lo:=782697355) (mid:=782712996) (hi:=782728574) (u:=15641) (v:=15578) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645989685=782704802 :=
  positive_midpoint (a:=17645813760) (b:=17645989685) (c:=17646182400) (lo:=782697355) (mid:=782704802) (hi:=782712996) (u:=7447) (v:=8194) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17645936640=782702550 :=
  positive_midpoint (a:=17645813760) (b:=17645936640) (c:=17645989685) (lo:=782697355) (mid:=782702550) (hi:=782704802) (u:=5195) (v:=2252) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646059520=782707744 :=
  positive_midpoint (a:=17645989685) (b:=17646059520) (c:=17646182400) (lo:=782704802) (mid:=782707744) (hi:=782712996) (u:=2942) (v:=5252) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646305280=782718247 :=
  positive_midpoint (a:=17646182400) (b:=17646305280) (c:=17646551040) (lo:=782712996) (mid:=782718247) (hi:=782728574) (u:=5251) (v:=10327) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646238793=782715414 :=
  positive_midpoint (a:=17646182400) (b:=17646238793) (c:=17646305280) (lo:=782712996) (mid:=782715414) (hi:=782718247) (u:=2418) (v:=2833) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646428160=782723443 :=
  positive_midpoint (a:=17646305280) (b:=17646428160) (c:=17646551040) (lo:=782718247) (mid:=782723443) (hi:=782728574) (u:=5196) (v:=5131) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647920458=782786563 :=
  positive_midpoint (a:=17646551040) (b:=17647920458) (c:=17649623040) (lo:=782728574) (mid:=782786563) (hi:=782858790) (u:=57989) (v:=72227) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647288320=782759765 :=
  positive_midpoint (a:=17646551040) (b:=17647288320) (c:=17647920458) (lo:=782728574) (mid:=782759765) (hi:=782786563) (u:=31191) (v:=26798) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646796800=782738930 :=
  positive_midpoint (a:=17646551040) (b:=17646796800) (c:=17647288320) (lo:=782728574) (mid:=782738930) (hi:=782759765) (u:=10356) (v:=20835) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646673920=782733744 :=
  positive_midpoint (a:=17646551040) (b:=17646673920) (c:=17646796800) (lo:=782728574) (mid:=782733744) (hi:=782738930) (u:=5170) (v:=5186) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646612469=782731147 :=
  positive_midpoint (a:=17646551040) (b:=17646612469) (c:=17646673920) (lo:=782728574) (mid:=782731147) (hi:=782733744) (u:=2573) (v:=2597) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646737031=782736383 :=
  positive_midpoint (a:=17646673920) (b:=17646737031) (c:=17646796800) (lo:=782733744) (mid:=782736383) (hi:=782738930) (u:=2639) (v:=2547) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647042560=782749342 :=
  positive_midpoint (a:=17646796800) (b:=17647042560) (c:=17647288320) (lo:=782738930) (mid:=782749342) (hi:=782759765) (u:=10412) (v:=10423) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17646919680=782744108 :=
  positive_midpoint (a:=17646796800) (b:=17646919680) (c:=17647042560) (lo:=782738930) (mid:=782744108) (hi:=782749342) (u:=5178) (v:=5234) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647165440=782754459 :=
  positive_midpoint (a:=17647042560) (b:=17647165440) (c:=17647288320) (lo:=782749342) (mid:=782754459) (hi:=782759765) (u:=5117) (v:=5306) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647534080=782770194 :=
  positive_midpoint (a:=17647288320) (b:=17647534080) (c:=17647920458) (lo:=782759765) (mid:=782770194) (hi:=782786563) (u:=10429) (v:=16369) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647411200=782764973 :=
  positive_midpoint (a:=17647288320) (b:=17647411200) (c:=17647534080) (lo:=782759765) (mid:=782764973) (hi:=782770194) (u:=5208) (v:=5221) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647297582=782760165 :=
  positive_midpoint (a:=17647288320) (b:=17647297582) (c:=17647411200) (lo:=782759765) (mid:=782760165) (hi:=782764973) (u:=400) (v:=4808) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647484440=782768061 :=
  positive_midpoint (a:=17647411200) (b:=17647484440) (c:=17647534080) (lo:=782764973) (mid:=782768061) (hi:=782770194) (u:=3088) (v:=2133) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647779840=782780584 :=
  positive_midpoint (a:=17647534080) (b:=17647779840) (c:=17647920458) (lo:=782770194) (mid:=782780584) (hi:=782786563) (u:=10390) (v:=5979) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647656960=782775382 :=
  positive_midpoint (a:=17647534080) (b:=17647656960) (c:=17647779840) (lo:=782770194) (mid:=782775382) (hi:=782780584) (u:=5188) (v:=5202) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17647902720=782785812 :=
  positive_midpoint (a:=17647779840) (b:=17647902720) (c:=17647920458) (lo:=782780584) (mid:=782785812) (hi:=782786563) (u:=5228) (v:=751) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648640000=782817103 :=
  positive_midpoint (a:=17647920458) (b:=17648640000) (c:=17649623040) (lo:=782786563) (mid:=782817103) (hi:=782858790) (u:=30540) (v:=41687) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648271360=782801545 :=
  positive_midpoint (a:=17647920458) (b:=17648271360) (c:=17648640000) (lo:=782786563) (mid:=782801545) (hi:=782817103) (u:=14982) (v:=15558) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648107329=782794541 :=
  positive_midpoint (a:=17647920458) (b:=17648107329) (c:=17648271360) (lo:=782786563) (mid:=782794541) (hi:=782801545) (u:=7978) (v:=7004) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648025600=782791044 :=
  positive_midpoint (a:=17647920458) (b:=17648025600) (c:=17648107329) (lo:=782786563) (mid:=782791044) (hi:=782794541) (u:=4481) (v:=3497) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648148480=782796319 :=
  positive_midpoint (a:=17648107329) (b:=17648148480) (c:=17648271360) (lo:=782794541) (mid:=782796319) (hi:=782801545) (u:=1778) (v:=5226) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648517120=782811901 :=
  positive_midpoint (a:=17648271360) (b:=17648517120) (c:=17648640000) (lo:=782801545) (mid:=782811901) (hi:=782817103) (u:=10356) (v:=5202) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648394240=782806711 :=
  positive_midpoint (a:=17648271360) (b:=17648394240) (c:=17648517120) (lo:=782801545) (mid:=782806711) (hi:=782811901) (u:=5166) (v:=5190) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648605672=782815594 :=
  positive_midpoint (a:=17648517120) (b:=17648605672) (c:=17648640000) (lo:=782811901) (mid:=782815594) (hi:=782817103) (u:=3693) (v:=1509) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649131520=782837906 :=
  positive_midpoint (a:=17648640000) (b:=17649131520) (c:=17649623040) (lo:=782817103) (mid:=782837906) (hi:=782858790) (u:=20803) (v:=20884) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648885760=782827492 :=
  positive_midpoint (a:=17648640000) (b:=17648885760) (c:=17649131520) (lo:=782817103) (mid:=782827492) (hi:=782837906) (u:=10389) (v:=10414) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17648762880=782822242 :=
  positive_midpoint (a:=17648640000) (b:=17648762880) (c:=17648885760) (lo:=782817103) (mid:=782822242) (hi:=782827492) (u:=5139) (v:=5250) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649008640=782832721 :=
  positive_midpoint (a:=17648885760) (b:=17649008640) (c:=17649131520) (lo:=782827492) (mid:=782832721) (hi:=782837906) (u:=5229) (v:=5185) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649377280=782848360 :=
  positive_midpoint (a:=17649131520) (b:=17649377280) (c:=17649623040) (lo:=782837906) (mid:=782848360) (hi:=782858790) (u:=10454) (v:=10430) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649254400=782843164 :=
  positive_midpoint (a:=17649131520) (b:=17649254400) (c:=17649377280) (lo:=782837906) (mid:=782843164) (hi:=782848360) (u:=5258) (v:=5196) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649500160=782853573 :=
  positive_midpoint (a:=17649377280) (b:=17649500160) (c:=17649623040) (lo:=782848360) (mid:=782853573) (hi:=782858790) (u:=5213) (v:=5217) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank566767FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17643934809:ℕ).primeCounting=782617580 := c2 h0 h1
theorem rank566759FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17644183859:ℕ).primeCounting=782628153 := c5 h0 h1
theorem rank566737FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17644868783:ℕ).primeCounting=782657113 := c12 h0 h1
theorem rank566723FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17645304672:ℕ).primeCounting=782675660 := c16 h0 h1
theorem rank566719FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17645429216:ℕ).primeCounting=782681016 := c18 h0 h1
theorem rank566717FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17645491488:ℕ).primeCounting=782683667 := c20 h0 h1
theorem rank566707FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17645802857:ℕ).primeCounting=782696901 := c23 h0 h1
theorem rank566701FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17645989684:ℕ).primeCounting=782704802 := c26 h0 h1
theorem rank566693FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17646238792:ℕ).primeCounting=782715414 := c29 h0 h1
theorem rank566681FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17646612468:ℕ).primeCounting=782731147 := c33 h0 h1
theorem rank566677FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17646737030:ℕ).primeCounting=782736383 := c35 h0 h1
theorem rank566659FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17647297581:ℕ).primeCounting=782760165 := c41 h0 h1
theorem rank566653FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17647484439:ℕ).primeCounting=782768061 := c43 h0 h1
theorem rank566639FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17647920457:ℕ).primeCounting=782786563 := c48 h0 h1
theorem rank566633FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17648107328:ℕ).primeCounting=782794541 := c50 h0 h1
theorem rank566617FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17648605671:ℕ).primeCounting=782815594 := c55 h0 h1
end ConfirmedCensus17643724800To18147041280
