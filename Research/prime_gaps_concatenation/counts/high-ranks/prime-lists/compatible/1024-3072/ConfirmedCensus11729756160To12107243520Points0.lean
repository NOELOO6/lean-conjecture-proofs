module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11729756160To12107243520Boundaries
import ConfirmedCensus11729756160To12107243520Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11729756160To12107243520
theorem c32 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732582400=530029029 :=
  positive_midpoint (a:=11729756160) (b:=11732582400) (c:=11734789074) (lo:=529907158) (mid:=530029029) (hi:=530124046) (u:=121871) (v:=95017) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731209828=529969919 :=
  positive_midpoint (a:=11729756160) (b:=11731209828) (c:=11732582400) (lo:=529907158) (mid:=529969919) (hi:=530029029) (u:=62761) (v:=59110) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730616320=529944218 :=
  positive_midpoint (a:=11729756160) (b:=11730616320) (c:=11731209828) (lo:=529907158) (mid:=529944218) (hi:=529969919) (u:=37060) (v:=25701) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730124800=529923086 :=
  positive_midpoint (a:=11729756160) (b:=11730124800) (c:=11730616320) (lo:=529907158) (mid:=529923086) (hi:=529944218) (u:=15928) (v:=21132) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11729916331=529914128 :=
  positive_midpoint (a:=11729756160) (b:=11729916331) (c:=11730124800) (lo:=529907158) (mid:=529914128) (hi:=529923086) (u:=6970) (v:=8958) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11729879040=529912513 :=
  positive_midpoint (a:=11729756160) (b:=11729879040) (c:=11729916331) (lo:=529907158) (mid:=529912513) (hi:=529914128) (u:=5355) (v:=1615) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730001920=529917831 :=
  positive_midpoint (a:=11729916331) (b:=11730001920) (c:=11730124800) (lo:=529914128) (mid:=529917831) (hi:=529923086) (u:=3703) (v:=5255) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730370560=529933623 :=
  positive_midpoint (a:=11730124800) (b:=11730370560) (c:=11730616320) (lo:=529923086) (mid:=529933623) (hi:=529944218) (u:=10537) (v:=10595) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730247680=529928367 :=
  positive_midpoint (a:=11730124800) (b:=11730247680) (c:=11730370560) (lo:=529923086) (mid:=529928367) (hi:=529933623) (u:=5281) (v:=5256) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730493440=529938975 :=
  positive_midpoint (a:=11730370560) (b:=11730493440) (c:=11730616320) (lo:=529933623) (mid:=529938975) (hi:=529944218) (u:=5352) (v:=5243) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730862080=529954953 :=
  positive_midpoint (a:=11730616320) (b:=11730862080) (c:=11731209828) (lo:=529944218) (mid:=529954953) (hi:=529969919) (u:=10735) (v:=14966) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730739200=529949597 :=
  positive_midpoint (a:=11730616320) (b:=11730739200) (c:=11730862080) (lo:=529944218) (mid:=529949597) (hi:=529954953) (u:=5379) (v:=5356) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730714413=529948515 :=
  positive_midpoint (a:=11730616320) (b:=11730714413) (c:=11730739200) (lo:=529944218) (mid:=529948515) (hi:=529949597) (u:=4297) (v:=1082) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730796979=529952078 :=
  positive_midpoint (a:=11730739200) (b:=11730796979) (c:=11730862080) (lo:=529949597) (mid:=529952078) (hi:=529954953) (u:=2481) (v:=2875) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731072209=529964043 :=
  positive_midpoint (a:=11730862080) (b:=11731072209) (c:=11731209828) (lo:=529954953) (mid:=529964043) (hi:=529969919) (u:=9090) (v:=5876) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11730984960=529960341 :=
  positive_midpoint (a:=11730862080) (b:=11730984960) (c:=11731072209) (lo:=529954953) (mid:=529960341) (hi:=529964043) (u:=5388) (v:=3702) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731107840=529965504 :=
  positive_midpoint (a:=11731072209) (b:=11731107840) (c:=11731209828) (lo:=529964043) (mid:=529965504) (hi:=529969919) (u:=1461) (v:=4415) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731845120=529997227 :=
  positive_midpoint (a:=11731209828) (b:=11731845120) (c:=11732582400) (lo:=529969919) (mid:=529997227) (hi:=530029029) (u:=27308) (v:=31802) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731476480=529981358 :=
  positive_midpoint (a:=11731209828) (b:=11731476480) (c:=11731845120) (lo:=529969919) (mid:=529981358) (hi:=529997227) (u:=11439) (v:=15869) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731353600=529976064 :=
  positive_midpoint (a:=11731209828) (b:=11731353600) (c:=11731476480) (lo:=529969919) (mid:=529976064) (hi:=529981358) (u:=6145) (v:=5294) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731230720=529970812 :=
  positive_midpoint (a:=11731209828) (b:=11731230720) (c:=11731353600) (lo:=529969919) (mid:=529970812) (hi:=529976064) (u:=893) (v:=5252) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731457552=529980559 :=
  positive_midpoint (a:=11731353600) (b:=11731457552) (c:=11731476480) (lo:=529976064) (mid:=529980559) (hi:=529981358) (u:=4495) (v:=799) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731705286=529991184 :=
  positive_midpoint (a:=11731476480) (b:=11731705286) (c:=11731845120) (lo:=529981358) (mid:=529991184) (hi:=529997227) (u:=9826) (v:=6043) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731599360=529986667 :=
  positive_midpoint (a:=11731476480) (b:=11731599360) (c:=11731705286) (lo:=529981358) (mid:=529986667) (hi:=529991184) (u:=5309) (v:=4517) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731722240=529991910 :=
  positive_midpoint (a:=11731705286) (b:=11731722240) (c:=11731845120) (lo:=529991184) (mid:=529991910) (hi:=529997227) (u:=726) (v:=5317) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732213760=530013087 :=
  positive_midpoint (a:=11731845120) (b:=11732213760) (c:=11732582400) (lo:=529997227) (mid:=530013087) (hi:=530029029) (u:=15860) (v:=15942) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732035614=530005301 :=
  positive_midpoint (a:=11731845120) (b:=11732035614) (c:=11732213760) (lo:=529997227) (mid:=530005301) (hi:=530013087) (u:=8074) (v:=7786) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11731968000=530002433 :=
  positive_midpoint (a:=11731845120) (b:=11731968000) (c:=11732035614) (lo:=529997227) (mid:=530002433) (hi:=530005301) (u:=5206) (v:=2868) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732090880=530007722 :=
  positive_midpoint (a:=11732035614) (b:=11732090880) (c:=11732213760) (lo:=530005301) (mid:=530007722) (hi:=530013087) (u:=2421) (v:=5365) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732336640=530018336 :=
  positive_midpoint (a:=11732213760) (b:=11732336640) (c:=11732582400) (lo:=530013087) (mid:=530018336) (hi:=530029029) (u:=5249) (v:=10693) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732310902=530017209 :=
  positive_midpoint (a:=11732213760) (b:=11732310902) (c:=11732336640) (lo:=530013087) (mid:=530017209) (hi:=530018336) (u:=4122) (v:=1127) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732459520=530023756 :=
  positive_midpoint (a:=11732336640) (b:=11732459520) (c:=11732582400) (lo:=530018336) (mid:=530023756) (hi:=530029029) (u:=5420) (v:=5273) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733688320=530076698 :=
  positive_midpoint (a:=11732582400) (b:=11733688320) (c:=11734789074) (lo:=530029029) (mid:=530076698) (hi:=530124046) (u:=47669) (v:=47348) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733136843=530053022 :=
  positive_midpoint (a:=11732582400) (b:=11733136843) (c:=11733688320) (lo:=530029029) (mid:=530053022) (hi:=530076698) (u:=23993) (v:=23676) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732944113=530044688 :=
  positive_midpoint (a:=11732582400) (b:=11732944113) (c:=11733136843) (lo:=530029029) (mid:=530044688) (hi:=530053022) (u:=15659) (v:=8334) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732705280=530034416 :=
  positive_midpoint (a:=11732582400) (b:=11732705280) (c:=11732944113) (lo:=530029029) (mid:=530034416) (hi:=530044688) (u:=5387) (v:=10272) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732641264=530031610 :=
  positive_midpoint (a:=11732582400) (b:=11732641264) (c:=11732705280) (lo:=530029029) (mid:=530031610) (hi:=530034416) (u:=2581) (v:=2806) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732828160=530039658 :=
  positive_midpoint (a:=11732705280) (b:=11732828160) (c:=11732944113) (lo:=530034416) (mid:=530039658) (hi:=530044688) (u:=5242) (v:=5030) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733073920=530050291 :=
  positive_midpoint (a:=11732944113) (b:=11733073920) (c:=11733136843) (lo:=530044688) (mid:=530050291) (hi:=530053022) (u:=5603) (v:=2731) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11732951040=530045011 :=
  positive_midpoint (a:=11732944113) (b:=11732951040) (c:=11733073920) (lo:=530044688) (mid:=530045011) (hi:=530050291) (u:=323) (v:=5280) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733109310=530051820 :=
  positive_midpoint (a:=11733073920) (b:=11733109310) (c:=11733136843) (lo:=530050291) (mid:=530051820) (hi:=530053022) (u:=1529) (v:=1202) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733467252=530067159 :=
  positive_midpoint (a:=11733136843) (b:=11733467252) (c:=11733688320) (lo:=530053022) (mid:=530067159) (hi:=530076698) (u:=14137) (v:=9539) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733319680=530060850 :=
  positive_midpoint (a:=11733136843) (b:=11733319680) (c:=11733467252) (lo:=530053022) (mid:=530060850) (hi:=530067159) (u:=7828) (v:=6309) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733196800=530055623 :=
  positive_midpoint (a:=11733136843) (b:=11733196800) (c:=11733319680) (lo:=530053022) (mid:=530055623) (hi:=530060850) (u:=2601) (v:=5227) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733442560=530066107 :=
  positive_midpoint (a:=11733319680) (b:=11733442560) (c:=11733467252) (lo:=530060850) (mid:=530066107) (hi:=530067159) (u:=5257) (v:=1052) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733565440=530071495 :=
  positive_midpoint (a:=11733467252) (b:=11733565440) (c:=11733688320) (lo:=530067159) (mid:=530071495) (hi:=530076698) (u:=4336) (v:=5203) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733522322=530069633 :=
  positive_midpoint (a:=11733467252) (b:=11733522322) (c:=11733565440) (lo:=530067159) (mid:=530069633) (hi:=530071495) (u:=2474) (v:=1862) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733604928=530073175 :=
  positive_midpoint (a:=11733565440) (b:=11733604928) (c:=11733688320) (lo:=530071495) (mid:=530073175) (hi:=530076698) (u:=1680) (v:=3523) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734302720=530103075 :=
  positive_midpoint (a:=11733688320) (b:=11734302720) (c:=11734789074) (lo:=530076698) (mid:=530103075) (hi:=530124046) (u:=26377) (v:=20971) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733934080=530087249 :=
  positive_midpoint (a:=11733688320) (b:=11733934080) (c:=11734302720) (lo:=530076698) (mid:=530087249) (hi:=530103075) (u:=10551) (v:=15826) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733811200=530081973 :=
  positive_midpoint (a:=11733688320) (b:=11733811200) (c:=11733934080) (lo:=530076698) (mid:=530081973) (hi:=530087249) (u:=5275) (v:=5276) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733797679=530081380 :=
  positive_midpoint (a:=11733688320) (b:=11733797679) (c:=11733811200) (lo:=530076698) (mid:=530081380) (hi:=530081973) (u:=4682) (v:=593) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11733880289=530084956 :=
  positive_midpoint (a:=11733811200) (b:=11733880289) (c:=11733934080) (lo:=530081973) (mid:=530084956) (hi:=530087249) (u:=2983) (v:=2293) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734179840=530097737 :=
  positive_midpoint (a:=11733934080) (b:=11734179840) (c:=11734302720) (lo:=530087249) (mid:=530097737) (hi:=530103075) (u:=10488) (v:=5338) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734056960=530092515 :=
  positive_midpoint (a:=11733934080) (b:=11734056960) (c:=11734179840) (lo:=530087249) (mid:=530092515) (hi:=530097737) (u:=5266) (v:=5222) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734183202=530097892 :=
  positive_midpoint (a:=11734179840) (b:=11734183202) (c:=11734302720) (lo:=530097737) (mid:=530097892) (hi:=530103075) (u:=155) (v:=5183) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734458590=530109802 :=
  positive_midpoint (a:=11734302720) (b:=11734458590) (c:=11734789074) (lo:=530103075) (mid:=530109802) (hi:=530124046) (u:=6727) (v:=14244) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734375972=530106195 :=
  positive_midpoint (a:=11734302720) (b:=11734375972) (c:=11734458590) (lo:=530103075) (mid:=530106195) (hi:=530109802) (u:=3120) (v:=3607) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734348433=530105009 :=
  positive_midpoint (a:=11734302720) (b:=11734348433) (c:=11734375972) (lo:=530103075) (mid:=530105009) (hi:=530106195) (u:=1934) (v:=1186) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734425600=530108388 :=
  positive_midpoint (a:=11734375972) (b:=11734425600) (c:=11734458590) (lo:=530106195) (mid:=530108388) (hi:=530109802) (u:=2193) (v:=1414) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734623830=530116862 :=
  positive_midpoint (a:=11734458590) (b:=11734623830) (c:=11734789074) (lo:=530109802) (mid:=530116862) (hi:=530124046) (u:=7060) (v:=7184) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734548480=530113627 :=
  positive_midpoint (a:=11734458590) (b:=11734548480) (c:=11734623830) (lo:=530109802) (mid:=530113627) (hi:=530116862) (u:=3825) (v:=3235) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11734671360=530118934 :=
  positive_midpoint (a:=11734623830) (b:=11734671360) (c:=11734789074) (lo:=530116862) (mid:=530118934) (hi:=530124046) (u:=2072) (v:=5112) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank852521FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11729916330:ℕ).primeCounting=529914128 := c2 h0 h1
theorem rank852463FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11730714412:ℕ).primeCounting=529948515 := c9 h0 h1
theorem rank852457FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11730796978:ℕ).primeCounting=529952078 := c11 h0 h1
theorem rank852437FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11731072208:ℕ).primeCounting=529964043 := c14 h0 h1
theorem rank852427FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11731209827:ℕ).primeCounting=529969919 := c16 h0 h1
theorem rank852409FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11731457551:ℕ).primeCounting=529980559 := c19 h0 h1
theorem rank852391FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11731705285:ℕ).primeCounting=529991184 := c22 h0 h1
theorem rank852367FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11732035613:ℕ).primeCounting=530005301 := c26 h0 h1
theorem rank852347FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11732310901:ℕ).primeCounting=530017209 := c29 h0 h1
theorem rank852323FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11732641263:ℕ).primeCounting=530031610 := c33 h0 h1
theorem rank852301FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11732944112:ℕ).primeCounting=530044688 := c36 h0 h1
theorem rank852289FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11733109309:ℕ).primeCounting=530051820 := c39 h0 h1
theorem rank852287FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11733136842:ℕ).primeCounting=530053022 := c40 h0 h1
theorem rank852263FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11733467251:ℕ).primeCounting=530067159 := c44 h0 h1
theorem rank852259FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11733522321:ℕ).primeCounting=530069633 := c45 h0 h1
theorem rank852253FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11733604927:ℕ).primeCounting=530073175 := c47 h0 h1
theorem rank852239FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11733797678:ℕ).primeCounting=530081380 := c49 h0 h1
theorem rank852233FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11733880288:ℕ).primeCounting=530084956 := c51 h0 h1
theorem rank852211FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11734183201:ℕ).primeCounting=530097892 := c55 h0 h1
theorem rank852199FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11734348432:ℕ).primeCounting=530105009 := c57 h0 h1
theorem rank852197FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11734375971:ℕ).primeCounting=530106195 := c58 h0 h1
theorem rank852191FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11734458589:ℕ).primeCounting=530109802 := c60 h0 h1
theorem rank852179FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11734623829:ℕ).primeCounting=530116862 := c62 h0 h1
end ConfirmedCensus11729756160To12107243520
