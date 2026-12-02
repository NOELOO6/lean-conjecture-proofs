module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31233269760To31736586240Boundaries
import ConfirmedCensus31233269760To31736586240Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31233269760To31736586240
theorem c32 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236710400=1351227621 :=
  positive_midpoint (a:=31233269760) (b:=31236710400) (c:=31240151040) (lo:=1351084807) (mid:=1351227621) (hi:=1351369941) (u:=142814) (v:=142320) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235112960=1351161439 :=
  positive_midpoint (a:=31233269760) (b:=31235112960) (c:=31236710400) (lo:=1351084807) (mid:=1351161439) (hi:=1351227621) (u:=76632) (v:=66182) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234252800=1351125878 :=
  positive_midpoint (a:=31233269760) (b:=31234252800) (c:=31235112960) (lo:=1351084807) (mid:=1351125878) (hi:=1351161439) (u:=41071) (v:=35561) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31233761280=1351105297 :=
  positive_midpoint (a:=31233269760) (b:=31233761280) (c:=31234252800) (lo:=1351084807) (mid:=1351105297) (hi:=1351125878) (u:=20490) (v:=20581) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31233515520=1351095153 :=
  positive_midpoint (a:=31233269760) (b:=31233515520) (c:=31233761280) (lo:=1351084807) (mid:=1351095153) (hi:=1351105297) (u:=10346) (v:=10144) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31233392640=1351090068 :=
  positive_midpoint (a:=31233269760) (b:=31233392640) (c:=31233515520) (lo:=1351084807) (mid:=1351090068) (hi:=1351095153) (u:=5261) (v:=5085) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31233638400=1351100150 :=
  positive_midpoint (a:=31233515520) (b:=31233638400) (c:=31233761280) (lo:=1351095153) (mid:=1351100150) (hi:=1351105297) (u:=4997) (v:=5147) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234007040=1351115614 :=
  positive_midpoint (a:=31233761280) (b:=31234007040) (c:=31234252800) (lo:=1351105297) (mid:=1351115614) (hi:=1351125878) (u:=10317) (v:=10264) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31233884160=1351110462 :=
  positive_midpoint (a:=31233761280) (b:=31233884160) (c:=31234007040) (lo:=1351105297) (mid:=1351110462) (hi:=1351115614) (u:=5165) (v:=5152) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234129920=1351120766 :=
  positive_midpoint (a:=31234007040) (b:=31234129920) (c:=31234252800) (lo:=1351115614) (mid:=1351120766) (hi:=1351125878) (u:=5152) (v:=5112) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234744320=1351146256 :=
  positive_midpoint (a:=31234252800) (b:=31234744320) (c:=31235112960) (lo:=1351125878) (mid:=1351146256) (hi:=1351161439) (u:=20378) (v:=15183) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234498560=1351136015 :=
  positive_midpoint (a:=31234252800) (b:=31234498560) (c:=31234744320) (lo:=1351125878) (mid:=1351136015) (hi:=1351146256) (u:=10137) (v:=10241) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234375680=1351130988 :=
  positive_midpoint (a:=31234252800) (b:=31234375680) (c:=31234498560) (lo:=1351125878) (mid:=1351130988) (hi:=1351136015) (u:=5110) (v:=5027) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234621440=1351141130 :=
  positive_midpoint (a:=31234498560) (b:=31234621440) (c:=31234744320) (lo:=1351136015) (mid:=1351141130) (hi:=1351146256) (u:=5115) (v:=5126) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234990080=1351156432 :=
  positive_midpoint (a:=31234744320) (b:=31234990080) (c:=31235112960) (lo:=1351146256) (mid:=1351156432) (hi:=1351161439) (u:=10176) (v:=5007) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31234867200=1351151340 :=
  positive_midpoint (a:=31234744320) (b:=31234867200) (c:=31234990080) (lo:=1351146256) (mid:=1351151340) (hi:=1351156432) (u:=5084) (v:=5092) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235065735=1351159500 :=
  positive_midpoint (a:=31234990080) (b:=31235065735) (c:=31235112960) (lo:=1351156432) (mid:=1351159500) (hi:=1351161439) (u:=3068) (v:=1939) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235973120=1351197128 :=
  positive_midpoint (a:=31235112960) (b:=31235973120) (c:=31236710400) (lo:=1351161439) (mid:=1351197128) (hi:=1351227621) (u:=35689) (v:=30493) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235481600=1351176697 :=
  positive_midpoint (a:=31235112960) (b:=31235481600) (c:=31235973120) (lo:=1351161439) (mid:=1351176697) (hi:=1351197128) (u:=15258) (v:=20431) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235358720=1351171585 :=
  positive_midpoint (a:=31235112960) (b:=31235358720) (c:=31235481600) (lo:=1351161439) (mid:=1351171585) (hi:=1351176697) (u:=10146) (v:=5112) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235235840=1351166488 :=
  positive_midpoint (a:=31235112960) (b:=31235235840) (c:=31235358720) (lo:=1351161439) (mid:=1351166488) (hi:=1351171585) (u:=5049) (v:=5097) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235455991=1351175611 :=
  positive_midpoint (a:=31235358720) (b:=31235455991) (c:=31235481600) (lo:=1351171585) (mid:=1351175611) (hi:=1351176697) (u:=4026) (v:=1086) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235727360=1351186868 :=
  positive_midpoint (a:=31235481600) (b:=31235727360) (c:=31235973120) (lo:=1351176697) (mid:=1351186868) (hi:=1351197128) (u:=10171) (v:=10260) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235604480=1351181822 :=
  positive_midpoint (a:=31235481600) (b:=31235604480) (c:=31235727360) (lo:=1351176697) (mid:=1351181822) (hi:=1351186868) (u:=5125) (v:=5046) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31235850240=1351191995 :=
  positive_midpoint (a:=31235727360) (b:=31235850240) (c:=31235973120) (lo:=1351186868) (mid:=1351191995) (hi:=1351197128) (u:=5127) (v:=5133) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236236534=1351207992 :=
  positive_midpoint (a:=31235973120) (b:=31236236534) (c:=31236710400) (lo:=1351197128) (mid:=1351207992) (hi:=1351227621) (u:=10864) (v:=19629) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236096000=1351202189 :=
  positive_midpoint (a:=31235973120) (b:=31236096000) (c:=31236236534) (lo:=1351197128) (mid:=1351202189) (hi:=1351207992) (u:=5061) (v:=5803) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236041395=1351199971 :=
  positive_midpoint (a:=31235973120) (b:=31236041395) (c:=31236096000) (lo:=1351197128) (mid:=1351199971) (hi:=1351202189) (u:=2843) (v:=2218) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236218880=1351207262 :=
  positive_midpoint (a:=31236096000) (b:=31236218880) (c:=31236236534) (lo:=1351202189) (mid:=1351207262) (hi:=1351207992) (u:=5073) (v:=730) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236464640=1351217391 :=
  positive_midpoint (a:=31236236534) (b:=31236464640) (c:=31236710400) (lo:=1351207992) (mid:=1351217391) (hi:=1351227621) (u:=9399) (v:=10230) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236341760=1351212381 :=
  positive_midpoint (a:=31236236534) (b:=31236341760) (c:=31236464640) (lo:=1351207992) (mid:=1351212381) (hi:=1351217391) (u:=4389) (v:=5010) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236587520=1351222506 :=
  positive_midpoint (a:=31236464640) (b:=31236587520) (c:=31236710400) (lo:=1351217391) (mid:=1351222506) (hi:=1351227621) (u:=5115) (v:=5115) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238553600=1351303781 :=
  positive_midpoint (a:=31236710400) (b:=31238553600) (c:=31240151040) (lo:=1351227621) (mid:=1351303781) (hi:=1351369941) (u:=76160) (v:=66160) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237693440=1351268162 :=
  positive_midpoint (a:=31236710400) (b:=31237693440) (c:=31238553600) (lo:=1351227621) (mid:=1351268162) (hi:=1351303781) (u:=40541) (v:=35619) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237201920=1351247800 :=
  positive_midpoint (a:=31236710400) (b:=31237201920) (c:=31237693440) (lo:=1351227621) (mid:=1351247800) (hi:=1351268162) (u:=20179) (v:=20362) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236956160=1351237766 :=
  positive_midpoint (a:=31236710400) (b:=31236956160) (c:=31237201920) (lo:=1351227621) (mid:=1351237766) (hi:=1351247800) (u:=10145) (v:=10034) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31236833280=1351232658 :=
  positive_midpoint (a:=31236710400) (b:=31236833280) (c:=31236956160) (lo:=1351227621) (mid:=1351232658) (hi:=1351237766) (u:=5037) (v:=5108) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237079040=1351242776 :=
  positive_midpoint (a:=31236956160) (b:=31237079040) (c:=31237201920) (lo:=1351237766) (mid:=1351242776) (hi:=1351247800) (u:=5010) (v:=5024) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237447680=1351257909 :=
  positive_midpoint (a:=31237201920) (b:=31237447680) (c:=31237693440) (lo:=1351247800) (mid:=1351257909) (hi:=1351268162) (u:=10109) (v:=10253) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237324800=1351252855 :=
  positive_midpoint (a:=31237201920) (b:=31237324800) (c:=31237447680) (lo:=1351247800) (mid:=1351252855) (hi:=1351257909) (u:=5055) (v:=5054) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237570560=1351263022 :=
  positive_midpoint (a:=31237447680) (b:=31237570560) (c:=31237693440) (lo:=1351257909) (mid:=1351263022) (hi:=1351268162) (u:=5113) (v:=5140) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238184960=1351288526 :=
  positive_midpoint (a:=31237693440) (b:=31238184960) (c:=31238553600) (lo:=1351268162) (mid:=1351288526) (hi:=1351303781) (u:=20364) (v:=15255) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237939200=1351278386 :=
  positive_midpoint (a:=31237693440) (b:=31237939200) (c:=31238184960) (lo:=1351268162) (mid:=1351278386) (hi:=1351288526) (u:=10224) (v:=10140) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31237816320=1351273223 :=
  positive_midpoint (a:=31237693440) (b:=31237816320) (c:=31237939200) (lo:=1351268162) (mid:=1351273223) (hi:=1351278386) (u:=5061) (v:=5163) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238062080=1351283526 :=
  positive_midpoint (a:=31237939200) (b:=31238062080) (c:=31238184960) (lo:=1351278386) (mid:=1351283526) (hi:=1351288526) (u:=5140) (v:=5000) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238383227=1351296707 :=
  positive_midpoint (a:=31238184960) (b:=31238383227) (c:=31238553600) (lo:=1351288526) (mid:=1351296707) (hi:=1351303781) (u:=8181) (v:=7074) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238307840=1351293601 :=
  positive_midpoint (a:=31238184960) (b:=31238307840) (c:=31238383227) (lo:=1351288526) (mid:=1351293601) (hi:=1351296707) (u:=5075) (v:=3106) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238430720=1351298701 :=
  positive_midpoint (a:=31238383227) (b:=31238430720) (c:=31238553600) (lo:=1351296707) (mid:=1351298701) (hi:=1351303781) (u:=1994) (v:=5080) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239413760=1351339357 :=
  positive_midpoint (a:=31238553600) (b:=31239413760) (c:=31240151040) (lo:=1351303781) (mid:=1351339357) (hi:=1351369941) (u:=35576) (v:=30584) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238968740=1351320932 :=
  positive_midpoint (a:=31238553600) (b:=31238968740) (c:=31239413760) (lo:=1351303781) (mid:=1351320932) (hi:=1351339357) (u:=17151) (v:=18425) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238799360=1351313880 :=
  positive_midpoint (a:=31238553600) (b:=31238799360) (c:=31238968740) (lo:=1351303781) (mid:=1351313880) (hi:=1351320932) (u:=10099) (v:=7052) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238676480=1351308810 :=
  positive_midpoint (a:=31238553600) (b:=31238676480) (c:=31238799360) (lo:=1351303781) (mid:=1351308810) (hi:=1351313880) (u:=5029) (v:=5070) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31238922240=1351319025 :=
  positive_midpoint (a:=31238799360) (b:=31238922240) (c:=31238968740) (lo:=1351313880) (mid:=1351319025) (hi:=1351320932) (u:=5145) (v:=1907) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239168000=1351329146 :=
  positive_midpoint (a:=31238968740) (b:=31239168000) (c:=31239413760) (lo:=1351320932) (mid:=1351329146) (hi:=1351339357) (u:=8214) (v:=10211) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239045120=1351324086 :=
  positive_midpoint (a:=31238968740) (b:=31239045120) (c:=31239168000) (lo:=1351320932) (mid:=1351324086) (hi:=1351329146) (u:=3154) (v:=5060) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239290880=1351334288 :=
  positive_midpoint (a:=31239168000) (b:=31239290880) (c:=31239413760) (lo:=1351329146) (mid:=1351334288) (hi:=1351339357) (u:=5142) (v:=5069) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239782400=1351354651 :=
  positive_midpoint (a:=31239413760) (b:=31239782400) (c:=31240151040) (lo:=1351339357) (mid:=1351354651) (hi:=1351369941) (u:=15294) (v:=15290) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239554275=1351345206 :=
  positive_midpoint (a:=31239413760) (b:=31239554275) (c:=31239782400) (lo:=1351339357) (mid:=1351345206) (hi:=1351354651) (u:=5849) (v:=9445) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239536640=1351344442 :=
  positive_midpoint (a:=31239413760) (b:=31239536640) (c:=31239554275) (lo:=1351339357) (mid:=1351344442) (hi:=1351345206) (u:=5085) (v:=764) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239659520=1351349487 :=
  positive_midpoint (a:=31239554275) (b:=31239659520) (c:=31239782400) (lo:=1351345206) (mid:=1351349487) (hi:=1351354651) (u:=4281) (v:=5164) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31240028160=1351364842 :=
  positive_midpoint (a:=31239782400) (b:=31240028160) (c:=31240151040) (lo:=1351354651) (mid:=1351364842) (hi:=1351369941) (u:=10191) (v:=5099) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31239905280=1351359733 :=
  positive_midpoint (a:=31239782400) (b:=31239905280) (c:=31240028160) (lo:=1351354651) (mid:=1351359733) (hi:=1351364842) (u:=5082) (v:=5109) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31240139831=1351369451 :=
  positive_midpoint (a:=31240028160) (b:=31240139831) (c:=31240151040) (lo:=1351364842) (mid:=1351369451) (hi:=1351369941) (u:=4609) (v:=490) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank320153FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31235065734:ℕ).primeCounting=1351159500 := c15 h0 h1
theorem rank320149FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31235455990:ℕ).primeCounting=1351175611 := c19 h0 h1
theorem rank320143FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31236041394:ℕ).primeCounting=1351199971 := c25 h0 h1
theorem rank320141FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31236236533:ℕ).primeCounting=1351207992 := c28 h0 h1
theorem rank320119FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31238383226:ℕ).primeCounting=1351296707 := c46 h0 h1
theorem rank320113FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31238968739:ℕ).primeCounting=1351320932 := c52 h0 h1
theorem rank320107FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31239554274:ℕ).primeCounting=1351345206 := c58 h0 h1
theorem rank320101FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31240139830:ℕ).primeCounting=1351369451 := c63 h0 h1
end ConfirmedCensus31233269760To31736586240
