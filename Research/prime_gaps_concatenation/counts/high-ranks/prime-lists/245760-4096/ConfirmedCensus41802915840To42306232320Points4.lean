module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Boundaries
import ConfirmedCensus41802915840To42306232320Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem c288 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836830720=1787126606 :=
  positive_midpoint (a:=41833021440) (b:=41836830720) (c:=41840517120) (lo:=1786971329) (mid:=1787126606) (hi:=1787277109) (u:=155277) (v:=150503) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834987520=1787051586 :=
  positive_midpoint (a:=41833021440) (b:=41834987520) (c:=41836830720) (lo:=1786971329) (mid:=1787051586) (hi:=1787126606) (u:=80257) (v:=75020) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834004480=1787011542 :=
  positive_midpoint (a:=41833021440) (b:=41834004480) (c:=41834987520) (lo:=1786971329) (mid:=1787011542) (hi:=1787051586) (u:=40213) (v:=40044) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833512960=1786991471 :=
  positive_midpoint (a:=41833021440) (b:=41833512960) (c:=41834004480) (lo:=1786971329) (mid:=1786991471) (hi:=1787011542) (u:=20142) (v:=20071) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833267200=1786981425 :=
  positive_midpoint (a:=41833021440) (b:=41833267200) (c:=41833512960) (lo:=1786971329) (mid:=1786981425) (hi:=1786991471) (u:=10096) (v:=10046) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833144320=1786976341 :=
  positive_midpoint (a:=41833021440) (b:=41833144320) (c:=41833267200) (lo:=1786971329) (mid:=1786976341) (hi:=1786981425) (u:=5012) (v:=5084) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833390080=1786986477 :=
  positive_midpoint (a:=41833267200) (b:=41833390080) (c:=41833512960) (lo:=1786981425) (mid:=1786986477) (hi:=1786991471) (u:=5052) (v:=4994) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833758720=1787001609 :=
  positive_midpoint (a:=41833512960) (b:=41833758720) (c:=41834004480) (lo:=1786991471) (mid:=1787001609) (hi:=1787011542) (u:=10138) (v:=9933) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833635840=1786996594 :=
  positive_midpoint (a:=41833512960) (b:=41833635840) (c:=41833758720) (lo:=1786991471) (mid:=1786996594) (hi:=1787001609) (u:=5123) (v:=5015) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833881600=1787006547 :=
  positive_midpoint (a:=41833758720) (b:=41833881600) (c:=41834004480) (lo:=1787001609) (mid:=1787006547) (hi:=1787011542) (u:=4938) (v:=4995) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834496000=1787031614 :=
  positive_midpoint (a:=41834004480) (b:=41834496000) (c:=41834987520) (lo:=1787011542) (mid:=1787031614) (hi:=1787051586) (u:=20072) (v:=19972) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834250240=1787021560 :=
  positive_midpoint (a:=41834004480) (b:=41834250240) (c:=41834496000) (lo:=1787011542) (mid:=1787021560) (hi:=1787031614) (u:=10018) (v:=10054) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834127360=1787016530 :=
  positive_midpoint (a:=41834004480) (b:=41834127360) (c:=41834250240) (lo:=1787011542) (mid:=1787016530) (hi:=1787021560) (u:=4988) (v:=5030) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834373120=1787026564 :=
  positive_midpoint (a:=41834250240) (b:=41834373120) (c:=41834496000) (lo:=1787021560) (mid:=1787026564) (hi:=1787031614) (u:=5004) (v:=5050) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834741760=1787041596 :=
  positive_midpoint (a:=41834496000) (b:=41834741760) (c:=41834987520) (lo:=1787031614) (mid:=1787041596) (hi:=1787051586) (u:=9982) (v:=9990) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834618880=1787036574 :=
  positive_midpoint (a:=41834496000) (b:=41834618880) (c:=41834741760) (lo:=1787031614) (mid:=1787036574) (hi:=1787041596) (u:=4960) (v:=5022) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41834864640=1787046635 :=
  positive_midpoint (a:=41834741760) (b:=41834864640) (c:=41834987520) (lo:=1787041596) (mid:=1787046635) (hi:=1787051586) (u:=5039) (v:=4951) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835970560=1787091589 :=
  positive_midpoint (a:=41834987520) (b:=41835970560) (c:=41836830720) (lo:=1787051586) (mid:=1787091589) (hi:=1787126606) (u:=40003) (v:=35017) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835479040=1787071686 :=
  positive_midpoint (a:=41834987520) (b:=41835479040) (c:=41835970560) (lo:=1787051586) (mid:=1787071686) (hi:=1787091589) (u:=20100) (v:=19903) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835233280=1787061671 :=
  positive_midpoint (a:=41834987520) (b:=41835233280) (c:=41835479040) (lo:=1787051586) (mid:=1787061671) (hi:=1787071686) (u:=10085) (v:=10015) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835110400=1787056624 :=
  positive_midpoint (a:=41834987520) (b:=41835110400) (c:=41835233280) (lo:=1787051586) (mid:=1787056624) (hi:=1787061671) (u:=5038) (v:=5047) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835356160=1787066696 :=
  positive_midpoint (a:=41835233280) (b:=41835356160) (c:=41835479040) (lo:=1787061671) (mid:=1787066696) (hi:=1787071686) (u:=5025) (v:=4990) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835724800=1787081637 :=
  positive_midpoint (a:=41835479040) (b:=41835724800) (c:=41835970560) (lo:=1787071686) (mid:=1787081637) (hi:=1787091589) (u:=9951) (v:=9952) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835601920=1787076632 :=
  positive_midpoint (a:=41835479040) (b:=41835601920) (c:=41835724800) (lo:=1787071686) (mid:=1787076632) (hi:=1787081637) (u:=4946) (v:=5005) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41835847680=1787086605 :=
  positive_midpoint (a:=41835724800) (b:=41835847680) (c:=41835970560) (lo:=1787081637) (mid:=1787086605) (hi:=1787091589) (u:=4968) (v:=4984) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836339200=1787106627 :=
  positive_midpoint (a:=41835970560) (b:=41836339200) (c:=41836830720) (lo:=1787091589) (mid:=1787106627) (hi:=1787126606) (u:=15038) (v:=19979) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836216320=1787101602 :=
  positive_midpoint (a:=41835970560) (b:=41836216320) (c:=41836339200) (lo:=1787091589) (mid:=1787101602) (hi:=1787106627) (u:=10013) (v:=5025) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836093440=1787096583 :=
  positive_midpoint (a:=41835970560) (b:=41836093440) (c:=41836216320) (lo:=1787091589) (mid:=1787096583) (hi:=1787101602) (u:=4994) (v:=5019) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836277911=1787104151 :=
  positive_midpoint (a:=41836216320) (b:=41836277911) (c:=41836339200) (lo:=1787101602) (mid:=1787104151) (hi:=1787106627) (u:=2549) (v:=2476) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836584960=1787116678 :=
  positive_midpoint (a:=41836339200) (b:=41836584960) (c:=41836830720) (lo:=1787106627) (mid:=1787116678) (hi:=1787126606) (u:=10051) (v:=9928) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836462080=1787111607 :=
  positive_midpoint (a:=41836339200) (b:=41836462080) (c:=41836584960) (lo:=1787106627) (mid:=1787111607) (hi:=1787116678) (u:=4980) (v:=5071) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836707840=1787121654 :=
  positive_midpoint (a:=41836584960) (b:=41836707840) (c:=41836830720) (lo:=1787116678) (mid:=1787121654) (hi:=1787126606) (u:=4976) (v:=4952) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838551040=1787196760 :=
  positive_midpoint (a:=41836830720) (b:=41838551040) (c:=41840517120) (lo:=1787126606) (mid:=1787196760) (hi:=1787277109) (u:=70154) (v:=80349) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837690880=1787161814 :=
  positive_midpoint (a:=41836830720) (b:=41837690880) (c:=41838551040) (lo:=1787126606) (mid:=1787161814) (hi:=1787196760) (u:=35208) (v:=34946) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837199360=1787141780 :=
  positive_midpoint (a:=41836830720) (b:=41837199360) (c:=41837690880) (lo:=1787126606) (mid:=1787141780) (hi:=1787161814) (u:=15174) (v:=20034) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836978032=1787132616 :=
  positive_midpoint (a:=41836830720) (b:=41836978032) (c:=41837199360) (lo:=1787126606) (mid:=1787132616) (hi:=1787141780) (u:=6010) (v:=9164) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41836953600=1787131652 :=
  positive_midpoint (a:=41836830720) (b:=41836953600) (c:=41836978032) (lo:=1787126606) (mid:=1787131652) (hi:=1787132616) (u:=5046) (v:=964) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837076480=1787136652 :=
  positive_midpoint (a:=41836978032) (b:=41837076480) (c:=41837199360) (lo:=1787132616) (mid:=1787136652) (hi:=1787141780) (u:=4036) (v:=5128) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837445120=1787151795 :=
  positive_midpoint (a:=41837199360) (b:=41837445120) (c:=41837690880) (lo:=1787141780) (mid:=1787151795) (hi:=1787161814) (u:=10015) (v:=10019) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837322240=1787146818 :=
  positive_midpoint (a:=41837199360) (b:=41837322240) (c:=41837445120) (lo:=1787141780) (mid:=1787146818) (hi:=1787151795) (u:=5038) (v:=4977) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837568000=1787156806 :=
  positive_midpoint (a:=41837445120) (b:=41837568000) (c:=41837690880) (lo:=1787151795) (mid:=1787156806) (hi:=1787161814) (u:=5011) (v:=5008) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838059520=1787176823 :=
  positive_midpoint (a:=41837690880) (b:=41838059520) (c:=41838551040) (lo:=1787161814) (mid:=1787176823) (hi:=1787196760) (u:=15009) (v:=19937) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837936640=1787171746 :=
  positive_midpoint (a:=41837690880) (b:=41837936640) (c:=41838059520) (lo:=1787161814) (mid:=1787171746) (hi:=1787176823) (u:=9932) (v:=5077) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41837813760=1787166784 :=
  positive_midpoint (a:=41837690880) (b:=41837813760) (c:=41837936640) (lo:=1787161814) (mid:=1787166784) (hi:=1787171746) (u:=4970) (v:=4962) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838028258=1787175518 :=
  positive_midpoint (a:=41837936640) (b:=41838028258) (c:=41838059520) (lo:=1787171746) (mid:=1787175518) (hi:=1787176823) (u:=3772) (v:=1305) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838305280=1787186778 :=
  positive_midpoint (a:=41838059520) (b:=41838305280) (c:=41838551040) (lo:=1787176823) (mid:=1787186778) (hi:=1787196760) (u:=9955) (v:=9982) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838182400=1787181834 :=
  positive_midpoint (a:=41838059520) (b:=41838182400) (c:=41838305280) (lo:=1787176823) (mid:=1787181834) (hi:=1787186778) (u:=5011) (v:=4944) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838428160=1787191735 :=
  positive_midpoint (a:=41838305280) (b:=41838428160) (c:=41838551040) (lo:=1787186778) (mid:=1787191735) (hi:=1787196760) (u:=4957) (v:=5025) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839534080=1787237025 :=
  positive_midpoint (a:=41838551040) (b:=41839534080) (c:=41840517120) (lo:=1787196760) (mid:=1787237025) (hi:=1787277109) (u:=40265) (v:=40084) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839042560=1787216892 :=
  positive_midpoint (a:=41838551040) (b:=41839042560) (c:=41839534080) (lo:=1787196760) (mid:=1787216892) (hi:=1787237025) (u:=20132) (v:=20133) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838796800=1787206812 :=
  positive_midpoint (a:=41838551040) (b:=41838796800) (c:=41839042560) (lo:=1787196760) (mid:=1787206812) (hi:=1787216892) (u:=10052) (v:=10080) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838673920=1787201814 :=
  positive_midpoint (a:=41838551040) (b:=41838673920) (c:=41838796800) (lo:=1787196760) (mid:=1787201814) (hi:=1787206812) (u:=5054) (v:=4998) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41838919680=1787211823 :=
  positive_midpoint (a:=41838796800) (b:=41838919680) (c:=41839042560) (lo:=1787206812) (mid:=1787211823) (hi:=1787216892) (u:=5011) (v:=5069) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839288320=1787226884 :=
  positive_midpoint (a:=41839042560) (b:=41839288320) (c:=41839534080) (lo:=1787216892) (mid:=1787226884) (hi:=1787237025) (u:=9992) (v:=10141) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839165440=1787221907 :=
  positive_midpoint (a:=41839042560) (b:=41839165440) (c:=41839288320) (lo:=1787216892) (mid:=1787221907) (hi:=1787226884) (u:=5015) (v:=4977) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839411200=1787232004 :=
  positive_midpoint (a:=41839288320) (b:=41839411200) (c:=41839534080) (lo:=1787226884) (mid:=1787232004) (hi:=1787237025) (u:=5120) (v:=5021) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41840025600=1787256982 :=
  positive_midpoint (a:=41839534080) (b:=41840025600) (c:=41840517120) (lo:=1787237025) (mid:=1787256982) (hi:=1787277109) (u:=19957) (v:=20127) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839779840=1787246933 :=
  positive_midpoint (a:=41839534080) (b:=41839779840) (c:=41840025600) (lo:=1787237025) (mid:=1787246933) (hi:=1787256982) (u:=9908) (v:=10049) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839656960=1787241965 :=
  positive_midpoint (a:=41839534080) (b:=41839656960) (c:=41839779840) (lo:=1787237025) (mid:=1787241965) (hi:=1787246933) (u:=4940) (v:=4968) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41839902720=1787251960 :=
  positive_midpoint (a:=41839779840) (b:=41839902720) (c:=41840025600) (lo:=1787246933) (mid:=1787251960) (hi:=1787256982) (u:=5027) (v:=5022) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41840271360=1787266965 :=
  positive_midpoint (a:=41840025600) (b:=41840271360) (c:=41840517120) (lo:=1787256982) (mid:=1787266965) (hi:=1787277109) (u:=9983) (v:=10144) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41840148480=1787261989 :=
  positive_midpoint (a:=41840025600) (b:=41840148480) (c:=41840271360) (lo:=1787256982) (mid:=1787261989) (hi:=1787266965) (u:=5007) (v:=4976) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41840394240=1787272080 :=
  positive_midpoint (a:=41840271360) (b:=41840394240) (c:=41840517120) (lo:=1787266965) (mid:=1787272080) (hi:=1787277109) (u:=5115) (v:=5029) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank239027FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41836277910:ℕ).primeCounting=1787104151 := c283 h0 h1
theorem rank239023FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41836978031:ℕ).primeCounting=1787132616 := c290 h0 h1
theorem rank239017FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41838028257:ℕ).primeCounting=1787175518 := c299 h0 h1
end ConfirmedCensus41802915840To42306232320
