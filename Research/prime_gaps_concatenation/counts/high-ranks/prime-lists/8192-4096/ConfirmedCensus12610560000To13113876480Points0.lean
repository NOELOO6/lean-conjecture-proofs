module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c32 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613187593=567949532 :=
  positive_midpoint (a:=12610560000) (b:=12613187593) (c:=12615598080) (lo:=567836508) (mid:=567949532) (hi:=568052970) (u:=113024) (v:=103438) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611788800=567889293 :=
  positive_midpoint (a:=12610560000) (b:=12611788800) (c:=12613187593) (lo:=567836508) (mid:=567889293) (hi:=567949532) (u:=52785) (v:=60239) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611174400=567862852 :=
  positive_midpoint (a:=12610560000) (b:=12611174400) (c:=12611788800) (lo:=567836508) (mid:=567862852) (hi:=567889293) (u:=26344) (v:=26441) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12610805760=567846943 :=
  positive_midpoint (a:=12610560000) (b:=12610805760) (c:=12611174400) (lo:=567836508) (mid:=567846943) (hi:=567862852) (u:=10435) (v:=15909) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12610682880=567841779 :=
  positive_midpoint (a:=12610560000) (b:=12610682880) (c:=12610805760) (lo:=567836508) (mid:=567841779) (hi:=567846943) (u:=5271) (v:=5164) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12610610821=567838664 :=
  positive_midpoint (a:=12610560000) (b:=12610610821) (c:=12610682880) (lo:=567836508) (mid:=567838664) (hi:=567841779) (u:=2156) (v:=3115) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12610769850=567845405 :=
  positive_midpoint (a:=12610682880) (b:=12610769850) (c:=12610805760) (lo:=567841779) (mid:=567845405) (hi:=567846943) (u:=3626) (v:=1538) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12610992498=567855027 :=
  positive_midpoint (a:=12610805760) (b:=12610992498) (c:=12611174400) (lo:=567846943) (mid:=567855027) (hi:=567862852) (u:=8084) (v:=7825) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12610928640=567852267 :=
  positive_midpoint (a:=12610805760) (b:=12610928640) (c:=12610992498) (lo:=567846943) (mid:=567852267) (hi:=567855027) (u:=5324) (v:=2760) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611051520=567857524 :=
  positive_midpoint (a:=12610992498) (b:=12611051520) (c:=12611174400) (lo:=567855027) (mid:=567857524) (hi:=567862852) (u:=2497) (v:=5328) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611469628=567875589 :=
  positive_midpoint (a:=12611174400) (b:=12611469628) (c:=12611788800) (lo:=567862852) (mid:=567875589) (hi:=567889293) (u:=12737) (v:=13704) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611297280=567868139 :=
  positive_midpoint (a:=12611174400) (b:=12611297280) (c:=12611469628) (lo:=567862852) (mid:=567868139) (hi:=567875589) (u:=5287) (v:=7450) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611278772=567867335 :=
  positive_midpoint (a:=12611174400) (b:=12611278772) (c:=12611297280) (lo:=567862852) (mid:=567867335) (hi:=567868139) (u:=4483) (v:=804) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611420160=567873434 :=
  positive_midpoint (a:=12611297280) (b:=12611420160) (c:=12611469628) (lo:=567868139) (mid:=567873434) (hi:=567875589) (u:=5295) (v:=2155) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611628679=567882364 :=
  positive_midpoint (a:=12611469628) (b:=12611628679) (c:=12611788800) (lo:=567875589) (mid:=567882364) (hi:=567889293) (u:=6775) (v:=6929) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611543040=567878703 :=
  positive_midpoint (a:=12611469628) (b:=12611543040) (c:=12611628679) (lo:=567875589) (mid:=567878703) (hi:=567882364) (u:=3114) (v:=3661) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611665920=567883951 :=
  positive_midpoint (a:=12611628679) (b:=12611665920) (c:=12611788800) (lo:=567882364) (mid:=567883951) (hi:=567889293) (u:=1587) (v:=5342) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612392180=567915307 :=
  positive_midpoint (a:=12611788800) (b:=12612392180) (c:=12613187593) (lo:=567889293) (mid:=567915307) (hi:=567949532) (u:=26014) (v:=34225) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612042231=567900186 :=
  positive_midpoint (a:=12611788800) (b:=12612042231) (c:=12612392180) (lo:=567889293) (mid:=567900186) (hi:=567915307) (u:=10893) (v:=15121) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611911680=567894574 :=
  positive_midpoint (a:=12611788800) (b:=12611911680) (c:=12612042231) (lo:=567889293) (mid:=567894574) (hi:=567900186) (u:=5281) (v:=5612) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12611819546=567890604 :=
  positive_midpoint (a:=12611788800) (b:=12611819546) (c:=12611911680) (lo:=567889293) (mid:=567890604) (hi:=567894574) (u:=1311) (v:=3970) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612034560=567899856 :=
  positive_midpoint (a:=12611911680) (b:=12612034560) (c:=12612042231) (lo:=567894574) (mid:=567899856) (hi:=567900186) (u:=5282) (v:=330) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612233110=567908428 :=
  positive_midpoint (a:=12612042231) (b:=12612233110) (c:=12612392180) (lo:=567900186) (mid:=567908428) (hi:=567915307) (u:=8242) (v:=6879) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612157440=567905213 :=
  positive_midpoint (a:=12612042231) (b:=12612157440) (c:=12612233110) (lo:=567900186) (mid:=567905213) (hi:=567908428) (u:=5027) (v:=3215) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612280320=567910478 :=
  positive_midpoint (a:=12612233110) (b:=12612280320) (c:=12612392180) (lo:=567908428) (mid:=567910478) (hi:=567915307) (u:=2050) (v:=4829) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612771840=567931583 :=
  positive_midpoint (a:=12612392180) (b:=12612771840) (c:=12613187593) (lo:=567915307) (mid:=567931583) (hi:=567949532) (u:=16276) (v:=17949) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612526080=567921045 :=
  positive_midpoint (a:=12612392180) (b:=12612526080) (c:=12612771840) (lo:=567915307) (mid:=567921045) (hi:=567931583) (u:=5738) (v:=10538) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612403200=567915795 :=
  positive_midpoint (a:=12612392180) (b:=12612403200) (c:=12612526080) (lo:=567915307) (mid:=567915795) (hi:=567921045) (u:=488) (v:=5250) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612648960=567926288 :=
  positive_midpoint (a:=12612526080) (b:=12612648960) (c:=12612771840) (lo:=567921045) (mid:=567926288) (hi:=567931583) (u:=5243) (v:=5295) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613017600=567942139 :=
  positive_midpoint (a:=12612771840) (b:=12613017600) (c:=12613187593) (lo:=567931583) (mid:=567942139) (hi:=567949532) (u:=10556) (v:=7393) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12612894720=567936847 :=
  positive_midpoint (a:=12612771840) (b:=12612894720) (c:=12613017600) (lo:=567931583) (mid:=567936847) (hi:=567942139) (u:=5264) (v:=5292) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613140480=567947465 :=
  positive_midpoint (a:=12613017600) (b:=12613140480) (c:=12613187593) (lo:=567942139) (mid:=567947465) (hi:=567949532) (u:=5326) (v:=2067) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614615040=568010667 :=
  positive_midpoint (a:=12613187593) (b:=12614615040) (c:=12615598080) (lo:=567949532) (mid:=568010667) (hi:=568052970) (u:=61135) (v:=42303) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613877760=567979165 :=
  positive_midpoint (a:=12613187593) (b:=12613877760) (c:=12614615040) (lo:=567949532) (mid:=567979165) (hi:=568010667) (u:=29633) (v:=31502) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613569426=567965889 :=
  positive_midpoint (a:=12613187593) (b:=12613569426) (c:=12613877760) (lo:=567949532) (mid:=567965889) (hi:=567979165) (u:=16357) (v:=13276) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613386240=567958067 :=
  positive_midpoint (a:=12613187593) (b:=12613386240) (c:=12613569426) (lo:=567949532) (mid:=567958067) (hi:=567965889) (u:=8535) (v:=7822) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613263360=567952747 :=
  positive_midpoint (a:=12613187593) (b:=12613263360) (c:=12613386240) (lo:=567949532) (mid:=567952747) (hi:=567958067) (u:=3215) (v:=5320) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613509120=567963336 :=
  positive_midpoint (a:=12613386240) (b:=12613509120) (c:=12613569426) (lo:=567958067) (mid:=567963336) (hi:=567965889) (u:=5269) (v:=2553) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613633067=567968603 :=
  positive_midpoint (a:=12613569426) (b:=12613633067) (c:=12613877760) (lo:=567965889) (mid:=567968603) (hi:=567979165) (u:=2714) (v:=10562) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613632000=567968557 :=
  positive_midpoint (a:=12613569426) (b:=12613632000) (c:=12613633067) (lo:=567965889) (mid:=567968557) (hi:=567968603) (u:=2668) (v:=46) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12613754880=567973854 :=
  positive_midpoint (a:=12613633067) (b:=12613754880) (c:=12613877760) (lo:=567968603) (mid:=567973854) (hi:=567979165) (u:=5251) (v:=5311) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614246400=567994906 :=
  positive_midpoint (a:=12613877760) (b:=12614246400) (c:=12614615040) (lo:=567979165) (mid:=567994906) (hi:=568010667) (u:=15741) (v:=15761) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614014928=567984998 :=
  positive_midpoint (a:=12613877760) (b:=12614014928) (c:=12614246400) (lo:=567979165) (mid:=567984998) (hi:=567994906) (u:=5833) (v:=9908) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614000640=567984430 :=
  positive_midpoint (a:=12613877760) (b:=12614000640) (c:=12614014928) (lo:=567979165) (mid:=567984430) (hi:=567984998) (u:=5265) (v:=568) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614123520=567989707 :=
  positive_midpoint (a:=12614014928) (b:=12614123520) (c:=12614246400) (lo:=567984998) (mid:=567989707) (hi:=567994906) (u:=4709) (v:=5199) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614369280=568000177 :=
  positive_midpoint (a:=12614246400) (b:=12614369280) (c:=12614615040) (lo:=567994906) (mid:=568000177) (hi:=568010667) (u:=5271) (v:=10490) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614301338=567997299 :=
  positive_midpoint (a:=12614246400) (b:=12614301338) (c:=12614369280) (lo:=567994906) (mid:=567997299) (hi:=568000177) (u:=2393) (v:=2878) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614492160=568005433 :=
  positive_midpoint (a:=12614369280) (b:=12614492160) (c:=12614615040) (lo:=568000177) (mid:=568005433) (hi:=568010667) (u:=5256) (v:=5234) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615106560=568031736 :=
  positive_midpoint (a:=12614615040) (b:=12615106560) (c:=12615598080) (lo:=568010667) (mid:=568031736) (hi:=568052970) (u:=21069) (v:=21234) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614906026=568023215 :=
  positive_midpoint (a:=12614615040) (b:=12614906026) (c:=12615106560) (lo:=568010667) (mid:=568023215) (hi:=568031736) (u:=12548) (v:=8521) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614737920=568015979 :=
  positive_midpoint (a:=12614615040) (b:=12614737920) (c:=12614906026) (lo:=568010667) (mid:=568015979) (hi:=568023215) (u:=5312) (v:=7236) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614619588=568010860 :=
  positive_midpoint (a:=12614615040) (b:=12614619588) (c:=12614737920) (lo:=568010667) (mid:=568010860) (hi:=568015979) (u:=193) (v:=5119) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614860800=568021273 :=
  positive_midpoint (a:=12614737920) (b:=12614860800) (c:=12614906026) (lo:=568015979) (mid:=568021273) (hi:=568023215) (u:=5294) (v:=1942) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614983680=568026517 :=
  positive_midpoint (a:=12614906026) (b:=12614983680) (c:=12615106560) (lo:=568023215) (mid:=568026517) (hi:=568031736) (u:=3302) (v:=5219) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12614969680=568025928 :=
  positive_midpoint (a:=12614906026) (b:=12614969680) (c:=12614983680) (lo:=568023215) (mid:=568025928) (hi:=568026517) (u:=2713) (v:=589) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615065164=568030027 :=
  positive_midpoint (a:=12614983680) (b:=12615065164) (c:=12615106560) (lo:=568026517) (mid:=568030027) (hi:=568031736) (u:=3510) (v:=1709) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615287963=568039563 :=
  positive_midpoint (a:=12615106560) (b:=12615287963) (c:=12615598080) (lo:=568031736) (mid:=568039563) (hi:=568052970) (u:=7827) (v:=13407) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615229440=568037044 :=
  positive_midpoint (a:=12615106560) (b:=12615229440) (c:=12615287963) (lo:=568031736) (mid:=568037044) (hi:=568039563) (u:=5308) (v:=2519) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615160648=568034071 :=
  positive_midpoint (a:=12615106560) (b:=12615160648) (c:=12615229440) (lo:=568031736) (mid:=568034071) (hi:=568037044) (u:=2335) (v:=2973) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615256134=568038196 :=
  positive_midpoint (a:=12615229440) (b:=12615256134) (c:=12615287963) (lo:=568037044) (mid:=568038196) (hi:=568039563) (u:=1152) (v:=1367) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615447111=568046448 :=
  positive_midpoint (a:=12615287963) (b:=12615447111) (c:=12615598080) (lo:=568039563) (mid:=568046448) (hi:=568052970) (u:=6885) (v:=6522) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615352320=568042361 :=
  positive_midpoint (a:=12615287963) (b:=12615352320) (c:=12615447111) (lo:=568039563) (mid:=568042361) (hi:=568046448) (u:=2798) (v:=4087) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12615475200=568047705 :=
  positive_midpoint (a:=12615447111) (b:=12615475200) (c:=12615598080) (lo:=568046448) (mid:=568047705) (hi:=568052970) (u:=1257) (v:=5265) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank792983FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12610610820:ℕ).primeCounting=567838664 := c1 h0 h1
theorem rank792973FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12610769849:ℕ).primeCounting=567845405 := c3 h0 h1
theorem rank792959FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12610992497:ℕ).primeCounting=567855027 := c6 h0 h1
theorem rank792941FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12611278771:ℕ).primeCounting=567867335 := c9 h0 h1
theorem rank792929FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12611469627:ℕ).primeCounting=567875589 := c12 h0 h1
theorem rank792919FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12611628678:ℕ).primeCounting=567882364 := c14 h0 h1
theorem rank792907FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12611819545:ℕ).primeCounting=567890604 := c17 h0 h1
theorem rank792893FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12612042230:ℕ).primeCounting=567900186 := c20 h0 h1
theorem rank792881FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12612233109:ℕ).primeCounting=567908428 := c22 h0 h1
theorem rank792871FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12612392179:ℕ).primeCounting=567915307 := c24 h0 h1
theorem rank792821FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12613187592:ℕ).primeCounting=567949532 := c32 h0 h1
theorem rank792797FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12613569425:ℕ).primeCounting=567965889 := c36 h0 h1
theorem rank792793FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12613633066:ℕ).primeCounting=567968603 := c38 h0 h1
theorem rank792769FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12614014927:ℕ).primeCounting=567984998 := c42 h0 h1
theorem rank792751FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12614301337:ℕ).primeCounting=567997299 := c45 h0 h1
theorem rank792731FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12614619587:ℕ).primeCounting=568010860 := c49 h0 h1
theorem rank792713FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12614906025:ℕ).primeCounting=568023215 := c52 h0 h1
theorem rank792709FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12614969679:ℕ).primeCounting=568025928 := c53 h0 h1
theorem rank792703FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12615065163:ℕ).primeCounting=568030027 := c55 h0 h1
theorem rank792697FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12615160647:ℕ).primeCounting=568034071 := c57 h0 h1
theorem rank792691FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12615256133:ℕ).primeCounting=568038196 := c59 h0 h1
theorem rank792689FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12615287962:ℕ).primeCounting=568039563 := c60 h0 h1
theorem rank792679FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12615447110:ℕ).primeCounting=568046448 := c62 h0 h1
end ConfirmedCensus12610560000To13113876480
