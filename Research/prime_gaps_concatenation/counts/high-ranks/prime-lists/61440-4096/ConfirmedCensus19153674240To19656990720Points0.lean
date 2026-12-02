module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Boundaries
import ConfirmedCensus19153674240To19656990720Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem c32 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156623360=846617609 :=
  positive_midpoint (a:=19153674240) (b:=19156623360) (c:=19159941120) (lo:=846493163) (mid:=846617609) (hi:=846758119) (u:=124446) (v:=140510) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155025920=846550365 :=
  positive_midpoint (a:=19153674240) (b:=19155025920) (c:=19156623360) (lo:=846493163) (mid:=846550365) (hi:=846617609) (u:=57202) (v:=67244) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154409441=846524235 :=
  positive_midpoint (a:=19153674240) (b:=19154409441) (c:=19155025920) (lo:=846493163) (mid:=846524235) (hi:=846550365) (u:=31072) (v:=26130) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154042880=846508780 :=
  positive_midpoint (a:=19153674240) (b:=19154042880) (c:=19154409441) (lo:=846493163) (mid:=846508780) (hi:=846524235) (u:=15617) (v:=15455) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19153920000=846503602 :=
  positive_midpoint (a:=19153674240) (b:=19153920000) (c:=19154042880) (lo:=846493163) (mid:=846503602) (hi:=846508780) (u:=10439) (v:=5178) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19153797120=846498342 :=
  positive_midpoint (a:=19153674240) (b:=19153797120) (c:=19153920000) (lo:=846493163) (mid:=846498342) (hi:=846503602) (u:=5179) (v:=5260) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154042557=846508769 :=
  positive_midpoint (a:=19153920000) (b:=19154042557) (c:=19154042880) (lo:=846503602) (mid:=846508769) (hi:=846508780) (u:=5167) (v:=11) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154189309=846514917 :=
  positive_midpoint (a:=19154042880) (b:=19154189309) (c:=19154409441) (lo:=846508780) (mid:=846514917) (hi:=846524235) (u:=6137) (v:=9318) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154165760=846513918 :=
  positive_midpoint (a:=19154042880) (b:=19154165760) (c:=19154189309) (lo:=846508780) (mid:=846513918) (hi:=846514917) (u:=5138) (v:=999) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154288640=846519165 :=
  positive_midpoint (a:=19154189309) (b:=19154288640) (c:=19154409441) (lo:=846514917) (mid:=846519165) (hi:=846524235) (u:=4248) (v:=5070) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154780160=846539950 :=
  positive_midpoint (a:=19154409441) (b:=19154780160) (c:=19155025920) (lo:=846524235) (mid:=846539950) (hi:=846550365) (u:=15715) (v:=10415) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154534400=846529536 :=
  positive_midpoint (a:=19154409441) (b:=19154534400) (c:=19154780160) (lo:=846524235) (mid:=846529536) (hi:=846539950) (u:=5301) (v:=10414) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154411520=846524328 :=
  positive_midpoint (a:=19154409441) (b:=19154411520) (c:=19154534400) (lo:=846524235) (mid:=846524328) (hi:=846529536) (u:=93) (v:=5208) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154657280=846534733 :=
  positive_midpoint (a:=19154534400) (b:=19154657280) (c:=19154780160) (lo:=846529536) (mid:=846534733) (hi:=846539950) (u:=5197) (v:=5217) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154903040=846545197 :=
  positive_midpoint (a:=19154780160) (b:=19154903040) (c:=19155025920) (lo:=846539950) (mid:=846545197) (hi:=846550365) (u:=5247) (v:=5168) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154849721=846542938 :=
  positive_midpoint (a:=19154780160) (b:=19154849721) (c:=19154903040) (lo:=846539950) (mid:=846542938) (hi:=846545197) (u:=2988) (v:=2259) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19154923103=846546030 :=
  positive_midpoint (a:=19154903040) (b:=19154923103) (c:=19155025920) (lo:=846545197) (mid:=846546030) (hi:=846550365) (u:=833) (v:=4335) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155763200=846581521 :=
  positive_midpoint (a:=19155025920) (b:=19155763200) (c:=19156623360) (lo:=846550365) (mid:=846581521) (hi:=846617609) (u:=31156) (v:=36088) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155394560=846565948 :=
  positive_midpoint (a:=19155025920) (b:=19155394560) (c:=19155763200) (lo:=846550365) (mid:=846565948) (hi:=846581521) (u:=15583) (v:=15573) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155271680=846560739 :=
  positive_midpoint (a:=19155025920) (b:=19155271680) (c:=19155394560) (lo:=846550365) (mid:=846560739) (hi:=846565948) (u:=10374) (v:=5209) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155148800=846555557 :=
  positive_midpoint (a:=19155025920) (b:=19155148800) (c:=19155271680) (lo:=846550365) (mid:=846555557) (hi:=846560739) (u:=5192) (v:=5182) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155363406=846564649 :=
  positive_midpoint (a:=19155271680) (b:=19155363406) (c:=19155394560) (lo:=846560739) (mid:=846564649) (hi:=846565948) (u:=3910) (v:=1299) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155640320=846576340 :=
  positive_midpoint (a:=19155394560) (b:=19155640320) (c:=19155763200) (lo:=846565948) (mid:=846576340) (hi:=846581521) (u:=10392) (v:=5181) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155517440=846571197 :=
  positive_midpoint (a:=19155394560) (b:=19155517440) (c:=19155640320) (lo:=846565948) (mid:=846571197) (hi:=846576340) (u:=5249) (v:=5143) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155730341=846580146 :=
  positive_midpoint (a:=19155640320) (b:=19155730341) (c:=19155763200) (lo:=846576340) (mid:=846580146) (hi:=846581521) (u:=3806) (v:=1375) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156254720=846602151 :=
  positive_midpoint (a:=19155763200) (b:=19156254720) (c:=19156623360) (lo:=846581521) (mid:=846602151) (hi:=846617609) (u:=20630) (v:=15458) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156008960=846591776 :=
  positive_midpoint (a:=19155763200) (b:=19156008960) (c:=19156254720) (lo:=846581521) (mid:=846591776) (hi:=846602151) (u:=10255) (v:=10375) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19155886080=846586698 :=
  positive_midpoint (a:=19155763200) (b:=19155886080) (c:=19156008960) (lo:=846581521) (mid:=846586698) (hi:=846591776) (u:=5177) (v:=5078) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156131840=846596958 :=
  positive_midpoint (a:=19156008960) (b:=19156131840) (c:=19156254720) (lo:=846591776) (mid:=846596958) (hi:=846602151) (u:=5182) (v:=5193) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156464254=846610989 :=
  positive_midpoint (a:=19156254720) (b:=19156464254) (c:=19156623360) (lo:=846602151) (mid:=846610989) (hi:=846617609) (u:=8838) (v:=6620) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156377600=846607365 :=
  positive_midpoint (a:=19156254720) (b:=19156377600) (c:=19156464254) (lo:=846602151) (mid:=846607365) (hi:=846610989) (u:=5214) (v:=3624) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156500480=846612526 :=
  positive_midpoint (a:=19156464254) (b:=19156500480) (c:=19156623360) (lo:=846610989) (mid:=846612526) (hi:=846617609) (u:=1537) (v:=5083) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158220800=846685298 :=
  positive_midpoint (a:=19156623360) (b:=19158220800) (c:=19159941120) (lo:=846617609) (mid:=846685298) (hi:=846758119) (u:=67689) (v:=72821) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157360640=846648844 :=
  positive_midpoint (a:=19156623360) (b:=19157360640) (c:=19158220800) (lo:=846617609) (mid:=846648844) (hi:=846685298) (u:=31235) (v:=36454) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157114880=846638435 :=
  positive_midpoint (a:=19156623360) (b:=19157114880) (c:=19157360640) (lo:=846617609) (mid:=846638435) (hi:=846648844) (u:=20826) (v:=10409) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156869120=846628075 :=
  positive_midpoint (a:=19156623360) (b:=19156869120) (c:=19157114880) (lo:=846617609) (mid:=846628075) (hi:=846638435) (u:=10466) (v:=10360) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156746240=846622891 :=
  positive_midpoint (a:=19156623360) (b:=19156746240) (c:=19156869120) (lo:=846617609) (mid:=846622891) (hi:=846628075) (u:=5282) (v:=5184) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19156992000=846633316 :=
  positive_midpoint (a:=19156869120) (b:=19156992000) (c:=19157114880) (lo:=846628075) (mid:=846633316) (hi:=846638435) (u:=5241) (v:=5119) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157237760=846643625 :=
  positive_midpoint (a:=19157114880) (b:=19157237760) (c:=19157360640) (lo:=846638435) (mid:=846643625) (hi:=846648844) (u:=5190) (v:=5219) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157124823=846638857 :=
  positive_midpoint (a:=19157114880) (b:=19157124823) (c:=19157237760) (lo:=846638435) (mid:=846638857) (hi:=846643625) (u:=422) (v:=4768) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157345022=846648159 :=
  positive_midpoint (a:=19157237760) (b:=19157345022) (c:=19157360640) (lo:=846643625) (mid:=846648159) (hi:=846648844) (u:=4534) (v:=685) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157785437=846666844 :=
  positive_midpoint (a:=19157360640) (b:=19157785437) (c:=19158220800) (lo:=846648844) (mid:=846666844) (hi:=846685298) (u:=18000) (v:=18454) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157606400=846659264 :=
  positive_midpoint (a:=19157360640) (b:=19157606400) (c:=19157785437) (lo:=846648844) (mid:=846659264) (hi:=846666844) (u:=10420) (v:=7580) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157483520=846654075 :=
  positive_midpoint (a:=19157360640) (b:=19157483520) (c:=19157606400) (lo:=846648844) (mid:=846654075) (hi:=846659264) (u:=5231) (v:=5189) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157729280=846664457 :=
  positive_midpoint (a:=19157606400) (b:=19157729280) (c:=19157785437) (lo:=846659264) (mid:=846664457) (hi:=846666844) (u:=5193) (v:=2387) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157975040=846674789 :=
  positive_midpoint (a:=19157785437) (b:=19157975040) (c:=19158220800) (lo:=846666844) (mid:=846674789) (hi:=846685298) (u:=7945) (v:=10509) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19157852160=846669645 :=
  positive_midpoint (a:=19157785437) (b:=19157852160) (c:=19157975040) (lo:=846666844) (mid:=846669645) (hi:=846674789) (u:=2801) (v:=5144) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158097920=846680063 :=
  positive_midpoint (a:=19157975040) (b:=19158097920) (c:=19158220800) (lo:=846674789) (mid:=846680063) (hi:=846685298) (u:=5274) (v:=5235) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159203840=846726885 :=
  positive_midpoint (a:=19158220800) (b:=19159203840) (c:=19159941120) (lo:=846685298) (mid:=846726885) (hi:=846758119) (u:=41587) (v:=31234) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158712320=846706118 :=
  positive_midpoint (a:=19158220800) (b:=19158712320) (c:=19159203840) (lo:=846685298) (mid:=846706118) (hi:=846726885) (u:=20820) (v:=20767) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158466560=846695653 :=
  positive_midpoint (a:=19158220800) (b:=19158466560) (c:=19158712320) (lo:=846685298) (mid:=846695653) (hi:=846706118) (u:=10355) (v:=10465) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158343680=846690541 :=
  positive_midpoint (a:=19158220800) (b:=19158343680) (c:=19158466560) (lo:=846685298) (mid:=846690541) (hi:=846695653) (u:=5243) (v:=5112) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158589440=846700905 :=
  positive_midpoint (a:=19158466560) (b:=19158589440) (c:=19158712320) (lo:=846695653) (mid:=846700905) (hi:=846706118) (u:=5252) (v:=5213) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158958080=846716414 :=
  positive_midpoint (a:=19158712320) (b:=19158958080) (c:=19159203840) (lo:=846706118) (mid:=846716414) (hi:=846726885) (u:=10296) (v:=10471) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19158835200=846711212 :=
  positive_midpoint (a:=19158712320) (b:=19158835200) (c:=19158958080) (lo:=846706118) (mid:=846711212) (hi:=846716414) (u:=5094) (v:=5202) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159080960=846721631 :=
  positive_midpoint (a:=19158958080) (b:=19159080960) (c:=19159203840) (lo:=846716414) (mid:=846721631) (hi:=846726885) (u:=5217) (v:=5254) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159694135=846747546 :=
  positive_midpoint (a:=19159203840) (b:=19159694135) (c:=19159941120) (lo:=846726885) (mid:=846747546) (hi:=846758119) (u:=20661) (v:=10573) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159449600=846737231 :=
  positive_midpoint (a:=19159203840) (b:=19159449600) (c:=19159694135) (lo:=846726885) (mid:=846737231) (hi:=846747546) (u:=10346) (v:=10315) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159326720=846732096 :=
  positive_midpoint (a:=19159203840) (b:=19159326720) (c:=19159449600) (lo:=846726885) (mid:=846732096) (hi:=846737231) (u:=5211) (v:=5135) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159572480=846742441 :=
  positive_midpoint (a:=19159449600) (b:=19159572480) (c:=19159694135) (lo:=846737231) (mid:=846742441) (hi:=846747546) (u:=5210) (v:=5105) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159818240=846752870 :=
  positive_midpoint (a:=19159694135) (b:=19159818240) (c:=19159941120) (lo:=846747546) (mid:=846752870) (hi:=846758119) (u:=5324) (v:=5249) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159695360=846747595 :=
  positive_midpoint (a:=19159694135) (b:=19159695360) (c:=19159818240) (lo:=846747546) (mid:=846747595) (hi:=846752870) (u:=49) (v:=5275) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159914394=846756945 :=
  positive_midpoint (a:=19159818240) (b:=19159914394) (c:=19159941120) (lo:=846752870) (mid:=846756945) (hi:=846758119) (u:=4075) (v:=1174) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank522083FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19154042556:ℕ).primeCounting=846508769 := c3 h0 h1
theorem rank522079FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19154189308:ℕ).primeCounting=846514917 := c6 h0 h1
theorem rank522073FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19154409440:ℕ).primeCounting=846524235 := c8 h0 h1
theorem rank522061FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19154849720:ℕ).primeCounting=846542938 := c13 h0 h1
theorem rank522059FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19154923102:ℕ).primeCounting=846546030 := c15 h0 h1
theorem rank522047FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19155363405:ℕ).primeCounting=846564649 := c19 h0 h1
theorem rank522037FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19155730340:ℕ).primeCounting=846580146 := c23 h0 h1
theorem rank522017FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19156464253:ℕ).primeCounting=846610989 := c30 h0 h1
theorem rank521999FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19157124822:ℕ).primeCounting=846638857 := c37 h0 h1
theorem rank521993FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19157345021:ℕ).primeCounting=846648159 := c39 h0 h1
theorem rank521981FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19157785436:ℕ).primeCounting=846666844 := c44 h0 h1
theorem rank521929FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19159694134:ℕ).primeCounting=846747546 := c60 h0 h1
theorem rank521923FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19159914393:ℕ).primeCounting=846756945 := c63 h0 h1
end ConfirmedCensus19153674240To19656990720
