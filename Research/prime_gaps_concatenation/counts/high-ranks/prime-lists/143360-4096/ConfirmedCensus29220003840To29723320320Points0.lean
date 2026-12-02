module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c32 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223445386=1267800095 :=
  positive_midpoint (a:=29220003840) (b:=29223445386) (c:=29227130880) (lo:=1267657562) (mid:=1267800095) (hi:=1267952947) (u:=142533) (v:=152852) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221847040=1267733988 :=
  positive_midpoint (a:=29220003840) (b:=29221847040) (c:=29223445386) (lo:=1267657562) (mid:=1267733988) (hi:=1267800095) (u:=76426) (v:=66107) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220986880=1267698280 :=
  positive_midpoint (a:=29220003840) (b:=29220986880) (c:=29221847040) (lo:=1267657562) (mid:=1267698280) (hi:=1267733988) (u:=40718) (v:=35708) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220495360=1267677994 :=
  positive_midpoint (a:=29220003840) (b:=29220495360) (c:=29220986880) (lo:=1267657562) (mid:=1267677994) (hi:=1267698280) (u:=20432) (v:=20286) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220249600=1267667693 :=
  positive_midpoint (a:=29220003840) (b:=29220249600) (c:=29220495360) (lo:=1267657562) (mid:=1267667693) (hi:=1267677994) (u:=10131) (v:=10301) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220126720=1267662664 :=
  positive_midpoint (a:=29220003840) (b:=29220126720) (c:=29220249600) (lo:=1267657562) (mid:=1267662664) (hi:=1267667693) (u:=5102) (v:=5029) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220372480=1267672845 :=
  positive_midpoint (a:=29220249600) (b:=29220372480) (c:=29220495360) (lo:=1267667693) (mid:=1267672845) (hi:=1267677994) (u:=5152) (v:=5149) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220741120=1267688097 :=
  positive_midpoint (a:=29220495360) (b:=29220741120) (c:=29220986880) (lo:=1267677994) (mid:=1267688097) (hi:=1267698280) (u:=10103) (v:=10183) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220618240=1267683032 :=
  positive_midpoint (a:=29220495360) (b:=29220618240) (c:=29220741120) (lo:=1267677994) (mid:=1267683032) (hi:=1267688097) (u:=5038) (v:=5065) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29220864000=1267693152 :=
  positive_midpoint (a:=29220741120) (b:=29220864000) (c:=29220986880) (lo:=1267688097) (mid:=1267693152) (hi:=1267698280) (u:=5055) (v:=5128) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221478400=1267718710 :=
  positive_midpoint (a:=29220986880) (b:=29221478400) (c:=29221847040) (lo:=1267698280) (mid:=1267718710) (hi:=1267733988) (u:=20430) (v:=15278) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221232640=1267708526 :=
  positive_midpoint (a:=29220986880) (b:=29221232640) (c:=29221478400) (lo:=1267698280) (mid:=1267708526) (hi:=1267718710) (u:=10246) (v:=10184) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221109760=1267703452 :=
  positive_midpoint (a:=29220986880) (b:=29221109760) (c:=29221232640) (lo:=1267698280) (mid:=1267703452) (hi:=1267708526) (u:=5172) (v:=5074) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221355520=1267713601 :=
  positive_midpoint (a:=29221232640) (b:=29221355520) (c:=29221478400) (lo:=1267708526) (mid:=1267713601) (hi:=1267718710) (u:=5075) (v:=5109) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221724160=1267728943 :=
  positive_midpoint (a:=29221478400) (b:=29221724160) (c:=29221847040) (lo:=1267718710) (mid:=1267728943) (hi:=1267733988) (u:=10233) (v:=5045) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221601280=1267723798 :=
  positive_midpoint (a:=29221478400) (b:=29221601280) (c:=29221724160) (lo:=1267718710) (mid:=1267723798) (hi:=1267728943) (u:=5088) (v:=5145) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221737467=1267729476 :=
  positive_midpoint (a:=29221724160) (b:=29221737467) (c:=29221847040) (lo:=1267728943) (mid:=1267729476) (hi:=1267733988) (u:=533) (v:=4512) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222707200=1267769631 :=
  positive_midpoint (a:=29221847040) (b:=29222707200) (c:=29223445386) (lo:=1267733988) (mid:=1267769631) (hi:=1267800095) (u:=35643) (v:=30464) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222338560=1267754435 :=
  positive_midpoint (a:=29221847040) (b:=29222338560) (c:=29222707200) (lo:=1267733988) (mid:=1267754435) (hi:=1267769631) (u:=20447) (v:=15196) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222092800=1267744263 :=
  positive_midpoint (a:=29221847040) (b:=29222092800) (c:=29222338560) (lo:=1267733988) (mid:=1267744263) (hi:=1267754435) (u:=10275) (v:=10172) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29221969920=1267739092 :=
  positive_midpoint (a:=29221847040) (b:=29221969920) (c:=29222092800) (lo:=1267733988) (mid:=1267739092) (hi:=1267744263) (u:=5104) (v:=5171) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222215680=1267749377 :=
  positive_midpoint (a:=29222092800) (b:=29222215680) (c:=29222338560) (lo:=1267744263) (mid:=1267749377) (hi:=1267754435) (u:=5114) (v:=5058) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222461440=1267759548 :=
  positive_midpoint (a:=29222338560) (b:=29222461440) (c:=29222707200) (lo:=1267754435) (mid:=1267759548) (hi:=1267769631) (u:=5113) (v:=10083) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222420610=1267757841 :=
  positive_midpoint (a:=29222338560) (b:=29222420610) (c:=29222461440) (lo:=1267754435) (mid:=1267757841) (hi:=1267759548) (u:=3406) (v:=1707) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222584320=1267764583 :=
  positive_midpoint (a:=29222461440) (b:=29222584320) (c:=29222707200) (lo:=1267759548) (mid:=1267764583) (hi:=1267769631) (u:=5035) (v:=5048) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223075840=1267784822 :=
  positive_midpoint (a:=29222707200) (b:=29223075840) (c:=29223445386) (lo:=1267769631) (mid:=1267784822) (hi:=1267800095) (u:=15191) (v:=15273) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222932989=1267778945 :=
  positive_midpoint (a:=29222707200) (b:=29222932989) (c:=29223075840) (lo:=1267769631) (mid:=1267778945) (hi:=1267784822) (u:=9314) (v:=5877) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222830080=1267774721 :=
  positive_midpoint (a:=29222707200) (b:=29222830080) (c:=29222932989) (lo:=1267769631) (mid:=1267774721) (hi:=1267778945) (u:=5090) (v:=4224) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29222952960=1267779722 :=
  positive_midpoint (a:=29222932989) (b:=29222952960) (c:=29223075840) (lo:=1267778945) (mid:=1267779722) (hi:=1267784822) (u:=777) (v:=5100) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223321600=1267795008 :=
  positive_midpoint (a:=29223075840) (b:=29223321600) (c:=29223445386) (lo:=1267784822) (mid:=1267795008) (hi:=1267800095) (u:=10186) (v:=5087) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223198720=1267789988 :=
  positive_midpoint (a:=29223075840) (b:=29223198720) (c:=29223321600) (lo:=1267784822) (mid:=1267789988) (hi:=1267795008) (u:=5166) (v:=5020) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223444480=1267800059 :=
  positive_midpoint (a:=29223321600) (b:=29223444480) (c:=29223445386) (lo:=1267795008) (mid:=1267800059) (hi:=1267800095) (u:=5051) (v:=36) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225164800=1267871349 :=
  positive_midpoint (a:=29223445386) (b:=29225164800) (c:=29227130880) (lo:=1267800095) (mid:=1267871349) (hi:=1267952947) (u:=71254) (v:=81598) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224304640=1267835690 :=
  positive_midpoint (a:=29223445386) (b:=29224304640) (c:=29225164800) (lo:=1267800095) (mid:=1267835690) (hi:=1267871349) (u:=35595) (v:=35659) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223813120=1267815345 :=
  positive_midpoint (a:=29223445386) (b:=29223813120) (c:=29224304640) (lo:=1267800095) (mid:=1267815345) (hi:=1267835690) (u:=15250) (v:=20345) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223690240=1267810342 :=
  positive_midpoint (a:=29223445386) (b:=29223690240) (c:=29223813120) (lo:=1267800095) (mid:=1267810342) (hi:=1267815345) (u:=10247) (v:=5003) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223567360=1267805197 :=
  positive_midpoint (a:=29223445386) (b:=29223567360) (c:=29223690240) (lo:=1267800095) (mid:=1267805197) (hi:=1267810342) (u:=5102) (v:=5145) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223786994=1267814242 :=
  positive_midpoint (a:=29223690240) (b:=29223786994) (c:=29223813120) (lo:=1267810342) (mid:=1267814242) (hi:=1267815345) (u:=3900) (v:=1103) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224058880=1267825545 :=
  positive_midpoint (a:=29223813120) (b:=29224058880) (c:=29224304640) (lo:=1267815345) (mid:=1267825545) (hi:=1267835690) (u:=10200) (v:=10145) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29223936000=1267820485 :=
  positive_midpoint (a:=29223813120) (b:=29223936000) (c:=29224058880) (lo:=1267815345) (mid:=1267820485) (hi:=1267825545) (u:=5140) (v:=5060) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224181760=1267830657 :=
  positive_midpoint (a:=29224058880) (b:=29224181760) (c:=29224304640) (lo:=1267825545) (mid:=1267830657) (hi:=1267835690) (u:=5112) (v:=5033) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224673280=1267851029 :=
  positive_midpoint (a:=29224304640) (b:=29224673280) (c:=29225164800) (lo:=1267835690) (mid:=1267851029) (hi:=1267871349) (u:=15339) (v:=20320) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224470234=1267842536 :=
  positive_midpoint (a:=29224304640) (b:=29224470234) (c:=29224673280) (lo:=1267835690) (mid:=1267842536) (hi:=1267851029) (u:=6846) (v:=8493) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224427520=1267840731 :=
  positive_midpoint (a:=29224304640) (b:=29224427520) (c:=29224470234) (lo:=1267835690) (mid:=1267840731) (hi:=1267842536) (u:=5041) (v:=1805) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224550400=1267845873 :=
  positive_midpoint (a:=29224470234) (b:=29224550400) (c:=29224673280) (lo:=1267842536) (mid:=1267845873) (hi:=1267851029) (u:=3337) (v:=5156) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224919040=1267861138 :=
  positive_midpoint (a:=29224673280) (b:=29224919040) (c:=29225164800) (lo:=1267851029) (mid:=1267861138) (hi:=1267871349) (u:=10109) (v:=10211) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29224796160=1267856071 :=
  positive_midpoint (a:=29224673280) (b:=29224796160) (c:=29224919040) (lo:=1267851029) (mid:=1267856071) (hi:=1267861138) (u:=5042) (v:=5067) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225041920=1267866310 :=
  positive_midpoint (a:=29224919040) (b:=29225041920) (c:=29225164800) (lo:=1267861138) (mid:=1267866310) (hi:=1267871349) (u:=5172) (v:=5039) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226147840=1267912301 :=
  positive_midpoint (a:=29225164800) (b:=29226147840) (c:=29227130880) (lo:=1267871349) (mid:=1267912301) (hi:=1267952947) (u:=40952) (v:=40646) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225656320=1267891947 :=
  positive_midpoint (a:=29225164800) (b:=29225656320) (c:=29226147840) (lo:=1267871349) (mid:=1267891947) (hi:=1267912301) (u:=20598) (v:=20354) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225410560=1267881640 :=
  positive_midpoint (a:=29225164800) (b:=29225410560) (c:=29225656320) (lo:=1267871349) (mid:=1267881640) (hi:=1267891947) (u:=10291) (v:=10307) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225287680=1267876520 :=
  positive_midpoint (a:=29225164800) (b:=29225287680) (c:=29225410560) (lo:=1267871349) (mid:=1267876520) (hi:=1267881640) (u:=5171) (v:=5120) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225533440=1267886771 :=
  positive_midpoint (a:=29225410560) (b:=29225533440) (c:=29225656320) (lo:=1267881640) (mid:=1267886771) (hi:=1267891947) (u:=5131) (v:=5176) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225902080=1267902136 :=
  positive_midpoint (a:=29225656320) (b:=29225902080) (c:=29226147840) (lo:=1267891947) (mid:=1267902136) (hi:=1267912301) (u:=10189) (v:=10165) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29225779200=1267897066 :=
  positive_midpoint (a:=29225656320) (b:=29225779200) (c:=29225902080) (lo:=1267891947) (mid:=1267897066) (hi:=1267902136) (u:=5119) (v:=5070) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226024960=1267907259 :=
  positive_midpoint (a:=29225902080) (b:=29226024960) (c:=29226147840) (lo:=1267902136) (mid:=1267907259) (hi:=1267912301) (u:=5123) (v:=5042) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226639360=1267932580 :=
  positive_midpoint (a:=29226147840) (b:=29226639360) (c:=29227130880) (lo:=1267912301) (mid:=1267932580) (hi:=1267952947) (u:=20279) (v:=20367) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226393600=1267922424 :=
  positive_midpoint (a:=29226147840) (b:=29226393600) (c:=29226639360) (lo:=1267912301) (mid:=1267922424) (hi:=1267932580) (u:=10123) (v:=10156) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226270720=1267917415 :=
  positive_midpoint (a:=29226147840) (b:=29226270720) (c:=29226393600) (lo:=1267912301) (mid:=1267917415) (hi:=1267922424) (u:=5114) (v:=5009) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226516480=1267927481 :=
  positive_midpoint (a:=29226393600) (b:=29226516480) (c:=29226639360) (lo:=1267922424) (mid:=1267927481) (hi:=1267932580) (u:=5057) (v:=5099) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226885120=1267942839 :=
  positive_midpoint (a:=29226639360) (b:=29226885120) (c:=29227130880) (lo:=1267932580) (mid:=1267942839) (hi:=1267952947) (u:=10259) (v:=10108) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29226762240=1267937741 :=
  positive_midpoint (a:=29226639360) (b:=29226762240) (c:=29226885120) (lo:=1267932580) (mid:=1267937741) (hi:=1267942839) (u:=5161) (v:=5098) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29227008000=1267947895 :=
  positive_midpoint (a:=29226885120) (b:=29227008000) (c:=29227130880) (lo:=1267942839) (mid:=1267947895) (hi:=1267952947) (u:=5056) (v:=5052) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank342211FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29221737466:ℕ).primeCounting=1267729476 := c15 h0 h1
theorem rank342203FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29222420609:ℕ).primeCounting=1267757841 := c21 h0 h1
theorem rank342197FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29222932988:ℕ).primeCounting=1267778945 := c26 h0 h1
theorem rank342191FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29223445385:ℕ).primeCounting=1267800095 := c32 h0 h1
theorem rank342187FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29223786993:ℕ).primeCounting=1267814242 := c35 h0 h1
theorem rank342179FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29224470233:ℕ).primeCounting=1267842536 := c42 h0 h1
end ConfirmedCensus29220003840To29723320320
