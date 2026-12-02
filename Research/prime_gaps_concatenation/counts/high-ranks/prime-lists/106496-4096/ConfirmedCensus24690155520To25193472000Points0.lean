module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24690155520To25193472000Boundaries
import ConfirmedCensus24690155520To25193472000Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24690155520To25193472000
theorem c32 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693350400=1079176203 :=
  positive_midpoint (a:=24690155520) (b:=24693350400) (c:=24696913920) (lo:=1079042718) (mid:=1079176203) (hi:=1079325287) (u:=133485) (v:=149084) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691875840=1079114571 :=
  positive_midpoint (a:=24690155520) (b:=24691875840) (c:=24693350400) (lo:=1079042718) (mid:=1079114571) (hi:=1079176203) (u:=71853) (v:=61632) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691015680=1079078512 :=
  positive_midpoint (a:=24690155520) (b:=24691015680) (c:=24691875840) (lo:=1079042718) (mid:=1079078512) (hi:=1079114571) (u:=35794) (v:=36059) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690647040=1079063233 :=
  positive_midpoint (a:=24690155520) (b:=24690647040) (c:=24691015680) (lo:=1079042718) (mid:=1079063233) (hi:=1079078512) (u:=20515) (v:=15279) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690401280=1079053066 :=
  positive_midpoint (a:=24690155520) (b:=24690401280) (c:=24690647040) (lo:=1079042718) (mid:=1079053066) (hi:=1079063233) (u:=10348) (v:=10167) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690278400=1079047911 :=
  positive_midpoint (a:=24690155520) (b:=24690278400) (c:=24690401280) (lo:=1079042718) (mid:=1079047911) (hi:=1079053066) (u:=5193) (v:=5155) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690524160=1079058120 :=
  positive_midpoint (a:=24690401280) (b:=24690524160) (c:=24690647040) (lo:=1079053066) (mid:=1079058120) (hi:=1079063233) (u:=5054) (v:=5113) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690769920=1079068362 :=
  positive_midpoint (a:=24690647040) (b:=24690769920) (c:=24691015680) (lo:=1079063233) (mid:=1079068362) (hi:=1079078512) (u:=5129) (v:=10150) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690687414=1079064958 :=
  positive_midpoint (a:=24690647040) (b:=24690687414) (c:=24690769920) (lo:=1079063233) (mid:=1079064958) (hi:=1079068362) (u:=1725) (v:=3404) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690892800=1079073429 :=
  positive_midpoint (a:=24690769920) (b:=24690892800) (c:=24691015680) (lo:=1079068362) (mid:=1079073429) (hi:=1079078512) (u:=5067) (v:=5083) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691384320=1079093987 :=
  positive_midpoint (a:=24691015680) (b:=24691384320) (c:=24691875840) (lo:=1079078512) (mid:=1079093987) (hi:=1079114571) (u:=15475) (v:=20584) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691261440=1079088812 :=
  positive_midpoint (a:=24691015680) (b:=24691261440) (c:=24691384320) (lo:=1079078512) (mid:=1079088812) (hi:=1079093987) (u:=10300) (v:=5175) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691138560=1079083675 :=
  positive_midpoint (a:=24691015680) (b:=24691138560) (c:=24691261440) (lo:=1079078512) (mid:=1079083675) (hi:=1079088812) (u:=5163) (v:=5137) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691297059=1079090300 :=
  positive_midpoint (a:=24691261440) (b:=24691297059) (c:=24691384320) (lo:=1079088812) (mid:=1079090300) (hi:=1079093987) (u:=1488) (v:=3687) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691630080=1079104218 :=
  positive_midpoint (a:=24691384320) (b:=24691630080) (c:=24691875840) (lo:=1079093987) (mid:=1079104218) (hi:=1079114571) (u:=10231) (v:=10353) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691507200=1079099115 :=
  positive_midpoint (a:=24691384320) (b:=24691507200) (c:=24691630080) (lo:=1079093987) (mid:=1079099115) (hi:=1079104218) (u:=5128) (v:=5103) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691752960=1079109389 :=
  positive_midpoint (a:=24691630080) (b:=24691752960) (c:=24691875840) (lo:=1079104218) (mid:=1079109389) (hi:=1079114571) (u:=5171) (v:=5182) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692613120=1079145245 :=
  positive_midpoint (a:=24691875840) (b:=24692613120) (c:=24693350400) (lo:=1079114571) (mid:=1079145245) (hi:=1079176203) (u:=30674) (v:=30958) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692367360=1079135091 :=
  positive_midpoint (a:=24691875840) (b:=24692367360) (c:=24692613120) (lo:=1079114571) (mid:=1079135091) (hi:=1079145245) (u:=20520) (v:=10154) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692121600=1079124849 :=
  positive_midpoint (a:=24691875840) (b:=24692121600) (c:=24692367360) (lo:=1079114571) (mid:=1079124849) (hi:=1079135091) (u:=10278) (v:=10242) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24691998720=1079119662 :=
  positive_midpoint (a:=24691875840) (b:=24691998720) (c:=24692121600) (lo:=1079114571) (mid:=1079119662) (hi:=1079124849) (u:=5091) (v:=5187) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692244480=1079129917 :=
  positive_midpoint (a:=24692121600) (b:=24692244480) (c:=24692367360) (lo:=1079124849) (mid:=1079129917) (hi:=1079135091) (u:=5068) (v:=5174) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692490240=1079140234 :=
  positive_midpoint (a:=24692367360) (b:=24692490240) (c:=24692613120) (lo:=1079135091) (mid:=1079140234) (hi:=1079145245) (u:=5143) (v:=5011) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692394496=1079136244 :=
  positive_midpoint (a:=24692367360) (b:=24692394496) (c:=24692490240) (lo:=1079135091) (mid:=1079136244) (hi:=1079140234) (u:=1153) (v:=3990) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692516440=1079141300 :=
  positive_midpoint (a:=24692490240) (b:=24692516440) (c:=24692613120) (lo:=1079140234) (mid:=1079141300) (hi:=1079145245) (u:=1066) (v:=3945) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692981760=1079160675 :=
  positive_midpoint (a:=24692613120) (b:=24692981760) (c:=24693350400) (lo:=1079145245) (mid:=1079160675) (hi:=1079176203) (u:=15430) (v:=15528) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692760330=1079151395 :=
  positive_midpoint (a:=24692613120) (b:=24692760330) (c:=24692981760) (lo:=1079145245) (mid:=1079151395) (hi:=1079160675) (u:=6150) (v:=9280) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692736000=1079150373 :=
  positive_midpoint (a:=24692613120) (b:=24692736000) (c:=24692760330) (lo:=1079145245) (mid:=1079150373) (hi:=1079151395) (u:=5128) (v:=1022) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24692858880=1079155520 :=
  positive_midpoint (a:=24692760330) (b:=24692858880) (c:=24692981760) (lo:=1079151395) (mid:=1079155520) (hi:=1079160675) (u:=4125) (v:=5155) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693227520=1079171025 :=
  positive_midpoint (a:=24692981760) (b:=24693227520) (c:=24693350400) (lo:=1079160675) (mid:=1079171025) (hi:=1079176203) (u:=10350) (v:=5178) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693104640=1079165880 :=
  positive_midpoint (a:=24692981760) (b:=24693104640) (c:=24693227520) (lo:=1079160675) (mid:=1079165880) (hi:=1079171025) (u:=5205) (v:=5145) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693248126=1079171905 :=
  positive_midpoint (a:=24693227520) (b:=24693248126) (c:=24693350400) (lo:=1079171025) (mid:=1079171905) (hi:=1079176203) (u:=880) (v:=4298) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694955562=1079243529 :=
  positive_midpoint (a:=24693350400) (b:=24694955562) (c:=24696913920) (lo:=1079176203) (mid:=1079243529) (hi:=1079325287) (u:=67326) (v:=81758) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694210560=1079212169 :=
  positive_midpoint (a:=24693350400) (b:=24694210560) (c:=24694955562) (lo:=1079176203) (mid:=1079212169) (hi:=1079243529) (u:=35966) (v:=31360) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693841920=1079196754 :=
  positive_midpoint (a:=24693350400) (b:=24693841920) (c:=24694210560) (lo:=1079176203) (mid:=1079196754) (hi:=1079212169) (u:=20551) (v:=15415) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693596160=1079186530 :=
  positive_midpoint (a:=24693350400) (b:=24693596160) (c:=24693841920) (lo:=1079176203) (mid:=1079186530) (hi:=1079196754) (u:=10327) (v:=10224) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693473280=1079181321 :=
  positive_midpoint (a:=24693350400) (b:=24693473280) (c:=24693596160) (lo:=1079176203) (mid:=1079181321) (hi:=1079186530) (u:=5118) (v:=5209) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693719040=1079191676 :=
  positive_midpoint (a:=24693596160) (b:=24693719040) (c:=24693841920) (lo:=1079186530) (mid:=1079191676) (hi:=1079196754) (u:=5146) (v:=5078) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693964800=1079201869 :=
  positive_midpoint (a:=24693841920) (b:=24693964800) (c:=24694210560) (lo:=1079196754) (mid:=1079201869) (hi:=1079212169) (u:=5115) (v:=10300) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24693857897=1079197437 :=
  positive_midpoint (a:=24693841920) (b:=24693857897) (c:=24693964800) (lo:=1079196754) (mid:=1079197437) (hi:=1079201869) (u:=683) (v:=4432) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694087680=1079207026 :=
  positive_midpoint (a:=24693964800) (b:=24694087680) (c:=24694210560) (lo:=1079201869) (mid:=1079207026) (hi:=1079212169) (u:=5157) (v:=5143) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694579200=1079227740 :=
  positive_midpoint (a:=24694210560) (b:=24694579200) (c:=24694955562) (lo:=1079212169) (mid:=1079227740) (hi:=1079243529) (u:=15571) (v:=15789) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694345736=1079217925 :=
  positive_midpoint (a:=24694210560) (b:=24694345736) (c:=24694579200) (lo:=1079212169) (mid:=1079217925) (hi:=1079227740) (u:=5756) (v:=9815) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694333440=1079217409 :=
  positive_midpoint (a:=24694210560) (b:=24694333440) (c:=24694345736) (lo:=1079212169) (mid:=1079217409) (hi:=1079217925) (u:=5240) (v:=516) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694456320=1079222579 :=
  positive_midpoint (a:=24694345736) (b:=24694456320) (c:=24694579200) (lo:=1079217925) (mid:=1079222579) (hi:=1079227740) (u:=4654) (v:=5161) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694824960=1079238063 :=
  positive_midpoint (a:=24694579200) (b:=24694824960) (c:=24694955562) (lo:=1079227740) (mid:=1079238063) (hi:=1079243529) (u:=10323) (v:=5466) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694702080=1079232894 :=
  positive_midpoint (a:=24694579200) (b:=24694702080) (c:=24694824960) (lo:=1079227740) (mid:=1079232894) (hi:=1079238063) (u:=5154) (v:=5169) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24694947840=1079243225 :=
  positive_midpoint (a:=24694824960) (b:=24694947840) (c:=24694955562) (lo:=1079238063) (mid:=1079243225) (hi:=1079243529) (u:=5162) (v:=304) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695930880=1079284201 :=
  positive_midpoint (a:=24694955562) (b:=24695930880) (c:=24696913920) (lo:=1079243529) (mid:=1079284201) (hi:=1079325287) (u:=40672) (v:=41086) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695439360=1079263765 :=
  positive_midpoint (a:=24694955562) (b:=24695439360) (c:=24695930880) (lo:=1079243529) (mid:=1079263765) (hi:=1079284201) (u:=20236) (v:=20436) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695193600=1079253489 :=
  positive_midpoint (a:=24694955562) (b:=24695193600) (c:=24695439360) (lo:=1079243529) (mid:=1079253489) (hi:=1079263765) (u:=9960) (v:=10276) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695070720=1079248377 :=
  positive_midpoint (a:=24694955562) (b:=24695070720) (c:=24695193600) (lo:=1079243529) (mid:=1079248377) (hi:=1079253489) (u:=4848) (v:=5112) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695316480=1079258656 :=
  positive_midpoint (a:=24695193600) (b:=24695316480) (c:=24695439360) (lo:=1079253489) (mid:=1079258656) (hi:=1079263765) (u:=5167) (v:=5109) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695685120=1079273993 :=
  positive_midpoint (a:=24695439360) (b:=24695685120) (c:=24695930880) (lo:=1079263765) (mid:=1079273993) (hi:=1079284201) (u:=10228) (v:=10208) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695562240=1079268813 :=
  positive_midpoint (a:=24695439360) (b:=24695562240) (c:=24695685120) (lo:=1079263765) (mid:=1079268813) (hi:=1079273993) (u:=5048) (v:=5180) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24695808000=1079279037 :=
  positive_midpoint (a:=24695685120) (b:=24695808000) (c:=24695930880) (lo:=1079273993) (mid:=1079279037) (hi:=1079284201) (u:=5044) (v:=5164) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696422400=1079304701 :=
  positive_midpoint (a:=24695930880) (b:=24696422400) (c:=24696913920) (lo:=1079284201) (mid:=1079304701) (hi:=1079325287) (u:=20500) (v:=20586) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696176640=1079294530 :=
  positive_midpoint (a:=24695930880) (b:=24696176640) (c:=24696422400) (lo:=1079284201) (mid:=1079294530) (hi:=1079304701) (u:=10329) (v:=10171) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696053760=1079289368 :=
  positive_midpoint (a:=24695930880) (b:=24696053760) (c:=24696176640) (lo:=1079284201) (mid:=1079289368) (hi:=1079294530) (u:=5167) (v:=5162) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696299520=1079299607 :=
  positive_midpoint (a:=24696176640) (b:=24696299520) (c:=24696422400) (lo:=1079294530) (mid:=1079299607) (hi:=1079304701) (u:=5077) (v:=5094) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696668160=1079314933 :=
  positive_midpoint (a:=24696422400) (b:=24696668160) (c:=24696913920) (lo:=1079304701) (mid:=1079314933) (hi:=1079325287) (u:=10232) (v:=10354) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696545280=1079309824 :=
  positive_midpoint (a:=24696422400) (b:=24696545280) (c:=24696668160) (lo:=1079304701) (mid:=1079309824) (hi:=1079314933) (u:=5123) (v:=5109) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696791040=1079320138 :=
  positive_midpoint (a:=24696668160) (b:=24696791040) (c:=24696913920) (lo:=1079314933) (mid:=1079320138) (hi:=1079325287) (u:=5205) (v:=5149) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank405011FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24690687413:ℕ).primeCounting=1079064958 := c5 h0 h1
theorem rank405001FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24691297058:ℕ).primeCounting=1079090300 := c11 h0 h1
theorem rank404983FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24692394495:ℕ).primeCounting=1079136244 := c21 h0 h1
theorem rank404981FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24692516439:ℕ).primeCounting=1079141300 := c23 h0 h1
theorem rank404977FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24692760329:ℕ).primeCounting=1079151395 := c26 h0 h1
theorem rank404969FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24693248125:ℕ).primeCounting=1079171905 := c31 h0 h1
theorem rank404959FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24693857896:ℕ).primeCounting=1079197437 := c37 h0 h1
theorem rank404951FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24694345735:ℕ).primeCounting=1079217925 := c42 h0 h1
theorem rank404941FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24694955561:ℕ).primeCounting=1079243529 := c48 h0 h1
end ConfirmedCensus24690155520To25193472000
