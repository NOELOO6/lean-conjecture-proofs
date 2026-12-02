module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c288 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188031324=890132230 :=
  positive_midpoint (a:=20185128960) (b:=20188031324) (c:=20191047694) (lo:=890010116) (mid:=890132230) (hi:=890259136) (u:=122114) (v:=126906) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186645727=890073916 :=
  positive_midpoint (a:=20185128960) (b:=20186645727) (c:=20188031324) (lo:=890010116) (mid:=890073916) (hi:=890132230) (u:=63800) (v:=58314) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185866240=890041160 :=
  positive_midpoint (a:=20185128960) (b:=20185866240) (c:=20186645727) (lo:=890010116) (mid:=890041160) (hi:=890073916) (u:=31044) (v:=32756) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185497600=890025612 :=
  positive_midpoint (a:=20185128960) (b:=20185497600) (c:=20185866240) (lo:=890010116) (mid:=890025612) (hi:=890041160) (u:=15496) (v:=15548) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185251840=890015310 :=
  positive_midpoint (a:=20185128960) (b:=20185251840) (c:=20185497600) (lo:=890010116) (mid:=890015310) (hi:=890025612) (u:=5194) (v:=10302) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185178831=890012205 :=
  positive_midpoint (a:=20185128960) (b:=20185178831) (c:=20185251840) (lo:=890010116) (mid:=890012205) (hi:=890015310) (u:=2089) (v:=3105) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185374720=890020469 :=
  positive_midpoint (a:=20185251840) (b:=20185374720) (c:=20185497600) (lo:=890015310) (mid:=890020469) (hi:=890025612) (u:=5159) (v:=5143) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185667773=890032748 :=
  positive_midpoint (a:=20185497600) (b:=20185667773) (c:=20185866240) (lo:=890025612) (mid:=890032748) (hi:=890041160) (u:=7136) (v:=8412) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185620480=890030721 :=
  positive_midpoint (a:=20185497600) (b:=20185620480) (c:=20185667773) (lo:=890025612) (mid:=890030721) (hi:=890032748) (u:=5109) (v:=2027) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185743360=890035974 :=
  positive_midpoint (a:=20185667773) (b:=20185743360) (c:=20185866240) (lo:=890032748) (mid:=890035974) (hi:=890041160) (u:=3226) (v:=5186) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186234880=890056667 :=
  positive_midpoint (a:=20185866240) (b:=20186234880) (c:=20186645727) (lo:=890041160) (mid:=890056667) (hi:=890073916) (u:=15507) (v:=17249) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186112000=890051504 :=
  positive_midpoint (a:=20185866240) (b:=20186112000) (c:=20186234880) (lo:=890041160) (mid:=890051504) (hi:=890056667) (u:=10344) (v:=5163) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185989120=890046262 :=
  positive_midpoint (a:=20185866240) (b:=20185989120) (c:=20186112000) (lo:=890041160) (mid:=890046262) (hi:=890051504) (u:=5102) (v:=5242) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186156738=890053398 :=
  positive_midpoint (a:=20186112000) (b:=20186156738) (c:=20186234880) (lo:=890051504) (mid:=890053398) (hi:=890056667) (u:=1894) (v:=3269) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186480640=890067041 :=
  positive_midpoint (a:=20186234880) (b:=20186480640) (c:=20186645727) (lo:=890056667) (mid:=890067041) (hi:=890073916) (u:=10374) (v:=6875) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186357760=890061910 :=
  positive_midpoint (a:=20186234880) (b:=20186357760) (c:=20186480640) (lo:=890056667) (mid:=890061910) (hi:=890067041) (u:=5243) (v:=5131) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186603520=890072166 :=
  positive_midpoint (a:=20186480640) (b:=20186603520) (c:=20186645727) (lo:=890067041) (mid:=890072166) (hi:=890073916) (u:=5125) (v:=1750) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187340800=890103139 :=
  positive_midpoint (a:=20186645727) (b:=20187340800) (c:=20188031324) (lo:=890073916) (mid:=890103139) (hi:=890132230) (u:=29223) (v:=29091) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186972160=890087652 :=
  positive_midpoint (a:=20186645727) (b:=20186972160) (c:=20187340800) (lo:=890073916) (mid:=890087652) (hi:=890103139) (u:=13736) (v:=15487) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186849280=890082501 :=
  positive_midpoint (a:=20186645727) (b:=20186849280) (c:=20186972160) (lo:=890073916) (mid:=890082501) (hi:=890087652) (u:=8585) (v:=5151) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186726400=890077336 :=
  positive_midpoint (a:=20186645727) (b:=20186726400) (c:=20186849280) (lo:=890073916) (mid:=890077336) (hi:=890082501) (u:=3420) (v:=5165) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20186890230=890084234 :=
  positive_midpoint (a:=20186849280) (b:=20186890230) (c:=20186972160) (lo:=890082501) (mid:=890084234) (hi:=890087652) (u:=1733) (v:=3418) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187217920=890097877 :=
  positive_midpoint (a:=20186972160) (b:=20187217920) (c:=20187340800) (lo:=890087652) (mid:=890097877) (hi:=890103139) (u:=10225) (v:=5262) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187095040=890092850 :=
  positive_midpoint (a:=20186972160) (b:=20187095040) (c:=20187217920) (lo:=890087652) (mid:=890092850) (hi:=890097877) (u:=5198) (v:=5027) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187297749=890101289 :=
  positive_midpoint (a:=20187217920) (b:=20187297749) (c:=20187340800) (lo:=890097877) (mid:=890101289) (hi:=890103139) (u:=3412) (v:=1850) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187709440=890118591 :=
  positive_midpoint (a:=20187340800) (b:=20187709440) (c:=20188031324) (lo:=890103139) (mid:=890118591) (hi:=890132230) (u:=15452) (v:=13639) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187463680=890108271 :=
  positive_midpoint (a:=20187340800) (b:=20187463680) (c:=20187709440) (lo:=890103139) (mid:=890108271) (hi:=890118591) (u:=5132) (v:=10320) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187379255=890104717 :=
  positive_midpoint (a:=20187340800) (b:=20187379255) (c:=20187463680) (lo:=890103139) (mid:=890104717) (hi:=890108271) (u:=1578) (v:=3554) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187586560=890113436 :=
  positive_midpoint (a:=20187463680) (b:=20187586560) (c:=20187709440) (lo:=890108271) (mid:=890113436) (hi:=890118591) (u:=5165) (v:=5155) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187868303=890125349 :=
  positive_midpoint (a:=20187709440) (b:=20187868303) (c:=20188031324) (lo:=890118591) (mid:=890125349) (hi:=890132230) (u:=6758) (v:=6881) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187832320=890123817 :=
  positive_midpoint (a:=20187709440) (b:=20187832320) (c:=20187868303) (lo:=890118591) (mid:=890123817) (hi:=890125349) (u:=5226) (v:=1532) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20187955200=890129023 :=
  positive_midpoint (a:=20187868303) (b:=20187955200) (c:=20188031324) (lo:=890125349) (mid:=890129023) (hi:=890132230) (u:=3674) (v:=3207) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189552640=890196252 :=
  positive_midpoint (a:=20188031324) (b:=20189552640) (c:=20191047694) (lo:=890132230) (mid:=890196252) (hi:=890259136) (u:=64022) (v:=62884) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188815360=890165313 :=
  positive_midpoint (a:=20188031324) (b:=20188815360) (c:=20189552640) (lo:=890132230) (mid:=890165313) (hi:=890196252) (u:=33083) (v:=30939) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188323840=890144649 :=
  positive_midpoint (a:=20188031324) (b:=20188323840) (c:=20188815360) (lo:=890132230) (mid:=890144649) (hi:=890165313) (u:=12419) (v:=20664) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188200960=890139455 :=
  positive_midpoint (a:=20188031324) (b:=20188200960) (c:=20188323840) (lo:=890132230) (mid:=890139455) (hi:=890144649) (u:=7225) (v:=5194) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188078080=890134231 :=
  positive_midpoint (a:=20188031324) (b:=20188078080) (c:=20188200960) (lo:=890132230) (mid:=890134231) (hi:=890139455) (u:=2001) (v:=5224) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188275861=890142651 :=
  positive_midpoint (a:=20188200960) (b:=20188275861) (c:=20188323840) (lo:=890139455) (mid:=890142651) (hi:=890144649) (u:=3196) (v:=1998) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188569600=890154998 :=
  positive_midpoint (a:=20188323840) (b:=20188569600) (c:=20188815360) (lo:=890144649) (mid:=890154998) (hi:=890165313) (u:=10349) (v:=10315) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188446720=890149799 :=
  positive_midpoint (a:=20188323840) (b:=20188446720) (c:=20188569600) (lo:=890144649) (mid:=890149799) (hi:=890154998) (u:=5150) (v:=5199) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188692480=890160126 :=
  positive_midpoint (a:=20188569600) (b:=20188692480) (c:=20188815360) (lo:=890154998) (mid:=890160126) (hi:=890165313) (u:=5128) (v:=5187) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189184000=890180717 :=
  positive_midpoint (a:=20188815360) (b:=20189184000) (c:=20189552640) (lo:=890165313) (mid:=890180717) (hi:=890196252) (u:=15404) (v:=15535) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188938240=890170474 :=
  positive_midpoint (a:=20188815360) (b:=20188938240) (c:=20189184000) (lo:=890165313) (mid:=890170474) (hi:=890180717) (u:=5161) (v:=10243) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20188846470=890166636 :=
  positive_midpoint (a:=20188815360) (b:=20188846470) (c:=20188938240) (lo:=890165313) (mid:=890166636) (hi:=890170474) (u:=1323) (v:=3838) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189061120=890175588 :=
  positive_midpoint (a:=20188938240) (b:=20189061120) (c:=20189184000) (lo:=890170474) (mid:=890175588) (hi:=890180717) (u:=5114) (v:=5129) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189429760=890191093 :=
  positive_midpoint (a:=20189184000) (b:=20189429760) (c:=20189552640) (lo:=890180717) (mid:=890191093) (hi:=890196252) (u:=10376) (v:=5159) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189306880=890185979 :=
  positive_midpoint (a:=20189184000) (b:=20189306880) (c:=20189429760) (lo:=890180717) (mid:=890185979) (hi:=890191093) (u:=5262) (v:=5114) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189498635=890194016 :=
  positive_midpoint (a:=20189429760) (b:=20189498635) (c:=20189552640) (lo:=890191093) (mid:=890194016) (hi:=890196252) (u:=2923) (v:=2236) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190289920=890227332 :=
  positive_midpoint (a:=20189552640) (b:=20190289920) (c:=20191047694) (lo:=890196252) (mid:=890227332) (hi:=890259136) (u:=31080) (v:=31804) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189921280=890211948 :=
  positive_midpoint (a:=20189552640) (b:=20189921280) (c:=20190289920) (lo:=890196252) (mid:=890211948) (hi:=890227332) (u:=15696) (v:=15384) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189743207=890204367 :=
  positive_midpoint (a:=20189552640) (b:=20189743207) (c:=20189921280) (lo:=890196252) (mid:=890204367) (hi:=890211948) (u:=8115) (v:=7581) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189675520=890201433 :=
  positive_midpoint (a:=20189552640) (b:=20189675520) (c:=20189743207) (lo:=890196252) (mid:=890201433) (hi:=890204367) (u:=5181) (v:=2934) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20189798400=890206743 :=
  positive_midpoint (a:=20189743207) (b:=20189798400) (c:=20189921280) (lo:=890204367) (mid:=890206743) (hi:=890211948) (u:=2376) (v:=5205) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190167040=890222241 :=
  positive_midpoint (a:=20189921280) (b:=20190167040) (c:=20190289920) (lo:=890211948) (mid:=890222241) (hi:=890227332) (u:=10293) (v:=5091) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190044160=890217105 :=
  positive_midpoint (a:=20189921280) (b:=20190044160) (c:=20190167040) (lo:=890211948) (mid:=890217105) (hi:=890222241) (u:=5157) (v:=5136) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190232370=890224963 :=
  positive_midpoint (a:=20190167040) (b:=20190232370) (c:=20190289920) (lo:=890222241) (mid:=890224963) (hi:=890227332) (u:=2722) (v:=2369) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190721556=890245499 :=
  positive_midpoint (a:=20190289920) (b:=20190721556) (c:=20191047694) (lo:=890227332) (mid:=890245499) (hi:=890259136) (u:=18167) (v:=13637) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190535680=890237643 :=
  positive_midpoint (a:=20190289920) (b:=20190535680) (c:=20190721556) (lo:=890227332) (mid:=890237643) (hi:=890245499) (u:=10311) (v:=7856) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190412800=890232467 :=
  positive_midpoint (a:=20190289920) (b:=20190412800) (c:=20190535680) (lo:=890227332) (mid:=890232467) (hi:=890237643) (u:=5135) (v:=5176) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190658560=890242854 :=
  positive_midpoint (a:=20190535680) (b:=20190658560) (c:=20190721556) (lo:=890237643) (mid:=890242854) (hi:=890245499) (u:=5211) (v:=2645) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190904320=890253122 :=
  positive_midpoint (a:=20190721556) (b:=20190904320) (c:=20191047694) (lo:=890245499) (mid:=890253122) (hi:=890259136) (u:=7623) (v:=6014) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20190781440=890248002 :=
  positive_midpoint (a:=20190721556) (b:=20190781440) (c:=20190904320) (lo:=890245499) (mid:=890248002) (hi:=890253122) (u:=2503) (v:=5120) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191027200=890258265 :=
  positive_midpoint (a:=20190904320) (b:=20191027200) (c:=20191047694) (lo:=890253122) (mid:=890258265) (hi:=890259136) (u:=5143) (v:=871) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank495413FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20185178830:ℕ).primeCounting=890012205 := c257 h0 h1
theorem rank495401FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20185667772:ℕ).primeCounting=890032748 := c262 h0 h1
theorem rank495389FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20186156737:ℕ).primeCounting=890053398 := c267 h0 h1
theorem rank495377FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20186645726:ℕ).primeCounting=890073916 := c272 h0 h1
theorem rank495371FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20186890229:ℕ).primeCounting=890084234 := c275 h0 h1
theorem rank495361FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20187297748:ℕ).primeCounting=890101289 := c279 h0 h1
theorem rank495359FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20187379254:ℕ).primeCounting=890104717 := c281 h0 h1
theorem rank495347FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20187868302:ℕ).primeCounting=890125349 := c286 h0 h1
theorem rank495343FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20188031323:ℕ).primeCounting=890132230 := c288 h0 h1
theorem rank495337FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20188275860:ℕ).primeCounting=890142651 := c291 h0 h1
theorem rank495323FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20188846469:ℕ).primeCounting=890166636 := c297 h0 h1
theorem rank495307FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20189498634:ℕ).primeCounting=890194016 := c303 h0 h1
theorem rank495301FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20189743206:ℕ).primeCounting=890204367 := c306 h0 h1
theorem rank495289FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20190232369:ℕ).primeCounting=890224963 := c311 h0 h1
theorem rank495277FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20190721555:ℕ).primeCounting=890245499 := c316 h0 h1
end ConfirmedCensus20160307200To20663623680
