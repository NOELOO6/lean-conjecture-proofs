module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Boundaries
import ConfirmedCensus40796282880To41299599360Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem c32 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800092160=1744717340 :=
  positive_midpoint (a:=40796282880) (b:=40800092160) (c:=40803778560) (lo:=1744561828) (mid:=1744717340) (hi:=1744868264) (u:=155512) (v:=150924) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798248960=1744642103 :=
  positive_midpoint (a:=40796282880) (b:=40798248960) (c:=40800092160) (lo:=1744561828) (mid:=1744642103) (hi:=1744717340) (u:=80275) (v:=75237) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797265920=1744602020 :=
  positive_midpoint (a:=40796282880) (b:=40797265920) (c:=40798248960) (lo:=1744561828) (mid:=1744602020) (hi:=1744642103) (u:=40192) (v:=40083) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40796774400=1744581923 :=
  positive_midpoint (a:=40796282880) (b:=40796774400) (c:=40797265920) (lo:=1744561828) (mid:=1744581923) (hi:=1744602020) (u:=20095) (v:=20097) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40796528640=1744571882 :=
  positive_midpoint (a:=40796282880) (b:=40796528640) (c:=40796774400) (lo:=1744561828) (mid:=1744571882) (hi:=1744581923) (u:=10054) (v:=10041) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40796405760=1744566803 :=
  positive_midpoint (a:=40796282880) (b:=40796405760) (c:=40796528640) (lo:=1744561828) (mid:=1744566803) (hi:=1744571882) (u:=4975) (v:=5079) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40796651520=1744576876 :=
  positive_midpoint (a:=40796528640) (b:=40796651520) (c:=40796774400) (lo:=1744571882) (mid:=1744576876) (hi:=1744581923) (u:=4994) (v:=5047) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797020160=1744591928 :=
  positive_midpoint (a:=40796774400) (b:=40797020160) (c:=40797265920) (lo:=1744581923) (mid:=1744591928) (hi:=1744602020) (u:=10005) (v:=10092) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40796897280=1744586893 :=
  positive_midpoint (a:=40796774400) (b:=40796897280) (c:=40797020160) (lo:=1744581923) (mid:=1744586893) (hi:=1744591928) (u:=4970) (v:=5035) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797143040=1744596986 :=
  positive_midpoint (a:=40797020160) (b:=40797143040) (c:=40797265920) (lo:=1744591928) (mid:=1744596986) (hi:=1744602020) (u:=5058) (v:=5034) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797757440=1744622019 :=
  positive_midpoint (a:=40797265920) (b:=40797757440) (c:=40798248960) (lo:=1744602020) (mid:=1744622019) (hi:=1744642103) (u:=19999) (v:=20084) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797511680=1744612040 :=
  positive_midpoint (a:=40797265920) (b:=40797511680) (c:=40797757440) (lo:=1744602020) (mid:=1744612040) (hi:=1744622019) (u:=10020) (v:=9979) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797388800=1744607092 :=
  positive_midpoint (a:=40797265920) (b:=40797388800) (c:=40797511680) (lo:=1744602020) (mid:=1744607092) (hi:=1744612040) (u:=5072) (v:=4948) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797634560=1744616976 :=
  positive_midpoint (a:=40797511680) (b:=40797634560) (c:=40797757440) (lo:=1744612040) (mid:=1744616976) (hi:=1744622019) (u:=4936) (v:=5043) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798003200=1744632035 :=
  positive_midpoint (a:=40797757440) (b:=40798003200) (c:=40798248960) (lo:=1744622019) (mid:=1744632035) (hi:=1744642103) (u:=10016) (v:=10068) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40797880320=1744626964 :=
  positive_midpoint (a:=40797757440) (b:=40797880320) (c:=40798003200) (lo:=1744622019) (mid:=1744626964) (hi:=1744632035) (u:=4945) (v:=5071) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798126080=1744637084 :=
  positive_midpoint (a:=40798003200) (b:=40798126080) (c:=40798248960) (lo:=1744632035) (mid:=1744637084) (hi:=1744642103) (u:=5049) (v:=5019) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799109120=1744677136 :=
  positive_midpoint (a:=40798248960) (b:=40799109120) (c:=40800092160) (lo:=1744642103) (mid:=1744677136) (hi:=1744717340) (u:=35033) (v:=40204) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798617600=1744657154 :=
  positive_midpoint (a:=40798248960) (b:=40798617600) (c:=40799109120) (lo:=1744642103) (mid:=1744657154) (hi:=1744677136) (u:=15051) (v:=19982) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798494720=1744652229 :=
  positive_midpoint (a:=40798248960) (b:=40798494720) (c:=40798617600) (lo:=1744642103) (mid:=1744652229) (hi:=1744657154) (u:=10126) (v:=4925) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798371840=1744647117 :=
  positive_midpoint (a:=40798248960) (b:=40798371840) (c:=40798494720) (lo:=1744642103) (mid:=1744647117) (hi:=1744652229) (u:=5014) (v:=5112) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798508407=1744652783 :=
  positive_midpoint (a:=40798494720) (b:=40798508407) (c:=40798617600) (lo:=1744652229) (mid:=1744652783) (hi:=1744657154) (u:=554) (v:=4371) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798863360=1744667073 :=
  positive_midpoint (a:=40798617600) (b:=40798863360) (c:=40799109120) (lo:=1744657154) (mid:=1744667073) (hi:=1744677136) (u:=9919) (v:=10063) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798740480=1744662198 :=
  positive_midpoint (a:=40798617600) (b:=40798740480) (c:=40798863360) (lo:=1744657154) (mid:=1744662198) (hi:=1744667073) (u:=5044) (v:=4875) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40798986240=1744672105 :=
  positive_midpoint (a:=40798863360) (b:=40798986240) (c:=40799109120) (lo:=1744667073) (mid:=1744672105) (hi:=1744677136) (u:=5032) (v:=5031) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799600640=1744697308 :=
  positive_midpoint (a:=40799109120) (b:=40799600640) (c:=40800092160) (lo:=1744677136) (mid:=1744697308) (hi:=1744717340) (u:=20172) (v:=20032) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799354880=1744687265 :=
  positive_midpoint (a:=40799109120) (b:=40799354880) (c:=40799600640) (lo:=1744677136) (mid:=1744687265) (hi:=1744697308) (u:=10129) (v:=10043) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799232000=1744682185 :=
  positive_midpoint (a:=40799109120) (b:=40799232000) (c:=40799354880) (lo:=1744677136) (mid:=1744682185) (hi:=1744687265) (u:=5049) (v:=5080) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799477760=1744692327 :=
  positive_midpoint (a:=40799354880) (b:=40799477760) (c:=40799600640) (lo:=1744687265) (mid:=1744692327) (hi:=1744697308) (u:=5062) (v:=4981) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799846400=1744707391 :=
  positive_midpoint (a:=40799600640) (b:=40799846400) (c:=40800092160) (lo:=1744697308) (mid:=1744707391) (hi:=1744717340) (u:=10083) (v:=9949) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799723520=1744702396 :=
  positive_midpoint (a:=40799600640) (b:=40799723520) (c:=40799846400) (lo:=1744697308) (mid:=1744702396) (hi:=1744707391) (u:=5088) (v:=4995) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40799969280=1744712363 :=
  positive_midpoint (a:=40799846400) (b:=40799969280) (c:=40800092160) (lo:=1744707391) (mid:=1744712363) (hi:=1744717340) (u:=4972) (v:=4977) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801935360=1744792878 :=
  positive_midpoint (a:=40800092160) (b:=40801935360) (c:=40803778560) (lo:=1744717340) (mid:=1744792878) (hi:=1744868264) (u:=75538) (v:=75386) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801075200=1744757555 :=
  positive_midpoint (a:=40800092160) (b:=40801075200) (c:=40801935360) (lo:=1744717340) (mid:=1744757555) (hi:=1744792878) (u:=40215) (v:=35323) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800583680=1744737448 :=
  positive_midpoint (a:=40800092160) (b:=40800583680) (c:=40801075200) (lo:=1744717340) (mid:=1744737448) (hi:=1744757555) (u:=20108) (v:=20107) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800337920=1744727436 :=
  positive_midpoint (a:=40800092160) (b:=40800337920) (c:=40800583680) (lo:=1744717340) (mid:=1744727436) (hi:=1744737448) (u:=10096) (v:=10012) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800215040=1744722400 :=
  positive_midpoint (a:=40800092160) (b:=40800215040) (c:=40800337920) (lo:=1744717340) (mid:=1744722400) (hi:=1744727436) (u:=5060) (v:=5036) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800460800=1744732475 :=
  positive_midpoint (a:=40800337920) (b:=40800460800) (c:=40800583680) (lo:=1744727436) (mid:=1744732475) (hi:=1744737448) (u:=5039) (v:=4973) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800829440=1744747493 :=
  positive_midpoint (a:=40800583680) (b:=40800829440) (c:=40801075200) (lo:=1744737448) (mid:=1744747493) (hi:=1744757555) (u:=10045) (v:=10062) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800706560=1744742408 :=
  positive_midpoint (a:=40800583680) (b:=40800706560) (c:=40800829440) (lo:=1744737448) (mid:=1744742408) (hi:=1744747493) (u:=4960) (v:=5085) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40800952320=1744752531 :=
  positive_midpoint (a:=40800829440) (b:=40800952320) (c:=40801075200) (lo:=1744747493) (mid:=1744752531) (hi:=1744757555) (u:=5038) (v:=5024) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801566720=1744777756 :=
  positive_midpoint (a:=40801075200) (b:=40801566720) (c:=40801935360) (lo:=1744757555) (mid:=1744777756) (hi:=1744792878) (u:=20201) (v:=15122) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801320960=1744767686 :=
  positive_midpoint (a:=40801075200) (b:=40801320960) (c:=40801566720) (lo:=1744757555) (mid:=1744767686) (hi:=1744777756) (u:=10131) (v:=10070) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801198080=1744762673 :=
  positive_midpoint (a:=40801075200) (b:=40801198080) (c:=40801320960) (lo:=1744757555) (mid:=1744762673) (hi:=1744767686) (u:=5118) (v:=5013) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801443840=1744772620 :=
  positive_midpoint (a:=40801320960) (b:=40801443840) (c:=40801566720) (lo:=1744767686) (mid:=1744772620) (hi:=1744777756) (u:=4934) (v:=5136) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801812480=1744787817 :=
  positive_midpoint (a:=40801566720) (b:=40801812480) (c:=40801935360) (lo:=1744777756) (mid:=1744787817) (hi:=1744792878) (u:=10061) (v:=5061) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801689600=1744782735 :=
  positive_midpoint (a:=40801566720) (b:=40801689600) (c:=40801812480) (lo:=1744777756) (mid:=1744782735) (hi:=1744787817) (u:=4979) (v:=5082) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40801837715=1744788877 :=
  positive_midpoint (a:=40801812480) (b:=40801837715) (c:=40801935360) (lo:=1744787817) (mid:=1744788877) (hi:=1744792878) (u:=1060) (v:=4001) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802795520=1744828111 :=
  positive_midpoint (a:=40801935360) (b:=40802795520) (c:=40803778560) (lo:=1744792878) (mid:=1744828111) (hi:=1744868264) (u:=35233) (v:=40153) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802426880=1744812986 :=
  positive_midpoint (a:=40801935360) (b:=40802426880) (c:=40802795520) (lo:=1744792878) (mid:=1744812986) (hi:=1744828111) (u:=20108) (v:=15125) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802181120=1744802872 :=
  positive_midpoint (a:=40801935360) (b:=40802181120) (c:=40802426880) (lo:=1744792878) (mid:=1744802872) (hi:=1744812986) (u:=9994) (v:=10114) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802058240=1744797882 :=
  positive_midpoint (a:=40801935360) (b:=40802058240) (c:=40802181120) (lo:=1744792878) (mid:=1744797882) (hi:=1744802872) (u:=5004) (v:=4990) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802304000=1744807948 :=
  positive_midpoint (a:=40802181120) (b:=40802304000) (c:=40802426880) (lo:=1744802872) (mid:=1744807948) (hi:=1744812986) (u:=5076) (v:=5038) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802549760=1744818041 :=
  positive_midpoint (a:=40802426880) (b:=40802549760) (c:=40802795520) (lo:=1744812986) (mid:=1744818041) (hi:=1744828111) (u:=5055) (v:=10070) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802503642=1744816158 :=
  positive_midpoint (a:=40802426880) (b:=40802503642) (c:=40802549760) (lo:=1744812986) (mid:=1744816158) (hi:=1744818041) (u:=3172) (v:=1883) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802672640=1744823060 :=
  positive_midpoint (a:=40802549760) (b:=40802672640) (c:=40802795520) (lo:=1744818041) (mid:=1744823060) (hi:=1744828111) (u:=5019) (v:=5051) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803287040=1744848294 :=
  positive_midpoint (a:=40802795520) (b:=40803287040) (c:=40803778560) (lo:=1744828111) (mid:=1744848294) (hi:=1744868264) (u:=20183) (v:=19970) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803041280=1744838260 :=
  positive_midpoint (a:=40802795520) (b:=40803041280) (c:=40803287040) (lo:=1744828111) (mid:=1744838260) (hi:=1744848294) (u:=10149) (v:=10034) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40802918400=1744833167 :=
  positive_midpoint (a:=40802795520) (b:=40802918400) (c:=40803041280) (lo:=1744828111) (mid:=1744833167) (hi:=1744838260) (u:=5056) (v:=5093) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803164160=1744843324 :=
  positive_midpoint (a:=40803041280) (b:=40803164160) (c:=40803287040) (lo:=1744838260) (mid:=1744843324) (hi:=1744848294) (u:=5064) (v:=4970) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803532800=1744858291 :=
  positive_midpoint (a:=40803287040) (b:=40803532800) (c:=40803778560) (lo:=1744848294) (mid:=1744858291) (hi:=1744868264) (u:=9997) (v:=9973) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803409920=1744853341 :=
  positive_midpoint (a:=40803287040) (b:=40803409920) (c:=40803532800) (lo:=1744848294) (mid:=1744853341) (hi:=1744858291) (u:=5047) (v:=4950) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803655680=1744863321 :=
  positive_midpoint (a:=40803532800) (b:=40803655680) (c:=40803778560) (lo:=1744858291) (mid:=1744863321) (hi:=1744868264) (u:=5030) (v:=4943) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank245107FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40798508406:ℕ).primeCounting=1744652783 := c19 h0 h1
theorem rank245087FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40801837714:ℕ).primeCounting=1744788877 := c47 h0 h1
theorem rank245083FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40802503641:ℕ).primeCounting=1744816158 := c53 h0 h1
end ConfirmedCensus40796282880To41299599360
