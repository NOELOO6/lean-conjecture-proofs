module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c32 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813358080=1827036067 :=
  positive_midpoint (a:=42809548800) (b:=42813358080) (c:=42817167360) (lo:=1826880540) (mid:=1827036067) (hi:=1827191350) (u:=155527) (v:=155283) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811392000=1826955898 :=
  positive_midpoint (a:=42809548800) (b:=42811392000) (c:=42813358080) (lo:=1826880540) (mid:=1826955898) (hi:=1827036067) (u:=75358) (v:=80169) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810408960=1826915647 :=
  positive_midpoint (a:=42809548800) (b:=42810408960) (c:=42811392000) (lo:=1826880540) (mid:=1826915647) (hi:=1826955898) (u:=35107) (v:=40251) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42809917440=1826895689 :=
  positive_midpoint (a:=42809548800) (b:=42809917440) (c:=42810408960) (lo:=1826880540) (mid:=1826895689) (hi:=1826915647) (u:=15149) (v:=19958) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42809794560=1826890634 :=
  positive_midpoint (a:=42809548800) (b:=42809794560) (c:=42809917440) (lo:=1826880540) (mid:=1826890634) (hi:=1826895689) (u:=10094) (v:=5055) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42809671680=1826885537 :=
  positive_midpoint (a:=42809548800) (b:=42809671680) (c:=42809794560) (lo:=1826880540) (mid:=1826885537) (hi:=1826890634) (u:=4997) (v:=5097) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42809868531=1826893702 :=
  positive_midpoint (a:=42809794560) (b:=42809868531) (c:=42809917440) (lo:=1826890634) (mid:=1826893702) (hi:=1826895689) (u:=3068) (v:=1987) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810163200=1826905520 :=
  positive_midpoint (a:=42809917440) (b:=42810163200) (c:=42810408960) (lo:=1826895689) (mid:=1826905520) (hi:=1826915647) (u:=9831) (v:=10127) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810040320=1826900607 :=
  positive_midpoint (a:=42809917440) (b:=42810040320) (c:=42810163200) (lo:=1826895689) (mid:=1826900607) (hi:=1826905520) (u:=4918) (v:=4913) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810286080=1826910556 :=
  positive_midpoint (a:=42810163200) (b:=42810286080) (c:=42810408960) (lo:=1826905520) (mid:=1826910556) (hi:=1826915647) (u:=5036) (v:=5091) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810900480=1826935723 :=
  positive_midpoint (a:=42810408960) (b:=42810900480) (c:=42811392000) (lo:=1826915647) (mid:=1826935723) (hi:=1826955898) (u:=20076) (v:=20175) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810654720=1826925624 :=
  positive_midpoint (a:=42810408960) (b:=42810654720) (c:=42810900480) (lo:=1826915647) (mid:=1826925624) (hi:=1826935723) (u:=9977) (v:=10099) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810531840=1826920648 :=
  positive_midpoint (a:=42810408960) (b:=42810531840) (c:=42810654720) (lo:=1826915647) (mid:=1826920648) (hi:=1826925624) (u:=5001) (v:=4976) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42810777600=1826930683 :=
  positive_midpoint (a:=42810654720) (b:=42810777600) (c:=42810900480) (lo:=1826925624) (mid:=1826930683) (hi:=1826935723) (u:=5059) (v:=5040) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811146240=1826945808 :=
  positive_midpoint (a:=42810900480) (b:=42811146240) (c:=42811392000) (lo:=1826935723) (mid:=1826945808) (hi:=1826955898) (u:=10085) (v:=10090) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811023360=1826940774 :=
  positive_midpoint (a:=42810900480) (b:=42811023360) (c:=42811146240) (lo:=1826935723) (mid:=1826940774) (hi:=1826945808) (u:=5051) (v:=5034) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811269120=1826950872 :=
  positive_midpoint (a:=42811146240) (b:=42811269120) (c:=42811392000) (lo:=1826945808) (mid:=1826950872) (hi:=1826955898) (u:=5064) (v:=5026) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812375040=1826995936 :=
  positive_midpoint (a:=42811392000) (b:=42812375040) (c:=42813358080) (lo:=1826955898) (mid:=1826995936) (hi:=1827036067) (u:=40038) (v:=40131) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811883520=1826975849 :=
  positive_midpoint (a:=42811392000) (b:=42811883520) (c:=42812375040) (lo:=1826955898) (mid:=1826975849) (hi:=1826995936) (u:=19951) (v:=20087) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811637760=1826965887 :=
  positive_midpoint (a:=42811392000) (b:=42811637760) (c:=42811883520) (lo:=1826955898) (mid:=1826965887) (hi:=1826975849) (u:=9989) (v:=9962) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811514880=1826960936 :=
  positive_midpoint (a:=42811392000) (b:=42811514880) (c:=42811637760) (lo:=1826955898) (mid:=1826960936) (hi:=1826965887) (u:=5038) (v:=4951) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42811760640=1826970775 :=
  positive_midpoint (a:=42811637760) (b:=42811760640) (c:=42811883520) (lo:=1826965887) (mid:=1826970775) (hi:=1826975849) (u:=4888) (v:=5074) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812129280=1826985945 :=
  positive_midpoint (a:=42811883520) (b:=42812129280) (c:=42812375040) (lo:=1826975849) (mid:=1826985945) (hi:=1826995936) (u:=10096) (v:=9991) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812006400=1826980875 :=
  positive_midpoint (a:=42811883520) (b:=42812006400) (c:=42812129280) (lo:=1826975849) (mid:=1826980875) (hi:=1826985945) (u:=5026) (v:=5070) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812252160=1826990913 :=
  positive_midpoint (a:=42812129280) (b:=42812252160) (c:=42812375040) (lo:=1826985945) (mid:=1826990913) (hi:=1826995936) (u:=4968) (v:=5023) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812866560=1827016054 :=
  positive_midpoint (a:=42812375040) (b:=42812866560) (c:=42813358080) (lo:=1826995936) (mid:=1827016054) (hi:=1827036067) (u:=20118) (v:=20013) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812620800=1827006023 :=
  positive_midpoint (a:=42812375040) (b:=42812620800) (c:=42812866560) (lo:=1826995936) (mid:=1827006023) (hi:=1827016054) (u:=10087) (v:=10031) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812497920=1827000933 :=
  positive_midpoint (a:=42812375040) (b:=42812497920) (c:=42812620800) (lo:=1826995936) (mid:=1827000933) (hi:=1827006023) (u:=4997) (v:=5090) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812743680=1827010978 :=
  positive_midpoint (a:=42812620800) (b:=42812743680) (c:=42812866560) (lo:=1827006023) (mid:=1827010978) (hi:=1827016054) (u:=4955) (v:=5076) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813112320=1827026040 :=
  positive_midpoint (a:=42812866560) (b:=42813112320) (c:=42813358080) (lo:=1827016054) (mid:=1827026040) (hi:=1827036067) (u:=9986) (v:=10027) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42812989440=1827021097 :=
  positive_midpoint (a:=42812866560) (b:=42812989440) (c:=42813112320) (lo:=1827016054) (mid:=1827021097) (hi:=1827026040) (u:=5043) (v:=4943) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813235200=1827031062 :=
  positive_midpoint (a:=42813112320) (b:=42813235200) (c:=42813358080) (lo:=1827026040) (mid:=1827031062) (hi:=1827036067) (u:=5022) (v:=5005) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815324160=1827116340 :=
  positive_midpoint (a:=42813358080) (b:=42815324160) (c:=42817167360) (lo:=1827036067) (mid:=1827116340) (hi:=1827191350) (u:=80273) (v:=75010) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814341120=1827076481 :=
  positive_midpoint (a:=42813358080) (b:=42814341120) (c:=42815324160) (lo:=1827036067) (mid:=1827076481) (hi:=1827116340) (u:=40414) (v:=39859) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813849600=1827056280 :=
  positive_midpoint (a:=42813358080) (b:=42813849600) (c:=42814341120) (lo:=1827036067) (mid:=1827056280) (hi:=1827076481) (u:=20213) (v:=20201) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813603840=1827046109 :=
  positive_midpoint (a:=42813358080) (b:=42813603840) (c:=42813849600) (lo:=1827036067) (mid:=1827046109) (hi:=1827056280) (u:=10042) (v:=10171) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813480960=1827041095 :=
  positive_midpoint (a:=42813358080) (b:=42813480960) (c:=42813603840) (lo:=1827036067) (mid:=1827041095) (hi:=1827046109) (u:=5028) (v:=5014) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813726720=1827051189 :=
  positive_midpoint (a:=42813603840) (b:=42813726720) (c:=42813849600) (lo:=1827046109) (mid:=1827051189) (hi:=1827056280) (u:=5080) (v:=5091) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814095360=1827066389 :=
  positive_midpoint (a:=42813849600) (b:=42814095360) (c:=42814341120) (lo:=1827056280) (mid:=1827066389) (hi:=1827076481) (u:=10109) (v:=10092) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42813972480=1827061288 :=
  positive_midpoint (a:=42813849600) (b:=42813972480) (c:=42814095360) (lo:=1827056280) (mid:=1827061288) (hi:=1827066389) (u:=5008) (v:=5101) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814218240=1827071377 :=
  positive_midpoint (a:=42814095360) (b:=42814218240) (c:=42814341120) (lo:=1827066389) (mid:=1827071377) (hi:=1827076481) (u:=4988) (v:=5104) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814832640=1827096373 :=
  positive_midpoint (a:=42814341120) (b:=42814832640) (c:=42815324160) (lo:=1827076481) (mid:=1827096373) (hi:=1827116340) (u:=19892) (v:=19967) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814586880=1827086430 :=
  positive_midpoint (a:=42814341120) (b:=42814586880) (c:=42814832640) (lo:=1827076481) (mid:=1827086430) (hi:=1827096373) (u:=9949) (v:=9943) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814464000=1827081452 :=
  positive_midpoint (a:=42814341120) (b:=42814464000) (c:=42814586880) (lo:=1827076481) (mid:=1827081452) (hi:=1827086430) (u:=4971) (v:=4978) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814709760=1827091343 :=
  positive_midpoint (a:=42814586880) (b:=42814709760) (c:=42814832640) (lo:=1827086430) (mid:=1827091343) (hi:=1827096373) (u:=4913) (v:=5030) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815078400=1827106391 :=
  positive_midpoint (a:=42814832640) (b:=42815078400) (c:=42815324160) (lo:=1827096373) (mid:=1827106391) (hi:=1827116340) (u:=10018) (v:=9949) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42814955520=1827101363 :=
  positive_midpoint (a:=42814832640) (b:=42814955520) (c:=42815078400) (lo:=1827096373) (mid:=1827101363) (hi:=1827106391) (u:=4990) (v:=5028) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815201280=1827111396 :=
  positive_midpoint (a:=42815078400) (b:=42815201280) (c:=42815324160) (lo:=1827106391) (mid:=1827111396) (hi:=1827116340) (u:=5005) (v:=4944) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816184320=1827151464 :=
  positive_midpoint (a:=42815324160) (b:=42816184320) (c:=42817167360) (lo:=1827116340) (mid:=1827151464) (hi:=1827191350) (u:=35124) (v:=39886) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815815680=1827136416 :=
  positive_midpoint (a:=42815324160) (b:=42815815680) (c:=42816184320) (lo:=1827116340) (mid:=1827136416) (hi:=1827151464) (u:=20076) (v:=15048) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815569920=1827126282 :=
  positive_midpoint (a:=42815324160) (b:=42815569920) (c:=42815815680) (lo:=1827116340) (mid:=1827126282) (hi:=1827136416) (u:=9942) (v:=10134) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815447040=1827121356 :=
  positive_midpoint (a:=42815324160) (b:=42815447040) (c:=42815569920) (lo:=1827116340) (mid:=1827121356) (hi:=1827126282) (u:=5016) (v:=4926) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815692800=1827131432 :=
  positive_midpoint (a:=42815569920) (b:=42815692800) (c:=42815815680) (lo:=1827126282) (mid:=1827131432) (hi:=1827136416) (u:=5150) (v:=4984) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816061440=1827146464 :=
  positive_midpoint (a:=42815815680) (b:=42816061440) (c:=42816184320) (lo:=1827136416) (mid:=1827146464) (hi:=1827151464) (u:=10048) (v:=5000) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42815938560=1827141436 :=
  positive_midpoint (a:=42815815680) (b:=42815938560) (c:=42816061440) (lo:=1827136416) (mid:=1827141436) (hi:=1827146464) (u:=5020) (v:=5028) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816100567=1827148061 :=
  positive_midpoint (a:=42816061440) (b:=42816100567) (c:=42816184320) (lo:=1827146464) (mid:=1827148061) (hi:=1827151464) (u:=1597) (v:=3403) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816675840=1827171421 :=
  positive_midpoint (a:=42816184320) (b:=42816675840) (c:=42817167360) (lo:=1827151464) (mid:=1827171421) (hi:=1827191350) (u:=19957) (v:=19929) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816430080=1827161470 :=
  positive_midpoint (a:=42816184320) (b:=42816430080) (c:=42816675840) (lo:=1827151464) (mid:=1827161470) (hi:=1827171421) (u:=10006) (v:=9951) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816307200=1827156493 :=
  positive_midpoint (a:=42816184320) (b:=42816307200) (c:=42816430080) (lo:=1827151464) (mid:=1827156493) (hi:=1827161470) (u:=5029) (v:=4977) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816552960=1827166468 :=
  positive_midpoint (a:=42816430080) (b:=42816552960) (c:=42816675840) (lo:=1827161470) (mid:=1827166468) (hi:=1827171421) (u:=4998) (v:=4953) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816921600=1827181448 :=
  positive_midpoint (a:=42816675840) (b:=42816921600) (c:=42817167360) (lo:=1827171421) (mid:=1827181448) (hi:=1827191350) (u:=10027) (v:=9902) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42816798720=1827176402 :=
  positive_midpoint (a:=42816675840) (b:=42816798720) (c:=42816921600) (lo:=1827171421) (mid:=1827176402) (hi:=1827181448) (u:=4981) (v:=5046) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817044480=1827186425 :=
  positive_midpoint (a:=42816921600) (b:=42817044480) (c:=42817167360) (lo:=1827181448) (mid:=1827186425) (hi:=1827191350) (u:=4977) (v:=4925) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank233591FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42809868530:ℕ).primeCounting=1826893702 := c3 h0 h1
theorem rank233557FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42816100566:ℕ).primeCounting=1827148061 := c55 h0 h1
end ConfirmedCensus42809548800To43312865280
