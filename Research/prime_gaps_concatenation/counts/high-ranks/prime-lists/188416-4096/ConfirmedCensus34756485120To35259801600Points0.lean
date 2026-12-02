module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34756485120To35259801600Boundaries
import ConfirmedCensus34756485120To35259801600Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34756485120To35259801600
theorem c32 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760171520=1496709151 :=
  positive_midpoint (a:=34756485120) (b:=34760171520) (c:=34763735040) (lo:=1496557423) (mid:=1496709151) (hi:=1496856054) (u:=151728) (v:=146903) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758328320=1496633210 :=
  positive_midpoint (a:=34756485120) (b:=34758328320) (c:=34760171520) (lo:=1496557423) (mid:=1496633210) (hi:=1496709151) (u:=75787) (v:=75941) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757468160=1496597908 :=
  positive_midpoint (a:=34756485120) (b:=34757468160) (c:=34758328320) (lo:=1496557423) (mid:=1496597908) (hi:=1496633210) (u:=40485) (v:=35302) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34756976640=1496577666 :=
  positive_midpoint (a:=34756485120) (b:=34756976640) (c:=34757468160) (lo:=1496557423) (mid:=1496577666) (hi:=1496597908) (u:=20243) (v:=20242) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34756730880=1496567535 :=
  positive_midpoint (a:=34756485120) (b:=34756730880) (c:=34756976640) (lo:=1496557423) (mid:=1496567535) (hi:=1496577666) (u:=10112) (v:=10131) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34756608000=1496562466 :=
  positive_midpoint (a:=34756485120) (b:=34756608000) (c:=34756730880) (lo:=1496557423) (mid:=1496562466) (hi:=1496567535) (u:=5043) (v:=5069) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34756853760=1496572604 :=
  positive_midpoint (a:=34756730880) (b:=34756853760) (c:=34756976640) (lo:=1496567535) (mid:=1496572604) (hi:=1496577666) (u:=5069) (v:=5062) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757222400=1496587735 :=
  positive_midpoint (a:=34756976640) (b:=34757222400) (c:=34757468160) (lo:=1496577666) (mid:=1496587735) (hi:=1496597908) (u:=10069) (v:=10173) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757099520=1496582666 :=
  positive_midpoint (a:=34756976640) (b:=34757099520) (c:=34757222400) (lo:=1496577666) (mid:=1496582666) (hi:=1496587735) (u:=5000) (v:=5069) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757345280=1496592846 :=
  positive_midpoint (a:=34757222400) (b:=34757345280) (c:=34757468160) (lo:=1496587735) (mid:=1496592846) (hi:=1496597908) (u:=5111) (v:=5062) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757959680=1496618087 :=
  positive_midpoint (a:=34757468160) (b:=34757959680) (c:=34758328320) (lo:=1496597908) (mid:=1496618087) (hi:=1496633210) (u:=20179) (v:=15123) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757713920=1496608035 :=
  positive_midpoint (a:=34757468160) (b:=34757713920) (c:=34757959680) (lo:=1496597908) (mid:=1496608035) (hi:=1496618087) (u:=10127) (v:=10052) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757591040=1496602982 :=
  positive_midpoint (a:=34757468160) (b:=34757591040) (c:=34757713920) (lo:=1496597908) (mid:=1496602982) (hi:=1496608035) (u:=5074) (v:=5053) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34757836800=1496613049 :=
  positive_midpoint (a:=34757713920) (b:=34757836800) (c:=34757959680) (lo:=1496608035) (mid:=1496613049) (hi:=1496618087) (u:=5014) (v:=5038) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758205440=1496628150 :=
  positive_midpoint (a:=34757959680) (b:=34758205440) (c:=34758328320) (lo:=1496618087) (mid:=1496628150) (hi:=1496633210) (u:=10063) (v:=5060) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758082560=1496623162 :=
  positive_midpoint (a:=34757959680) (b:=34758082560) (c:=34758205440) (lo:=1496618087) (mid:=1496623162) (hi:=1496628150) (u:=5075) (v:=4988) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758308105=1496632393 :=
  positive_midpoint (a:=34758205440) (b:=34758308105) (c:=34758328320) (lo:=1496628150) (mid:=1496632393) (hi:=1496633210) (u:=4243) (v:=817) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759311360=1496673609 :=
  positive_midpoint (a:=34758328320) (b:=34759311360) (c:=34760171520) (lo:=1496633210) (mid:=1496673609) (hi:=1496709151) (u:=40399) (v:=35542) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758819840=1496653396 :=
  positive_midpoint (a:=34758328320) (b:=34758819840) (c:=34759311360) (lo:=1496633210) (mid:=1496653396) (hi:=1496673609) (u:=20186) (v:=20213) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758574080=1496643326 :=
  positive_midpoint (a:=34758328320) (b:=34758574080) (c:=34758819840) (lo:=1496633210) (mid:=1496643326) (hi:=1496653396) (u:=10116) (v:=10070) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758451200=1496638266 :=
  positive_midpoint (a:=34758328320) (b:=34758451200) (c:=34758574080) (lo:=1496633210) (mid:=1496638266) (hi:=1496643326) (u:=5056) (v:=5060) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758696960=1496648448 :=
  positive_midpoint (a:=34758574080) (b:=34758696960) (c:=34758819840) (lo:=1496643326) (mid:=1496648448) (hi:=1496653396) (u:=5122) (v:=4948) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759065600=1496663551 :=
  positive_midpoint (a:=34758819840) (b:=34759065600) (c:=34759311360) (lo:=1496653396) (mid:=1496663551) (hi:=1496673609) (u:=10155) (v:=10058) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34758942720=1496658466 :=
  positive_midpoint (a:=34758819840) (b:=34758942720) (c:=34759065600) (lo:=1496653396) (mid:=1496658466) (hi:=1496663551) (u:=5070) (v:=5085) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759188480=1496668571 :=
  positive_midpoint (a:=34759065600) (b:=34759188480) (c:=34759311360) (lo:=1496663551) (mid:=1496668571) (hi:=1496673609) (u:=5020) (v:=5038) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759757934=1496692045 :=
  positive_midpoint (a:=34759311360) (b:=34759757934) (c:=34760171520) (lo:=1496673609) (mid:=1496692045) (hi:=1496709151) (u:=18436) (v:=17106) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759557120=1496683734 :=
  positive_midpoint (a:=34759311360) (b:=34759557120) (c:=34759757934) (lo:=1496673609) (mid:=1496683734) (hi:=1496692045) (u:=10125) (v:=8311) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759434240=1496678655 :=
  positive_midpoint (a:=34759311360) (b:=34759434240) (c:=34759557120) (lo:=1496673609) (mid:=1496678655) (hi:=1496683734) (u:=5046) (v:=5079) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759680000=1496688838 :=
  positive_midpoint (a:=34759557120) (b:=34759680000) (c:=34759757934) (lo:=1496683734) (mid:=1496688838) (hi:=1496692045) (u:=5104) (v:=3207) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759925760=1496699087 :=
  positive_midpoint (a:=34759757934) (b:=34759925760) (c:=34760171520) (lo:=1496692045) (mid:=1496699087) (hi:=1496709151) (u:=7042) (v:=10064) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34759802880=1496693927 :=
  positive_midpoint (a:=34759757934) (b:=34759802880) (c:=34759925760) (lo:=1496692045) (mid:=1496693927) (hi:=1496699087) (u:=1882) (v:=5160) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760048640=1496704147 :=
  positive_midpoint (a:=34759925760) (b:=34760048640) (c:=34760171520) (lo:=1496699087) (mid:=1496704147) (hi:=1496709151) (u:=5060) (v:=5004) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761932903=1496781895 :=
  positive_midpoint (a:=34760171520) (b:=34761932903) (c:=34763735040) (lo:=1496709151) (mid:=1496781895) (hi:=1496856054) (u:=72744) (v:=74159) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761031680=1496744605 :=
  positive_midpoint (a:=34760171520) (b:=34761031680) (c:=34761932903) (lo:=1496709151) (mid:=1496744605) (hi:=1496781895) (u:=35454) (v:=37290) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760663040=1496729339 :=
  positive_midpoint (a:=34760171520) (b:=34760663040) (c:=34761031680) (lo:=1496709151) (mid:=1496729339) (hi:=1496744605) (u:=20188) (v:=15266) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760417280=1496719181 :=
  positive_midpoint (a:=34760171520) (b:=34760417280) (c:=34760663040) (lo:=1496709151) (mid:=1496719181) (hi:=1496729339) (u:=10030) (v:=10158) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760294400=1496714179 :=
  positive_midpoint (a:=34760171520) (b:=34760294400) (c:=34760417280) (lo:=1496709151) (mid:=1496714179) (hi:=1496719181) (u:=5028) (v:=5002) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760540160=1496724265 :=
  positive_midpoint (a:=34760417280) (b:=34760540160) (c:=34760663040) (lo:=1496719181) (mid:=1496724265) (hi:=1496729339) (u:=5084) (v:=5074) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760785920=1496734403 :=
  positive_midpoint (a:=34760663040) (b:=34760785920) (c:=34761031680) (lo:=1496729339) (mid:=1496734403) (hi:=1496744605) (u:=5064) (v:=10202) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760724553=1496731879 :=
  positive_midpoint (a:=34760663040) (b:=34760724553) (c:=34760785920) (lo:=1496729339) (mid:=1496731879) (hi:=1496734403) (u:=2540) (v:=2524) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34760908800=1496739509 :=
  positive_midpoint (a:=34760785920) (b:=34760908800) (c:=34761031680) (lo:=1496734403) (mid:=1496739509) (hi:=1496744605) (u:=5106) (v:=5096) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761523200=1496764979 :=
  positive_midpoint (a:=34761031680) (b:=34761523200) (c:=34761932903) (lo:=1496744605) (mid:=1496764979) (hi:=1496781895) (u:=20374) (v:=16916) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761277440=1496754855 :=
  positive_midpoint (a:=34761031680) (b:=34761277440) (c:=34761523200) (lo:=1496744605) (mid:=1496754855) (hi:=1496764979) (u:=10250) (v:=10124) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761154560=1496749718 :=
  positive_midpoint (a:=34761031680) (b:=34761154560) (c:=34761277440) (lo:=1496744605) (mid:=1496749718) (hi:=1496754855) (u:=5113) (v:=5137) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761400320=1496759896 :=
  positive_midpoint (a:=34761277440) (b:=34761400320) (c:=34761523200) (lo:=1496754855) (mid:=1496759896) (hi:=1496764979) (u:=5041) (v:=5083) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761768960=1496775130 :=
  positive_midpoint (a:=34761523200) (b:=34761768960) (c:=34761932903) (lo:=1496764979) (mid:=1496775130) (hi:=1496781895) (u:=10151) (v:=6765) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761646080=1496769992 :=
  positive_midpoint (a:=34761523200) (b:=34761646080) (c:=34761768960) (lo:=1496764979) (mid:=1496769992) (hi:=1496775130) (u:=5013) (v:=5138) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34761891840=1496780176 :=
  positive_midpoint (a:=34761768960) (b:=34761891840) (c:=34761932903) (lo:=1496775130) (mid:=1496780176) (hi:=1496781895) (u:=5046) (v:=1719) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762752000=1496815640 :=
  positive_midpoint (a:=34761932903) (b:=34762752000) (c:=34763735040) (lo:=1496781895) (mid:=1496815640) (hi:=1496856054) (u:=33745) (v:=40414) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762260480=1496795458 :=
  positive_midpoint (a:=34761932903) (b:=34762260480) (c:=34762752000) (lo:=1496781895) (mid:=1496795458) (hi:=1496815640) (u:=13563) (v:=20182) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762137600=1496790400 :=
  positive_midpoint (a:=34761932903) (b:=34762137600) (c:=34762260480) (lo:=1496781895) (mid:=1496790400) (hi:=1496795458) (u:=8505) (v:=5058) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762014720=1496785338 :=
  positive_midpoint (a:=34761932903) (b:=34762014720) (c:=34762137600) (lo:=1496781895) (mid:=1496785338) (hi:=1496790400) (u:=3443) (v:=5062) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762174583=1496791915 :=
  positive_midpoint (a:=34762137600) (b:=34762174583) (c:=34762260480) (lo:=1496790400) (mid:=1496791915) (hi:=1496795458) (u:=1515) (v:=3543) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762506240=1496805619 :=
  positive_midpoint (a:=34762260480) (b:=34762506240) (c:=34762752000) (lo:=1496795458) (mid:=1496805619) (hi:=1496815640) (u:=10161) (v:=10021) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762383360=1496800535 :=
  positive_midpoint (a:=34762260480) (b:=34762383360) (c:=34762506240) (lo:=1496795458) (mid:=1496800535) (hi:=1496805619) (u:=5077) (v:=5084) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762629120=1496810648 :=
  positive_midpoint (a:=34762506240) (b:=34762629120) (c:=34762752000) (lo:=1496805619) (mid:=1496810648) (hi:=1496815640) (u:=5029) (v:=4992) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34763243520=1496835901 :=
  positive_midpoint (a:=34762752000) (b:=34763243520) (c:=34763735040) (lo:=1496815640) (mid:=1496835901) (hi:=1496856054) (u:=20261) (v:=20153) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762997760=1496825721 :=
  positive_midpoint (a:=34762752000) (b:=34762997760) (c:=34763243520) (lo:=1496815640) (mid:=1496825721) (hi:=1496835901) (u:=10081) (v:=10180) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34762874880=1496820679 :=
  positive_midpoint (a:=34762752000) (b:=34762874880) (c:=34762997760) (lo:=1496815640) (mid:=1496820679) (hi:=1496825721) (u:=5039) (v:=5042) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34763120640=1496830818 :=
  positive_midpoint (a:=34762997760) (b:=34763120640) (c:=34763243520) (lo:=1496825721) (mid:=1496830818) (hi:=1496835901) (u:=5097) (v:=5083) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34763489280=1496845923 :=
  positive_midpoint (a:=34763243520) (b:=34763489280) (c:=34763735040) (lo:=1496835901) (mid:=1496845923) (hi:=1496856054) (u:=10022) (v:=10131) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34763366400=1496840930 :=
  positive_midpoint (a:=34763243520) (b:=34763366400) (c:=34763489280) (lo:=1496835901) (mid:=1496840930) (hi:=1496845923) (u:=5029) (v:=4993) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34763612160=1496850999 :=
  positive_midpoint (a:=34763489280) (b:=34763612160) (c:=34763735040) (lo:=1496845923) (mid:=1496850999) (hi:=1496856054) (u:=5076) (v:=5055) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank287701FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34758308104:ℕ).primeCounting=1496632393 := c15 h0 h1
theorem rank287689FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34759757933:ℕ).primeCounting=1496692045 := c28 h0 h1
theorem rank287681FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34760724552:ℕ).primeCounting=1496731879 := c37 h0 h1
theorem rank287671FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34761932902:ℕ).primeCounting=1496781895 := c48 h0 h1
theorem rank287669FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34762174582:ℕ).primeCounting=1496791915 := c51 h0 h1
end ConfirmedCensus34756485120To35259801600
