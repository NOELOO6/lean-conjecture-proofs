module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11666841600To11729756160Boundaries
import ConfirmedCensus11666841600To11729756160Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11666841600To11729756160
theorem c32 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669053440=527288522 :=
  positive_midpoint (a:=11666841600) (b:=11669053440) (c:=11671265280) (lo:=527192998) (mid:=527288522) (hi:=527383978) (u:=95524) (v:=95456) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667971535=527241813 :=
  positive_midpoint (a:=11666841600) (b:=11667971535) (c:=11669053440) (lo:=527192998) (mid:=527241813) (hi:=527288522) (u:=48815) (v:=46709) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667481446=527220654 :=
  positive_midpoint (a:=11666841600) (b:=11667481446) (c:=11667971535) (lo:=527192998) (mid:=527220654) (hi:=527241813) (u:=27656) (v:=21159) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667210240=527208962 :=
  positive_midpoint (a:=11666841600) (b:=11667210240) (c:=11667481446) (lo:=527192998) (mid:=527208962) (hi:=527220654) (u:=15964) (v:=11692) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667087360=527203654 :=
  positive_midpoint (a:=11666841600) (b:=11667087360) (c:=11667210240) (lo:=527192998) (mid:=527203654) (hi:=527208962) (u:=10656) (v:=5308) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11666964480=527198356 :=
  positive_midpoint (a:=11666841600) (b:=11666964480) (c:=11667087360) (lo:=527192998) (mid:=527198356) (hi:=527203654) (u:=5358) (v:=5298) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667154743=527206549 :=
  positive_midpoint (a:=11667087360) (b:=11667154743) (c:=11667210240) (lo:=527203654) (mid:=527206549) (hi:=527208962) (u:=2895) (v:=2413) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667333120=527214262 :=
  positive_midpoint (a:=11667210240) (b:=11667333120) (c:=11667481446) (lo:=527208962) (mid:=527214262) (hi:=527220654) (u:=5300) (v:=6392) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667263642=527211259 :=
  positive_midpoint (a:=11667210240) (b:=11667263642) (c:=11667333120) (lo:=527208962) (mid:=527211259) (hi:=527214262) (u:=2297) (v:=3003) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667456000=527219540 :=
  positive_midpoint (a:=11667333120) (b:=11667456000) (c:=11667481446) (lo:=527214262) (mid:=527219540) (hi:=527220654) (u:=5278) (v:=1114) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667701760=527230098 :=
  positive_midpoint (a:=11667481446) (b:=11667701760) (c:=11667971535) (lo:=527220654) (mid:=527230098) (hi:=527241813) (u:=9444) (v:=11715) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667578880=527224889 :=
  positive_midpoint (a:=11667481446) (b:=11667578880) (c:=11667701760) (lo:=527220654) (mid:=527224889) (hi:=527230098) (u:=4235) (v:=5209) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667508672=527221794 :=
  positive_midpoint (a:=11667481446) (b:=11667508672) (c:=11667578880) (lo:=527220654) (mid:=527221794) (hi:=527224889) (u:=1140) (v:=3095) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667672032=527228828 :=
  positive_midpoint (a:=11667578880) (b:=11667672032) (c:=11667701760) (lo:=527224889) (mid:=527228828) (hi:=527230098) (u:=3939) (v:=1270) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667889851=527238277 :=
  positive_midpoint (a:=11667701760) (b:=11667889851) (c:=11667971535) (lo:=527230098) (mid:=527238277) (hi:=527241813) (u:=8179) (v:=3536) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667824640=527235466 :=
  positive_midpoint (a:=11667701760) (b:=11667824640) (c:=11667889851) (lo:=527230098) (mid:=527235466) (hi:=527238277) (u:=5368) (v:=2811) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11667947520=527240798 :=
  positive_midpoint (a:=11667889851) (b:=11667947520) (c:=11667971535) (lo:=527238277) (mid:=527240798) (hi:=527241813) (u:=2521) (v:=1015) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668461666=527263058 :=
  positive_midpoint (a:=11667971535) (b:=11668461666) (c:=11669053440) (lo:=527241813) (mid:=527263058) (hi:=527288522) (u:=21245) (v:=25464) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668216595=527252538 :=
  positive_midpoint (a:=11667971535) (b:=11668216595) (c:=11668461666) (lo:=527241813) (mid:=527252538) (hi:=527263058) (u:=10725) (v:=10520) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668080450=527246586 :=
  positive_midpoint (a:=11667971535) (b:=11668080450) (c:=11668216595) (lo:=527241813) (mid:=527246586) (hi:=527252538) (u:=4773) (v:=5952) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668070400=527246162 :=
  positive_midpoint (a:=11667971535) (b:=11668070400) (c:=11668080450) (lo:=527241813) (mid:=527246162) (hi:=527246586) (u:=4349) (v:=424) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668193280=527251503 :=
  positive_midpoint (a:=11668080450) (b:=11668193280) (c:=11668216595) (lo:=527246586) (mid:=527251503) (hi:=527252538) (u:=4917) (v:=1035) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668316160=527256783 :=
  positive_midpoint (a:=11668216595) (b:=11668316160) (c:=11668461666) (lo:=527252538) (mid:=527256783) (hi:=527263058) (u:=4245) (v:=6275) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668243825=527253707 :=
  positive_midpoint (a:=11668216595) (b:=11668243825) (c:=11668316160) (lo:=527252538) (mid:=527253707) (hi:=527256783) (u:=1169) (v:=3076) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668439040=527262101 :=
  positive_midpoint (a:=11668316160) (b:=11668439040) (c:=11668461666) (lo:=527256783) (mid:=527262101) (hi:=527263058) (u:=5318) (v:=957) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668706746=527273693 :=
  positive_midpoint (a:=11668461666) (b:=11668706746) (c:=11669053440) (lo:=527263058) (mid:=527273693) (hi:=527288522) (u:=10635) (v:=14829) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668561920=527267446 :=
  positive_midpoint (a:=11668461666) (b:=11668561920) (c:=11668706746) (lo:=527263058) (mid:=527267446) (hi:=527273693) (u:=4388) (v:=6247) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668488896=527264281 :=
  positive_midpoint (a:=11668461666) (b:=11668488896) (c:=11668561920) (lo:=527263058) (mid:=527264281) (hi:=527267446) (u:=1223) (v:=3165) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668684800=527272761 :=
  positive_midpoint (a:=11668561920) (b:=11668684800) (c:=11668706746) (lo:=527267446) (mid:=527272761) (hi:=527273693) (u:=5315) (v:=932) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668930560=527283290 :=
  positive_midpoint (a:=11668706746) (b:=11668930560) (c:=11669053440) (lo:=527273693) (mid:=527283290) (hi:=527288522) (u:=9597) (v:=5232) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11668807680=527278049 :=
  positive_midpoint (a:=11668706746) (b:=11668807680) (c:=11668930560) (lo:=527273693) (mid:=527278049) (hi:=527283290) (u:=4356) (v:=5241) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669033536=527287703 :=
  positive_midpoint (a:=11668930560) (b:=11669033536) (c:=11669053440) (lo:=527283290) (mid:=527287703) (hi:=527288522) (u:=4413) (v:=819) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670036480=527330914 :=
  positive_midpoint (a:=11669053440) (b:=11670036480) (c:=11671265280) (lo:=527288522) (mid:=527330914) (hi:=527383978) (u:=42392) (v:=53064) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669605463=527312352 :=
  positive_midpoint (a:=11669053440) (b:=11669605463) (c:=11670036480) (lo:=527288522) (mid:=527312352) (hi:=527330914) (u:=23830) (v:=18562) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669387579=527302966 :=
  positive_midpoint (a:=11669053440) (b:=11669387579) (c:=11669605463) (lo:=527288522) (mid:=527302966) (hi:=527312352) (u:=14444) (v:=9386) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669299200=527299149 :=
  positive_midpoint (a:=11669053440) (b:=11669299200) (c:=11669387579) (lo:=527288522) (mid:=527299149) (hi:=527302966) (u:=10627) (v:=3817) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669176320=527293869 :=
  positive_midpoint (a:=11669053440) (b:=11669176320) (c:=11669299200) (lo:=527288522) (mid:=527293869) (hi:=527299149) (u:=5347) (v:=5280) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669305875=527299444 :=
  positive_midpoint (a:=11669299200) (b:=11669305875) (c:=11669387579) (lo:=527299149) (mid:=527299444) (hi:=527302966) (u:=295) (v:=3522) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669442049=527305320 :=
  positive_midpoint (a:=11669387579) (b:=11669442049) (c:=11669605463) (lo:=527302966) (mid:=527305320) (hi:=527312352) (u:=2354) (v:=7032) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669422080=527304477 :=
  positive_midpoint (a:=11669387579) (b:=11669422080) (c:=11669442049) (lo:=527302966) (mid:=527304477) (hi:=527305320) (u:=1511) (v:=843) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669544960=527309753 :=
  positive_midpoint (a:=11669442049) (b:=11669544960) (c:=11669605463) (lo:=527305320) (mid:=527309753) (hi:=527312352) (u:=4433) (v:=2599) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669913600=527325579 :=
  positive_midpoint (a:=11669605463) (b:=11669913600) (c:=11670036480) (lo:=527312352) (mid:=527325579) (hi:=527330914) (u:=13227) (v:=5335) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669790720=527320259 :=
  positive_midpoint (a:=11669605463) (b:=11669790720) (c:=11669913600) (lo:=527312352) (mid:=527320259) (hi:=527325579) (u:=7907) (v:=5320) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669667840=527314962 :=
  positive_midpoint (a:=11669605463) (b:=11669667840) (c:=11669790720) (lo:=527312352) (mid:=527314962) (hi:=527320259) (u:=2610) (v:=5297) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669850591=527322861 :=
  positive_midpoint (a:=11669790720) (b:=11669850591) (c:=11669913600) (lo:=527320259) (mid:=527322861) (hi:=527325579) (u:=2602) (v:=2718) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669959541=527327567 :=
  positive_midpoint (a:=11669913600) (b:=11669959541) (c:=11670036480) (lo:=527325579) (mid:=527327567) (hi:=527330914) (u:=1988) (v:=3347) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11669932303=527326389 :=
  positive_midpoint (a:=11669913600) (b:=11669932303) (c:=11669959541) (lo:=527325579) (mid:=527326389) (hi:=527327567) (u:=810) (v:=1178) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670014016=527329952 :=
  positive_midpoint (a:=11669959541) (b:=11670014016) (c:=11670036480) (lo:=527327567) (mid:=527329952) (hi:=527330914) (u:=2385) (v:=962) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670773760=527362738 :=
  positive_midpoint (a:=11670036480) (b:=11670773760) (c:=11671265280) (lo:=527330914) (mid:=527362738) (hi:=527383978) (u:=31824) (v:=21240) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670528000=527352185 :=
  positive_midpoint (a:=11670036480) (b:=11670528000) (c:=11670773760) (lo:=527330914) (mid:=527352185) (hi:=527362738) (u:=21271) (v:=10553) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670282240=527341543 :=
  positive_midpoint (a:=11670036480) (b:=11670282240) (c:=11670528000) (lo:=527330914) (mid:=527341543) (hi:=527352185) (u:=10629) (v:=10642) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670159360=527336243 :=
  positive_midpoint (a:=11670036480) (b:=11670159360) (c:=11670282240) (lo:=527330914) (mid:=527336243) (hi:=527341543) (u:=5329) (v:=5300) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670405120=527346864 :=
  positive_midpoint (a:=11670282240) (b:=11670405120) (c:=11670528000) (lo:=527341543) (mid:=527346864) (hi:=527352185) (u:=5321) (v:=5321) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670650880=527357493 :=
  positive_midpoint (a:=11670528000) (b:=11670650880) (c:=11670773760) (lo:=527352185) (mid:=527357493) (hi:=527362738) (u:=5308) (v:=5245) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670613280=527355862 :=
  positive_midpoint (a:=11670528000) (b:=11670613280) (c:=11670650880) (lo:=527352185) (mid:=527355862) (hi:=527357493) (u:=3677) (v:=1631) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670695002=527359398 :=
  positive_midpoint (a:=11670650880) (b:=11670695002) (c:=11670773760) (lo:=527357493) (mid:=527359398) (hi:=527362738) (u:=1905) (v:=3340) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11671019520=527373323 :=
  positive_midpoint (a:=11670773760) (b:=11671019520) (c:=11671265280) (lo:=527362738) (mid:=527373323) (hi:=527383978) (u:=10585) (v:=10655) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670896640=527368034 :=
  positive_midpoint (a:=11670773760) (b:=11670896640) (c:=11671019520) (lo:=527362738) (mid:=527368034) (hi:=527373323) (u:=5296) (v:=5289) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670776726=527362865 :=
  positive_midpoint (a:=11670773760) (b:=11670776726) (c:=11670896640) (lo:=527362738) (mid:=527362865) (hi:=527368034) (u:=127) (v:=5169) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11670912934=527368740 :=
  positive_midpoint (a:=11670896640) (b:=11670912934) (c:=11671019520) (lo:=527368034) (mid:=527368740) (hi:=527373323) (u:=706) (v:=4583) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11671158118=527379332 :=
  positive_midpoint (a:=11671019520) (b:=11671158118) (c:=11671265280) (lo:=527373323) (mid:=527379332) (hi:=527383978) (u:=6009) (v:=4646) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11671142400=527378651 :=
  positive_midpoint (a:=11671019520) (b:=11671142400) (c:=11671158118) (lo:=527373323) (mid:=527378651) (hi:=527379332) (u:=5328) (v:=681) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11671185361=527380544 :=
  positive_midpoint (a:=11671158118) (b:=11671185361) (c:=11671265280) (lo:=527379332) (mid:=527380544) (hi:=527383978) (u:=1212) (v:=3434) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank857107FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11667154742:ℕ).primeCounting=527206549 := c3 h0 h1
theorem rank857099FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11667263641:ℕ).primeCounting=527211259 := c5 h0 h1
theorem rank857083FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11667481445:ℕ).primeCounting=527220654 := c8 h0 h1
theorem rank857081FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11667508671:ℕ).primeCounting=527221794 := c9 h0 h1
theorem rank857069FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11667672031:ℕ).primeCounting=527228828 := c11 h0 h1
theorem rank857053FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11667889850:ℕ).primeCounting=527238277 := c14 h0 h1
theorem rank857047FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11667971534:ℕ).primeCounting=527241813 := c16 h0 h1
theorem rank857039FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11668080449:ℕ).primeCounting=527246586 := c18 h0 h1
theorem rank857029FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11668216594:ℕ).primeCounting=527252538 := c20 h0 h1
theorem rank857027FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11668243824:ℕ).primeCounting=527253707 := c21 h0 h1
theorem rank857011FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11668461665:ℕ).primeCounting=527263058 := c24 h0 h1
theorem rank857009FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11668488895:ℕ).primeCounting=527264281 := c25 h0 h1
theorem rank856993FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11668706745:ℕ).primeCounting=527273693 := c28 h0 h1
theorem rank856969FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669033535:ℕ).primeCounting=527287703 := c31 h0 h1
theorem rank856949FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669305874:ℕ).primeCounting=527299444 := c35 h0 h1
theorem rank856943FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669387578:ℕ).primeCounting=527302966 := c36 h0 h1
theorem rank856939FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669442048:ℕ).primeCounting=527305320 := c38 h0 h1
theorem rank856927FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669605462:ℕ).primeCounting=527312352 := c40 h0 h1
theorem rank856909FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669850590:ℕ).primeCounting=527322861 := c43 h0 h1
theorem rank856903FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669932302:ℕ).primeCounting=527326389 := c45 h0 h1
theorem rank856901FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11669959540:ℕ).primeCounting=527327567 := c46 h0 h1
theorem rank856897FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11670014015:ℕ).primeCounting=527329952 := c47 h0 h1
theorem rank856853FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11670613279:ℕ).primeCounting=527355862 := c53 h0 h1
theorem rank856847FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11670695001:ℕ).primeCounting=527359398 := c55 h0 h1
theorem rank856841FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11670776725:ℕ).primeCounting=527362865 := c57 h0 h1
theorem rank856831FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11670912933:ℕ).primeCounting=527368740 := c59 h0 h1
theorem rank856813FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11671158117:ℕ).primeCounting=527379332 := c62 h0 h1
theorem rank856811FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11671185360:ℕ).primeCounting=527380544 := c63 h0 h1
end ConfirmedCensus11666841600To11729756160
