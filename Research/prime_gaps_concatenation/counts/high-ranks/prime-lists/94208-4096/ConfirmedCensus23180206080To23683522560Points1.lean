module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c96 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190072794=1016274460 :=
  positive_midpoint (a:=23186841600) (b:=23190072794) (c:=23193477120) (lo:=1016138738) (mid:=1016274460) (hi:=1016417250) (u:=135722) (v:=142790) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188352028=1016202274 :=
  positive_midpoint (a:=23186841600) (b:=23188352028) (c:=23190072794) (lo:=1016138738) (mid:=1016202274) (hi:=1016274460) (u:=63536) (v:=72186) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187578880=1016169797 :=
  positive_midpoint (a:=23186841600) (b:=23187578880) (c:=23188352028) (lo:=1016138738) (mid:=1016169797) (hi:=1016202274) (u:=31059) (v:=32477) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187333120=1016159535 :=
  positive_midpoint (a:=23186841600) (b:=23187333120) (c:=23187578880) (lo:=1016138738) (mid:=1016159535) (hi:=1016169797) (u:=20797) (v:=10262) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187087360=1016149076 :=
  positive_midpoint (a:=23186841600) (b:=23187087360) (c:=23187333120) (lo:=1016138738) (mid:=1016149076) (hi:=1016159535) (u:=10338) (v:=10459) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186964480=1016143913 :=
  positive_midpoint (a:=23186841600) (b:=23186964480) (c:=23187087360) (lo:=1016138738) (mid:=1016143913) (hi:=1016149076) (u:=5175) (v:=5163) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187210240=1016154234 :=
  positive_midpoint (a:=23187087360) (b:=23187210240) (c:=23187333120) (lo:=1016149076) (mid:=1016154234) (hi:=1016159535) (u:=5158) (v:=5301) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187456000=1016164623 :=
  positive_midpoint (a:=23187333120) (b:=23187456000) (c:=23187578880) (lo:=1016159535) (mid:=1016164623) (hi:=1016169797) (u:=5088) (v:=5174) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187384209=1016161686 :=
  positive_midpoint (a:=23187333120) (b:=23187384209) (c:=23187456000) (lo:=1016159535) (mid:=1016161686) (hi:=1016164623) (u:=2151) (v:=2937) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187491740=1016166147 :=
  positive_midpoint (a:=23187456000) (b:=23187491740) (c:=23187578880) (lo:=1016164623) (mid:=1016166147) (hi:=1016169797) (u:=1524) (v:=3650) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188029412=1016188688 :=
  positive_midpoint (a:=23187578880) (b:=23188029412) (c:=23188352028) (lo:=1016169797) (mid:=1016188688) (hi:=1016202274) (u:=18891) (v:=13586) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187824640=1016180089 :=
  positive_midpoint (a:=23187578880) (b:=23187824640) (c:=23188029412) (lo:=1016169797) (mid:=1016180089) (hi:=1016188688) (u:=10292) (v:=8599) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187701760=1016174953 :=
  positive_midpoint (a:=23187578880) (b:=23187701760) (c:=23187824640) (lo:=1016169797) (mid:=1016174953) (hi:=1016180089) (u:=5156) (v:=5136) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23187947520=1016185249 :=
  positive_midpoint (a:=23187824640) (b:=23187947520) (c:=23188029412) (lo:=1016180089) (mid:=1016185249) (hi:=1016188688) (u:=5160) (v:=3439) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188193280=1016195610 :=
  positive_midpoint (a:=23188029412) (b:=23188193280) (c:=23188352028) (lo:=1016188688) (mid:=1016195610) (hi:=1016202274) (u:=6922) (v:=6664) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188070400=1016190427 :=
  positive_midpoint (a:=23188029412) (b:=23188070400) (c:=23188193280) (lo:=1016188688) (mid:=1016190427) (hi:=1016195610) (u:=1739) (v:=5183) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188316160=1016200762 :=
  positive_midpoint (a:=23188193280) (b:=23188316160) (c:=23188352028) (lo:=1016195610) (mid:=1016200762) (hi:=1016202274) (u:=5152) (v:=1512) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189176320=1016236802 :=
  positive_midpoint (a:=23188352028) (b:=23189176320) (c:=23190072794) (lo:=1016202274) (mid:=1016236802) (hi:=1016274460) (u:=34528) (v:=37658) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188807680=1016221368 :=
  positive_midpoint (a:=23188352028) (b:=23188807680) (c:=23189176320) (lo:=1016202274) (mid:=1016221368) (hi:=1016236802) (u:=19094) (v:=15434) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188561920=1016211046 :=
  positive_midpoint (a:=23188352028) (b:=23188561920) (c:=23188807680) (lo:=1016202274) (mid:=1016211046) (hi:=1016221368) (u:=8772) (v:=10322) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188439040=1016205913 :=
  positive_midpoint (a:=23188352028) (b:=23188439040) (c:=23188561920) (lo:=1016202274) (mid:=1016205913) (hi:=1016211046) (u:=3639) (v:=5133) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188684800=1016216170 :=
  positive_midpoint (a:=23188561920) (b:=23188684800) (c:=23188807680) (lo:=1016211046) (mid:=1016216170) (hi:=1016221368) (u:=5124) (v:=5198) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189053440=1016231636 :=
  positive_midpoint (a:=23188807680) (b:=23189053440) (c:=23189176320) (lo:=1016221368) (mid:=1016231636) (hi:=1016236802) (u:=10268) (v:=5166) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23188930560=1016226469 :=
  positive_midpoint (a:=23188807680) (b:=23188930560) (c:=23189053440) (lo:=1016221368) (mid:=1016226469) (hi:=1016231636) (u:=5101) (v:=5167) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189104831=1016233791 :=
  positive_midpoint (a:=23189053440) (b:=23189104831) (c:=23189176320) (lo:=1016231636) (mid:=1016233791) (hi:=1016236802) (u:=2155) (v:=3011) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189667840=1016257425 :=
  positive_midpoint (a:=23189176320) (b:=23189667840) (c:=23190072794) (lo:=1016236802) (mid:=1016257425) (hi:=1016274460) (u:=20623) (v:=17035) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189422080=1016247131 :=
  positive_midpoint (a:=23189176320) (b:=23189422080) (c:=23189667840) (lo:=1016236802) (mid:=1016247131) (hi:=1016257425) (u:=10329) (v:=10294) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189299200=1016241958 :=
  positive_midpoint (a:=23189176320) (b:=23189299200) (c:=23189422080) (lo:=1016236802) (mid:=1016241958) (hi:=1016247131) (u:=5156) (v:=5173) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189544960=1016252260 :=
  positive_midpoint (a:=23189422080) (b:=23189544960) (c:=23189667840) (lo:=1016247131) (mid:=1016252260) (hi:=1016257425) (u:=5129) (v:=5165) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189913600=1016267771 :=
  positive_midpoint (a:=23189667840) (b:=23189913600) (c:=23190072794) (lo:=1016257425) (mid:=1016267771) (hi:=1016274460) (u:=10346) (v:=6689) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23189790720=1016262645 :=
  positive_midpoint (a:=23189667840) (b:=23189790720) (c:=23189913600) (lo:=1016257425) (mid:=1016262645) (hi:=1016267771) (u:=5220) (v:=5126) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190036480=1016272922 :=
  positive_midpoint (a:=23189913600) (b:=23190036480) (c:=23190072794) (lo:=1016267771) (mid:=1016272922) (hi:=1016274460) (u:=5151) (v:=1538) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191633920=1016340015 :=
  positive_midpoint (a:=23190072794) (b:=23191633920) (c:=23193477120) (lo:=1016274460) (mid:=1016340015) (hi:=1016417250) (u:=65555) (v:=77235) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190896640=1016309069 :=
  positive_midpoint (a:=23190072794) (b:=23190896640) (c:=23191633920) (lo:=1016274460) (mid:=1016309069) (hi:=1016340015) (u:=34609) (v:=30946) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190405120=1016288440 :=
  positive_midpoint (a:=23190072794) (b:=23190405120) (c:=23190896640) (lo:=1016274460) (mid:=1016288440) (hi:=1016309069) (u:=13980) (v:=20629) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190282240=1016283290 :=
  positive_midpoint (a:=23190072794) (b:=23190282240) (c:=23190405120) (lo:=1016274460) (mid:=1016283290) (hi:=1016288440) (u:=8830) (v:=5150) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190159360=1016278087 :=
  positive_midpoint (a:=23190072794) (b:=23190159360) (c:=23190282240) (lo:=1016274460) (mid:=1016278087) (hi:=1016283290) (u:=3627) (v:=5203) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190395466=1016288036 :=
  positive_midpoint (a:=23190282240) (b:=23190395466) (c:=23190405120) (lo:=1016283290) (mid:=1016288036) (hi:=1016288440) (u:=4746) (v:=404) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190650880=1016298797 :=
  positive_midpoint (a:=23190405120) (b:=23190650880) (c:=23190896640) (lo:=1016288440) (mid:=1016298797) (hi:=1016309069) (u:=10357) (v:=10272) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190528000=1016293635 :=
  positive_midpoint (a:=23190405120) (b:=23190528000) (c:=23190650880) (lo:=1016288440) (mid:=1016293635) (hi:=1016298797) (u:=5195) (v:=5162) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190773760=1016303902 :=
  positive_midpoint (a:=23190650880) (b:=23190773760) (c:=23190896640) (lo:=1016298797) (mid:=1016303902) (hi:=1016309069) (u:=5105) (v:=5167) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191265280=1016324513 :=
  positive_midpoint (a:=23190896640) (b:=23191265280) (c:=23191633920) (lo:=1016309069) (mid:=1016324513) (hi:=1016340015) (u:=15444) (v:=15502) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191019520=1016314159 :=
  positive_midpoint (a:=23190896640) (b:=23191019520) (c:=23191265280) (lo:=1016309069) (mid:=1016314159) (hi:=1016324513) (u:=5090) (v:=10354) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23190933273=1016310582 :=
  positive_midpoint (a:=23190896640) (b:=23190933273) (c:=23191019520) (lo:=1016309069) (mid:=1016310582) (hi:=1016314159) (u:=1513) (v:=3577) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191142400=1016319366 :=
  positive_midpoint (a:=23191019520) (b:=23191142400) (c:=23191265280) (lo:=1016314159) (mid:=1016319366) (hi:=1016324513) (u:=5207) (v:=5147) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191511040=1016334900 :=
  positive_midpoint (a:=23191265280) (b:=23191511040) (c:=23191633920) (lo:=1016324513) (mid:=1016334900) (hi:=1016340015) (u:=10387) (v:=5115) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191388160=1016329724 :=
  positive_midpoint (a:=23191265280) (b:=23191388160) (c:=23191511040) (lo:=1016324513) (mid:=1016329724) (hi:=1016334900) (u:=5211) (v:=5176) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191578674=1016337741 :=
  positive_midpoint (a:=23191511040) (b:=23191578674) (c:=23191633920) (lo:=1016334900) (mid:=1016337741) (hi:=1016340015) (u:=2841) (v:=2274) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192546844=1016378438 :=
  positive_midpoint (a:=23191633920) (b:=23192546844) (c:=23193477120) (lo:=1016340015) (mid:=1016378438) (hi:=1016417250) (u:=38423) (v:=38812) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192125440=1016360682 :=
  positive_midpoint (a:=23191633920) (b:=23192125440) (c:=23192546844) (lo:=1016340015) (mid:=1016360682) (hi:=1016378438) (u:=20667) (v:=17756) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191879680=1016350407 :=
  positive_midpoint (a:=23191633920) (b:=23191879680) (c:=23192125440) (lo:=1016340015) (mid:=1016350407) (hi:=1016360682) (u:=10392) (v:=10275) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23191756800=1016345199 :=
  positive_midpoint (a:=23191633920) (b:=23191756800) (c:=23191879680) (lo:=1016340015) (mid:=1016345199) (hi:=1016350407) (u:=5184) (v:=5208) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192002560=1016355501 :=
  positive_midpoint (a:=23191879680) (b:=23192002560) (c:=23192125440) (lo:=1016350407) (mid:=1016355501) (hi:=1016360682) (u:=5094) (v:=5181) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192371200=1016371079 :=
  positive_midpoint (a:=23192125440) (b:=23192371200) (c:=23192546844) (lo:=1016360682) (mid:=1016371079) (hi:=1016378438) (u:=10397) (v:=7359) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192248320=1016365892 :=
  positive_midpoint (a:=23192125440) (b:=23192248320) (c:=23192371200) (lo:=1016360682) (mid:=1016365892) (hi:=1016371079) (u:=5210) (v:=5187) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192494080=1016376229 :=
  positive_midpoint (a:=23192371200) (b:=23192494080) (c:=23192546844) (lo:=1016371079) (mid:=1016376229) (hi:=1016378438) (u:=5150) (v:=2209) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192985600=1016396728 :=
  positive_midpoint (a:=23192546844) (b:=23192985600) (c:=23193477120) (lo:=1016378438) (mid:=1016396728) (hi:=1016417250) (u:=18290) (v:=20522) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192739840=1016386420 :=
  positive_midpoint (a:=23192546844) (b:=23192739840) (c:=23192985600) (lo:=1016378438) (mid:=1016386420) (hi:=1016396728) (u:=7982) (v:=10308) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192616960=1016381335 :=
  positive_midpoint (a:=23192546844) (b:=23192616960) (c:=23192739840) (lo:=1016378438) (mid:=1016381335) (hi:=1016386420) (u:=2897) (v:=5085) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23192862720=1016391591 :=
  positive_midpoint (a:=23192739840) (b:=23192862720) (c:=23192985600) (lo:=1016386420) (mid:=1016391591) (hi:=1016396728) (u:=5171) (v:=5137) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193231360=1016406990 :=
  positive_midpoint (a:=23192985600) (b:=23193231360) (c:=23193477120) (lo:=1016396728) (mid:=1016406990) (hi:=1016417250) (u:=10262) (v:=10260) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193108480=1016401859 :=
  positive_midpoint (a:=23192985600) (b:=23193108480) (c:=23193231360) (lo:=1016396728) (mid:=1016401859) (hi:=1016406990) (u:=5131) (v:=5131) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193354240=1016412148 :=
  positive_midpoint (a:=23193231360) (b:=23193354240) (c:=23193477120) (lo:=1016406990) (mid:=1016412148) (hi:=1016417250) (u:=5158) (v:=5102) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank431269FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23187384208:ℕ).primeCounting=1016161686 := c69 h0 h1
theorem rank431267FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23187491739:ℕ).primeCounting=1016166147 := c71 h0 h1
theorem rank431257FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23188029411:ℕ).primeCounting=1016188688 := c76 h0 h1
theorem rank431251FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23188352027:ℕ).primeCounting=1016202274 := c80 h0 h1
theorem rank431237FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23189104830:ℕ).primeCounting=1016233791 := c87 h0 h1
theorem rank431219FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23190072793:ℕ).primeCounting=1016274460 := c96 h0 h1
theorem rank431213FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23190395465:ℕ).primeCounting=1016288036 := c99 h0 h1
theorem rank431203FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23190933272:ℕ).primeCounting=1016310582 := c105 h0 h1
theorem rank431191FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23191578673:ℕ).primeCounting=1016337741 := c111 h0 h1
theorem rank431173FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23192546843:ℕ).primeCounting=1016378438 := c120 h0 h1
end ConfirmedCensus23180206080To23683522560
