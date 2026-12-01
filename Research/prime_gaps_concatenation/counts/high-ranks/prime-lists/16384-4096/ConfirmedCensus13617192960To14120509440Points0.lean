module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13617192960To14120509440Boundaries
import ConfirmedCensus13617192960To14120509440Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem c32 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620019200=611166743 :=
  positive_midpoint (a:=13617192960) (b:=13620019200) (c:=13622599680) (lo:=611045559) (mid:=611166743) (hi:=611277534) (u:=121184) (v:=110791) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618667520=611108996 :=
  positive_midpoint (a:=13617192960) (b:=13618667520) (c:=13620019200) (lo:=611045559) (mid:=611108996) (hi:=611166743) (u:=63437) (v:=57747) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617930240=611077320 :=
  positive_midpoint (a:=13617192960) (b:=13617930240) (c:=13618667520) (lo:=611045559) (mid:=611077320) (hi:=611108996) (u:=31761) (v:=31676) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617561600=611061449 :=
  positive_midpoint (a:=13617192960) (b:=13617561600) (c:=13617930240) (lo:=611045559) (mid:=611061449) (hi:=611077320) (u:=15890) (v:=15871) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617438720=611056039 :=
  positive_midpoint (a:=13617192960) (b:=13617438720) (c:=13617561600) (lo:=611045559) (mid:=611056039) (hi:=611061449) (u:=10480) (v:=5410) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617315840=611050779 :=
  positive_midpoint (a:=13617192960) (b:=13617315840) (c:=13617438720) (lo:=611045559) (mid:=611050779) (hi:=611056039) (u:=5220) (v:=5260) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617540482=611060509 :=
  positive_midpoint (a:=13617438720) (b:=13617540482) (c:=13617561600) (lo:=611056039) (mid:=611060509) (hi:=611061449) (u:=4470) (v:=940) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617807360=611072026 :=
  positive_midpoint (a:=13617561600) (b:=13617807360) (c:=13617930240) (lo:=611061449) (mid:=611072026) (hi:=611077320) (u:=10577) (v:=5294) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617684480=611066763 :=
  positive_midpoint (a:=13617561600) (b:=13617684480) (c:=13617807360) (lo:=611061449) (mid:=611066763) (hi:=611072026) (u:=5314) (v:=5263) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13617874278=611074909 :=
  positive_midpoint (a:=13617807360) (b:=13617874278) (c:=13617930240) (lo:=611072026) (mid:=611074909) (hi:=611077320) (u:=2883) (v:=2411) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618356456=611095678 :=
  positive_midpoint (a:=13617930240) (b:=13618356456) (c:=13618667520) (lo:=611077320) (mid:=611095678) (hi:=611108996) (u:=18358) (v:=13318) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618176000=611087895 :=
  positive_midpoint (a:=13617930240) (b:=13618176000) (c:=13618356456) (lo:=611077320) (mid:=611087895) (hi:=611095678) (u:=10575) (v:=7783) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618053120=611082662 :=
  positive_midpoint (a:=13617930240) (b:=13618053120) (c:=13618176000) (lo:=611077320) (mid:=611082662) (hi:=611087895) (u:=5342) (v:=5233) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618298880=611093168 :=
  positive_midpoint (a:=13618176000) (b:=13618298880) (c:=13618356456) (lo:=611087895) (mid:=611093168) (hi:=611095678) (u:=5273) (v:=2510) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618544640=611103747 :=
  positive_midpoint (a:=13618356456) (b:=13618544640) (c:=13618667520) (lo:=611095678) (mid:=611103747) (hi:=611108996) (u:=8069) (v:=5249) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618421760=611098489 :=
  positive_midpoint (a:=13618356456) (b:=13618421760) (c:=13618544640) (lo:=611095678) (mid:=611098489) (hi:=611103747) (u:=2811) (v:=5258) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618579011=611105211 :=
  positive_midpoint (a:=13618544640) (b:=13618579011) (c:=13618667520) (lo:=611103747) (mid:=611105211) (hi:=611108996) (u:=1464) (v:=3785) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619281920=611135260 :=
  positive_midpoint (a:=13618667520) (b:=13619281920) (c:=13620019200) (lo:=611108996) (mid:=611135260) (hi:=611166743) (u:=26264) (v:=31483) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619024143=611124266 :=
  positive_midpoint (a:=13618667520) (b:=13619024143) (c:=13619281920) (lo:=611108996) (mid:=611124266) (hi:=611135260) (u:=15270) (v:=10994) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618912857=611119531 :=
  positive_midpoint (a:=13618667520) (b:=13618912857) (c:=13619024143) (lo:=611108996) (mid:=611119531) (hi:=611124266) (u:=10535) (v:=4735) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618790400=611114301 :=
  positive_midpoint (a:=13618667520) (b:=13618790400) (c:=13618912857) (lo:=611108996) (mid:=611114301) (hi:=611119531) (u:=5305) (v:=5230) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13618913280=611119551 :=
  positive_midpoint (a:=13618912857) (b:=13618913280) (c:=13619024143) (lo:=611119531) (mid:=611119551) (hi:=611124266) (u:=20) (v:=4715) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619098334=611127423 :=
  positive_midpoint (a:=13619024143) (b:=13619098334) (c:=13619281920) (lo:=611124266) (mid:=611127423) (hi:=611135260) (u:=3157) (v:=7837) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619036160=611124785 :=
  positive_midpoint (a:=13619024143) (b:=13619036160) (c:=13619098334) (lo:=611124266) (mid:=611124785) (hi:=611127423) (u:=519) (v:=2638) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619159040=611130028 :=
  positive_midpoint (a:=13619098334) (b:=13619159040) (c:=13619281920) (lo:=611127423) (mid:=611130028) (hi:=611135260) (u:=2605) (v:=5232) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619654797=611151162 :=
  positive_midpoint (a:=13619281920) (b:=13619654797) (c:=13620019200) (lo:=611135260) (mid:=611151162) (hi:=611166743) (u:=15902) (v:=15581) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619527680=611145766 :=
  positive_midpoint (a:=13619281920) (b:=13619527680) (c:=13619654797) (lo:=611135260) (mid:=611145766) (hi:=611151162) (u:=10506) (v:=5396) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619404800=611140554 :=
  positive_midpoint (a:=13619281920) (b:=13619404800) (c:=13619527680) (lo:=611135260) (mid:=611140554) (hi:=611145766) (u:=5294) (v:=5212) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619650560=611150992 :=
  positive_midpoint (a:=13619527680) (b:=13619650560) (c:=13619654797) (lo:=611145766) (mid:=611150992) (hi:=611151162) (u:=5226) (v:=170) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619877394=611160644 :=
  positive_midpoint (a:=13619654797) (b:=13619877394) (c:=13620019200) (lo:=611151162) (mid:=611160644) (hi:=611166743) (u:=9482) (v:=6099) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619773440=611156180 :=
  positive_midpoint (a:=13619654797) (b:=13619773440) (c:=13619877394) (lo:=611151162) (mid:=611156180) (hi:=611160644) (u:=5018) (v:=4464) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13619896320=611161438 :=
  positive_midpoint (a:=13619877394) (b:=13619896320) (c:=13620019200) (lo:=611160644) (mid:=611161438) (hi:=611166743) (u:=794) (v:=5305) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621125120=611214276 :=
  positive_midpoint (a:=13620019200) (b:=13621125120) (c:=13622599680) (lo:=611166743) (mid:=611214276) (hi:=611277534) (u:=47533) (v:=63258) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620510720=611187851 :=
  positive_midpoint (a:=13620019200) (b:=13620510720) (c:=13621125120) (lo:=611166743) (mid:=611187851) (hi:=611214276) (u:=21108) (v:=26425) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620264960=611177315 :=
  positive_midpoint (a:=13620019200) (b:=13620264960) (c:=13620510720) (lo:=611166743) (mid:=611177315) (hi:=611187851) (u:=10572) (v:=10536) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620142080=611171974 :=
  positive_midpoint (a:=13620019200) (b:=13620142080) (c:=13620264960) (lo:=611166743) (mid:=611171974) (hi:=611177315) (u:=5231) (v:=5341) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620137101=611171752 :=
  positive_midpoint (a:=13620019200) (b:=13620137101) (c:=13620142080) (lo:=611166743) (mid:=611171752) (hi:=611171974) (u:=5009) (v:=222) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620211304=611174965 :=
  positive_midpoint (a:=13620142080) (b:=13620211304) (c:=13620264960) (lo:=611171974) (mid:=611174965) (hi:=611177315) (u:=2991) (v:=2350) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620387840=611182559 :=
  positive_midpoint (a:=13620264960) (b:=13620387840) (c:=13620510720) (lo:=611177315) (mid:=611182559) (hi:=611187851) (u:=5244) (v:=5292) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620322611=611179757 :=
  positive_midpoint (a:=13620264960) (b:=13620322611) (c:=13620387840) (lo:=611177315) (mid:=611179757) (hi:=611182559) (u:=2442) (v:=2802) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620471024=611186127 :=
  positive_midpoint (a:=13620387840) (b:=13620471024) (c:=13620510720) (lo:=611182559) (mid:=611186127) (hi:=611187851) (u:=3568) (v:=1724) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620804963=611200482 :=
  positive_midpoint (a:=13620510720) (b:=13620804963) (c:=13621125120) (lo:=611187851) (mid:=611200482) (hi:=611214276) (u:=12631) (v:=13794) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620693648=611195706 :=
  positive_midpoint (a:=13620510720) (b:=13620693648) (c:=13620804963) (lo:=611187851) (mid:=611195706) (hi:=611200482) (u:=7855) (v:=4776) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620633600=611193126 :=
  positive_midpoint (a:=13620510720) (b:=13620633600) (c:=13620693648) (lo:=611187851) (mid:=611193126) (hi:=611195706) (u:=5275) (v:=2580) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620756480=611198379 :=
  positive_midpoint (a:=13620693648) (b:=13620756480) (c:=13620804963) (lo:=611195706) (mid:=611198379) (hi:=611200482) (u:=2673) (v:=2103) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621002240=611208948 :=
  positive_midpoint (a:=13620804963) (b:=13621002240) (c:=13621125120) (lo:=611200482) (mid:=611208948) (hi:=611214276) (u:=8466) (v:=5328) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13620879360=611203649 :=
  positive_midpoint (a:=13620804963) (b:=13620879360) (c:=13621002240) (lo:=611200482) (mid:=611203649) (hi:=611208948) (u:=3167) (v:=5299) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621027598=611210020 :=
  positive_midpoint (a:=13621002240) (b:=13621027598) (c:=13621125120) (lo:=611208948) (mid:=611210020) (hi:=611214276) (u:=1072) (v:=4256) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621862400=611245887 :=
  positive_midpoint (a:=13621125120) (b:=13621862400) (c:=13622599680) (lo:=611214276) (mid:=611245887) (hi:=611277534) (u:=31611) (v:=31647) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621493760=611230155 :=
  positive_midpoint (a:=13621125120) (b:=13621493760) (c:=13621862400) (lo:=611214276) (mid:=611230155) (hi:=611245887) (u:=15879) (v:=15732) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621324456=611222911 :=
  positive_midpoint (a:=13621125120) (b:=13621324456) (c:=13621493760) (lo:=611214276) (mid:=611222911) (hi:=611230155) (u:=8635) (v:=7244) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621248000=611219591 :=
  positive_midpoint (a:=13621125120) (b:=13621248000) (c:=13621324456) (lo:=611214276) (mid:=611219591) (hi:=611222911) (u:=5315) (v:=3320) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621370880=611224912 :=
  positive_midpoint (a:=13621324456) (b:=13621370880) (c:=13621493760) (lo:=611222911) (mid:=611224912) (hi:=611230155) (u:=2001) (v:=5243) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621616640=611235438 :=
  positive_midpoint (a:=13621493760) (b:=13621616640) (c:=13621862400) (lo:=611230155) (mid:=611235438) (hi:=611245887) (u:=5283) (v:=10449) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621547109=611232437 :=
  positive_midpoint (a:=13621493760) (b:=13621547109) (c:=13621616640) (lo:=611230155) (mid:=611232437) (hi:=611235438) (u:=2282) (v:=3001) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621739520=611240694 :=
  positive_midpoint (a:=13621616640) (b:=13621739520) (c:=13621862400) (lo:=611235438) (mid:=611240694) (hi:=611245887) (u:=5256) (v:=5193) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13622231040=611261675 :=
  positive_midpoint (a:=13621862400) (b:=13622231040) (c:=13622599680) (lo:=611245887) (mid:=611261675) (hi:=611277534) (u:=15788) (v:=15859) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621985280=611251197 :=
  positive_midpoint (a:=13621862400) (b:=13621985280) (c:=13622231040) (lo:=611245887) (mid:=611251197) (hi:=611261675) (u:=5310) (v:=10478) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13621881101=611246704 :=
  positive_midpoint (a:=13621862400) (b:=13621881101) (c:=13621985280) (lo:=611245887) (mid:=611246704) (hi:=611251197) (u:=817) (v:=4493) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13622108160=611256453 :=
  positive_midpoint (a:=13621985280) (b:=13622108160) (c:=13622231040) (lo:=611251197) (mid:=611256453) (hi:=611261675) (u:=5256) (v:=5222) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13622363562=611267446 :=
  positive_midpoint (a:=13622231040) (b:=13622363562) (c:=13622599680) (lo:=611261675) (mid:=611267446) (hi:=611277534) (u:=5771) (v:=10088) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13622353920=611267035 :=
  positive_midpoint (a:=13622231040) (b:=13622353920) (c:=13622363562) (lo:=611261675) (mid:=611267035) (hi:=611267446) (u:=5360) (v:=411) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13622476800=611272252 :=
  positive_midpoint (a:=13622363562) (b:=13622476800) (c:=13622599680) (lo:=611267446) (mid:=611272252) (hi:=611277534) (u:=4806) (v:=5282) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank734347FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13617540481:ℕ).primeCounting=611060509 := c3 h0 h1
theorem rank734329FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13617874277:ℕ).primeCounting=611074909 := c7 h0 h1
theorem rank734303FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13618356455:ℕ).primeCounting=611095678 := c12 h0 h1
theorem rank734291FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13618579010:ℕ).primeCounting=611105211 := c15 h0 h1
theorem rank734273FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13618912856:ℕ).primeCounting=611119531 := c18 h0 h1
theorem rank734267FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13619024142:ℕ).primeCounting=611124266 := c20 h0 h1
theorem rank734263FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13619098333:ℕ).primeCounting=611127423 := c22 h0 h1
theorem rank734233FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13619654796:ℕ).primeCounting=611151162 := c28 h0 h1
theorem rank734221FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13619877393:ℕ).primeCounting=611160644 := c30 h0 h1
theorem rank734207FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13620137100:ℕ).primeCounting=611171752 := c33 h0 h1
theorem rank734203FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13620211303:ℕ).primeCounting=611174965 := c35 h0 h1
theorem rank734197FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13620322610:ℕ).primeCounting=611179757 := c37 h0 h1
theorem rank734189FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13620471023:ℕ).primeCounting=611186127 := c39 h0 h1
theorem rank734177FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13620693647:ℕ).primeCounting=611195706 := c42 h0 h1
theorem rank734171FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13620804962:ℕ).primeCounting=611200482 := c44 h0 h1
theorem rank734159FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13621027597:ℕ).primeCounting=611210020 := c47 h0 h1
theorem rank734143FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13621324455:ℕ).primeCounting=611222911 := c50 h0 h1
theorem rank734131FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13621547108:ℕ).primeCounting=611232437 := c53 h0 h1
theorem rank734113FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13621881100:ℕ).primeCounting=611246704 := c57 h0 h1
theorem rank734087FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13622363561:ℕ).primeCounting=611267446 := c62 h0 h1
end ConfirmedCensus13617192960To14120509440
