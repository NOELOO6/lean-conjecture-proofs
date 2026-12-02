module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18147041280To18650357760Boundaries
import ConfirmedCensus18147041280To18650357760Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18147041280To18650357760
theorem c32 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149990400=804052513 :=
  positive_midpoint (a:=18147041280) (b:=18149990400) (c:=18153185280) (lo:=803927634) (mid:=804052513) (hi:=804187896) (u:=124879) (v:=135383) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148638720=803995305 :=
  positive_midpoint (a:=18147041280) (b:=18148638720) (c:=18149990400) (lo:=803927634) (mid:=803995305) (hi:=804052513) (u:=67671) (v:=57208) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147901440=803964141 :=
  positive_midpoint (a:=18147041280) (b:=18147901440) (c:=18148638720) (lo:=803927634) (mid:=803964141) (hi:=803995305) (u:=36507) (v:=31164) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147532800=803948545 :=
  positive_midpoint (a:=18147041280) (b:=18147532800) (c:=18147901440) (lo:=803927634) (mid:=803948545) (hi:=803964141) (u:=20911) (v:=15596) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147287040=803938030 :=
  positive_midpoint (a:=18147041280) (b:=18147287040) (c:=18147532800) (lo:=803927634) (mid:=803938030) (hi:=803948545) (u:=10396) (v:=10515) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147164160=803932845 :=
  positive_midpoint (a:=18147041280) (b:=18147164160) (c:=18147287040) (lo:=803927634) (mid:=803932845) (hi:=803938030) (u:=5211) (v:=5185) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147409920=803943305 :=
  positive_midpoint (a:=18147287040) (b:=18147409920) (c:=18147532800) (lo:=803938030) (mid:=803943305) (hi:=803948545) (u:=5275) (v:=5240) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147655680=803953632 :=
  positive_midpoint (a:=18147532800) (b:=18147655680) (c:=18147901440) (lo:=803948545) (mid:=803953632) (hi:=803964141) (u:=5087) (v:=10509) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147535837=803948667 :=
  positive_midpoint (a:=18147532800) (b:=18147535837) (c:=18147655680) (lo:=803948545) (mid:=803948667) (hi:=803953632) (u:=122) (v:=4965) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147778560=803958851 :=
  positive_midpoint (a:=18147655680) (b:=18147778560) (c:=18147901440) (lo:=803953632) (mid:=803958851) (hi:=803964141) (u:=5219) (v:=5290) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148260399=803979229 :=
  positive_midpoint (a:=18147901440) (b:=18148260399) (c:=18148638720) (lo:=803964141) (mid:=803979229) (hi:=803995305) (u:=15088) (v:=16076) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148024320=803969367 :=
  positive_midpoint (a:=18147901440) (b:=18148024320) (c:=18148260399) (lo:=803964141) (mid:=803969367) (hi:=803979229) (u:=5226) (v:=9862) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18147931046=803965391 :=
  positive_midpoint (a:=18147901440) (b:=18147931046) (c:=18148024320) (lo:=803964141) (mid:=803965391) (hi:=803969367) (u:=1250) (v:=3976) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148147200=803974476 :=
  positive_midpoint (a:=18148024320) (b:=18148147200) (c:=18148260399) (lo:=803969367) (mid:=803974476) (hi:=803979229) (u:=5109) (v:=4753) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148392960=803984920 :=
  positive_midpoint (a:=18148260399) (b:=18148392960) (c:=18148638720) (lo:=803979229) (mid:=803984920) (hi:=803995305) (u:=5691) (v:=10385) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148270080=803979655 :=
  positive_midpoint (a:=18148260399) (b:=18148270080) (c:=18148392960) (lo:=803979229) (mid:=803979655) (hi:=803984920) (u:=426) (v:=5265) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148515840=803990147 :=
  positive_midpoint (a:=18148392960) (b:=18148515840) (c:=18148638720) (lo:=803984920) (mid:=803990147) (hi:=803995305) (u:=5227) (v:=5158) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149253120=804021284 :=
  positive_midpoint (a:=18148638720) (b:=18149253120) (c:=18149990400) (lo:=803995305) (mid:=804021284) (hi:=804052513) (u:=25979) (v:=31229) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148919142=804007158 :=
  positive_midpoint (a:=18148638720) (b:=18148919142) (c:=18149253120) (lo:=803995305) (mid:=804007158) (hi:=804021284) (u:=11853) (v:=14126) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148761600=804000500 :=
  positive_midpoint (a:=18148638720) (b:=18148761600) (c:=18148919142) (lo:=803995305) (mid:=804000500) (hi:=804007158) (u:=5195) (v:=6658) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148721514=803998795 :=
  positive_midpoint (a:=18148638720) (b:=18148721514) (c:=18148761600) (lo:=803995305) (mid:=803998795) (hi:=804000500) (u:=3490) (v:=1705) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18148884480=804005688 :=
  positive_midpoint (a:=18148761600) (b:=18148884480) (c:=18148919142) (lo:=804000500) (mid:=804005688) (hi:=804007158) (u:=5188) (v:=1470) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149050896=804012735 :=
  positive_midpoint (a:=18148919142) (b:=18149050896) (c:=18149253120) (lo:=804007158) (mid:=804012735) (hi:=804021284) (u:=5577) (v:=8549) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149007360=804010845 :=
  positive_midpoint (a:=18148919142) (b:=18149007360) (c:=18149050896) (lo:=804007158) (mid:=804010845) (hi:=804012735) (u:=3687) (v:=1890) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149130240=804016082 :=
  positive_midpoint (a:=18149050896) (b:=18149130240) (c:=18149253120) (lo:=804012735) (mid:=804016082) (hi:=804021284) (u:=3347) (v:=5202) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149709696=804040617 :=
  positive_midpoint (a:=18149253120) (b:=18149709696) (c:=18149990400) (lo:=804021284) (mid:=804040617) (hi:=804052513) (u:=19333) (v:=11896) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149498880=804031669 :=
  positive_midpoint (a:=18149253120) (b:=18149498880) (c:=18149709696) (lo:=804021284) (mid:=804031669) (hi:=804040617) (u:=10385) (v:=8948) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149376000=804026482 :=
  positive_midpoint (a:=18149253120) (b:=18149376000) (c:=18149498880) (lo:=804021284) (mid:=804026482) (hi:=804031669) (u:=5198) (v:=5187) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149621760=804036834 :=
  positive_midpoint (a:=18149498880) (b:=18149621760) (c:=18149709696) (lo:=804031669) (mid:=804036834) (hi:=804040617) (u:=5165) (v:=3783) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149841462=804046100 :=
  positive_midpoint (a:=18149709696) (b:=18149841462) (c:=18149990400) (lo:=804040617) (mid:=804046100) (hi:=804052513) (u:=5483) (v:=6413) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149744640=804042090 :=
  positive_midpoint (a:=18149709696) (b:=18149744640) (c:=18149841462) (lo:=804040617) (mid:=804042090) (hi:=804046100) (u:=1473) (v:=4010) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18149867520=804047213 :=
  positive_midpoint (a:=18149841462) (b:=18149867520) (c:=18149990400) (lo:=804046100) (mid:=804047213) (hi:=804052513) (u:=1113) (v:=5300) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151464960=804115048 :=
  positive_midpoint (a:=18149990400) (b:=18151464960) (c:=18153185280) (lo:=804052513) (mid:=804115048) (hi:=804187896) (u:=62535) (v:=72848) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150727680=804083598 :=
  positive_midpoint (a:=18149990400) (b:=18150727680) (c:=18151464960) (lo:=804052513) (mid:=804083598) (hi:=804115048) (u:=31085) (v:=31450) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150359040=804068037 :=
  positive_midpoint (a:=18149990400) (b:=18150359040) (c:=18150727680) (lo:=804052513) (mid:=804068037) (hi:=804083598) (u:=15524) (v:=15561) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150113280=804057661 :=
  positive_midpoint (a:=18149990400) (b:=18150113280) (c:=18150359040) (lo:=804052513) (mid:=804057661) (hi:=804068037) (u:=5148) (v:=10376) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150104999=804057334 :=
  positive_midpoint (a:=18149990400) (b:=18150104999) (c:=18150113280) (lo:=804052513) (mid:=804057334) (hi:=804057661) (u:=4821) (v:=327) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150236160=804062812 :=
  positive_midpoint (a:=18150113280) (b:=18150236160) (c:=18150359040) (lo:=804057661) (mid:=804062812) (hi:=804068037) (u:=5151) (v:=5225) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150481920=804073187 :=
  positive_midpoint (a:=18150359040) (b:=18150481920) (c:=18150727680) (lo:=804068037) (mid:=804073187) (hi:=804083598) (u:=5150) (v:=10411) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150434431=804071189 :=
  positive_midpoint (a:=18150359040) (b:=18150434431) (c:=18150481920) (lo:=804068037) (mid:=804071189) (hi:=804073187) (u:=3152) (v:=1998) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150604800=804078397 :=
  positive_midpoint (a:=18150481920) (b:=18150604800) (c:=18150727680) (lo:=804073187) (mid:=804078397) (hi:=804083598) (u:=5210) (v:=5201) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150973440=804094140 :=
  positive_midpoint (a:=18150727680) (b:=18150973440) (c:=18151464960) (lo:=804083598) (mid:=804094140) (hi:=804115048) (u:=10542) (v:=20908) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150850560=804088889 :=
  positive_midpoint (a:=18150727680) (b:=18150850560) (c:=18150973440) (lo:=804083598) (mid:=804088889) (hi:=804094140) (u:=5291) (v:=5251) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150829766=804087982 :=
  positive_midpoint (a:=18150727680) (b:=18150829766) (c:=18150850560) (lo:=804083598) (mid:=804087982) (hi:=804088889) (u:=4384) (v:=907) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18150895656=804090776 :=
  positive_midpoint (a:=18150850560) (b:=18150895656) (c:=18150973440) (lo:=804088889) (mid:=804090776) (hi:=804094140) (u:=1887) (v:=3364) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151219200=804104601 :=
  positive_midpoint (a:=18150973440) (b:=18151219200) (c:=18151464960) (lo:=804094140) (mid:=804104601) (hi:=804115048) (u:=10461) (v:=10447) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151096320=804099386 :=
  positive_midpoint (a:=18150973440) (b:=18151096320) (c:=18151219200) (lo:=804094140) (mid:=804099386) (hi:=804104601) (u:=5246) (v:=5215) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151342080=804109860 :=
  positive_midpoint (a:=18151219200) (b:=18151342080) (c:=18151464960) (lo:=804104601) (mid:=804109860) (hi:=804115048) (u:=5259) (v:=5188) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152202240=804146153 :=
  positive_midpoint (a:=18151464960) (b:=18152202240) (c:=18153185280) (lo:=804115048) (mid:=804146153) (hi:=804187896) (u:=31105) (v:=41743) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151833600=804130527 :=
  positive_midpoint (a:=18151464960) (b:=18151833600) (c:=18152202240) (lo:=804115048) (mid:=804130527) (hi:=804146153) (u:=15479) (v:=15626) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151710720=804125294 :=
  positive_midpoint (a:=18151464960) (b:=18151710720) (c:=18151833600) (lo:=804115048) (mid:=804125294) (hi:=804130527) (u:=10246) (v:=5233) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151587840=804120168 :=
  positive_midpoint (a:=18151464960) (b:=18151587840) (c:=18151710720) (lo:=804115048) (mid:=804120168) (hi:=804125294) (u:=5120) (v:=5126) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151818177=804129870 :=
  positive_midpoint (a:=18151710720) (b:=18151818177) (c:=18151833600) (lo:=804125294) (mid:=804129870) (hi:=804130527) (u:=4576) (v:=657) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152015873=804138292 :=
  positive_midpoint (a:=18151833600) (b:=18152015873) (c:=18152202240) (lo:=804130527) (mid:=804138292) (hi:=804146153) (u:=7765) (v:=7861) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18151956480=804135746 :=
  positive_midpoint (a:=18151833600) (b:=18151956480) (c:=18152015873) (lo:=804130527) (mid:=804135746) (hi:=804138292) (u:=5219) (v:=2546) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152079360=804140914 :=
  positive_midpoint (a:=18152015873) (b:=18152079360) (c:=18152202240) (lo:=804138292) (mid:=804140914) (hi:=804146153) (u:=2622) (v:=5239) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152693760=804167063 :=
  positive_midpoint (a:=18152202240) (b:=18152693760) (c:=18153185280) (lo:=804146153) (mid:=804167063) (hi:=804187896) (u:=20910) (v:=20833) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152448000=804156549 :=
  positive_midpoint (a:=18152202240) (b:=18152448000) (c:=18152693760) (lo:=804146153) (mid:=804156549) (hi:=804167063) (u:=10396) (v:=10514) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152325120=804151370 :=
  positive_midpoint (a:=18152202240) (b:=18152325120) (c:=18152448000) (lo:=804146153) (mid:=804151370) (hi:=804156549) (u:=5217) (v:=5179) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152570880=804161796 :=
  positive_midpoint (a:=18152448000) (b:=18152570880) (c:=18152693760) (lo:=804156549) (mid:=804161796) (hi:=804167063) (u:=5247) (v:=5267) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152939520=804177386 :=
  positive_midpoint (a:=18152693760) (b:=18152939520) (c:=18153185280) (lo:=804167063) (mid:=804177386) (hi:=804187896) (u:=10323) (v:=10510) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18152816640=804172178 :=
  positive_midpoint (a:=18152693760) (b:=18152816640) (c:=18152939520) (lo:=804167063) (mid:=804172178) (hi:=804177386) (u:=5115) (v:=5208) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153062400=804182667 :=
  positive_midpoint (a:=18152939520) (b:=18153062400) (c:=18153185280) (lo:=804177386) (mid:=804182667) (hi:=804187896) (u:=5281) (v:=5229) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank551039FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18147535836:ℕ).primeCounting=803948667 := c5 h0 h1
theorem rank551027FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18147931045:ℕ).primeCounting=803965391 := c9 h0 h1
theorem rank551017FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18148260398:ℕ).primeCounting=803979229 := c12 h0 h1
theorem rank551003FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18148721513:ℕ).primeCounting=803998795 := c17 h0 h1
theorem rank550997FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18148919141:ℕ).primeCounting=804007158 := c20 h0 h1
theorem rank550993FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18149050895:ℕ).primeCounting=804012735 := c22 h0 h1
theorem rank550973FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18149709695:ℕ).primeCounting=804040617 := c28 h0 h1
theorem rank550969FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18149841461:ℕ).primeCounting=804046100 := c30 h0 h1
theorem rank550961FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18150104998:ℕ).primeCounting=804057334 := c33 h0 h1
theorem rank550951FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18150434430:ℕ).primeCounting=804071189 := c37 h0 h1
theorem rank550939FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18150829765:ℕ).primeCounting=804087982 := c41 h0 h1
theorem rank550937FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18150895655:ℕ).primeCounting=804090776 := c43 h0 h1
theorem rank550909FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18151818176:ℕ).primeCounting=804129870 := c51 h0 h1
theorem rank550903FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18152015872:ℕ).primeCounting=804138292 := c54 h0 h1
end ConfirmedCensus18147041280To18650357760
