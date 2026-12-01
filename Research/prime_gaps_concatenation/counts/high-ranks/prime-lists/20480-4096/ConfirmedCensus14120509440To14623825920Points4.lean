module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c288 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144348160=633616202 :=
  positive_midpoint (a:=14141644800) (b:=14144348160) (c:=14147051520) (lo:=633500329) (mid:=633616202) (hi:=633731902) (u:=115873) (v:=115700) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142996480=633558345 :=
  positive_midpoint (a:=14141644800) (b:=14142996480) (c:=14144348160) (lo:=633500329) (mid:=633558345) (hi:=633616202) (u:=58016) (v:=57857) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142259200=633526637 :=
  positive_midpoint (a:=14141644800) (b:=14142259200) (c:=14142996480) (lo:=633500329) (mid:=633526637) (hi:=633558345) (u:=26308) (v:=31708) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141931251=633512574 :=
  positive_midpoint (a:=14141644800) (b:=14141931251) (c:=14142259200) (lo:=633500329) (mid:=633512574) (hi:=633526637) (u:=12245) (v:=14063) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141767680=633505615 :=
  positive_midpoint (a:=14141644800) (b:=14141767680) (c:=14141931251) (lo:=633500329) (mid:=633505615) (hi:=633512574) (u:=5286) (v:=6959) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141651265=633500598 :=
  positive_midpoint (a:=14141644800) (b:=14141651265) (c:=14141767680) (lo:=633500329) (mid:=633500598) (hi:=633505615) (u:=269) (v:=5017) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141890560=633510855 :=
  positive_midpoint (a:=14141767680) (b:=14141890560) (c:=14141931251) (lo:=633505615) (mid:=633510855) (hi:=633512574) (u:=5240) (v:=1719) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142051248=633517727 :=
  positive_midpoint (a:=14141931251) (b:=14142051248) (c:=14142259200) (lo:=633512574) (mid:=633517727) (hi:=633526637) (u:=5153) (v:=8910) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142013440=633516141 :=
  positive_midpoint (a:=14141931251) (b:=14142013440) (c:=14142051248) (lo:=633512574) (mid:=633516141) (hi:=633517727) (u:=3567) (v:=1586) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142136320=633521400 :=
  positive_midpoint (a:=14142051248) (b:=14142136320) (c:=14142259200) (lo:=633517727) (mid:=633521400) (hi:=633526637) (u:=3673) (v:=5237) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142627840=633542523 :=
  positive_midpoint (a:=14142259200) (b:=14142627840) (c:=14142996480) (lo:=633526637) (mid:=633542523) (hi:=633558345) (u:=15886) (v:=15822) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142382080=633531955 :=
  positive_midpoint (a:=14142259200) (b:=14142382080) (c:=14142627840) (lo:=633526637) (mid:=633531955) (hi:=633542523) (u:=5318) (v:=10568) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142291250=633527991 :=
  positive_midpoint (a:=14142259200) (b:=14142291250) (c:=14142382080) (lo:=633526637) (mid:=633527991) (hi:=633531955) (u:=1354) (v:=3964) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142504960=633537181 :=
  positive_midpoint (a:=14142382080) (b:=14142504960) (c:=14142627840) (lo:=633531955) (mid:=633537181) (hi:=633542523) (u:=5226) (v:=5342) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142851284=633552134 :=
  positive_midpoint (a:=14142627840) (b:=14142851284) (c:=14142996480) (lo:=633542523) (mid:=633552134) (hi:=633558345) (u:=9611) (v:=6211) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142750720=633547796 :=
  positive_midpoint (a:=14142627840) (b:=14142750720) (c:=14142851284) (lo:=633542523) (mid:=633547796) (hi:=633552134) (u:=5273) (v:=4338) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14142873600=633553100 :=
  positive_midpoint (a:=14142851284) (b:=14142873600) (c:=14142996480) (lo:=633552134) (mid:=633553100) (hi:=633558345) (u:=966) (v:=5245) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143731428=633589795 :=
  positive_midpoint (a:=14142996480) (b:=14143731428) (c:=14144348160) (lo:=633558345) (mid:=633589795) (hi:=633616202) (u:=31450) (v:=26407) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143365120=633574225 :=
  positive_midpoint (a:=14142996480) (b:=14143365120) (c:=14143731428) (lo:=633558345) (mid:=633574225) (hi:=633589795) (u:=15880) (v:=15570) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143211330=633567611 :=
  positive_midpoint (a:=14142996480) (b:=14143211330) (c:=14143365120) (lo:=633558345) (mid:=633567611) (hi:=633574225) (u:=9266) (v:=6614) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143119360=633563749 :=
  positive_midpoint (a:=14142996480) (b:=14143119360) (c:=14143211330) (lo:=633558345) (mid:=633563749) (hi:=633567611) (u:=5404) (v:=3862) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143242240=633568934 :=
  positive_midpoint (a:=14143211330) (b:=14143242240) (c:=14143365120) (lo:=633567611) (mid:=633568934) (hi:=633574225) (u:=1323) (v:=5291) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143610880=633584691 :=
  positive_midpoint (a:=14143365120) (b:=14143610880) (c:=14143731428) (lo:=633574225) (mid:=633584691) (hi:=633589795) (u:=10466) (v:=5104) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143488000=633579438 :=
  positive_midpoint (a:=14143365120) (b:=14143488000) (c:=14143610880) (lo:=633574225) (mid:=633579438) (hi:=633584691) (u:=5213) (v:=5253) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143691419=633588139 :=
  positive_midpoint (a:=14143610880) (b:=14143691419) (c:=14143731428) (lo:=633584691) (mid:=633588139) (hi:=633589795) (u:=3448) (v:=1656) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144051507=633603571 :=
  positive_midpoint (a:=14143731428) (b:=14144051507) (c:=14144348160) (lo:=633589795) (mid:=633603571) (hi:=633616202) (u:=13776) (v:=12631) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143856640=633595116 :=
  positive_midpoint (a:=14143731428) (b:=14143856640) (c:=14144051507) (lo:=633589795) (mid:=633595116) (hi:=633603571) (u:=5321) (v:=8455) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143733760=633589894 :=
  positive_midpoint (a:=14143731428) (b:=14143733760) (c:=14143856640) (lo:=633589795) (mid:=633589894) (hi:=633595116) (u:=99) (v:=5222) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14143979520=633600464 :=
  positive_midpoint (a:=14143856640) (b:=14143979520) (c:=14144051507) (lo:=633595116) (mid:=633600464) (hi:=633603571) (u:=5348) (v:=3107) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144225280=633610981 :=
  positive_midpoint (a:=14144051507) (b:=14144225280) (c:=14144348160) (lo:=633603571) (mid:=633610981) (hi:=633616202) (u:=7410) (v:=5221) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144102400=633605702 :=
  positive_midpoint (a:=14144051507) (b:=14144102400) (c:=14144225280) (lo:=633603571) (mid:=633605702) (hi:=633610981) (u:=2131) (v:=5279) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144291577=633613779 :=
  positive_midpoint (a:=14144225280) (b:=14144291577) (c:=14144348160) (lo:=633610981) (mid:=633613779) (hi:=633616202) (u:=2798) (v:=2423) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145822720=633679158 :=
  positive_midpoint (a:=14144348160) (b:=14145822720) (c:=14147051520) (lo:=633616202) (mid:=633679158) (hi:=633731902) (u:=62956) (v:=52744) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145051849=633646267 :=
  positive_midpoint (a:=14144348160) (b:=14145051849) (c:=14145822720) (lo:=633616202) (mid:=633646267) (hi:=633679158) (u:=30065) (v:=32891) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144716800=633632074 :=
  positive_midpoint (a:=14144348160) (b:=14144716800) (c:=14145051849) (lo:=633616202) (mid:=633632074) (hi:=633646267) (u:=15872) (v:=14193) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144531654=633624119 :=
  positive_midpoint (a:=14144348160) (b:=14144531654) (c:=14144716800) (lo:=633616202) (mid:=633624119) (hi:=633632074) (u:=7917) (v:=7955) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144471040=633621544 :=
  positive_midpoint (a:=14144348160) (b:=14144471040) (c:=14144531654) (lo:=633616202) (mid:=633621544) (hi:=633624119) (u:=5342) (v:=2575) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144593920=633626816 :=
  positive_midpoint (a:=14144531654) (b:=14144593920) (c:=14144716800) (lo:=633624119) (mid:=633626816) (hi:=633632074) (u:=2697) (v:=5258) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144839680=633637259 :=
  positive_midpoint (a:=14144716800) (b:=14144839680) (c:=14145051849) (lo:=633632074) (mid:=633637259) (hi:=633646267) (u:=5185) (v:=9008) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144811754=633636128 :=
  positive_midpoint (a:=14144716800) (b:=14144811754) (c:=14144839680) (lo:=633632074) (mid:=633636128) (hi:=633637259) (u:=4054) (v:=1131) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14144962560=633642497 :=
  positive_midpoint (a:=14144839680) (b:=14144962560) (c:=14145051849) (lo:=633637259) (mid:=633642497) (hi:=633646267) (u:=5238) (v:=3770) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145412007=633661562 :=
  positive_midpoint (a:=14145051849) (b:=14145412007) (c:=14145822720) (lo:=633646267) (mid:=633661562) (hi:=633679158) (u:=15295) (v:=17596) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145208320=633652975 :=
  positive_midpoint (a:=14145051849) (b:=14145208320) (c:=14145412007) (lo:=633646267) (mid:=633652975) (hi:=633661562) (u:=6708) (v:=8587) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145085440=633647673 :=
  positive_midpoint (a:=14145051849) (b:=14145085440) (c:=14145208320) (lo:=633646267) (mid:=633647673) (hi:=633652975) (u:=1406) (v:=5302) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145331200=633658171 :=
  positive_midpoint (a:=14145208320) (b:=14145331200) (c:=14145412007) (lo:=633652975) (mid:=633658171) (hi:=633661562) (u:=5196) (v:=3391) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145576960=633668674 :=
  positive_midpoint (a:=14145412007) (b:=14145576960) (c:=14145822720) (lo:=633661562) (mid:=633668674) (hi:=633679158) (u:=7112) (v:=10484) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145454080=633663387 :=
  positive_midpoint (a:=14145412007) (b:=14145454080) (c:=14145576960) (lo:=633661562) (mid:=633663387) (hi:=633668674) (u:=1825) (v:=5287) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145699840=633673911 :=
  positive_midpoint (a:=14145576960) (b:=14145699840) (c:=14145822720) (lo:=633668674) (mid:=633673911) (hi:=633679158) (u:=5237) (v:=5247) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146314240=633700212 :=
  positive_midpoint (a:=14145822720) (b:=14146314240) (c:=14147051520) (lo:=633679158) (mid:=633700212) (hi:=633731902) (u:=21054) (v:=31690) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146012310=633687275 :=
  positive_midpoint (a:=14145822720) (b:=14146012310) (c:=14146314240) (lo:=633679158) (mid:=633687275) (hi:=633700212) (u:=8117) (v:=12937) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145892246=633682129 :=
  positive_midpoint (a:=14145822720) (b:=14145892246) (c:=14146012310) (lo:=633679158) (mid:=633682129) (hi:=633687275) (u:=2971) (v:=5146) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145852224=633680437 :=
  positive_midpoint (a:=14145822720) (b:=14145852224) (c:=14145892246) (lo:=633679158) (mid:=633680437) (hi:=633682129) (u:=1279) (v:=1692) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14145945600=633684415 :=
  positive_midpoint (a:=14145892246) (b:=14145945600) (c:=14146012310) (lo:=633682129) (mid:=633684415) (hi:=633687275) (u:=2286) (v:=2860) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146132377=633692394 :=
  positive_midpoint (a:=14146012310) (b:=14146132377) (c:=14146314240) (lo:=633687275) (mid:=633692394) (hi:=633700212) (u:=5119) (v:=7818) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146068480=633689704 :=
  positive_midpoint (a:=14146012310) (b:=14146068480) (c:=14146132377) (lo:=633687275) (mid:=633689704) (hi:=633692394) (u:=2429) (v:=2690) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146191360=633694955 :=
  positive_midpoint (a:=14146132377) (b:=14146191360) (c:=14146314240) (lo:=633692394) (mid:=633694955) (hi:=633700212) (u:=2561) (v:=5257) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146612665=633712889 :=
  positive_midpoint (a:=14146314240) (b:=14146612665) (c:=14147051520) (lo:=633700212) (mid:=633712889) (hi:=633731902) (u:=12677) (v:=19013) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146437120=633705464 :=
  positive_midpoint (a:=14146314240) (b:=14146437120) (c:=14146612665) (lo:=633700212) (mid:=633705464) (hi:=633712889) (u:=5252) (v:=7425) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146332493=633700990 :=
  positive_midpoint (a:=14146314240) (b:=14146332493) (c:=14146437120) (lo:=633700212) (mid:=633700990) (hi:=633705464) (u:=778) (v:=4474) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146560000=633710670 :=
  positive_midpoint (a:=14146437120) (b:=14146560000) (c:=14146612665) (lo:=633705464) (mid:=633710670) (hi:=633712889) (u:=5206) (v:=2219) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146805760=633721203 :=
  positive_midpoint (a:=14146612665) (b:=14146805760) (c:=14147051520) (lo:=633712889) (mid:=633721203) (hi:=633731902) (u:=8314) (v:=10699) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146682880=633715899 :=
  positive_midpoint (a:=14146612665) (b:=14146682880) (c:=14146805760) (lo:=633712889) (mid:=633715899) (hi:=633721203) (u:=3010) (v:=5304) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14146928640=633726519 :=
  positive_midpoint (a:=14146805760) (b:=14146928640) (c:=14147051520) (lo:=633721203) (mid:=633726519) (hi:=633731902) (u:=5316) (v:=5383) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank707131FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14141651264:ℕ).primeCounting=633500598 := c257 h0 h1
theorem rank707117FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14141931250:ℕ).primeCounting=633512574 := c260 h0 h1
theorem rank707111FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14142051247:ℕ).primeCounting=633517727 := c262 h0 h1
theorem rank707099FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14142291249:ℕ).primeCounting=633527991 := c265 h0 h1
theorem rank707071FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14142851283:ℕ).primeCounting=633552134 := c270 h0 h1
theorem rank707053FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14143211329:ℕ).primeCounting=633567611 := c274 h0 h1
theorem rank707029FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14143691418:ℕ).primeCounting=633588139 := c279 h0 h1
theorem rank707027FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14143731427:ℕ).primeCounting=633589795 := c280 h0 h1
theorem rank707011FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14144051506:ℕ).primeCounting=633603571 := c284 h0 h1
theorem rank706999FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14144291576:ℕ).primeCounting=633613779 := c287 h0 h1
theorem rank706987FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14144531653:ℕ).primeCounting=633624119 := c290 h0 h1
theorem rank706973FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14144811753:ℕ).primeCounting=633636128 := c293 h0 h1
theorem rank706961FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14145051848:ℕ).primeCounting=633646267 := c296 h0 h1
theorem rank706943FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14145412006:ℕ).primeCounting=633661562 := c300 h0 h1
theorem rank706921FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14145852223:ℕ).primeCounting=633680437 := c305 h0 h1
theorem rank706919FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14145892245:ℕ).primeCounting=633682129 := c306 h0 h1
theorem rank706913FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14146012309:ℕ).primeCounting=633687275 := c308 h0 h1
theorem rank706907FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14146132376:ℕ).primeCounting=633692394 := c310 h0 h1
theorem rank706897FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14146332492:ℕ).primeCounting=633700990 := c313 h0 h1
theorem rank706883FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14146612664:ℕ).primeCounting=633712889 := c316 h0 h1
end ConfirmedCensus14120509440To14623825920
