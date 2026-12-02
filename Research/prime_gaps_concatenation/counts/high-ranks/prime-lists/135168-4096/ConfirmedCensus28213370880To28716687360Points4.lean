module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c288 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244705280=1227157950 :=
  positive_midpoint (a:=28241018880) (b:=28244705280) (c:=28247777280) (lo:=1227004862) (mid:=1227157950) (hi:=1227285367) (u:=153088) (v:=127417) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242763498=1227077317 :=
  positive_midpoint (a:=28241018880) (b:=28242763498) (c:=28244705280) (lo:=1227004862) (mid:=1227077317) (hi:=1227157950) (u:=72455) (v:=80633) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241879040=1227040565 :=
  positive_midpoint (a:=28241018880) (b:=28241879040) (c:=28242763498) (lo:=1227004862) (mid:=1227040565) (hi:=1227077317) (u:=35703) (v:=36752) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241387520=1227020265 :=
  positive_midpoint (a:=28241018880) (b:=28241387520) (c:=28241879040) (lo:=1227004862) (mid:=1227020265) (hi:=1227040565) (u:=15403) (v:=20300) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241264640=1227015180 :=
  positive_midpoint (a:=28241018880) (b:=28241264640) (c:=28241387520) (lo:=1227004862) (mid:=1227015180) (hi:=1227020265) (u:=10318) (v:=5085) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241141760=1227010017 :=
  positive_midpoint (a:=28241018880) (b:=28241141760) (c:=28241264640) (lo:=1227004862) (mid:=1227010017) (hi:=1227015180) (u:=5155) (v:=5163) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241327795=1227017768 :=
  positive_midpoint (a:=28241264640) (b:=28241327795) (c:=28241387520) (lo:=1227015180) (mid:=1227017768) (hi:=1227020265) (u:=2588) (v:=2497) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241633280=1227030530 :=
  positive_midpoint (a:=28241387520) (b:=28241633280) (c:=28241879040) (lo:=1227020265) (mid:=1227030530) (hi:=1227040565) (u:=10265) (v:=10035) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241510400=1227025442 :=
  positive_midpoint (a:=28241387520) (b:=28241510400) (c:=28241633280) (lo:=1227020265) (mid:=1227025442) (hi:=1227030530) (u:=5177) (v:=5088) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241756160=1227035563 :=
  positive_midpoint (a:=28241633280) (b:=28241756160) (c:=28241879040) (lo:=1227030530) (mid:=1227035563) (hi:=1227040565) (u:=5033) (v:=5002) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242370560=1227061050 :=
  positive_midpoint (a:=28241879040) (b:=28242370560) (c:=28242763498) (lo:=1227040565) (mid:=1227061050) (hi:=1227077317) (u:=20485) (v:=16267) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242124800=1227050798 :=
  positive_midpoint (a:=28241879040) (b:=28242124800) (c:=28242370560) (lo:=1227040565) (mid:=1227050798) (hi:=1227061050) (u:=10233) (v:=10252) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242001920=1227045716 :=
  positive_midpoint (a:=28241879040) (b:=28242001920) (c:=28242124800) (lo:=1227040565) (mid:=1227045716) (hi:=1227050798) (u:=5151) (v:=5082) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242247680=1227055999 :=
  positive_midpoint (a:=28242124800) (b:=28242247680) (c:=28242370560) (lo:=1227050798) (mid:=1227055999) (hi:=1227061050) (u:=5201) (v:=5051) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242616320=1227071164 :=
  positive_midpoint (a:=28242370560) (b:=28242616320) (c:=28242763498) (lo:=1227061050) (mid:=1227071164) (hi:=1227077317) (u:=10114) (v:=6153) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242493440=1227066113 :=
  positive_midpoint (a:=28242370560) (b:=28242493440) (c:=28242616320) (lo:=1227061050) (mid:=1227066113) (hi:=1227071164) (u:=5063) (v:=5051) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242739200=1227076308 :=
  positive_midpoint (a:=28242616320) (b:=28242739200) (c:=28242763498) (lo:=1227071164) (mid:=1227076308) (hi:=1227077317) (u:=5144) (v:=1009) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243722240=1227117152 :=
  positive_midpoint (a:=28242763498) (b:=28243722240) (c:=28244705280) (lo:=1227077317) (mid:=1227117152) (hi:=1227157950) (u:=39835) (v:=40798) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243230720=1227096791 :=
  positive_midpoint (a:=28242763498) (b:=28243230720) (c:=28243722240) (lo:=1227077317) (mid:=1227096791) (hi:=1227117152) (u:=19474) (v:=20361) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242984960=1227086550 :=
  positive_midpoint (a:=28242763498) (b:=28242984960) (c:=28243230720) (lo:=1227077317) (mid:=1227086550) (hi:=1227096791) (u:=9233) (v:=10241) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28242862080=1227081376 :=
  positive_midpoint (a:=28242763498) (b:=28242862080) (c:=28242984960) (lo:=1227077317) (mid:=1227081376) (hi:=1227086550) (u:=4059) (v:=5174) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243107840=1227091644 :=
  positive_midpoint (a:=28242984960) (b:=28243107840) (c:=28243230720) (lo:=1227086550) (mid:=1227091644) (hi:=1227096791) (u:=5094) (v:=5147) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243476480=1227106932 :=
  positive_midpoint (a:=28243230720) (b:=28243476480) (c:=28243722240) (lo:=1227096791) (mid:=1227106932) (hi:=1227117152) (u:=10141) (v:=10220) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243353600=1227101800 :=
  positive_midpoint (a:=28243230720) (b:=28243353600) (c:=28243476480) (lo:=1227096791) (mid:=1227101800) (hi:=1227106932) (u:=5009) (v:=5132) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243599360=1227112129 :=
  positive_midpoint (a:=28243476480) (b:=28243599360) (c:=28243722240) (lo:=1227106932) (mid:=1227112129) (hi:=1227117152) (u:=5197) (v:=5023) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244213760=1227137598 :=
  positive_midpoint (a:=28243722240) (b:=28244213760) (c:=28244705280) (lo:=1227117152) (mid:=1227137598) (hi:=1227157950) (u:=20446) (v:=20352) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243968000=1227127368 :=
  positive_midpoint (a:=28243722240) (b:=28243968000) (c:=28244213760) (lo:=1227117152) (mid:=1227127368) (hi:=1227137598) (u:=10216) (v:=10230) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28243845120=1227122238 :=
  positive_midpoint (a:=28243722240) (b:=28243845120) (c:=28243968000) (lo:=1227117152) (mid:=1227122238) (hi:=1227127368) (u:=5086) (v:=5130) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244090880=1227132556 :=
  positive_midpoint (a:=28243968000) (b:=28244090880) (c:=28244213760) (lo:=1227127368) (mid:=1227132556) (hi:=1227137598) (u:=5188) (v:=5042) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244459520=1227147787 :=
  positive_midpoint (a:=28244213760) (b:=28244459520) (c:=28244705280) (lo:=1227137598) (mid:=1227147787) (hi:=1227157950) (u:=10189) (v:=10163) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244336640=1227142684 :=
  positive_midpoint (a:=28244213760) (b:=28244336640) (c:=28244459520) (lo:=1227137598) (mid:=1227142684) (hi:=1227147787) (u:=5086) (v:=5103) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244582400=1227152885 :=
  positive_midpoint (a:=28244459520) (b:=28244582400) (c:=28244705280) (lo:=1227147787) (mid:=1227152885) (hi:=1227157950) (u:=5098) (v:=5065) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246114041=1227216393 :=
  positive_midpoint (a:=28244705280) (b:=28246114041) (c:=28247777280) (lo:=1227157950) (mid:=1227216393) (hi:=1227285367) (u:=58443) (v:=68974) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245319680=1227183365 :=
  positive_midpoint (a:=28244705280) (b:=28245319680) (c:=28246114041) (lo:=1227157950) (mid:=1227183365) (hi:=1227216393) (u:=25415) (v:=33028) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245073920=1227173171 :=
  positive_midpoint (a:=28244705280) (b:=28245073920) (c:=28245319680) (lo:=1227157950) (mid:=1227173171) (hi:=1227183365) (u:=15221) (v:=10194) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244837550=1227163378 :=
  positive_midpoint (a:=28244705280) (b:=28244837550) (c:=28245073920) (lo:=1227157950) (mid:=1227163378) (hi:=1227173171) (u:=5428) (v:=9793) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244828160=1227162973 :=
  positive_midpoint (a:=28244705280) (b:=28244828160) (c:=28244837550) (lo:=1227157950) (mid:=1227162973) (hi:=1227163378) (u:=5023) (v:=405) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28244951040=1227168040 :=
  positive_midpoint (a:=28244837550) (b:=28244951040) (c:=28245073920) (lo:=1227163378) (mid:=1227168040) (hi:=1227173171) (u:=4662) (v:=5131) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245196800=1227178202 :=
  positive_midpoint (a:=28245073920) (b:=28245196800) (c:=28245319680) (lo:=1227173171) (mid:=1227178202) (hi:=1227183365) (u:=5031) (v:=5163) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245156662=1227176569 :=
  positive_midpoint (a:=28245073920) (b:=28245156662) (c:=28245196800) (lo:=1227173171) (mid:=1227176569) (hi:=1227178202) (u:=3398) (v:=1633) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245316221=1227183224 :=
  positive_midpoint (a:=28245196800) (b:=28245316221) (c:=28245319680) (lo:=1227178202) (mid:=1227183224) (hi:=1227183365) (u:=5022) (v:=141) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245688320=1227198637 :=
  positive_midpoint (a:=28245319680) (b:=28245688320) (c:=28246114041) (lo:=1227183365) (mid:=1227198637) (hi:=1227216393) (u:=15272) (v:=17756) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245565440=1227193564 :=
  positive_midpoint (a:=28245319680) (b:=28245565440) (c:=28245688320) (lo:=1227183365) (mid:=1227193564) (hi:=1227198637) (u:=10199) (v:=5073) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245442560=1227188437 :=
  positive_midpoint (a:=28245319680) (b:=28245442560) (c:=28245565440) (lo:=1227183365) (mid:=1227188437) (hi:=1227193564) (u:=5072) (v:=5127) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245635344=1227196473 :=
  positive_midpoint (a:=28245565440) (b:=28245635344) (c:=28245688320) (lo:=1227193564) (mid:=1227196473) (hi:=1227198637) (u:=2909) (v:=2164) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245934080=1227208820 :=
  positive_midpoint (a:=28245688320) (b:=28245934080) (c:=28246114041) (lo:=1227198637) (mid:=1227208820) (hi:=1227216393) (u:=10183) (v:=7573) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28245811200=1227203760 :=
  positive_midpoint (a:=28245688320) (b:=28245811200) (c:=28245934080) (lo:=1227198637) (mid:=1227203760) (hi:=1227208820) (u:=5123) (v:=5060) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246056960=1227213978 :=
  positive_midpoint (a:=28245934080) (b:=28246056960) (c:=28246114041) (lo:=1227208820) (mid:=1227213978) (hi:=1227216393) (u:=5158) (v:=2415) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246917120=1227249624 :=
  positive_midpoint (a:=28246114041) (b:=28246917120) (c:=28247777280) (lo:=1227216393) (mid:=1227249624) (hi:=1227285367) (u:=33231) (v:=35743) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246548480=1227234480 :=
  positive_midpoint (a:=28246114041) (b:=28246548480) (c:=28246917120) (lo:=1227216393) (mid:=1227234480) (hi:=1227249624) (u:=18087) (v:=15144) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246302720=1227224248 :=
  positive_midpoint (a:=28246114041) (b:=28246302720) (c:=28246548480) (lo:=1227216393) (mid:=1227224248) (hi:=1227234480) (u:=7855) (v:=10232) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246179840=1227219114 :=
  positive_midpoint (a:=28246114041) (b:=28246179840) (c:=28246302720) (lo:=1227216393) (mid:=1227219114) (hi:=1227224248) (u:=2721) (v:=5134) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246425600=1227229395 :=
  positive_midpoint (a:=28246302720) (b:=28246425600) (c:=28246548480) (lo:=1227224248) (mid:=1227229395) (hi:=1227234480) (u:=5147) (v:=5085) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246752330=1227242869 :=
  positive_midpoint (a:=28246548480) (b:=28246752330) (c:=28246917120) (lo:=1227234480) (mid:=1227242869) (hi:=1227249624) (u:=8389) (v:=6755) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246671360=1227239559 :=
  positive_midpoint (a:=28246548480) (b:=28246671360) (c:=28246752330) (lo:=1227234480) (mid:=1227239559) (hi:=1227242869) (u:=5079) (v:=3310) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28246794240=1227244591 :=
  positive_midpoint (a:=28246752330) (b:=28246794240) (c:=28246917120) (lo:=1227242869) (mid:=1227244591) (hi:=1227249624) (u:=1722) (v:=5033) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247285760=1227264941 :=
  positive_midpoint (a:=28246917120) (b:=28247285760) (c:=28247777280) (lo:=1227249624) (mid:=1227264941) (hi:=1227285367) (u:=15317) (v:=20426) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247162880=1227259845 :=
  positive_midpoint (a:=28246917120) (b:=28247162880) (c:=28247285760) (lo:=1227249624) (mid:=1227259845) (hi:=1227264941) (u:=10221) (v:=5096) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247040000=1227254688 :=
  positive_midpoint (a:=28246917120) (b:=28247040000) (c:=28247162880) (lo:=1227249624) (mid:=1227254688) (hi:=1227259845) (u:=5064) (v:=5157) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247231066=1227262653 :=
  positive_midpoint (a:=28247162880) (b:=28247231066) (c:=28247285760) (lo:=1227259845) (mid:=1227262653) (hi:=1227264941) (u:=2808) (v:=2288) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247531520=1227275084 :=
  positive_midpoint (a:=28247285760) (b:=28247531520) (c:=28247777280) (lo:=1227264941) (mid:=1227275084) (hi:=1227285367) (u:=10143) (v:=10283) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247408640=1227269977 :=
  positive_midpoint (a:=28247285760) (b:=28247408640) (c:=28247531520) (lo:=1227264941) (mid:=1227269977) (hi:=1227275084) (u:=5036) (v:=5107) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247654400=1227280208 :=
  positive_midpoint (a:=28247531520) (b:=28247654400) (c:=28247777280) (lo:=1227275084) (mid:=1227280208) (hi:=1227285367) (u:=5124) (v:=5159) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank354091FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28241327794:ℕ).primeCounting=1227017768 := c259 h0 h1
theorem rank354073FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28242763497:ℕ).primeCounting=1227077317 := c272 h0 h1
theorem rank354047FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28244837549:ℕ).primeCounting=1227163378 := c290 h0 h1
theorem rank354043FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28245156661:ℕ).primeCounting=1227176569 := c293 h0 h1
theorem rank354041FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28245316220:ℕ).primeCounting=1227183224 := c295 h0 h1
theorem rank354037FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28245635343:ℕ).primeCounting=1227196473 := c299 h0 h1
theorem rank354031FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28246114040:ℕ).primeCounting=1227216393 := c304 h0 h1
theorem rank354023FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28246752329:ℕ).primeCounting=1227242869 := c310 h0 h1
theorem rank354017FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28247231065:ℕ).primeCounting=1227262653 := c315 h0 h1
end ConfirmedCensus28213370880To28716687360
