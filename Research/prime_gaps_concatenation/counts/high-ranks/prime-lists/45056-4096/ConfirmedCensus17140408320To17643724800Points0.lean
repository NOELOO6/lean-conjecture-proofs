module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c32 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143357440=761389300 :=
  positive_midpoint (a:=17140408320) (b:=17143357440) (c:=17146306560) (lo:=761264306) (mid:=761389300) (hi:=761514400) (u:=124994) (v:=125100) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141867813=761326210 :=
  positive_midpoint (a:=17140408320) (b:=17141867813) (c:=17143357440) (lo:=761264306) (mid:=761326210) (hi:=761389300) (u:=61904) (v:=63090) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141022720=761290453 :=
  positive_midpoint (a:=17140408320) (b:=17141022720) (c:=17141867813) (lo:=761264306) (mid:=761290453) (hi:=761326210) (u:=26147) (v:=35757) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140776960=761280075 :=
  positive_midpoint (a:=17140408320) (b:=17140776960) (c:=17141022720) (lo:=761264306) (mid:=761280075) (hi:=761290453) (u:=15769) (v:=10378) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140633758=761273976 :=
  positive_midpoint (a:=17140408320) (b:=17140633758) (c:=17140776960) (lo:=761264306) (mid:=761273976) (hi:=761280075) (u:=9670) (v:=6099) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140531200=761269643 :=
  positive_midpoint (a:=17140408320) (b:=17140531200) (c:=17140633758) (lo:=761264306) (mid:=761269643) (hi:=761273976) (u:=5337) (v:=4333) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140654080=761274851 :=
  positive_midpoint (a:=17140633758) (b:=17140654080) (c:=17140776960) (lo:=761273976) (mid:=761274851) (hi:=761280075) (u:=875) (v:=5224) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140899840=761285276 :=
  positive_midpoint (a:=17140776960) (b:=17140899840) (c:=17141022720) (lo:=761280075) (mid:=761285276) (hi:=761290453) (u:=5201) (v:=5177) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140810041=761281462 :=
  positive_midpoint (a:=17140776960) (b:=17140810041) (c:=17140899840) (lo:=761280075) (mid:=761281462) (hi:=761285276) (u:=1387) (v:=3814) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140986327=761288888 :=
  positive_midpoint (a:=17140899840) (b:=17140986327) (c:=17141022720) (lo:=761285276) (mid:=761288888) (hi:=761290453) (u:=3612) (v:=1565) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141391360=761306137 :=
  positive_midpoint (a:=17141022720) (b:=17141391360) (c:=17141867813) (lo:=761290453) (mid:=761306137) (hi:=761326210) (u:=15684) (v:=20073) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141162617=761296333 :=
  positive_midpoint (a:=17141022720) (b:=17141162617) (c:=17141391360) (lo:=761290453) (mid:=761296333) (hi:=761306137) (u:=5880) (v:=9804) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141145600=761295642 :=
  positive_midpoint (a:=17141022720) (b:=17141145600) (c:=17141162617) (lo:=761290453) (mid:=761295642) (hi:=761296333) (u:=5189) (v:=691) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141268480=761300869 :=
  positive_midpoint (a:=17141162617) (b:=17141268480) (c:=17141391360) (lo:=761296333) (mid:=761300869) (hi:=761306137) (u:=4536) (v:=5268) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141637120=761316596 :=
  positive_midpoint (a:=17141391360) (b:=17141637120) (c:=17141867813) (lo:=761306137) (mid:=761316596) (hi:=761326210) (u:=10459) (v:=9614) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141514240=761311389 :=
  positive_midpoint (a:=17141391360) (b:=17141514240) (c:=17141637120) (lo:=761306137) (mid:=761311389) (hi:=761316596) (u:=5252) (v:=5207) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141760000=761321749 :=
  positive_midpoint (a:=17141637120) (b:=17141760000) (c:=17141867813) (lo:=761316596) (mid:=761321749) (hi:=761326210) (u:=5153) (v:=4461) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142620160=761358345 :=
  positive_midpoint (a:=17141867813) (b:=17142620160) (c:=17143357440) (lo:=761326210) (mid:=761358345) (hi:=761389300) (u:=32135) (v:=30955) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142251520=761342586 :=
  positive_midpoint (a:=17141867813) (b:=17142251520) (c:=17142620160) (lo:=761326210) (mid:=761342586) (hi:=761358345) (u:=16376) (v:=15759) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142005760=761332105 :=
  positive_midpoint (a:=17141867813) (b:=17142005760) (c:=17142251520) (lo:=761326210) (mid:=761332105) (hi:=761342586) (u:=5895) (v:=10481) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17141882880=761326833 :=
  positive_midpoint (a:=17141867813) (b:=17141882880) (c:=17142005760) (lo:=761326210) (mid:=761326833) (hi:=761332105) (u:=623) (v:=5272) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142128640=761337370 :=
  positive_midpoint (a:=17142005760) (b:=17142128640) (c:=17142251520) (lo:=761332105) (mid:=761337370) (hi:=761342586) (u:=5265) (v:=5216) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142374400=761347848 :=
  positive_midpoint (a:=17142251520) (b:=17142374400) (c:=17142620160) (lo:=761342586) (mid:=761347848) (hi:=761358345) (u:=5262) (v:=10497) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142337975=761346319 :=
  positive_midpoint (a:=17142251520) (b:=17142337975) (c:=17142374400) (lo:=761342586) (mid:=761346319) (hi:=761347848) (u:=3733) (v:=1529) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142497280=761353112 :=
  positive_midpoint (a:=17142374400) (b:=17142497280) (c:=17142620160) (lo:=761347848) (mid:=761353112) (hi:=761358345) (u:=5264) (v:=5233) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142865920=761368597 :=
  positive_midpoint (a:=17142620160) (b:=17142865920) (c:=17143357440) (lo:=761358345) (mid:=761368597) (hi:=761389300) (u:=10252) (v:=20703) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142743040=761363460 :=
  positive_midpoint (a:=17142620160) (b:=17142743040) (c:=17142865920) (lo:=761358345) (mid:=761363460) (hi:=761368597) (u:=5115) (v:=5137) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142690614=761361287 :=
  positive_midpoint (a:=17142620160) (b:=17142690614) (c:=17142743040) (lo:=761358345) (mid:=761361287) (hi:=761363460) (u:=2942) (v:=2173) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142749389=761363704 :=
  positive_midpoint (a:=17142743040) (b:=17142749389) (c:=17142865920) (lo:=761363460) (mid:=761363704) (hi:=761368597) (u:=244) (v:=4893) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143111680=761378939 :=
  positive_midpoint (a:=17142865920) (b:=17143111680) (c:=17143357440) (lo:=761368597) (mid:=761378939) (hi:=761389300) (u:=10342) (v:=10361) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17142988800=761373761 :=
  positive_midpoint (a:=17142865920) (b:=17142988800) (c:=17143111680) (lo:=761368597) (mid:=761373761) (hi:=761378939) (u:=5164) (v:=5178) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143234560=761384136 :=
  positive_midpoint (a:=17143111680) (b:=17143234560) (c:=17143357440) (lo:=761378939) (mid:=761384136) (hi:=761389300) (u:=5197) (v:=5164) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144806753=761451064 :=
  positive_midpoint (a:=17143357440) (b:=17144806753) (c:=17146306560) (lo:=761389300) (mid:=761451064) (hi:=761514400) (u:=61764) (v:=63336) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144101315=761420853 :=
  positive_midpoint (a:=17143357440) (b:=17144101315) (c:=17144806753) (lo:=761389300) (mid:=761420853) (hi:=761451064) (u:=31553) (v:=30211) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143807400=761408437 :=
  positive_midpoint (a:=17143357440) (b:=17143807400) (c:=17144101315) (lo:=761389300) (mid:=761408437) (hi:=761420853) (u:=19137) (v:=12416) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143603200=761399693 :=
  positive_midpoint (a:=17143357440) (b:=17143603200) (c:=17143807400) (lo:=761389300) (mid:=761399693) (hi:=761408437) (u:=10393) (v:=8744) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143480320=761394540 :=
  positive_midpoint (a:=17143357440) (b:=17143480320) (c:=17143603200) (lo:=761389300) (mid:=761394540) (hi:=761399693) (u:=5240) (v:=5153) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143726080=761405000 :=
  positive_midpoint (a:=17143603200) (b:=17143726080) (c:=17143807400) (lo:=761399693) (mid:=761405000) (hi:=761408437) (u:=5307) (v:=3437) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143971840=761415386 :=
  positive_midpoint (a:=17143807400) (b:=17143971840) (c:=17144101315) (lo:=761408437) (mid:=761415386) (hi:=761420853) (u:=6949) (v:=5467) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17143848960=761410244 :=
  positive_midpoint (a:=17143807400) (b:=17143848960) (c:=17143971840) (lo:=761408437) (mid:=761410244) (hi:=761415386) (u:=1807) (v:=5142) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144094720=761420581 :=
  positive_midpoint (a:=17143971840) (b:=17144094720) (c:=17144101315) (lo:=761415386) (mid:=761420581) (hi:=761420853) (u:=5195) (v:=272) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144463360=761436399 :=
  positive_midpoint (a:=17144101315) (b:=17144463360) (c:=17144806753) (lo:=761420853) (mid:=761436399) (hi:=761451064) (u:=15546) (v:=14665) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144340480=761431019 :=
  positive_midpoint (a:=17144101315) (b:=17144340480) (c:=17144463360) (lo:=761420853) (mid:=761431019) (hi:=761436399) (u:=10166) (v:=5380) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144217600=761425821 :=
  positive_midpoint (a:=17144101315) (b:=17144217600) (c:=17144340480) (lo:=761420853) (mid:=761425821) (hi:=761431019) (u:=4968) (v:=5198) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144454027=761436009 :=
  positive_midpoint (a:=17144340480) (b:=17144454027) (c:=17144463360) (lo:=761431019) (mid:=761436009) (hi:=761436399) (u:=4990) (v:=390) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144630388=761443596 :=
  positive_midpoint (a:=17144463360) (b:=17144630388) (c:=17144806753) (lo:=761436399) (mid:=761443596) (hi:=761451064) (u:=7197) (v:=7468) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144586240=761441688 :=
  positive_midpoint (a:=17144463360) (b:=17144586240) (c:=17144630388) (lo:=761436399) (mid:=761441688) (hi:=761443596) (u:=5289) (v:=1908) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144709120=761446933 :=
  positive_midpoint (a:=17144630388) (b:=17144709120) (c:=17144806753) (lo:=761443596) (mid:=761446933) (hi:=761451064) (u:=3337) (v:=4131) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145569280=761483340 :=
  positive_midpoint (a:=17144806753) (b:=17145569280) (c:=17146306560) (lo:=761451064) (mid:=761483340) (hi:=761514400) (u:=32276) (v:=31060) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145200640=761467716 :=
  positive_midpoint (a:=17144806753) (b:=17145200640) (c:=17145569280) (lo:=761451064) (mid:=761467716) (hi:=761483340) (u:=16652) (v:=15624) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144954880=761457348 :=
  positive_midpoint (a:=17144806753) (b:=17144954880) (c:=17145200640) (lo:=761451064) (mid:=761457348) (hi:=761467716) (u:=6284) (v:=10368) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17144832000=761452115 :=
  positive_midpoint (a:=17144806753) (b:=17144832000) (c:=17144954880) (lo:=761451064) (mid:=761452115) (hi:=761457348) (u:=1051) (v:=5233) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145077760=761462560 :=
  positive_midpoint (a:=17144954880) (b:=17145077760) (c:=17145200640) (lo:=761457348) (mid:=761462560) (hi:=761467716) (u:=5212) (v:=5156) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145335869=761473407 :=
  positive_midpoint (a:=17145200640) (b:=17145335869) (c:=17145569280) (lo:=761467716) (mid:=761473407) (hi:=761483340) (u:=5691) (v:=9933) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145323520=761472876 :=
  positive_midpoint (a:=17145200640) (b:=17145323520) (c:=17145335869) (lo:=761467716) (mid:=761472876) (hi:=761473407) (u:=5160) (v:=531) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145446400=761478141 :=
  positive_midpoint (a:=17145335869) (b:=17145446400) (c:=17145569280) (lo:=761473407) (mid:=761478141) (hi:=761483340) (u:=4734) (v:=5199) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145923814=761498166 :=
  positive_midpoint (a:=17145569280) (b:=17145923814) (c:=17146306560) (lo:=761483340) (mid:=761498166) (hi:=761514400) (u:=14826) (v:=16234) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145692160=761488485 :=
  positive_midpoint (a:=17145569280) (b:=17145692160) (c:=17145923814) (lo:=761483340) (mid:=761488485) (hi:=761498166) (u:=5145) (v:=9681) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145688631=761488333 :=
  positive_midpoint (a:=17145569280) (b:=17145688631) (c:=17145692160) (lo:=761483340) (mid:=761488333) (hi:=761488485) (u:=4993) (v:=152) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145815040=761493647 :=
  positive_midpoint (a:=17145692160) (b:=17145815040) (c:=17145923814) (lo:=761488485) (mid:=761493647) (hi:=761498166) (u:=5162) (v:=4519) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146060800=761504019 :=
  positive_midpoint (a:=17145923814) (b:=17146060800) (c:=17146306560) (lo:=761498166) (mid:=761504019) (hi:=761514400) (u:=5853) (v:=10381) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17145937920=761498794 :=
  positive_midpoint (a:=17145923814) (b:=17145937920) (c:=17146060800) (lo:=761498166) (mid:=761498794) (hi:=761504019) (u:=628) (v:=5225) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146183680=761509234 :=
  positive_midpoint (a:=17146060800) (b:=17146183680) (c:=17146306560) (lo:=761504019) (mid:=761509234) (hi:=761514400) (u:=5215) (v:=5166) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank583409FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17140633757:ℕ).primeCounting=761273976 := c2 h0 h1
theorem rank583403FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17140810040:ℕ).primeCounting=761281462 := c5 h0 h1
theorem rank583397FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17140986326:ℕ).primeCounting=761288888 := c7 h0 h1
theorem rank583391FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17141162616:ℕ).primeCounting=761296333 := c10 h0 h1
theorem rank583367FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17141867812:ℕ).primeCounting=761326210 := c16 h0 h1
theorem rank583351FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17142337974:ℕ).primeCounting=761346319 := c21 h0 h1
theorem rank583339FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17142690613:ℕ).primeCounting=761361287 := c25 h0 h1
theorem rank583337FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17142749388:ℕ).primeCounting=761363704 := c27 h0 h1
theorem rank583301FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17143807399:ℕ).primeCounting=761408437 := c36 h0 h1
theorem rank583291FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17144101314:ℕ).primeCounting=761420853 := c40 h0 h1
theorem rank583279FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17144454026:ℕ).primeCounting=761436009 := c43 h0 h1
theorem rank583273FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17144630387:ℕ).primeCounting=761443596 := c46 h0 h1
theorem rank583267FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17144806752:ℕ).primeCounting=761451064 := c48 h0 h1
theorem rank583249FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17145335868:ℕ).primeCounting=761473407 := c54 h0 h1
theorem rank583237FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17145688630:ℕ).primeCounting=761488333 := c57 h0 h1
theorem rank583229FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17145923813:ℕ).primeCounting=761498166 := c60 h0 h1
end ConfirmedCensus17140408320To17643724800
