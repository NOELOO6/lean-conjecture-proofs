module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c416 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307970560=1519271205 :=
  positive_midpoint (a:=35304038400) (b:=35307970560) (c:=35311607279) (lo:=1519109210) (mid:=1519271205) (hi:=1519421287) (u:=161995) (v:=150082) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306004480=1519190331 :=
  positive_midpoint (a:=35304038400) (b:=35306004480) (c:=35307970560) (lo:=1519109210) (mid:=1519190331) (hi:=1519271205) (u:=81121) (v:=80874) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305021440=1519149771 :=
  positive_midpoint (a:=35304038400) (b:=35305021440) (c:=35306004480) (lo:=1519109210) (mid:=1519149771) (hi:=1519190331) (u:=40561) (v:=40560) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304529920=1519129462 :=
  positive_midpoint (a:=35304038400) (b:=35304529920) (c:=35305021440) (lo:=1519109210) (mid:=1519129462) (hi:=1519149771) (u:=20252) (v:=20309) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304284160=1519119330 :=
  positive_midpoint (a:=35304038400) (b:=35304284160) (c:=35304529920) (lo:=1519109210) (mid:=1519119330) (hi:=1519129462) (u:=10120) (v:=10132) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304161280=1519114290 :=
  positive_midpoint (a:=35304038400) (b:=35304161280) (c:=35304284160) (lo:=1519109210) (mid:=1519114290) (hi:=1519119330) (u:=5080) (v:=5040) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304407040=1519124351 :=
  positive_midpoint (a:=35304284160) (b:=35304407040) (c:=35304529920) (lo:=1519119330) (mid:=1519124351) (hi:=1519129462) (u:=5021) (v:=5111) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304775680=1519139708 :=
  positive_midpoint (a:=35304529920) (b:=35304775680) (c:=35305021440) (lo:=1519129462) (mid:=1519139708) (hi:=1519149771) (u:=10246) (v:=10063) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304652800=1519134595 :=
  positive_midpoint (a:=35304529920) (b:=35304652800) (c:=35304775680) (lo:=1519129462) (mid:=1519134595) (hi:=1519139708) (u:=5133) (v:=5113) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304898560=1519144727 :=
  positive_midpoint (a:=35304775680) (b:=35304898560) (c:=35305021440) (lo:=1519139708) (mid:=1519144727) (hi:=1519149771) (u:=5019) (v:=5044) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305512960=1519169923 :=
  positive_midpoint (a:=35305021440) (b:=35305512960) (c:=35306004480) (lo:=1519149771) (mid:=1519169923) (hi:=1519190331) (u:=20152) (v:=20408) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305267200=1519159881 :=
  positive_midpoint (a:=35305021440) (b:=35305267200) (c:=35305512960) (lo:=1519149771) (mid:=1519159881) (hi:=1519169923) (u:=10110) (v:=10042) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305144320=1519154830 :=
  positive_midpoint (a:=35305021440) (b:=35305144320) (c:=35305267200) (lo:=1519149771) (mid:=1519154830) (hi:=1519159881) (u:=5059) (v:=5051) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305390080=1519164890 :=
  positive_midpoint (a:=35305267200) (b:=35305390080) (c:=35305512960) (lo:=1519159881) (mid:=1519164890) (hi:=1519169923) (u:=5009) (v:=5033) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305758720=1519180069 :=
  positive_midpoint (a:=35305512960) (b:=35305758720) (c:=35306004480) (lo:=1519169923) (mid:=1519180069) (hi:=1519190331) (u:=10146) (v:=10262) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305635840=1519174981 :=
  positive_midpoint (a:=35305512960) (b:=35305635840) (c:=35305758720) (lo:=1519169923) (mid:=1519174981) (hi:=1519180069) (u:=5058) (v:=5088) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35305881600=1519185175 :=
  positive_midpoint (a:=35305758720) (b:=35305881600) (c:=35306004480) (lo:=1519180069) (mid:=1519185175) (hi:=1519190331) (u:=5106) (v:=5156) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306987520=1519230747 :=
  positive_midpoint (a:=35306004480) (b:=35306987520) (c:=35307970560) (lo:=1519190331) (mid:=1519230747) (hi:=1519271205) (u:=40416) (v:=40458) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306496000=1519210449 :=
  positive_midpoint (a:=35306004480) (b:=35306496000) (c:=35306987520) (lo:=1519190331) (mid:=1519210449) (hi:=1519230747) (u:=20118) (v:=20298) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306250240=1519200451 :=
  positive_midpoint (a:=35306004480) (b:=35306250240) (c:=35306496000) (lo:=1519190331) (mid:=1519200451) (hi:=1519210449) (u:=10120) (v:=9998) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306127360=1519195378 :=
  positive_midpoint (a:=35306004480) (b:=35306127360) (c:=35306250240) (lo:=1519190331) (mid:=1519195378) (hi:=1519200451) (u:=5047) (v:=5073) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306373120=1519205444 :=
  positive_midpoint (a:=35306250240) (b:=35306373120) (c:=35306496000) (lo:=1519200451) (mid:=1519205444) (hi:=1519210449) (u:=4993) (v:=5005) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306741760=1519220574 :=
  positive_midpoint (a:=35306496000) (b:=35306741760) (c:=35306987520) (lo:=1519210449) (mid:=1519220574) (hi:=1519230747) (u:=10125) (v:=10173) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306618880=1519215465 :=
  positive_midpoint (a:=35306496000) (b:=35306618880) (c:=35306741760) (lo:=1519210449) (mid:=1519215465) (hi:=1519220574) (u:=5016) (v:=5109) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35306864640=1519225668 :=
  positive_midpoint (a:=35306741760) (b:=35306864640) (c:=35306987520) (lo:=1519220574) (mid:=1519225668) (hi:=1519230747) (u:=5094) (v:=5079) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307479040=1519250994 :=
  positive_midpoint (a:=35306987520) (b:=35307479040) (c:=35307970560) (lo:=1519230747) (mid:=1519250994) (hi:=1519271205) (u:=20247) (v:=20211) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307233280=1519241012 :=
  positive_midpoint (a:=35306987520) (b:=35307233280) (c:=35307479040) (lo:=1519230747) (mid:=1519241012) (hi:=1519250994) (u:=10265) (v:=9982) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307110400=1519235959 :=
  positive_midpoint (a:=35306987520) (b:=35307110400) (c:=35307233280) (lo:=1519230747) (mid:=1519235959) (hi:=1519241012) (u:=5212) (v:=5053) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307356160=1519245955 :=
  positive_midpoint (a:=35307233280) (b:=35307356160) (c:=35307479040) (lo:=1519241012) (mid:=1519245955) (hi:=1519250994) (u:=4943) (v:=5039) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307724800=1519261170 :=
  positive_midpoint (a:=35307479040) (b:=35307724800) (c:=35307970560) (lo:=1519250994) (mid:=1519261170) (hi:=1519271205) (u:=10176) (v:=10035) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307601920=1519256093 :=
  positive_midpoint (a:=35307479040) (b:=35307601920) (c:=35307724800) (lo:=1519250994) (mid:=1519256093) (hi:=1519261170) (u:=5099) (v:=5077) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35307847680=1519266208 :=
  positive_midpoint (a:=35307724800) (b:=35307847680) (c:=35307970560) (lo:=1519261170) (mid:=1519266208) (hi:=1519271205) (u:=5038) (v:=4997) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309813760=1519347246 :=
  positive_midpoint (a:=35307970560) (b:=35309813760) (c:=35311607279) (lo:=1519271205) (mid:=1519347246) (hi:=1519421287) (u:=76041) (v:=74041) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308953600=1519311694 :=
  positive_midpoint (a:=35307970560) (b:=35308953600) (c:=35309813760) (lo:=1519271205) (mid:=1519311694) (hi:=1519347246) (u:=40489) (v:=35552) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308462080=1519291472 :=
  positive_midpoint (a:=35307970560) (b:=35308462080) (c:=35308953600) (lo:=1519271205) (mid:=1519291472) (hi:=1519311694) (u:=20267) (v:=20222) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308216320=1519281331 :=
  positive_midpoint (a:=35307970560) (b:=35308216320) (c:=35308462080) (lo:=1519271205) (mid:=1519281331) (hi:=1519291472) (u:=10126) (v:=10141) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308093440=1519276306 :=
  positive_midpoint (a:=35307970560) (b:=35308093440) (c:=35308216320) (lo:=1519271205) (mid:=1519276306) (hi:=1519281331) (u:=5101) (v:=5025) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308339200=1519286396 :=
  positive_midpoint (a:=35308216320) (b:=35308339200) (c:=35308462080) (lo:=1519281331) (mid:=1519286396) (hi:=1519291472) (u:=5065) (v:=5076) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308707840=1519301564 :=
  positive_midpoint (a:=35308462080) (b:=35308707840) (c:=35308953600) (lo:=1519291472) (mid:=1519301564) (hi:=1519311694) (u:=10092) (v:=10130) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308584960=1519296533 :=
  positive_midpoint (a:=35308462080) (b:=35308584960) (c:=35308707840) (lo:=1519291472) (mid:=1519296533) (hi:=1519301564) (u:=5061) (v:=5031) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35308830720=1519306675 :=
  positive_midpoint (a:=35308707840) (b:=35308830720) (c:=35308953600) (lo:=1519301564) (mid:=1519306675) (hi:=1519311694) (u:=5111) (v:=5019) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309362984=1519328650 :=
  positive_midpoint (a:=35308953600) (b:=35309362984) (c:=35309813760) (lo:=1519311694) (mid:=1519328650) (hi:=1519347246) (u:=16956) (v:=18596) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309199360=1519321855 :=
  positive_midpoint (a:=35308953600) (b:=35309199360) (c:=35309362984) (lo:=1519311694) (mid:=1519321855) (hi:=1519328650) (u:=10161) (v:=6795) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309076480=1519316790 :=
  positive_midpoint (a:=35308953600) (b:=35309076480) (c:=35309199360) (lo:=1519311694) (mid:=1519316790) (hi:=1519321855) (u:=5096) (v:=5065) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309322240=1519326923 :=
  positive_midpoint (a:=35309199360) (b:=35309322240) (c:=35309362984) (lo:=1519321855) (mid:=1519326923) (hi:=1519328650) (u:=5068) (v:=1727) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309568000=1519337089 :=
  positive_midpoint (a:=35309362984) (b:=35309568000) (c:=35309813760) (lo:=1519328650) (mid:=1519337089) (hi:=1519347246) (u:=8439) (v:=10157) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309445120=1519332012 :=
  positive_midpoint (a:=35309362984) (b:=35309445120) (c:=35309568000) (lo:=1519328650) (mid:=1519332012) (hi:=1519337089) (u:=3362) (v:=5077) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309690880=1519342195 :=
  positive_midpoint (a:=35309568000) (b:=35309690880) (c:=35309813760) (lo:=1519337089) (mid:=1519342195) (hi:=1519347246) (u:=5106) (v:=5051) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310673920=1519382811 :=
  positive_midpoint (a:=35309813760) (b:=35310673920) (c:=35311607279) (lo:=1519347246) (mid:=1519382811) (hi:=1519421287) (u:=35565) (v:=38476) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310182400=1519362464 :=
  positive_midpoint (a:=35309813760) (b:=35310182400) (c:=35310673920) (lo:=1519347246) (mid:=1519362464) (hi:=1519382811) (u:=15218) (v:=20347) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309936640=1519352352 :=
  positive_midpoint (a:=35309813760) (b:=35309936640) (c:=35310182400) (lo:=1519347246) (mid:=1519352352) (hi:=1519362464) (u:=5106) (v:=10112) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35309861692=1519349217 :=
  positive_midpoint (a:=35309813760) (b:=35309861692) (c:=35309936640) (lo:=1519347246) (mid:=1519349217) (hi:=1519352352) (u:=1971) (v:=3135) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310059520=1519357359 :=
  positive_midpoint (a:=35309936640) (b:=35310059520) (c:=35310182400) (lo:=1519352352) (mid:=1519357359) (hi:=1519362464) (u:=5007) (v:=5105) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310428160=1519372534 :=
  positive_midpoint (a:=35310182400) (b:=35310428160) (c:=35310673920) (lo:=1519362464) (mid:=1519372534) (hi:=1519382811) (u:=10070) (v:=10277) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310305280=1519367524 :=
  positive_midpoint (a:=35310182400) (b:=35310305280) (c:=35310428160) (lo:=1519362464) (mid:=1519367524) (hi:=1519372534) (u:=5060) (v:=5010) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310551040=1519377688 :=
  positive_midpoint (a:=35310428160) (b:=35310551040) (c:=35310673920) (lo:=1519372534) (mid:=1519377688) (hi:=1519382811) (u:=5154) (v:=5123) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311165440=1519403101 :=
  positive_midpoint (a:=35310673920) (b:=35311165440) (c:=35311607279) (lo:=1519382811) (mid:=1519403101) (hi:=1519421287) (u:=20290) (v:=18186) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310919680=1519392964 :=
  positive_midpoint (a:=35310673920) (b:=35310919680) (c:=35311165440) (lo:=1519382811) (mid:=1519392964) (hi:=1519403101) (u:=10153) (v:=10137) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35310796800=1519387828 :=
  positive_midpoint (a:=35310673920) (b:=35310796800) (c:=35310919680) (lo:=1519382811) (mid:=1519387828) (hi:=1519392964) (u:=5017) (v:=5136) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311042560=1519398020 :=
  positive_midpoint (a:=35310919680) (b:=35311042560) (c:=35311165440) (lo:=1519392964) (mid:=1519398020) (hi:=1519403101) (u:=5056) (v:=5081) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311411200=1519413289 :=
  positive_midpoint (a:=35311165440) (b:=35311411200) (c:=35311607279) (lo:=1519403101) (mid:=1519413289) (hi:=1519421287) (u:=10188) (v:=7998) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311288320=1519408219 :=
  positive_midpoint (a:=35311165440) (b:=35311288320) (c:=35311411200) (lo:=1519403101) (mid:=1519408219) (hi:=1519413289) (u:=5118) (v:=5070) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311534080=1519418324 :=
  positive_midpoint (a:=35311411200) (b:=35311534080) (c:=35311607279) (lo:=1519413289) (mid:=1519418324) (hi:=1519421287) (u:=5035) (v:=2963) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank283211FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35309362983:ℕ).primeCounting=1519328650 := c428 h0 h1
theorem rank283207FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35309861691:ℕ).primeCounting=1519349217 := c433 h0 h1
end ConfirmedCensus35259801600To35763118080
