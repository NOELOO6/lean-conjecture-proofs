module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38783016960To39286333440Boundaries
import ConfirmedCensus38783016960To39286333440Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38783016960To39286333440
theorem c32 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786826240=1662229793 :=
  positive_midpoint (a:=38783016960) (b:=38786826240) (c:=38790635520) (lo:=1662073780) (mid:=1662229793) (hi:=1662386028) (u:=156013) (v:=156235) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784860160=1662149323 :=
  positive_midpoint (a:=38783016960) (b:=38784860160) (c:=38786826240) (lo:=1662073780) (mid:=1662149323) (hi:=1662229793) (u:=75543) (v:=80470) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784000000=1662114043 :=
  positive_midpoint (a:=38783016960) (b:=38784000000) (c:=38784860160) (lo:=1662073780) (mid:=1662114043) (hi:=1662149323) (u:=40263) (v:=35280) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783508480=1662093891 :=
  positive_midpoint (a:=38783016960) (b:=38783508480) (c:=38784000000) (lo:=1662073780) (mid:=1662093891) (hi:=1662114043) (u:=20111) (v:=20152) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783262720=1662083837 :=
  positive_midpoint (a:=38783016960) (b:=38783262720) (c:=38783508480) (lo:=1662073780) (mid:=1662083837) (hi:=1662093891) (u:=10057) (v:=10054) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783139840=1662078839 :=
  positive_midpoint (a:=38783016960) (b:=38783139840) (c:=38783262720) (lo:=1662073780) (mid:=1662078839) (hi:=1662083837) (u:=5059) (v:=4998) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783385600=1662088831 :=
  positive_midpoint (a:=38783262720) (b:=38783385600) (c:=38783508480) (lo:=1662083837) (mid:=1662088831) (hi:=1662093891) (u:=4994) (v:=5060) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783754240=1662103988 :=
  positive_midpoint (a:=38783508480) (b:=38783754240) (c:=38784000000) (lo:=1662093891) (mid:=1662103988) (hi:=1662114043) (u:=10097) (v:=10055) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783631360=1662098928 :=
  positive_midpoint (a:=38783508480) (b:=38783631360) (c:=38783754240) (lo:=1662093891) (mid:=1662098928) (hi:=1662103988) (u:=5037) (v:=5060) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783877120=1662108981 :=
  positive_midpoint (a:=38783754240) (b:=38783877120) (c:=38784000000) (lo:=1662103988) (mid:=1662108981) (hi:=1662114043) (u:=4993) (v:=5062) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784368640=1662129169 :=
  positive_midpoint (a:=38784000000) (b:=38784368640) (c:=38784860160) (lo:=1662114043) (mid:=1662129169) (hi:=1662149323) (u:=15126) (v:=20154) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784193115=1662121993 :=
  positive_midpoint (a:=38784000000) (b:=38784193115) (c:=38784368640) (lo:=1662114043) (mid:=1662121993) (hi:=1662129169) (u:=7950) (v:=7176) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784122880=1662119114 :=
  positive_midpoint (a:=38784000000) (b:=38784122880) (c:=38784193115) (lo:=1662114043) (mid:=1662119114) (hi:=1662121993) (u:=5071) (v:=2879) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784245760=1662124192 :=
  positive_midpoint (a:=38784193115) (b:=38784245760) (c:=38784368640) (lo:=1662121993) (mid:=1662124192) (hi:=1662129169) (u:=2199) (v:=4977) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784614400=1662139298 :=
  positive_midpoint (a:=38784368640) (b:=38784614400) (c:=38784860160) (lo:=1662129169) (mid:=1662139298) (hi:=1662149323) (u:=10129) (v:=10025) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784491520=1662134238 :=
  positive_midpoint (a:=38784368640) (b:=38784491520) (c:=38784614400) (lo:=1662129169) (mid:=1662134238) (hi:=1662139298) (u:=5069) (v:=5060) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784737280=1662144265 :=
  positive_midpoint (a:=38784614400) (b:=38784737280) (c:=38784860160) (lo:=1662139298) (mid:=1662144265) (hi:=1662149323) (u:=4967) (v:=5058) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785843200=1662189397 :=
  positive_midpoint (a:=38784860160) (b:=38785843200) (c:=38786826240) (lo:=1662149323) (mid:=1662189397) (hi:=1662229793) (u:=40074) (v:=40396) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785351680=1662169332 :=
  positive_midpoint (a:=38784860160) (b:=38785351680) (c:=38785843200) (lo:=1662149323) (mid:=1662169332) (hi:=1662189397) (u:=20009) (v:=20065) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785105920=1662159301 :=
  positive_midpoint (a:=38784860160) (b:=38785105920) (c:=38785351680) (lo:=1662149323) (mid:=1662159301) (hi:=1662169332) (u:=9978) (v:=10031) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38784983040=1662154288 :=
  positive_midpoint (a:=38784860160) (b:=38784983040) (c:=38785105920) (lo:=1662149323) (mid:=1662154288) (hi:=1662159301) (u:=4965) (v:=5013) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785228800=1662164272 :=
  positive_midpoint (a:=38785105920) (b:=38785228800) (c:=38785351680) (lo:=1662159301) (mid:=1662164272) (hi:=1662169332) (u:=4971) (v:=5060) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785597440=1662179380 :=
  positive_midpoint (a:=38785351680) (b:=38785597440) (c:=38785843200) (lo:=1662169332) (mid:=1662179380) (hi:=1662189397) (u:=10048) (v:=10017) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785474560=1662174390 :=
  positive_midpoint (a:=38785351680) (b:=38785474560) (c:=38785597440) (lo:=1662169332) (mid:=1662174390) (hi:=1662179380) (u:=5058) (v:=4990) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785720320=1662184356 :=
  positive_midpoint (a:=38785597440) (b:=38785720320) (c:=38785843200) (lo:=1662179380) (mid:=1662184356) (hi:=1662189397) (u:=4976) (v:=5041) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786334720=1662209664 :=
  positive_midpoint (a:=38785843200) (b:=38786334720) (c:=38786826240) (lo:=1662189397) (mid:=1662209664) (hi:=1662229793) (u:=20267) (v:=20129) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786088960=1662199465 :=
  positive_midpoint (a:=38785843200) (b:=38786088960) (c:=38786334720) (lo:=1662189397) (mid:=1662199465) (hi:=1662209664) (u:=10068) (v:=10199) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38785966080=1662194442 :=
  positive_midpoint (a:=38785843200) (b:=38785966080) (c:=38786088960) (lo:=1662189397) (mid:=1662194442) (hi:=1662199465) (u:=5045) (v:=5023) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786211840=1662204570 :=
  positive_midpoint (a:=38786088960) (b:=38786211840) (c:=38786334720) (lo:=1662199465) (mid:=1662204570) (hi:=1662209664) (u:=5105) (v:=5094) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786580480=1662219686 :=
  positive_midpoint (a:=38786334720) (b:=38786580480) (c:=38786826240) (lo:=1662209664) (mid:=1662219686) (hi:=1662229793) (u:=10022) (v:=10107) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786457600=1662214686 :=
  positive_midpoint (a:=38786334720) (b:=38786457600) (c:=38786580480) (lo:=1662209664) (mid:=1662214686) (hi:=1662219686) (u:=5022) (v:=5000) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786703360=1662224746 :=
  positive_midpoint (a:=38786580480) (b:=38786703360) (c:=38786826240) (lo:=1662219686) (mid:=1662224746) (hi:=1662229793) (u:=5060) (v:=5047) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788792320=1662310596 :=
  positive_midpoint (a:=38786826240) (b:=38788792320) (c:=38790635520) (lo:=1662229793) (mid:=1662310596) (hi:=1662386028) (u:=80803) (v:=75432) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787809280=1662270173 :=
  positive_midpoint (a:=38786826240) (b:=38787809280) (c:=38788792320) (lo:=1662229793) (mid:=1662270173) (hi:=1662310596) (u:=40380) (v:=40423) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787317760=1662250034 :=
  positive_midpoint (a:=38786826240) (b:=38787317760) (c:=38787809280) (lo:=1662229793) (mid:=1662250034) (hi:=1662270173) (u:=20241) (v:=20139) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787072000=1662239835 :=
  positive_midpoint (a:=38786826240) (b:=38787072000) (c:=38787317760) (lo:=1662229793) (mid:=1662239835) (hi:=1662250034) (u:=10042) (v:=10199) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38786949120=1662234834 :=
  positive_midpoint (a:=38786826240) (b:=38786949120) (c:=38787072000) (lo:=1662229793) (mid:=1662234834) (hi:=1662239835) (u:=5041) (v:=5001) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787194880=1662244947 :=
  positive_midpoint (a:=38787072000) (b:=38787194880) (c:=38787317760) (lo:=1662239835) (mid:=1662244947) (hi:=1662250034) (u:=5112) (v:=5087) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787563520=1662260100 :=
  positive_midpoint (a:=38787317760) (b:=38787563520) (c:=38787809280) (lo:=1662250034) (mid:=1662260100) (hi:=1662270173) (u:=10066) (v:=10073) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787440640=1662255046 :=
  positive_midpoint (a:=38787317760) (b:=38787440640) (c:=38787563520) (lo:=1662250034) (mid:=1662255046) (hi:=1662260100) (u:=5012) (v:=5054) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787686400=1662265066 :=
  positive_midpoint (a:=38787563520) (b:=38787686400) (c:=38787809280) (lo:=1662260100) (mid:=1662265066) (hi:=1662270173) (u:=4966) (v:=5107) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788300800=1662290395 :=
  positive_midpoint (a:=38787809280) (b:=38788300800) (c:=38788792320) (lo:=1662270173) (mid:=1662290395) (hi:=1662310596) (u:=20222) (v:=20201) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788055040=1662280275 :=
  positive_midpoint (a:=38787809280) (b:=38788055040) (c:=38788300800) (lo:=1662270173) (mid:=1662280275) (hi:=1662290395) (u:=10102) (v:=10120) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38787932160=1662275178 :=
  positive_midpoint (a:=38787809280) (b:=38787932160) (c:=38788055040) (lo:=1662270173) (mid:=1662275178) (hi:=1662280275) (u:=5005) (v:=5097) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788177920=1662285352 :=
  positive_midpoint (a:=38788055040) (b:=38788177920) (c:=38788300800) (lo:=1662280275) (mid:=1662285352) (hi:=1662290395) (u:=5077) (v:=5043) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788546560=1662300517 :=
  positive_midpoint (a:=38788300800) (b:=38788546560) (c:=38788792320) (lo:=1662290395) (mid:=1662300517) (hi:=1662310596) (u:=10122) (v:=10079) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788423680=1662295363 :=
  positive_midpoint (a:=38788300800) (b:=38788423680) (c:=38788546560) (lo:=1662290395) (mid:=1662295363) (hi:=1662300517) (u:=4968) (v:=5154) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788669440=1662305578 :=
  positive_midpoint (a:=38788546560) (b:=38788669440) (c:=38788792320) (lo:=1662300517) (mid:=1662305578) (hi:=1662310596) (u:=5061) (v:=5018) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789775360=1662350971 :=
  positive_midpoint (a:=38788792320) (b:=38789775360) (c:=38790635520) (lo:=1662310596) (mid:=1662350971) (hi:=1662386028) (u:=40375) (v:=35057) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789283840=1662330962 :=
  positive_midpoint (a:=38788792320) (b:=38789283840) (c:=38789775360) (lo:=1662310596) (mid:=1662330962) (hi:=1662350971) (u:=20366) (v:=20009) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789038080=1662320779 :=
  positive_midpoint (a:=38788792320) (b:=38789038080) (c:=38789283840) (lo:=1662310596) (mid:=1662320779) (hi:=1662330962) (u:=10183) (v:=10183) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38788915200=1662315627 :=
  positive_midpoint (a:=38788792320) (b:=38788915200) (c:=38789038080) (lo:=1662310596) (mid:=1662315627) (hi:=1662320779) (u:=5031) (v:=5152) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789160960=1662325844 :=
  positive_midpoint (a:=38789038080) (b:=38789160960) (c:=38789283840) (lo:=1662320779) (mid:=1662325844) (hi:=1662330962) (u:=5065) (v:=5118) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789529600=1662340997 :=
  positive_midpoint (a:=38789283840) (b:=38789529600) (c:=38789775360) (lo:=1662330962) (mid:=1662340997) (hi:=1662350971) (u:=10035) (v:=9974) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789406720=1662336016 :=
  positive_midpoint (a:=38789283840) (b:=38789406720) (c:=38789529600) (lo:=1662330962) (mid:=1662336016) (hi:=1662340997) (u:=5054) (v:=4981) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789652480=1662345951 :=
  positive_midpoint (a:=38789529600) (b:=38789652480) (c:=38789775360) (lo:=1662340997) (mid:=1662345951) (hi:=1662350971) (u:=4954) (v:=5020) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38790210903=1662368697 :=
  positive_midpoint (a:=38789775360) (b:=38790210903) (c:=38790635520) (lo:=1662350971) (mid:=1662368697) (hi:=1662386028) (u:=17726) (v:=17331) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38790021120=1662361036 :=
  positive_midpoint (a:=38789775360) (b:=38790021120) (c:=38790210903) (lo:=1662350971) (mid:=1662361036) (hi:=1662368697) (u:=10065) (v:=7661) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38789898240=1662356001 :=
  positive_midpoint (a:=38789775360) (b:=38789898240) (c:=38790021120) (lo:=1662350971) (mid:=1662356001) (hi:=1662361036) (u:=5030) (v:=5035) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38790144000=1662365994 :=
  positive_midpoint (a:=38790021120) (b:=38790144000) (c:=38790210903) (lo:=1662361036) (mid:=1662365994) (hi:=1662368697) (u:=4958) (v:=2703) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38790389760=1662375845 :=
  positive_midpoint (a:=38790210903) (b:=38790389760) (c:=38790635520) (lo:=1662368697) (mid:=1662375845) (hi:=1662386028) (u:=7148) (v:=10183) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38790266880=1662370978 :=
  positive_midpoint (a:=38790210903) (b:=38790266880) (c:=38790389760) (lo:=1662368697) (mid:=1662370978) (hi:=1662375845) (u:=2281) (v:=4867) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38790512640=1662380948 :=
  positive_midpoint (a:=38790389760) (b:=38790512640) (c:=38790635520) (lo:=1662375845) (mid:=1662380948) (hi:=1662386028) (u:=5103) (v:=5080) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank257837FromCounts (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : (38784193114:ℕ).primeCounting=1662121993 := c10 h0 h1
theorem rank257797FromCounts (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : (38790210902:ℕ).primeCounting=1662368697 := c60 h0 h1
end ConfirmedCensus38783016960To39286333440
