module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24690155520To25193472000Boundaries
import ConfirmedCensus24690155520To25193472000Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24690155520To25193472000
theorem c288 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721858560=1080367658 :=
  positive_midpoint (a:=24718663680) (b:=24721858560) (c:=24725176320) (lo:=1080234263) (mid:=1080367658) (hi:=1080506200) (u:=133395) (v:=138542) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720228811=1080299585 :=
  positive_midpoint (a:=24718663680) (b:=24720228811) (c:=24721858560) (lo:=1080234263) (mid:=1080299585) (hi:=1080367658) (u:=65322) (v:=68073) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719523840=1080270113 :=
  positive_midpoint (a:=24718663680) (b:=24719523840) (c:=24720228811) (lo:=1080234263) (mid:=1080270113) (hi:=1080299585) (u:=35850) (v:=29472) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719155200=1080254838 :=
  positive_midpoint (a:=24718663680) (b:=24719155200) (c:=24719523840) (lo:=1080234263) (mid:=1080254838) (hi:=1080270113) (u:=20575) (v:=15275) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718909440=1080244578 :=
  positive_midpoint (a:=24718663680) (b:=24718909440) (c:=24719155200) (lo:=1080234263) (mid:=1080244578) (hi:=1080254838) (u:=10315) (v:=10260) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718786560=1080239399 :=
  positive_midpoint (a:=24718663680) (b:=24718786560) (c:=24718909440) (lo:=1080234263) (mid:=1080239399) (hi:=1080244578) (u:=5136) (v:=5179) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719032320=1080249707 :=
  positive_midpoint (a:=24718909440) (b:=24719032320) (c:=24719155200) (lo:=1080244578) (mid:=1080249707) (hi:=1080254838) (u:=5129) (v:=5131) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719400960=1080264994 :=
  positive_midpoint (a:=24719155200) (b:=24719400960) (c:=24719523840) (lo:=1080254838) (mid:=1080264994) (hi:=1080270113) (u:=10156) (v:=5119) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719278080=1080259936 :=
  positive_midpoint (a:=24719155200) (b:=24719278080) (c:=24719400960) (lo:=1080254838) (mid:=1080259936) (hi:=1080264994) (u:=5098) (v:=5058) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719495525=1080268936 :=
  positive_midpoint (a:=24719400960) (b:=24719495525) (c:=24719523840) (lo:=1080264994) (mid:=1080268936) (hi:=1080270113) (u:=3942) (v:=1177) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719892480=1080285584 :=
  positive_midpoint (a:=24719523840) (b:=24719892480) (c:=24720228811) (lo:=1080270113) (mid:=1080285584) (hi:=1080299585) (u:=15471) (v:=14001) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719769600=1080280442 :=
  positive_midpoint (a:=24719523840) (b:=24719769600) (c:=24719892480) (lo:=1080270113) (mid:=1080280442) (hi:=1080285584) (u:=10329) (v:=5142) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719646720=1080275277 :=
  positive_midpoint (a:=24719523840) (b:=24719646720) (c:=24719769600) (lo:=1080270113) (mid:=1080275277) (hi:=1080280442) (u:=5164) (v:=5165) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719862163=1080284306 :=
  positive_midpoint (a:=24719769600) (b:=24719862163) (c:=24719892480) (lo:=1080280442) (mid:=1080284306) (hi:=1080285584) (u:=3864) (v:=1278) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720015360=1080290722 :=
  positive_midpoint (a:=24719892480) (b:=24720015360) (c:=24720228811) (lo:=1080285584) (mid:=1080290722) (hi:=1080299585) (u:=5138) (v:=8863) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24719984377=1080289423 :=
  positive_midpoint (a:=24719892480) (b:=24719984377) (c:=24720015360) (lo:=1080285584) (mid:=1080289423) (hi:=1080290722) (u:=3839) (v:=1299) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720138240=1080295786 :=
  positive_midpoint (a:=24720015360) (b:=24720138240) (c:=24720228811) (lo:=1080290722) (mid:=1080295786) (hi:=1080299585) (u:=5064) (v:=3799) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721084366=1080335256 :=
  positive_midpoint (a:=24720228811) (b:=24721084366) (c:=24721858560) (lo:=1080299585) (mid:=1080335256) (hi:=1080367658) (u:=35671) (v:=32402) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720629760=1080316251 :=
  positive_midpoint (a:=24720228811) (b:=24720629760) (c:=24721084366) (lo:=1080299585) (mid:=1080316251) (hi:=1080335256) (u:=16666) (v:=19005) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720384000=1080306036 :=
  positive_midpoint (a:=24720228811) (b:=24720384000) (c:=24720629760) (lo:=1080299585) (mid:=1080306036) (hi:=1080316251) (u:=6451) (v:=10215) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720261120=1080300921 :=
  positive_midpoint (a:=24720228811) (b:=24720261120) (c:=24720384000) (lo:=1080299585) (mid:=1080300921) (hi:=1080306036) (u:=1336) (v:=5115) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720506880=1080311112 :=
  positive_midpoint (a:=24720384000) (b:=24720506880) (c:=24720629760) (lo:=1080306036) (mid:=1080311112) (hi:=1080316251) (u:=5076) (v:=5139) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720875520=1080326528 :=
  positive_midpoint (a:=24720629760) (b:=24720875520) (c:=24721084366) (lo:=1080316251) (mid:=1080326528) (hi:=1080335256) (u:=10277) (v:=8728) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720752640=1080321414 :=
  positive_midpoint (a:=24720629760) (b:=24720752640) (c:=24720875520) (lo:=1080316251) (mid:=1080321414) (hi:=1080326528) (u:=5163) (v:=5114) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24720998400=1080331713 :=
  positive_midpoint (a:=24720875520) (b:=24720998400) (c:=24721084366) (lo:=1080326528) (mid:=1080331713) (hi:=1080335256) (u:=5185) (v:=3543) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721451051=1080350610 :=
  positive_midpoint (a:=24721084366) (b:=24721451051) (c:=24721858560) (lo:=1080335256) (mid:=1080350610) (hi:=1080367658) (u:=15354) (v:=17048) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721244160=1080341927 :=
  positive_midpoint (a:=24721084366) (b:=24721244160) (c:=24721451051) (lo:=1080335256) (mid:=1080341927) (hi:=1080350610) (u:=6671) (v:=8683) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721121280=1080336752 :=
  positive_midpoint (a:=24721084366) (b:=24721121280) (c:=24721244160) (lo:=1080335256) (mid:=1080336752) (hi:=1080341927) (u:=1496) (v:=5175) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721367040=1080347029 :=
  positive_midpoint (a:=24721244160) (b:=24721367040) (c:=24721451051) (lo:=1080341927) (mid:=1080347029) (hi:=1080350610) (u:=5102) (v:=3581) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721612800=1080357331 :=
  positive_midpoint (a:=24721451051) (b:=24721612800) (c:=24721858560) (lo:=1080350610) (mid:=1080357331) (hi:=1080367658) (u:=6721) (v:=10327) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721489920=1080352241 :=
  positive_midpoint (a:=24721451051) (b:=24721489920) (c:=24721612800) (lo:=1080350610) (mid:=1080352241) (hi:=1080357331) (u:=1631) (v:=5090) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721735680=1080362483 :=
  positive_midpoint (a:=24721612800) (b:=24721735680) (c:=24721858560) (lo:=1080357331) (mid:=1080362483) (hi:=1080367658) (u:=5152) (v:=5175) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723456000=1080434606 :=
  positive_midpoint (a:=24721858560) (b:=24723456000) (c:=24725176320) (lo:=1080367658) (mid:=1080434606) (hi:=1080506200) (u:=66948) (v:=71594) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722595840=1080398595 :=
  positive_midpoint (a:=24721858560) (b:=24722595840) (c:=24723456000) (lo:=1080367658) (mid:=1080398595) (hi:=1080434606) (u:=30937) (v:=36011) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722227200=1080383134 :=
  positive_midpoint (a:=24721858560) (b:=24722227200) (c:=24722595840) (lo:=1080367658) (mid:=1080383134) (hi:=1080398595) (u:=15476) (v:=15461) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722062216=1080376194 :=
  positive_midpoint (a:=24721858560) (b:=24722062216) (c:=24722227200) (lo:=1080367658) (mid:=1080376194) (hi:=1080383134) (u:=8536) (v:=6940) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24721981440=1080372795 :=
  positive_midpoint (a:=24721858560) (b:=24721981440) (c:=24722062216) (lo:=1080367658) (mid:=1080372795) (hi:=1080376194) (u:=5137) (v:=3399) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722104320=1080377945 :=
  positive_midpoint (a:=24722062216) (b:=24722104320) (c:=24722227200) (lo:=1080376194) (mid:=1080377945) (hi:=1080383134) (u:=1751) (v:=5189) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722472960=1080393358 :=
  positive_midpoint (a:=24722227200) (b:=24722472960) (c:=24722595840) (lo:=1080383134) (mid:=1080393358) (hi:=1080398595) (u:=10224) (v:=5237) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722350080=1080388169 :=
  positive_midpoint (a:=24722227200) (b:=24722350080) (c:=24722472960) (lo:=1080383134) (mid:=1080388169) (hi:=1080393358) (u:=5035) (v:=5189) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722551170=1080396683 :=
  positive_midpoint (a:=24722472960) (b:=24722551170) (c:=24722595840) (lo:=1080393358) (mid:=1080396683) (hi:=1080398595) (u:=3325) (v:=1912) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722964480=1080414116 :=
  positive_midpoint (a:=24722595840) (b:=24722964480) (c:=24723456000) (lo:=1080398595) (mid:=1080414116) (hi:=1080434606) (u:=15521) (v:=20490) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722841600=1080408961 :=
  positive_midpoint (a:=24722595840) (b:=24722841600) (c:=24722964480) (lo:=1080398595) (mid:=1080408961) (hi:=1080414116) (u:=10366) (v:=5155) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722718720=1080403777 :=
  positive_midpoint (a:=24722595840) (b:=24722718720) (c:=24722841600) (lo:=1080398595) (mid:=1080403777) (hi:=1080408961) (u:=5182) (v:=5184) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24722917898=1080412188 :=
  positive_midpoint (a:=24722841600) (b:=24722917898) (c:=24722964480) (lo:=1080408961) (mid:=1080412188) (hi:=1080414116) (u:=3227) (v:=1928) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723210240=1080424362 :=
  positive_midpoint (a:=24722964480) (b:=24723210240) (c:=24723456000) (lo:=1080414116) (mid:=1080424362) (hi:=1080434606) (u:=10246) (v:=10244) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723087360=1080419271 :=
  positive_midpoint (a:=24722964480) (b:=24723087360) (c:=24723210240) (lo:=1080414116) (mid:=1080419271) (hi:=1080424362) (u:=5155) (v:=5091) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723333120=1080429406 :=
  positive_midpoint (a:=24723210240) (b:=24723333120) (c:=24723456000) (lo:=1080424362) (mid:=1080429406) (hi:=1080434606) (u:=5044) (v:=5200) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724316160=1080470362 :=
  positive_midpoint (a:=24723456000) (b:=24724316160) (c:=24725176320) (lo:=1080434606) (mid:=1080470362) (hi:=1080506200) (u:=35756) (v:=35838) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723947520=1080455113 :=
  positive_midpoint (a:=24723456000) (b:=24723947520) (c:=24724316160) (lo:=1080434606) (mid:=1080455113) (hi:=1080470362) (u:=20507) (v:=15249) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723701760=1080444845 :=
  positive_midpoint (a:=24723456000) (b:=24723701760) (c:=24723947520) (lo:=1080434606) (mid:=1080444845) (hi:=1080455113) (u:=10239) (v:=10268) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723578880=1080439694 :=
  positive_midpoint (a:=24723456000) (b:=24723578880) (c:=24723701760) (lo:=1080434606) (mid:=1080439694) (hi:=1080444845) (u:=5088) (v:=5151) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24723824640=1080449974 :=
  positive_midpoint (a:=24723701760) (b:=24723824640) (c:=24723947520) (lo:=1080444845) (mid:=1080449974) (hi:=1080455113) (u:=5129) (v:=5139) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724193280=1080465267 :=
  positive_midpoint (a:=24723947520) (b:=24724193280) (c:=24724316160) (lo:=1080455113) (mid:=1080465267) (hi:=1080470362) (u:=10154) (v:=5095) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724070400=1080460169 :=
  positive_midpoint (a:=24723947520) (b:=24724070400) (c:=24724193280) (lo:=1080455113) (mid:=1080460169) (hi:=1080465267) (u:=5056) (v:=5098) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724262661=1080468158 :=
  positive_midpoint (a:=24724193280) (b:=24724262661) (c:=24724316160) (lo:=1080465267) (mid:=1080468158) (hi:=1080470362) (u:=2891) (v:=2204) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724807680=1080490777 :=
  positive_midpoint (a:=24724316160) (b:=24724807680) (c:=24725176320) (lo:=1080470362) (mid:=1080490777) (hi:=1080506200) (u:=20415) (v:=15423) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724561920=1080480586 :=
  positive_midpoint (a:=24724316160) (b:=24724561920) (c:=24724807680) (lo:=1080470362) (mid:=1080480586) (hi:=1080490777) (u:=10224) (v:=10191) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724439040=1080475463 :=
  positive_midpoint (a:=24724316160) (b:=24724439040) (c:=24724561920) (lo:=1080470362) (mid:=1080475463) (hi:=1080480586) (u:=5101) (v:=5123) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724684800=1080485695 :=
  positive_midpoint (a:=24724561920) (b:=24724684800) (c:=24724807680) (lo:=1080480586) (mid:=1080485695) (hi:=1080490777) (u:=5109) (v:=5082) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724996230=1080498701 :=
  positive_midpoint (a:=24724807680) (b:=24724996230) (c:=24725176320) (lo:=1080490777) (mid:=1080498701) (hi:=1080506200) (u:=7924) (v:=7499) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24724930560=1080496019 :=
  positive_midpoint (a:=24724807680) (b:=24724930560) (c:=24724996230) (lo:=1080490777) (mid:=1080496019) (hi:=1080498701) (u:=5242) (v:=2682) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24725053440=1080501053 :=
  positive_midpoint (a:=24724996230) (b:=24725053440) (c:=24725176320) (lo:=1080498701) (mid:=1080501053) (hi:=1080506200) (u:=2352) (v:=5147) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank404539FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24719495524:ℕ).primeCounting=1080268936 := c263 h0 h1
theorem rank404533FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24719862162:ℕ).primeCounting=1080284306 := c267 h0 h1
theorem rank404531FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24719984376:ℕ).primeCounting=1080289423 := c269 h0 h1
theorem rank404527FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24720228810:ℕ).primeCounting=1080299585 := c272 h0 h1
theorem rank404513FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24721084365:ℕ).primeCounting=1080335256 := c280 h0 h1
theorem rank404507FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24721451050:ℕ).primeCounting=1080350610 := c284 h0 h1
theorem rank404497FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24722062215:ℕ).primeCounting=1080376194 := c290 h0 h1
theorem rank404489FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24722551169:ℕ).primeCounting=1080396683 := c295 h0 h1
theorem rank404483FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24722917897:ℕ).primeCounting=1080412188 := c299 h0 h1
theorem rank404461FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24724262660:ℕ).primeCounting=1080468158 := c311 h0 h1
theorem rank404449FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24724996229:ℕ).primeCounting=1080498701 := c318 h0 h1
end ConfirmedCensus24690155520To25193472000
