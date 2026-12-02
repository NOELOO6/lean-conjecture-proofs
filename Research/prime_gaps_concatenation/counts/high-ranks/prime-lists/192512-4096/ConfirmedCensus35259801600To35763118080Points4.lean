module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c288 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292733440=1518644052 :=
  positive_midpoint (a:=35288924160) (b:=35292733440) (c:=35296665600) (lo:=1518487176) (mid:=1518644052) (hi:=1518805718) (u:=156876) (v:=161666) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290767360=1518562981 :=
  positive_midpoint (a:=35288924160) (b:=35290767360) (c:=35292733440) (lo:=1518487176) (mid:=1518562981) (hi:=1518644052) (u:=75805) (v:=81071) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289784320=1518522491 :=
  positive_midpoint (a:=35288924160) (b:=35289784320) (c:=35290767360) (lo:=1518487176) (mid:=1518522491) (hi:=1518562981) (u:=35315) (v:=40490) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289415680=1518507355 :=
  positive_midpoint (a:=35288924160) (b:=35289415680) (c:=35289784320) (lo:=1518487176) (mid:=1518507355) (hi:=1518522491) (u:=20179) (v:=15136) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289169920=1518497322 :=
  positive_midpoint (a:=35288924160) (b:=35289169920) (c:=35289415680) (lo:=1518487176) (mid:=1518497322) (hi:=1518507355) (u:=10146) (v:=10033) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289047040=1518492196 :=
  positive_midpoint (a:=35288924160) (b:=35289047040) (c:=35289169920) (lo:=1518487176) (mid:=1518492196) (hi:=1518497322) (u:=5020) (v:=5126) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289292800=1518502337 :=
  positive_midpoint (a:=35289169920) (b:=35289292800) (c:=35289415680) (lo:=1518497322) (mid:=1518502337) (hi:=1518507355) (u:=5015) (v:=5018) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289661440=1518517473 :=
  positive_midpoint (a:=35289415680) (b:=35289661440) (c:=35289784320) (lo:=1518507355) (mid:=1518517473) (hi:=1518522491) (u:=10118) (v:=5018) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289538560=1518512416 :=
  positive_midpoint (a:=35289415680) (b:=35289538560) (c:=35289661440) (lo:=1518507355) (mid:=1518512416) (hi:=1518517473) (u:=5061) (v:=5057) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289675300=1518518026 :=
  positive_midpoint (a:=35289661440) (b:=35289675300) (c:=35289784320) (lo:=1518517473) (mid:=1518518026) (hi:=1518522491) (u:=553) (v:=4465) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290275840=1518542741 :=
  positive_midpoint (a:=35289784320) (b:=35290275840) (c:=35290767360) (lo:=1518522491) (mid:=1518542741) (hi:=1518562981) (u:=20250) (v:=20240) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290030080=1518532629 :=
  positive_midpoint (a:=35289784320) (b:=35290030080) (c:=35290275840) (lo:=1518522491) (mid:=1518532629) (hi:=1518542741) (u:=10138) (v:=10112) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35289907200=1518527616 :=
  positive_midpoint (a:=35289784320) (b:=35289907200) (c:=35290030080) (lo:=1518522491) (mid:=1518527616) (hi:=1518532629) (u:=5125) (v:=5013) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290152960=1518537676 :=
  positive_midpoint (a:=35290030080) (b:=35290152960) (c:=35290275840) (lo:=1518532629) (mid:=1518537676) (hi:=1518542741) (u:=5047) (v:=5065) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290521600=1518552954 :=
  positive_midpoint (a:=35290275840) (b:=35290521600) (c:=35290767360) (lo:=1518542741) (mid:=1518552954) (hi:=1518562981) (u:=10213) (v:=10027) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290398720=1518547822 :=
  positive_midpoint (a:=35290275840) (b:=35290398720) (c:=35290521600) (lo:=1518542741) (mid:=1518547822) (hi:=1518552954) (u:=5081) (v:=5132) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290644480=1518557975 :=
  positive_midpoint (a:=35290521600) (b:=35290644480) (c:=35290767360) (lo:=1518552954) (mid:=1518557975) (hi:=1518562981) (u:=5021) (v:=5006) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291750400=1518603194 :=
  positive_midpoint (a:=35290767360) (b:=35291750400) (c:=35292733440) (lo:=1518562981) (mid:=1518603194) (hi:=1518644052) (u:=40213) (v:=40858) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291258880=1518583116 :=
  positive_midpoint (a:=35290767360) (b:=35291258880) (c:=35291750400) (lo:=1518562981) (mid:=1518583116) (hi:=1518603194) (u:=20135) (v:=20078) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291013120=1518573067 :=
  positive_midpoint (a:=35290767360) (b:=35291013120) (c:=35291258880) (lo:=1518562981) (mid:=1518573067) (hi:=1518583116) (u:=10086) (v:=10049) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35290890240=1518568006 :=
  positive_midpoint (a:=35290767360) (b:=35290890240) (c:=35291013120) (lo:=1518562981) (mid:=1518568006) (hi:=1518573067) (u:=5025) (v:=5061) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291136000=1518578129 :=
  positive_midpoint (a:=35291013120) (b:=35291136000) (c:=35291258880) (lo:=1518573067) (mid:=1518578129) (hi:=1518583116) (u:=5062) (v:=4987) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291504640=1518593167 :=
  positive_midpoint (a:=35291258880) (b:=35291504640) (c:=35291750400) (lo:=1518583116) (mid:=1518593167) (hi:=1518603194) (u:=10051) (v:=10027) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291381760=1518588147 :=
  positive_midpoint (a:=35291258880) (b:=35291381760) (c:=35291504640) (lo:=1518583116) (mid:=1518588147) (hi:=1518593167) (u:=5031) (v:=5020) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291627520=1518598183 :=
  positive_midpoint (a:=35291504640) (b:=35291627520) (c:=35291750400) (lo:=1518593167) (mid:=1518598183) (hi:=1518603194) (u:=5016) (v:=5011) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292241920=1518623535 :=
  positive_midpoint (a:=35291750400) (b:=35292241920) (c:=35292733440) (lo:=1518603194) (mid:=1518623535) (hi:=1518644052) (u:=20341) (v:=20517) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291996160=1518613411 :=
  positive_midpoint (a:=35291750400) (b:=35291996160) (c:=35292241920) (lo:=1518603194) (mid:=1518613411) (hi:=1518623535) (u:=10217) (v:=10124) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35291873280=1518608276 :=
  positive_midpoint (a:=35291750400) (b:=35291873280) (c:=35291996160) (lo:=1518603194) (mid:=1518608276) (hi:=1518613411) (u:=5082) (v:=5135) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292119040=1518618447 :=
  positive_midpoint (a:=35291996160) (b:=35292119040) (c:=35292241920) (lo:=1518613411) (mid:=1518618447) (hi:=1518623535) (u:=5036) (v:=5088) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292487680=1518633830 :=
  positive_midpoint (a:=35292241920) (b:=35292487680) (c:=35292733440) (lo:=1518623535) (mid:=1518633830) (hi:=1518644052) (u:=10295) (v:=10222) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292364800=1518628683 :=
  positive_midpoint (a:=35292241920) (b:=35292364800) (c:=35292487680) (lo:=1518623535) (mid:=1518628683) (hi:=1518633830) (u:=5148) (v:=5147) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292610560=1518638986 :=
  positive_midpoint (a:=35292487680) (b:=35292610560) (c:=35292733440) (lo:=1518633830) (mid:=1518638986) (hi:=1518644052) (u:=5156) (v:=5066) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294699520=1518724981 :=
  positive_midpoint (a:=35292733440) (b:=35294699520) (c:=35296665600) (lo:=1518644052) (mid:=1518724981) (hi:=1518805718) (u:=80929) (v:=80737) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293716480=1518684733 :=
  positive_midpoint (a:=35292733440) (b:=35293716480) (c:=35294699520) (lo:=1518644052) (mid:=1518684733) (hi:=1518724981) (u:=40681) (v:=40248) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293224960=1518664367 :=
  positive_midpoint (a:=35292733440) (b:=35293224960) (c:=35293716480) (lo:=1518644052) (mid:=1518664367) (hi:=1518684733) (u:=20315) (v:=20366) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292979200=1518654257 :=
  positive_midpoint (a:=35292733440) (b:=35292979200) (c:=35293224960) (lo:=1518644052) (mid:=1518654257) (hi:=1518664367) (u:=10205) (v:=10110) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35292856320=1518649077 :=
  positive_midpoint (a:=35292733440) (b:=35292856320) (c:=35292979200) (lo:=1518644052) (mid:=1518649077) (hi:=1518654257) (u:=5025) (v:=5180) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293102080=1518659291 :=
  positive_midpoint (a:=35292979200) (b:=35293102080) (c:=35293224960) (lo:=1518654257) (mid:=1518659291) (hi:=1518664367) (u:=5034) (v:=5076) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293470720=1518674586 :=
  positive_midpoint (a:=35293224960) (b:=35293470720) (c:=35293716480) (lo:=1518664367) (mid:=1518674586) (hi:=1518684733) (u:=10219) (v:=10147) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293347840=1518669470 :=
  positive_midpoint (a:=35293224960) (b:=35293347840) (c:=35293470720) (lo:=1518664367) (mid:=1518669470) (hi:=1518674586) (u:=5103) (v:=5116) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293593600=1518679623 :=
  positive_midpoint (a:=35293470720) (b:=35293593600) (c:=35293716480) (lo:=1518674586) (mid:=1518679623) (hi:=1518684733) (u:=5037) (v:=5110) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294208000=1518704790 :=
  positive_midpoint (a:=35293716480) (b:=35294208000) (c:=35294699520) (lo:=1518684733) (mid:=1518704790) (hi:=1518724981) (u:=20057) (v:=20191) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293962240=1518694802 :=
  positive_midpoint (a:=35293716480) (b:=35293962240) (c:=35294208000) (lo:=1518684733) (mid:=1518694802) (hi:=1518704790) (u:=10069) (v:=9988) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35293839360=1518689716 :=
  positive_midpoint (a:=35293716480) (b:=35293839360) (c:=35293962240) (lo:=1518684733) (mid:=1518689716) (hi:=1518694802) (u:=4983) (v:=5086) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294085120=1518699817 :=
  positive_midpoint (a:=35293962240) (b:=35294085120) (c:=35294208000) (lo:=1518694802) (mid:=1518699817) (hi:=1518704790) (u:=5015) (v:=4973) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294453760=1518714921 :=
  positive_midpoint (a:=35294208000) (b:=35294453760) (c:=35294699520) (lo:=1518704790) (mid:=1518714921) (hi:=1518724981) (u:=10131) (v:=10060) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294330880=1518709825 :=
  positive_midpoint (a:=35294208000) (b:=35294330880) (c:=35294453760) (lo:=1518704790) (mid:=1518709825) (hi:=1518714921) (u:=5035) (v:=5096) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294576640=1518719924 :=
  positive_midpoint (a:=35294453760) (b:=35294576640) (c:=35294699520) (lo:=1518714921) (mid:=1518719924) (hi:=1518724981) (u:=5003) (v:=5057) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295682560=1518765260 :=
  positive_midpoint (a:=35294699520) (b:=35295682560) (c:=35296665600) (lo:=1518724981) (mid:=1518765260) (hi:=1518805718) (u:=40279) (v:=40458) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295191040=1518745174 :=
  positive_midpoint (a:=35294699520) (b:=35295191040) (c:=35295682560) (lo:=1518724981) (mid:=1518745174) (hi:=1518765260) (u:=20193) (v:=20086) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294945280=1518734956 :=
  positive_midpoint (a:=35294699520) (b:=35294945280) (c:=35295191040) (lo:=1518724981) (mid:=1518734956) (hi:=1518745174) (u:=9975) (v:=10218) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35294822400=1518729992 :=
  positive_midpoint (a:=35294699520) (b:=35294822400) (c:=35294945280) (lo:=1518724981) (mid:=1518729992) (hi:=1518734956) (u:=5011) (v:=4964) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295068160=1518740042 :=
  positive_midpoint (a:=35294945280) (b:=35295068160) (c:=35295191040) (lo:=1518734956) (mid:=1518740042) (hi:=1518745174) (u:=5086) (v:=5132) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295436800=1518755296 :=
  positive_midpoint (a:=35295191040) (b:=35295436800) (c:=35295682560) (lo:=1518745174) (mid:=1518755296) (hi:=1518765260) (u:=10122) (v:=9964) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295313920=1518750244 :=
  positive_midpoint (a:=35295191040) (b:=35295313920) (c:=35295436800) (lo:=1518745174) (mid:=1518750244) (hi:=1518755296) (u:=5070) (v:=5052) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295559680=1518760246 :=
  positive_midpoint (a:=35295436800) (b:=35295559680) (c:=35295682560) (lo:=1518755296) (mid:=1518760246) (hi:=1518765260) (u:=4950) (v:=5014) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296174080=1518785500 :=
  positive_midpoint (a:=35295682560) (b:=35296174080) (c:=35296665600) (lo:=1518765260) (mid:=1518785500) (hi:=1518805718) (u:=20240) (v:=20218) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295928320=1518775337 :=
  positive_midpoint (a:=35295682560) (b:=35295928320) (c:=35296174080) (lo:=1518765260) (mid:=1518775337) (hi:=1518785500) (u:=10077) (v:=10163) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35295805440=1518770291 :=
  positive_midpoint (a:=35295682560) (b:=35295805440) (c:=35295928320) (lo:=1518765260) (mid:=1518770291) (hi:=1518775337) (u:=5031) (v:=5046) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296051200=1518780389 :=
  positive_midpoint (a:=35295928320) (b:=35296051200) (c:=35296174080) (lo:=1518775337) (mid:=1518780389) (hi:=1518785500) (u:=5052) (v:=5111) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296419840=1518795732 :=
  positive_midpoint (a:=35296174080) (b:=35296419840) (c:=35296665600) (lo:=1518785500) (mid:=1518795732) (hi:=1518805718) (u:=10232) (v:=9986) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296296960=1518790606 :=
  positive_midpoint (a:=35296174080) (b:=35296296960) (c:=35296419840) (lo:=1518785500) (mid:=1518790606) (hi:=1518795732) (u:=5106) (v:=5126) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296542720=1518800701 :=
  positive_midpoint (a:=35296419840) (b:=35296542720) (c:=35296665600) (lo:=1518795732) (mid:=1518800701) (hi:=1518805718) (u:=4969) (v:=5017) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank283369FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35289675299:ℕ).primeCounting=1518518026 := c263 h0 h1
end ConfirmedCensus35259801600To35763118080
