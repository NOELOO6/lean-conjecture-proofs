module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Boundaries
import ConfirmedCensus41802915840To42306232320Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem c32 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806725120=1785896532 :=
  positive_midpoint (a:=41802915840) (b:=41806725120) (c:=41810534400) (lo:=1785740913) (mid:=1785896532) (hi:=1786052269) (u:=155619) (v:=155737) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804881920=1785821266 :=
  positive_midpoint (a:=41802915840) (b:=41804881920) (c:=41806725120) (lo:=1785740913) (mid:=1785821266) (hi:=1785896532) (u:=80353) (v:=75266) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803898880=1785781240 :=
  positive_midpoint (a:=41802915840) (b:=41803898880) (c:=41804881920) (lo:=1785740913) (mid:=1785781240) (hi:=1785821266) (u:=40327) (v:=40026) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803407360=1785760957 :=
  positive_midpoint (a:=41802915840) (b:=41803407360) (c:=41803898880) (lo:=1785740913) (mid:=1785760957) (hi:=1785781240) (u:=20044) (v:=20283) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803161600=1785751021 :=
  positive_midpoint (a:=41802915840) (b:=41803161600) (c:=41803407360) (lo:=1785740913) (mid:=1785751021) (hi:=1785760957) (u:=10108) (v:=9936) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803038720=1785745979 :=
  positive_midpoint (a:=41802915840) (b:=41803038720) (c:=41803161600) (lo:=1785740913) (mid:=1785745979) (hi:=1785751021) (u:=5066) (v:=5042) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803284480=1785756019 :=
  positive_midpoint (a:=41803161600) (b:=41803284480) (c:=41803407360) (lo:=1785751021) (mid:=1785756019) (hi:=1785760957) (u:=4998) (v:=4938) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803653120=1785771132 :=
  positive_midpoint (a:=41803407360) (b:=41803653120) (c:=41803898880) (lo:=1785760957) (mid:=1785771132) (hi:=1785781240) (u:=10175) (v:=10108) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803530240=1785766036 :=
  positive_midpoint (a:=41803407360) (b:=41803530240) (c:=41803653120) (lo:=1785760957) (mid:=1785766036) (hi:=1785771132) (u:=5079) (v:=5096) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41803776000=1785776217 :=
  positive_midpoint (a:=41803653120) (b:=41803776000) (c:=41803898880) (lo:=1785771132) (mid:=1785776217) (hi:=1785781240) (u:=5085) (v:=5023) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804390400=1785801372 :=
  positive_midpoint (a:=41803898880) (b:=41804390400) (c:=41804881920) (lo:=1785781240) (mid:=1785801372) (hi:=1785821266) (u:=20132) (v:=19894) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804144640=1785791291 :=
  positive_midpoint (a:=41803898880) (b:=41804144640) (c:=41804390400) (lo:=1785781240) (mid:=1785791291) (hi:=1785801372) (u:=10051) (v:=10081) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804021760=1785786274 :=
  positive_midpoint (a:=41803898880) (b:=41804021760) (c:=41804144640) (lo:=1785781240) (mid:=1785786274) (hi:=1785791291) (u:=5034) (v:=5017) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804267520=1785796338 :=
  positive_midpoint (a:=41804144640) (b:=41804267520) (c:=41804390400) (lo:=1785791291) (mid:=1785796338) (hi:=1785801372) (u:=5047) (v:=5034) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804636160=1785811239 :=
  positive_midpoint (a:=41804390400) (b:=41804636160) (c:=41804881920) (lo:=1785801372) (mid:=1785811239) (hi:=1785821266) (u:=9867) (v:=10027) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804513280=1785806312 :=
  positive_midpoint (a:=41804390400) (b:=41804513280) (c:=41804636160) (lo:=1785801372) (mid:=1785806312) (hi:=1785811239) (u:=4940) (v:=4927) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41804759040=1785816250 :=
  positive_midpoint (a:=41804636160) (b:=41804759040) (c:=41804881920) (lo:=1785811239) (mid:=1785816250) (hi:=1785821266) (u:=5011) (v:=5016) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805845294=1785860610 :=
  positive_midpoint (a:=41804881920) (b:=41805845294) (c:=41806725120) (lo:=1785821266) (mid:=1785860610) (hi:=1785896532) (u:=39344) (v:=35922) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805373440=1785841309 :=
  positive_midpoint (a:=41804881920) (b:=41805373440) (c:=41805845294) (lo:=1785821266) (mid:=1785841309) (hi:=1785860610) (u:=20043) (v:=19301) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805127680=1785831269 :=
  positive_midpoint (a:=41804881920) (b:=41805127680) (c:=41805373440) (lo:=1785821266) (mid:=1785831269) (hi:=1785841309) (u:=10003) (v:=10040) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805004800=1785826296 :=
  positive_midpoint (a:=41804881920) (b:=41805004800) (c:=41805127680) (lo:=1785821266) (mid:=1785826296) (hi:=1785831269) (u:=5030) (v:=4973) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805250560=1785836305 :=
  positive_midpoint (a:=41805127680) (b:=41805250560) (c:=41805373440) (lo:=1785831269) (mid:=1785836305) (hi:=1785841309) (u:=5036) (v:=5004) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805619200=1785851410 :=
  positive_midpoint (a:=41805373440) (b:=41805619200) (c:=41805845294) (lo:=1785841309) (mid:=1785851410) (hi:=1785860610) (u:=10101) (v:=9200) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805496320=1785846395 :=
  positive_midpoint (a:=41805373440) (b:=41805496320) (c:=41805619200) (lo:=1785841309) (mid:=1785846395) (hi:=1785851410) (u:=5086) (v:=5015) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805742080=1785856385 :=
  positive_midpoint (a:=41805619200) (b:=41805742080) (c:=41805845294) (lo:=1785851410) (mid:=1785856385) (hi:=1785860610) (u:=4975) (v:=4225) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806233600=1785876357 :=
  positive_midpoint (a:=41805845294) (b:=41806233600) (c:=41806725120) (lo:=1785860610) (mid:=1785876357) (hi:=1785896532) (u:=15747) (v:=20175) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805987840=1785866398 :=
  positive_midpoint (a:=41805845294) (b:=41805987840) (c:=41806233600) (lo:=1785860610) (mid:=1785866398) (hi:=1785876357) (u:=5788) (v:=9959) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41805864960=1785861435 :=
  positive_midpoint (a:=41805845294) (b:=41805864960) (c:=41805987840) (lo:=1785860610) (mid:=1785861435) (hi:=1785866398) (u:=825) (v:=4963) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806110720=1785871325 :=
  positive_midpoint (a:=41805987840) (b:=41806110720) (c:=41806233600) (lo:=1785866398) (mid:=1785871325) (hi:=1785876357) (u:=4927) (v:=5032) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806479360=1785886382 :=
  positive_midpoint (a:=41806233600) (b:=41806479360) (c:=41806725120) (lo:=1785876357) (mid:=1785886382) (hi:=1785896532) (u:=10025) (v:=10150) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806356480=1785881387 :=
  positive_midpoint (a:=41806233600) (b:=41806356480) (c:=41806479360) (lo:=1785876357) (mid:=1785881387) (hi:=1785886382) (u:=5030) (v:=4995) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806602240=1785891397 :=
  positive_midpoint (a:=41806479360) (b:=41806602240) (c:=41806725120) (lo:=1785886382) (mid:=1785891397) (hi:=1785896532) (u:=5015) (v:=5135) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808691200=1785976911 :=
  positive_midpoint (a:=41806725120) (b:=41808691200) (c:=41810534400) (lo:=1785896532) (mid:=1785976911) (hi:=1786052269) (u:=80379) (v:=75358) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807708160=1785936630 :=
  positive_midpoint (a:=41806725120) (b:=41807708160) (c:=41808691200) (lo:=1785896532) (mid:=1785936630) (hi:=1785976911) (u:=40098) (v:=40281) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807216640=1785916541 :=
  positive_midpoint (a:=41806725120) (b:=41807216640) (c:=41807708160) (lo:=1785896532) (mid:=1785916541) (hi:=1785936630) (u:=20009) (v:=20089) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806970880=1785906558 :=
  positive_midpoint (a:=41806725120) (b:=41806970880) (c:=41807216640) (lo:=1785896532) (mid:=1785906558) (hi:=1785916541) (u:=10026) (v:=9983) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41806848000=1785901539 :=
  positive_midpoint (a:=41806725120) (b:=41806848000) (c:=41806970880) (lo:=1785896532) (mid:=1785901539) (hi:=1785906558) (u:=5007) (v:=5019) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807093760=1785911561 :=
  positive_midpoint (a:=41806970880) (b:=41807093760) (c:=41807216640) (lo:=1785906558) (mid:=1785911561) (hi:=1785916541) (u:=5003) (v:=4980) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807462400=1785926592 :=
  positive_midpoint (a:=41807216640) (b:=41807462400) (c:=41807708160) (lo:=1785916541) (mid:=1785926592) (hi:=1785936630) (u:=10051) (v:=10038) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807339520=1785921522 :=
  positive_midpoint (a:=41807216640) (b:=41807339520) (c:=41807462400) (lo:=1785916541) (mid:=1785921522) (hi:=1785926592) (u:=4981) (v:=5070) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807585280=1785931582 :=
  positive_midpoint (a:=41807462400) (b:=41807585280) (c:=41807708160) (lo:=1785926592) (mid:=1785931582) (hi:=1785936630) (u:=4990) (v:=5048) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808199680=1785956740 :=
  positive_midpoint (a:=41807708160) (b:=41808199680) (c:=41808691200) (lo:=1785936630) (mid:=1785956740) (hi:=1785976911) (u:=20110) (v:=20171) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807953920=1785946631 :=
  positive_midpoint (a:=41807708160) (b:=41807953920) (c:=41808199680) (lo:=1785936630) (mid:=1785946631) (hi:=1785956740) (u:=10001) (v:=10109) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41807831040=1785941672 :=
  positive_midpoint (a:=41807708160) (b:=41807831040) (c:=41807953920) (lo:=1785936630) (mid:=1785941672) (hi:=1785946631) (u:=5042) (v:=4959) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808076800=1785951649 :=
  positive_midpoint (a:=41807953920) (b:=41808076800) (c:=41808199680) (lo:=1785946631) (mid:=1785951649) (hi:=1785956740) (u:=5018) (v:=5091) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808445440=1785966774 :=
  positive_midpoint (a:=41808199680) (b:=41808445440) (c:=41808691200) (lo:=1785956740) (mid:=1785966774) (hi:=1785976911) (u:=10034) (v:=10137) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808322560=1785961771 :=
  positive_midpoint (a:=41808199680) (b:=41808322560) (c:=41808445440) (lo:=1785956740) (mid:=1785961771) (hi:=1785966774) (u:=5031) (v:=5003) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808568320=1785971909 :=
  positive_midpoint (a:=41808445440) (b:=41808568320) (c:=41808691200) (lo:=1785966774) (mid:=1785971909) (hi:=1785976911) (u:=5135) (v:=5002) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809674240=1786016985 :=
  positive_midpoint (a:=41808691200) (b:=41809674240) (c:=41810534400) (lo:=1785976911) (mid:=1786016985) (hi:=1786052269) (u:=40074) (v:=35284) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809182720=1785996912 :=
  positive_midpoint (a:=41808691200) (b:=41809182720) (c:=41809674240) (lo:=1785976911) (mid:=1785996912) (hi:=1786016985) (u:=20001) (v:=20073) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808936960=1785986841 :=
  positive_midpoint (a:=41808691200) (b:=41808936960) (c:=41809182720) (lo:=1785976911) (mid:=1785986841) (hi:=1785996912) (u:=9930) (v:=10071) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41808814080=1785981805 :=
  positive_midpoint (a:=41808691200) (b:=41808814080) (c:=41808936960) (lo:=1785976911) (mid:=1785981805) (hi:=1785986841) (u:=4894) (v:=5036) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809059840=1785991904 :=
  positive_midpoint (a:=41808936960) (b:=41809059840) (c:=41809182720) (lo:=1785986841) (mid:=1785991904) (hi:=1785996912) (u:=5063) (v:=5008) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809428480=1786006947 :=
  positive_midpoint (a:=41809182720) (b:=41809428480) (c:=41809674240) (lo:=1785996912) (mid:=1786006947) (hi:=1786016985) (u:=10035) (v:=10038) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809305600=1786001937 :=
  positive_midpoint (a:=41809182720) (b:=41809305600) (c:=41809428480) (lo:=1785996912) (mid:=1786001937) (hi:=1786006947) (u:=5025) (v:=5010) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809551360=1786011979 :=
  positive_midpoint (a:=41809428480) (b:=41809551360) (c:=41809674240) (lo:=1786006947) (mid:=1786011979) (hi:=1786016985) (u:=5032) (v:=5006) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810042880=1786032073 :=
  positive_midpoint (a:=41809674240) (b:=41810042880) (c:=41810534400) (lo:=1786016985) (mid:=1786032073) (hi:=1786052269) (u:=15088) (v:=20196) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809797120=1786022041 :=
  positive_midpoint (a:=41809674240) (b:=41809797120) (c:=41810042880) (lo:=1786016985) (mid:=1786022041) (hi:=1786032073) (u:=5056) (v:=10032) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809690651=1786017652 :=
  positive_midpoint (a:=41809674240) (b:=41809690651) (c:=41809797120) (lo:=1786016985) (mid:=1786017652) (hi:=1786022041) (u:=667) (v:=4389) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41809920000=1786026990 :=
  positive_midpoint (a:=41809797120) (b:=41809920000) (c:=41810042880) (lo:=1786022041) (mid:=1786026990) (hi:=1786032073) (u:=4949) (v:=5083) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810288640=1786042167 :=
  positive_midpoint (a:=41810042880) (b:=41810288640) (c:=41810534400) (lo:=1786032073) (mid:=1786042167) (hi:=1786052269) (u:=10094) (v:=10102) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810165760=1786037110 :=
  positive_midpoint (a:=41810042880) (b:=41810165760) (c:=41810288640) (lo:=1786032073) (mid:=1786037110) (hi:=1786042167) (u:=5037) (v:=5057) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810411520=1786047239 :=
  positive_midpoint (a:=41810288640) (b:=41810411520) (c:=41810534400) (lo:=1786042167) (mid:=1786047239) (hi:=1786052269) (u:=5072) (v:=5030) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank239201FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41805845293:ℕ).primeCounting=1785860610 := c24 h0 h1
theorem rank239179FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41809690650:ℕ).primeCounting=1786017652 := c57 h0 h1
end ConfirmedCensus41802915840To42306232320
