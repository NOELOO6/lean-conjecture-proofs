module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c32 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216934400=1226004451 :=
  positive_midpoint (a:=28213370880) (b:=28216934400) (c:=28220252160) (lo:=1225856640) (mid:=1226004451) (hi:=1226142434) (u:=147811) (v:=137983) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215091200=1225928032 :=
  positive_midpoint (a:=28213370880) (b:=28215091200) (c:=28216934400) (lo:=1225856640) (mid:=1225928032) (hi:=1226004451) (u:=71392) (v:=76419) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214231040=1225892194 :=
  positive_midpoint (a:=28213370880) (b:=28214231040) (c:=28215091200) (lo:=1225856640) (mid:=1225892194) (hi:=1225928032) (u:=35554) (v:=35838) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28213739520=1225871852 :=
  positive_midpoint (a:=28213370880) (b:=28213739520) (c:=28214231040) (lo:=1225856640) (mid:=1225871852) (hi:=1225892194) (u:=15212) (v:=20342) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28213599520=1225866153 :=
  positive_midpoint (a:=28213370880) (b:=28213599520) (c:=28213739520) (lo:=1225856640) (mid:=1225866153) (hi:=1225871852) (u:=9513) (v:=5699) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28213493760=1225861737 :=
  positive_midpoint (a:=28213370880) (b:=28213493760) (c:=28213599520) (lo:=1225856640) (mid:=1225861737) (hi:=1225866153) (u:=5097) (v:=4416) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28213616640=1225866873 :=
  positive_midpoint (a:=28213599520) (b:=28213616640) (c:=28213739520) (lo:=1225866153) (mid:=1225866873) (hi:=1225871852) (u:=720) (v:=4979) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28213985280=1225881976 :=
  positive_midpoint (a:=28213739520) (b:=28213985280) (c:=28214231040) (lo:=1225871852) (mid:=1225881976) (hi:=1225892194) (u:=10124) (v:=10218) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28213862400=1225876889 :=
  positive_midpoint (a:=28213739520) (b:=28213862400) (c:=28213985280) (lo:=1225871852) (mid:=1225876889) (hi:=1225881976) (u:=5037) (v:=5087) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214108160=1225887097 :=
  positive_midpoint (a:=28213985280) (b:=28214108160) (c:=28214231040) (lo:=1225881976) (mid:=1225887097) (hi:=1225892194) (u:=5121) (v:=5097) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214722560=1225912610 :=
  positive_midpoint (a:=28214231040) (b:=28214722560) (c:=28215091200) (lo:=1225892194) (mid:=1225912610) (hi:=1225928032) (u:=20416) (v:=15422) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214476800=1225902409 :=
  positive_midpoint (a:=28214231040) (b:=28214476800) (c:=28214722560) (lo:=1225892194) (mid:=1225902409) (hi:=1225912610) (u:=10215) (v:=10201) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214353920=1225897319 :=
  positive_midpoint (a:=28214231040) (b:=28214353920) (c:=28214476800) (lo:=1225892194) (mid:=1225897319) (hi:=1225902409) (u:=5125) (v:=5090) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214599680=1225907508 :=
  positive_midpoint (a:=28214476800) (b:=28214599680) (c:=28214722560) (lo:=1225902409) (mid:=1225907508) (hi:=1225912610) (u:=5099) (v:=5102) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214968320=1225922941 :=
  positive_midpoint (a:=28214722560) (b:=28214968320) (c:=28215091200) (lo:=1225912610) (mid:=1225922941) (hi:=1225928032) (u:=10331) (v:=5091) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28214845440=1225917792 :=
  positive_midpoint (a:=28214722560) (b:=28214845440) (c:=28214968320) (lo:=1225912610) (mid:=1225917792) (hi:=1225922941) (u:=5182) (v:=5149) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215032405=1225925614 :=
  positive_midpoint (a:=28214968320) (b:=28215032405) (c:=28215091200) (lo:=1225922941) (mid:=1225925614) (hi:=1225928032) (u:=2673) (v:=2418) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216074240=1225968734 :=
  positive_midpoint (a:=28215091200) (b:=28216074240) (c:=28216934400) (lo:=1225928032) (mid:=1225968734) (hi:=1226004451) (u:=40702) (v:=35717) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215582720=1225948351 :=
  positive_midpoint (a:=28215091200) (b:=28215582720) (c:=28216074240) (lo:=1225928032) (mid:=1225948351) (hi:=1225968734) (u:=20319) (v:=20383) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215336960=1225938204 :=
  positive_midpoint (a:=28215091200) (b:=28215336960) (c:=28215582720) (lo:=1225928032) (mid:=1225938204) (hi:=1225948351) (u:=10172) (v:=10147) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215214080=1225933140 :=
  positive_midpoint (a:=28215091200) (b:=28215214080) (c:=28215336960) (lo:=1225928032) (mid:=1225933140) (hi:=1225938204) (u:=5108) (v:=5064) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215459840=1225943327 :=
  positive_midpoint (a:=28215336960) (b:=28215459840) (c:=28215582720) (lo:=1225938204) (mid:=1225943327) (hi:=1225948351) (u:=5123) (v:=5024) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215828480=1225958523 :=
  positive_midpoint (a:=28215582720) (b:=28215828480) (c:=28216074240) (lo:=1225948351) (mid:=1225958523) (hi:=1225968734) (u:=10172) (v:=10211) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215705600=1225953449 :=
  positive_midpoint (a:=28215582720) (b:=28215705600) (c:=28215828480) (lo:=1225948351) (mid:=1225953449) (hi:=1225958523) (u:=5098) (v:=5074) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28215951360=1225963634 :=
  positive_midpoint (a:=28215828480) (b:=28215951360) (c:=28216074240) (lo:=1225958523) (mid:=1225963634) (hi:=1225968734) (u:=5111) (v:=5100) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216565760=1225989091 :=
  positive_midpoint (a:=28216074240) (b:=28216565760) (c:=28216934400) (lo:=1225968734) (mid:=1225989091) (hi:=1226004451) (u:=20357) (v:=15360) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216320000=1225978914 :=
  positive_midpoint (a:=28216074240) (b:=28216320000) (c:=28216565760) (lo:=1225968734) (mid:=1225978914) (hi:=1225989091) (u:=10180) (v:=10177) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216197120=1225973771 :=
  positive_midpoint (a:=28216074240) (b:=28216197120) (c:=28216320000) (lo:=1225968734) (mid:=1225973771) (hi:=1225978914) (u:=5037) (v:=5143) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216442880=1225984027 :=
  positive_midpoint (a:=28216320000) (b:=28216442880) (c:=28216565760) (lo:=1225978914) (mid:=1225984027) (hi:=1225989091) (u:=5113) (v:=5064) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216688640=1225994198 :=
  positive_midpoint (a:=28216565760) (b:=28216688640) (c:=28216934400) (lo:=1225989091) (mid:=1225994198) (hi:=1226004451) (u:=5107) (v:=10253) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216624671=1225991563 :=
  positive_midpoint (a:=28216565760) (b:=28216624671) (c:=28216688640) (lo:=1225989091) (mid:=1225991563) (hi:=1225994198) (u:=2472) (v:=2635) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28216811520=1225999295 :=
  positive_midpoint (a:=28216688640) (b:=28216811520) (c:=28216934400) (lo:=1225994198) (mid:=1225999295) (hi:=1226004451) (u:=5097) (v:=5156) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218535628=1226070996 :=
  positive_midpoint (a:=28216934400) (b:=28218535628) (c:=28220252160) (lo:=1226004451) (mid:=1226070996) (hi:=1226142434) (u:=66545) (v:=71438) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217794560=1226040321 :=
  positive_midpoint (a:=28216934400) (b:=28217794560) (c:=28218535628) (lo:=1226004451) (mid:=1226040321) (hi:=1226070996) (u:=35870) (v:=30675) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217420872=1226024868 :=
  positive_midpoint (a:=28216934400) (b:=28217420872) (c:=28217794560) (lo:=1226004451) (mid:=1226024868) (hi:=1226040321) (u:=20417) (v:=15453) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217180160=1226014774 :=
  positive_midpoint (a:=28216934400) (b:=28217180160) (c:=28217420872) (lo:=1226004451) (mid:=1226014774) (hi:=1226024868) (u:=10323) (v:=10094) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217057280=1226009595 :=
  positive_midpoint (a:=28216934400) (b:=28217057280) (c:=28217180160) (lo:=1226004451) (mid:=1226009595) (hi:=1226014774) (u:=5144) (v:=5179) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217303040=1226019867 :=
  positive_midpoint (a:=28217180160) (b:=28217303040) (c:=28217420872) (lo:=1226014774) (mid:=1226019867) (hi:=1226024868) (u:=5093) (v:=5001) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217548800=1226030110 :=
  positive_midpoint (a:=28217420872) (b:=28217548800) (c:=28217794560) (lo:=1226024868) (mid:=1226030110) (hi:=1226040321) (u:=5242) (v:=10211) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217425920=1226025080 :=
  positive_midpoint (a:=28217420872) (b:=28217425920) (c:=28217548800) (lo:=1226024868) (mid:=1226025080) (hi:=1226030110) (u:=212) (v:=5030) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217671680=1226035175 :=
  positive_midpoint (a:=28217548800) (b:=28217671680) (c:=28217794560) (lo:=1226030110) (mid:=1226035175) (hi:=1226040321) (u:=5065) (v:=5146) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218163200=1226055625 :=
  positive_midpoint (a:=28217794560) (b:=28218163200) (c:=28218535628) (lo:=1226040321) (mid:=1226055625) (hi:=1226070996) (u:=15304) (v:=15371) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218040320=1226050529 :=
  positive_midpoint (a:=28217794560) (b:=28218040320) (c:=28218163200) (lo:=1226040321) (mid:=1226050529) (hi:=1226055625) (u:=10208) (v:=5096) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28217917440=1226045495 :=
  positive_midpoint (a:=28217794560) (b:=28217917440) (c:=28218040320) (lo:=1226040321) (mid:=1226045495) (hi:=1226050529) (u:=5174) (v:=5034) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218057864=1226051262 :=
  positive_midpoint (a:=28218040320) (b:=28218057864) (c:=28218163200) (lo:=1226050529) (mid:=1226051262) (hi:=1226055625) (u:=733) (v:=4363) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218408960=1226065762 :=
  positive_midpoint (a:=28218163200) (b:=28218408960) (c:=28218535628) (lo:=1226055625) (mid:=1226065762) (hi:=1226070996) (u:=10137) (v:=5234) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218286080=1226060683 :=
  positive_midpoint (a:=28218163200) (b:=28218286080) (c:=28218408960) (lo:=1226055625) (mid:=1226060683) (hi:=1226065762) (u:=5058) (v:=5079) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218531840=1226070835 :=
  positive_midpoint (a:=28218408960) (b:=28218531840) (c:=28218535628) (lo:=1226065762) (mid:=1226070835) (hi:=1226070996) (u:=5073) (v:=161) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219269120=1226101540 :=
  positive_midpoint (a:=28218535628) (b:=28219269120) (c:=28220252160) (lo:=1226070996) (mid:=1226101540) (hi:=1226142434) (u:=30544) (v:=40894) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218900480=1226086146 :=
  positive_midpoint (a:=28218535628) (b:=28218900480) (c:=28219269120) (lo:=1226070996) (mid:=1226086146) (hi:=1226101540) (u:=15150) (v:=15394) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218777600=1226081059 :=
  positive_midpoint (a:=28218535628) (b:=28218777600) (c:=28218900480) (lo:=1226070996) (mid:=1226081059) (hi:=1226086146) (u:=10063) (v:=5087) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218654720=1226076008 :=
  positive_midpoint (a:=28218535628) (b:=28218654720) (c:=28218777600) (lo:=1226070996) (mid:=1226076008) (hi:=1226081059) (u:=5012) (v:=5051) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28218854146=1226084250 :=
  positive_midpoint (a:=28218777600) (b:=28218854146) (c:=28218900480) (lo:=1226081059) (mid:=1226084250) (hi:=1226086146) (u:=3191) (v:=1896) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219023360=1226091356 :=
  positive_midpoint (a:=28218900480) (b:=28219023360) (c:=28219269120) (lo:=1226086146) (mid:=1226091356) (hi:=1226101540) (u:=5210) (v:=10184) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219013407=1226090924 :=
  positive_midpoint (a:=28218900480) (b:=28219013407) (c:=28219023360) (lo:=1226086146) (mid:=1226090924) (hi:=1226091356) (u:=4778) (v:=432) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219146240=1226096474 :=
  positive_midpoint (a:=28219023360) (b:=28219146240) (c:=28219269120) (lo:=1226091356) (mid:=1226096474) (hi:=1226101540) (u:=5118) (v:=5066) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219760640=1226122013 :=
  positive_midpoint (a:=28219269120) (b:=28219760640) (c:=28220252160) (lo:=1226101540) (mid:=1226122013) (hi:=1226142434) (u:=20473) (v:=20421) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219514880=1226111757 :=
  positive_midpoint (a:=28219269120) (b:=28219514880) (c:=28219760640) (lo:=1226101540) (mid:=1226111757) (hi:=1226122013) (u:=10217) (v:=10256) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219392000=1226106627 :=
  positive_midpoint (a:=28219269120) (b:=28219392000) (c:=28219514880) (lo:=1226101540) (mid:=1226106627) (hi:=1226111757) (u:=5087) (v:=5130) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219637760=1226116912 :=
  positive_midpoint (a:=28219514880) (b:=28219637760) (c:=28219760640) (lo:=1226111757) (mid:=1226116912) (hi:=1226122013) (u:=5155) (v:=5101) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220006400=1226132232 :=
  positive_midpoint (a:=28219760640) (b:=28220006400) (c:=28220252160) (lo:=1226122013) (mid:=1226132232) (hi:=1226142434) (u:=10219) (v:=10202) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28219883520=1226127121 :=
  positive_midpoint (a:=28219760640) (b:=28219883520) (c:=28220006400) (lo:=1226122013) (mid:=1226127121) (hi:=1226132232) (u:=5108) (v:=5111) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220129280=1226137289 :=
  positive_midpoint (a:=28220006400) (b:=28220129280) (c:=28220252160) (lo:=1226132232) (mid:=1226137289) (hi:=1226142434) (u:=5057) (v:=5145) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank354439FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28213599519:ℕ).primeCounting=1225866153 := c2 h0 h1
theorem rank354421FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28215032404:ℕ).primeCounting=1225925614 := c15 h0 h1
theorem rank354401FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28216624670:ℕ).primeCounting=1225991563 := c29 h0 h1
theorem rank354391FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28217420871:ℕ).primeCounting=1226024868 := c36 h0 h1
theorem rank354383FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28218057863:ℕ).primeCounting=1226051262 := c43 h0 h1
theorem rank354377FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28218535627:ℕ).primeCounting=1226070996 := c48 h0 h1
theorem rank354373FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28218854145:ℕ).primeCounting=1226084250 := c51 h0 h1
theorem rank354371FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28219013406:ℕ).primeCounting=1226090924 := c53 h0 h1
end ConfirmedCensus28213370880To28716687360
