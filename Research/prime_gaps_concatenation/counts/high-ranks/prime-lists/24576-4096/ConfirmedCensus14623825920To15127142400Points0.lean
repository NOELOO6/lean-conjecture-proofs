module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14623825920To15127142400Boundaries
import ConfirmedCensus14623825920To15127142400Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14623825920To15127142400
theorem c32 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626319477=654223795 :=
  positive_midpoint (a:=14623825920) (b:=14626319477) (c:=14629143888) (lo:=654117226) (mid:=654223795) (hi:=654344838) (u:=106569) (v:=121043) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625177600=654175079 :=
  positive_midpoint (a:=14623825920) (b:=14625177600) (c:=14626319477) (lo:=654117226) (mid:=654175079) (hi:=654223795) (u:=57853) (v:=48716) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624522693=654147029 :=
  positive_midpoint (a:=14623825920) (b:=14624522693) (c:=14625177600) (lo:=654117226) (mid:=654147029) (hi:=654175079) (u:=29803) (v:=28050) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624194560=654132951 :=
  positive_midpoint (a:=14623825920) (b:=14624194560) (c:=14624522693) (lo:=654117226) (mid:=654132951) (hi:=654147029) (u:=15725) (v:=14078) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624009407=654125042 :=
  positive_midpoint (a:=14623825920) (b:=14624009407) (c:=14624194560) (lo:=654117226) (mid:=654125042) (hi:=654132951) (u:=7816) (v:=7909) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14623948800=654122454 :=
  positive_midpoint (a:=14623825920) (b:=14623948800) (c:=14624009407) (lo:=654117226) (mid:=654122454) (hi:=654125042) (u:=5228) (v:=2588) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624071680=654127745 :=
  positive_midpoint (a:=14624009407) (b:=14624071680) (c:=14624194560) (lo:=654125042) (mid:=654127745) (hi:=654132951) (u:=2703) (v:=5206) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624394368=654141491 :=
  positive_midpoint (a:=14624194560) (b:=14624394368) (c:=14624522693) (lo:=654132951) (mid:=654141491) (hi:=654147029) (u:=8540) (v:=5538) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624317440=654138192 :=
  positive_midpoint (a:=14624194560) (b:=14624317440) (c:=14624394368) (lo:=654132951) (mid:=654138192) (hi:=654141491) (u:=5241) (v:=3299) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624440320=654143486 :=
  positive_midpoint (a:=14624394368) (b:=14624440320) (c:=14624522693) (lo:=654141491) (mid:=654143486) (hi:=654147029) (u:=1995) (v:=3543) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624808960=654159226 :=
  positive_midpoint (a:=14624522693) (b:=14624808960) (c:=14625177600) (lo:=654147029) (mid:=654159226) (hi:=654175079) (u:=12197) (v:=15853) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624651020=654152493 :=
  positive_midpoint (a:=14624522693) (b:=14624651020) (c:=14624808960) (lo:=654147029) (mid:=654152493) (hi:=654159226) (u:=5464) (v:=6733) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624563200=654148769 :=
  positive_midpoint (a:=14624522693) (b:=14624563200) (c:=14624651020) (lo:=654147029) (mid:=654148769) (hi:=654152493) (u:=1740) (v:=3724) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624686080=654153968 :=
  positive_midpoint (a:=14624651020) (b:=14624686080) (c:=14624808960) (lo:=654152493) (mid:=654153968) (hi:=654159226) (u:=1475) (v:=5258) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625036015=654169020 :=
  positive_midpoint (a:=14624808960) (b:=14625036015) (c:=14625177600) (lo:=654159226) (mid:=654169020) (hi:=654175079) (u:=9794) (v:=6059) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14624931840=654164534 :=
  positive_midpoint (a:=14624808960) (b:=14624931840) (c:=14625036015) (lo:=654159226) (mid:=654164534) (hi:=654169020) (u:=5308) (v:=4486) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625054720=654169817 :=
  positive_midpoint (a:=14625036015) (b:=14625054720) (c:=14625177600) (lo:=654169020) (mid:=654169817) (hi:=654175079) (u:=797) (v:=5262) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625792000=654201162 :=
  positive_midpoint (a:=14625177600) (b:=14625792000) (c:=14626319477) (lo:=654175079) (mid:=654201162) (hi:=654223795) (u:=26083) (v:=22633) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625506591=654189092 :=
  positive_midpoint (a:=14625177600) (b:=14625506591) (c:=14625792000) (lo:=654175079) (mid:=654189092) (hi:=654201162) (u:=14013) (v:=12070) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625300480=654180295 :=
  positive_midpoint (a:=14625177600) (b:=14625300480) (c:=14625506591) (lo:=654175079) (mid:=654180295) (hi:=654189092) (u:=5216) (v:=8797) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625292689=654179978 :=
  positive_midpoint (a:=14625177600) (b:=14625292689) (c:=14625300480) (lo:=654175079) (mid:=654179978) (hi:=654180295) (u:=4899) (v:=317) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625423360=654185583 :=
  positive_midpoint (a:=14625300480) (b:=14625423360) (c:=14625506591) (lo:=654180295) (mid:=654185583) (hi:=654189092) (u:=5288) (v:=3509) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625634936=654194537 :=
  positive_midpoint (a:=14625506591) (b:=14625634936) (c:=14625792000) (lo:=654189092) (mid:=654194537) (hi:=654201162) (u:=5445) (v:=6625) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625546240=654190759 :=
  positive_midpoint (a:=14625506591) (b:=14625546240) (c:=14625634936) (lo:=654189092) (mid:=654190759) (hi:=654194537) (u:=1667) (v:=3778) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625669120=654195986 :=
  positive_midpoint (a:=14625634936) (b:=14625669120) (c:=14625792000) (lo:=654194537) (mid:=654195986) (hi:=654201162) (u:=1449) (v:=5176) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626037760=654211701 :=
  positive_midpoint (a:=14625792000) (b:=14626037760) (c:=14626319477) (lo:=654201162) (mid:=654211701) (hi:=654223795) (u:=10539) (v:=12094) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625914880=654206430 :=
  positive_midpoint (a:=14625792000) (b:=14625914880) (c:=14626037760) (lo:=654201162) (mid:=654206430) (hi:=654211701) (u:=5268) (v:=5271) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14625891631=654205424 :=
  positive_midpoint (a:=14625792000) (b:=14625891631) (c:=14625914880) (lo:=654201162) (mid:=654205424) (hi:=654206430) (u:=4262) (v:=1006) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626019983=654210946 :=
  positive_midpoint (a:=14625914880) (b:=14626019983) (c:=14626037760) (lo:=654206430) (mid:=654210946) (hi:=654211701) (u:=4516) (v:=755) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626276692=654221956 :=
  positive_midpoint (a:=14626037760) (b:=14626276692) (c:=14626319477) (lo:=654211701) (mid:=654221956) (hi:=654223795) (u:=10255) (v:=1839) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626160640=654216997 :=
  positive_midpoint (a:=14626037760) (b:=14626160640) (c:=14626276692) (lo:=654211701) (mid:=654216997) (hi:=654221956) (u:=5296) (v:=4959) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626283520=654222259 :=
  positive_midpoint (a:=14626276692) (b:=14626283520) (c:=14626319477) (lo:=654221956) (mid:=654222259) (hi:=654223795) (u:=303) (v:=1536) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627635200=654280234 :=
  positive_midpoint (a:=14626319477) (b:=14627635200) (c:=14629143888) (lo:=654223795) (mid:=654280234) (hi:=654344838) (u:=56439) (v:=64604) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626897920=654248564 :=
  positive_midpoint (a:=14626319477) (b:=14626897920) (c:=14627635200) (lo:=654223795) (mid:=654248564) (hi:=654280234) (u:=24769) (v:=31670) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626576197=654234824 :=
  positive_midpoint (a:=14626319477) (b:=14626576197) (c:=14626897920) (lo:=654223795) (mid:=654234824) (hi:=654248564) (u:=11029) (v:=13740) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626447836=654229269 :=
  positive_midpoint (a:=14626319477) (b:=14626447836) (c:=14626576197) (lo:=654223795) (mid:=654229269) (hi:=654234824) (u:=5474) (v:=5555) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626406400=654227499 :=
  positive_midpoint (a:=14626319477) (b:=14626406400) (c:=14626447836) (lo:=654223795) (mid:=654227499) (hi:=654229269) (u:=3704) (v:=1770) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626529280=654232781 :=
  positive_midpoint (a:=14626447836) (b:=14626529280) (c:=14626576197) (lo:=654229269) (mid:=654232781) (hi:=654234824) (u:=3512) (v:=2043) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626704560=654240283 :=
  positive_midpoint (a:=14626576197) (b:=14626704560) (c:=14626897920) (lo:=654234824) (mid:=654240283) (hi:=654248564) (u:=5459) (v:=8281) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626652160=654238036 :=
  positive_midpoint (a:=14626576197) (b:=14626652160) (c:=14626704560) (lo:=654234824) (mid:=654238036) (hi:=654240283) (u:=3212) (v:=2247) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14626775040=654243321 :=
  positive_midpoint (a:=14626704560) (b:=14626775040) (c:=14626897920) (lo:=654240283) (mid:=654243321) (hi:=654248564) (u:=3038) (v:=5243) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627303618=654265967 :=
  positive_midpoint (a:=14626897920) (b:=14627303618) (c:=14627635200) (lo:=654248564) (mid:=654265967) (hi:=654280234) (u:=17403) (v:=14267) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627143680=654259105 :=
  positive_midpoint (a:=14626897920) (b:=14627143680) (c:=14627303618) (lo:=654248564) (mid:=654259105) (hi:=654265967) (u:=10541) (v:=6862) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627020800=654253845 :=
  positive_midpoint (a:=14626897920) (b:=14627020800) (c:=14627143680) (lo:=654248564) (mid:=654253845) (hi:=654259105) (u:=5281) (v:=5260) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627266560=654264356 :=
  positive_midpoint (a:=14627143680) (b:=14627266560) (c:=14627303618) (lo:=654259105) (mid:=654264356) (hi:=654265967) (u:=5251) (v:=1611) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627389440=654269691 :=
  positive_midpoint (a:=14627303618) (b:=14627389440) (c:=14627635200) (lo:=654265967) (mid:=654269691) (hi:=654280234) (u:=3724) (v:=10543) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627346410=654267854 :=
  positive_midpoint (a:=14627303618) (b:=14627346410) (c:=14627389440) (lo:=654265967) (mid:=654267854) (hi:=654269691) (u:=1887) (v:=1837) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627512320=654274996 :=
  positive_midpoint (a:=14627389440) (b:=14627512320) (c:=14627635200) (lo:=654269691) (mid:=654274996) (hi:=654280234) (u:=5305) (v:=5238) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628495360=654317010 :=
  positive_midpoint (a:=14627635200) (b:=14628495360) (c:=14629143888) (lo:=654280234) (mid:=654317010) (hi:=654344838) (u:=36776) (v:=27828) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628126720=654301173 :=
  positive_midpoint (a:=14627635200) (b:=14628126720) (c:=14628495360) (lo:=654280234) (mid:=654301173) (hi:=654317010) (u:=20939) (v:=15837) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627880960=654290708 :=
  positive_midpoint (a:=14627635200) (b:=14627880960) (c:=14628126720) (lo:=654280234) (mid:=654290708) (hi:=654301173) (u:=10474) (v:=10465) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14627758080=654285536 :=
  positive_midpoint (a:=14627635200) (b:=14627758080) (c:=14627880960) (lo:=654280234) (mid:=654285536) (hi:=654290708) (u:=5302) (v:=5172) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628003840=654295925 :=
  positive_midpoint (a:=14627880960) (b:=14628003840) (c:=14628126720) (lo:=654290708) (mid:=654295925) (hi:=654301173) (u:=5217) (v:=5248) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628372480=654311719 :=
  positive_midpoint (a:=14628126720) (b:=14628372480) (c:=14628495360) (lo:=654301173) (mid:=654311719) (hi:=654317010) (u:=10546) (v:=5291) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628249600=654306477 :=
  positive_midpoint (a:=14628126720) (b:=14628249600) (c:=14628372480) (lo:=654301173) (mid:=654306477) (hi:=654311719) (u:=5304) (v:=5242) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628373486=654311759 :=
  positive_midpoint (a:=14628372480) (b:=14628373486) (c:=14628495360) (lo:=654311719) (mid:=654311759) (hi:=654317010) (u:=40) (v:=5251) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628741120=654327521 :=
  positive_midpoint (a:=14628495360) (b:=14628741120) (c:=14629143888) (lo:=654317010) (mid:=654327521) (hi:=654344838) (u:=10511) (v:=17317) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628618240=654322263 :=
  positive_midpoint (a:=14628495360) (b:=14628618240) (c:=14628741120) (lo:=654317010) (mid:=654322263) (hi:=654327521) (u:=5253) (v:=5258) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628501881=654317269 :=
  positive_midpoint (a:=14628495360) (b:=14628501881) (c:=14628618240) (lo:=654317010) (mid:=654317269) (hi:=654322263) (u:=259) (v:=4994) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628630278=654322759 :=
  positive_midpoint (a:=14628618240) (b:=14628630278) (c:=14628741120) (lo:=654322263) (mid:=654322759) (hi:=654327521) (u:=496) (v:=4762) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628986880=654338136 :=
  positive_midpoint (a:=14628741120) (b:=14628986880) (c:=14629143888) (lo:=654327521) (mid:=654338136) (hi:=654344838) (u:=10615) (v:=6702) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14628864000=654332792 :=
  positive_midpoint (a:=14628741120) (b:=14628864000) (c:=14628986880) (lo:=654327521) (mid:=654332792) (hi:=654338136) (u:=5271) (v:=5344) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14629109760=654343395 :=
  positive_midpoint (a:=14628986880) (b:=14629109760) (c:=14629143888) (lo:=654338136) (mid:=654343395) (hi:=654344838) (u:=5259) (v:=1443) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank683807FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14624009406:ℕ).primeCounting=654125042 := c2 h0 h1
theorem rank683789FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14624394367:ℕ).primeCounting=654141491 := c6 h0 h1
theorem rank683783FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14624522692:ℕ).primeCounting=654147029 := c8 h0 h1
theorem rank683777FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14624651019:ℕ).primeCounting=654152493 := c10 h0 h1
theorem rank683759FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14625036014:ℕ).primeCounting=654169020 := c14 h0 h1
theorem rank683747FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14625292688:ℕ).primeCounting=654179978 := c17 h0 h1
theorem rank683737FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14625506590:ℕ).primeCounting=654189092 := c20 h0 h1
theorem rank683731FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14625634935:ℕ).primeCounting=654194537 := c22 h0 h1
theorem rank683719FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14625891630:ℕ).primeCounting=654205424 := c25 h0 h1
theorem rank683713FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14626019982:ℕ).primeCounting=654210946 := c27 h0 h1
theorem rank683701FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14626276691:ℕ).primeCounting=654221956 := c30 h0 h1
theorem rank683699FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14626319476:ℕ).primeCounting=654223795 := c32 h0 h1
theorem rank683693FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14626447835:ℕ).primeCounting=654229269 := c34 h0 h1
theorem rank683687FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14626576196:ℕ).primeCounting=654234824 := c36 h0 h1
theorem rank683681FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14626704559:ℕ).primeCounting=654240283 := c38 h0 h1
theorem rank683653FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14627303617:ℕ).primeCounting=654265967 := c44 h0 h1
theorem rank683651FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14627346409:ℕ).primeCounting=654267854 := c45 h0 h1
theorem rank683603FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14628373485:ℕ).primeCounting=654311759 := c55 h0 h1
theorem rank683597FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14628501880:ℕ).primeCounting=654317269 := c57 h0 h1
theorem rank683591FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14628630277:ℕ).primeCounting=654322759 := c59 h0 h1
end ConfirmedCensus14623825920To15127142400
