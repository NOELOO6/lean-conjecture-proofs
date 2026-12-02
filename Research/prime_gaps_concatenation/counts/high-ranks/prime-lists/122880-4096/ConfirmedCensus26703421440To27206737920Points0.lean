module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Boundaries
import ConfirmedCensus26703421440To27206737920Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem c32 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706739200=1163173592 :=
  positive_midpoint (a:=26703421440) (b:=26706739200) (c:=26710425600) (lo:=1163035551) (mid:=1163173592) (hi:=1163326928) (u:=138041) (v:=153336) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705141760=1163107198 :=
  positive_midpoint (a:=26703421440) (b:=26705141760) (c:=26706739200) (lo:=1163035551) (mid:=1163107198) (hi:=1163173592) (u:=71647) (v:=66394) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704281600=1163071264 :=
  positive_midpoint (a:=26703421440) (b:=26704281600) (c:=26705141760) (lo:=1163035551) (mid:=1163071264) (hi:=1163107198) (u:=35713) (v:=35934) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26703790080=1163050902 :=
  positive_midpoint (a:=26703421440) (b:=26703790080) (c:=26704281600) (lo:=1163035551) (mid:=1163050902) (hi:=1163071264) (u:=15351) (v:=20362) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26703544320=1163040707 :=
  positive_midpoint (a:=26703421440) (b:=26703544320) (c:=26703790080) (lo:=1163035551) (mid:=1163040707) (hi:=1163050902) (u:=5156) (v:=10195) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26703481868=1163038078 :=
  positive_midpoint (a:=26703421440) (b:=26703481868) (c:=26703544320) (lo:=1163035551) (mid:=1163038078) (hi:=1163040707) (u:=2527) (v:=2629) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26703667200=1163045861 :=
  positive_midpoint (a:=26703544320) (b:=26703667200) (c:=26703790080) (lo:=1163040707) (mid:=1163045861) (hi:=1163050902) (u:=5154) (v:=5041) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704035840=1163061108 :=
  positive_midpoint (a:=26703790080) (b:=26704035840) (c:=26704281600) (lo:=1163050902) (mid:=1163061108) (hi:=1163071264) (u:=10206) (v:=10156) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26703912960=1163055981 :=
  positive_midpoint (a:=26703790080) (b:=26703912960) (c:=26704035840) (lo:=1163050902) (mid:=1163055981) (hi:=1163061108) (u:=5079) (v:=5127) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704158720=1163066173 :=
  positive_midpoint (a:=26704035840) (b:=26704158720) (c:=26704281600) (lo:=1163061108) (mid:=1163066173) (hi:=1163071264) (u:=5065) (v:=5091) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704773120=1163091804 :=
  positive_midpoint (a:=26704281600) (b:=26704773120) (c:=26705141760) (lo:=1163071264) (mid:=1163091804) (hi:=1163107198) (u:=20540) (v:=15394) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704527360=1163081515 :=
  positive_midpoint (a:=26704281600) (b:=26704527360) (c:=26704773120) (lo:=1163071264) (mid:=1163081515) (hi:=1163091804) (u:=10251) (v:=10289) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704404480=1163076435 :=
  positive_midpoint (a:=26704281600) (b:=26704404480) (c:=26704527360) (lo:=1163071264) (mid:=1163076435) (hi:=1163081515) (u:=5171) (v:=5080) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704650240=1163086668 :=
  positive_midpoint (a:=26704527360) (b:=26704650240) (c:=26704773120) (lo:=1163081515) (mid:=1163086668) (hi:=1163091804) (u:=5153) (v:=5136) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705018880=1163102113 :=
  positive_midpoint (a:=26704773120) (b:=26705018880) (c:=26705141760) (lo:=1163091804) (mid:=1163102113) (hi:=1163107198) (u:=10309) (v:=5085) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26704896000=1163096944 :=
  positive_midpoint (a:=26704773120) (b:=26704896000) (c:=26705018880) (lo:=1163091804) (mid:=1163096944) (hi:=1163102113) (u:=5140) (v:=5169) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705050727=1163103406 :=
  positive_midpoint (a:=26705018880) (b:=26705050727) (c:=26705141760) (lo:=1163102113) (mid:=1163103406) (hi:=1163107198) (u:=1293) (v:=3792) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706049188=1163144863 :=
  positive_midpoint (a:=26705141760) (b:=26706049188) (c:=26706739200) (lo:=1163107198) (mid:=1163144863) (hi:=1163173592) (u:=37665) (v:=28729) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705633280=1163127575 :=
  positive_midpoint (a:=26705141760) (b:=26705633280) (c:=26706049188) (lo:=1163107198) (mid:=1163127575) (hi:=1163144863) (u:=20377) (v:=17288) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705387520=1163117397 :=
  positive_midpoint (a:=26705141760) (b:=26705387520) (c:=26705633280) (lo:=1163107198) (mid:=1163117397) (hi:=1163127575) (u:=10199) (v:=10178) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705264640=1163112236 :=
  positive_midpoint (a:=26705141760) (b:=26705264640) (c:=26705387520) (lo:=1163107198) (mid:=1163112236) (hi:=1163117397) (u:=5038) (v:=5161) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705510400=1163122462 :=
  positive_midpoint (a:=26705387520) (b:=26705510400) (c:=26705633280) (lo:=1163117397) (mid:=1163122462) (hi:=1163127575) (u:=5065) (v:=5113) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705879040=1163137813 :=
  positive_midpoint (a:=26705633280) (b:=26705879040) (c:=26706049188) (lo:=1163127575) (mid:=1163137813) (hi:=1163144863) (u:=10238) (v:=7050) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26705756160=1163132675 :=
  positive_midpoint (a:=26705633280) (b:=26705756160) (c:=26705879040) (lo:=1163127575) (mid:=1163132675) (hi:=1163137813) (u:=5100) (v:=5138) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706001920=1163142875 :=
  positive_midpoint (a:=26705879040) (b:=26706001920) (c:=26706049188) (lo:=1163137813) (mid:=1163142875) (hi:=1163144863) (u:=5062) (v:=1988) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706370560=1163158416 :=
  positive_midpoint (a:=26706049188) (b:=26706370560) (c:=26706739200) (lo:=1163144863) (mid:=1163158416) (hi:=1163173592) (u:=13553) (v:=15176) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706247680=1163153198 :=
  positive_midpoint (a:=26706049188) (b:=26706247680) (c:=26706370560) (lo:=1163144863) (mid:=1163153198) (hi:=1163158416) (u:=8335) (v:=5218) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706124800=1163147982 :=
  positive_midpoint (a:=26706049188) (b:=26706124800) (c:=26706247680) (lo:=1163144863) (mid:=1163147982) (hi:=1163153198) (u:=3119) (v:=5216) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706334476=1163156893 :=
  positive_midpoint (a:=26706247680) (b:=26706334476) (c:=26706370560) (lo:=1163153198) (mid:=1163156893) (hi:=1163158416) (u:=3695) (v:=1523) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706493440=1163163461 :=
  positive_midpoint (a:=26706370560) (b:=26706493440) (c:=26706739200) (lo:=1163158416) (mid:=1163163461) (hi:=1163173592) (u:=5045) (v:=10131) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706477122=1163162798 :=
  positive_midpoint (a:=26706370560) (b:=26706477122) (c:=26706493440) (lo:=1163158416) (mid:=1163162798) (hi:=1163163461) (u:=4382) (v:=663) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706616320=1163168462 :=
  positive_midpoint (a:=26706493440) (b:=26706616320) (c:=26706739200) (lo:=1163163461) (mid:=1163168462) (hi:=1163173592) (u:=5001) (v:=5130) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708705280=1163255458 :=
  positive_midpoint (a:=26706739200) (b:=26708705280) (c:=26710425600) (lo:=1163173592) (mid:=1163255458) (hi:=1163326928) (u:=81866) (v:=71470) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707722240=1163214543 :=
  positive_midpoint (a:=26706739200) (b:=26707722240) (c:=26708705280) (lo:=1163173592) (mid:=1163214543) (hi:=1163255458) (u:=40951) (v:=40915) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707230720=1163194077 :=
  positive_midpoint (a:=26706739200) (b:=26707230720) (c:=26707722240) (lo:=1163173592) (mid:=1163194077) (hi:=1163214543) (u:=20485) (v:=20466) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706984960=1163183867 :=
  positive_midpoint (a:=26706739200) (b:=26706984960) (c:=26707230720) (lo:=1163173592) (mid:=1163183867) (hi:=1163194077) (u:=10275) (v:=10210) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26706862080=1163178746 :=
  positive_midpoint (a:=26706739200) (b:=26706862080) (c:=26706984960) (lo:=1163173592) (mid:=1163178746) (hi:=1163183867) (u:=5154) (v:=5121) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707107840=1163188989 :=
  positive_midpoint (a:=26706984960) (b:=26707107840) (c:=26707230720) (lo:=1163183867) (mid:=1163188989) (hi:=1163194077) (u:=5122) (v:=5088) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707476480=1163204284 :=
  positive_midpoint (a:=26707230720) (b:=26707476480) (c:=26707722240) (lo:=1163194077) (mid:=1163204284) (hi:=1163214543) (u:=10207) (v:=10259) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707353600=1163199170 :=
  positive_midpoint (a:=26707230720) (b:=26707353600) (c:=26707476480) (lo:=1163194077) (mid:=1163199170) (hi:=1163204284) (u:=5093) (v:=5114) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707599360=1163209460 :=
  positive_midpoint (a:=26707476480) (b:=26707599360) (c:=26707722240) (lo:=1163204284) (mid:=1163209460) (hi:=1163214543) (u:=5176) (v:=5083) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708213760=1163234995 :=
  positive_midpoint (a:=26707722240) (b:=26708213760) (c:=26708705280) (lo:=1163214543) (mid:=1163234995) (hi:=1163255458) (u:=20452) (v:=20463) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707968000=1163224797 :=
  positive_midpoint (a:=26707722240) (b:=26707968000) (c:=26708213760) (lo:=1163214543) (mid:=1163224797) (hi:=1163234995) (u:=10254) (v:=10198) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26707845120=1163219707 :=
  positive_midpoint (a:=26707722240) (b:=26707845120) (c:=26707968000) (lo:=1163214543) (mid:=1163219707) (hi:=1163224797) (u:=5164) (v:=5090) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708090880=1163229896 :=
  positive_midpoint (a:=26707968000) (b:=26708090880) (c:=26708213760) (lo:=1163224797) (mid:=1163229896) (hi:=1163234995) (u:=5099) (v:=5099) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708459520=1163245188 :=
  positive_midpoint (a:=26708213760) (b:=26708459520) (c:=26708705280) (lo:=1163234995) (mid:=1163245188) (hi:=1163255458) (u:=10193) (v:=10270) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708336640=1163240117 :=
  positive_midpoint (a:=26708213760) (b:=26708336640) (c:=26708459520) (lo:=1163234995) (mid:=1163240117) (hi:=1163245188) (u:=5122) (v:=5071) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708582400=1163250306 :=
  positive_midpoint (a:=26708459520) (b:=26708582400) (c:=26708705280) (lo:=1163245188) (mid:=1163250306) (hi:=1163255458) (u:=5118) (v:=5152) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709565440=1163291182 :=
  positive_midpoint (a:=26708705280) (b:=26709565440) (c:=26710425600) (lo:=1163255458) (mid:=1163291182) (hi:=1163326928) (u:=35724) (v:=35746) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709196800=1163275911 :=
  positive_midpoint (a:=26708705280) (b:=26709196800) (c:=26709565440) (lo:=1163255458) (mid:=1163275911) (hi:=1163291182) (u:=20453) (v:=15271) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708951040=1163265715 :=
  positive_midpoint (a:=26708705280) (b:=26708951040) (c:=26709196800) (lo:=1163255458) (mid:=1163265715) (hi:=1163275911) (u:=10257) (v:=10196) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26708828160=1163260540 :=
  positive_midpoint (a:=26708705280) (b:=26708828160) (c:=26708951040) (lo:=1163255458) (mid:=1163260540) (hi:=1163265715) (u:=5082) (v:=5175) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709073920=1163270783 :=
  positive_midpoint (a:=26708951040) (b:=26709073920) (c:=26709196800) (lo:=1163265715) (mid:=1163270783) (hi:=1163275911) (u:=5068) (v:=5128) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709442560=1163286082 :=
  positive_midpoint (a:=26709196800) (b:=26709442560) (c:=26709565440) (lo:=1163275911) (mid:=1163286082) (hi:=1163291182) (u:=10171) (v:=5100) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709319680=1163280975 :=
  positive_midpoint (a:=26709196800) (b:=26709319680) (c:=26709442560) (lo:=1163275911) (mid:=1163280975) (hi:=1163286082) (u:=5064) (v:=5107) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709473049=1163287384 :=
  positive_midpoint (a:=26709442560) (b:=26709473049) (c:=26709565440) (lo:=1163286082) (mid:=1163287384) (hi:=1163291182) (u:=1302) (v:=3798) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26710056960=1163311687 :=
  positive_midpoint (a:=26709565440) (b:=26710056960) (c:=26710425600) (lo:=1163291182) (mid:=1163311687) (hi:=1163326928) (u:=20505) (v:=15241) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709811200=1163301448 :=
  positive_midpoint (a:=26709565440) (b:=26709811200) (c:=26710056960) (lo:=1163291182) (mid:=1163301448) (hi:=1163311687) (u:=10266) (v:=10239) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709688320=1163296276 :=
  positive_midpoint (a:=26709565440) (b:=26709688320) (c:=26709811200) (lo:=1163291182) (mid:=1163296276) (hi:=1163301448) (u:=5094) (v:=5172) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26709934080=1163306506 :=
  positive_midpoint (a:=26709811200) (b:=26709934080) (c:=26710056960) (lo:=1163301448) (mid:=1163306506) (hi:=1163311687) (u:=5058) (v:=5181) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26710186464=1163317008 :=
  positive_midpoint (a:=26710056960) (b:=26710186464) (c:=26710425600) (lo:=1163311687) (mid:=1163317008) (hi:=1163326928) (u:=5321) (v:=9920) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26710179840=1163316741 :=
  positive_midpoint (a:=26710056960) (b:=26710179840) (c:=26710186464) (lo:=1163311687) (mid:=1163316741) (hi:=1163317008) (u:=5054) (v:=267) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26710302720=1163321809 :=
  positive_midpoint (a:=26710186464) (b:=26710302720) (c:=26710425600) (lo:=1163317008) (mid:=1163321809) (hi:=1163326928) (u:=4801) (v:=5119) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank374483FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26703481867:ℕ).primeCounting=1163038078 := c1 h0 h1
theorem rank374461FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26705050726:ℕ).primeCounting=1163103406 := c15 h0 h1
theorem rank374447FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26706049187:ℕ).primeCounting=1163144863 := c24 h0 h1
theorem rank374443FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26706334475:ℕ).primeCounting=1163156893 := c27 h0 h1
theorem rank374441FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26706477121:ℕ).primeCounting=1163162798 := c29 h0 h1
theorem rank374399FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26709473048:ℕ).primeCounting=1163287384 := c55 h0 h1
theorem rank374389FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26710186463:ℕ).primeCounting=1163317008 := c62 h0 h1
end ConfirmedCensus26703421440To27206737920
