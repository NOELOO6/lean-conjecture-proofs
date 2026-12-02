module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c32 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170135040=931482913 :=
  positive_midpoint (a:=21166940160) (b:=21170135040) (c:=21173329920) (lo:=931348210) (mid:=931482913) (hi:=931617469) (u:=134703) (v:=134556) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168546081=931415950 :=
  positive_midpoint (a:=21166940160) (b:=21168546081) (c:=21170135040) (lo:=931348210) (mid:=931415950) (hi:=931482913) (u:=67740) (v:=66963) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167800320=931384563 :=
  positive_midpoint (a:=21166940160) (b:=21167800320) (c:=21168546081) (lo:=931348210) (mid:=931384563) (hi:=931415950) (u:=36353) (v:=31387) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167431680=931369059 :=
  positive_midpoint (a:=21166940160) (b:=21167431680) (c:=21167800320) (lo:=931348210) (mid:=931369059) (hi:=931384563) (u:=20849) (v:=15504) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167185920=931358522 :=
  positive_midpoint (a:=21166940160) (b:=21167185920) (c:=21167431680) (lo:=931348210) (mid:=931358522) (hi:=931369059) (u:=10312) (v:=10537) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167063040=931353326 :=
  positive_midpoint (a:=21166940160) (b:=21167063040) (c:=21167185920) (lo:=931348210) (mid:=931353326) (hi:=931358522) (u:=5116) (v:=5196) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167308800=931363779 :=
  positive_midpoint (a:=21167185920) (b:=21167308800) (c:=21167431680) (lo:=931358522) (mid:=931363779) (hi:=931369059) (u:=5257) (v:=5280) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167560291=931374565 :=
  positive_midpoint (a:=21167431680) (b:=21167560291) (c:=21167800320) (lo:=931369059) (mid:=931374565) (hi:=931384563) (u:=5506) (v:=9998) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167554560=931374314 :=
  positive_midpoint (a:=21167431680) (b:=21167554560) (c:=21167560291) (lo:=931369059) (mid:=931374314) (hi:=931374565) (u:=5255) (v:=251) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167677440=931379451 :=
  positive_midpoint (a:=21167560291) (b:=21167677440) (c:=21167800320) (lo:=931374565) (mid:=931379451) (hi:=931384563) (u:=4886) (v:=5112) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168168960=931400053 :=
  positive_midpoint (a:=21167800320) (b:=21168168960) (c:=21168546081) (lo:=931384563) (mid:=931400053) (hi:=931415950) (u:=15490) (v:=15897) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168008366=931393291 :=
  positive_midpoint (a:=21167800320) (b:=21168008366) (c:=21168168960) (lo:=931384563) (mid:=931393291) (hi:=931400053) (u:=8728) (v:=6762) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21167923200=931389718 :=
  positive_midpoint (a:=21167800320) (b:=21167923200) (c:=21168008366) (lo:=931384563) (mid:=931389718) (hi:=931393291) (u:=5155) (v:=3573) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168046080=931394829 :=
  positive_midpoint (a:=21168008366) (b:=21168046080) (c:=21168168960) (lo:=931393291) (mid:=931394829) (hi:=931400053) (u:=1538) (v:=5224) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168414720=931410451 :=
  positive_midpoint (a:=21168168960) (b:=21168414720) (c:=21168546081) (lo:=931400053) (mid:=931410451) (hi:=931415950) (u:=10398) (v:=5499) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168291840=931405301 :=
  positive_midpoint (a:=21168168960) (b:=21168291840) (c:=21168414720) (lo:=931400053) (mid:=931405301) (hi:=931410451) (u:=5248) (v:=5150) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168537600=931415579 :=
  positive_midpoint (a:=21168414720) (b:=21168537600) (c:=21168546081) (lo:=931410451) (mid:=931415579) (hi:=931415950) (u:=5128) (v:=371) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169274880=931446644 :=
  positive_midpoint (a:=21168546081) (b:=21169274880) (c:=21170135040) (lo:=931415950) (mid:=931446644) (hi:=931482913) (u:=30694) (v:=36269) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168904573=931431022 :=
  positive_midpoint (a:=21168546081) (b:=21168904573) (c:=21169274880) (lo:=931415950) (mid:=931431022) (hi:=931446644) (u:=15072) (v:=15622) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168783360=931425853 :=
  positive_midpoint (a:=21168546081) (b:=21168783360) (c:=21168904573) (lo:=931415950) (mid:=931425853) (hi:=931431022) (u:=9903) (v:=5169) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168660480=931420730 :=
  positive_midpoint (a:=21168546081) (b:=21168660480) (c:=21168783360) (lo:=931415950) (mid:=931420730) (hi:=931425853) (u:=4780) (v:=5123) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168814949=931427185 :=
  positive_midpoint (a:=21168783360) (b:=21168814949) (c:=21168904573) (lo:=931425853) (mid:=931427185) (hi:=931431022) (u:=1332) (v:=3837) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169029120=931436280 :=
  positive_midpoint (a:=21168904573) (b:=21169029120) (c:=21169274880) (lo:=931431022) (mid:=931436280) (hi:=931446644) (u:=5258) (v:=10364) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21168906240=931431093 :=
  positive_midpoint (a:=21168904573) (b:=21168906240) (c:=21169029120) (lo:=931431022) (mid:=931431093) (hi:=931436280) (u:=71) (v:=5187) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169152000=931441522 :=
  positive_midpoint (a:=21169029120) (b:=21169152000) (c:=21169274880) (lo:=931436280) (mid:=931441522) (hi:=931446644) (u:=5242) (v:=5122) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169766400=931467251 :=
  positive_midpoint (a:=21169274880) (b:=21169766400) (c:=21170135040) (lo:=931446644) (mid:=931467251) (hi:=931482913) (u:=20607) (v:=15662) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169520640=931456929 :=
  positive_midpoint (a:=21169274880) (b:=21169520640) (c:=21169766400) (lo:=931446644) (mid:=931456929) (hi:=931467251) (u:=10285) (v:=10322) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169397760=931451825 :=
  positive_midpoint (a:=21169274880) (b:=21169397760) (c:=21169520640) (lo:=931446644) (mid:=931451825) (hi:=931456929) (u:=5181) (v:=5104) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169643520=931462100 :=
  positive_midpoint (a:=21169520640) (b:=21169643520) (c:=21169766400) (lo:=931456929) (mid:=931462100) (hi:=931467251) (u:=5171) (v:=5151) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169890489=931472500 :=
  positive_midpoint (a:=21169766400) (b:=21169890489) (c:=21170135040) (lo:=931467251) (mid:=931472500) (hi:=931482913) (u:=5249) (v:=10413) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21169889280=931472449 :=
  positive_midpoint (a:=21169766400) (b:=21169889280) (c:=21169890489) (lo:=931467251) (mid:=931472449) (hi:=931472500) (u:=5198) (v:=51) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170012160=931477740 :=
  positive_midpoint (a:=21169890489) (b:=21170012160) (c:=21170135040) (lo:=931472500) (mid:=931477740) (hi:=931482913) (u:=5240) (v:=5173) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171732480=931550244 :=
  positive_midpoint (a:=21170135040) (b:=21171732480) (c:=21173329920) (lo:=931482913) (mid:=931550244) (hi:=931617469) (u:=67331) (v:=67225) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170995200=931519118 :=
  positive_midpoint (a:=21170135040) (b:=21170995200) (c:=21171732480) (lo:=931482913) (mid:=931519118) (hi:=931550244) (u:=36205) (v:=31126) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170626560=931503565 :=
  positive_midpoint (a:=21170135040) (b:=21170626560) (c:=21170995200) (lo:=931482913) (mid:=931503565) (hi:=931519118) (u:=20652) (v:=15553) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170380800=931493281 :=
  positive_midpoint (a:=21170135040) (b:=21170380800) (c:=21170626560) (lo:=931482913) (mid:=931493281) (hi:=931503565) (u:=10368) (v:=10284) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170257920=931488035 :=
  positive_midpoint (a:=21170135040) (b:=21170257920) (c:=21170380800) (lo:=931482913) (mid:=931488035) (hi:=931493281) (u:=5122) (v:=5246) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170503680=931498447 :=
  positive_midpoint (a:=21170380800) (b:=21170503680) (c:=21170626560) (lo:=931493281) (mid:=931498447) (hi:=931503565) (u:=5166) (v:=5118) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170786855=931510310 :=
  positive_midpoint (a:=21170626560) (b:=21170786855) (c:=21170995200) (lo:=931503565) (mid:=931510310) (hi:=931519118) (u:=6745) (v:=8808) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170749440=931508696 :=
  positive_midpoint (a:=21170626560) (b:=21170749440) (c:=21170786855) (lo:=931503565) (mid:=931508696) (hi:=931510310) (u:=5131) (v:=1614) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21170872320=931513969 :=
  positive_midpoint (a:=21170786855) (b:=21170872320) (c:=21170995200) (lo:=931510310) (mid:=931513969) (hi:=931519118) (u:=3659) (v:=5149) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171486720=931539909 :=
  positive_midpoint (a:=21170995200) (b:=21171486720) (c:=21171732480) (lo:=931519118) (mid:=931539909) (hi:=931550244) (u:=20791) (v:=10335) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171240960=931529462 :=
  positive_midpoint (a:=21170995200) (b:=21171240960) (c:=21171486720) (lo:=931519118) (mid:=931529462) (hi:=931539909) (u:=10344) (v:=10447) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171118080=931524280 :=
  positive_midpoint (a:=21170995200) (b:=21171118080) (c:=21171240960) (lo:=931519118) (mid:=931524280) (hi:=931529462) (u:=5162) (v:=5182) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171363840=931534653 :=
  positive_midpoint (a:=21171240960) (b:=21171363840) (c:=21171486720) (lo:=931529462) (mid:=931534653) (hi:=931539909) (u:=5191) (v:=5256) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171593650=931544436 :=
  positive_midpoint (a:=21171486720) (b:=21171593650) (c:=21171732480) (lo:=931539909) (mid:=931544436) (hi:=931550244) (u:=4527) (v:=5808) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171504003=931540650 :=
  positive_midpoint (a:=21171486720) (b:=21171504003) (c:=21171593650) (lo:=931539909) (mid:=931540650) (hi:=931544436) (u:=741) (v:=3786) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171609600=931545075 :=
  positive_midpoint (a:=21171593650) (b:=21171609600) (c:=21171732480) (lo:=931544436) (mid:=931545075) (hi:=931550244) (u:=639) (v:=5169) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172579816=931585860 :=
  positive_midpoint (a:=21171732480) (b:=21172579816) (c:=21173329920) (lo:=931550244) (mid:=931585860) (hi:=931617469) (u:=35616) (v:=31609) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172131547=931567008 :=
  positive_midpoint (a:=21171732480) (b:=21172131547) (c:=21172579816) (lo:=931550244) (mid:=931567008) (hi:=931585860) (u:=16764) (v:=18852) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171978240=931560593 :=
  positive_midpoint (a:=21171732480) (b:=21171978240) (c:=21172131547) (lo:=931550244) (mid:=931560593) (hi:=931567008) (u:=10349) (v:=6415) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21171855360=931555453 :=
  positive_midpoint (a:=21171732480) (b:=21171855360) (c:=21171978240) (lo:=931550244) (mid:=931555453) (hi:=931560593) (u:=5209) (v:=5140) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172101120=931565766 :=
  positive_midpoint (a:=21171978240) (b:=21172101120) (c:=21172131547) (lo:=931560593) (mid:=931565766) (hi:=931567008) (u:=5173) (v:=1242) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172346880=931576125 :=
  positive_midpoint (a:=21172131547) (b:=21172346880) (c:=21172579816) (lo:=931567008) (mid:=931576125) (hi:=931585860) (u:=9117) (v:=9735) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172224000=931570896 :=
  positive_midpoint (a:=21172131547) (b:=21172224000) (c:=21172346880) (lo:=931567008) (mid:=931570896) (hi:=931576125) (u:=3888) (v:=5229) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172469760=931581273 :=
  positive_midpoint (a:=21172346880) (b:=21172469760) (c:=21172579816) (lo:=931576125) (mid:=931581273) (hi:=931585860) (u:=5148) (v:=4587) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172938444=931601116 :=
  positive_midpoint (a:=21172579816) (b:=21172938444) (c:=21173329920) (lo:=931585860) (mid:=931601116) (hi:=931617469) (u:=15256) (v:=16353) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172715520=931591630 :=
  positive_midpoint (a:=21172579816) (b:=21172715520) (c:=21172938444) (lo:=931585860) (mid:=931591630) (hi:=931601116) (u:=5770) (v:=9486) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172592640=931586385 :=
  positive_midpoint (a:=21172579816) (b:=21172592640) (c:=21172715520) (lo:=931585860) (mid:=931586385) (hi:=931591630) (u:=525) (v:=5245) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172838400=931596863 :=
  positive_midpoint (a:=21172715520) (b:=21172838400) (c:=21172938444) (lo:=931591630) (mid:=931596863) (hi:=931601116) (u:=5233) (v:=4253) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173084160=931607186 :=
  positive_midpoint (a:=21172938444) (b:=21173084160) (c:=21173329920) (lo:=931601116) (mid:=931607186) (hi:=931617469) (u:=6070) (v:=10283) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21172961280=931602061 :=
  positive_midpoint (a:=21172938444) (b:=21172961280) (c:=21173084160) (lo:=931601116) (mid:=931602061) (hi:=931607186) (u:=945) (v:=5125) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173207040=931612352 :=
  positive_midpoint (a:=21173084160) (b:=21173207040) (c:=21173329920) (lo:=931607186) (mid:=931612352) (hi:=931617469) (u:=5166) (v:=5117) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank472421FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21167560290:ℕ).primeCounting=931374565 := c6 h0 h1
theorem rank472411FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21168008365:ℕ).primeCounting=931393291 := c10 h0 h1
theorem rank472399FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21168546080:ℕ).primeCounting=931415950 := c16 h0 h1
theorem rank472393FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21168814948:ℕ).primeCounting=931427185 := c19 h0 h1
theorem rank472391FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21168904572:ℕ).primeCounting=931431022 := c20 h0 h1
theorem rank472369FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21169890488:ℕ).primeCounting=931472500 := c30 h0 h1
theorem rank472349FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21170786854:ℕ).primeCounting=931510310 := c38 h0 h1
theorem rank472333FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21171504002:ℕ).primeCounting=931540650 := c45 h0 h1
theorem rank472331FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21171593649:ℕ).primeCounting=931544436 := c46 h0 h1
theorem rank472319FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21172131546:ℕ).primeCounting=931567008 := c52 h0 h1
theorem rank472309FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21172579815:ℕ).primeCounting=931585860 := c56 h0 h1
theorem rank472301FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21172938443:ℕ).primeCounting=931601116 := c60 h0 h1
end ConfirmedCensus21166940160To21670256640
