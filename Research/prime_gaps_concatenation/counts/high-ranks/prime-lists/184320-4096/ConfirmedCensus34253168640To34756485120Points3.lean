module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34253168640To34756485120Boundaries
import ConfirmedCensus34253168640To34756485120Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34253168640To34756485120
theorem c224 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278727680=1476866666 :=
  positive_midpoint (a:=34275164160) (b:=34278727680) (c:=34282414080) (lo:=1476720142) (mid:=1476866666) (hi:=1477018948) (u:=146524) (v:=152282) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276884480=1476790763 :=
  positive_midpoint (a:=34275164160) (b:=34276884480) (c:=34278727680) (lo:=1476720142) (mid:=1476790763) (hi:=1476866666) (u:=70621) (v:=75903) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276024320=1476755388 :=
  positive_midpoint (a:=34275164160) (b:=34276024320) (c:=34276884480) (lo:=1476720142) (mid:=1476755388) (hi:=1476790763) (u:=35246) (v:=35375) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275655680=1476740211 :=
  positive_midpoint (a:=34275164160) (b:=34275655680) (c:=34276024320) (lo:=1476720142) (mid:=1476740211) (hi:=1476755388) (u:=20069) (v:=15177) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275409920=1476730227 :=
  positive_midpoint (a:=34275164160) (b:=34275409920) (c:=34275655680) (lo:=1476720142) (mid:=1476730227) (hi:=1476740211) (u:=10085) (v:=9984) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275287040=1476725215 :=
  positive_midpoint (a:=34275164160) (b:=34275287040) (c:=34275409920) (lo:=1476720142) (mid:=1476725215) (hi:=1476730227) (u:=5073) (v:=5012) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275532800=1476735278 :=
  positive_midpoint (a:=34275409920) (b:=34275532800) (c:=34275655680) (lo:=1476730227) (mid:=1476735278) (hi:=1476740211) (u:=5051) (v:=4933) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275803682=1476746309 :=
  positive_midpoint (a:=34275655680) (b:=34275803682) (c:=34276024320) (lo:=1476740211) (mid:=1476746309) (hi:=1476755388) (u:=6098) (v:=9079) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275778560=1476745246 :=
  positive_midpoint (a:=34275655680) (b:=34275778560) (c:=34275803682) (lo:=1476740211) (mid:=1476745246) (hi:=1476746309) (u:=5035) (v:=1063) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275901440=1476750354 :=
  positive_midpoint (a:=34275803682) (b:=34275901440) (c:=34276024320) (lo:=1476746309) (mid:=1476750354) (hi:=1476755388) (u:=4045) (v:=5034) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276515840=1476775651 :=
  positive_midpoint (a:=34276024320) (b:=34276515840) (c:=34276884480) (lo:=1476755388) (mid:=1476775651) (hi:=1476790763) (u:=20263) (v:=15112) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276270080=1476765534 :=
  positive_midpoint (a:=34276024320) (b:=34276270080) (c:=34276515840) (lo:=1476755388) (mid:=1476765534) (hi:=1476775651) (u:=10146) (v:=10117) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276147200=1476760407 :=
  positive_midpoint (a:=34276024320) (b:=34276147200) (c:=34276270080) (lo:=1476755388) (mid:=1476760407) (hi:=1476765534) (u:=5019) (v:=5127) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276392960=1476770600 :=
  positive_midpoint (a:=34276270080) (b:=34276392960) (c:=34276515840) (lo:=1476765534) (mid:=1476770600) (hi:=1476775651) (u:=5066) (v:=5051) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276743573=1476784986 :=
  positive_midpoint (a:=34276515840) (b:=34276743573) (c:=34276884480) (lo:=1476775651) (mid:=1476784986) (hi:=1476790763) (u:=9335) (v:=5777) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276638720=1476780700 :=
  positive_midpoint (a:=34276515840) (b:=34276638720) (c:=34276743573) (lo:=1476775651) (mid:=1476780700) (hi:=1476784986) (u:=5049) (v:=4286) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34276761600=1476785710 :=
  positive_midpoint (a:=34276743573) (b:=34276761600) (c:=34276884480) (lo:=1476784986) (mid:=1476785710) (hi:=1476790763) (u:=724) (v:=5053) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277867520=1476831203 :=
  positive_midpoint (a:=34276884480) (b:=34277867520) (c:=34278727680) (lo:=1476790763) (mid:=1476831203) (hi:=1476866666) (u:=40440) (v:=35463) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277376000=1476811020 :=
  positive_midpoint (a:=34276884480) (b:=34277376000) (c:=34277867520) (lo:=1476790763) (mid:=1476811020) (hi:=1476831203) (u:=20257) (v:=20183) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277130240=1476800927 :=
  positive_midpoint (a:=34276884480) (b:=34277130240) (c:=34277376000) (lo:=1476790763) (mid:=1476800927) (hi:=1476811020) (u:=10164) (v:=10093) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277007360=1476795829 :=
  positive_midpoint (a:=34276884480) (b:=34277007360) (c:=34277130240) (lo:=1476790763) (mid:=1476795829) (hi:=1476800927) (u:=5066) (v:=5098) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277253120=1476805960 :=
  positive_midpoint (a:=34277130240) (b:=34277253120) (c:=34277376000) (lo:=1476800927) (mid:=1476805960) (hi:=1476811020) (u:=5033) (v:=5060) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277621760=1476821130 :=
  positive_midpoint (a:=34277376000) (b:=34277621760) (c:=34277867520) (lo:=1476811020) (mid:=1476821130) (hi:=1476831203) (u:=10110) (v:=10073) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277498880=1476816132 :=
  positive_midpoint (a:=34277376000) (b:=34277498880) (c:=34277621760) (lo:=1476811020) (mid:=1476816132) (hi:=1476821130) (u:=5112) (v:=4998) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277744640=1476826141 :=
  positive_midpoint (a:=34277621760) (b:=34277744640) (c:=34277867520) (lo:=1476821130) (mid:=1476826141) (hi:=1476831203) (u:=5011) (v:=5062) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278359040=1476851564 :=
  positive_midpoint (a:=34277867520) (b:=34278359040) (c:=34278727680) (lo:=1476831203) (mid:=1476851564) (hi:=1476866666) (u:=20361) (v:=15102) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278113280=1476841300 :=
  positive_midpoint (a:=34277867520) (b:=34278113280) (c:=34278359040) (lo:=1476831203) (mid:=1476841300) (hi:=1476851564) (u:=10097) (v:=10264) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34277990400=1476836298 :=
  positive_midpoint (a:=34277867520) (b:=34277990400) (c:=34278113280) (lo:=1476831203) (mid:=1476836298) (hi:=1476841300) (u:=5095) (v:=5002) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278236160=1476846445 :=
  positive_midpoint (a:=34278113280) (b:=34278236160) (c:=34278359040) (lo:=1476841300) (mid:=1476846445) (hi:=1476851564) (u:=5145) (v:=5119) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278604800=1476861663 :=
  positive_midpoint (a:=34278359040) (b:=34278604800) (c:=34278727680) (lo:=1476851564) (mid:=1476861663) (hi:=1476866666) (u:=10099) (v:=5003) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278481920=1476856579 :=
  positive_midpoint (a:=34278359040) (b:=34278481920) (c:=34278604800) (lo:=1476851564) (mid:=1476856579) (hi:=1476861663) (u:=5015) (v:=5084) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278623508=1476862437 :=
  positive_midpoint (a:=34278604800) (b:=34278623508) (c:=34278727680) (lo:=1476861663) (mid:=1476862437) (hi:=1476866666) (u:=774) (v:=4229) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280570880=1476942748 :=
  positive_midpoint (a:=34278727680) (b:=34280570880) (c:=34282414080) (lo:=1476866666) (mid:=1476942748) (hi:=1477018948) (u:=76082) (v:=76200) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279587840=1476902257 :=
  positive_midpoint (a:=34278727680) (b:=34279587840) (c:=34280570880) (lo:=1476866666) (mid:=1476902257) (hi:=1476942748) (u:=35591) (v:=40491) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279219200=1476887047 :=
  positive_midpoint (a:=34278727680) (b:=34279219200) (c:=34279587840) (lo:=1476866666) (mid:=1476887047) (hi:=1476902257) (u:=20381) (v:=15210) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278973440=1476876904 :=
  positive_midpoint (a:=34278727680) (b:=34278973440) (c:=34279219200) (lo:=1476866666) (mid:=1476876904) (hi:=1476887047) (u:=10238) (v:=10143) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34278850560=1476871812 :=
  positive_midpoint (a:=34278727680) (b:=34278850560) (c:=34278973440) (lo:=1476866666) (mid:=1476871812) (hi:=1476876904) (u:=5146) (v:=5092) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279096320=1476882019 :=
  positive_midpoint (a:=34278973440) (b:=34279096320) (c:=34279219200) (lo:=1476876904) (mid:=1476882019) (hi:=1476887047) (u:=5115) (v:=5028) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279342080=1476892120 :=
  positive_midpoint (a:=34279219200) (b:=34279342080) (c:=34279587840) (lo:=1476887047) (mid:=1476892120) (hi:=1476902257) (u:=5073) (v:=10137) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279328537=1476891566 :=
  positive_midpoint (a:=34279219200) (b:=34279328537) (c:=34279342080) (lo:=1476887047) (mid:=1476891566) (hi:=1476892120) (u:=4519) (v:=554) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279464960=1476897203 :=
  positive_midpoint (a:=34279342080) (b:=34279464960) (c:=34279587840) (lo:=1476892120) (mid:=1476897203) (hi:=1476902257) (u:=5083) (v:=5054) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280079360=1476922536 :=
  positive_midpoint (a:=34279587840) (b:=34280079360) (c:=34280570880) (lo:=1476902257) (mid:=1476922536) (hi:=1476942748) (u:=20279) (v:=20212) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279833600=1476912412 :=
  positive_midpoint (a:=34279587840) (b:=34279833600) (c:=34280079360) (lo:=1476902257) (mid:=1476912412) (hi:=1476922536) (u:=10155) (v:=10124) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279710720=1476907355 :=
  positive_midpoint (a:=34279587840) (b:=34279710720) (c:=34279833600) (lo:=1476902257) (mid:=1476907355) (hi:=1476912412) (u:=5098) (v:=5057) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34279956480=1476917475 :=
  positive_midpoint (a:=34279833600) (b:=34279956480) (c:=34280079360) (lo:=1476912412) (mid:=1476917475) (hi:=1476922536) (u:=5063) (v:=5061) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280325120=1476932658 :=
  positive_midpoint (a:=34280079360) (b:=34280325120) (c:=34280570880) (lo:=1476922536) (mid:=1476932658) (hi:=1476942748) (u:=10122) (v:=10090) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280202240=1476927588 :=
  positive_midpoint (a:=34280079360) (b:=34280202240) (c:=34280325120) (lo:=1476922536) (mid:=1476927588) (hi:=1476932658) (u:=5052) (v:=5070) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280448000=1476937714 :=
  positive_midpoint (a:=34280325120) (b:=34280448000) (c:=34280570880) (lo:=1476932658) (mid:=1476937714) (hi:=1476942748) (u:=5056) (v:=5034) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281553920=1476983262 :=
  positive_midpoint (a:=34280570880) (b:=34281553920) (c:=34282414080) (lo:=1476942748) (mid:=1476983262) (hi:=1477018948) (u:=40514) (v:=35686) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281062400=1476963081 :=
  positive_midpoint (a:=34280570880) (b:=34281062400) (c:=34281553920) (lo:=1476942748) (mid:=1476963081) (hi:=1476983262) (u:=20333) (v:=20181) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280816640=1476952966 :=
  positive_midpoint (a:=34280570880) (b:=34280816640) (c:=34281062400) (lo:=1476942748) (mid:=1476952966) (hi:=1476963081) (u:=10218) (v:=10115) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280693760=1476947804 :=
  positive_midpoint (a:=34280570880) (b:=34280693760) (c:=34280816640) (lo:=1476942748) (mid:=1476947804) (hi:=1476952966) (u:=5056) (v:=5162) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34280939520=1476958036 :=
  positive_midpoint (a:=34280816640) (b:=34280939520) (c:=34281062400) (lo:=1476952966) (mid:=1476958036) (hi:=1476963081) (u:=5070) (v:=5045) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281308160=1476973093 :=
  positive_midpoint (a:=34281062400) (b:=34281308160) (c:=34281553920) (lo:=1476963081) (mid:=1476973093) (hi:=1476983262) (u:=10012) (v:=10169) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281185280=1476968148 :=
  positive_midpoint (a:=34281062400) (b:=34281185280) (c:=34281308160) (lo:=1476963081) (mid:=1476968148) (hi:=1476973093) (u:=5067) (v:=4945) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281431040=1476978130 :=
  positive_midpoint (a:=34281308160) (b:=34281431040) (c:=34281553920) (lo:=1476973093) (mid:=1476978130) (hi:=1476983262) (u:=5037) (v:=5132) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281922560=1476998565 :=
  positive_midpoint (a:=34281553920) (b:=34281922560) (c:=34282414080) (lo:=1476983262) (mid:=1476998565) (hi:=1477018948) (u:=15303) (v:=20383) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281678843=1476988524 :=
  positive_midpoint (a:=34281553920) (b:=34281678843) (c:=34281922560) (lo:=1476983262) (mid:=1476988524) (hi:=1476998565) (u:=5262) (v:=10041) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281676800=1476988427 :=
  positive_midpoint (a:=34281553920) (b:=34281676800) (c:=34281678843) (lo:=1476983262) (mid:=1476988427) (hi:=1476988524) (u:=5165) (v:=97) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34281799680=1476993517 :=
  positive_midpoint (a:=34281678843) (b:=34281799680) (c:=34281922560) (lo:=1476988524) (mid:=1476993517) (hi:=1476998565) (u:=4993) (v:=5048) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34282168320=1477008756 :=
  positive_midpoint (a:=34281922560) (b:=34282168320) (c:=34282414080) (lo:=1476998565) (mid:=1477008756) (hi:=1477018948) (u:=10191) (v:=10192) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34282045440=1477003696 :=
  positive_midpoint (a:=34281922560) (b:=34282045440) (c:=34282168320) (lo:=1476998565) (mid:=1477003696) (hi:=1477008756) (u:=5131) (v:=5060) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34282291200=1477013819 :=
  positive_midpoint (a:=34282168320) (b:=34282291200) (c:=34282414080) (lo:=1477008756) (mid:=1477013819) (hi:=1477018948) (u:=5063) (v:=5129) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank291751FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34275803681:ℕ).primeCounting=1476746309 := c198 h0 h1
theorem rank291743FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34276743572:ℕ).primeCounting=1476784986 := c206 h0 h1
theorem rank291727FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34278623507:ℕ).primeCounting=1476862437 := c223 h0 h1
theorem rank291721FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34279328536:ℕ).primeCounting=1476891566 := c229 h0 h1
theorem rank291701FromCounts (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : (34281678842:ℕ).primeCounting=1476988524 := c250 h0 h1
end ConfirmedCensus34253168640To34756485120
