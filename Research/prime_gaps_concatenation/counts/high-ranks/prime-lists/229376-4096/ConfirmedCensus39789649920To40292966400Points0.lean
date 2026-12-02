module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus39789649920To40292966400Boundaries
import ConfirmedCensus39789649920To40292966400Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus39789649920To40292966400
theorem c32 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793551058=1703497123 :=
  positive_midpoint (a:=39789649920) (b:=39793551058) (c:=39797145600) (lo:=1703337333) (mid:=1703497123) (hi:=1703644202) (u:=159790) (v:=147079) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791616000=1703417786 :=
  positive_midpoint (a:=39789649920) (b:=39791616000) (c:=39793551058) (lo:=1703337333) (mid:=1703417786) (hi:=1703497123) (u:=80453) (v:=79337) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790632960=1703377642 :=
  positive_midpoint (a:=39789649920) (b:=39790632960) (c:=39791616000) (lo:=1703337333) (mid:=1703377642) (hi:=1703417786) (u:=40309) (v:=40144) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790141440=1703357543 :=
  positive_midpoint (a:=39789649920) (b:=39790141440) (c:=39790632960) (lo:=1703337333) (mid:=1703357543) (hi:=1703377642) (u:=20210) (v:=20099) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39789895680=1703347366 :=
  positive_midpoint (a:=39789649920) (b:=39789895680) (c:=39790141440) (lo:=1703337333) (mid:=1703347366) (hi:=1703357543) (u:=10033) (v:=10177) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39789772800=1703342287 :=
  positive_midpoint (a:=39789649920) (b:=39789772800) (c:=39789895680) (lo:=1703337333) (mid:=1703342287) (hi:=1703347366) (u:=4954) (v:=5079) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790018560=1703352398 :=
  positive_midpoint (a:=39789895680) (b:=39790018560) (c:=39790141440) (lo:=1703347366) (mid:=1703352398) (hi:=1703357543) (u:=5032) (v:=5145) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790387200=1703367529 :=
  positive_midpoint (a:=39790141440) (b:=39790387200) (c:=39790632960) (lo:=1703357543) (mid:=1703367529) (hi:=1703377642) (u:=9986) (v:=10113) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790264320=1703362467 :=
  positive_midpoint (a:=39790141440) (b:=39790264320) (c:=39790387200) (lo:=1703357543) (mid:=1703362467) (hi:=1703367529) (u:=4924) (v:=5062) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790510080=1703372578 :=
  positive_midpoint (a:=39790387200) (b:=39790510080) (c:=39790632960) (lo:=1703367529) (mid:=1703372578) (hi:=1703377642) (u:=5049) (v:=5064) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791124480=1703397662 :=
  positive_midpoint (a:=39790632960) (b:=39791124480) (c:=39791616000) (lo:=1703377642) (mid:=1703397662) (hi:=1703417786) (u:=20020) (v:=20124) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790878720=1703387673 :=
  positive_midpoint (a:=39790632960) (b:=39790878720) (c:=39791124480) (lo:=1703377642) (mid:=1703387673) (hi:=1703397662) (u:=10031) (v:=9989) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39790755840=1703382661 :=
  positive_midpoint (a:=39790632960) (b:=39790755840) (c:=39790878720) (lo:=1703377642) (mid:=1703382661) (hi:=1703387673) (u:=5019) (v:=5012) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791001600=1703392562 :=
  positive_midpoint (a:=39790878720) (b:=39791001600) (c:=39791124480) (lo:=1703387673) (mid:=1703392562) (hi:=1703397662) (u:=4889) (v:=5100) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791370240=1703407691 :=
  positive_midpoint (a:=39791124480) (b:=39791370240) (c:=39791616000) (lo:=1703397662) (mid:=1703407691) (hi:=1703417786) (u:=10029) (v:=10095) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791247360=1703402724 :=
  positive_midpoint (a:=39791124480) (b:=39791247360) (c:=39791370240) (lo:=1703397662) (mid:=1703402724) (hi:=1703407691) (u:=5062) (v:=4967) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791493120=1703412769 :=
  positive_midpoint (a:=39791370240) (b:=39791493120) (c:=39791616000) (lo:=1703407691) (mid:=1703412769) (hi:=1703417786) (u:=5078) (v:=5017) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792599040=1703458091 :=
  positive_midpoint (a:=39791616000) (b:=39792599040) (c:=39793551058) (lo:=1703417786) (mid:=1703458091) (hi:=1703497123) (u:=40305) (v:=39032) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792107520=1703437888 :=
  positive_midpoint (a:=39791616000) (b:=39792107520) (c:=39792599040) (lo:=1703417786) (mid:=1703437888) (hi:=1703458091) (u:=20102) (v:=20203) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791861760=1703427868 :=
  positive_midpoint (a:=39791616000) (b:=39791861760) (c:=39792107520) (lo:=1703417786) (mid:=1703427868) (hi:=1703437888) (u:=10082) (v:=10020) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791738880=1703422850 :=
  positive_midpoint (a:=39791616000) (b:=39791738880) (c:=39791861760) (lo:=1703417786) (mid:=1703422850) (hi:=1703427868) (u:=5064) (v:=5018) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39791984640=1703432829 :=
  positive_midpoint (a:=39791861760) (b:=39791984640) (c:=39792107520) (lo:=1703427868) (mid:=1703432829) (hi:=1703437888) (u:=4961) (v:=5059) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792353280=1703448008 :=
  positive_midpoint (a:=39792107520) (b:=39792353280) (c:=39792599040) (lo:=1703437888) (mid:=1703448008) (hi:=1703458091) (u:=10120) (v:=10083) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792230400=1703442889 :=
  positive_midpoint (a:=39792107520) (b:=39792230400) (c:=39792353280) (lo:=1703437888) (mid:=1703442889) (hi:=1703448008) (u:=5001) (v:=5119) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792476160=1703453030 :=
  positive_midpoint (a:=39792353280) (b:=39792476160) (c:=39792599040) (lo:=1703448008) (mid:=1703453030) (hi:=1703458091) (u:=5022) (v:=5061) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793090560=1703478344 :=
  positive_midpoint (a:=39792599040) (b:=39793090560) (c:=39793551058) (lo:=1703458091) (mid:=1703478344) (hi:=1703497123) (u:=20253) (v:=18779) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792844800=1703468209 :=
  positive_midpoint (a:=39792599040) (b:=39792844800) (c:=39793090560) (lo:=1703458091) (mid:=1703468209) (hi:=1703478344) (u:=10118) (v:=10135) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792721920=1703463161 :=
  positive_midpoint (a:=39792599040) (b:=39792721920) (c:=39792844800) (lo:=1703458091) (mid:=1703463161) (hi:=1703468209) (u:=5070) (v:=5048) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39792967680=1703473289 :=
  positive_midpoint (a:=39792844800) (b:=39792967680) (c:=39793090560) (lo:=1703468209) (mid:=1703473289) (hi:=1703478344) (u:=5080) (v:=5055) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793336320=1703488372 :=
  positive_midpoint (a:=39793090560) (b:=39793336320) (c:=39793551058) (lo:=1703478344) (mid:=1703488372) (hi:=1703497123) (u:=10028) (v:=8751) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793213440=1703483375 :=
  positive_midpoint (a:=39793090560) (b:=39793213440) (c:=39793336320) (lo:=1703478344) (mid:=1703483375) (hi:=1703488372) (u:=5031) (v:=4997) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793459200=1703493393 :=
  positive_midpoint (a:=39793336320) (b:=39793459200) (c:=39793551058) (lo:=1703488372) (mid:=1703493393) (hi:=1703497123) (u:=5021) (v:=3730) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795179520=1703563769 :=
  positive_midpoint (a:=39793551058) (b:=39795179520) (c:=39797145600) (lo:=1703497123) (mid:=1703563769) (hi:=1703644202) (u:=66646) (v:=80433) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794442240=1703533732 :=
  positive_midpoint (a:=39793551058) (b:=39794442240) (c:=39795179520) (lo:=1703497123) (mid:=1703533732) (hi:=1703563769) (u:=36609) (v:=30037) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793950720=1703513514 :=
  positive_midpoint (a:=39793551058) (b:=39793950720) (c:=39794442240) (lo:=1703497123) (mid:=1703513514) (hi:=1703533732) (u:=16391) (v:=20218) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793704960=1703503395 :=
  positive_midpoint (a:=39793551058) (b:=39793704960) (c:=39793950720) (lo:=1703497123) (mid:=1703503395) (hi:=1703513514) (u:=6272) (v:=10119) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793582080=1703498371 :=
  positive_midpoint (a:=39793551058) (b:=39793582080) (c:=39793704960) (lo:=1703497123) (mid:=1703498371) (hi:=1703503395) (u:=1248) (v:=5024) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39793827840=1703508447 :=
  positive_midpoint (a:=39793704960) (b:=39793827840) (c:=39793950720) (lo:=1703503395) (mid:=1703508447) (hi:=1703513514) (u:=5052) (v:=5067) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794196480=1703523675 :=
  positive_midpoint (a:=39793950720) (b:=39794196480) (c:=39794442240) (lo:=1703513514) (mid:=1703523675) (hi:=1703533732) (u:=10161) (v:=10057) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794073600=1703518623 :=
  positive_midpoint (a:=39793950720) (b:=39794073600) (c:=39794196480) (lo:=1703513514) (mid:=1703518623) (hi:=1703523675) (u:=5109) (v:=5052) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794319360=1703528742 :=
  positive_midpoint (a:=39794196480) (b:=39794319360) (c:=39794442240) (lo:=1703523675) (mid:=1703528742) (hi:=1703533732) (u:=5067) (v:=4990) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794810880=1703548744 :=
  positive_midpoint (a:=39794442240) (b:=39794810880) (c:=39795179520) (lo:=1703533732) (mid:=1703548744) (hi:=1703563769) (u:=15012) (v:=15025) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794565120=1703538721 :=
  positive_midpoint (a:=39794442240) (b:=39794565120) (c:=39794810880) (lo:=1703533732) (mid:=1703538721) (hi:=1703548744) (u:=4989) (v:=10023) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794501196=1703536154 :=
  positive_midpoint (a:=39794442240) (b:=39794501196) (c:=39794565120) (lo:=1703533732) (mid:=1703536154) (hi:=1703538721) (u:=2422) (v:=2567) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794688000=1703543675 :=
  positive_midpoint (a:=39794565120) (b:=39794688000) (c:=39794810880) (lo:=1703538721) (mid:=1703543675) (hi:=1703548744) (u:=4954) (v:=5069) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795056640=1703558749 :=
  positive_midpoint (a:=39794810880) (b:=39795056640) (c:=39795179520) (lo:=1703548744) (mid:=1703558749) (hi:=1703563769) (u:=10005) (v:=5020) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39794933760=1703553732 :=
  positive_midpoint (a:=39794810880) (b:=39794933760) (c:=39795056640) (lo:=1703548744) (mid:=1703553732) (hi:=1703558749) (u:=4988) (v:=5017) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795134647=1703561943 :=
  positive_midpoint (a:=39795056640) (b:=39795134647) (c:=39795179520) (lo:=1703558749) (mid:=1703561943) (hi:=1703563769) (u:=3194) (v:=1826) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796162560=1703604024 :=
  positive_midpoint (a:=39795179520) (b:=39796162560) (c:=39797145600) (lo:=1703563769) (mid:=1703604024) (hi:=1703644202) (u:=40255) (v:=40178) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795671040=1703584007 :=
  positive_midpoint (a:=39795179520) (b:=39795671040) (c:=39796162560) (lo:=1703563769) (mid:=1703584007) (hi:=1703604024) (u:=20238) (v:=20017) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795425280=1703573872 :=
  positive_midpoint (a:=39795179520) (b:=39795425280) (c:=39795671040) (lo:=1703563769) (mid:=1703573872) (hi:=1703584007) (u:=10103) (v:=10135) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795302400=1703568803 :=
  positive_midpoint (a:=39795179520) (b:=39795302400) (c:=39795425280) (lo:=1703563769) (mid:=1703568803) (hi:=1703573872) (u:=5034) (v:=5069) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795548160=1703578883 :=
  positive_midpoint (a:=39795425280) (b:=39795548160) (c:=39795671040) (lo:=1703573872) (mid:=1703578883) (hi:=1703584007) (u:=5011) (v:=5124) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795916800=1703593987 :=
  positive_midpoint (a:=39795671040) (b:=39795916800) (c:=39796162560) (lo:=1703584007) (mid:=1703593987) (hi:=1703604024) (u:=9980) (v:=10037) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39795793920=1703589071 :=
  positive_midpoint (a:=39795671040) (b:=39795793920) (c:=39795916800) (lo:=1703584007) (mid:=1703589071) (hi:=1703593987) (u:=5064) (v:=4916) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796039680=1703598972 :=
  positive_midpoint (a:=39795916800) (b:=39796039680) (c:=39796162560) (lo:=1703593987) (mid:=1703598972) (hi:=1703604024) (u:=4985) (v:=5052) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796654080=1703624133 :=
  positive_midpoint (a:=39796162560) (b:=39796654080) (c:=39797145600) (lo:=1703604024) (mid:=1703624133) (hi:=1703644202) (u:=20109) (v:=20069) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796408320=1703614057 :=
  positive_midpoint (a:=39796162560) (b:=39796408320) (c:=39796654080) (lo:=1703604024) (mid:=1703614057) (hi:=1703624133) (u:=10033) (v:=10076) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796285440=1703609033 :=
  positive_midpoint (a:=39796162560) (b:=39796285440) (c:=39796408320) (lo:=1703604024) (mid:=1703609033) (hi:=1703614057) (u:=5009) (v:=5024) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796531200=1703619063 :=
  positive_midpoint (a:=39796408320) (b:=39796531200) (c:=39796654080) (lo:=1703614057) (mid:=1703619063) (hi:=1703624133) (u:=5006) (v:=5070) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796899840=1703634166 :=
  positive_midpoint (a:=39796654080) (b:=39796899840) (c:=39797145600) (lo:=1703624133) (mid:=1703634166) (hi:=1703644202) (u:=10033) (v:=10036) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39796776960=1703629103 :=
  positive_midpoint (a:=39796654080) (b:=39796776960) (c:=39796899840) (lo:=1703624133) (mid:=1703629103) (hi:=1703634166) (u:=4970) (v:=5063) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39797022720=1703639214 :=
  positive_midpoint (a:=39796899840) (b:=39797022720) (c:=39797145600) (lo:=1703634166) (mid:=1703639214) (hi:=1703644202) (u:=5048) (v:=4988) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank251297FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39793551057:ℕ).primeCounting=1703497123 := c32 h0 h1
theorem rank251291FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39794501195:ℕ).primeCounting=1703536154 := c41 h0 h1
theorem rank251287FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39795134646:ℕ).primeCounting=1703561943 := c47 h0 h1
end ConfirmedCensus39789649920To40292966400
