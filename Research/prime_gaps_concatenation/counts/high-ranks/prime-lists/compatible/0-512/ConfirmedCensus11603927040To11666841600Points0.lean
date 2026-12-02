module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11603927040To11666841600Boundaries
import ConfirmedCensus11603927040To11666841600Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11603927040To11666841600
theorem c32 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606327306=524582319 :=
  positive_midpoint (a:=11603927040) (b:=11606327306) (c:=11608596480) (lo:=524478884) (mid:=524582319) (hi:=524680043) (u:=103435) (v:=97724) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605032960=524526792 :=
  positive_midpoint (a:=11603927040) (b:=11605032960) (c:=11606327306) (lo:=524478884) (mid:=524526792) (hi:=524582319) (u:=47908) (v:=55527) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604522515=524504566 :=
  positive_midpoint (a:=11603927040) (b:=11604522515) (c:=11605032960) (lo:=524478884) (mid:=524504566) (hi:=524526792) (u:=25682) (v:=22226) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604295680=524494758 :=
  positive_midpoint (a:=11603927040) (b:=11604295680) (c:=11604522515) (lo:=524478884) (mid:=524494758) (hi:=524504566) (u:=15874) (v:=9808) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604145465=524488248 :=
  positive_midpoint (a:=11603927040) (b:=11604145465) (c:=11604295680) (lo:=524478884) (mid:=524488248) (hi:=524494758) (u:=9364) (v:=6510) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604049920=524484184 :=
  positive_midpoint (a:=11603927040) (b:=11604049920) (c:=11604145465) (lo:=524478884) (mid:=524484184) (hi:=524488248) (u:=5300) (v:=4064) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604172800=524489427 :=
  positive_midpoint (a:=11604145465) (b:=11604172800) (c:=11604295680) (lo:=524488248) (mid:=524489427) (hi:=524494758) (u:=1179) (v:=5331) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604418560=524500064 :=
  positive_midpoint (a:=11604295680) (b:=11604418560) (c:=11604522515) (lo:=524494758) (mid:=524500064) (hi:=524504566) (u:=5306) (v:=4502) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604387852=524498776 :=
  positive_midpoint (a:=11604295680) (b:=11604387852) (c:=11604418560) (lo:=524494758) (mid:=524498776) (hi:=524500064) (u:=4018) (v:=1288) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604441717=524501057 :=
  positive_midpoint (a:=11604418560) (b:=11604441717) (c:=11604522515) (lo:=524500064) (mid:=524501057) (hi:=524504566) (u:=993) (v:=3509) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604787200=524516091 :=
  positive_midpoint (a:=11604522515) (b:=11604787200) (c:=11605032960) (lo:=524504566) (mid:=524516091) (hi:=524526792) (u:=11525) (v:=10701) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604664320=524510713 :=
  positive_midpoint (a:=11604522515) (b:=11604664320) (c:=11604787200) (lo:=524504566) (mid:=524510713) (hi:=524516091) (u:=6147) (v:=5378) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604541440=524505410 :=
  positive_midpoint (a:=11604522515) (b:=11604541440) (c:=11604664320) (lo:=524504566) (mid:=524505410) (hi:=524510713) (u:=844) (v:=5303) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604711049=524512770 :=
  positive_midpoint (a:=11604664320) (b:=11604711049) (c:=11604787200) (lo:=524510713) (mid:=524512770) (hi:=524516091) (u:=2057) (v:=3321) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604926524=524522100 :=
  positive_midpoint (a:=11604787200) (b:=11604926524) (c:=11605032960) (lo:=524516091) (mid:=524522100) (hi:=524526792) (u:=6009) (v:=4692) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604910080=524521383 :=
  positive_midpoint (a:=11604787200) (b:=11604910080) (c:=11604926524) (lo:=524516091) (mid:=524521383) (hi:=524522100) (u:=5292) (v:=717) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11604953459=524523311 :=
  positive_midpoint (a:=11604926524) (b:=11604953459) (c:=11605032960) (lo:=524522100) (mid:=524523311) (hi:=524526792) (u:=1211) (v:=3481) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605680749=524554603 :=
  positive_midpoint (a:=11605032960) (b:=11605680749) (c:=11606327306) (lo:=524526792) (mid:=524554603) (hi:=524582319) (u:=27811) (v:=27716) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605401600=524542514 :=
  positive_midpoint (a:=11605032960) (b:=11605401600) (c:=11605680749) (lo:=524526792) (mid:=524542514) (hi:=524554603) (u:=15722) (v:=12089) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605155840=524532007 :=
  positive_midpoint (a:=11605032960) (b:=11605155840) (c:=11605401600) (lo:=524526792) (mid:=524532007) (hi:=524542514) (u:=5215) (v:=10507) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605088135=524529133 :=
  positive_midpoint (a:=11605032960) (b:=11605088135) (c:=11605155840) (lo:=524526792) (mid:=524529133) (hi:=524532007) (u:=2341) (v:=2874) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605278720=524537266 :=
  positive_midpoint (a:=11605155840) (b:=11605278720) (c:=11605401600) (lo:=524532007) (mid:=524537266) (hi:=524542514) (u:=5259) (v:=5248) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605524480=524547892 :=
  positive_midpoint (a:=11605401600) (b:=11605524480) (c:=11605680749) (lo:=524542514) (mid:=524547892) (hi:=524554603) (u:=5378) (v:=6711) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605519121=524547638 :=
  positive_midpoint (a:=11605401600) (b:=11605519121) (c:=11605524480) (lo:=524542514) (mid:=524547638) (hi:=524547892) (u:=5124) (v:=254) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605647360=524553171 :=
  positive_midpoint (a:=11605524480) (b:=11605647360) (c:=11605680749) (lo:=524547892) (mid:=524553171) (hi:=524554603) (u:=5279) (v:=1432) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606084839=524571932 :=
  positive_midpoint (a:=11605680749) (b:=11606084839) (c:=11606327306) (lo:=524554603) (mid:=524571932) (hi:=524582319) (u:=17329) (v:=10387) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605893120=524563656 :=
  positive_midpoint (a:=11605680749) (b:=11605893120) (c:=11606084839) (lo:=524554603) (mid:=524563656) (hi:=524571932) (u:=9053) (v:=8276) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11605770240=524558431 :=
  positive_midpoint (a:=11605680749) (b:=11605770240) (c:=11605893120) (lo:=524554603) (mid:=524558431) (hi:=524563656) (u:=3828) (v:=5225) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606016000=524568974 :=
  positive_midpoint (a:=11605893120) (b:=11606016000) (c:=11606084839) (lo:=524563656) (mid:=524568974) (hi:=524571932) (u:=5318) (v:=2958) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606138880=524574271 :=
  positive_midpoint (a:=11606084839) (b:=11606138880) (c:=11606327306) (lo:=524571932) (mid:=524574271) (hi:=524582319) (u:=2339) (v:=8048) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606138719=524574268 :=
  positive_midpoint (a:=11606084839) (b:=11606138719) (c:=11606138880) (lo:=524571932) (mid:=524574268) (hi:=524574271) (u:=2336) (v:=3) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606261760=524579515 :=
  positive_midpoint (a:=11606138880) (b:=11606261760) (c:=11606327306) (lo:=524574271) (mid:=524579515) (hi:=524582319) (u:=5244) (v:=2804) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607367680=524627037 :=
  positive_midpoint (a:=11606327306) (b:=11607367680) (c:=11608596480) (lo:=524582319) (mid:=524627037) (hi:=524680043) (u:=44718) (v:=53006) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606866158=524605629 :=
  positive_midpoint (a:=11606327306) (b:=11606866158) (c:=11607367680) (lo:=524582319) (mid:=524605629) (hi:=524627037) (u:=23310) (v:=21408) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606630400=524595385 :=
  positive_midpoint (a:=11606327306) (b:=11606630400) (c:=11606866158) (lo:=524582319) (mid:=524595385) (hi:=524605629) (u:=13066) (v:=10244) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606462014=524588162 :=
  positive_midpoint (a:=11606327306) (b:=11606462014) (c:=11606630400) (lo:=524582319) (mid:=524588162) (hi:=524595385) (u:=5843) (v:=7223) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606384640=524584777 :=
  positive_midpoint (a:=11606327306) (b:=11606384640) (c:=11606462014) (lo:=524582319) (mid:=524584777) (hi:=524588162) (u:=2458) (v:=3385) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606507520=524590091 :=
  positive_midpoint (a:=11606462014) (b:=11606507520) (c:=11606630400) (lo:=524588162) (mid:=524590091) (hi:=524595385) (u:=1929) (v:=5294) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606753280=524600751 :=
  positive_midpoint (a:=11606630400) (b:=11606753280) (c:=11606866158) (lo:=524595385) (mid:=524600751) (hi:=524605629) (u:=5366) (v:=4878) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606704497=524598633 :=
  positive_midpoint (a:=11606630400) (b:=11606704497) (c:=11606753280) (lo:=524595385) (mid:=524598633) (hi:=524600751) (u:=3248) (v:=2118) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606812271=524603286 :=
  positive_midpoint (a:=11606753280) (b:=11606812271) (c:=11606866158) (lo:=524600751) (mid:=524603286) (hi:=524605629) (u:=2535) (v:=2343) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607027824=524612554 :=
  positive_midpoint (a:=11606866158) (b:=11607027824) (c:=11607367680) (lo:=524605629) (mid:=524612554) (hi:=524627037) (u:=6925) (v:=14483) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606973935=524610241 :=
  positive_midpoint (a:=11606866158) (b:=11606973935) (c:=11607027824) (lo:=524605629) (mid:=524610241) (hi:=524612554) (u:=4612) (v:=2313) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606876160=524606074 :=
  positive_midpoint (a:=11606866158) (b:=11606876160) (c:=11606973935) (lo:=524605629) (mid:=524606074) (hi:=524610241) (u:=445) (v:=4167) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11606999040=524611356 :=
  positive_midpoint (a:=11606973935) (b:=11606999040) (c:=11607027824) (lo:=524610241) (mid:=524611356) (hi:=524612554) (u:=1115) (v:=1198) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607121920=524616568 :=
  positive_midpoint (a:=11607027824) (b:=11607121920) (c:=11607367680) (lo:=524612554) (mid:=524616568) (hi:=524627037) (u:=4014) (v:=10469) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607108658=524616010 :=
  positive_midpoint (a:=11607027824) (b:=11607108658) (c:=11607121920) (lo:=524612554) (mid:=524616010) (hi:=524616568) (u:=3456) (v:=558) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607244800=524621805 :=
  positive_midpoint (a:=11607121920) (b:=11607244800) (c:=11607367680) (lo:=524616568) (mid:=524621805) (hi:=524627037) (u:=5237) (v:=5232) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607982080=524653553 :=
  positive_midpoint (a:=11607367680) (b:=11607982080) (c:=11608596480) (lo:=524627037) (mid:=524653553) (hi:=524680043) (u:=26516) (v:=26490) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607736320=524642846 :=
  positive_midpoint (a:=11607367680) (b:=11607736320) (c:=11607982080) (lo:=524627037) (mid:=524642846) (hi:=524653553) (u:=15809) (v:=10707) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607613440=524637576 :=
  positive_midpoint (a:=11607367680) (b:=11607613440) (c:=11607736320) (lo:=524627037) (mid:=524637576) (hi:=524642846) (u:=10539) (v:=5270) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607490560=524632334 :=
  positive_midpoint (a:=11607367680) (b:=11607490560) (c:=11607613440) (lo:=524627037) (mid:=524632334) (hi:=524637576) (u:=5297) (v:=5242) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607674531=524640218 :=
  positive_midpoint (a:=11607613440) (b:=11607674531) (c:=11607736320) (lo:=524637576) (mid:=524640218) (hi:=524642846) (u:=2642) (v:=2628) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607782322=524644838 :=
  positive_midpoint (a:=11607736320) (b:=11607782322) (c:=11607982080) (lo:=524642846) (mid:=524644838) (hi:=524653553) (u:=1992) (v:=8715) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607755374=524643656 :=
  positive_midpoint (a:=11607736320) (b:=11607755374) (c:=11607782322) (lo:=524642846) (mid:=524643656) (hi:=524644838) (u:=810) (v:=1182) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11607859200=524648219 :=
  positive_midpoint (a:=11607782322) (b:=11607859200) (c:=11607982080) (lo:=524644838) (mid:=524648219) (hi:=524653553) (u:=3381) (v:=5334) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608473600=524674762 :=
  positive_midpoint (a:=11607982080) (b:=11608473600) (c:=11608596480) (lo:=524653553) (mid:=524674762) (hi:=524680043) (u:=21209) (v:=5281) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608227840=524664074 :=
  positive_midpoint (a:=11607982080) (b:=11608227840) (c:=11608473600) (lo:=524653553) (mid:=524664074) (hi:=524674762) (u:=10521) (v:=10688) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608104960=524658765 :=
  positive_midpoint (a:=11607982080) (b:=11608104960) (c:=11608227840) (lo:=524653553) (mid:=524658765) (hi:=524664074) (u:=5212) (v:=5309) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608350720=524669431 :=
  positive_midpoint (a:=11608227840) (b:=11608350720) (c:=11608473600) (lo:=524664074) (mid:=524669431) (hi:=524674762) (u:=5357) (v:=5331) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608509967=524676342 :=
  positive_midpoint (a:=11608473600) (b:=11608509967) (c:=11608596480) (lo:=524674762) (mid:=524676342) (hi:=524680043) (u:=1580) (v:=3701) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608483016=524675172 :=
  positive_midpoint (a:=11608473600) (b:=11608483016) (c:=11608509967) (lo:=524674762) (mid:=524675172) (hi:=524676342) (u:=410) (v:=1170) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : Nat.count Nat.Prime 11608563870=524678663 :=
  positive_midpoint (a:=11608509967) (b:=11608563870) (c:=11608596480) (lo:=524676342) (mid:=524678663) (hi:=524680043) (u:=2321) (v:=1380) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank861761FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11604145464:ℕ).primeCounting=524488248 := c2 h0 h1
theorem rank861743FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11604387851:ℕ).primeCounting=524498776 := c5 h0 h1
theorem rank861739FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11604441716:ℕ).primeCounting=524501057 := c7 h0 h1
theorem rank861733FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11604522514:ℕ).primeCounting=524504566 := c8 h0 h1
theorem rank861719FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11604711048:ℕ).primeCounting=524512770 := c11 h0 h1
theorem rank861703FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11604926523:ℕ).primeCounting=524522100 := c14 h0 h1
theorem rank861701FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11604953458:ℕ).primeCounting=524523311 := c15 h0 h1
theorem rank861691FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11605088134:ℕ).primeCounting=524529133 := c17 h0 h1
theorem rank861659FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11605519120:ℕ).primeCounting=524547638 := c21 h0 h1
theorem rank861647FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11605680748:ℕ).primeCounting=524554603 := c24 h0 h1
theorem rank861617FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606084838:ℕ).primeCounting=524571932 := c28 h0 h1
theorem rank861613FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606138718:ℕ).primeCounting=524574268 := c29 h0 h1
theorem rank861599FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606327305:ℕ).primeCounting=524582319 := c32 h0 h1
theorem rank861589FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606462013:ℕ).primeCounting=524588162 := c34 h0 h1
theorem rank861571FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606704496:ℕ).primeCounting=524598633 := c37 h0 h1
theorem rank861563FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606812270:ℕ).primeCounting=524603286 := c39 h0 h1
theorem rank861559FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606866157:ℕ).primeCounting=524605629 := c40 h0 h1
theorem rank861551FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11606973934:ℕ).primeCounting=524610241 := c42 h0 h1
theorem rank861547FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11607027823:ℕ).primeCounting=524612554 := c44 h0 h1
theorem rank861541FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11607108657:ℕ).primeCounting=524616010 := c45 h0 h1
theorem rank861499FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11607674530:ℕ).primeCounting=524640218 := c51 h0 h1
theorem rank861493FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11607755373:ℕ).primeCounting=524643656 := c53 h0 h1
theorem rank861491FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11607782321:ℕ).primeCounting=524644838 := c54 h0 h1
theorem rank861439FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11608483015:ℕ).primeCounting=524675172 := c61 h0 h1
theorem rank861437FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11608509966:ℕ).primeCounting=524676342 := c62 h0 h1
theorem rank861433FromCounts (h0 : Nat.count Nat.Prime 11603927040=524478884) (h1 : Nat.count Nat.Prime 11666841600=527192998) : (11608563869:ℕ).primeCounting=524678663 := c63 h0 h1
end ConfirmedCensus11603927040To11666841600
