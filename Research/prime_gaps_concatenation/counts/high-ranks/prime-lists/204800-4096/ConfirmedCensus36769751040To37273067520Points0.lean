module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36769751040To37273067520Boundaries
import ConfirmedCensus36769751040To37273067520Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36769751040To37273067520
theorem c32 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773560320=1579567458 :=
  positive_midpoint (a:=36769751040) (b:=36773560320) (c:=36777246720) (lo:=1579410911) (mid:=1579567458) (hi:=1579719157) (u:=156547) (v:=151699) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771717120=1579491626 :=
  positive_midpoint (a:=36769751040) (b:=36771717120) (c:=36773560320) (lo:=1579410911) (mid:=1579491626) (hi:=1579567458) (u:=80715) (v:=75832) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770734080=1579451403 :=
  positive_midpoint (a:=36769751040) (b:=36770734080) (c:=36771717120) (lo:=1579410911) (mid:=1579451403) (hi:=1579491626) (u:=40492) (v:=40223) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770242560=1579431235 :=
  positive_midpoint (a:=36769751040) (b:=36770242560) (c:=36770734080) (lo:=1579410911) (mid:=1579431235) (hi:=1579451403) (u:=20324) (v:=20168) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36769996800=1579420960 :=
  positive_midpoint (a:=36769751040) (b:=36769996800) (c:=36770242560) (lo:=1579410911) (mid:=1579420960) (hi:=1579431235) (u:=10049) (v:=10275) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36769873920=1579415921 :=
  positive_midpoint (a:=36769751040) (b:=36769873920) (c:=36769996800) (lo:=1579410911) (mid:=1579415921) (hi:=1579420960) (u:=5010) (v:=5039) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770119680=1579426149 :=
  positive_midpoint (a:=36769996800) (b:=36770119680) (c:=36770242560) (lo:=1579420960) (mid:=1579426149) (hi:=1579431235) (u:=5189) (v:=5086) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770488320=1579441361 :=
  positive_midpoint (a:=36770242560) (b:=36770488320) (c:=36770734080) (lo:=1579431235) (mid:=1579441361) (hi:=1579451403) (u:=10126) (v:=10042) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770365440=1579436315 :=
  positive_midpoint (a:=36770242560) (b:=36770365440) (c:=36770488320) (lo:=1579431235) (mid:=1579436315) (hi:=1579441361) (u:=5080) (v:=5046) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770611200=1579446405 :=
  positive_midpoint (a:=36770488320) (b:=36770611200) (c:=36770734080) (lo:=1579441361) (mid:=1579446405) (hi:=1579451403) (u:=5044) (v:=4998) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771225600=1579471596 :=
  positive_midpoint (a:=36770734080) (b:=36771225600) (c:=36771717120) (lo:=1579451403) (mid:=1579471596) (hi:=1579491626) (u:=20193) (v:=20030) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770979840=1579461447 :=
  positive_midpoint (a:=36770734080) (b:=36770979840) (c:=36771225600) (lo:=1579451403) (mid:=1579461447) (hi:=1579471596) (u:=10044) (v:=10149) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36770856960=1579456456 :=
  positive_midpoint (a:=36770734080) (b:=36770856960) (c:=36770979840) (lo:=1579451403) (mid:=1579456456) (hi:=1579461447) (u:=5053) (v:=4991) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771102720=1579466521 :=
  positive_midpoint (a:=36770979840) (b:=36771102720) (c:=36771225600) (lo:=1579461447) (mid:=1579466521) (hi:=1579471596) (u:=5074) (v:=5075) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771471360=1579481586 :=
  positive_midpoint (a:=36771225600) (b:=36771471360) (c:=36771717120) (lo:=1579471596) (mid:=1579481586) (hi:=1579491626) (u:=9990) (v:=10040) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771348480=1579476568 :=
  positive_midpoint (a:=36771225600) (b:=36771348480) (c:=36771471360) (lo:=1579471596) (mid:=1579476568) (hi:=1579481586) (u:=4972) (v:=5018) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771594240=1579486627 :=
  positive_midpoint (a:=36771471360) (b:=36771594240) (c:=36771717120) (lo:=1579481586) (mid:=1579486627) (hi:=1579491626) (u:=5041) (v:=4999) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772700160=1579532134 :=
  positive_midpoint (a:=36771717120) (b:=36772700160) (c:=36773560320) (lo:=1579491626) (mid:=1579532134) (hi:=1579567458) (u:=40508) (v:=35324) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772208640=1579511825 :=
  positive_midpoint (a:=36771717120) (b:=36772208640) (c:=36772700160) (lo:=1579491626) (mid:=1579511825) (hi:=1579532134) (u:=20199) (v:=20309) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771962880=1579501741 :=
  positive_midpoint (a:=36771717120) (b:=36771962880) (c:=36772208640) (lo:=1579491626) (mid:=1579501741) (hi:=1579511825) (u:=10115) (v:=10084) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36771840000=1579496742 :=
  positive_midpoint (a:=36771717120) (b:=36771840000) (c:=36771962880) (lo:=1579491626) (mid:=1579496742) (hi:=1579501741) (u:=5116) (v:=4999) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772085760=1579506823 :=
  positive_midpoint (a:=36771962880) (b:=36772085760) (c:=36772208640) (lo:=1579501741) (mid:=1579506823) (hi:=1579511825) (u:=5082) (v:=5002) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772454400=1579521968 :=
  positive_midpoint (a:=36772208640) (b:=36772454400) (c:=36772700160) (lo:=1579511825) (mid:=1579521968) (hi:=1579532134) (u:=10143) (v:=10166) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772331520=1579516914 :=
  positive_midpoint (a:=36772208640) (b:=36772331520) (c:=36772454400) (lo:=1579511825) (mid:=1579516914) (hi:=1579521968) (u:=5089) (v:=5054) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772577280=1579527048 :=
  positive_midpoint (a:=36772454400) (b:=36772577280) (c:=36772700160) (lo:=1579521968) (mid:=1579527048) (hi:=1579532134) (u:=5080) (v:=5086) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773068800=1579547215 :=
  positive_midpoint (a:=36772700160) (b:=36773068800) (c:=36773560320) (lo:=1579532134) (mid:=1579547215) (hi:=1579567458) (u:=15081) (v:=20243) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772945920=1579542131 :=
  positive_midpoint (a:=36772700160) (b:=36772945920) (c:=36773068800) (lo:=1579532134) (mid:=1579542131) (hi:=1579547215) (u:=9997) (v:=5084) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772823040=1579537122 :=
  positive_midpoint (a:=36772700160) (b:=36772823040) (c:=36772945920) (lo:=1579532134) (mid:=1579537122) (hi:=1579542131) (u:=4988) (v:=5009) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36772952758=1579542392 :=
  positive_midpoint (a:=36772945920) (b:=36772952758) (c:=36773068800) (lo:=1579542131) (mid:=1579542392) (hi:=1579547215) (u:=261) (v:=4823) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773314560=1579557232 :=
  positive_midpoint (a:=36773068800) (b:=36773314560) (c:=36773560320) (lo:=1579547215) (mid:=1579557232) (hi:=1579567458) (u:=10017) (v:=10226) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773191680=1579552218 :=
  positive_midpoint (a:=36773068800) (b:=36773191680) (c:=36773314560) (lo:=1579547215) (mid:=1579552218) (hi:=1579557232) (u:=5003) (v:=5014) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773437440=1579562406 :=
  positive_midpoint (a:=36773314560) (b:=36773437440) (c:=36773560320) (lo:=1579557232) (mid:=1579562406) (hi:=1579567458) (u:=5174) (v:=5052) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775403520=1579643386 :=
  positive_midpoint (a:=36773560320) (b:=36775403520) (c:=36777246720) (lo:=1579567458) (mid:=1579643386) (hi:=1579719157) (u:=75928) (v:=75771) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774543360=1579608023 :=
  positive_midpoint (a:=36773560320) (b:=36774543360) (c:=36775403520) (lo:=1579567458) (mid:=1579608023) (hi:=1579643386) (u:=40565) (v:=35363) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774051840=1579587746 :=
  positive_midpoint (a:=36773560320) (b:=36774051840) (c:=36774543360) (lo:=1579567458) (mid:=1579587746) (hi:=1579608023) (u:=20288) (v:=20277) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773806080=1579577584 :=
  positive_midpoint (a:=36773560320) (b:=36773806080) (c:=36774051840) (lo:=1579567458) (mid:=1579577584) (hi:=1579587746) (u:=10126) (v:=10162) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773683200=1579572564 :=
  positive_midpoint (a:=36773560320) (b:=36773683200) (c:=36773806080) (lo:=1579567458) (mid:=1579572564) (hi:=1579577584) (u:=5106) (v:=5020) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36773928960=1579582665 :=
  positive_midpoint (a:=36773806080) (b:=36773928960) (c:=36774051840) (lo:=1579577584) (mid:=1579582665) (hi:=1579587746) (u:=5081) (v:=5081) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774297600=1579597858 :=
  positive_midpoint (a:=36774051840) (b:=36774297600) (c:=36774543360) (lo:=1579587746) (mid:=1579597858) (hi:=1579608023) (u:=10112) (v:=10165) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774174720=1579592765 :=
  positive_midpoint (a:=36774051840) (b:=36774174720) (c:=36774297600) (lo:=1579587746) (mid:=1579592765) (hi:=1579597858) (u:=5019) (v:=5093) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774420480=1579602933 :=
  positive_midpoint (a:=36774297600) (b:=36774420480) (c:=36774543360) (lo:=1579597858) (mid:=1579602933) (hi:=1579608023) (u:=5075) (v:=5090) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774912000=1579623154 :=
  positive_midpoint (a:=36774543360) (b:=36774912000) (c:=36775403520) (lo:=1579608023) (mid:=1579623154) (hi:=1579643386) (u:=15131) (v:=20232) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774666240=1579613101 :=
  positive_midpoint (a:=36774543360) (b:=36774666240) (c:=36774912000) (lo:=1579608023) (mid:=1579613101) (hi:=1579623154) (u:=5078) (v:=10053) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774575530=1579609371 :=
  positive_midpoint (a:=36774543360) (b:=36774575530) (c:=36774666240) (lo:=1579608023) (mid:=1579609371) (hi:=1579613101) (u:=1348) (v:=3730) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36774789120=1579618120 :=
  positive_midpoint (a:=36774666240) (b:=36774789120) (c:=36774912000) (lo:=1579613101) (mid:=1579618120) (hi:=1579623154) (u:=5019) (v:=5034) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775157760=1579633279 :=
  positive_midpoint (a:=36774912000) (b:=36775157760) (c:=36775403520) (lo:=1579623154) (mid:=1579633279) (hi:=1579643386) (u:=10125) (v:=10107) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775034880=1579628212 :=
  positive_midpoint (a:=36774912000) (b:=36775034880) (c:=36775157760) (lo:=1579623154) (mid:=1579628212) (hi:=1579633279) (u:=5058) (v:=5067) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775280640=1579638344 :=
  positive_midpoint (a:=36775157760) (b:=36775280640) (c:=36775403520) (lo:=1579633279) (mid:=1579638344) (hi:=1579643386) (u:=5065) (v:=5042) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776263680=1579678652 :=
  positive_midpoint (a:=36775403520) (b:=36776263680) (c:=36777246720) (lo:=1579643386) (mid:=1579678652) (hi:=1579719157) (u:=35266) (v:=40505) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775772160=1579658445 :=
  positive_midpoint (a:=36775403520) (b:=36775772160) (c:=36776263680) (lo:=1579643386) (mid:=1579658445) (hi:=1579678652) (u:=15059) (v:=20207) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775649280=1579653407 :=
  positive_midpoint (a:=36775403520) (b:=36775649280) (c:=36775772160) (lo:=1579643386) (mid:=1579653407) (hi:=1579658445) (u:=10021) (v:=5038) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775526400=1579648417 :=
  positive_midpoint (a:=36775403520) (b:=36775526400) (c:=36775649280) (lo:=1579643386) (mid:=1579648417) (hi:=1579653407) (u:=5031) (v:=4990) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775657457=1579653725 :=
  positive_midpoint (a:=36775649280) (b:=36775657457) (c:=36775772160) (lo:=1579653407) (mid:=1579653725) (hi:=1579658445) (u:=318) (v:=4720) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776017920=1579668484 :=
  positive_midpoint (a:=36775772160) (b:=36776017920) (c:=36776263680) (lo:=1579658445) (mid:=1579668484) (hi:=1579678652) (u:=10039) (v:=10168) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36775895040=1579663464 :=
  positive_midpoint (a:=36775772160) (b:=36775895040) (c:=36776017920) (lo:=1579658445) (mid:=1579663464) (hi:=1579668484) (u:=5019) (v:=5020) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776140800=1579673495 :=
  positive_midpoint (a:=36776017920) (b:=36776140800) (c:=36776263680) (lo:=1579668484) (mid:=1579673495) (hi:=1579678652) (u:=5011) (v:=5157) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776755200=1579699016 :=
  positive_midpoint (a:=36776263680) (b:=36776755200) (c:=36777246720) (lo:=1579678652) (mid:=1579699016) (hi:=1579719157) (u:=20364) (v:=20141) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776509440=1579688776 :=
  positive_midpoint (a:=36776263680) (b:=36776509440) (c:=36776755200) (lo:=1579678652) (mid:=1579688776) (hi:=1579699016) (u:=10124) (v:=10240) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776386560=1579683739 :=
  positive_midpoint (a:=36776263680) (b:=36776386560) (c:=36776509440) (lo:=1579678652) (mid:=1579683739) (hi:=1579688776) (u:=5087) (v:=5037) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776632320=1579693920 :=
  positive_midpoint (a:=36776509440) (b:=36776632320) (c:=36776755200) (lo:=1579688776) (mid:=1579693920) (hi:=1579699016) (u:=5144) (v:=5096) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36777000960=1579709055 :=
  positive_midpoint (a:=36776755200) (b:=36777000960) (c:=36777246720) (lo:=1579699016) (mid:=1579709055) (hi:=1579719157) (u:=10039) (v:=10102) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36776878080=1579704058 :=
  positive_midpoint (a:=36776755200) (b:=36776878080) (c:=36777000960) (lo:=1579699016) (mid:=1579704058) (hi:=1579709055) (u:=5042) (v:=4997) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36777123840=1579714126 :=
  positive_midpoint (a:=36777000960) (b:=36777123840) (c:=36777246720) (lo:=1579709055) (mid:=1579714126) (hi:=1579719157) (u:=5071) (v:=5031) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank271939FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36772952757:ℕ).primeCounting=1579542392 := c27 h0 h1
theorem rank271927FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36774575529:ℕ).primeCounting=1579609371 := c41 h0 h1
theorem rank271919FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36775657456:ℕ).primeCounting=1579653725 := c51 h0 h1
end ConfirmedCensus36769751040To37273067520
