module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c288 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159948800=719605797 :=
  positive_midpoint (a:=16157122560) (b:=16159948800) (c:=16163389440) (lo:=719485522) (mid:=719605797) (hi:=719752339) (u:=120275) (v:=146542) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158720000=719553481 :=
  positive_midpoint (a:=16157122560) (b:=16158720000) (c:=16159948800) (lo:=719485522) (mid:=719553481) (hi:=719605797) (u:=67959) (v:=52316) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157982720=719522232 :=
  positive_midpoint (a:=16157122560) (b:=16157982720) (c:=16158720000) (lo:=719485522) (mid:=719522232) (hi:=719553481) (u:=36710) (v:=31249) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157491200=719501173 :=
  positive_midpoint (a:=16157122560) (b:=16157491200) (c:=16157982720) (lo:=719485522) (mid:=719501173) (hi:=719522232) (u:=15651) (v:=21059) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157359759=719495629 :=
  positive_midpoint (a:=16157122560) (b:=16157359759) (c:=16157491200) (lo:=719485522) (mid:=719495629) (hi:=719501173) (u:=10107) (v:=5544) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157245440=719490751 :=
  positive_midpoint (a:=16157122560) (b:=16157245440) (c:=16157359759) (lo:=719485522) (mid:=719490751) (hi:=719495629) (u:=5229) (v:=4878) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157368320=719495996 :=
  positive_midpoint (a:=16157359759) (b:=16157368320) (c:=16157491200) (lo:=719495629) (mid:=719495996) (hi:=719501173) (u:=367) (v:=5177) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157736960=719511728 :=
  positive_midpoint (a:=16157491200) (b:=16157736960) (c:=16157982720) (lo:=719501173) (mid:=719511728) (hi:=719522232) (u:=10555) (v:=10504) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157614080=719506465 :=
  positive_midpoint (a:=16157491200) (b:=16157614080) (c:=16157736960) (lo:=719501173) (mid:=719506465) (hi:=719511728) (u:=5292) (v:=5263) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157859840=719516914 :=
  positive_midpoint (a:=16157736960) (b:=16157859840) (c:=16157982720) (lo:=719511728) (mid:=719516914) (hi:=719522232) (u:=5186) (v:=5318) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158351360=719537789 :=
  positive_midpoint (a:=16157982720) (b:=16158351360) (c:=16158720000) (lo:=719522232) (mid:=719537789) (hi:=719553481) (u:=15557) (v:=15692) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158142977=719528933 :=
  positive_midpoint (a:=16157982720) (b:=16158142977) (c:=16158351360) (lo:=719522232) (mid:=719528933) (hi:=719537789) (u:=6701) (v:=8856) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158105600=719527356 :=
  positive_midpoint (a:=16157982720) (b:=16158105600) (c:=16158142977) (lo:=719522232) (mid:=719527356) (hi:=719528933) (u:=5124) (v:=1577) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158228480=719532596 :=
  positive_midpoint (a:=16158142977) (b:=16158228480) (c:=16158351360) (lo:=719528933) (mid:=719532596) (hi:=719537789) (u:=3663) (v:=5193) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158508506=719544486 :=
  positive_midpoint (a:=16158351360) (b:=16158508506) (c:=16158720000) (lo:=719537789) (mid:=719544486) (hi:=719553481) (u:=6697) (v:=8995) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158474240=719543008 :=
  positive_midpoint (a:=16158351360) (b:=16158474240) (c:=16158508506) (lo:=719537789) (mid:=719543008) (hi:=719544486) (u:=5219) (v:=1478) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158597120=719548221 :=
  positive_midpoint (a:=16158508506) (b:=16158597120) (c:=16158720000) (lo:=719544486) (mid:=719548221) (hi:=719553481) (u:=3735) (v:=5260) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159239611=719575608 :=
  positive_midpoint (a:=16158720000) (b:=16159239611) (c:=16159948800) (lo:=719553481) (mid:=719575608) (hi:=719605797) (u:=22127) (v:=30189) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158965760=719563962 :=
  positive_midpoint (a:=16158720000) (b:=16158965760) (c:=16159239611) (lo:=719553481) (mid:=719563962) (hi:=719575608) (u:=10481) (v:=11646) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158821828=719557766 :=
  positive_midpoint (a:=16158720000) (b:=16158821828) (c:=16158965760) (lo:=719553481) (mid:=719557766) (hi:=719563962) (u:=4285) (v:=6196) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158769607=719555559 :=
  positive_midpoint (a:=16158720000) (b:=16158769607) (c:=16158821828) (lo:=719553481) (mid:=719555559) (hi:=719557766) (u:=2078) (v:=2207) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16158842880=719558665 :=
  positive_midpoint (a:=16158821828) (b:=16158842880) (c:=16158965760) (lo:=719557766) (mid:=719558665) (hi:=719563962) (u:=899) (v:=5297) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159088640=719569182 :=
  positive_midpoint (a:=16158965760) (b:=16159088640) (c:=16159239611) (lo:=719563962) (mid:=719569182) (hi:=719575608) (u:=5220) (v:=6426) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159082940=719568912 :=
  positive_midpoint (a:=16158965760) (b:=16159082940) (c:=16159088640) (lo:=719563962) (mid:=719568912) (hi:=719569182) (u:=4950) (v:=270) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159211520=719574402 :=
  positive_midpoint (a:=16159088640) (b:=16159211520) (c:=16159239611) (lo:=719569182) (mid:=719574402) (hi:=719575608) (u:=5220) (v:=1206) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159580160=719590086 :=
  positive_midpoint (a:=16159239611) (b:=16159580160) (c:=16159948800) (lo:=719575608) (mid:=719590086) (hi:=719605797) (u:=14478) (v:=15711) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159448511=719584506 :=
  positive_midpoint (a:=16159239611) (b:=16159448511) (c:=16159580160) (lo:=719575608) (mid:=719584506) (hi:=719590086) (u:=8898) (v:=5580) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159334400=719579665 :=
  positive_midpoint (a:=16159239611) (b:=16159334400) (c:=16159448511) (lo:=719575608) (mid:=719579665) (hi:=719584506) (u:=4057) (v:=4841) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159457280=719584881 :=
  positive_midpoint (a:=16159448511) (b:=16159457280) (c:=16159580160) (lo:=719584506) (mid:=719584881) (hi:=719590086) (u:=375) (v:=5205) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159709643=719595554 :=
  positive_midpoint (a:=16159580160) (b:=16159709643) (c:=16159948800) (lo:=719590086) (mid:=719595554) (hi:=719605797) (u:=5468) (v:=10243) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159703040=719595280 :=
  positive_midpoint (a:=16159580160) (b:=16159703040) (c:=16159709643) (lo:=719590086) (mid:=719595280) (hi:=719595554) (u:=5194) (v:=274) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16159825920=719600479 :=
  positive_midpoint (a:=16159709643) (b:=16159825920) (c:=16159948800) (lo:=719595554) (mid:=719600479) (hi:=719605797) (u:=4925) (v:=5318) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161792000=719684178 :=
  positive_midpoint (a:=16159948800) (b:=16161792000) (c:=16163389440) (lo:=719605797) (mid:=719684178) (hi:=719752339) (u:=78381) (v:=68161) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160808960=719642357 :=
  positive_midpoint (a:=16159948800) (b:=16160808960) (c:=16161792000) (lo:=719605797) (mid:=719642357) (hi:=719684178) (u:=36560) (v:=41821) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160336394=719622262 :=
  positive_midpoint (a:=16159948800) (b:=16160336394) (c:=16160808960) (lo:=719605797) (mid:=719622262) (hi:=719642357) (u:=16465) (v:=20095) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160194560=719616174 :=
  positive_midpoint (a:=16159948800) (b:=16160194560) (c:=16160336394) (lo:=719605797) (mid:=719616174) (hi:=719622262) (u:=10377) (v:=6088) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160071680=719610931 :=
  positive_midpoint (a:=16159948800) (b:=16160071680) (c:=16160194560) (lo:=719605797) (mid:=719610931) (hi:=719616174) (u:=5134) (v:=5243) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160317440=719621459 :=
  positive_midpoint (a:=16160194560) (b:=16160317440) (c:=16160336394) (lo:=719616174) (mid:=719621459) (hi:=719622262) (u:=5285) (v:=803) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160563200=719631909 :=
  positive_midpoint (a:=16160336394) (b:=16160563200) (c:=16160808960) (lo:=719622262) (mid:=719631909) (hi:=719642357) (u:=9647) (v:=10448) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160440320=719626741 :=
  positive_midpoint (a:=16160336394) (b:=16160440320) (c:=16160563200) (lo:=719622262) (mid:=719626741) (hi:=719631909) (u:=4479) (v:=5168) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160686080=719637105 :=
  positive_midpoint (a:=16160563200) (b:=16160686080) (c:=16160808960) (lo:=719631909) (mid:=719637105) (hi:=719642357) (u:=5196) (v:=5252) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161300480=719663235 :=
  positive_midpoint (a:=16160808960) (b:=16161300480) (c:=16161792000) (lo:=719642357) (mid:=719663235) (hi:=719684178) (u:=20878) (v:=20943) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161054720=719652736 :=
  positive_midpoint (a:=16160808960) (b:=16161054720) (c:=16161300480) (lo:=719642357) (mid:=719652736) (hi:=719663235) (u:=10379) (v:=10499) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16160931840=719647546 :=
  positive_midpoint (a:=16160808960) (b:=16160931840) (c:=16161054720) (lo:=719642357) (mid:=719647546) (hi:=719652736) (u:=5189) (v:=5190) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161177600=719657987 :=
  positive_midpoint (a:=16161054720) (b:=16161177600) (c:=16161300480) (lo:=719652736) (mid:=719657987) (hi:=719663235) (u:=5251) (v:=5248) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161546240=719673652 :=
  positive_midpoint (a:=16161300480) (b:=16161546240) (c:=16161792000) (lo:=719663235) (mid:=719673652) (hi:=719684178) (u:=10417) (v:=10526) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161423360=719668431 :=
  positive_midpoint (a:=16161300480) (b:=16161423360) (c:=16161546240) (lo:=719663235) (mid:=719668431) (hi:=719673652) (u:=5196) (v:=5221) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161669120=719678930 :=
  positive_midpoint (a:=16161546240) (b:=16161669120) (c:=16161792000) (lo:=719673652) (mid:=719678930) (hi:=719684178) (u:=5278) (v:=5248) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162652160=719720826 :=
  positive_midpoint (a:=16161792000) (b:=16162652160) (c:=16163389440) (lo:=719684178) (mid:=719720826) (hi:=719752339) (u:=36648) (v:=31513) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162283520=719705048 :=
  positive_midpoint (a:=16161792000) (b:=16162283520) (c:=16162652160) (lo:=719684178) (mid:=719705048) (hi:=719720826) (u:=20870) (v:=15778) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162037760=719694575 :=
  positive_midpoint (a:=16161792000) (b:=16162037760) (c:=16162283520) (lo:=719684178) (mid:=719694575) (hi:=719705048) (u:=10397) (v:=10473) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16161914880=719689312 :=
  positive_midpoint (a:=16161792000) (b:=16161914880) (c:=16162037760) (lo:=719684178) (mid:=719689312) (hi:=719694575) (u:=5134) (v:=5263) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162160640=719699768 :=
  positive_midpoint (a:=16162037760) (b:=16162160640) (c:=16162283520) (lo:=719694575) (mid:=719699768) (hi:=719705048) (u:=5193) (v:=5280) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162425916=719711126 :=
  positive_midpoint (a:=16162283520) (b:=16162425916) (c:=16162652160) (lo:=719705048) (mid:=719711126) (hi:=719720826) (u:=6078) (v:=9700) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162406400=719710293 :=
  positive_midpoint (a:=16162283520) (b:=16162406400) (c:=16162425916) (lo:=719705048) (mid:=719710293) (hi:=719711126) (u:=5245) (v:=833) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162529280=719715587 :=
  positive_midpoint (a:=16162425916) (b:=16162529280) (c:=16162652160) (lo:=719711126) (mid:=719715587) (hi:=719720826) (u:=4461) (v:=5239) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162897920=719731319 :=
  positive_midpoint (a:=16162652160) (b:=16162897920) (c:=16163389440) (lo:=719720826) (mid:=719731319) (hi:=719752339) (u:=10493) (v:=21020) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162775040=719726050 :=
  positive_midpoint (a:=16162652160) (b:=16162775040) (c:=16162897920) (lo:=719720826) (mid:=719726050) (hi:=719731319) (u:=5224) (v:=5269) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162739391=719724536 :=
  positive_midpoint (a:=16162652160) (b:=16162739391) (c:=16162775040) (lo:=719720826) (mid:=719724536) (hi:=719726050) (u:=3710) (v:=1514) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16162843885=719728979 :=
  positive_midpoint (a:=16162775040) (b:=16162843885) (c:=16162897920) (lo:=719726050) (mid:=719728979) (hi:=719731319) (u:=2929) (v:=2340) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16163143680=719741818 :=
  positive_midpoint (a:=16162897920) (b:=16163143680) (c:=16163389440) (lo:=719731319) (mid:=719741818) (hi:=719752339) (u:=10499) (v:=10521) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16163020800=719736577 :=
  positive_midpoint (a:=16162897920) (b:=16163020800) (c:=16163143680) (lo:=719731319) (mid:=719736577) (hi:=719741818) (u:=5258) (v:=5241) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16163266560=719747017 :=
  positive_midpoint (a:=16163143680) (b:=16163266560) (c:=16163389440) (lo:=719741818) (mid:=719747017) (hi:=719752339) (u:=5199) (v:=5322) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank618913FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16157359758:ℕ).primeCounting=719495629 := c258 h0 h1
theorem rank618883FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16158142976:ℕ).primeCounting=719528933 := c266 h0 h1
theorem rank618869FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16158508505:ℕ).primeCounting=719544486 := c270 h0 h1
theorem rank618859FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16158769606:ℕ).primeCounting=719555559 := c273 h0 h1
theorem rank618857FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16158821827:ℕ).primeCounting=719557766 := c274 h0 h1
theorem rank618847FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16159082939:ℕ).primeCounting=719568912 := c277 h0 h1
theorem rank618841FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16159239610:ℕ).primeCounting=719575608 := c280 h0 h1
theorem rank618833FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16159448510:ℕ).primeCounting=719584506 := c282 h0 h1
theorem rank618823FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16159709642:ℕ).primeCounting=719595554 := c286 h0 h1
theorem rank618799FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16160336393:ℕ).primeCounting=719622262 := c292 h0 h1
theorem rank618719FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16162425915:ℕ).primeCounting=719711126 := c310 h0 h1
theorem rank618707FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16162739390:ℕ).primeCounting=719724536 := c313 h0 h1
theorem rank618703FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16162843884:ℕ).primeCounting=719728979 := c315 h0 h1
end ConfirmedCensus16133775360To16637091840
