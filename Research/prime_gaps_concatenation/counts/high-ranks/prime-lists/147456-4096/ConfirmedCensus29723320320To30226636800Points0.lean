module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29723320320To30226636800Boundaries
import ConfirmedCensus29723320320To30226636800Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29723320320To30226636800
theorem c32 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726883840=1288682489 :=
  positive_midpoint (a:=29723320320) (b:=29726883840) (c:=29730570240) (lo:=1288534671) (mid:=1288682489) (hi:=1288835648) (u:=147818) (v:=153159) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725163520=1288611125 :=
  positive_midpoint (a:=29723320320) (b:=29725163520) (c:=29726883840) (lo:=1288534671) (mid:=1288611125) (hi:=1288682489) (u:=76454) (v:=71364) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724303360=1288575387 :=
  positive_midpoint (a:=29723320320) (b:=29724303360) (c:=29725163520) (lo:=1288534671) (mid:=1288575387) (hi:=1288611125) (u:=40716) (v:=35738) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29723811840=1288554928 :=
  positive_midpoint (a:=29723320320) (b:=29723811840) (c:=29724303360) (lo:=1288534671) (mid:=1288554928) (hi:=1288575387) (u:=20257) (v:=20459) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29723566080=1288544829 :=
  positive_midpoint (a:=29723320320) (b:=29723566080) (c:=29723811840) (lo:=1288534671) (mid:=1288544829) (hi:=1288554928) (u:=10158) (v:=10099) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29723443200=1288539712 :=
  positive_midpoint (a:=29723320320) (b:=29723443200) (c:=29723566080) (lo:=1288534671) (mid:=1288539712) (hi:=1288544829) (u:=5041) (v:=5117) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29723688960=1288549904 :=
  positive_midpoint (a:=29723566080) (b:=29723688960) (c:=29723811840) (lo:=1288544829) (mid:=1288549904) (hi:=1288554928) (u:=5075) (v:=5024) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724057600=1288565207 :=
  positive_midpoint (a:=29723811840) (b:=29724057600) (c:=29724303360) (lo:=1288554928) (mid:=1288565207) (hi:=1288575387) (u:=10279) (v:=10180) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29723934720=1288560150 :=
  positive_midpoint (a:=29723811840) (b:=29723934720) (c:=29724057600) (lo:=1288554928) (mid:=1288560150) (hi:=1288565207) (u:=5222) (v:=5057) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724180480=1288570295 :=
  positive_midpoint (a:=29724057600) (b:=29724180480) (c:=29724303360) (lo:=1288565207) (mid:=1288570295) (hi:=1288575387) (u:=5088) (v:=5092) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724794880=1288595812 :=
  positive_midpoint (a:=29724303360) (b:=29724794880) (c:=29725163520) (lo:=1288575387) (mid:=1288595812) (hi:=1288611125) (u:=20425) (v:=15313) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724549120=1288585506 :=
  positive_midpoint (a:=29724303360) (b:=29724549120) (c:=29724794880) (lo:=1288575387) (mid:=1288585506) (hi:=1288595812) (u:=10119) (v:=10306) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724426240=1288580448 :=
  positive_midpoint (a:=29724303360) (b:=29724426240) (c:=29724549120) (lo:=1288575387) (mid:=1288580448) (hi:=1288585506) (u:=5061) (v:=5058) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724672000=1288590653 :=
  positive_midpoint (a:=29724549120) (b:=29724672000) (c:=29724794880) (lo:=1288585506) (mid:=1288590653) (hi:=1288595812) (u:=5147) (v:=5159) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724917760=1288600853 :=
  positive_midpoint (a:=29724794880) (b:=29724917760) (c:=29725163520) (lo:=1288595812) (mid:=1288600853) (hi:=1288611125) (u:=5041) (v:=10272) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29724837183=1288597566 :=
  positive_midpoint (a:=29724794880) (b:=29724837183) (c:=29724917760) (lo:=1288595812) (mid:=1288597566) (hi:=1288600853) (u:=1754) (v:=3287) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725040640=1288605991 :=
  positive_midpoint (a:=29724917760) (b:=29725040640) (c:=29725163520) (lo:=1288600853) (mid:=1288605991) (hi:=1288611125) (u:=5138) (v:=5134) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726146560=1288651901 :=
  positive_midpoint (a:=29725163520) (b:=29726146560) (c:=29726883840) (lo:=1288611125) (mid:=1288651901) (hi:=1288682489) (u:=40776) (v:=30588) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725655040=1288631493 :=
  positive_midpoint (a:=29725163520) (b:=29725655040) (c:=29726146560) (lo:=1288611125) (mid:=1288631493) (hi:=1288651901) (u:=20368) (v:=20408) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725409280=1288621288 :=
  positive_midpoint (a:=29725163520) (b:=29725409280) (c:=29725655040) (lo:=1288611125) (mid:=1288621288) (hi:=1288631493) (u:=10163) (v:=10205) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725286400=1288616164 :=
  positive_midpoint (a:=29725163520) (b:=29725286400) (c:=29725409280) (lo:=1288611125) (mid:=1288616164) (hi:=1288621288) (u:=5039) (v:=5124) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725532160=1288626384 :=
  positive_midpoint (a:=29725409280) (b:=29725532160) (c:=29725655040) (lo:=1288621288) (mid:=1288626384) (hi:=1288631493) (u:=5096) (v:=5109) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725900800=1288641689 :=
  positive_midpoint (a:=29725655040) (b:=29725900800) (c:=29726146560) (lo:=1288631493) (mid:=1288641689) (hi:=1288651901) (u:=10196) (v:=10212) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29725777920=1288636564 :=
  positive_midpoint (a:=29725655040) (b:=29725777920) (c:=29725900800) (lo:=1288631493) (mid:=1288636564) (hi:=1288641689) (u:=5071) (v:=5125) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726023680=1288646853 :=
  positive_midpoint (a:=29725900800) (b:=29726023680) (c:=29726146560) (lo:=1288641689) (mid:=1288646853) (hi:=1288651901) (u:=5164) (v:=5048) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726515200=1288667215 :=
  positive_midpoint (a:=29726146560) (b:=29726515200) (c:=29726883840) (lo:=1288651901) (mid:=1288667215) (hi:=1288682489) (u:=15314) (v:=15274) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726269440=1288656968 :=
  positive_midpoint (a:=29726146560) (b:=29726269440) (c:=29726515200) (lo:=1288651901) (mid:=1288656968) (hi:=1288667215) (u:=5067) (v:=10247) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726250955=1288656226 :=
  positive_midpoint (a:=29726146560) (b:=29726250955) (c:=29726269440) (lo:=1288651901) (mid:=1288656226) (hi:=1288656968) (u:=4325) (v:=742) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726392320=1288662081 :=
  positive_midpoint (a:=29726269440) (b:=29726392320) (c:=29726515200) (lo:=1288656968) (mid:=1288662081) (hi:=1288667215) (u:=5113) (v:=5134) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726760960=1288677413 :=
  positive_midpoint (a:=29726515200) (b:=29726760960) (c:=29726883840) (lo:=1288667215) (mid:=1288677413) (hi:=1288682489) (u:=10198) (v:=5076) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726638080=1288672323 :=
  positive_midpoint (a:=29726515200) (b:=29726638080) (c:=29726760960) (lo:=1288667215) (mid:=1288672323) (hi:=1288677413) (u:=5108) (v:=5090) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29726781155=1288678202 :=
  positive_midpoint (a:=29726760960) (b:=29726781155) (c:=29726883840) (lo:=1288677413) (mid:=1288678202) (hi:=1288682489) (u:=789) (v:=4287) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728849920=1288764094 :=
  positive_midpoint (a:=29726883840) (b:=29728849920) (c:=29730570240) (lo:=1288682489) (mid:=1288764094) (hi:=1288835648) (u:=81605) (v:=71554) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727866880=1288723237 :=
  positive_midpoint (a:=29726883840) (b:=29727866880) (c:=29728849920) (lo:=1288682489) (mid:=1288723237) (hi:=1288764094) (u:=40748) (v:=40857) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727375360=1288702884 :=
  positive_midpoint (a:=29726883840) (b:=29727375360) (c:=29727866880) (lo:=1288682489) (mid:=1288702884) (hi:=1288723237) (u:=20395) (v:=20353) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727129600=1288692707 :=
  positive_midpoint (a:=29726883840) (b:=29727129600) (c:=29727375360) (lo:=1288682489) (mid:=1288692707) (hi:=1288702884) (u:=10218) (v:=10177) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727006720=1288687681 :=
  positive_midpoint (a:=29726883840) (b:=29727006720) (c:=29727129600) (lo:=1288682489) (mid:=1288687681) (hi:=1288692707) (u:=5192) (v:=5026) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727252480=1288697831 :=
  positive_midpoint (a:=29727129600) (b:=29727252480) (c:=29727375360) (lo:=1288692707) (mid:=1288697831) (hi:=1288702884) (u:=5124) (v:=5053) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727621120=1288713097 :=
  positive_midpoint (a:=29727375360) (b:=29727621120) (c:=29727866880) (lo:=1288702884) (mid:=1288713097) (hi:=1288723237) (u:=10213) (v:=10140) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727498240=1288707983 :=
  positive_midpoint (a:=29727375360) (b:=29727498240) (c:=29727621120) (lo:=1288702884) (mid:=1288707983) (hi:=1288713097) (u:=5099) (v:=5114) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727744000=1288718170 :=
  positive_midpoint (a:=29727621120) (b:=29727744000) (c:=29727866880) (lo:=1288713097) (mid:=1288718170) (hi:=1288723237) (u:=5073) (v:=5067) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728358400=1288743679 :=
  positive_midpoint (a:=29727866880) (b:=29728358400) (c:=29728849920) (lo:=1288723237) (mid:=1288743679) (hi:=1288764094) (u:=20442) (v:=20415) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728112640=1288733505 :=
  positive_midpoint (a:=29727866880) (b:=29728112640) (c:=29728358400) (lo:=1288723237) (mid:=1288733505) (hi:=1288743679) (u:=10268) (v:=10174) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29727989760=1288728419 :=
  positive_midpoint (a:=29727866880) (b:=29727989760) (c:=29728112640) (lo:=1288723237) (mid:=1288728419) (hi:=1288733505) (u:=5182) (v:=5086) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728235520=1288738534 :=
  positive_midpoint (a:=29728112640) (b:=29728235520) (c:=29728358400) (lo:=1288733505) (mid:=1288738534) (hi:=1288743679) (u:=5029) (v:=5145) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728604160=1288753815 :=
  positive_midpoint (a:=29728358400) (b:=29728604160) (c:=29728849920) (lo:=1288743679) (mid:=1288753815) (hi:=1288764094) (u:=10136) (v:=10279) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728481280=1288748773 :=
  positive_midpoint (a:=29728358400) (b:=29728481280) (c:=29728604160) (lo:=1288743679) (mid:=1288748773) (hi:=1288753815) (u:=5094) (v:=5042) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728727040=1288758927 :=
  positive_midpoint (a:=29728604160) (b:=29728727040) (c:=29728849920) (lo:=1288753815) (mid:=1288758927) (hi:=1288764094) (u:=5112) (v:=5167) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729710080=1288799925 :=
  positive_midpoint (a:=29728849920) (b:=29729710080) (c:=29730570240) (lo:=1288764094) (mid:=1288799925) (hi:=1288835648) (u:=35831) (v:=35723) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729218560=1288779412 :=
  positive_midpoint (a:=29728849920) (b:=29729218560) (c:=29729710080) (lo:=1288764094) (mid:=1288779412) (hi:=1288799925) (u:=15318) (v:=20513) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728972800=1288769168 :=
  positive_midpoint (a:=29728849920) (b:=29728972800) (c:=29729218560) (lo:=1288764094) (mid:=1288769168) (hi:=1288779412) (u:=5074) (v:=10244) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29728902142=1288766214 :=
  positive_midpoint (a:=29728849920) (b:=29728902142) (c:=29728972800) (lo:=1288764094) (mid:=1288766214) (hi:=1288769168) (u:=2120) (v:=2954) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729095680=1288774268 :=
  positive_midpoint (a:=29728972800) (b:=29729095680) (c:=29729218560) (lo:=1288769168) (mid:=1288774268) (hi:=1288779412) (u:=5100) (v:=5144) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729464320=1288789673 :=
  positive_midpoint (a:=29729218560) (b:=29729464320) (c:=29729710080) (lo:=1288779412) (mid:=1288789673) (hi:=1288799925) (u:=10261) (v:=10252) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729341440=1288784500 :=
  positive_midpoint (a:=29729218560) (b:=29729341440) (c:=29729464320) (lo:=1288779412) (mid:=1288784500) (hi:=1288789673) (u:=5088) (v:=5173) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729587200=1288794791 :=
  positive_midpoint (a:=29729464320) (b:=29729587200) (c:=29729710080) (lo:=1288789673) (mid:=1288794791) (hi:=1288799925) (u:=5118) (v:=5134) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29730078720=1288815270 :=
  positive_midpoint (a:=29729710080) (b:=29730078720) (c:=29730570240) (lo:=1288799925) (mid:=1288815270) (hi:=1288835648) (u:=15345) (v:=20378) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729955840=1288810179 :=
  positive_midpoint (a:=29729710080) (b:=29729955840) (c:=29730078720) (lo:=1288799925) (mid:=1288810179) (hi:=1288815270) (u:=10254) (v:=5091) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729832960=1288805015 :=
  positive_midpoint (a:=29729710080) (b:=29729832960) (c:=29729955840) (lo:=1288799925) (mid:=1288805015) (hi:=1288810179) (u:=5090) (v:=5164) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29729962749=1288810455 :=
  positive_midpoint (a:=29729955840) (b:=29729962749) (c:=29730078720) (lo:=1288810179) (mid:=1288810455) (hi:=1288815270) (u:=276) (v:=4815) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29730324480=1288825406 :=
  positive_midpoint (a:=29730078720) (b:=29730324480) (c:=29730570240) (lo:=1288815270) (mid:=1288825406) (hi:=1288835648) (u:=10136) (v:=10242) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29730201600=1288820318 :=
  positive_midpoint (a:=29730078720) (b:=29730201600) (c:=29730324480) (lo:=1288815270) (mid:=1288820318) (hi:=1288825406) (u:=5048) (v:=5088) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29730447360=1288830487 :=
  positive_midpoint (a:=29730324480) (b:=29730447360) (c:=29730570240) (lo:=1288825406) (mid:=1288830487) (hi:=1288835648) (u:=5081) (v:=5161) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank336419FromCounts (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : (29724837182:ℕ).primeCounting=1288597566 := c13 h0 h1
theorem rank336403FromCounts (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : (29726250954:ℕ).primeCounting=1288656226 := c25 h0 h1
theorem rank336397FromCounts (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : (29726781154:ℕ).primeCounting=1288678202 := c31 h0 h1
theorem rank336373FromCounts (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : (29728902141:ℕ).primeCounting=1288766214 := c49 h0 h1
theorem rank336361FromCounts (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : (29729962748:ℕ).primeCounting=1288810455 := c59 h0 h1
end ConfirmedCensus29723320320To30226636800
