module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43312865280To43816181760Boundaries
import ConfirmedCensus43312865280To43816181760Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43312865280To43816181760
theorem c32 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316428800=1847579864 :=
  positive_midpoint (a:=43312865280) (b:=43316428800) (c:=43320238080) (lo:=1847434448) (mid:=1847579864) (hi:=1847735462) (u:=145416) (v:=155598) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314708480=1847509458 :=
  positive_midpoint (a:=43312865280) (b:=43314708480) (c:=43316428800) (lo:=1847434448) (mid:=1847509458) (hi:=1847579864) (u:=75010) (v:=70406) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313848320=1847474442 :=
  positive_midpoint (a:=43312865280) (b:=43313848320) (c:=43314708480) (lo:=1847434448) (mid:=1847474442) (hi:=1847509458) (u:=39994) (v:=35016) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313356800=1847454524 :=
  positive_midpoint (a:=43312865280) (b:=43313356800) (c:=43313848320) (lo:=1847434448) (mid:=1847454524) (hi:=1847474442) (u:=20076) (v:=19918) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313111040=1847444523 :=
  positive_midpoint (a:=43312865280) (b:=43313111040) (c:=43313356800) (lo:=1847434448) (mid:=1847444523) (hi:=1847454524) (u:=10075) (v:=10001) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43312988160=1847439491 :=
  positive_midpoint (a:=43312865280) (b:=43312988160) (c:=43313111040) (lo:=1847434448) (mid:=1847439491) (hi:=1847444523) (u:=5043) (v:=5032) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313233920=1847449476 :=
  positive_midpoint (a:=43313111040) (b:=43313233920) (c:=43313356800) (lo:=1847444523) (mid:=1847449476) (hi:=1847454524) (u:=4953) (v:=5048) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313602560=1847464432 :=
  positive_midpoint (a:=43313356800) (b:=43313602560) (c:=43313848320) (lo:=1847454524) (mid:=1847464432) (hi:=1847474442) (u:=9908) (v:=10010) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313479680=1847459441 :=
  positive_midpoint (a:=43313356800) (b:=43313479680) (c:=43313602560) (lo:=1847454524) (mid:=1847459441) (hi:=1847464432) (u:=4917) (v:=4991) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313725440=1847469461 :=
  positive_midpoint (a:=43313602560) (b:=43313725440) (c:=43313848320) (lo:=1847464432) (mid:=1847469461) (hi:=1847474442) (u:=5029) (v:=4981) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314216960=1847489462 :=
  positive_midpoint (a:=43313848320) (b:=43314216960) (c:=43314708480) (lo:=1847474442) (mid:=1847489462) (hi:=1847509458) (u:=15020) (v:=19996) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313971200=1847479449 :=
  positive_midpoint (a:=43313848320) (b:=43313971200) (c:=43314216960) (lo:=1847474442) (mid:=1847479449) (hi:=1847489462) (u:=5007) (v:=10013) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43313856536=1847474784 :=
  positive_midpoint (a:=43313848320) (b:=43313856536) (c:=43313971200) (lo:=1847474442) (mid:=1847474784) (hi:=1847479449) (u:=342) (v:=4665) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314094080=1847484489 :=
  positive_midpoint (a:=43313971200) (b:=43314094080) (c:=43314216960) (lo:=1847479449) (mid:=1847484489) (hi:=1847489462) (u:=5040) (v:=4973) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314462720=1847499543 :=
  positive_midpoint (a:=43314216960) (b:=43314462720) (c:=43314708480) (lo:=1847489462) (mid:=1847499543) (hi:=1847509458) (u:=10081) (v:=9915) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314339840=1847494507 :=
  positive_midpoint (a:=43314216960) (b:=43314339840) (c:=43314462720) (lo:=1847489462) (mid:=1847494507) (hi:=1847499543) (u:=5045) (v:=5036) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314585600=1847504486 :=
  positive_midpoint (a:=43314462720) (b:=43314585600) (c:=43314708480) (lo:=1847499543) (mid:=1847504486) (hi:=1847509458) (u:=4943) (v:=4972) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315691520=1847549620 :=
  positive_midpoint (a:=43314708480) (b:=43315691520) (c:=43316428800) (lo:=1847509458) (mid:=1847549620) (hi:=1847579864) (u:=40162) (v:=30244) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315200000=1847529511 :=
  positive_midpoint (a:=43314708480) (b:=43315200000) (c:=43315691520) (lo:=1847509458) (mid:=1847529511) (hi:=1847549620) (u:=20053) (v:=20109) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314954240=1847519484 :=
  positive_midpoint (a:=43314708480) (b:=43314954240) (c:=43315200000) (lo:=1847509458) (mid:=1847519484) (hi:=1847529511) (u:=10026) (v:=10027) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43314831360=1847514453 :=
  positive_midpoint (a:=43314708480) (b:=43314831360) (c:=43314954240) (lo:=1847509458) (mid:=1847514453) (hi:=1847519484) (u:=4995) (v:=5031) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315077120=1847524451 :=
  positive_midpoint (a:=43314954240) (b:=43315077120) (c:=43315200000) (lo:=1847519484) (mid:=1847524451) (hi:=1847529511) (u:=4967) (v:=5060) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315445760=1847539582 :=
  positive_midpoint (a:=43315200000) (b:=43315445760) (c:=43315691520) (lo:=1847529511) (mid:=1847539582) (hi:=1847549620) (u:=10071) (v:=10038) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315322880=1847534539 :=
  positive_midpoint (a:=43315200000) (b:=43315322880) (c:=43315445760) (lo:=1847529511) (mid:=1847534539) (hi:=1847539582) (u:=5028) (v:=5043) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315568640=1847544639 :=
  positive_midpoint (a:=43315445760) (b:=43315568640) (c:=43315691520) (lo:=1847539582) (mid:=1847544639) (hi:=1847549620) (u:=5057) (v:=4981) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316060160=1847564685 :=
  positive_midpoint (a:=43315691520) (b:=43316060160) (c:=43316428800) (lo:=1847549620) (mid:=1847564685) (hi:=1847579864) (u:=15065) (v:=15179) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315814400=1847554721 :=
  positive_midpoint (a:=43315691520) (b:=43315814400) (c:=43316060160) (lo:=1847549620) (mid:=1847554721) (hi:=1847564685) (u:=5101) (v:=9964) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315732708=1847551341 :=
  positive_midpoint (a:=43315691520) (b:=43315732708) (c:=43315814400) (lo:=1847549620) (mid:=1847551341) (hi:=1847554721) (u:=1721) (v:=3380) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43315937280=1847559677 :=
  positive_midpoint (a:=43315814400) (b:=43315937280) (c:=43316060160) (lo:=1847554721) (mid:=1847559677) (hi:=1847564685) (u:=4956) (v:=5008) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316183040=1847569758 :=
  positive_midpoint (a:=43316060160) (b:=43316183040) (c:=43316428800) (lo:=1847564685) (mid:=1847569758) (hi:=1847579864) (u:=5073) (v:=10106) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316107962=1847566696 :=
  positive_midpoint (a:=43316060160) (b:=43316107962) (c:=43316183040) (lo:=1847564685) (mid:=1847566696) (hi:=1847569758) (u:=2011) (v:=3062) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316305920=1847574779 :=
  positive_midpoint (a:=43316183040) (b:=43316305920) (c:=43316428800) (lo:=1847569758) (mid:=1847574779) (hi:=1847579864) (u:=5021) (v:=5085) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318359621=1847658771 :=
  positive_midpoint (a:=43316428800) (b:=43318359621) (c:=43320238080) (lo:=1847579864) (mid:=1847658771) (hi:=1847735462) (u:=78907) (v:=76691) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317411840=1847620009 :=
  positive_midpoint (a:=43316428800) (b:=43317411840) (c:=43318359621) (lo:=1847579864) (mid:=1847620009) (hi:=1847658771) (u:=40145) (v:=38762) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316920320=1847599901 :=
  positive_midpoint (a:=43316428800) (b:=43316920320) (c:=43317411840) (lo:=1847579864) (mid:=1847599901) (hi:=1847620009) (u:=20037) (v:=20108) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316674560=1847589893 :=
  positive_midpoint (a:=43316428800) (b:=43316674560) (c:=43316920320) (lo:=1847579864) (mid:=1847589893) (hi:=1847599901) (u:=10029) (v:=10008) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316551680=1847584843 :=
  positive_midpoint (a:=43316428800) (b:=43316551680) (c:=43316674560) (lo:=1847579864) (mid:=1847584843) (hi:=1847589893) (u:=4979) (v:=5050) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43316797440=1847594903 :=
  positive_midpoint (a:=43316674560) (b:=43316797440) (c:=43316920320) (lo:=1847589893) (mid:=1847594903) (hi:=1847599901) (u:=5010) (v:=4998) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317166080=1847610010 :=
  positive_midpoint (a:=43316920320) (b:=43317166080) (c:=43317411840) (lo:=1847599901) (mid:=1847610010) (hi:=1847620009) (u:=10109) (v:=9999) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317043200=1847604956 :=
  positive_midpoint (a:=43316920320) (b:=43317043200) (c:=43317166080) (lo:=1847599901) (mid:=1847604956) (hi:=1847610010) (u:=5055) (v:=5054) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317288960=1847614972 :=
  positive_midpoint (a:=43317166080) (b:=43317288960) (c:=43317411840) (lo:=1847610010) (mid:=1847614972) (hi:=1847620009) (u:=4962) (v:=5037) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317903360=1847640087 :=
  positive_midpoint (a:=43317411840) (b:=43317903360) (c:=43318359621) (lo:=1847620009) (mid:=1847640087) (hi:=1847658771) (u:=20078) (v:=18684) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317657600=1847630044 :=
  positive_midpoint (a:=43317411840) (b:=43317657600) (c:=43317903360) (lo:=1847620009) (mid:=1847630044) (hi:=1847640087) (u:=10035) (v:=10043) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317534720=1847624980 :=
  positive_midpoint (a:=43317411840) (b:=43317534720) (c:=43317657600) (lo:=1847620009) (mid:=1847624980) (hi:=1847630044) (u:=4971) (v:=5064) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43317780480=1847635043 :=
  positive_midpoint (a:=43317657600) (b:=43317780480) (c:=43317903360) (lo:=1847630044) (mid:=1847635043) (hi:=1847640087) (u:=4999) (v:=5044) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318149120=1847650122 :=
  positive_midpoint (a:=43317903360) (b:=43318149120) (c:=43318359621) (lo:=1847640087) (mid:=1847650122) (hi:=1847658771) (u:=10035) (v:=8649) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318026240=1847645122 :=
  positive_midpoint (a:=43317903360) (b:=43318026240) (c:=43318149120) (lo:=1847640087) (mid:=1847645122) (hi:=1847650122) (u:=5035) (v:=5000) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318272000=1847655125 :=
  positive_midpoint (a:=43318149120) (b:=43318272000) (c:=43318359621) (lo:=1847650122) (mid:=1847655125) (hi:=1847658771) (u:=5003) (v:=3646) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319255040=1847695394 :=
  positive_midpoint (a:=43318359621) (b:=43319255040) (c:=43320238080) (lo:=1847658771) (mid:=1847695394) (hi:=1847735462) (u:=36623) (v:=40068) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318763520=1847675239 :=
  positive_midpoint (a:=43318359621) (b:=43318763520) (c:=43319255040) (lo:=1847658771) (mid:=1847675239) (hi:=1847695394) (u:=16468) (v:=20155) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318517760=1847665139 :=
  positive_midpoint (a:=43318359621) (b:=43318517760) (c:=43318763520) (lo:=1847658771) (mid:=1847665139) (hi:=1847675239) (u:=6368) (v:=10100) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318394880=1847660212 :=
  positive_midpoint (a:=43318359621) (b:=43318394880) (c:=43318517760) (lo:=1847658771) (mid:=1847660212) (hi:=1847665139) (u:=1441) (v:=4927) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318640640=1847670134 :=
  positive_midpoint (a:=43318517760) (b:=43318640640) (c:=43318763520) (lo:=1847665139) (mid:=1847670134) (hi:=1847675239) (u:=4995) (v:=5105) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319009280=1847685298 :=
  positive_midpoint (a:=43318763520) (b:=43319009280) (c:=43319255040) (lo:=1847675239) (mid:=1847685298) (hi:=1847695394) (u:=10059) (v:=10096) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43318886400=1847680319 :=
  positive_midpoint (a:=43318763520) (b:=43318886400) (c:=43319009280) (lo:=1847675239) (mid:=1847680319) (hi:=1847685298) (u:=5080) (v:=4979) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319132160=1847690394 :=
  positive_midpoint (a:=43319009280) (b:=43319132160) (c:=43319255040) (lo:=1847685298) (mid:=1847690394) (hi:=1847695394) (u:=5096) (v:=5000) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319746560=1847715466 :=
  positive_midpoint (a:=43319255040) (b:=43319746560) (c:=43320238080) (lo:=1847695394) (mid:=1847715466) (hi:=1847735462) (u:=20072) (v:=19996) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319500800=1847705422 :=
  positive_midpoint (a:=43319255040) (b:=43319500800) (c:=43319746560) (lo:=1847695394) (mid:=1847705422) (hi:=1847715466) (u:=10028) (v:=10044) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319377920=1847700295 :=
  positive_midpoint (a:=43319255040) (b:=43319377920) (c:=43319500800) (lo:=1847695394) (mid:=1847700295) (hi:=1847705422) (u:=4901) (v:=5127) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319623680=1847710453 :=
  positive_midpoint (a:=43319500800) (b:=43319623680) (c:=43319746560) (lo:=1847705422) (mid:=1847710453) (hi:=1847715466) (u:=5031) (v:=5013) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319992320=1847725427 :=
  positive_midpoint (a:=43319746560) (b:=43319992320) (c:=43320238080) (lo:=1847715466) (mid:=1847725427) (hi:=1847735462) (u:=9961) (v:=10035) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43319869440=1847720439 :=
  positive_midpoint (a:=43319746560) (b:=43319869440) (c:=43319992320) (lo:=1847715466) (mid:=1847720439) (hi:=1847725427) (u:=4973) (v:=4988) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320115200=1847730477 :=
  positive_midpoint (a:=43319992320) (b:=43320115200) (c:=43320238080) (lo:=1847725427) (mid:=1847730477) (hi:=1847735462) (u:=5050) (v:=4985) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank230873FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43313856535:ℕ).primeCounting=1847474784 := c9 h0 h1
theorem rank230863FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43315732707:ℕ).primeCounting=1847551341 := c25 h0 h1
theorem rank230861FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43316107961:ℕ).primeCounting=1847566696 := c29 h0 h1
theorem rank230849FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43318359620:ℕ).primeCounting=1847658771 := c48 h0 h1
end ConfirmedCensus43312865280To43816181760
