module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c32 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633036358=697174701 :=
  positive_midpoint (a:=15630458880) (b:=15633036358) (c:=15635742720) (lo:=697065115) (mid:=697174701) (hi:=697289875) (u:=109586) (v:=115174) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631933440=697127674 :=
  positive_midpoint (a:=15630458880) (b:=15631933440) (c:=15633036358) (lo:=697065115) (mid:=697127674) (hi:=697174701) (u:=62559) (v:=47027) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631319040=697101649 :=
  positive_midpoint (a:=15630458880) (b:=15631319040) (c:=15631933440) (lo:=697065115) (mid:=697101649) (hi:=697127674) (u:=36534) (v:=26025) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15630934871=697085262 :=
  positive_midpoint (a:=15630458880) (b:=15630934871) (c:=15631319040) (lo:=697065115) (mid:=697085262) (hi:=697101649) (u:=20147) (v:=16387) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15630704640=697075551 :=
  positive_midpoint (a:=15630458880) (b:=15630704640) (c:=15630934871) (lo:=697065115) (mid:=697075551) (hi:=697085262) (u:=10436) (v:=9711) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15630581760=697070361 :=
  positive_midpoint (a:=15630458880) (b:=15630581760) (c:=15630704640) (lo:=697065115) (mid:=697070361) (hi:=697075551) (u:=5246) (v:=5190) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15630827520=697080694 :=
  positive_midpoint (a:=15630704640) (b:=15630827520) (c:=15630934871) (lo:=697075551) (mid:=697080694) (hi:=697085262) (u:=5143) (v:=4568) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631073280=697091162 :=
  positive_midpoint (a:=15630934871) (b:=15631073280) (c:=15631319040) (lo:=697085262) (mid:=697091162) (hi:=697101649) (u:=5900) (v:=10487) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15630950400=697085937 :=
  positive_midpoint (a:=15630934871) (b:=15630950400) (c:=15631073280) (lo:=697085262) (mid:=697085937) (hi:=697091162) (u:=675) (v:=5225) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631196160=697096349 :=
  positive_midpoint (a:=15631073280) (b:=15631196160) (c:=15631319040) (lo:=697091162) (mid:=697096349) (hi:=697101649) (u:=5187) (v:=5300) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631570145=697112282 :=
  positive_midpoint (a:=15631319040) (b:=15631570145) (c:=15631933440) (lo:=697101649) (mid:=697112282) (hi:=697127674) (u:=10633) (v:=15392) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631441920=697106885 :=
  positive_midpoint (a:=15631319040) (b:=15631441920) (c:=15631570145) (lo:=697101649) (mid:=697106885) (hi:=697112282) (u:=5236) (v:=5397) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631374670=697104023 :=
  positive_midpoint (a:=15631319040) (b:=15631374670) (c:=15631441920) (lo:=697101649) (mid:=697104023) (hi:=697106885) (u:=2374) (v:=2862) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631564800=697112056 :=
  positive_midpoint (a:=15631441920) (b:=15631564800) (c:=15631570145) (lo:=697106885) (mid:=697112056) (hi:=697112282) (u:=5171) (v:=226) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631810560=697122511 :=
  positive_midpoint (a:=15631570145) (b:=15631810560) (c:=15631933440) (lo:=697112282) (mid:=697122511) (hi:=697127674) (u:=10229) (v:=5163) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631687680=697117330 :=
  positive_midpoint (a:=15631570145) (b:=15631687680) (c:=15631810560) (lo:=697112282) (mid:=697117330) (hi:=697122511) (u:=5048) (v:=5181) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15631863366=697124709 :=
  positive_midpoint (a:=15631810560) (b:=15631863366) (c:=15631933440) (lo:=697122511) (mid:=697124709) (hi:=697127674) (u:=2198) (v:=2965) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632424960=697148667 :=
  positive_midpoint (a:=15631933440) (b:=15632424960) (c:=15633036358) (lo:=697127674) (mid:=697148667) (hi:=697174701) (u:=20993) (v:=26034) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632254344=697141310 :=
  positive_midpoint (a:=15631933440) (b:=15632254344) (c:=15632424960) (lo:=697127674) (mid:=697141310) (hi:=697148667) (u:=13636) (v:=7357) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632056320=697132889 :=
  positive_midpoint (a:=15631933440) (b:=15632056320) (c:=15632254344) (lo:=697127674) (mid:=697132889) (hi:=697141310) (u:=5215) (v:=8421) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632009980=697130934 :=
  positive_midpoint (a:=15631933440) (b:=15632009980) (c:=15632056320) (lo:=697127674) (mid:=697130934) (hi:=697132889) (u:=3260) (v:=1955) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632179200=697138065 :=
  positive_midpoint (a:=15632056320) (b:=15632179200) (c:=15632254344) (lo:=697132889) (mid:=697138065) (hi:=697141310) (u:=5176) (v:=3245) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632303217=697143439 :=
  positive_midpoint (a:=15632254344) (b:=15632303217) (c:=15632424960) (lo:=697141310) (mid:=697143439) (hi:=697148667) (u:=2129) (v:=5228) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632302080=697143377 :=
  positive_midpoint (a:=15632254344) (b:=15632302080) (c:=15632303217) (lo:=697141310) (mid:=697143377) (hi:=697143439) (u:=2067) (v:=62) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632400965=697147648 :=
  positive_midpoint (a:=15632303217) (b:=15632400965) (c:=15632424960) (lo:=697143439) (mid:=697147648) (hi:=697148667) (u:=4209) (v:=1019) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632793600=697164387 :=
  positive_midpoint (a:=15632424960) (b:=15632793600) (c:=15633036358) (lo:=697148667) (mid:=697164387) (hi:=697174701) (u:=15720) (v:=10314) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632596465=697155963 :=
  positive_midpoint (a:=15632424960) (b:=15632596465) (c:=15632793600) (lo:=697148667) (mid:=697155963) (hi:=697164387) (u:=7296) (v:=8424) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632547840=697153886 :=
  positive_midpoint (a:=15632424960) (b:=15632547840) (c:=15632596465) (lo:=697148667) (mid:=697153886) (hi:=697155963) (u:=5219) (v:=2077) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632670720=697159177 :=
  positive_midpoint (a:=15632596465) (b:=15632670720) (c:=15632793600) (lo:=697155963) (mid:=697159177) (hi:=697164387) (u:=3214) (v:=5210) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632889725=697168410 :=
  positive_midpoint (a:=15632793600) (b:=15632889725) (c:=15633036358) (lo:=697164387) (mid:=697168410) (hi:=697174701) (u:=4023) (v:=6291) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632840847=697166382 :=
  positive_midpoint (a:=15632793600) (b:=15632840847) (c:=15632889725) (lo:=697164387) (mid:=697166382) (hi:=697168410) (u:=1995) (v:=2028) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15632916480=697169579 :=
  positive_midpoint (a:=15632889725) (b:=15632916480) (c:=15633036358) (lo:=697168410) (mid:=697169579) (hi:=697174701) (u:=1169) (v:=5122) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634513920=697237596 :=
  positive_midpoint (a:=15633036358) (b:=15634513920) (c:=15635742720) (lo:=697174701) (mid:=697237596) (hi:=697289875) (u:=62895) (v:=52279) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633776640=697206184 :=
  positive_midpoint (a:=15633036358) (b:=15633776640) (c:=15634513920) (lo:=697174701) (mid:=697206184) (hi:=697237596) (u:=31483) (v:=31412) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633408000=697190551 :=
  positive_midpoint (a:=15633036358) (b:=15633408000) (c:=15633776640) (lo:=697174701) (mid:=697190551) (hi:=697206184) (u:=15850) (v:=15633) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633162240=697180044 :=
  positive_midpoint (a:=15633036358) (b:=15633162240) (c:=15633408000) (lo:=697174701) (mid:=697180044) (hi:=697190551) (u:=5343) (v:=10507) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633039360=697174833 :=
  positive_midpoint (a:=15633036358) (b:=15633039360) (c:=15633162240) (lo:=697174701) (mid:=697174833) (hi:=697180044) (u:=132) (v:=5211) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633285120=697185310 :=
  positive_midpoint (a:=15633162240) (b:=15633285120) (c:=15633408000) (lo:=697180044) (mid:=697185310) (hi:=697190551) (u:=5266) (v:=5241) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633622921=697199692 :=
  positive_midpoint (a:=15633408000) (b:=15633622921) (c:=15633776640) (lo:=697190551) (mid:=697199692) (hi:=697206184) (u:=9141) (v:=6492) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633530880=697195806 :=
  positive_midpoint (a:=15633408000) (b:=15633530880) (c:=15633622921) (lo:=697190551) (mid:=697195806) (hi:=697199692) (u:=5255) (v:=3886) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633653760=697200987 :=
  positive_midpoint (a:=15633622921) (b:=15633653760) (c:=15633776640) (lo:=697199692) (mid:=697200987) (hi:=697206184) (u:=1295) (v:=5197) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634022400=697216658 :=
  positive_midpoint (a:=15633776640) (b:=15634022400) (c:=15634513920) (lo:=697206184) (mid:=697216658) (hi:=697237596) (u:=10474) (v:=20938) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633899520=697211430 :=
  positive_midpoint (a:=15633776640) (b:=15633899520) (c:=15634022400) (lo:=697206184) (mid:=697211430) (hi:=697216658) (u:=5246) (v:=5228) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15633867335=697210068 :=
  positive_midpoint (a:=15633776640) (b:=15633867335) (c:=15633899520) (lo:=697206184) (mid:=697210068) (hi:=697211430) (u:=3884) (v:=1362) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634013987=697216313 :=
  positive_midpoint (a:=15633899520) (b:=15634013987) (c:=15634022400) (lo:=697211430) (mid:=697216313) (hi:=697216658) (u:=4883) (v:=345) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634268160=697227122 :=
  positive_midpoint (a:=15634022400) (b:=15634268160) (c:=15634513920) (lo:=697216658) (mid:=697227122) (hi:=697237596) (u:=10464) (v:=10474) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634145280=697221868 :=
  positive_midpoint (a:=15634022400) (b:=15634145280) (c:=15634268160) (lo:=697216658) (mid:=697221868) (hi:=697227122) (u:=5210) (v:=5254) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634391040=697232341 :=
  positive_midpoint (a:=15634268160) (b:=15634391040) (c:=15634513920) (lo:=697227122) (mid:=697232341) (hi:=697237596) (u:=5219) (v:=5255) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635128320=697263587 :=
  positive_midpoint (a:=15634513920) (b:=15635128320) (c:=15635742720) (lo:=697237596) (mid:=697263587) (hi:=697289875) (u:=25991) (v:=26288) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634796177=697249659 :=
  positive_midpoint (a:=15634513920) (b:=15634796177) (c:=15635128320) (lo:=697237596) (mid:=697249659) (hi:=697263587) (u:=12063) (v:=13928) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634747288=697247538 :=
  positive_midpoint (a:=15634513920) (b:=15634747288) (c:=15634796177) (lo:=697237596) (mid:=697247538) (hi:=697249659) (u:=9942) (v:=2121) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634636800=697242850 :=
  positive_midpoint (a:=15634513920) (b:=15634636800) (c:=15634747288) (lo:=697237596) (mid:=697242850) (hi:=697247538) (u:=5254) (v:=4688) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634759680=697248047 :=
  positive_midpoint (a:=15634747288) (b:=15634759680) (c:=15634796177) (lo:=697247538) (mid:=697248047) (hi:=697249659) (u:=509) (v:=1612) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635005440=697258428 :=
  positive_midpoint (a:=15634796177) (b:=15635005440) (c:=15635128320) (lo:=697249659) (mid:=697258428) (hi:=697263587) (u:=8769) (v:=5159) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15634882560=697253306 :=
  positive_midpoint (a:=15634796177) (b:=15634882560) (c:=15635005440) (lo:=697249659) (mid:=697253306) (hi:=697258428) (u:=3647) (v:=5122) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635040628=697259914 :=
  positive_midpoint (a:=15635005440) (b:=15635040628) (c:=15635128320) (lo:=697258428) (mid:=697259914) (hi:=697263587) (u:=1486) (v:=3673) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635480659=697278691 :=
  positive_midpoint (a:=15635128320) (b:=15635480659) (c:=15635742720) (lo:=697263587) (mid:=697278691) (hi:=697289875) (u:=15104) (v:=11184) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635333979=697272503 :=
  positive_midpoint (a:=15635128320) (b:=15635333979) (c:=15635480659) (lo:=697263587) (mid:=697272503) (hi:=697278691) (u:=8916) (v:=6188) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635251200=697268827 :=
  positive_midpoint (a:=15635128320) (b:=15635251200) (c:=15635333979) (lo:=697263587) (mid:=697268827) (hi:=697272503) (u:=5240) (v:=3676) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635374080=697274170 :=
  positive_midpoint (a:=15635333979) (b:=15635374080) (c:=15635480659) (lo:=697272503) (mid:=697274170) (hi:=697278691) (u:=1667) (v:=4521) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635619840=697284669 :=
  positive_midpoint (a:=15635480659) (b:=15635619840) (c:=15635742720) (lo:=697278691) (mid:=697284669) (hi:=697289875) (u:=5978) (v:=5206) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635496960=697279412 :=
  positive_midpoint (a:=15635480659) (b:=15635496960) (c:=15635619840) (lo:=697278691) (mid:=697279412) (hi:=697284669) (u:=721) (v:=5257) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635676236=697287030 :=
  positive_midpoint (a:=15635619840) (b:=15635676236) (c:=15635742720) (lo:=697284669) (mid:=697287030) (hi:=697289875) (u:=2361) (v:=2845) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank639757FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15630934870:ℕ).primeCounting=697085262 := c4 h0 h1
theorem rank639739FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15631374669:ℕ).primeCounting=697104023 := c9 h0 h1
theorem rank639731FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15631570144:ℕ).primeCounting=697112282 := c12 h0 h1
theorem rank639719FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15631863365:ℕ).primeCounting=697124709 := c15 h0 h1
theorem rank639713FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15632009979:ℕ).primeCounting=697130934 := c17 h0 h1
theorem rank639703FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15632254343:ℕ).primeCounting=697141310 := c20 h0 h1
theorem rank639701FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15632303216:ℕ).primeCounting=697143439 := c22 h0 h1
theorem rank639697FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15632400964:ℕ).primeCounting=697147648 := c23 h0 h1
theorem rank639689FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15632596464:ℕ).primeCounting=697155963 := c26 h0 h1
theorem rank639679FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15632840846:ℕ).primeCounting=697166382 := c29 h0 h1
theorem rank639677FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15632889724:ℕ).primeCounting=697168410 := c30 h0 h1
theorem rank639671FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15633036357:ℕ).primeCounting=697174701 := c32 h0 h1
theorem rank639647FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15633622920:ℕ).primeCounting=697199692 := c38 h0 h1
theorem rank639637FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15633867334:ℕ).primeCounting=697210068 := c41 h0 h1
theorem rank639631FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15634013986:ℕ).primeCounting=697216313 := c43 h0 h1
theorem rank639601FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15634747287:ℕ).primeCounting=697247538 := c50 h0 h1
theorem rank639599FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15634796176:ℕ).primeCounting=697249659 := c52 h0 h1
theorem rank639589FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15635040627:ℕ).primeCounting=697259914 := c55 h0 h1
theorem rank639577FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15635333978:ℕ).primeCounting=697272503 := c58 h0 h1
theorem rank639571FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15635480658:ℕ).primeCounting=697278691 := c60 h0 h1
theorem rank639563FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15635676235:ℕ).primeCounting=697287030 := c63 h0 h1
end ConfirmedCensus15630458880To16133775360
