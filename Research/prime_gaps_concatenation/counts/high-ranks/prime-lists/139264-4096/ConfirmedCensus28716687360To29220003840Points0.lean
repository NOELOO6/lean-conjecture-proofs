module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28716687360To29220003840Boundaries
import ConfirmedCensus28716687360To29220003840Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28716687360To29220003840
theorem c32 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720128000=1246906932 :=
  positive_midpoint (a:=28716687360) (b:=28720128000) (c:=28723691520) (lo:=1246764152) (mid:=1246906932) (hi:=1247055502) (u:=142780) (v:=148570) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718384649=1246834548 :=
  positive_midpoint (a:=28716687360) (b:=28718384649) (c:=28720128000) (lo:=1246764152) (mid:=1246834548) (hi:=1246906932) (u:=70396) (v:=72384) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717547520=1246799944 :=
  positive_midpoint (a:=28716687360) (b:=28717547520) (c:=28718384649) (lo:=1246764152) (mid:=1246799944) (hi:=1246834548) (u:=35792) (v:=34604) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717178880=1246784540 :=
  positive_midpoint (a:=28716687360) (b:=28717178880) (c:=28717547520) (lo:=1246764152) (mid:=1246784540) (hi:=1246799944) (u:=20388) (v:=15404) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28716933120=1246774255 :=
  positive_midpoint (a:=28716687360) (b:=28716933120) (c:=28717178880) (lo:=1246764152) (mid:=1246774255) (hi:=1246784540) (u:=10103) (v:=10285) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28716810240=1246769185 :=
  positive_midpoint (a:=28716687360) (b:=28716810240) (c:=28716933120) (lo:=1246764152) (mid:=1246769185) (hi:=1246774255) (u:=5033) (v:=5070) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717056000=1246779391 :=
  positive_midpoint (a:=28716933120) (b:=28717056000) (c:=28717178880) (lo:=1246774255) (mid:=1246779391) (hi:=1246784540) (u:=5136) (v:=5149) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717394988=1246793610 :=
  positive_midpoint (a:=28717178880) (b:=28717394988) (c:=28717547520) (lo:=1246784540) (mid:=1246793610) (hi:=1246799944) (u:=9070) (v:=6334) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717301760=1246789688 :=
  positive_midpoint (a:=28717178880) (b:=28717301760) (c:=28717394988) (lo:=1246784540) (mid:=1246789688) (hi:=1246793610) (u:=5148) (v:=3922) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717424640=1246794816 :=
  positive_midpoint (a:=28717394988) (b:=28717424640) (c:=28717547520) (lo:=1246793610) (mid:=1246794816) (hi:=1246799944) (u:=1206) (v:=5128) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717916160=1246815151 :=
  positive_midpoint (a:=28717547520) (b:=28717916160) (c:=28718384649) (lo:=1246799944) (mid:=1246815151) (hi:=1246834548) (u:=15207) (v:=19397) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717724867=1246807294 :=
  positive_midpoint (a:=28717547520) (b:=28717724867) (c:=28717916160) (lo:=1246799944) (mid:=1246807294) (hi:=1246815151) (u:=7350) (v:=7857) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717670400=1246805038 :=
  positive_midpoint (a:=28717547520) (b:=28717670400) (c:=28717724867) (lo:=1246799944) (mid:=1246805038) (hi:=1246807294) (u:=5094) (v:=2256) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28717793280=1246810090 :=
  positive_midpoint (a:=28717724867) (b:=28717793280) (c:=28717916160) (lo:=1246807294) (mid:=1246810090) (hi:=1246815151) (u:=2796) (v:=5061) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718161920=1246825345 :=
  positive_midpoint (a:=28717916160) (b:=28718161920) (c:=28718384649) (lo:=1246815151) (mid:=1246825345) (hi:=1246834548) (u:=10194) (v:=9203) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718039040=1246820246 :=
  positive_midpoint (a:=28717916160) (b:=28718039040) (c:=28718161920) (lo:=1246815151) (mid:=1246820246) (hi:=1246825345) (u:=5095) (v:=5099) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718284800=1246830414 :=
  positive_midpoint (a:=28718161920) (b:=28718284800) (c:=28718384649) (lo:=1246825345) (mid:=1246830414) (hi:=1246834548) (u:=5069) (v:=4134) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719267840=1246871339 :=
  positive_midpoint (a:=28718384649) (b:=28719267840) (c:=28720128000) (lo:=1246834548) (mid:=1246871339) (hi:=1246906932) (u:=36791) (v:=35593) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718776320=1246850755 :=
  positive_midpoint (a:=28718384649) (b:=28718776320) (c:=28719267840) (lo:=1246834548) (mid:=1246850755) (hi:=1246871339) (u:=16207) (v:=20584) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718530560=1246840661 :=
  positive_midpoint (a:=28718384649) (b:=28718530560) (c:=28718776320) (lo:=1246834548) (mid:=1246840661) (hi:=1246850755) (u:=6113) (v:=10094) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718407680=1246835541 :=
  positive_midpoint (a:=28718384649) (b:=28718407680) (c:=28718530560) (lo:=1246834548) (mid:=1246835541) (hi:=1246840661) (u:=993) (v:=5120) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718653440=1246845740 :=
  positive_midpoint (a:=28718530560) (b:=28718653440) (c:=28718776320) (lo:=1246840661) (mid:=1246845740) (hi:=1246850755) (u:=5079) (v:=5015) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719022080=1246861106 :=
  positive_midpoint (a:=28718776320) (b:=28719022080) (c:=28719267840) (lo:=1246850755) (mid:=1246861106) (hi:=1246871339) (u:=10351) (v:=10233) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28718899200=1246855944 :=
  positive_midpoint (a:=28718776320) (b:=28718899200) (c:=28719022080) (lo:=1246850755) (mid:=1246855944) (hi:=1246861106) (u:=5189) (v:=5162) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719144960=1246866210 :=
  positive_midpoint (a:=28719022080) (b:=28719144960) (c:=28719267840) (lo:=1246861106) (mid:=1246866210) (hi:=1246871339) (u:=5104) (v:=5129) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719759360=1246891569 :=
  positive_midpoint (a:=28719267840) (b:=28719759360) (c:=28720128000) (lo:=1246871339) (mid:=1246891569) (hi:=1246906932) (u:=20230) (v:=15363) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719513600=1246881436 :=
  positive_midpoint (a:=28719267840) (b:=28719513600) (c:=28719759360) (lo:=1246871339) (mid:=1246881436) (hi:=1246891569) (u:=10097) (v:=10133) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719390720=1246876356 :=
  positive_midpoint (a:=28719267840) (b:=28719390720) (c:=28719513600) (lo:=1246871339) (mid:=1246876356) (hi:=1246881436) (u:=5017) (v:=5080) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719636480=1246886536 :=
  positive_midpoint (a:=28719513600) (b:=28719636480) (c:=28719759360) (lo:=1246881436) (mid:=1246886536) (hi:=1246891569) (u:=5100) (v:=5033) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719882240=1246896643 :=
  positive_midpoint (a:=28719759360) (b:=28719882240) (c:=28720128000) (lo:=1246891569) (mid:=1246896643) (hi:=1246906932) (u:=5074) (v:=10289) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28719869268=1246896119 :=
  positive_midpoint (a:=28719759360) (b:=28719869268) (c:=28719882240) (lo:=1246891569) (mid:=1246896119) (hi:=1246896643) (u:=4550) (v:=524) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720005120=1246901826 :=
  positive_midpoint (a:=28719882240) (b:=28720005120) (c:=28720128000) (lo:=1246896643) (mid:=1246901826) (hi:=1246906932) (u:=5183) (v:=5106) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721971200=1246983627 :=
  positive_midpoint (a:=28720128000) (b:=28721971200) (c:=28723691520) (lo:=1246906932) (mid:=1246983627) (hi:=1247055502) (u:=76695) (v:=71875) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720988160=1246942727 :=
  positive_midpoint (a:=28720128000) (b:=28720988160) (c:=28721971200) (lo:=1246906932) (mid:=1246942727) (hi:=1246983627) (u:=35795) (v:=40900) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720619520=1246927460 :=
  positive_midpoint (a:=28720128000) (b:=28720619520) (c:=28720988160) (lo:=1246906932) (mid:=1246927460) (hi:=1246942727) (u:=20528) (v:=15267) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720373760=1246917181 :=
  positive_midpoint (a:=28720128000) (b:=28720373760) (c:=28720619520) (lo:=1246906932) (mid:=1246917181) (hi:=1246927460) (u:=10249) (v:=10279) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720250880=1246912033 :=
  positive_midpoint (a:=28720128000) (b:=28720250880) (c:=28720373760) (lo:=1246906932) (mid:=1246912033) (hi:=1246917181) (u:=5101) (v:=5148) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720496640=1246922366 :=
  positive_midpoint (a:=28720373760) (b:=28720496640) (c:=28720619520) (lo:=1246917181) (mid:=1246922366) (hi:=1246927460) (u:=5185) (v:=5094) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720742400=1246932511 :=
  positive_midpoint (a:=28720619520) (b:=28720742400) (c:=28720988160) (lo:=1246927460) (mid:=1246932511) (hi:=1246942727) (u:=5051) (v:=10216) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720694122=1246930524 :=
  positive_midpoint (a:=28720619520) (b:=28720694122) (c:=28720742400) (lo:=1246927460) (mid:=1246930524) (hi:=1246932511) (u:=3064) (v:=1987) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28720865280=1246937553 :=
  positive_midpoint (a:=28720742400) (b:=28720865280) (c:=28720988160) (lo:=1246932511) (mid:=1246937553) (hi:=1246942727) (u:=5042) (v:=5174) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721479680=1246963193 :=
  positive_midpoint (a:=28720988160) (b:=28721479680) (c:=28721971200) (lo:=1246942727) (mid:=1246963193) (hi:=1246983627) (u:=20466) (v:=20434) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721233920=1246953030 :=
  positive_midpoint (a:=28720988160) (b:=28721233920) (c:=28721479680) (lo:=1246942727) (mid:=1246953030) (hi:=1246963193) (u:=10303) (v:=10163) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721111040=1246947855 :=
  positive_midpoint (a:=28720988160) (b:=28721111040) (c:=28721233920) (lo:=1246942727) (mid:=1246947855) (hi:=1246953030) (u:=5128) (v:=5175) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721356800=1246958078 :=
  positive_midpoint (a:=28721233920) (b:=28721356800) (c:=28721479680) (lo:=1246953030) (mid:=1246958078) (hi:=1246963193) (u:=5048) (v:=5115) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721725440=1246973408 :=
  positive_midpoint (a:=28721479680) (b:=28721725440) (c:=28721971200) (lo:=1246963193) (mid:=1246973408) (hi:=1246983627) (u:=10215) (v:=10219) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721602560=1246968327 :=
  positive_midpoint (a:=28721479680) (b:=28721602560) (c:=28721725440) (lo:=1246963193) (mid:=1246968327) (hi:=1246973408) (u:=5134) (v:=5081) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28721848320=1246978599 :=
  positive_midpoint (a:=28721725440) (b:=28721848320) (c:=28721971200) (lo:=1246973408) (mid:=1246978599) (hi:=1246983627) (u:=5191) (v:=5028) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722831360=1247019632 :=
  positive_midpoint (a:=28721971200) (b:=28722831360) (c:=28723691520) (lo:=1246983627) (mid:=1247019632) (hi:=1247055502) (u:=36005) (v:=35870) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722339840=1246999008 :=
  positive_midpoint (a:=28721971200) (b:=28722339840) (c:=28722831360) (lo:=1246983627) (mid:=1246999008) (hi:=1247019632) (u:=15381) (v:=20624) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722178980=1246992258 :=
  positive_midpoint (a:=28721971200) (b:=28722178980) (c:=28722339840) (lo:=1246983627) (mid:=1246992258) (hi:=1246999008) (u:=8631) (v:=6750) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722094080=1246988750 :=
  positive_midpoint (a:=28721971200) (b:=28722094080) (c:=28722178980) (lo:=1246983627) (mid:=1246988750) (hi:=1246992258) (u:=5123) (v:=3508) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722216960=1246993826 :=
  positive_midpoint (a:=28722178980) (b:=28722216960) (c:=28722339840) (lo:=1246992258) (mid:=1246993826) (hi:=1246999008) (u:=1568) (v:=5182) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722585600=1247009277 :=
  positive_midpoint (a:=28722339840) (b:=28722585600) (c:=28722831360) (lo:=1246999008) (mid:=1247009277) (hi:=1247019632) (u:=10269) (v:=10355) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722462720=1247004212 :=
  positive_midpoint (a:=28722339840) (b:=28722462720) (c:=28722585600) (lo:=1246999008) (mid:=1247004212) (hi:=1247009277) (u:=5204) (v:=5065) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722708480=1247014423 :=
  positive_midpoint (a:=28722585600) (b:=28722708480) (c:=28722831360) (lo:=1247009277) (mid:=1247014423) (hi:=1247019632) (u:=5146) (v:=5209) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28723322880=1247040087 :=
  positive_midpoint (a:=28722831360) (b:=28723322880) (c:=28723691520) (lo:=1247019632) (mid:=1247040087) (hi:=1247055502) (u:=20455) (v:=15415) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28723077120=1247029771 :=
  positive_midpoint (a:=28722831360) (b:=28723077120) (c:=28723322880) (lo:=1247019632) (mid:=1247029771) (hi:=1247040087) (u:=10139) (v:=10316) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28722954240=1247024706 :=
  positive_midpoint (a:=28722831360) (b:=28722954240) (c:=28723077120) (lo:=1247019632) (mid:=1247024706) (hi:=1247029771) (u:=5074) (v:=5065) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28723200000=1247034928 :=
  positive_midpoint (a:=28723077120) (b:=28723200000) (c:=28723322880) (lo:=1247029771) (mid:=1247034928) (hi:=1247040087) (u:=5157) (v:=5159) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28723445760=1247045191 :=
  positive_midpoint (a:=28723322880) (b:=28723445760) (c:=28723691520) (lo:=1247040087) (mid:=1247045191) (hi:=1247055502) (u:=5104) (v:=10311) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28723333975=1247040591 :=
  positive_midpoint (a:=28723322880) (b:=28723333975) (c:=28723445760) (lo:=1247040087) (mid:=1247040591) (hi:=1247045191) (u:=504) (v:=4600) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28723568640=1247050287 :=
  positive_midpoint (a:=28723445760) (b:=28723568640) (c:=28723691520) (lo:=1247045191) (mid:=1247050287) (hi:=1247055502) (u:=5096) (v:=5215) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank348221FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28717394987:ℕ).primeCounting=1246793610 := c6 h0 h1
theorem rank348217FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28717724866:ℕ).primeCounting=1246807294 := c10 h0 h1
theorem rank348209FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28718384648:ℕ).primeCounting=1246834548 := c16 h0 h1
theorem rank348191FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28719869267:ℕ).primeCounting=1246896119 := c29 h0 h1
theorem rank348181FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28720694121:ℕ).primeCounting=1246930524 := c37 h0 h1
theorem rank348163FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28722178979:ℕ).primeCounting=1246992258 := c50 h0 h1
theorem rank348149FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28723333974:ℕ).primeCounting=1247040591 := c61 h0 h1
end ConfirmedCensus28716687360To29220003840
