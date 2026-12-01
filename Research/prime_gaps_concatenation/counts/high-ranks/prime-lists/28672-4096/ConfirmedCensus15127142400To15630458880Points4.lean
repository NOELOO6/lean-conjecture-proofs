module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c288 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151595520=676650426 :=
  positive_midpoint (a:=15149137920) (b:=15151595520) (c:=15154431232) (lo:=676545785) (mid:=676650426) (hi:=676771721) (u:=104641) (v:=121295) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150298537=676595154 :=
  positive_midpoint (a:=15149137920) (b:=15150298537) (c:=15151595520) (lo:=676545785) (mid:=676595154) (hi:=676650426) (u:=49369) (v:=55272) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149839488=676575681 :=
  positive_midpoint (a:=15149137920) (b:=15149839488) (c:=15150298537) (lo:=676545785) (mid:=676575681) (hi:=676595154) (u:=29896) (v:=19473) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149383680=676556219 :=
  positive_midpoint (a:=15149137920) (b:=15149383680) (c:=15149839488) (lo:=676545785) (mid:=676556219) (hi:=676575681) (u:=10434) (v:=19462) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149260800=676551048 :=
  positive_midpoint (a:=15149137920) (b:=15149260800) (c:=15149383680) (lo:=676545785) (mid:=676551048) (hi:=676556219) (u:=5263) (v:=5171) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149150966=676546355 :=
  positive_midpoint (a:=15149137920) (b:=15149150966) (c:=15149260800) (lo:=676545785) (mid:=676546355) (hi:=676551048) (u:=570) (v:=4693) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149288666=676552203 :=
  positive_midpoint (a:=15149260800) (b:=15149288666) (c:=15149383680) (lo:=676551048) (mid:=676552203) (hi:=676556219) (u:=1155) (v:=4016) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149629440=676566701 :=
  positive_midpoint (a:=15149383680) (b:=15149629440) (c:=15149839488) (lo:=676556219) (mid:=676566701) (hi:=676575681) (u:=10482) (v:=8980) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149506560=676561475 :=
  positive_midpoint (a:=15149383680) (b:=15149506560) (c:=15149629440) (lo:=676556219) (mid:=676561475) (hi:=676566701) (u:=5256) (v:=5226) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149752320=676571978 :=
  positive_midpoint (a:=15149629440) (b:=15149752320) (c:=15149839488) (lo:=676566701) (mid:=676571978) (hi:=676575681) (u:=5277) (v:=3703) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149998080=676582381 :=
  positive_midpoint (a:=15149839488) (b:=15149998080) (c:=15150298537) (lo:=676575681) (mid:=676582381) (hi:=676595154) (u:=6700) (v:=12773) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149885392=676577616 :=
  positive_midpoint (a:=15149839488) (b:=15149885392) (c:=15149998080) (lo:=676575681) (mid:=676577616) (hi:=676582381) (u:=1935) (v:=4765) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149875200=676577186 :=
  positive_midpoint (a:=15149839488) (b:=15149875200) (c:=15149885392) (lo:=676575681) (mid:=676577186) (hi:=676577616) (u:=1505) (v:=430) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149977200=676581541 :=
  positive_midpoint (a:=15149885392) (b:=15149977200) (c:=15149998080) (lo:=676577616) (mid:=676581541) (hi:=676582381) (u:=3925) (v:=840) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150120960=676587602 :=
  positive_midpoint (a:=15149998080) (b:=15150120960) (c:=15150298537) (lo:=676582381) (mid:=676587602) (hi:=676595154) (u:=5221) (v:=7552) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150114914=676587327 :=
  positive_midpoint (a:=15149998080) (b:=15150114914) (c:=15150120960) (lo:=676582381) (mid:=676587327) (hi:=676587602) (u:=4946) (v:=275) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150243840=676592854 :=
  positive_midpoint (a:=15150120960) (b:=15150243840) (c:=15150298537) (lo:=676587602) (mid:=676592854) (hi:=676595154) (u:=5252) (v:=2300) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150981120=676624302 :=
  positive_midpoint (a:=15150298537) (b:=15150981120) (c:=15151595520) (lo:=676595154) (mid:=676624302) (hi:=676650426) (u:=29148) (v:=26124) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150612480=676608472 :=
  positive_midpoint (a:=15150298537) (b:=15150612480) (c:=15150981120) (lo:=676595154) (mid:=676608472) (hi:=676624302) (u:=13318) (v:=15830) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150436257=676601002 :=
  positive_midpoint (a:=15150298537) (b:=15150436257) (c:=15150612480) (lo:=676595154) (mid:=676601002) (hi:=676608472) (u:=5848) (v:=7470) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150366720=676598060 :=
  positive_midpoint (a:=15150298537) (b:=15150366720) (c:=15150436257) (lo:=676595154) (mid:=676598060) (hi:=676601002) (u:=2906) (v:=2942) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150489600=676603237 :=
  positive_midpoint (a:=15150436257) (b:=15150489600) (c:=15150612480) (lo:=676601002) (mid:=676603237) (hi:=676608472) (u:=2235) (v:=5235) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150849433=676618602 :=
  positive_midpoint (a:=15150612480) (b:=15150849433) (c:=15150981120) (lo:=676608472) (mid:=676618602) (hi:=676624302) (u:=10130) (v:=5700) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150735360=676613843 :=
  positive_midpoint (a:=15150612480) (b:=15150735360) (c:=15150849433) (lo:=676608472) (mid:=676613843) (hi:=676618602) (u:=5371) (v:=4759) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15150858240=676618977 :=
  positive_midpoint (a:=15150849433) (b:=15150858240) (c:=15150981120) (lo:=676618602) (mid:=676618977) (hi:=676624302) (u:=375) (v:=5325) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151349760=676639937 :=
  positive_midpoint (a:=15150981120) (b:=15151349760) (c:=15151595520) (lo:=676624302) (mid:=676639937) (hi:=676650426) (u:=15635) (v:=10489) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151216719=676634217 :=
  positive_midpoint (a:=15150981120) (b:=15151216719) (c:=15151349760) (lo:=676624302) (mid:=676634217) (hi:=676639937) (u:=9915) (v:=5720) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151104000=676629414 :=
  positive_midpoint (a:=15150981120) (b:=15151104000) (c:=15151216719) (lo:=676624302) (mid:=676629414) (hi:=676634217) (u:=5112) (v:=4803) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151226880=676634632 :=
  positive_midpoint (a:=15151216719) (b:=15151226880) (c:=15151349760) (lo:=676634217) (mid:=676634632) (hi:=676639937) (u:=415) (v:=5305) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151492195=676645980 :=
  positive_midpoint (a:=15151349760) (b:=15151492195) (c:=15151595520) (lo:=676639937) (mid:=676645980) (hi:=676650426) (u:=6043) (v:=4446) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151472640=676645181 :=
  positive_midpoint (a:=15151349760) (b:=15151472640) (c:=15151492195) (lo:=676639937) (mid:=676645181) (hi:=676645980) (u:=5244) (v:=799) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151538109=676647932 :=
  positive_midpoint (a:=15151492195) (b:=15151538109) (c:=15151595520) (lo:=676645980) (mid:=676647932) (hi:=676650426) (u:=1952) (v:=2494) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152947200=676708389 :=
  positive_midpoint (a:=15151595520) (b:=15152947200) (c:=15154431232) (lo:=676650426) (mid:=676708389) (hi:=676771721) (u:=57963) (v:=63332) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152364603=676683391 :=
  positive_midpoint (a:=15151595520) (b:=15152364603) (c:=15152947200) (lo:=676650426) (mid:=676683391) (hi:=676708389) (u:=32965) (v:=24998) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151964160=676666286 :=
  positive_midpoint (a:=15151595520) (b:=15151964160) (c:=15152364603) (lo:=676650426) (mid:=676666286) (hi:=676683391) (u:=15860) (v:=17105) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151841280=676660973 :=
  positive_midpoint (a:=15151595520) (b:=15151841280) (c:=15151964160) (lo:=676650426) (mid:=676660973) (hi:=676666286) (u:=10547) (v:=5313) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151718400=676655737 :=
  positive_midpoint (a:=15151595520) (b:=15151718400) (c:=15151841280) (lo:=676650426) (mid:=676655737) (hi:=676660973) (u:=5311) (v:=5236) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15151905428=676663745 :=
  positive_midpoint (a:=15151841280) (b:=15151905428) (c:=15151964160) (lo:=676660973) (mid:=676663745) (hi:=676666286) (u:=2772) (v:=2541) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152209920=676676717 :=
  positive_midpoint (a:=15151964160) (b:=15152209920) (c:=15152364603) (lo:=676666286) (mid:=676676717) (hi:=676683391) (u:=10431) (v:=6674) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152087040=676671482 :=
  positive_midpoint (a:=15151964160) (b:=15152087040) (c:=15152209920) (lo:=676666286) (mid:=676671482) (hi:=676676717) (u:=5196) (v:=5235) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152332800=676681982 :=
  positive_midpoint (a:=15152209920) (b:=15152332800) (c:=15152364603) (lo:=676676717) (mid:=676681982) (hi:=676683391) (u:=5265) (v:=1409) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152701440=676697849 :=
  positive_midpoint (a:=15152364603) (b:=15152701440) (c:=15152947200) (lo:=676683391) (mid:=676697849) (hi:=676708389) (u:=14458) (v:=10540) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152578560=676692600 :=
  positive_midpoint (a:=15152364603) (b:=15152578560) (c:=15152701440) (lo:=676683391) (mid:=676692600) (hi:=676697849) (u:=9209) (v:=5249) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152455680=676687331 :=
  positive_midpoint (a:=15152364603) (b:=15152455680) (c:=15152578560) (lo:=676683391) (mid:=676687331) (hi:=676692600) (u:=3940) (v:=5269) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152640121=676695217 :=
  positive_midpoint (a:=15152578560) (b:=15152640121) (c:=15152701440) (lo:=676692600) (mid:=676695217) (hi:=676697849) (u:=2617) (v:=2632) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152824320=676703150 :=
  positive_midpoint (a:=15152701440) (b:=15152824320) (c:=15152947200) (lo:=676697849) (mid:=676703150) (hi:=676708389) (u:=5301) (v:=5239) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152731962=676699152 :=
  positive_midpoint (a:=15152701440) (b:=15152731962) (c:=15152824320) (lo:=676697849) (mid:=676699152) (hi:=676703150) (u:=1303) (v:=3998) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15152869727=676705081 :=
  positive_midpoint (a:=15152824320) (b:=15152869727) (c:=15152947200) (lo:=676703150) (mid:=676705081) (hi:=676708389) (u:=1931) (v:=3308) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153807360=676745169 :=
  positive_midpoint (a:=15152947200) (b:=15153807360) (c:=15154431232) (lo:=676708389) (mid:=676745169) (hi:=676771721) (u:=36780) (v:=26552) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153420809=676728748 :=
  positive_midpoint (a:=15152947200) (b:=15153420809) (c:=15153807360) (lo:=676708389) (mid:=676728748) (hi:=676745169) (u:=20359) (v:=16421) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153192960=676718956 :=
  positive_midpoint (a:=15152947200) (b:=15153192960) (c:=15153420809) (lo:=676708389) (mid:=676718956) (hi:=676728748) (u:=10567) (v:=9792) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153070080=676713704 :=
  positive_midpoint (a:=15152947200) (b:=15153070080) (c:=15153192960) (lo:=676708389) (mid:=676713704) (hi:=676718956) (u:=5315) (v:=5252) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153315840=676724257 :=
  positive_midpoint (a:=15153192960) (b:=15153315840) (c:=15153420809) (lo:=676718956) (mid:=676724257) (hi:=676728748) (u:=5301) (v:=4491) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153561600=676734738 :=
  positive_midpoint (a:=15153420809) (b:=15153561600) (c:=15153807360) (lo:=676728748) (mid:=676734738) (hi:=676745169) (u:=5990) (v:=10431) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153438720=676729495 :=
  positive_midpoint (a:=15153420809) (b:=15153438720) (c:=15153561600) (lo:=676728748) (mid:=676729495) (hi:=676734738) (u:=747) (v:=5243) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153684480=676739935 :=
  positive_midpoint (a:=15153561600) (b:=15153684480) (c:=15153807360) (lo:=676734738) (mid:=676739935) (hi:=676745169) (u:=5197) (v:=5234) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15154176000=676760748 :=
  positive_midpoint (a:=15153807360) (b:=15154176000) (c:=15154431232) (lo:=676745169) (mid:=676760748) (hi:=676771721) (u:=15579) (v:=10973) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153930240=676750343 :=
  positive_midpoint (a:=15153807360) (b:=15153930240) (c:=15154176000) (lo:=676745169) (mid:=676750343) (hi:=676760748) (u:=5174) (v:=10405) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15153834148=676746316 :=
  positive_midpoint (a:=15153807360) (b:=15153834148) (c:=15153930240) (lo:=676745169) (mid:=676746316) (hi:=676750343) (u:=1147) (v:=4027) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15154053120=676755580 :=
  positive_midpoint (a:=15153930240) (b:=15154053120) (c:=15154176000) (lo:=676750343) (mid:=676755580) (hi:=676760748) (u:=5237) (v:=5168) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15154298880=676766034 :=
  positive_midpoint (a:=15154176000) (b:=15154298880) (c:=15154431232) (lo:=676760748) (mid:=676766034) (hi:=676771721) (u:=5286) (v:=5687) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15154247509=676763882 :=
  positive_midpoint (a:=15154176000) (b:=15154247509) (c:=15154298880) (lo:=676760748) (mid:=676763882) (hi:=676766034) (u:=3134) (v:=2152) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15154421760=676771285 :=
  positive_midpoint (a:=15154298880) (b:=15154421760) (c:=15154431232) (lo:=676766034) (mid:=676771285) (hi:=676771721) (u:=5251) (v:=436) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank660103FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15149150965:ℕ).primeCounting=676546355 := c257 h0 h1
theorem rank660097FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15149288665:ℕ).primeCounting=676552203 := c259 h0 h1
theorem rank660073FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15149839487:ℕ).primeCounting=676575681 := c264 h0 h1
theorem rank660071FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15149885391:ℕ).primeCounting=676577616 := c266 h0 h1
theorem rank660067FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15149977199:ℕ).primeCounting=676581541 := c267 h0 h1
theorem rank660061FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15150114913:ℕ).primeCounting=676587327 := c269 h0 h1
theorem rank660053FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15150298536:ℕ).primeCounting=676595154 := c272 h0 h1
theorem rank660047FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15150436256:ℕ).primeCounting=676601002 := c274 h0 h1
theorem rank660029FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15150849432:ℕ).primeCounting=676618602 := c278 h0 h1
theorem rank660013FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15151216718:ℕ).primeCounting=676634217 := c282 h0 h1
theorem rank660001FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15151492194:ℕ).primeCounting=676645980 := c286 h0 h1
theorem rank659999FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15151538108:ℕ).primeCounting=676647932 := c287 h0 h1
theorem rank659983FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15151905427:ℕ).primeCounting=676663745 := c291 h0 h1
theorem rank659963FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15152364602:ℕ).primeCounting=676683391 := c296 h0 h1
theorem rank659951FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15152640120:ℕ).primeCounting=676695217 := c299 h0 h1
theorem rank659947FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15152731961:ℕ).primeCounting=676699152 := c301 h0 h1
theorem rank659941FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15152869726:ℕ).primeCounting=676705081 := c303 h0 h1
theorem rank659917FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15153420808:ℕ).primeCounting=676728748 := c308 h0 h1
theorem rank659899FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15153834147:ℕ).primeCounting=676746316 := c313 h0 h1
theorem rank659881FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15154247508:ℕ).primeCounting=676763882 := c317 h0 h1
end ConfirmedCensus15127142400To15630458880
