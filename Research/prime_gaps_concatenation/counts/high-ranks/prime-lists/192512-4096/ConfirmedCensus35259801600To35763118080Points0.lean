module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c32 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263242240=1517429981 :=
  positive_midpoint (a:=35259801600) (b:=35263242240) (c:=35266775524) (lo:=1517288072) (mid:=1517429981) (hi:=1517575708) (u:=141909) (v:=145727) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261399040=1517353865 :=
  positive_midpoint (a:=35259801600) (b:=35261399040) (c:=35263242240) (lo:=1517288072) (mid:=1517353865) (hi:=1517429981) (u:=65793) (v:=76116) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260538880=1517318470 :=
  positive_midpoint (a:=35259801600) (b:=35260538880) (c:=35261399040) (lo:=1517288072) (mid:=1517318470) (hi:=1517353865) (u:=30398) (v:=35395) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260060577=1517298789 :=
  positive_midpoint (a:=35259801600) (b:=35260060577) (c:=35260538880) (lo:=1517288072) (mid:=1517298789) (hi:=1517318470) (u:=10717) (v:=19681) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35259924480=1517293122 :=
  positive_midpoint (a:=35259801600) (b:=35259924480) (c:=35260060577) (lo:=1517288072) (mid:=1517293122) (hi:=1517298789) (u:=5050) (v:=5667) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35259811925=1517288513 :=
  positive_midpoint (a:=35259801600) (b:=35259811925) (c:=35259924480) (lo:=1517288072) (mid:=1517288513) (hi:=1517293122) (u:=441) (v:=4609) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260047360=1517298225 :=
  positive_midpoint (a:=35259924480) (b:=35260047360) (c:=35260060577) (lo:=1517293122) (mid:=1517298225) (hi:=1517298789) (u:=5103) (v:=564) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260293120=1517308325 :=
  positive_midpoint (a:=35260060577) (b:=35260293120) (c:=35260538880) (lo:=1517298789) (mid:=1517308325) (hi:=1517318470) (u:=9536) (v:=10145) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260170240=1517303265 :=
  positive_midpoint (a:=35260060577) (b:=35260170240) (c:=35260293120) (lo:=1517298789) (mid:=1517303265) (hi:=1517308325) (u:=4476) (v:=5060) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260416000=1517313375 :=
  positive_midpoint (a:=35260293120) (b:=35260416000) (c:=35260538880) (lo:=1517308325) (mid:=1517313375) (hi:=1517318470) (u:=5050) (v:=5095) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260907520=1517333671 :=
  positive_midpoint (a:=35260538880) (b:=35260907520) (c:=35261399040) (lo:=1517318470) (mid:=1517333671) (hi:=1517353865) (u:=15201) (v:=20194) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260784640=1517328595 :=
  positive_midpoint (a:=35260538880) (b:=35260784640) (c:=35260907520) (lo:=1517318470) (mid:=1517328595) (hi:=1517333671) (u:=10125) (v:=5076) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260661760=1517323573 :=
  positive_midpoint (a:=35260538880) (b:=35260661760) (c:=35260784640) (lo:=1517318470) (mid:=1517323573) (hi:=1517328595) (u:=5103) (v:=5022) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35260806556=1517329503 :=
  positive_midpoint (a:=35260784640) (b:=35260806556) (c:=35260907520) (lo:=1517328595) (mid:=1517329503) (hi:=1517333671) (u:=908) (v:=4168) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261153280=1517343740 :=
  positive_midpoint (a:=35260907520) (b:=35261153280) (c:=35261399040) (lo:=1517333671) (mid:=1517343740) (hi:=1517353865) (u:=10069) (v:=10125) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261030400=1517338673 :=
  positive_midpoint (a:=35260907520) (b:=35261030400) (c:=35261153280) (lo:=1517333671) (mid:=1517338673) (hi:=1517343740) (u:=5002) (v:=5067) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261276160=1517348760 :=
  positive_midpoint (a:=35261153280) (b:=35261276160) (c:=35261399040) (lo:=1517343740) (mid:=1517348760) (hi:=1517353865) (u:=5020) (v:=5105) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262382080=1517394642 :=
  positive_midpoint (a:=35261399040) (b:=35262382080) (c:=35263242240) (lo:=1517353865) (mid:=1517394642) (hi:=1517429981) (u:=40777) (v:=35339) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261890560=1517374331 :=
  positive_midpoint (a:=35261399040) (b:=35261890560) (c:=35262382080) (lo:=1517353865) (mid:=1517374331) (hi:=1517394642) (u:=20466) (v:=20311) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261644800=1517364137 :=
  positive_midpoint (a:=35261399040) (b:=35261644800) (c:=35261890560) (lo:=1517353865) (mid:=1517364137) (hi:=1517374331) (u:=10272) (v:=10194) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261521920=1517358966 :=
  positive_midpoint (a:=35261399040) (b:=35261521920) (c:=35261644800) (lo:=1517353865) (mid:=1517358966) (hi:=1517364137) (u:=5101) (v:=5171) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35261767680=1517369254 :=
  positive_midpoint (a:=35261644800) (b:=35261767680) (c:=35261890560) (lo:=1517364137) (mid:=1517369254) (hi:=1517374331) (u:=5117) (v:=5077) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262136320=1517384520 :=
  positive_midpoint (a:=35261890560) (b:=35262136320) (c:=35262382080) (lo:=1517374331) (mid:=1517384520) (hi:=1517394642) (u:=10189) (v:=10122) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262013440=1517379442 :=
  positive_midpoint (a:=35261890560) (b:=35262013440) (c:=35262136320) (lo:=1517374331) (mid:=1517379442) (hi:=1517384520) (u:=5111) (v:=5078) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262259200=1517389576 :=
  positive_midpoint (a:=35262136320) (b:=35262259200) (c:=35262382080) (lo:=1517384520) (mid:=1517389576) (hi:=1517394642) (u:=5056) (v:=5066) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262873600=1517414780 :=
  positive_midpoint (a:=35262382080) (b:=35262873600) (c:=35263242240) (lo:=1517394642) (mid:=1517414780) (hi:=1517429981) (u:=20138) (v:=15201) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262627840=1517404780 :=
  positive_midpoint (a:=35262382080) (b:=35262627840) (c:=35262873600) (lo:=1517394642) (mid:=1517404780) (hi:=1517414780) (u:=10138) (v:=10000) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262504960=1517399770 :=
  positive_midpoint (a:=35262382080) (b:=35262504960) (c:=35262627840) (lo:=1517394642) (mid:=1517399770) (hi:=1517404780) (u:=5128) (v:=5010) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262750720=1517409825 :=
  positive_midpoint (a:=35262627840) (b:=35262750720) (c:=35262873600) (lo:=1517404780) (mid:=1517409825) (hi:=1517414780) (u:=5045) (v:=4955) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263044682=1517421848 :=
  positive_midpoint (a:=35262873600) (b:=35263044682) (c:=35263242240) (lo:=1517414780) (mid:=1517421848) (hi:=1517429981) (u:=7068) (v:=8133) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35262996480=1517419858 :=
  positive_midpoint (a:=35262873600) (b:=35262996480) (c:=35263044682) (lo:=1517414780) (mid:=1517419858) (hi:=1517421848) (u:=5078) (v:=1990) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263119360=1517424945 :=
  positive_midpoint (a:=35263044682) (b:=35263119360) (c:=35263242240) (lo:=1517421848) (mid:=1517424945) (hi:=1517429981) (u:=3097) (v:=5036) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264839680=1517495680 :=
  positive_midpoint (a:=35263242240) (b:=35264839680) (c:=35266775524) (lo:=1517429981) (mid:=1517495680) (hi:=1517575708) (u:=65699) (v:=80028) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264102400=1517465421 :=
  positive_midpoint (a:=35263242240) (b:=35264102400) (c:=35264839680) (lo:=1517429981) (mid:=1517465421) (hi:=1517495680) (u:=35440) (v:=30259) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263610880=1517445012 :=
  positive_midpoint (a:=35263242240) (b:=35263610880) (c:=35264102400) (lo:=1517429981) (mid:=1517445012) (hi:=1517465421) (u:=15031) (v:=20409) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263488000=1517439966 :=
  positive_midpoint (a:=35263242240) (b:=35263488000) (c:=35263610880) (lo:=1517429981) (mid:=1517439966) (hi:=1517445012) (u:=9985) (v:=5046) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263365120=1517434976 :=
  positive_midpoint (a:=35263242240) (b:=35263365120) (c:=35263488000) (lo:=1517429981) (mid:=1517434976) (hi:=1517439966) (u:=4995) (v:=4990) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263542082=1517442193 :=
  positive_midpoint (a:=35263488000) (b:=35263542082) (c:=35263610880) (lo:=1517439966) (mid:=1517442193) (hi:=1517445012) (u:=2227) (v:=2819) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263856640=1517455112 :=
  positive_midpoint (a:=35263610880) (b:=35263856640) (c:=35264102400) (lo:=1517445012) (mid:=1517455112) (hi:=1517465421) (u:=10100) (v:=10309) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263733760=1517450029 :=
  positive_midpoint (a:=35263610880) (b:=35263733760) (c:=35263856640) (lo:=1517445012) (mid:=1517450029) (hi:=1517455112) (u:=5017) (v:=5083) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35263979520=1517460243 :=
  positive_midpoint (a:=35263856640) (b:=35263979520) (c:=35264102400) (lo:=1517455112) (mid:=1517460243) (hi:=1517465421) (u:=5131) (v:=5178) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264471040=1517480571 :=
  positive_midpoint (a:=35264102400) (b:=35264471040) (c:=35264839680) (lo:=1517465421) (mid:=1517480571) (hi:=1517495680) (u:=15150) (v:=15109) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264288208=1517473013 :=
  positive_midpoint (a:=35264102400) (b:=35264288208) (c:=35264471040) (lo:=1517465421) (mid:=1517473013) (hi:=1517480571) (u:=7592) (v:=7558) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264225280=1517470430 :=
  positive_midpoint (a:=35264102400) (b:=35264225280) (c:=35264288208) (lo:=1517465421) (mid:=1517470430) (hi:=1517473013) (u:=5009) (v:=2583) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264348160=1517475532 :=
  positive_midpoint (a:=35264288208) (b:=35264348160) (c:=35264471040) (lo:=1517473013) (mid:=1517475532) (hi:=1517480571) (u:=2519) (v:=5039) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264593920=1517485603 :=
  positive_midpoint (a:=35264471040) (b:=35264593920) (c:=35264839680) (lo:=1517480571) (mid:=1517485603) (hi:=1517495680) (u:=5032) (v:=10077) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264536924=1517483248 :=
  positive_midpoint (a:=35264471040) (b:=35264536924) (c:=35264593920) (lo:=1517480571) (mid:=1517483248) (hi:=1517485603) (u:=2677) (v:=2355) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264716800=1517490650 :=
  positive_midpoint (a:=35264593920) (b:=35264716800) (c:=35264839680) (lo:=1517485603) (mid:=1517490650) (hi:=1517495680) (u:=5047) (v:=5030) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265822720=1517536576 :=
  positive_midpoint (a:=35264839680) (b:=35265822720) (c:=35266775524) (lo:=1517495680) (mid:=1517536576) (hi:=1517575708) (u:=40896) (v:=39132) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265331200=1517516079 :=
  positive_midpoint (a:=35264839680) (b:=35265331200) (c:=35265822720) (lo:=1517495680) (mid:=1517516079) (hi:=1517536576) (u:=20399) (v:=20497) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265085440=1517505942 :=
  positive_midpoint (a:=35264839680) (b:=35265085440) (c:=35265331200) (lo:=1517495680) (mid:=1517505942) (hi:=1517516079) (u:=10262) (v:=10137) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35264962560=1517500787 :=
  positive_midpoint (a:=35264839680) (b:=35264962560) (c:=35265085440) (lo:=1517495680) (mid:=1517500787) (hi:=1517505942) (u:=5107) (v:=5155) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265208320=1517511029 :=
  positive_midpoint (a:=35265085440) (b:=35265208320) (c:=35265331200) (lo:=1517505942) (mid:=1517511029) (hi:=1517516079) (u:=5087) (v:=5050) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265576960=1517526276 :=
  positive_midpoint (a:=35265331200) (b:=35265576960) (c:=35265822720) (lo:=1517516079) (mid:=1517526276) (hi:=1517536576) (u:=10197) (v:=10300) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265454080=1517521171 :=
  positive_midpoint (a:=35265331200) (b:=35265454080) (c:=35265576960) (lo:=1517516079) (mid:=1517521171) (hi:=1517526276) (u:=5092) (v:=5105) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265699840=1517531400 :=
  positive_midpoint (a:=35265576960) (b:=35265699840) (c:=35265822720) (lo:=1517526276) (mid:=1517531400) (hi:=1517536576) (u:=5124) (v:=5176) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35266314240=1517556701 :=
  positive_midpoint (a:=35265822720) (b:=35266314240) (c:=35266775524) (lo:=1517536576) (mid:=1517556701) (hi:=1517575708) (u:=20125) (v:=19007) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35266068480=1517546598 :=
  positive_midpoint (a:=35265822720) (b:=35266068480) (c:=35266314240) (lo:=1517536576) (mid:=1517546598) (hi:=1517556701) (u:=10022) (v:=10103) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35265945600=1517541569 :=
  positive_midpoint (a:=35265822720) (b:=35265945600) (c:=35266068480) (lo:=1517536576) (mid:=1517541569) (hi:=1517546598) (u:=4993) (v:=5029) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35266191360=1517551606 :=
  positive_midpoint (a:=35266068480) (b:=35266191360) (c:=35266314240) (lo:=1517546598) (mid:=1517551606) (hi:=1517556701) (u:=5008) (v:=5095) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35266560000=1517566764 :=
  positive_midpoint (a:=35266314240) (b:=35266560000) (c:=35266775524) (lo:=1517556701) (mid:=1517566764) (hi:=1517575708) (u:=10063) (v:=8944) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35266437120=1517561749 :=
  positive_midpoint (a:=35266314240) (b:=35266437120) (c:=35266560000) (lo:=1517556701) (mid:=1517561749) (hi:=1517566764) (u:=5048) (v:=5015) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35266682880=1517571881 :=
  positive_midpoint (a:=35266560000) (b:=35266682880) (c:=35266775524) (lo:=1517566764) (mid:=1517571881) (hi:=1517575708) (u:=5117) (v:=3827) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank283609FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35259811924:ℕ).primeCounting=1517288513 := c1 h0 h1
theorem rank283607FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35260060576:ℕ).primeCounting=1517298789 := c4 h0 h1
theorem rank283601FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35260806555:ℕ).primeCounting=1517329503 := c11 h0 h1
theorem rank283583FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35263044681:ℕ).primeCounting=1517421848 := c30 h0 h1
theorem rank283579FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35263542081:ℕ).primeCounting=1517442193 := c35 h0 h1
theorem rank283573FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35264288207:ℕ).primeCounting=1517473013 := c42 h0 h1
theorem rank283571FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35264536923:ℕ).primeCounting=1517483248 := c45 h0 h1
end ConfirmedCensus35259801600To35763118080
