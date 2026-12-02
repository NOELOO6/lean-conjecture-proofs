module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c32 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660386484=867884083 :=
  positive_midpoint (a:=19656990720) (b:=19660386484) (c:=19663401887) (lo:=867740741) (mid:=867884083) (hi:=868011374) (u:=143342) (v:=127291) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658711040=867813422 :=
  positive_midpoint (a:=19656990720) (b:=19658711040) (c:=19660386484) (lo:=867740741) (mid:=867813422) (hi:=867884083) (u:=72681) (v:=70661) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657850880=867777223 :=
  positive_midpoint (a:=19656990720) (b:=19657850880) (c:=19658711040) (lo:=867740741) (mid:=867777223) (hi:=867813422) (u:=36482) (v:=36199) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657482240=867761528 :=
  positive_midpoint (a:=19656990720) (b:=19657482240) (c:=19657850880) (lo:=867740741) (mid:=867761528) (hi:=867777223) (u:=20787) (v:=15695) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657236480=867751149 :=
  positive_midpoint (a:=19656990720) (b:=19657236480) (c:=19657482240) (lo:=867740741) (mid:=867751149) (hi:=867761528) (u:=10408) (v:=10379) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657113600=867745960 :=
  positive_midpoint (a:=19656990720) (b:=19657113600) (c:=19657236480) (lo:=867740741) (mid:=867745960) (hi:=867751149) (u:=5219) (v:=5189) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657359360=867756312 :=
  positive_midpoint (a:=19657236480) (b:=19657359360) (c:=19657482240) (lo:=867751149) (mid:=867756312) (hi:=867761528) (u:=5163) (v:=5216) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657605120=867766749 :=
  positive_midpoint (a:=19657482240) (b:=19657605120) (c:=19657850880) (lo:=867761528) (mid:=867766749) (hi:=867777223) (u:=5221) (v:=10474) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657603857=867766701 :=
  positive_midpoint (a:=19657482240) (b:=19657603857) (c:=19657605120) (lo:=867761528) (mid:=867766701) (hi:=867766749) (u:=5173) (v:=48) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657728000=867771924 :=
  positive_midpoint (a:=19657605120) (b:=19657728000) (c:=19657850880) (lo:=867766749) (mid:=867771924) (hi:=867777223) (u:=5175) (v:=5299) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658222150=867792803 :=
  positive_midpoint (a:=19657850880) (b:=19658222150) (c:=19658711040) (lo:=867777223) (mid:=867792803) (hi:=867813422) (u:=15580) (v:=20619) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658096640=867787554 :=
  positive_midpoint (a:=19657850880) (b:=19658096640) (c:=19658222150) (lo:=867777223) (mid:=867787554) (hi:=867792803) (u:=10331) (v:=5249) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19657973760=867782366 :=
  positive_midpoint (a:=19657850880) (b:=19657973760) (c:=19658096640) (lo:=867777223) (mid:=867782366) (hi:=867787554) (u:=5143) (v:=5188) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658219520=867792700 :=
  positive_midpoint (a:=19658096640) (b:=19658219520) (c:=19658222150) (lo:=867787554) (mid:=867792700) (hi:=867792803) (u:=5146) (v:=103) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658465280=867803005 :=
  positive_midpoint (a:=19658222150) (b:=19658465280) (c:=19658711040) (lo:=867792803) (mid:=867803005) (hi:=867813422) (u:=10202) (v:=10417) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658342400=867797923 :=
  positive_midpoint (a:=19658222150) (b:=19658342400) (c:=19658465280) (lo:=867792803) (mid:=867797923) (hi:=867803005) (u:=5120) (v:=5082) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658588160=867808233 :=
  positive_midpoint (a:=19658465280) (b:=19658588160) (c:=19658711040) (lo:=867803005) (mid:=867808233) (hi:=867813422) (u:=5228) (v:=5189) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659571200=867849809 :=
  positive_midpoint (a:=19658711040) (b:=19659571200) (c:=19660386484) (lo:=867813422) (mid:=867849809) (hi:=867884083) (u:=36387) (v:=34274) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659202560=867834252 :=
  positive_midpoint (a:=19658711040) (b:=19659202560) (c:=19659571200) (lo:=867813422) (mid:=867834252) (hi:=867849809) (u:=20830) (v:=15557) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658956800=867823797 :=
  positive_midpoint (a:=19658711040) (b:=19658956800) (c:=19659202560) (lo:=867813422) (mid:=867823797) (hi:=867834252) (u:=10375) (v:=10455) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19658833920=867818579 :=
  positive_midpoint (a:=19658711040) (b:=19658833920) (c:=19658956800) (lo:=867813422) (mid:=867818579) (hi:=867823797) (u:=5157) (v:=5218) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659079680=867828989 :=
  positive_midpoint (a:=19658956800) (b:=19659079680) (c:=19659202560) (lo:=867823797) (mid:=867828989) (hi:=867834252) (u:=5192) (v:=5263) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659448320=867844578 :=
  positive_midpoint (a:=19659202560) (b:=19659448320) (c:=19659571200) (lo:=867834252) (mid:=867844578) (hi:=867849809) (u:=10326) (v:=5231) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659325440=867839400 :=
  positive_midpoint (a:=19659202560) (b:=19659325440) (c:=19659448320) (lo:=867834252) (mid:=867839400) (hi:=867844578) (u:=5148) (v:=5178) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659458854=867845031 :=
  positive_midpoint (a:=19659448320) (b:=19659458854) (c:=19659571200) (lo:=867844578) (mid:=867845031) (hi:=867849809) (u:=453) (v:=4778) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660062720=867870369 :=
  positive_midpoint (a:=19659571200) (b:=19660062720) (c:=19660386484) (lo:=867849809) (mid:=867870369) (hi:=867884083) (u:=20560) (v:=13714) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659816960=867860124 :=
  positive_midpoint (a:=19659571200) (b:=19659816960) (c:=19660062720) (lo:=867849809) (mid:=867860124) (hi:=867870369) (u:=10315) (v:=10245) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659694080=867854996 :=
  positive_midpoint (a:=19659571200) (b:=19659694080) (c:=19659816960) (lo:=867849809) (mid:=867854996) (hi:=867860124) (u:=5187) (v:=5128) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19659939840=867865261 :=
  positive_midpoint (a:=19659816960) (b:=19659939840) (c:=19660062720) (lo:=867860124) (mid:=867865261) (hi:=867870369) (u:=5137) (v:=5108) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660185600=867875587 :=
  positive_midpoint (a:=19660062720) (b:=19660185600) (c:=19660386484) (lo:=867870369) (mid:=867875587) (hi:=867884083) (u:=5218) (v:=8496) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660154569=867874280 :=
  positive_midpoint (a:=19660062720) (b:=19660154569) (c:=19660185600) (lo:=867870369) (mid:=867874280) (hi:=867875587) (u:=3911) (v:=1307) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660308480=867880784 :=
  positive_midpoint (a:=19660185600) (b:=19660308480) (c:=19660386484) (lo:=867875587) (mid:=867880784) (hi:=867884083) (u:=5197) (v:=3299) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662028800=867953412 :=
  positive_midpoint (a:=19660386484) (b:=19662028800) (c:=19663401887) (lo:=867884083) (mid:=867953412) (hi:=868011374) (u:=69329) (v:=57962) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661082264=867913445 :=
  positive_midpoint (a:=19660386484) (b:=19661082264) (c:=19662028800) (lo:=867884083) (mid:=867913445) (hi:=867953412) (u:=29362) (v:=39967) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660800000=867901613 :=
  positive_midpoint (a:=19660386484) (b:=19660800000) (c:=19661082264) (lo:=867884083) (mid:=867901613) (hi:=867913445) (u:=17530) (v:=11832) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660554240=867891160 :=
  positive_midpoint (a:=19660386484) (b:=19660554240) (c:=19660800000) (lo:=867884083) (mid:=867891160) (hi:=867901613) (u:=7077) (v:=10453) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660431360=867885914 :=
  positive_midpoint (a:=19660386484) (b:=19660431360) (c:=19660554240) (lo:=867884083) (mid:=867885914) (hi:=867891160) (u:=1831) (v:=5246) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660677120=867896375 :=
  positive_midpoint (a:=19660554240) (b:=19660677120) (c:=19660800000) (lo:=867891160) (mid:=867896375) (hi:=867901613) (u:=5215) (v:=5238) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661004953=867910131 :=
  positive_midpoint (a:=19660800000) (b:=19661004953) (c:=19661082264) (lo:=867901613) (mid:=867910131) (hi:=867913445) (u:=8518) (v:=3314) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19660922880=867906683 :=
  positive_midpoint (a:=19660800000) (b:=19660922880) (c:=19661004953) (lo:=867901613) (mid:=867906683) (hi:=867910131) (u:=5070) (v:=3448) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661045760=867911884 :=
  positive_midpoint (a:=19661004953) (b:=19661045760) (c:=19661082264) (lo:=867910131) (mid:=867911884) (hi:=867913445) (u:=1753) (v:=1561) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661537280=867932634 :=
  positive_midpoint (a:=19661082264) (b:=19661537280) (c:=19662028800) (lo:=867913445) (mid:=867932634) (hi:=867953412) (u:=19189) (v:=20778) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661291520=867922259 :=
  positive_midpoint (a:=19661082264) (b:=19661291520) (c:=19661537280) (lo:=867913445) (mid:=867922259) (hi:=867932634) (u:=8814) (v:=10375) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661168640=867917136 :=
  positive_midpoint (a:=19661082264) (b:=19661168640) (c:=19661291520) (lo:=867913445) (mid:=867917136) (hi:=867922259) (u:=3691) (v:=5123) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661414400=867927441 :=
  positive_midpoint (a:=19661291520) (b:=19661414400) (c:=19661537280) (lo:=867922259) (mid:=867927441) (hi:=867932634) (u:=5182) (v:=5193) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661783040=867942948 :=
  positive_midpoint (a:=19661537280) (b:=19661783040) (c:=19662028800) (lo:=867932634) (mid:=867942948) (hi:=867953412) (u:=10314) (v:=10464) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661660160=867937807 :=
  positive_midpoint (a:=19661537280) (b:=19661660160) (c:=19661783040) (lo:=867932634) (mid:=867937807) (hi:=867942948) (u:=5173) (v:=5141) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19661905920=867948182 :=
  positive_midpoint (a:=19661783040) (b:=19661905920) (c:=19662028800) (lo:=867942948) (mid:=867948182) (hi:=867953412) (u:=5234) (v:=5230) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662705943=867982051 :=
  positive_midpoint (a:=19662028800) (b:=19662705943) (c:=19663401887) (lo:=867953412) (mid:=867982051) (hi:=868011374) (u:=28639) (v:=29323) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662473972=867972249 :=
  positive_midpoint (a:=19662028800) (b:=19662473972) (c:=19662705943) (lo:=867953412) (mid:=867972249) (hi:=867982051) (u:=18837) (v:=9802) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662274560=867963823 :=
  positive_midpoint (a:=19662028800) (b:=19662274560) (c:=19662473972) (lo:=867953412) (mid:=867963823) (hi:=867972249) (u:=10411) (v:=8426) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662151680=867958666 :=
  positive_midpoint (a:=19662028800) (b:=19662151680) (c:=19662274560) (lo:=867953412) (mid:=867958666) (hi:=867963823) (u:=5254) (v:=5157) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662397440=867968948 :=
  positive_midpoint (a:=19662274560) (b:=19662397440) (c:=19662473972) (lo:=867963823) (mid:=867968948) (hi:=867972249) (u:=5125) (v:=3301) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662628619=867978831 :=
  positive_midpoint (a:=19662473972) (b:=19662628619) (c:=19662705943) (lo:=867972249) (mid:=867978831) (hi:=867982051) (u:=6582) (v:=3220) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662520320=867974240 :=
  positive_midpoint (a:=19662473972) (b:=19662520320) (c:=19662628619) (lo:=867972249) (mid:=867974240) (hi:=867978831) (u:=1991) (v:=4591) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662643200=867979452 :=
  positive_midpoint (a:=19662628619) (b:=19662643200) (c:=19662705943) (lo:=867978831) (mid:=867979452) (hi:=867982051) (u:=621) (v:=2599) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663092572=867998263 :=
  positive_midpoint (a:=19662705943) (b:=19663092572) (c:=19663401887) (lo:=867982051) (mid:=867998263) (hi:=868011374) (u:=16212) (v:=13111) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662888960=867989786 :=
  positive_midpoint (a:=19662705943) (b:=19662888960) (c:=19663092572) (lo:=867982051) (mid:=867989786) (hi:=867998263) (u:=7735) (v:=8477) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19662766080=867984615 :=
  positive_midpoint (a:=19662705943) (b:=19662766080) (c:=19662888960) (lo:=867982051) (mid:=867984615) (hi:=867989786) (u:=2564) (v:=5171) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663011840=867994916 :=
  positive_midpoint (a:=19662888960) (b:=19663011840) (c:=19663092572) (lo:=867989786) (mid:=867994916) (hi:=867998263) (u:=5130) (v:=3347) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663257600=868005298 :=
  positive_midpoint (a:=19663092572) (b:=19663257600) (c:=19663401887) (lo:=867998263) (mid:=868005298) (hi:=868011374) (u:=7035) (v:=6076) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663134720=868000029 :=
  positive_midpoint (a:=19663092572) (b:=19663134720) (c:=19663257600) (lo:=867998263) (mid:=868000029) (hi:=868005298) (u:=1766) (v:=5269) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663380480=868010467 :=
  positive_midpoint (a:=19663257600) (b:=19663380480) (c:=19663401887) (lo:=868005298) (mid:=868010467) (hi:=868011374) (u:=5169) (v:=907) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank508709FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19657603856:ℕ).primeCounting=867766701 := c5 h0 h1
theorem rank508693FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19658222149:ℕ).primeCounting=867792803 := c12 h0 h1
theorem rank508661FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19659458853:ℕ).primeCounting=867845031 := c23 h0 h1
theorem rank508643FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19660154568:ℕ).primeCounting=867874280 := c29 h0 h1
theorem rank508637FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19660386483:ℕ).primeCounting=867884083 := c32 h0 h1
theorem rank508621FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19661004952:ℕ).primeCounting=867910131 := c38 h0 h1
theorem rank508619FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19661082263:ℕ).primeCounting=867913445 := c40 h0 h1
theorem rank508583FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19662473971:ℕ).primeCounting=867972249 := c52 h0 h1
theorem rank508579FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19662628618:ℕ).primeCounting=867978831 := c54 h0 h1
theorem rank508577FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19662705942:ℕ).primeCounting=867982051 := c56 h0 h1
theorem rank508567FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19663092571:ℕ).primeCounting=867998263 := c60 h0 h1
end ConfirmedCensus19656990720To20160307200
