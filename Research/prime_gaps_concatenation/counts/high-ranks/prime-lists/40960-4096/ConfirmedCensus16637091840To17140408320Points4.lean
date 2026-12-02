module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c288 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663388160=741008926 :=
  positive_midpoint (a:=16660193280) (b:=16663388160) (c:=16666361117) (lo:=740873271) (mid:=741008926) (hi:=741135721) (u:=135655) (v:=126795) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661667840=740935944 :=
  positive_midpoint (a:=16660193280) (b:=16661667840) (c:=16663388160) (lo:=740873271) (mid:=740935944) (hi:=741008926) (u:=62673) (v:=72982) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660807680=740899461 :=
  positive_midpoint (a:=16660193280) (b:=16660807680) (c:=16661667840) (lo:=740873271) (mid:=740899461) (hi:=740935944) (u:=26190) (v:=36483) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660530039=740887587 :=
  positive_midpoint (a:=16660193280) (b:=16660530039) (c:=16660807680) (lo:=740873271) (mid:=740887587) (hi:=740899461) (u:=14316) (v:=11874) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660316160=740878502 :=
  positive_midpoint (a:=16660193280) (b:=16660316160) (c:=16660530039) (lo:=740873271) (mid:=740878502) (hi:=740887587) (u:=5231) (v:=9085) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660196957=740873415 :=
  positive_midpoint (a:=16660193280) (b:=16660196957) (c:=16660316160) (lo:=740873271) (mid:=740873415) (hi:=740878502) (u:=144) (v:=5087) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660439040=740883692 :=
  positive_midpoint (a:=16660316160) (b:=16660439040) (c:=16660530039) (lo:=740878502) (mid:=740883692) (hi:=740887587) (u:=5190) (v:=3895) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660641069=740892318 :=
  positive_midpoint (a:=16660530039) (b:=16660641069) (c:=16660807680) (lo:=740887587) (mid:=740892318) (hi:=740899461) (u:=4731) (v:=7143) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660561920=740888995 :=
  positive_midpoint (a:=16660530039) (b:=16660561920) (c:=16660641069) (lo:=740887587) (mid:=740888995) (hi:=740892318) (u:=1408) (v:=3323) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660684800=740894191 :=
  positive_midpoint (a:=16660641069) (b:=16660684800) (c:=16660807680) (lo:=740892318) (mid:=740894191) (hi:=740899461) (u:=1873) (v:=5270) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661176320=740915085 :=
  positive_midpoint (a:=16660807680) (b:=16661176320) (c:=16661667840) (lo:=740899461) (mid:=740915085) (hi:=740935944) (u:=15624) (v:=20859) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661029685=740908854 :=
  positive_midpoint (a:=16660807680) (b:=16661029685) (c:=16661176320) (lo:=740899461) (mid:=740908854) (hi:=740915085) (u:=9393) (v:=6231) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660930560=740904657 :=
  positive_midpoint (a:=16660807680) (b:=16660930560) (c:=16661029685) (lo:=740899461) (mid:=740904657) (hi:=740908854) (u:=5196) (v:=4197) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661053440=740909846 :=
  positive_midpoint (a:=16661029685) (b:=16661053440) (c:=16661176320) (lo:=740908854) (mid:=740909846) (hi:=740915085) (u:=992) (v:=5239) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661422080=740925557 :=
  positive_midpoint (a:=16661176320) (b:=16661422080) (c:=16661667840) (lo:=740915085) (mid:=740925557) (hi:=740935944) (u:=10472) (v:=10387) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661299200=740920301 :=
  positive_midpoint (a:=16661176320) (b:=16661299200) (c:=16661422080) (lo:=740915085) (mid:=740920301) (hi:=740925557) (u:=5216) (v:=5256) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661544960=740930716 :=
  positive_midpoint (a:=16661422080) (b:=16661544960) (c:=16661667840) (lo:=740925557) (mid:=740930716) (hi:=740935944) (u:=5159) (v:=5228) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662405120=740967178 :=
  positive_midpoint (a:=16661667840) (b:=16662405120) (c:=16663388160) (lo:=740935944) (mid:=740967178) (hi:=741008926) (u:=31234) (v:=41748) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662029069=740951282 :=
  positive_midpoint (a:=16661667840) (b:=16662029069) (c:=16662405120) (lo:=740935944) (mid:=740951282) (hi:=740967178) (u:=15338) (v:=15896) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661913600=740946346 :=
  positive_midpoint (a:=16661667840) (b:=16661913600) (c:=16662029069) (lo:=740935944) (mid:=740946346) (hi:=740951282) (u:=10402) (v:=4936) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661790720=740941095 :=
  positive_midpoint (a:=16661667840) (b:=16661790720) (c:=16661913600) (lo:=740935944) (mid:=740941095) (hi:=740946346) (u:=5151) (v:=5251) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16661973545=740948914 :=
  positive_midpoint (a:=16661913600) (b:=16661973545) (c:=16662029069) (lo:=740946346) (mid:=740948914) (hi:=740951282) (u:=2568) (v:=2368) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662159360=740956757 :=
  positive_midpoint (a:=16662029069) (b:=16662159360) (c:=16662405120) (lo:=740951282) (mid:=740956757) (hi:=740967178) (u:=5475) (v:=10421) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662036480=740951594 :=
  positive_midpoint (a:=16662029069) (b:=16662036480) (c:=16662159360) (lo:=740951282) (mid:=740951594) (hi:=740956757) (u:=312) (v:=5163) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662282240=740961945 :=
  positive_midpoint (a:=16662159360) (b:=16662282240) (c:=16662405120) (lo:=740956757) (mid:=740961945) (hi:=740967178) (u:=5188) (v:=5233) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662896640=740988037 :=
  positive_midpoint (a:=16662405120) (b:=16662896640) (c:=16663388160) (lo:=740967178) (mid:=740988037) (hi:=741008926) (u:=20859) (v:=20889) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662650880=740977666 :=
  positive_midpoint (a:=16662405120) (b:=16662650880) (c:=16662896640) (lo:=740967178) (mid:=740977666) (hi:=740988037) (u:=10488) (v:=10371) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662528000=740972397 :=
  positive_midpoint (a:=16662405120) (b:=16662528000) (c:=16662650880) (lo:=740967178) (mid:=740972397) (hi:=740977666) (u:=5219) (v:=5269) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16662773760=740982870 :=
  positive_midpoint (a:=16662650880) (b:=16662773760) (c:=16662896640) (lo:=740977666) (mid:=740982870) (hi:=740988037) (u:=5204) (v:=5167) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663142400=740998538 :=
  positive_midpoint (a:=16662896640) (b:=16663142400) (c:=16663388160) (lo:=740988037) (mid:=740998538) (hi:=741008926) (u:=10501) (v:=10388) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663019520=740993324 :=
  positive_midpoint (a:=16662896640) (b:=16663019520) (c:=16663142400) (lo:=740988037) (mid:=740993324) (hi:=740998538) (u:=5287) (v:=5214) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663265280=741003769 :=
  positive_midpoint (a:=16663142400) (b:=16663265280) (c:=16663388160) (lo:=740998538) (mid:=741003769) (hi:=741008926) (u:=5231) (v:=5157) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664739840=741066517 :=
  positive_midpoint (a:=16663388160) (b:=16664739840) (c:=16666361117) (lo:=741008926) (mid:=741066517) (hi:=741135721) (u:=57591) (v:=69204) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664125440=741040528 :=
  positive_midpoint (a:=16663388160) (b:=16664125440) (c:=16664739840) (lo:=741008926) (mid:=741040528) (hi:=741066517) (u:=31602) (v:=25989) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663756800=741024636 :=
  positive_midpoint (a:=16663388160) (b:=16663756800) (c:=16664125440) (lo:=741008926) (mid:=741024636) (hi:=741040528) (u:=15710) (v:=15892) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663633920=741019379 :=
  positive_midpoint (a:=16663388160) (b:=16663633920) (c:=16663756800) (lo:=741008926) (mid:=741019379) (hi:=741024636) (u:=10453) (v:=5257) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663511040=741014142 :=
  positive_midpoint (a:=16663388160) (b:=16663511040) (c:=16663633920) (lo:=741008926) (mid:=741014142) (hi:=741019379) (u:=5216) (v:=5237) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663639439=741019598 :=
  positive_midpoint (a:=16663633920) (b:=16663639439) (c:=16663756800) (lo:=741019379) (mid:=741019598) (hi:=741024636) (u:=219) (v:=5038) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663879680=741029911 :=
  positive_midpoint (a:=16663756800) (b:=16663879680) (c:=16664125440) (lo:=741024636) (mid:=741029911) (hi:=741040528) (u:=5275) (v:=10617) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16663861584=741029129 :=
  positive_midpoint (a:=16663756800) (b:=16663861584) (c:=16663879680) (lo:=741024636) (mid:=741029129) (hi:=741029911) (u:=4493) (v:=782) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664002560=741035274 :=
  positive_midpoint (a:=16663879680) (b:=16664002560) (c:=16664125440) (lo:=741029911) (mid:=741035274) (hi:=741040528) (u:=5363) (v:=5254) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664494080=741056113 :=
  positive_midpoint (a:=16664125440) (b:=16664494080) (c:=16664739840) (lo:=741040528) (mid:=741056113) (hi:=741066517) (u:=15585) (v:=10404) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664248320=741045686 :=
  positive_midpoint (a:=16664125440) (b:=16664248320) (c:=16664494080) (lo:=741040528) (mid:=741045686) (hi:=741056113) (u:=5158) (v:=10427) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664139273=741041113 :=
  positive_midpoint (a:=16664125440) (b:=16664139273) (c:=16664248320) (lo:=741040528) (mid:=741041113) (hi:=741045686) (u:=585) (v:=4573) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664371200=741050915 :=
  positive_midpoint (a:=16664248320) (b:=16664371200) (c:=16664494080) (lo:=741045686) (mid:=741050915) (hi:=741056113) (u:=5229) (v:=5198) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664639136=741062260 :=
  positive_midpoint (a:=16664494080) (b:=16664639136) (c:=16664739840) (lo:=741056113) (mid:=741062260) (hi:=741066517) (u:=6147) (v:=4257) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664616960=741061325 :=
  positive_midpoint (a:=16664494080) (b:=16664616960) (c:=16664639136) (lo:=741056113) (mid:=741061325) (hi:=741062260) (u:=5212) (v:=935) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664694678=741064584 :=
  positive_midpoint (a:=16664639136) (b:=16664694678) (c:=16664739840) (lo:=741062260) (mid:=741064584) (hi:=741066517) (u:=2324) (v:=1933) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665477120=741098065 :=
  positive_midpoint (a:=16664739840) (b:=16665477120) (c:=16666361117) (lo:=741066517) (mid:=741098065) (hi:=741135721) (u:=31548) (v:=37656) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665194575=741086121 :=
  positive_midpoint (a:=16664739840) (b:=16665194575) (c:=16665477120) (lo:=741066517) (mid:=741086121) (hi:=741098065) (u:=19604) (v:=11944) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664985600=741077099 :=
  positive_midpoint (a:=16664739840) (b:=16664985600) (c:=16665194575) (lo:=741066517) (mid:=741077099) (hi:=741086121) (u:=10582) (v:=9022) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16664862720=741071829 :=
  positive_midpoint (a:=16664739840) (b:=16664862720) (c:=16664985600) (lo:=741066517) (mid:=741071829) (hi:=741077099) (u:=5312) (v:=5270) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665108480=741082354 :=
  positive_midpoint (a:=16664985600) (b:=16665108480) (c:=16665194575) (lo:=741077099) (mid:=741082354) (hi:=741086121) (u:=5255) (v:=3767) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665354240=741092849 :=
  positive_midpoint (a:=16665194575) (b:=16665354240) (c:=16665477120) (lo:=741086121) (mid:=741092849) (hi:=741098065) (u:=6728) (v:=5216) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665231360=741087656 :=
  positive_midpoint (a:=16665194575) (b:=16665231360) (c:=16665354240) (lo:=741086121) (mid:=741087656) (hi:=741092849) (u:=1535) (v:=5193) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665472308=741097878 :=
  positive_midpoint (a:=16665354240) (b:=16665472308) (c:=16665477120) (lo:=741092849) (mid:=741097878) (hi:=741098065) (u:=5029) (v:=187) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665968640=741118919 :=
  positive_midpoint (a:=16665477120) (b:=16665968640) (c:=16666361117) (lo:=741098065) (mid:=741118919) (hi:=741135721) (u:=20854) (v:=16802) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665722880=741108610 :=
  positive_midpoint (a:=16665477120) (b:=16665722880) (c:=16665968640) (lo:=741098065) (mid:=741108610) (hi:=741118919) (u:=10545) (v:=10309) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665600000=741103367 :=
  positive_midpoint (a:=16665477120) (b:=16665600000) (c:=16665722880) (lo:=741098065) (mid:=741103367) (hi:=741108610) (u:=5302) (v:=5243) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16665845760=741113805 :=
  positive_midpoint (a:=16665722880) (b:=16665845760) (c:=16665968640) (lo:=741108610) (mid:=741113805) (hi:=741118919) (u:=5195) (v:=5114) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16666214400=741129385 :=
  positive_midpoint (a:=16665968640) (b:=16666214400) (c:=16666361117) (lo:=741118919) (mid:=741129385) (hi:=741135721) (u:=10466) (v:=6336) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16666091520=741124197 :=
  positive_midpoint (a:=16665968640) (b:=16666091520) (c:=16666214400) (lo:=741118919) (mid:=741124197) (hi:=741129385) (u:=5278) (v:=5188) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16666337280=741134692 :=
  positive_midpoint (a:=16666214400) (b:=16666337280) (c:=16666361117) (lo:=741129385) (mid:=741134692) (hi:=741135721) (u:=5307) (v:=1029) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank600233FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16660196956:ℕ).primeCounting=740873415 := c257 h0 h1
theorem rank600221FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16660530038:ℕ).primeCounting=740887587 := c260 h0 h1
theorem rank600217FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16660641068:ℕ).primeCounting=740892318 := c262 h0 h1
theorem rank600203FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16661029684:ℕ).primeCounting=740908854 := c266 h0 h1
theorem rank600169FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16661973544:ℕ).primeCounting=740948914 := c275 h0 h1
theorem rank600167FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16662029068:ℕ).primeCounting=740951282 := c276 h0 h1
theorem rank600109FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16663639438:ℕ).primeCounting=741019598 := c291 h0 h1
theorem rank600101FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16663861583:ℕ).primeCounting=741029129 := c293 h0 h1
theorem rank600091FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16664139272:ℕ).primeCounting=741041113 := c297 h0 h1
theorem rank600073FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16664639135:ℕ).primeCounting=741062260 := c302 h0 h1
theorem rank600071FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16664694677:ℕ).primeCounting=741064584 := c303 h0 h1
theorem rank600053FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16665194574:ℕ).primeCounting=741086121 := c308 h0 h1
theorem rank600043FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16665472307:ℕ).primeCounting=741097878 := c311 h0 h1
end ConfirmedCensus16637091840To17140408320
