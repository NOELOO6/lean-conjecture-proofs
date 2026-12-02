module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31736586240To32239902720Boundaries
import ConfirmedCensus31736586240To32239902720Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31736586240To32239902720
theorem c32 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740149760=1372053777 :=
  positive_midpoint (a:=31736586240) (b:=31740149760) (c:=31743836160) (lo:=1371906527) (mid:=1372053777) (hi:=1372206500) (u:=147250) (v:=152723) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738429440=1371982816 :=
  positive_midpoint (a:=31736586240) (b:=31738429440) (c:=31740149760) (lo:=1371906527) (mid:=1371982816) (hi:=1372053777) (u:=76289) (v:=70961) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737569280=1371947266 :=
  positive_midpoint (a:=31736586240) (b:=31737569280) (c:=31738429440) (lo:=1371906527) (mid:=1371947266) (hi:=1371982816) (u:=40739) (v:=35550) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737077760=1371926868 :=
  positive_midpoint (a:=31736586240) (b:=31737077760) (c:=31737569280) (lo:=1371906527) (mid:=1371926868) (hi:=1371947266) (u:=20341) (v:=20398) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31736832000=1371916691 :=
  positive_midpoint (a:=31736586240) (b:=31736832000) (c:=31737077760) (lo:=1371906527) (mid:=1371916691) (hi:=1371926868) (u:=10164) (v:=10177) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31736709120=1371911584 :=
  positive_midpoint (a:=31736586240) (b:=31736709120) (c:=31736832000) (lo:=1371906527) (mid:=1371911584) (hi:=1371916691) (u:=5057) (v:=5107) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31736954880=1371921764 :=
  positive_midpoint (a:=31736832000) (b:=31736954880) (c:=31737077760) (lo:=1371916691) (mid:=1371921764) (hi:=1371926868) (u:=5073) (v:=5104) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737323520=1371937062 :=
  positive_midpoint (a:=31737077760) (b:=31737323520) (c:=31737569280) (lo:=1371926868) (mid:=1371937062) (hi:=1371947266) (u:=10194) (v:=10204) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737200640=1371932005 :=
  positive_midpoint (a:=31737077760) (b:=31737200640) (c:=31737323520) (lo:=1371926868) (mid:=1371932005) (hi:=1371937062) (u:=5137) (v:=5057) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737446400=1371942226 :=
  positive_midpoint (a:=31737323520) (b:=31737446400) (c:=31737569280) (lo:=1371937062) (mid:=1371942226) (hi:=1371947266) (u:=5164) (v:=5040) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737937920=1371962439 :=
  positive_midpoint (a:=31737569280) (b:=31737937920) (c:=31738429440) (lo:=1371947266) (mid:=1371962439) (hi:=1371982816) (u:=15173) (v:=20377) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737692160=1371952270 :=
  positive_midpoint (a:=31737569280) (b:=31737692160) (c:=31737937920) (lo:=1371947266) (mid:=1371952270) (hi:=1371962439) (u:=5004) (v:=10169) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737669123=1371951347 :=
  positive_midpoint (a:=31737569280) (b:=31737669123) (c:=31737692160) (lo:=1371947266) (mid:=1371951347) (hi:=1371952270) (u:=4081) (v:=923) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31737815040=1371957378 :=
  positive_midpoint (a:=31737692160) (b:=31737815040) (c:=31737937920) (lo:=1371952270) (mid:=1371957378) (hi:=1371962439) (u:=5108) (v:=5061) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738183680=1371972651 :=
  positive_midpoint (a:=31737937920) (b:=31738183680) (c:=31738429440) (lo:=1371962439) (mid:=1371972651) (hi:=1371982816) (u:=10212) (v:=10165) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738060800=1371967590 :=
  positive_midpoint (a:=31737937920) (b:=31738060800) (c:=31738183680) (lo:=1371962439) (mid:=1371967590) (hi:=1371972651) (u:=5151) (v:=5061) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738306560=1371977698 :=
  positive_midpoint (a:=31738183680) (b:=31738306560) (c:=31738429440) (lo:=1371972651) (mid:=1371977698) (hi:=1371982816) (u:=5047) (v:=5118) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739289600=1372018280 :=
  positive_midpoint (a:=31738429440) (b:=31739289600) (c:=31740149760) (lo:=1371982816) (mid:=1372018280) (hi:=1372053777) (u:=35464) (v:=35497) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738920960=1372003071 :=
  positive_midpoint (a:=31738429440) (b:=31738920960) (c:=31739289600) (lo:=1371982816) (mid:=1372003071) (hi:=1372018280) (u:=20255) (v:=15209) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738675200=1371992866 :=
  positive_midpoint (a:=31738429440) (b:=31738675200) (c:=31738920960) (lo:=1371982816) (mid:=1371992866) (hi:=1372003071) (u:=10050) (v:=10205) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738552320=1371987821 :=
  positive_midpoint (a:=31738429440) (b:=31738552320) (c:=31738675200) (lo:=1371982816) (mid:=1371987821) (hi:=1371992866) (u:=5005) (v:=5045) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31738798080=1371997914 :=
  positive_midpoint (a:=31738675200) (b:=31738798080) (c:=31738920960) (lo:=1371992866) (mid:=1371997914) (hi:=1372003071) (u:=5048) (v:=5157) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739166720=1372013197 :=
  positive_midpoint (a:=31738920960) (b:=31739166720) (c:=31739289600) (lo:=1372003071) (mid:=1372013197) (hi:=1372018280) (u:=10126) (v:=5083) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739043840=1372008115 :=
  positive_midpoint (a:=31738920960) (b:=31739043840) (c:=31739166720) (lo:=1372003071) (mid:=1372008115) (hi:=1372013197) (u:=5044) (v:=5082) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739280852=1372017905 :=
  positive_midpoint (a:=31739166720) (b:=31739280852) (c:=31739289600) (lo:=1372013197) (mid:=1372017905) (hi:=1372018280) (u:=4708) (v:=375) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739781120=1372038535 :=
  positive_midpoint (a:=31739289600) (b:=31739781120) (c:=31740149760) (lo:=1372018280) (mid:=1372038535) (hi:=1372053777) (u:=20255) (v:=15242) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739535360=1372028438 :=
  positive_midpoint (a:=31739289600) (b:=31739535360) (c:=31739781120) (lo:=1372018280) (mid:=1372028438) (hi:=1372038535) (u:=10158) (v:=10097) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739412480=1372023321 :=
  positive_midpoint (a:=31739289600) (b:=31739412480) (c:=31739535360) (lo:=1372018280) (mid:=1372023321) (hi:=1372028438) (u:=5041) (v:=5117) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739658240=1372033472 :=
  positive_midpoint (a:=31739535360) (b:=31739658240) (c:=31739781120) (lo:=1372028438) (mid:=1372033472) (hi:=1372038535) (u:=5034) (v:=5063) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740026880=1372048669 :=
  positive_midpoint (a:=31739781120) (b:=31740026880) (c:=31740149760) (lo:=1372038535) (mid:=1372048669) (hi:=1372053777) (u:=10134) (v:=5108) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31739904000=1372043600 :=
  positive_midpoint (a:=31739781120) (b:=31739904000) (c:=31740026880) (lo:=1372038535) (mid:=1372043600) (hi:=1372048669) (u:=5065) (v:=5069) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740086778=1372051141 :=
  positive_midpoint (a:=31740026880) (b:=31740086778) (c:=31740149760) (lo:=1372048669) (mid:=1372051141) (hi:=1372053777) (u:=2472) (v:=2636) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741992960=1372130032 :=
  positive_midpoint (a:=31740149760) (b:=31741992960) (c:=31743836160) (lo:=1372053777) (mid:=1372130032) (hi:=1372206500) (u:=76255) (v:=76468) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741132800=1372094547 :=
  positive_midpoint (a:=31740149760) (b:=31741132800) (c:=31741992960) (lo:=1372053777) (mid:=1372094547) (hi:=1372130032) (u:=40770) (v:=35485) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740641280=1372074250 :=
  positive_midpoint (a:=31740149760) (b:=31740641280) (c:=31741132800) (lo:=1372053777) (mid:=1372074250) (hi:=1372094547) (u:=20473) (v:=20297) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740395520=1372064093 :=
  positive_midpoint (a:=31740149760) (b:=31740395520) (c:=31740641280) (lo:=1372053777) (mid:=1372064093) (hi:=1372074250) (u:=10316) (v:=10157) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740272640=1372058931 :=
  positive_midpoint (a:=31740149760) (b:=31740272640) (c:=31740395520) (lo:=1372053777) (mid:=1372058931) (hi:=1372064093) (u:=5154) (v:=5162) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740518400=1372069220 :=
  positive_midpoint (a:=31740395520) (b:=31740518400) (c:=31740641280) (lo:=1372064093) (mid:=1372069220) (hi:=1372074250) (u:=5127) (v:=5030) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740887040=1372084384 :=
  positive_midpoint (a:=31740641280) (b:=31740887040) (c:=31741132800) (lo:=1372074250) (mid:=1372084384) (hi:=1372094547) (u:=10134) (v:=10163) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31740764160=1372079343 :=
  positive_midpoint (a:=31740641280) (b:=31740764160) (c:=31740887040) (lo:=1372074250) (mid:=1372079343) (hi:=1372084384) (u:=5093) (v:=5041) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741009920=1372089476 :=
  positive_midpoint (a:=31740887040) (b:=31741009920) (c:=31741132800) (lo:=1372084384) (mid:=1372089476) (hi:=1372094547) (u:=5092) (v:=5071) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741501440=1372109844 :=
  positive_midpoint (a:=31741132800) (b:=31741501440) (c:=31741992960) (lo:=1372094547) (mid:=1372109844) (hi:=1372130032) (u:=15297) (v:=20188) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741295744=1372101272 :=
  positive_midpoint (a:=31741132800) (b:=31741295744) (c:=31741501440) (lo:=1372094547) (mid:=1372101272) (hi:=1372109844) (u:=6725) (v:=8572) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741255680=1372099655 :=
  positive_midpoint (a:=31741132800) (b:=31741255680) (c:=31741295744) (lo:=1372094547) (mid:=1372099655) (hi:=1372101272) (u:=5108) (v:=1617) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741378560=1372104720 :=
  positive_midpoint (a:=31741295744) (b:=31741378560) (c:=31741501440) (lo:=1372101272) (mid:=1372104720) (hi:=1372109844) (u:=3448) (v:=5124) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741747200=1372119944 :=
  positive_midpoint (a:=31741501440) (b:=31741747200) (c:=31741992960) (lo:=1372109844) (mid:=1372119944) (hi:=1372130032) (u:=10100) (v:=10088) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741624320=1372114907 :=
  positive_midpoint (a:=31741501440) (b:=31741624320) (c:=31741747200) (lo:=1372109844) (mid:=1372114907) (hi:=1372119944) (u:=5063) (v:=5037) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31741870080=1372125000 :=
  positive_midpoint (a:=31741747200) (b:=31741870080) (c:=31741992960) (lo:=1372119944) (mid:=1372125000) (hi:=1372130032) (u:=5056) (v:=5032) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742853120=1372165654 :=
  positive_midpoint (a:=31741992960) (b:=31742853120) (c:=31743836160) (lo:=1372130032) (mid:=1372165654) (hi:=1372206500) (u:=35622) (v:=40846) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742361600=1372145296 :=
  positive_midpoint (a:=31741992960) (b:=31742361600) (c:=31742853120) (lo:=1372130032) (mid:=1372145296) (hi:=1372165654) (u:=15264) (v:=20358) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742238720=1372140192 :=
  positive_midpoint (a:=31741992960) (b:=31742238720) (c:=31742361600) (lo:=1372130032) (mid:=1372140192) (hi:=1372145296) (u:=10160) (v:=5104) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742115840=1372135122 :=
  positive_midpoint (a:=31741992960) (b:=31742115840) (c:=31742238720) (lo:=1372130032) (mid:=1372135122) (hi:=1372140192) (u:=5090) (v:=5070) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742303286=1372142885 :=
  positive_midpoint (a:=31742238720) (b:=31742303286) (c:=31742361600) (lo:=1372140192) (mid:=1372142885) (hi:=1372145296) (u:=2693) (v:=2411) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742607360=1372155502 :=
  positive_midpoint (a:=31742361600) (b:=31742607360) (c:=31742853120) (lo:=1372145296) (mid:=1372155502) (hi:=1372165654) (u:=10206) (v:=10152) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742484480=1372150412 :=
  positive_midpoint (a:=31742361600) (b:=31742484480) (c:=31742607360) (lo:=1372145296) (mid:=1372150412) (hi:=1372155502) (u:=5116) (v:=5090) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742730240=1372160548 :=
  positive_midpoint (a:=31742607360) (b:=31742730240) (c:=31742853120) (lo:=1372155502) (mid:=1372160548) (hi:=1372165654) (u:=5046) (v:=5106) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31743344640=1372186145 :=
  positive_midpoint (a:=31742853120) (b:=31743344640) (c:=31743836160) (lo:=1372165654) (mid:=1372186145) (hi:=1372206500) (u:=20491) (v:=20355) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31743098880=1372175883 :=
  positive_midpoint (a:=31742853120) (b:=31743098880) (c:=31743344640) (lo:=1372165654) (mid:=1372175883) (hi:=1372186145) (u:=10229) (v:=10262) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31742976000=1372170740 :=
  positive_midpoint (a:=31742853120) (b:=31742976000) (c:=31743098880) (lo:=1372165654) (mid:=1372170740) (hi:=1372175883) (u:=5086) (v:=5143) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31743221760=1372180972 :=
  positive_midpoint (a:=31743098880) (b:=31743221760) (c:=31743344640) (lo:=1372175883) (mid:=1372180972) (hi:=1372186145) (u:=5089) (v:=5173) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31743590400=1372196397 :=
  positive_midpoint (a:=31743344640) (b:=31743590400) (c:=31743836160) (lo:=1372186145) (mid:=1372196397) (hi:=1372206500) (u:=10252) (v:=10103) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31743467520=1372191295 :=
  positive_midpoint (a:=31743344640) (b:=31743467520) (c:=31743590400) (lo:=1372186145) (mid:=1372191295) (hi:=1372196397) (u:=5150) (v:=5102) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31743713280=1372201420 :=
  positive_midpoint (a:=31743590400) (b:=31743713280) (c:=31743836160) (lo:=1372196397) (mid:=1372201420) (hi:=1372206500) (u:=5023) (v:=5080) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank315083FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31737669122:ℕ).primeCounting=1371951347 := c9 h0 h1
theorem rank315067FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31739280851:ℕ).primeCounting=1372017905 := c23 h0 h1
theorem rank315059FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31740086777:ℕ).primeCounting=1372051141 := c31 h0 h1
theorem rank315047FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31741295743:ℕ).primeCounting=1372101272 := c42 h0 h1
theorem rank315037FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31742303285:ℕ).primeCounting=1372142885 := c51 h0 h1
end ConfirmedCensus31736586240To32239902720
