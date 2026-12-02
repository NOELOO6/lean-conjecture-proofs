module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus45326131200To45829447680Boundaries
import ConfirmedCensus45326131200To45829447680Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus45326131200To45829447680
theorem c32 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329940480=1929717865 :=
  positive_midpoint (a:=45326131200) (b:=45329940480) (c:=45333749760) (lo:=1929562516) (mid:=1929717865) (hi:=1929873322) (u:=155349) (v:=155457) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328097280=1929642523 :=
  positive_midpoint (a:=45326131200) (b:=45328097280) (c:=45329940480) (lo:=1929562516) (mid:=1929642523) (hi:=1929717865) (u:=80007) (v:=75342) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327114240=1929602583 :=
  positive_midpoint (a:=45326131200) (b:=45327114240) (c:=45328097280) (lo:=1929562516) (mid:=1929602583) (hi:=1929642523) (u:=40067) (v:=39940) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326622720=1929582514 :=
  positive_midpoint (a:=45326131200) (b:=45326622720) (c:=45327114240) (lo:=1929562516) (mid:=1929582514) (hi:=1929602583) (u:=19998) (v:=20069) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326376960=1929572415 :=
  positive_midpoint (a:=45326131200) (b:=45326376960) (c:=45326622720) (lo:=1929562516) (mid:=1929572415) (hi:=1929582514) (u:=9899) (v:=10099) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326254080=1929567470 :=
  positive_midpoint (a:=45326131200) (b:=45326254080) (c:=45326376960) (lo:=1929562516) (mid:=1929567470) (hi:=1929572415) (u:=4954) (v:=4945) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326499840=1929577471 :=
  positive_midpoint (a:=45326376960) (b:=45326499840) (c:=45326622720) (lo:=1929572415) (mid:=1929577471) (hi:=1929582514) (u:=5056) (v:=5043) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326868480=1929592542 :=
  positive_midpoint (a:=45326622720) (b:=45326868480) (c:=45327114240) (lo:=1929582514) (mid:=1929592542) (hi:=1929602583) (u:=10028) (v:=10041) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326745600=1929587540 :=
  positive_midpoint (a:=45326622720) (b:=45326745600) (c:=45326868480) (lo:=1929582514) (mid:=1929587540) (hi:=1929592542) (u:=5026) (v:=5002) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326991360=1929597567 :=
  positive_midpoint (a:=45326868480) (b:=45326991360) (c:=45327114240) (lo:=1929592542) (mid:=1929597567) (hi:=1929602583) (u:=5025) (v:=5016) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327605760=1929622552 :=
  positive_midpoint (a:=45327114240) (b:=45327605760) (c:=45328097280) (lo:=1929602583) (mid:=1929622552) (hi:=1929642523) (u:=19969) (v:=19971) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327360000=1929612583 :=
  positive_midpoint (a:=45327114240) (b:=45327360000) (c:=45327605760) (lo:=1929602583) (mid:=1929612583) (hi:=1929622552) (u:=10000) (v:=9969) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327237120=1929607602 :=
  positive_midpoint (a:=45327114240) (b:=45327237120) (c:=45327360000) (lo:=1929602583) (mid:=1929607602) (hi:=1929612583) (u:=5019) (v:=4981) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327482880=1929617507 :=
  positive_midpoint (a:=45327360000) (b:=45327482880) (c:=45327605760) (lo:=1929612583) (mid:=1929617507) (hi:=1929622552) (u:=4924) (v:=5045) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327851520=1929632443 :=
  positive_midpoint (a:=45327605760) (b:=45327851520) (c:=45328097280) (lo:=1929622552) (mid:=1929632443) (hi:=1929642523) (u:=9891) (v:=10080) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327728640=1929627542 :=
  positive_midpoint (a:=45327605760) (b:=45327728640) (c:=45327851520) (lo:=1929622552) (mid:=1929627542) (hi:=1929632443) (u:=4990) (v:=4901) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45327974400=1929637540 :=
  positive_midpoint (a:=45327851520) (b:=45327974400) (c:=45328097280) (lo:=1929632443) (mid:=1929637540) (hi:=1929642523) (u:=5097) (v:=4983) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328957440=1929677773 :=
  positive_midpoint (a:=45328097280) (b:=45328957440) (c:=45329940480) (lo:=1929642523) (mid:=1929677773) (hi:=1929717865) (u:=35250) (v:=40092) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328465920=1929657777 :=
  positive_midpoint (a:=45328097280) (b:=45328465920) (c:=45328957440) (lo:=1929642523) (mid:=1929657777) (hi:=1929677773) (u:=15254) (v:=19996) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328244483=1929648706 :=
  positive_midpoint (a:=45328097280) (b:=45328244483) (c:=45328465920) (lo:=1929642523) (mid:=1929648706) (hi:=1929657777) (u:=6183) (v:=9071) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328220160=1929647689 :=
  positive_midpoint (a:=45328097280) (b:=45328220160) (c:=45328244483) (lo:=1929642523) (mid:=1929647689) (hi:=1929648706) (u:=5166) (v:=1017) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328343040=1929652770 :=
  positive_midpoint (a:=45328244483) (b:=45328343040) (c:=45328465920) (lo:=1929648706) (mid:=1929652770) (hi:=1929657777) (u:=4064) (v:=5007) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328711680=1929667814 :=
  positive_midpoint (a:=45328465920) (b:=45328711680) (c:=45328957440) (lo:=1929657777) (mid:=1929667814) (hi:=1929677773) (u:=10037) (v:=9959) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328588800=1929662729 :=
  positive_midpoint (a:=45328465920) (b:=45328588800) (c:=45328711680) (lo:=1929657777) (mid:=1929662729) (hi:=1929667814) (u:=4952) (v:=5085) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45328834560=1929672797 :=
  positive_midpoint (a:=45328711680) (b:=45328834560) (c:=45328957440) (lo:=1929667814) (mid:=1929672797) (hi:=1929677773) (u:=4983) (v:=4976) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329448960=1929697820 :=
  positive_midpoint (a:=45328957440) (b:=45329448960) (c:=45329940480) (lo:=1929677773) (mid:=1929697820) (hi:=1929717865) (u:=20047) (v:=20045) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329203200=1929687746 :=
  positive_midpoint (a:=45328957440) (b:=45329203200) (c:=45329448960) (lo:=1929677773) (mid:=1929687746) (hi:=1929697820) (u:=9973) (v:=10074) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329080320=1929682719 :=
  positive_midpoint (a:=45328957440) (b:=45329080320) (c:=45329203200) (lo:=1929677773) (mid:=1929682719) (hi:=1929687746) (u:=4946) (v:=5027) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329326080=1929692759 :=
  positive_midpoint (a:=45329203200) (b:=45329326080) (c:=45329448960) (lo:=1929687746) (mid:=1929692759) (hi:=1929697820) (u:=5013) (v:=5061) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329694720=1929707800 :=
  positive_midpoint (a:=45329448960) (b:=45329694720) (c:=45329940480) (lo:=1929697820) (mid:=1929707800) (hi:=1929717865) (u:=9980) (v:=10065) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329571840=1929702804 :=
  positive_midpoint (a:=45329448960) (b:=45329571840) (c:=45329694720) (lo:=1929697820) (mid:=1929702804) (hi:=1929707800) (u:=4984) (v:=4996) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45329817600=1929712844 :=
  positive_midpoint (a:=45329694720) (b:=45329817600) (c:=45329940480) (lo:=1929707800) (mid:=1929712844) (hi:=1929717865) (u:=5044) (v:=5021) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331906560=1929798151 :=
  positive_midpoint (a:=45329940480) (b:=45331906560) (c:=45333749760) (lo:=1929717865) (mid:=1929798151) (hi:=1929873322) (u:=80286) (v:=75171) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330923520=1929757906 :=
  positive_midpoint (a:=45329940480) (b:=45330923520) (c:=45331906560) (lo:=1929717865) (mid:=1929757906) (hi:=1929798151) (u:=40041) (v:=40245) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330432000=1929737815 :=
  positive_midpoint (a:=45329940480) (b:=45330432000) (c:=45330923520) (lo:=1929717865) (mid:=1929737815) (hi:=1929757906) (u:=19950) (v:=20091) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330186240=1929727836 :=
  positive_midpoint (a:=45329940480) (b:=45330186240) (c:=45330432000) (lo:=1929717865) (mid:=1929727836) (hi:=1929737815) (u:=9971) (v:=9979) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330063360=1929722814 :=
  positive_midpoint (a:=45329940480) (b:=45330063360) (c:=45330186240) (lo:=1929717865) (mid:=1929722814) (hi:=1929727836) (u:=4949) (v:=5022) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330309120=1929732768 :=
  positive_midpoint (a:=45330186240) (b:=45330309120) (c:=45330432000) (lo:=1929727836) (mid:=1929732768) (hi:=1929737815) (u:=4932) (v:=5047) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330677760=1929747833 :=
  positive_midpoint (a:=45330432000) (b:=45330677760) (c:=45330923520) (lo:=1929737815) (mid:=1929747833) (hi:=1929757906) (u:=10018) (v:=10073) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330554880=1929742795 :=
  positive_midpoint (a:=45330432000) (b:=45330554880) (c:=45330677760) (lo:=1929737815) (mid:=1929742795) (hi:=1929747833) (u:=4980) (v:=5038) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45330800640=1929752933 :=
  positive_midpoint (a:=45330677760) (b:=45330800640) (c:=45330923520) (lo:=1929747833) (mid:=1929752933) (hi:=1929757906) (u:=5100) (v:=4973) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331415040=1929778068 :=
  positive_midpoint (a:=45330923520) (b:=45331415040) (c:=45331906560) (lo:=1929757906) (mid:=1929778068) (hi:=1929798151) (u:=20162) (v:=20083) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331169280=1929768017 :=
  positive_midpoint (a:=45330923520) (b:=45331169280) (c:=45331415040) (lo:=1929757906) (mid:=1929768017) (hi:=1929778068) (u:=10111) (v:=10051) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331046400=1929762920 :=
  positive_midpoint (a:=45330923520) (b:=45331046400) (c:=45331169280) (lo:=1929757906) (mid:=1929762920) (hi:=1929768017) (u:=5014) (v:=5097) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331292160=1929773020 :=
  positive_midpoint (a:=45331169280) (b:=45331292160) (c:=45331415040) (lo:=1929768017) (mid:=1929773020) (hi:=1929778068) (u:=5003) (v:=5048) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331660800=1929788129 :=
  positive_midpoint (a:=45331415040) (b:=45331660800) (c:=45331906560) (lo:=1929778068) (mid:=1929788129) (hi:=1929798151) (u:=10061) (v:=10022) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331537920=1929783099 :=
  positive_midpoint (a:=45331415040) (b:=45331537920) (c:=45331660800) (lo:=1929778068) (mid:=1929783099) (hi:=1929788129) (u:=5031) (v:=5030) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45331783680=1929793165 :=
  positive_midpoint (a:=45331660800) (b:=45331783680) (c:=45331906560) (lo:=1929788129) (mid:=1929793165) (hi:=1929798151) (u:=5036) (v:=4986) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332889600=1929838307 :=
  positive_midpoint (a:=45331906560) (b:=45332889600) (c:=45333749760) (lo:=1929798151) (mid:=1929838307) (hi:=1929873322) (u:=40156) (v:=35015) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332398080=1929818278 :=
  positive_midpoint (a:=45331906560) (b:=45332398080) (c:=45332889600) (lo:=1929798151) (mid:=1929818278) (hi:=1929838307) (u:=20127) (v:=20029) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332152320=1929808185 :=
  positive_midpoint (a:=45331906560) (b:=45332152320) (c:=45332398080) (lo:=1929798151) (mid:=1929808185) (hi:=1929818278) (u:=10034) (v:=10093) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332029440=1929803167 :=
  positive_midpoint (a:=45331906560) (b:=45332029440) (c:=45332152320) (lo:=1929798151) (mid:=1929803167) (hi:=1929808185) (u:=5016) (v:=5018) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332275200=1929813259 :=
  positive_midpoint (a:=45332152320) (b:=45332275200) (c:=45332398080) (lo:=1929808185) (mid:=1929813259) (hi:=1929818278) (u:=5074) (v:=5019) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332643840=1929828250 :=
  positive_midpoint (a:=45332398080) (b:=45332643840) (c:=45332889600) (lo:=1929818278) (mid:=1929828250) (hi:=1929838307) (u:=9972) (v:=10057) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332520960=1929823288 :=
  positive_midpoint (a:=45332398080) (b:=45332520960) (c:=45332643840) (lo:=1929818278) (mid:=1929823288) (hi:=1929828250) (u:=5010) (v:=4962) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45332766720=1929833324 :=
  positive_midpoint (a:=45332643840) (b:=45332766720) (c:=45332889600) (lo:=1929828250) (mid:=1929833324) (hi:=1929838307) (u:=5074) (v:=4983) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333258240=1929853216 :=
  positive_midpoint (a:=45332889600) (b:=45333258240) (c:=45333749760) (lo:=1929838307) (mid:=1929853216) (hi:=1929873322) (u:=14909) (v:=20106) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333135360=1929848218 :=
  positive_midpoint (a:=45332889600) (b:=45333135360) (c:=45333258240) (lo:=1929838307) (mid:=1929848218) (hi:=1929853216) (u:=9911) (v:=4998) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333012480=1929843296 :=
  positive_midpoint (a:=45332889600) (b:=45333012480) (c:=45333135360) (lo:=1929838307) (mid:=1929843296) (hi:=1929848218) (u:=4989) (v:=4922) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333176179=1929849905 :=
  positive_midpoint (a:=45333135360) (b:=45333176179) (c:=45333258240) (lo:=1929848218) (mid:=1929849905) (hi:=1929853216) (u:=1687) (v:=3311) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333504000=1929863274 :=
  positive_midpoint (a:=45333258240) (b:=45333504000) (c:=45333749760) (lo:=1929853216) (mid:=1929863274) (hi:=1929873322) (u:=10058) (v:=10048) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333381120=1929858263 :=
  positive_midpoint (a:=45333258240) (b:=45333381120) (c:=45333504000) (lo:=1929853216) (mid:=1929858263) (hi:=1929863274) (u:=5047) (v:=5011) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333626880=1929868327 :=
  positive_midpoint (a:=45333504000) (b:=45333626880) (c:=45333749760) (lo:=1929863274) (mid:=1929868327) (hi:=1929873322) (u:=5053) (v:=4995) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank220613FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45328244482:ℕ).primeCounting=1929648706 := c18 h0 h1
theorem rank220589FromCounts (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : (45333176178:ℕ).primeCounting=1929849905 := c59 h0 h1
end ConfirmedCensus45326131200To45829447680
