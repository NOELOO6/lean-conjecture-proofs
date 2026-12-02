module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c288 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230824960=1143341132 :=
  positive_midpoint (a:=26227261440) (b:=26230824960) (c:=26234265600) (lo:=1143192446) (mid:=1143341132) (hi:=1143484617) (u:=148686) (v:=143485) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229227520=1143274631 :=
  positive_midpoint (a:=26227261440) (b:=26229227520) (c:=26230824960) (lo:=1143192446) (mid:=1143274631) (hi:=1143341132) (u:=82185) (v:=66501) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228244480=1143233720 :=
  positive_midpoint (a:=26227261440) (b:=26228244480) (c:=26229227520) (lo:=1143192446) (mid:=1143233720) (hi:=1143274631) (u:=41274) (v:=40911) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227752960=1143213139 :=
  positive_midpoint (a:=26227261440) (b:=26227752960) (c:=26228244480) (lo:=1143192446) (mid:=1143213139) (hi:=1143233720) (u:=20693) (v:=20581) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227507200=1143202790 :=
  positive_midpoint (a:=26227261440) (b:=26227507200) (c:=26227752960) (lo:=1143192446) (mid:=1143202790) (hi:=1143213139) (u:=10344) (v:=10349) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227384320=1143197614 :=
  positive_midpoint (a:=26227261440) (b:=26227384320) (c:=26227507200) (lo:=1143192446) (mid:=1143197614) (hi:=1143202790) (u:=5168) (v:=5176) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227630080=1143208017 :=
  positive_midpoint (a:=26227507200) (b:=26227630080) (c:=26227752960) (lo:=1143202790) (mid:=1143208017) (hi:=1143213139) (u:=5227) (v:=5122) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227998720=1143223496 :=
  positive_midpoint (a:=26227752960) (b:=26227998720) (c:=26228244480) (lo:=1143213139) (mid:=1143223496) (hi:=1143233720) (u:=10357) (v:=10224) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227875840=1143218373 :=
  positive_midpoint (a:=26227752960) (b:=26227875840) (c:=26227998720) (lo:=1143213139) (mid:=1143218373) (hi:=1143223496) (u:=5234) (v:=5123) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228121600=1143228659 :=
  positive_midpoint (a:=26227998720) (b:=26228121600) (c:=26228244480) (lo:=1143223496) (mid:=1143228659) (hi:=1143233720) (u:=5163) (v:=5061) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228736000=1143254240 :=
  positive_midpoint (a:=26228244480) (b:=26228736000) (c:=26229227520) (lo:=1143233720) (mid:=1143254240) (hi:=1143274631) (u:=20520) (v:=20391) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228490240=1143244009 :=
  positive_midpoint (a:=26228244480) (b:=26228490240) (c:=26228736000) (lo:=1143233720) (mid:=1143244009) (hi:=1143254240) (u:=10289) (v:=10231) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228367360=1143238859 :=
  positive_midpoint (a:=26228244480) (b:=26228367360) (c:=26228490240) (lo:=1143233720) (mid:=1143238859) (hi:=1143244009) (u:=5139) (v:=5150) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228613120=1143249132 :=
  positive_midpoint (a:=26228490240) (b:=26228613120) (c:=26228736000) (lo:=1143244009) (mid:=1143249132) (hi:=1143254240) (u:=5123) (v:=5108) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228981760=1143264402 :=
  positive_midpoint (a:=26228736000) (b:=26228981760) (c:=26229227520) (lo:=1143254240) (mid:=1143264402) (hi:=1143274631) (u:=10162) (v:=10229) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26228858880=1143259303 :=
  positive_midpoint (a:=26228736000) (b:=26228858880) (c:=26228981760) (lo:=1143254240) (mid:=1143259303) (hi:=1143264402) (u:=5063) (v:=5099) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229104640=1143269500 :=
  positive_midpoint (a:=26228981760) (b:=26229104640) (c:=26229227520) (lo:=1143264402) (mid:=1143269500) (hi:=1143274631) (u:=5098) (v:=5131) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230087680=1143310366 :=
  positive_midpoint (a:=26229227520) (b:=26230087680) (c:=26230824960) (lo:=1143274631) (mid:=1143310366) (hi:=1143341132) (u:=35735) (v:=30766) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229596160=1143289956 :=
  positive_midpoint (a:=26229227520) (b:=26229596160) (c:=26230087680) (lo:=1143274631) (mid:=1143289956) (hi:=1143310366) (u:=15325) (v:=20410) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229350400=1143279712 :=
  positive_midpoint (a:=26229227520) (b:=26229350400) (c:=26229596160) (lo:=1143274631) (mid:=1143279712) (hi:=1143289956) (u:=5081) (v:=10244) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229301803=1143277694 :=
  positive_midpoint (a:=26229227520) (b:=26229301803) (c:=26229350400) (lo:=1143274631) (mid:=1143277694) (hi:=1143279712) (u:=3063) (v:=2018) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229473280=1143284880 :=
  positive_midpoint (a:=26229350400) (b:=26229473280) (c:=26229596160) (lo:=1143279712) (mid:=1143284880) (hi:=1143289956) (u:=5168) (v:=5076) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229841920=1143300103 :=
  positive_midpoint (a:=26229596160) (b:=26229841920) (c:=26230087680) (lo:=1143289956) (mid:=1143300103) (hi:=1143310366) (u:=10147) (v:=10263) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229719040=1143295008 :=
  positive_midpoint (a:=26229596160) (b:=26229719040) (c:=26229841920) (lo:=1143289956) (mid:=1143295008) (hi:=1143300103) (u:=5052) (v:=5095) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26229964800=1143305252 :=
  positive_midpoint (a:=26229841920) (b:=26229964800) (c:=26230087680) (lo:=1143300103) (mid:=1143305252) (hi:=1143310366) (u:=5149) (v:=5114) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230456320=1143325695 :=
  positive_midpoint (a:=26230087680) (b:=26230456320) (c:=26230824960) (lo:=1143310366) (mid:=1143325695) (hi:=1143341132) (u:=15329) (v:=15437) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230265005=1143317684 :=
  positive_midpoint (a:=26230087680) (b:=26230265005) (c:=26230456320) (lo:=1143310366) (mid:=1143317684) (hi:=1143325695) (u:=7318) (v:=8011) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230210560=1143315429 :=
  positive_midpoint (a:=26230087680) (b:=26230210560) (c:=26230265005) (lo:=1143310366) (mid:=1143315429) (hi:=1143317684) (u:=5063) (v:=2255) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230333440=1143320553 :=
  positive_midpoint (a:=26230265005) (b:=26230333440) (c:=26230456320) (lo:=1143317684) (mid:=1143320553) (hi:=1143325695) (u:=2869) (v:=5142) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230677827=1143334905 :=
  positive_midpoint (a:=26230456320) (b:=26230677827) (c:=26230824960) (lo:=1143325695) (mid:=1143334905) (hi:=1143341132) (u:=9210) (v:=6227) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230579200=1143330825 :=
  positive_midpoint (a:=26230456320) (b:=26230579200) (c:=26230677827) (lo:=1143325695) (mid:=1143330825) (hi:=1143334905) (u:=5130) (v:=4080) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230702080=1143335907 :=
  positive_midpoint (a:=26230677827) (b:=26230702080) (c:=26230824960) (lo:=1143334905) (mid:=1143335907) (hi:=1143341132) (u:=1002) (v:=5225) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232422400=1143407516 :=
  positive_midpoint (a:=26230824960) (b:=26232422400) (c:=26234265600) (lo:=1143341132) (mid:=1143407516) (hi:=1143484617) (u:=66384) (v:=77101) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231562240=1143371850 :=
  positive_midpoint (a:=26230824960) (b:=26231562240) (c:=26232422400) (lo:=1143341132) (mid:=1143371850) (hi:=1143407516) (u:=30718) (v:=35666) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231316480=1143361683 :=
  positive_midpoint (a:=26230824960) (b:=26231316480) (c:=26231562240) (lo:=1143341132) (mid:=1143361683) (hi:=1143371850) (u:=20551) (v:=10167) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231070720=1143351436 :=
  positive_midpoint (a:=26230824960) (b:=26231070720) (c:=26231316480) (lo:=1143341132) (mid:=1143351436) (hi:=1143361683) (u:=10304) (v:=10247) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26230947840=1143346276 :=
  positive_midpoint (a:=26230824960) (b:=26230947840) (c:=26231070720) (lo:=1143341132) (mid:=1143346276) (hi:=1143351436) (u:=5144) (v:=5160) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231193600=1143356543 :=
  positive_midpoint (a:=26231070720) (b:=26231193600) (c:=26231316480) (lo:=1143351436) (mid:=1143356543) (hi:=1143361683) (u:=5107) (v:=5140) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231439360=1143366764 :=
  positive_midpoint (a:=26231316480) (b:=26231439360) (c:=26231562240) (lo:=1143361683) (mid:=1143366764) (hi:=1143371850) (u:=5081) (v:=5086) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231365894=1143363730 :=
  positive_midpoint (a:=26231316480) (b:=26231365894) (c:=26231439360) (lo:=1143361683) (mid:=1143363730) (hi:=1143366764) (u:=2047) (v:=3034) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231503512=1143369453 :=
  positive_midpoint (a:=26231439360) (b:=26231503512) (c:=26231562240) (lo:=1143366764) (mid:=1143369453) (hi:=1143371850) (u:=2689) (v:=2397) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232053760=1143392247 :=
  positive_midpoint (a:=26231562240) (b:=26232053760) (c:=26232422400) (lo:=1143371850) (mid:=1143392247) (hi:=1143407516) (u:=20397) (v:=15269) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231808000=1143382077 :=
  positive_midpoint (a:=26231562240) (b:=26231808000) (c:=26232053760) (lo:=1143371850) (mid:=1143382077) (hi:=1143392247) (u:=10227) (v:=10170) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231685120=1143376940 :=
  positive_midpoint (a:=26231562240) (b:=26231685120) (c:=26231808000) (lo:=1143371850) (mid:=1143376940) (hi:=1143382077) (u:=5090) (v:=5137) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26231930880=1143387144 :=
  positive_midpoint (a:=26231808000) (b:=26231930880) (c:=26232053760) (lo:=1143382077) (mid:=1143387144) (hi:=1143392247) (u:=5067) (v:=5103) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232299520=1143402397 :=
  positive_midpoint (a:=26232053760) (b:=26232299520) (c:=26232422400) (lo:=1143392247) (mid:=1143402397) (hi:=1143407516) (u:=10150) (v:=5119) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232176640=1143397336 :=
  positive_midpoint (a:=26232053760) (b:=26232176640) (c:=26232299520) (lo:=1143392247) (mid:=1143397336) (hi:=1143402397) (u:=5089) (v:=5061) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232329248=1143403624 :=
  positive_midpoint (a:=26232299520) (b:=26232329248) (c:=26232422400) (lo:=1143402397) (mid:=1143403624) (hi:=1143407516) (u:=1227) (v:=3892) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233405440=1143448746 :=
  positive_midpoint (a:=26232422400) (b:=26233405440) (c:=26234265600) (lo:=1143407516) (mid:=1143448746) (hi:=1143484617) (u:=41230) (v:=35871) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232913920=1143428149 :=
  positive_midpoint (a:=26232422400) (b:=26232913920) (c:=26233405440) (lo:=1143407516) (mid:=1143428149) (hi:=1143448746) (u:=20633) (v:=20597) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232668160=1143417769 :=
  positive_midpoint (a:=26232422400) (b:=26232668160) (c:=26232913920) (lo:=1143407516) (mid:=1143417769) (hi:=1143428149) (u:=10253) (v:=10380) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232545280=1143412628 :=
  positive_midpoint (a:=26232422400) (b:=26232545280) (c:=26232668160) (lo:=1143407516) (mid:=1143412628) (hi:=1143417769) (u:=5112) (v:=5141) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26232791040=1143422933 :=
  positive_midpoint (a:=26232668160) (b:=26232791040) (c:=26232913920) (lo:=1143417769) (mid:=1143422933) (hi:=1143428149) (u:=5164) (v:=5216) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233159680=1143438473 :=
  positive_midpoint (a:=26232913920) (b:=26233159680) (c:=26233405440) (lo:=1143428149) (mid:=1143438473) (hi:=1143448746) (u:=10324) (v:=10273) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233036800=1143433281 :=
  positive_midpoint (a:=26232913920) (b:=26233036800) (c:=26233159680) (lo:=1143428149) (mid:=1143433281) (hi:=1143438473) (u:=5132) (v:=5192) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233282560=1143443633 :=
  positive_midpoint (a:=26233159680) (b:=26233282560) (c:=26233405440) (lo:=1143438473) (mid:=1143443633) (hi:=1143448746) (u:=5160) (v:=5113) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233896960=1143469211 :=
  positive_midpoint (a:=26233405440) (b:=26233896960) (c:=26234265600) (lo:=1143448746) (mid:=1143469211) (hi:=1143484617) (u:=20465) (v:=15406) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233651200=1143458990 :=
  positive_midpoint (a:=26233405440) (b:=26233651200) (c:=26233896960) (lo:=1143448746) (mid:=1143458990) (hi:=1143469211) (u:=10244) (v:=10221) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233528320=1143453811 :=
  positive_midpoint (a:=26233405440) (b:=26233528320) (c:=26233651200) (lo:=1143448746) (mid:=1143453811) (hi:=1143458990) (u:=5065) (v:=5179) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26233774080=1143464060 :=
  positive_midpoint (a:=26233651200) (b:=26233774080) (c:=26233896960) (lo:=1143458990) (mid:=1143464060) (hi:=1143469211) (u:=5070) (v:=5151) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26234142720=1143479437 :=
  positive_midpoint (a:=26233896960) (b:=26234142720) (c:=26234265600) (lo:=1143469211) (mid:=1143479437) (hi:=1143484617) (u:=10226) (v:=5180) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26234019840=1143474321 :=
  positive_midpoint (a:=26233896960) (b:=26234019840) (c:=26234142720) (lo:=1143469211) (mid:=1143474321) (hi:=1143479437) (u:=5110) (v:=5116) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26234256168=1143484219 :=
  positive_midpoint (a:=26234142720) (b:=26234256168) (c:=26234265600) (lo:=1143479437) (mid:=1143484219) (hi:=1143484617) (u:=4782) (v:=398) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank381253FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26229301802:ℕ).primeCounting=1143277694 := c273 h0 h1
theorem rank381239FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26230265004:ℕ).primeCounting=1143317684 := c282 h0 h1
theorem rank381233FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26230677826:ℕ).primeCounting=1143334905 := c286 h0 h1
theorem rank381223FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26231365893:ℕ).primeCounting=1143363730 := c293 h0 h1
theorem rank381221FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26231503511:ℕ).primeCounting=1143369453 := c295 h0 h1
theorem rank381209FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26232329247:ℕ).primeCounting=1143403624 := c303 h0 h1
theorem rank381181FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26234256167:ℕ).primeCounting=1143484219 := c319 h0 h1
end ConfirmedCensus26200104960To26703421440
