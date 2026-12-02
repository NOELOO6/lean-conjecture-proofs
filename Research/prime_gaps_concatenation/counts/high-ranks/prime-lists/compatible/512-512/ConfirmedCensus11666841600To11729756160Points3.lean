module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11666841600To11729756160Boundaries
import ConfirmedCensus11666841600To11729756160Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11666841600To11729756160
theorem c224 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682938880=527887554 :=
  positive_midpoint (a:=11680481280) (b:=11682938880) (c:=11685273600) (lo:=527781313) (mid:=527887554) (hi:=527988481) (u:=106241) (v:=100927) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681587200=527829177 :=
  positive_midpoint (a:=11680481280) (b:=11681587200) (c:=11682938880) (lo:=527781313) (mid:=527829177) (hi:=527887554) (u:=47864) (v:=58377) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681095680=527807834 :=
  positive_midpoint (a:=11680481280) (b:=11681095680) (c:=11681587200) (lo:=527781313) (mid:=527807834) (hi:=527829177) (u:=26521) (v:=21343) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680728317=527791913 :=
  positive_midpoint (a:=11680481280) (b:=11680728317) (c:=11681095680) (lo:=527781313) (mid:=527791913) (hi:=527807834) (u:=10600) (v:=15921) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680646454=527788424 :=
  positive_midpoint (a:=11680481280) (b:=11680646454) (c:=11680728317) (lo:=527781313) (mid:=527788424) (hi:=527791913) (u:=7111) (v:=3489) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680604160=527786632 :=
  positive_midpoint (a:=11680481280) (b:=11680604160) (c:=11680646454) (lo:=527781313) (mid:=527786632) (hi:=527788424) (u:=5319) (v:=1792) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680727040=527791849 :=
  positive_midpoint (a:=11680646454) (b:=11680727040) (c:=11680728317) (lo:=527788424) (mid:=527791849) (hi:=527791913) (u:=3425) (v:=64) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680892047=527799033 :=
  positive_midpoint (a:=11680728317) (b:=11680892047) (c:=11681095680) (lo:=527791913) (mid:=527799033) (hi:=527807834) (u:=7120) (v:=8801) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680849920=527797185 :=
  positive_midpoint (a:=11680728317) (b:=11680849920) (c:=11680892047) (lo:=527791913) (mid:=527797185) (hi:=527799033) (u:=5272) (v:=1848) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11680972800=527802442 :=
  positive_midpoint (a:=11680892047) (b:=11680972800) (c:=11681095680) (lo:=527799033) (mid:=527802442) (hi:=527807834) (u:=3409) (v:=5392) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681341440=527818580 :=
  positive_midpoint (a:=11681095680) (b:=11681341440) (c:=11681587200) (lo:=527807834) (mid:=527818580) (hi:=527829177) (u:=10746) (v:=10597) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681218560=527813212 :=
  positive_midpoint (a:=11681095680) (b:=11681218560) (c:=11681341440) (lo:=527807834) (mid:=527813212) (hi:=527818580) (u:=5378) (v:=5368) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681137650=527809655 :=
  positive_midpoint (a:=11681095680) (b:=11681137650) (c:=11681218560) (lo:=527807834) (mid:=527809655) (hi:=527813212) (u:=1821) (v:=3557) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681246810=527814421 :=
  positive_midpoint (a:=11681218560) (b:=11681246810) (c:=11681341440) (lo:=527813212) (mid:=527814421) (hi:=527818580) (u:=1209) (v:=4159) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681464320=527823883 :=
  positive_midpoint (a:=11681341440) (b:=11681464320) (c:=11681587200) (lo:=527818580) (mid:=527823883) (hi:=527829177) (u:=5303) (v:=5294) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681410554=527821546 :=
  positive_midpoint (a:=11681341440) (b:=11681410554) (c:=11681464320) (lo:=527818580) (mid:=527821546) (hi:=527823883) (u:=2966) (v:=2337) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681465137=527823921 :=
  positive_midpoint (a:=11681464320) (b:=11681465137) (c:=11681587200) (lo:=527823883) (mid:=527823921) (hi:=527829177) (u:=38) (v:=5256) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682283934=527859273 :=
  positive_midpoint (a:=11681587200) (b:=11682283934) (c:=11682938880) (lo:=527829177) (mid:=527859273) (hi:=527887554) (u:=30096) (v:=28281) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681955840=527845103 :=
  positive_midpoint (a:=11681587200) (b:=11681955840) (c:=11682283934) (lo:=527829177) (mid:=527845103) (hi:=527859273) (u:=15926) (v:=14170) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681710080=527834453 :=
  positive_midpoint (a:=11681587200) (b:=11681710080) (c:=11681955840) (lo:=527829177) (mid:=527834453) (hi:=527845103) (u:=5276) (v:=10650) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681656179=527832098 :=
  positive_midpoint (a:=11681587200) (b:=11681656179) (c:=11681710080) (lo:=527829177) (mid:=527832098) (hi:=527834453) (u:=2921) (v:=2355) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681832960=527839755 :=
  positive_midpoint (a:=11681710080) (b:=11681832960) (c:=11681955840) (lo:=527834453) (mid:=527839755) (hi:=527845103) (u:=5302) (v:=5348) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682078720=527850374 :=
  positive_midpoint (a:=11681955840) (b:=11682078720) (c:=11682283934) (lo:=527845103) (mid:=527850374) (hi:=527859273) (u:=5271) (v:=8899) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11681956401=527845126 :=
  positive_midpoint (a:=11681955840) (b:=11681956401) (c:=11682078720) (lo:=527845103) (mid:=527845126) (hi:=527850374) (u:=23) (v:=5248) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682201600=527855651 :=
  positive_midpoint (a:=11682078720) (b:=11682201600) (c:=11682283934) (lo:=527850374) (mid:=527855651) (hi:=527859273) (u:=5277) (v:=3622) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682475003=527867603 :=
  positive_midpoint (a:=11682283934) (b:=11682475003) (c:=11682938880) (lo:=527859273) (mid:=527867603) (hi:=527887554) (u:=8330) (v:=19951) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682393115=527864053 :=
  positive_midpoint (a:=11682283934) (b:=11682393115) (c:=11682475003) (lo:=527859273) (mid:=527864053) (hi:=527867603) (u:=4780) (v:=3550) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682324480=527861038 :=
  positive_midpoint (a:=11682283934) (b:=11682324480) (c:=11682393115) (lo:=527859273) (mid:=527861038) (hi:=527864053) (u:=1765) (v:=3015) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682447360=527866356 :=
  positive_midpoint (a:=11682393115) (b:=11682447360) (c:=11682475003) (lo:=527864053) (mid:=527866356) (hi:=527867603) (u:=2303) (v:=1247) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682693120=527877021 :=
  positive_midpoint (a:=11682475003) (b:=11682693120) (c:=11682938880) (lo:=527867603) (mid:=527877021) (hi:=527887554) (u:=9418) (v:=10533) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682570240=527871712 :=
  positive_midpoint (a:=11682475003) (b:=11682570240) (c:=11682693120) (lo:=527867603) (mid:=527871712) (hi:=527877021) (u:=4109) (v:=5309) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682816000=527882246 :=
  positive_midpoint (a:=11682693120) (b:=11682816000) (c:=11682938880) (lo:=527877021) (mid:=527882246) (hi:=527887554) (u:=5225) (v:=5308) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684044800=527935251 :=
  positive_midpoint (a:=11682938880) (b:=11684044800) (c:=11685273600) (lo:=527887554) (mid:=527935251) (hi:=527988481) (u:=47697) (v:=53230) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683430400=527908691 :=
  positive_midpoint (a:=11682938880) (b:=11683430400) (c:=11684044800) (lo:=527887554) (mid:=527908691) (hi:=527935251) (u:=21137) (v:=26560) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683184640=527898088 :=
  positive_midpoint (a:=11682938880) (b:=11683184640) (c:=11683430400) (lo:=527887554) (mid:=527898088) (hi:=527908691) (u:=10534) (v:=10603) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683061760=527892795 :=
  positive_midpoint (a:=11682938880) (b:=11683061760) (c:=11683184640) (lo:=527887554) (mid:=527892795) (hi:=527898088) (u:=5241) (v:=5293) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11682966352=527888726 :=
  positive_midpoint (a:=11682938880) (b:=11682966352) (c:=11683061760) (lo:=527887554) (mid:=527888726) (hi:=527892795) (u:=1172) (v:=4069) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683102846=527894554 :=
  positive_midpoint (a:=11683061760) (b:=11683102846) (c:=11683184640) (lo:=527892795) (mid:=527894554) (hi:=527898088) (u:=1759) (v:=3534) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683307520=527903403 :=
  positive_midpoint (a:=11683184640) (b:=11683307520) (c:=11683430400) (lo:=527898088) (mid:=527903403) (hi:=527908691) (u:=5315) (v:=5288) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683293942=527902841 :=
  positive_midpoint (a:=11683184640) (b:=11683293942) (c:=11683307520) (lo:=527898088) (mid:=527902841) (hi:=527903403) (u:=4753) (v:=562) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683348542=527905164 :=
  positive_midpoint (a:=11683307520) (b:=11683348542) (c:=11683430400) (lo:=527903403) (mid:=527905164) (hi:=527908691) (u:=1761) (v:=3527) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683758058=527922957 :=
  positive_midpoint (a:=11683430400) (b:=11683758058) (c:=11684044800) (lo:=527908691) (mid:=527922957) (hi:=527935251) (u:=14266) (v:=12294) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683594248=527915808 :=
  positive_midpoint (a:=11683430400) (b:=11683594248) (c:=11683758058) (lo:=527908691) (mid:=527915808) (hi:=527922957) (u:=7117) (v:=7149) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683553280=527914027 :=
  positive_midpoint (a:=11683430400) (b:=11683553280) (c:=11683594248) (lo:=527908691) (mid:=527914027) (hi:=527915808) (u:=5336) (v:=1781) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683676160=527919327 :=
  positive_midpoint (a:=11683594248) (b:=11683676160) (c:=11683758058) (lo:=527915808) (mid:=527919327) (hi:=527922957) (u:=3519) (v:=3630) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683799040=527924722 :=
  positive_midpoint (a:=11683758058) (b:=11683799040) (c:=11684044800) (lo:=527922957) (mid:=527924722) (hi:=527935251) (u:=1765) (v:=10529) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683785360=527924117 :=
  positive_midpoint (a:=11683758058) (b:=11683785360) (c:=11683799040) (lo:=527922957) (mid:=527924117) (hi:=527924722) (u:=1160) (v:=605) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11683921920=527930008 :=
  positive_midpoint (a:=11683799040) (b:=11683921920) (c:=11684044800) (lo:=527924722) (mid:=527930008) (hi:=527935251) (u:=5286) (v:=5243) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684659200=527961915 :=
  positive_midpoint (a:=11684044800) (b:=11684659200) (c:=11685273600) (lo:=527935251) (mid:=527961915) (hi:=527988481) (u:=26664) (v:=26566) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684276820=527945462 :=
  positive_midpoint (a:=11684044800) (b:=11684276820) (c:=11684659200) (lo:=527935251) (mid:=527945462) (hi:=527961915) (u:=10211) (v:=16453) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684167680=527940659 :=
  positive_midpoint (a:=11684044800) (b:=11684167680) (c:=11684276820) (lo:=527935251) (mid:=527940659) (hi:=527945462) (u:=5408) (v:=4803) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684112995=527938289 :=
  positive_midpoint (a:=11684044800) (b:=11684112995) (c:=11684167680) (lo:=527935251) (mid:=527938289) (hi:=527940659) (u:=3038) (v:=2370) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684194907=527941854 :=
  positive_midpoint (a:=11684167680) (b:=11684194907) (c:=11684276820) (lo:=527940659) (mid:=527941854) (hi:=527945462) (u:=1195) (v:=3608) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684413440=527951318 :=
  positive_midpoint (a:=11684276820) (b:=11684413440) (c:=11684659200) (lo:=527945462) (mid:=527951318) (hi:=527961915) (u:=5856) (v:=10597) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684290560=527946025 :=
  positive_midpoint (a:=11684276820) (b:=11684290560) (c:=11684413440) (lo:=527945462) (mid:=527946025) (hi:=527951318) (u:=563) (v:=5293) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684536320=527956673 :=
  positive_midpoint (a:=11684413440) (b:=11684536320) (c:=11684659200) (lo:=527951318) (mid:=527956673) (hi:=527961915) (u:=5355) (v:=5242) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11685027840=527977881 :=
  positive_midpoint (a:=11684659200) (b:=11685027840) (c:=11685273600) (lo:=527961915) (mid:=527977881) (hi:=527988481) (u:=15966) (v:=10600) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684782080=527967234 :=
  positive_midpoint (a:=11684659200) (b:=11684782080) (c:=11685027840) (lo:=527961915) (mid:=527967234) (hi:=527977881) (u:=5319) (v:=10647) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684686401=527963109 :=
  positive_midpoint (a:=11684659200) (b:=11684686401) (c:=11684782080) (lo:=527961915) (mid:=527963109) (hi:=527967234) (u:=1194) (v:=4125) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11684904960=527972542 :=
  positive_midpoint (a:=11684782080) (b:=11684904960) (c:=11685027840) (lo:=527967234) (mid:=527972542) (hi:=527977881) (u:=5308) (v:=5339) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11685150720=527983184 :=
  positive_midpoint (a:=11685027840) (b:=11685150720) (c:=11685273600) (lo:=527977881) (mid:=527983184) (hi:=527988481) (u:=5303) (v:=5297) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11685150628=527983180 :=
  positive_midpoint (a:=11685027840) (b:=11685150628) (c:=11685150720) (lo:=527977881) (mid:=527983180) (hi:=527983184) (u:=5299) (v:=4) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : Nat.count Nat.Prime 11685232554=527986753 :=
  positive_midpoint (a:=11685150720) (b:=11685232554) (c:=11685273600) (lo:=527983184) (mid:=527986753) (hi:=527988481) (u:=3569) (v:=1728) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank856117FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11680646453:ℕ).primeCounting=527788424 := c194 h0 h1
theorem rank856111FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11680728316:ℕ).primeCounting=527791913 := c196 h0 h1
theorem rank856099FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11680892046:ℕ).primeCounting=527799033 := c198 h0 h1
theorem rank856081FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11681137649:ℕ).primeCounting=527809655 := c201 h0 h1
theorem rank856073FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11681246809:ℕ).primeCounting=527814421 := c203 h0 h1
theorem rank856061FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11681410553:ℕ).primeCounting=527821546 := c205 h0 h1
theorem rank856057FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11681465136:ℕ).primeCounting=527823921 := c207 h0 h1
theorem rank856043FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11681656178:ℕ).primeCounting=527832098 := c209 h0 h1
theorem rank856021FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11681956400:ℕ).primeCounting=527845126 := c213 h0 h1
theorem rank855997FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11682283933:ℕ).primeCounting=527859273 := c216 h0 h1
theorem rank855989FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11682393114:ℕ).primeCounting=527864053 := c218 h0 h1
theorem rank855983FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11682475002:ℕ).primeCounting=527867603 := c220 h0 h1
theorem rank855947FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11682966351:ℕ).primeCounting=527888726 := c225 h0 h1
theorem rank855937FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11683102845:ℕ).primeCounting=527894554 := c227 h0 h1
theorem rank855923FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11683293941:ℕ).primeCounting=527902841 := c229 h0 h1
theorem rank855919FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11683348541:ℕ).primeCounting=527905164 := c231 h0 h1
theorem rank855901FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11683594247:ℕ).primeCounting=527915808 := c234 h0 h1
theorem rank855889FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11683758057:ℕ).primeCounting=527922957 := c236 h0 h1
theorem rank855887FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11683785359:ℕ).primeCounting=527924117 := c237 h0 h1
theorem rank855863FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11684112994:ℕ).primeCounting=527938289 := c241 h0 h1
theorem rank855857FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11684194906:ℕ).primeCounting=527941854 := c243 h0 h1
theorem rank855851FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11684276819:ℕ).primeCounting=527945462 := c244 h0 h1
theorem rank855821FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11684686400:ℕ).primeCounting=527963109 := c249 h0 h1
theorem rank855787FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11685150627:ℕ).primeCounting=527983180 := c253 h0 h1
theorem rank855781FromCounts (h0 : Nat.count Nat.Prime 11666841600=527192998) (h1 : Nat.count Nat.Prime 11729756160=529907158) : (11685232553:ℕ).primeCounting=527986753 := c255 h0 h1
end ConfirmedCensus11666841600To11729756160
