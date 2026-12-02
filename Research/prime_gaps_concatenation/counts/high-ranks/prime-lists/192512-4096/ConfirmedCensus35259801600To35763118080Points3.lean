module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c224 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285237760=1518335542 :=
  positive_midpoint (a:=35281428480) (b:=35285237760) (c:=35288924160) (lo:=1518178600) (mid:=1518335542) (hi:=1518487176) (u:=156942) (v:=151634) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283394560=1518259373 :=
  positive_midpoint (a:=35281428480) (b:=35283394560) (c:=35285237760) (lo:=1518178600) (mid:=1518259373) (hi:=1518335542) (u:=80773) (v:=76169) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282411520=1518218830 :=
  positive_midpoint (a:=35281428480) (b:=35282411520) (c:=35283394560) (lo:=1518178600) (mid:=1518218830) (hi:=1518259373) (u:=40230) (v:=40543) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281920000=1518198804 :=
  positive_midpoint (a:=35281428480) (b:=35281920000) (c:=35282411520) (lo:=1518178600) (mid:=1518198804) (hi:=1518218830) (u:=20204) (v:=20026) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281674240=1518188677 :=
  positive_midpoint (a:=35281428480) (b:=35281674240) (c:=35281920000) (lo:=1518178600) (mid:=1518188677) (hi:=1518198804) (u:=10077) (v:=10127) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281551360=1518183639 :=
  positive_midpoint (a:=35281428480) (b:=35281551360) (c:=35281674240) (lo:=1518178600) (mid:=1518183639) (hi:=1518188677) (u:=5039) (v:=5038) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281797120=1518193714 :=
  positive_midpoint (a:=35281674240) (b:=35281797120) (c:=35281920000) (lo:=1518188677) (mid:=1518193714) (hi:=1518198804) (u:=5037) (v:=5090) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282165760=1518208897 :=
  positive_midpoint (a:=35281920000) (b:=35282165760) (c:=35282411520) (lo:=1518198804) (mid:=1518208897) (hi:=1518218830) (u:=10093) (v:=9933) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282042880=1518203783 :=
  positive_midpoint (a:=35281920000) (b:=35282042880) (c:=35282165760) (lo:=1518198804) (mid:=1518203783) (hi:=1518208897) (u:=4979) (v:=5114) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282288640=1518213852 :=
  positive_midpoint (a:=35282165760) (b:=35282288640) (c:=35282411520) (lo:=1518208897) (mid:=1518213852) (hi:=1518218830) (u:=4955) (v:=4978) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282903040=1518239277 :=
  positive_midpoint (a:=35282411520) (b:=35282903040) (c:=35283394560) (lo:=1518218830) (mid:=1518239277) (hi:=1518259373) (u:=20447) (v:=20096) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282657280=1518229076 :=
  positive_midpoint (a:=35282411520) (b:=35282657280) (c:=35282903040) (lo:=1518218830) (mid:=1518229076) (hi:=1518239277) (u:=10246) (v:=10201) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282534400=1518223957 :=
  positive_midpoint (a:=35282411520) (b:=35282534400) (c:=35282657280) (lo:=1518218830) (mid:=1518223957) (hi:=1518229076) (u:=5127) (v:=5119) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35282780160=1518234206 :=
  positive_midpoint (a:=35282657280) (b:=35282780160) (c:=35282903040) (lo:=1518229076) (mid:=1518234206) (hi:=1518239277) (u:=5130) (v:=5071) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283148800=1518249280 :=
  positive_midpoint (a:=35282903040) (b:=35283148800) (c:=35283394560) (lo:=1518239277) (mid:=1518249280) (hi:=1518259373) (u:=10003) (v:=10093) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283025920=1518244252 :=
  positive_midpoint (a:=35282903040) (b:=35283025920) (c:=35283148800) (lo:=1518239277) (mid:=1518244252) (hi:=1518249280) (u:=4975) (v:=5028) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283271680=1518254331 :=
  positive_midpoint (a:=35283148800) (b:=35283271680) (c:=35283394560) (lo:=1518249280) (mid:=1518254331) (hi:=1518259373) (u:=5051) (v:=5042) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284377600=1518299912 :=
  positive_midpoint (a:=35283394560) (b:=35284377600) (c:=35285237760) (lo:=1518259373) (mid:=1518299912) (hi:=1518335542) (u:=40539) (v:=35630) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283886080=1518279630 :=
  positive_midpoint (a:=35283394560) (b:=35283886080) (c:=35284377600) (lo:=1518259373) (mid:=1518279630) (hi:=1518299912) (u:=20257) (v:=20282) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283640320=1518269451 :=
  positive_midpoint (a:=35283394560) (b:=35283640320) (c:=35283886080) (lo:=1518259373) (mid:=1518269451) (hi:=1518279630) (u:=10078) (v:=10179) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283517440=1518264435 :=
  positive_midpoint (a:=35283394560) (b:=35283517440) (c:=35283640320) (lo:=1518259373) (mid:=1518264435) (hi:=1518269451) (u:=5062) (v:=5016) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35283763200=1518274576 :=
  positive_midpoint (a:=35283640320) (b:=35283763200) (c:=35283886080) (lo:=1518269451) (mid:=1518274576) (hi:=1518279630) (u:=5125) (v:=5054) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284131840=1518289852 :=
  positive_midpoint (a:=35283886080) (b:=35284131840) (c:=35284377600) (lo:=1518279630) (mid:=1518289852) (hi:=1518299912) (u:=10222) (v:=10060) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284008960=1518284762 :=
  positive_midpoint (a:=35283886080) (b:=35284008960) (c:=35284131840) (lo:=1518279630) (mid:=1518284762) (hi:=1518289852) (u:=5132) (v:=5090) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284254720=1518294866 :=
  positive_midpoint (a:=35284131840) (b:=35284254720) (c:=35284377600) (lo:=1518289852) (mid:=1518294866) (hi:=1518299912) (u:=5014) (v:=5046) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284746240=1518315195 :=
  positive_midpoint (a:=35284377600) (b:=35284746240) (c:=35285237760) (lo:=1518299912) (mid:=1518315195) (hi:=1518335542) (u:=15283) (v:=20347) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284500480=1518305023 :=
  positive_midpoint (a:=35284377600) (b:=35284500480) (c:=35284746240) (lo:=1518299912) (mid:=1518305023) (hi:=1518315195) (u:=5111) (v:=10172) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284445558=1518302762 :=
  positive_midpoint (a:=35284377600) (b:=35284445558) (c:=35284500480) (lo:=1518299912) (mid:=1518302762) (hi:=1518305023) (u:=2850) (v:=2261) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284623360=1518310088 :=
  positive_midpoint (a:=35284500480) (b:=35284623360) (c:=35284746240) (lo:=1518305023) (mid:=1518310088) (hi:=1518315195) (u:=5065) (v:=5107) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284992000=1518325332 :=
  positive_midpoint (a:=35284746240) (b:=35284992000) (c:=35285237760) (lo:=1518315195) (mid:=1518325332) (hi:=1518335542) (u:=10137) (v:=10210) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35284869120=1518320225 :=
  positive_midpoint (a:=35284746240) (b:=35284869120) (c:=35284992000) (lo:=1518315195) (mid:=1518320225) (hi:=1518325332) (u:=5030) (v:=5107) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285114880=1518330457 :=
  positive_midpoint (a:=35284992000) (b:=35285114880) (c:=35285237760) (lo:=1518325332) (mid:=1518330457) (hi:=1518335542) (u:=5125) (v:=5085) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286958080=1518406312 :=
  positive_midpoint (a:=35285237760) (b:=35286958080) (c:=35288924160) (lo:=1518335542) (mid:=1518406312) (hi:=1518487176) (u:=70770) (v:=80864) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286097920=1518371019 :=
  positive_midpoint (a:=35285237760) (b:=35286097920) (c:=35286958080) (lo:=1518335542) (mid:=1518371019) (hi:=1518406312) (u:=35477) (v:=35293) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285606400=1518350763 :=
  positive_midpoint (a:=35285237760) (b:=35285606400) (c:=35286097920) (lo:=1518335542) (mid:=1518350763) (hi:=1518371019) (u:=15221) (v:=20256) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285441580=1518343937 :=
  positive_midpoint (a:=35285237760) (b:=35285441580) (c:=35285606400) (lo:=1518335542) (mid:=1518343937) (hi:=1518350763) (u:=8395) (v:=6826) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285360640=1518340604 :=
  positive_midpoint (a:=35285237760) (b:=35285360640) (c:=35285441580) (lo:=1518335542) (mid:=1518340604) (hi:=1518343937) (u:=5062) (v:=3333) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285483520=1518345679 :=
  positive_midpoint (a:=35285441580) (b:=35285483520) (c:=35285606400) (lo:=1518343937) (mid:=1518345679) (hi:=1518350763) (u:=1742) (v:=5084) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285852160=1518360888 :=
  positive_midpoint (a:=35285606400) (b:=35285852160) (c:=35286097920) (lo:=1518350763) (mid:=1518360888) (hi:=1518371019) (u:=10125) (v:=10131) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285729280=1518355848 :=
  positive_midpoint (a:=35285606400) (b:=35285729280) (c:=35285852160) (lo:=1518350763) (mid:=1518355848) (hi:=1518360888) (u:=5085) (v:=5040) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35285975040=1518365976 :=
  positive_midpoint (a:=35285852160) (b:=35285975040) (c:=35286097920) (lo:=1518360888) (mid:=1518365976) (hi:=1518371019) (u:=5088) (v:=5043) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286466560=1518386122 :=
  positive_midpoint (a:=35286097920) (b:=35286466560) (c:=35286958080) (lo:=1518371019) (mid:=1518386122) (hi:=1518406312) (u:=15103) (v:=20190) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286220800=1518375994 :=
  positive_midpoint (a:=35286097920) (b:=35286220800) (c:=35286466560) (lo:=1518371019) (mid:=1518375994) (hi:=1518386122) (u:=4975) (v:=10128) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286188633=1518374728 :=
  positive_midpoint (a:=35286097920) (b:=35286188633) (c:=35286220800) (lo:=1518371019) (mid:=1518374728) (hi:=1518375994) (u:=3709) (v:=1266) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286343680=1518381017 :=
  positive_midpoint (a:=35286220800) (b:=35286343680) (c:=35286466560) (lo:=1518375994) (mid:=1518381017) (hi:=1518386122) (u:=5023) (v:=5105) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286712320=1518396105 :=
  positive_midpoint (a:=35286466560) (b:=35286712320) (c:=35286958080) (lo:=1518386122) (mid:=1518396105) (hi:=1518406312) (u:=9983) (v:=10207) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286589440=1518391149 :=
  positive_midpoint (a:=35286466560) (b:=35286589440) (c:=35286712320) (lo:=1518386122) (mid:=1518391149) (hi:=1518396105) (u:=5027) (v:=4956) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35286835200=1518401139 :=
  positive_midpoint (a:=35286712320) (b:=35286835200) (c:=35286958080) (lo:=1518396105) (mid:=1518401139) (hi:=1518406312) (u:=5034) (v:=5173) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287941120=1518446717 :=
  positive_midpoint (a:=35286958080) (b:=35287941120) (c:=35288924160) (lo:=1518406312) (mid:=1518446717) (hi:=1518487176) (u:=40405) (v:=40459) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287449600=1518426416 :=
  positive_midpoint (a:=35286958080) (b:=35287449600) (c:=35287941120) (lo:=1518406312) (mid:=1518426416) (hi:=1518446717) (u:=20104) (v:=20301) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287203840=1518416375 :=
  positive_midpoint (a:=35286958080) (b:=35287203840) (c:=35287449600) (lo:=1518406312) (mid:=1518416375) (hi:=1518426416) (u:=10063) (v:=10041) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287080960=1518411369 :=
  positive_midpoint (a:=35286958080) (b:=35287080960) (c:=35287203840) (lo:=1518406312) (mid:=1518411369) (hi:=1518416375) (u:=5057) (v:=5006) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287326720=1518421381 :=
  positive_midpoint (a:=35287203840) (b:=35287326720) (c:=35287449600) (lo:=1518416375) (mid:=1518421381) (hi:=1518426416) (u:=5006) (v:=5035) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287695360=1518436578 :=
  positive_midpoint (a:=35287449600) (b:=35287695360) (c:=35287941120) (lo:=1518426416) (mid:=1518436578) (hi:=1518446717) (u:=10162) (v:=10139) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287572480=1518431497 :=
  positive_midpoint (a:=35287449600) (b:=35287572480) (c:=35287695360) (lo:=1518426416) (mid:=1518431497) (hi:=1518436578) (u:=5081) (v:=5081) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35287818240=1518441675 :=
  positive_midpoint (a:=35287695360) (b:=35287818240) (c:=35287941120) (lo:=1518436578) (mid:=1518441675) (hi:=1518446717) (u:=5097) (v:=5042) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288432640=1518466878 :=
  positive_midpoint (a:=35287941120) (b:=35288432640) (c:=35288924160) (lo:=1518446717) (mid:=1518466878) (hi:=1518487176) (u:=20161) (v:=20298) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288186880=1518456749 :=
  positive_midpoint (a:=35287941120) (b:=35288186880) (c:=35288432640) (lo:=1518446717) (mid:=1518456749) (hi:=1518466878) (u:=10032) (v:=10129) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288064000=1518451705 :=
  positive_midpoint (a:=35287941120) (b:=35288064000) (c:=35288186880) (lo:=1518446717) (mid:=1518451705) (hi:=1518456749) (u:=4988) (v:=5044) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288309760=1518461907 :=
  positive_midpoint (a:=35288186880) (b:=35288309760) (c:=35288432640) (lo:=1518456749) (mid:=1518461907) (hi:=1518466878) (u:=5158) (v:=4971) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288678400=1518477053 :=
  positive_midpoint (a:=35288432640) (b:=35288678400) (c:=35288924160) (lo:=1518466878) (mid:=1518477053) (hi:=1518487176) (u:=10175) (v:=10123) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288555520=1518471960 :=
  positive_midpoint (a:=35288432640) (b:=35288555520) (c:=35288678400) (lo:=1518466878) (mid:=1518471960) (hi:=1518477053) (u:=5082) (v:=5093) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288801280=1518482080 :=
  positive_midpoint (a:=35288678400) (b:=35288801280) (c:=35288924160) (lo:=1518477053) (mid:=1518482080) (hi:=1518487176) (u:=5027) (v:=5096) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank283411FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35284445557:ℕ).primeCounting=1518302762 := c217 h0 h1
theorem rank283403FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35285441579:ℕ).primeCounting=1518343937 := c226 h0 h1
theorem rank283397FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35286188632:ℕ).primeCounting=1518374728 := c233 h0 h1
end ConfirmedCensus35259801600To35763118080
