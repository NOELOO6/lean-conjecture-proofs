module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12107243520To12610560000Boundaries
import ConfirmedCensus12107243520To12610560000Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12107243520To12610560000
theorem c32 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109946880=546292444 :=
  positive_midpoint (a:=12107243520) (b:=12109946880) (c:=12112241722) (lo:=546176346) (mid:=546292444) (hi:=546391384) (u:=116098) (v:=98940) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108633820=546236215 :=
  positive_midpoint (a:=12107243520) (b:=12108633820) (c:=12109946880) (lo:=546176346) (mid:=546236215) (hi:=546292444) (u:=59869) (v:=56229) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107980800=546208063 :=
  positive_midpoint (a:=12107243520) (b:=12107980800) (c:=12108633820) (lo:=546176346) (mid:=546208063) (hi:=546236215) (u:=31717) (v:=28152) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107612160=546192186 :=
  positive_midpoint (a:=12107243520) (b:=12107612160) (c:=12107980800) (lo:=546176346) (mid:=546192186) (hi:=546208063) (u:=15840) (v:=15877) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107366400=546181599 :=
  positive_midpoint (a:=12107243520) (b:=12107366400) (c:=12107612160) (lo:=546176346) (mid:=546181599) (hi:=546192186) (u:=5253) (v:=10587) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107314392=546179359 :=
  positive_midpoint (a:=12107243520) (b:=12107314392) (c:=12107366400) (lo:=546176346) (mid:=546179359) (hi:=546181599) (u:=3013) (v:=2240) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107489280=546186831 :=
  positive_midpoint (a:=12107366400) (b:=12107489280) (c:=12107612160) (lo:=546181599) (mid:=546186831) (hi:=546192186) (u:=5232) (v:=5355) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107735040=546197478 :=
  positive_midpoint (a:=12107612160) (b:=12107735040) (c:=12107980800) (lo:=546192186) (mid:=546197478) (hi:=546208063) (u:=5292) (v:=10585) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107724850=546197044 :=
  positive_midpoint (a:=12107612160) (b:=12107724850) (c:=12107735040) (lo:=546192186) (mid:=546197044) (hi:=546197478) (u:=4858) (v:=434) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12107857920=546202797 :=
  positive_midpoint (a:=12107735040) (b:=12107857920) (c:=12107980800) (lo:=546197478) (mid:=546202797) (hi:=546208063) (u:=5319) (v:=5266) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108252622=546219771 :=
  positive_midpoint (a:=12107980800) (b:=12108252622) (c:=12108633820) (lo:=546208063) (mid:=546219771) (hi:=546236215) (u:=11708) (v:=16444) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108164657=546215939 :=
  positive_midpoint (a:=12107980800) (b:=12108164657) (c:=12108252622) (lo:=546208063) (mid:=546215939) (hi:=546219771) (u:=7876) (v:=3832) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108103680=546213339 :=
  positive_midpoint (a:=12107980800) (b:=12108103680) (c:=12108164657) (lo:=546208063) (mid:=546213339) (hi:=546215939) (u:=5276) (v:=2600) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108226560=546218634 :=
  positive_midpoint (a:=12108164657) (b:=12108226560) (c:=12108252622) (lo:=546215939) (mid:=546218634) (hi:=546219771) (u:=2695) (v:=1137) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108472320=546229264 :=
  positive_midpoint (a:=12108252622) (b:=12108472320) (c:=12108633820) (lo:=546219771) (mid:=546229264) (hi:=546236215) (u:=9493) (v:=6951) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108349440=546224005 :=
  positive_midpoint (a:=12108252622) (b:=12108349440) (c:=12108472320) (lo:=546219771) (mid:=546224005) (hi:=546229264) (u:=4234) (v:=5259) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108595200=546234577 :=
  positive_midpoint (a:=12108472320) (b:=12108595200) (c:=12108633820) (lo:=546229264) (mid:=546234577) (hi:=546236215) (u:=5313) (v:=1638) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109209600=546260846 :=
  positive_midpoint (a:=12108633820) (b:=12109209600) (c:=12109946880) (lo:=546236215) (mid:=546260846) (hi:=546292444) (u:=24631) (v:=31598) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109044367=546253807 :=
  positive_midpoint (a:=12108633820) (b:=12109044367) (c:=12109209600) (lo:=546236215) (mid:=546253807) (hi:=546260846) (u:=17592) (v:=7039) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108840960=546245100 :=
  positive_midpoint (a:=12108633820) (b:=12108840960) (c:=12109044367) (lo:=546236215) (mid:=546245100) (hi:=546253807) (u:=8885) (v:=8707) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108718080=546239812 :=
  positive_midpoint (a:=12108633820) (b:=12108718080) (c:=12108840960) (lo:=546236215) (mid:=546239812) (hi:=546245100) (u:=3597) (v:=5288) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12108963840=546250363 :=
  positive_midpoint (a:=12108840960) (b:=12108963840) (c:=12109044367) (lo:=546245100) (mid:=546250363) (hi:=546253807) (u:=5263) (v:=3444) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109086720=546255627 :=
  positive_midpoint (a:=12109044367) (b:=12109086720) (c:=12109209600) (lo:=546253807) (mid:=546255627) (hi:=546260846) (u:=1820) (v:=5219) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109073693=546255030 :=
  positive_midpoint (a:=12109044367) (b:=12109073693) (c:=12109086720) (lo:=546253807) (mid:=546255030) (hi:=546255627) (u:=1223) (v:=597) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109161671=546258810 :=
  positive_midpoint (a:=12109086720) (b:=12109161671) (c:=12109209600) (lo:=546255627) (mid:=546258810) (hi:=546260846) (u:=3183) (v:=2036) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109601582=546277692 :=
  positive_midpoint (a:=12109209600) (b:=12109601582) (c:=12109946880) (lo:=546260846) (mid:=546277692) (hi:=546292444) (u:=16846) (v:=14752) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109455360=546271387 :=
  positive_midpoint (a:=12109209600) (b:=12109455360) (c:=12109601582) (lo:=546260846) (mid:=546271387) (hi:=546277692) (u:=10541) (v:=6305) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109332480=546266113 :=
  positive_midpoint (a:=12109209600) (b:=12109332480) (c:=12109455360) (lo:=546260846) (mid:=546266113) (hi:=546271387) (u:=5267) (v:=5274) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109578240=546276723 :=
  positive_midpoint (a:=12109455360) (b:=12109578240) (c:=12109601582) (lo:=546271387) (mid:=546276723) (hi:=546277692) (u:=5336) (v:=969) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109777556=546285266 :=
  positive_midpoint (a:=12109601582) (b:=12109777556) (c:=12109946880) (lo:=546277692) (mid:=546285266) (hi:=546292444) (u:=7574) (v:=7178) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109701120=546281986 :=
  positive_midpoint (a:=12109601582) (b:=12109701120) (c:=12109777556) (lo:=546277692) (mid:=546281986) (hi:=546285266) (u:=4294) (v:=3280) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12109824000=546287215 :=
  positive_midpoint (a:=12109777556) (b:=12109824000) (c:=12109946880) (lo:=546285266) (mid:=546287215) (hi:=546292444) (u:=1949) (v:=5229) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111052800=546340253 :=
  positive_midpoint (a:=12109946880) (b:=12111052800) (c:=12112241722) (lo:=546292444) (mid:=546340253) (hi:=546391384) (u:=47809) (v:=51131) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110452168=546314160 :=
  positive_midpoint (a:=12109946880) (b:=12110452168) (c:=12111052800) (lo:=546292444) (mid:=546314160) (hi:=546340253) (u:=21716) (v:=26093) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110217512=546304067 :=
  positive_midpoint (a:=12109946880) (b:=12110217512) (c:=12110452168) (lo:=546292444) (mid:=546304067) (hi:=546314160) (u:=11623) (v:=10093) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110069760=546297691 :=
  positive_midpoint (a:=12109946880) (b:=12110069760) (c:=12110217512) (lo:=546292444) (mid:=546297691) (hi:=546304067) (u:=5247) (v:=6376) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110012195=546295243 :=
  positive_midpoint (a:=12109946880) (b:=12110012195) (c:=12110069760) (lo:=546292444) (mid:=546295243) (hi:=546297691) (u:=2799) (v:=2448) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110192640=546303037 :=
  positive_midpoint (a:=12110069760) (b:=12110192640) (c:=12110217512) (lo:=546297691) (mid:=546303037) (hi:=546304067) (u:=5346) (v:=1030) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110364171=546310338 :=
  positive_midpoint (a:=12110217512) (b:=12110364171) (c:=12110452168) (lo:=546304067) (mid:=546310338) (hi:=546314160) (u:=6271) (v:=3822) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110315520=546308277 :=
  positive_midpoint (a:=12110217512) (b:=12110315520) (c:=12110364171) (lo:=546304067) (mid:=546308277) (hi:=546310338) (u:=4210) (v:=2061) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110438400=546313538 :=
  positive_midpoint (a:=12110364171) (b:=12110438400) (c:=12110452168) (lo:=546310338) (mid:=546313538) (hi:=546314160) (u:=3200) (v:=622) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110807040=546329538 :=
  positive_midpoint (a:=12110452168) (b:=12110807040) (c:=12111052800) (lo:=546314160) (mid:=546329538) (hi:=546340253) (u:=15378) (v:=10715) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110684160=546324261 :=
  positive_midpoint (a:=12110452168) (b:=12110684160) (c:=12110807040) (lo:=546314160) (mid:=546324261) (hi:=546329538) (u:=10101) (v:=5277) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110561280=546318896 :=
  positive_midpoint (a:=12110452168) (b:=12110561280) (c:=12110684160) (lo:=546314160) (mid:=546318896) (hi:=546324261) (u:=4736) (v:=5365) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110804170=546329414 :=
  positive_midpoint (a:=12110684160) (b:=12110804170) (c:=12110807040) (lo:=546324261) (mid:=546329414) (hi:=546329538) (u:=5153) (v:=124) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110929920=546334941 :=
  positive_midpoint (a:=12110807040) (b:=12110929920) (c:=12111052800) (lo:=546329538) (mid:=546334941) (hi:=546340253) (u:=5403) (v:=5312) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110921508=546334569 :=
  positive_midpoint (a:=12110807040) (b:=12110921508) (c:=12110929920) (lo:=546329538) (mid:=546334569) (hi:=546334941) (u:=5031) (v:=372) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12110980178=546337109 :=
  positive_midpoint (a:=12110929920) (b:=12110980178) (c:=12111052800) (lo:=546334941) (mid:=546337109) (hi:=546340253) (u:=2168) (v:=3144) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111667200=546366707 :=
  positive_midpoint (a:=12111052800) (b:=12111667200) (c:=12112241722) (lo:=546340253) (mid:=546366707) (hi:=546391384) (u:=26454) (v:=24677) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111298560=546350930 :=
  positive_midpoint (a:=12111052800) (b:=12111298560) (c:=12111667200) (lo:=546340253) (mid:=546350930) (hi:=546366707) (u:=10677) (v:=15777) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111175680=546345624 :=
  positive_midpoint (a:=12111052800) (b:=12111175680) (c:=12111298560) (lo:=546340253) (mid:=546345624) (hi:=546350930) (u:=5371) (v:=5306) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111097520=546342248 :=
  positive_midpoint (a:=12111052800) (b:=12111097520) (c:=12111175680) (lo:=546340253) (mid:=546342248) (hi:=546345624) (u:=1995) (v:=3376) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111244201=546348594 :=
  positive_midpoint (a:=12111175680) (b:=12111244201) (c:=12111298560) (lo:=546345624) (mid:=546348594) (hi:=546350930) (u:=2970) (v:=2336) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111508235=546359890 :=
  positive_midpoint (a:=12111298560) (b:=12111508235) (c:=12111667200) (lo:=546350930) (mid:=546359890) (hi:=546366707) (u:=8960) (v:=6817) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111421440=546356161 :=
  positive_midpoint (a:=12111298560) (b:=12111421440) (c:=12111508235) (lo:=546350930) (mid:=546356161) (hi:=546359890) (u:=5231) (v:=3729) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111544320=546361431 :=
  positive_midpoint (a:=12111508235) (b:=12111544320) (c:=12111667200) (lo:=546359890) (mid:=546361431) (hi:=546366707) (u:=1541) (v:=5276) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111912960=546377192 :=
  positive_midpoint (a:=12111667200) (b:=12111912960) (c:=12112241722) (lo:=546366707) (mid:=546377192) (hi:=546391384) (u:=10485) (v:=14192) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111790080=546371871 :=
  positive_midpoint (a:=12111667200) (b:=12111790080) (c:=12111912960) (lo:=546366707) (mid:=546371871) (hi:=546377192) (u:=5164) (v:=5321) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111713602=546368671 :=
  positive_midpoint (a:=12111667200) (b:=12111713602) (c:=12111790080) (lo:=546366707) (mid:=546368671) (hi:=546371871) (u:=1964) (v:=3200) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12111860297=546374871 :=
  positive_midpoint (a:=12111790080) (b:=12111860297) (c:=12111912960) (lo:=546371871) (mid:=546374871) (hi:=546377192) (u:=3000) (v:=2321) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12112158720=546387830 :=
  positive_midpoint (a:=12111912960) (b:=12112158720) (c:=12112241722) (lo:=546377192) (mid:=546387830) (hi:=546391384) (u:=10638) (v:=3554) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12112035840=546382465 :=
  positive_midpoint (a:=12111912960) (b:=12112035840) (c:=12112158720) (lo:=546377192) (mid:=546382465) (hi:=546387830) (u:=5273) (v:=5365) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12112212381=546390134 :=
  positive_midpoint (a:=12112158720) (b:=12112212381) (c:=12112241722) (lo:=546387830) (mid:=546390134) (hi:=546391384) (u:=2304) (v:=1250) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank825947FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12107314391:ℕ).primeCounting=546179359 := c1 h0 h1
theorem rank825919FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12107724849:ℕ).primeCounting=546197044 := c5 h0 h1
theorem rank825889FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12108164656:ℕ).primeCounting=546215939 := c10 h0 h1
theorem rank825883FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12108252621:ℕ).primeCounting=546219771 := c12 h0 h1
theorem rank825857FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12108633819:ℕ).primeCounting=546236215 := c16 h0 h1
theorem rank825829FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12109044366:ℕ).primeCounting=546253807 := c20 h0 h1
theorem rank825827FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12109073692:ℕ).primeCounting=546255030 := c21 h0 h1
theorem rank825821FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12109161670:ℕ).primeCounting=546258810 := c23 h0 h1
theorem rank825791FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12109601581:ℕ).primeCounting=546277692 := c28 h0 h1
theorem rank825779FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12109777555:ℕ).primeCounting=546285266 := c30 h0 h1
theorem rank825763FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12110012194:ℕ).primeCounting=546295243 := c33 h0 h1
theorem rank825749FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12110217511:ℕ).primeCounting=546304067 := c36 h0 h1
theorem rank825739FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12110364170:ℕ).primeCounting=546310338 := c38 h0 h1
theorem rank825733FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12110452167:ℕ).primeCounting=546314160 := c40 h0 h1
theorem rank825709FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12110804169:ℕ).primeCounting=546329414 := c43 h0 h1
theorem rank825701FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12110921507:ℕ).primeCounting=546334569 := c45 h0 h1
theorem rank825697FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12110980177:ℕ).primeCounting=546337109 := c47 h0 h1
theorem rank825689FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12111097519:ℕ).primeCounting=546342248 := c49 h0 h1
theorem rank825679FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12111244200:ℕ).primeCounting=546348594 := c51 h0 h1
theorem rank825661FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12111508234:ℕ).primeCounting=546359890 := c54 h0 h1
theorem rank825647FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12111713601:ℕ).primeCounting=546368671 := c57 h0 h1
theorem rank825637FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12111860296:ℕ).primeCounting=546374871 := c59 h0 h1
theorem rank825613FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12112212380:ℕ).primeCounting=546390134 := c63 h0 h1
end ConfirmedCensus12107243520To12610560000
