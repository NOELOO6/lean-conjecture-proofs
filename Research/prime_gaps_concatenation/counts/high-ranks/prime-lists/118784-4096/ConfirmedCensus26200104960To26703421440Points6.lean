module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c416 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244956160=1143930531 :=
  positive_midpoint (a:=26241515520) (b:=26244956160) (c:=26248303704) (lo:=1143787073) (mid:=1143930531) (hi:=1144070325) (u:=143458) (v:=139794) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243235840=1143858856 :=
  positive_midpoint (a:=26241515520) (b:=26243235840) (c:=26244956160) (lo:=1143787073) (mid:=1143858856) (hi:=1143930531) (u:=71783) (v:=71675) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242375680=1143822875 :=
  positive_midpoint (a:=26241515520) (b:=26242375680) (c:=26243235840) (lo:=1143787073) (mid:=1143822875) (hi:=1143858856) (u:=35802) (v:=35981) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26241884160=1143802431 :=
  positive_midpoint (a:=26241515520) (b:=26241884160) (c:=26242375680) (lo:=1143787073) (mid:=1143802431) (hi:=1143822875) (u:=15358) (v:=20444) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26241761280=1143797349 :=
  positive_midpoint (a:=26241515520) (b:=26241761280) (c:=26241884160) (lo:=1143787073) (mid:=1143797349) (hi:=1143802431) (u:=10276) (v:=5082) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26241638400=1143792269 :=
  positive_midpoint (a:=26241515520) (b:=26241638400) (c:=26241761280) (lo:=1143787073) (mid:=1143792269) (hi:=1143797349) (u:=5196) (v:=5080) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26241828951=1143800107 :=
  positive_midpoint (a:=26241761280) (b:=26241828951) (c:=26241884160) (lo:=1143797349) (mid:=1143800107) (hi:=1143802431) (u:=2758) (v:=2324) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242129920=1143812602 :=
  positive_midpoint (a:=26241884160) (b:=26242129920) (c:=26242375680) (lo:=1143802431) (mid:=1143812602) (hi:=1143822875) (u:=10171) (v:=10273) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242007040=1143807508 :=
  positive_midpoint (a:=26241884160) (b:=26242007040) (c:=26242129920) (lo:=1143802431) (mid:=1143807508) (hi:=1143812602) (u:=5077) (v:=5094) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242252800=1143817715 :=
  positive_midpoint (a:=26242129920) (b:=26242252800) (c:=26242375680) (lo:=1143812602) (mid:=1143817715) (hi:=1143822875) (u:=5113) (v:=5160) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242744320=1143838291 :=
  positive_midpoint (a:=26242375680) (b:=26242744320) (c:=26243235840) (lo:=1143822875) (mid:=1143838291) (hi:=1143858856) (u:=15416) (v:=20565) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242517603=1143828826 :=
  positive_midpoint (a:=26242375680) (b:=26242517603) (c:=26242744320) (lo:=1143822875) (mid:=1143828826) (hi:=1143838291) (u:=5951) (v:=9465) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242498560=1143828014 :=
  positive_midpoint (a:=26242375680) (b:=26242498560) (c:=26242517603) (lo:=1143822875) (mid:=1143828014) (hi:=1143828826) (u:=5139) (v:=812) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242621440=1143833179 :=
  positive_midpoint (a:=26242517603) (b:=26242621440) (c:=26242744320) (lo:=1143828826) (mid:=1143833179) (hi:=1143838291) (u:=4353) (v:=5112) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242990080=1143848593 :=
  positive_midpoint (a:=26242744320) (b:=26242990080) (c:=26243235840) (lo:=1143838291) (mid:=1143848593) (hi:=1143858856) (u:=10302) (v:=10263) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26242867200=1143843443 :=
  positive_midpoint (a:=26242744320) (b:=26242867200) (c:=26242990080) (lo:=1143838291) (mid:=1143843443) (hi:=1143848593) (u:=5152) (v:=5150) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243112960=1143853681 :=
  positive_midpoint (a:=26242990080) (b:=26243112960) (c:=26243235840) (lo:=1143848593) (mid:=1143853681) (hi:=1143858856) (u:=5088) (v:=5175) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244096000=1143894660 :=
  positive_midpoint (a:=26243235840) (b:=26244096000) (c:=26244956160) (lo:=1143858856) (mid:=1143894660) (hi:=1143930531) (u:=35804) (v:=35871) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243604480=1143874070 :=
  positive_midpoint (a:=26243235840) (b:=26243604480) (c:=26244096000) (lo:=1143858856) (mid:=1143874070) (hi:=1143894660) (u:=15214) (v:=20590) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243481600=1143869000 :=
  positive_midpoint (a:=26243235840) (b:=26243481600) (c:=26243604480) (lo:=1143858856) (mid:=1143869000) (hi:=1143874070) (u:=10144) (v:=5070) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243358720=1143863921 :=
  positive_midpoint (a:=26243235840) (b:=26243358720) (c:=26243481600) (lo:=1143858856) (mid:=1143863921) (hi:=1143869000) (u:=5065) (v:=5079) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243481776=1143869009 :=
  positive_midpoint (a:=26243481600) (b:=26243481776) (c:=26243604480) (lo:=1143869000) (mid:=1143869009) (hi:=1143874070) (u:=9) (v:=5061) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243850240=1143884427 :=
  positive_midpoint (a:=26243604480) (b:=26243850240) (c:=26244096000) (lo:=1143874070) (mid:=1143884427) (hi:=1143894660) (u:=10357) (v:=10233) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243727360=1143879209 :=
  positive_midpoint (a:=26243604480) (b:=26243727360) (c:=26243850240) (lo:=1143874070) (mid:=1143879209) (hi:=1143884427) (u:=5139) (v:=5218) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26243973120=1143889538 :=
  positive_midpoint (a:=26243850240) (b:=26243973120) (c:=26244096000) (lo:=1143884427) (mid:=1143889538) (hi:=1143894660) (u:=5111) (v:=5122) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244464640=1143910016 :=
  positive_midpoint (a:=26244096000) (b:=26244464640) (c:=26244956160) (lo:=1143894660) (mid:=1143910016) (hi:=1143930531) (u:=15356) (v:=20515) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244218880=1143899785 :=
  positive_midpoint (a:=26244096000) (b:=26244218880) (c:=26244464640) (lo:=1143894660) (mid:=1143899785) (hi:=1143910016) (u:=5125) (v:=10231) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244170514=1143897769 :=
  positive_midpoint (a:=26244096000) (b:=26244170514) (c:=26244218880) (lo:=1143894660) (mid:=1143897769) (hi:=1143899785) (u:=3109) (v:=2016) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244341760=1143904867 :=
  positive_midpoint (a:=26244218880) (b:=26244341760) (c:=26244464640) (lo:=1143899785) (mid:=1143904867) (hi:=1143910016) (u:=5082) (v:=5149) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244710400=1143920267 :=
  positive_midpoint (a:=26244464640) (b:=26244710400) (c:=26244956160) (lo:=1143910016) (mid:=1143920267) (hi:=1143930531) (u:=10251) (v:=10264) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244587520=1143915126 :=
  positive_midpoint (a:=26244464640) (b:=26244587520) (c:=26244710400) (lo:=1143910016) (mid:=1143915126) (hi:=1143920267) (u:=5110) (v:=5141) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26244833280=1143925408 :=
  positive_midpoint (a:=26244710400) (b:=26244833280) (c:=26244956160) (lo:=1143920267) (mid:=1143925408) (hi:=1143930531) (u:=5141) (v:=5123) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246650272=1144001294 :=
  positive_midpoint (a:=26244956160) (b:=26246650272) (c:=26248303704) (lo:=1143930531) (mid:=1144001294) (hi:=1144070325) (u:=70763) (v:=69031) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245816320=1143966513 :=
  positive_midpoint (a:=26244956160) (b:=26245816320) (c:=26246650272) (lo:=1143930531) (mid:=1143966513) (hi:=1144001294) (u:=35982) (v:=34781) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245410334=1143949496 :=
  positive_midpoint (a:=26244956160) (b:=26245410334) (c:=26245816320) (lo:=1143930531) (mid:=1143949496) (hi:=1143966513) (u:=18965) (v:=17017) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245201920=1143940773 :=
  positive_midpoint (a:=26244956160) (b:=26245201920) (c:=26245410334) (lo:=1143930531) (mid:=1143940773) (hi:=1143949496) (u:=10242) (v:=8723) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245079040=1143935661 :=
  positive_midpoint (a:=26244956160) (b:=26245079040) (c:=26245201920) (lo:=1143930531) (mid:=1143935661) (hi:=1143940773) (u:=5130) (v:=5112) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245324800=1143945922 :=
  positive_midpoint (a:=26245201920) (b:=26245324800) (c:=26245410334) (lo:=1143940773) (mid:=1143945922) (hi:=1143949496) (u:=5149) (v:=3574) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245570560=1143956305 :=
  positive_midpoint (a:=26245410334) (b:=26245570560) (c:=26245816320) (lo:=1143949496) (mid:=1143956305) (hi:=1143966513) (u:=6809) (v:=10208) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245447680=1143951092 :=
  positive_midpoint (a:=26245410334) (b:=26245447680) (c:=26245570560) (lo:=1143949496) (mid:=1143951092) (hi:=1143956305) (u:=1596) (v:=5213) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245693440=1143961394 :=
  positive_midpoint (a:=26245570560) (b:=26245693440) (c:=26245816320) (lo:=1143956305) (mid:=1143961394) (hi:=1143966513) (u:=5089) (v:=5119) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246184960=1143981826 :=
  positive_midpoint (a:=26245816320) (b:=26246184960) (c:=26246650272) (lo:=1143966513) (mid:=1143981826) (hi:=1144001294) (u:=15313) (v:=19468) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245961403=1143972558 :=
  positive_midpoint (a:=26245816320) (b:=26245961403) (c:=26246184960) (lo:=1143966513) (mid:=1143972558) (hi:=1143981826) (u:=6045) (v:=9268) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26245939200=1143971641 :=
  positive_midpoint (a:=26245816320) (b:=26245939200) (c:=26245961403) (lo:=1143966513) (mid:=1143971641) (hi:=1143972558) (u:=5128) (v:=917) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246062080=1143976747 :=
  positive_midpoint (a:=26245961403) (b:=26246062080) (c:=26246184960) (lo:=1143972558) (mid:=1143976747) (hi:=1143981826) (u:=4189) (v:=5079) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246430720=1143992122 :=
  positive_midpoint (a:=26246184960) (b:=26246430720) (c:=26246650272) (lo:=1143981826) (mid:=1143992122) (hi:=1144001294) (u:=10296) (v:=9172) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246307840=1143986960 :=
  positive_midpoint (a:=26246184960) (b:=26246307840) (c:=26246430720) (lo:=1143981826) (mid:=1143986960) (hi:=1143992122) (u:=5134) (v:=5162) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246553600=1143997296 :=
  positive_midpoint (a:=26246430720) (b:=26246553600) (c:=26246650272) (lo:=1143992122) (mid:=1143997296) (hi:=1144001294) (u:=5174) (v:=3998) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247536640=1144038372 :=
  positive_midpoint (a:=26246650272) (b:=26247536640) (c:=26248303704) (lo:=1144001294) (mid:=1144038372) (hi:=1144070325) (u:=37078) (v:=31953) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247045120=1144017698 :=
  positive_midpoint (a:=26246650272) (b:=26247045120) (c:=26247536640) (lo:=1144001294) (mid:=1144017698) (hi:=1144038372) (u:=16404) (v:=20674) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246799360=1144007479 :=
  positive_midpoint (a:=26246650272) (b:=26246799360) (c:=26247045120) (lo:=1144001294) (mid:=1144007479) (hi:=1144017698) (u:=6185) (v:=10219) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246676480=1144002345 :=
  positive_midpoint (a:=26246650272) (b:=26246676480) (c:=26246799360) (lo:=1144001294) (mid:=1144002345) (hi:=1144007479) (u:=1051) (v:=5134) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26246922240=1144012626 :=
  positive_midpoint (a:=26246799360) (b:=26246922240) (c:=26247045120) (lo:=1144007479) (mid:=1144012626) (hi:=1144017698) (u:=5147) (v:=5072) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247290880=1144027966 :=
  positive_midpoint (a:=26247045120) (b:=26247290880) (c:=26247536640) (lo:=1144017698) (mid:=1144027966) (hi:=1144038372) (u:=10268) (v:=10406) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247168000=1144022886 :=
  positive_midpoint (a:=26247045120) (b:=26247168000) (c:=26247290880) (lo:=1144017698) (mid:=1144022886) (hi:=1144027966) (u:=5188) (v:=5080) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247413760=1144033235 :=
  positive_midpoint (a:=26247290880) (b:=26247413760) (c:=26247536640) (lo:=1144027966) (mid:=1144033235) (hi:=1144038372) (u:=5269) (v:=5137) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247905280=1144053716 :=
  positive_midpoint (a:=26247536640) (b:=26247905280) (c:=26248303704) (lo:=1144038372) (mid:=1144053716) (hi:=1144070325) (u:=15344) (v:=16609) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247782400=1144048558 :=
  positive_midpoint (a:=26247536640) (b:=26247782400) (c:=26247905280) (lo:=1144038372) (mid:=1144048558) (hi:=1144053716) (u:=10186) (v:=5158) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247659520=1144043472 :=
  positive_midpoint (a:=26247536640) (b:=26247659520) (c:=26247782400) (lo:=1144038372) (mid:=1144043472) (hi:=1144048558) (u:=5100) (v:=5086) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26247890326=1144053062 :=
  positive_midpoint (a:=26247782400) (b:=26247890326) (c:=26247905280) (lo:=1144048558) (mid:=1144053062) (hi:=1144053716) (u:=4504) (v:=654) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248151040=1144063992 :=
  positive_midpoint (a:=26247905280) (b:=26248151040) (c:=26248303704) (lo:=1144053716) (mid:=1144063992) (hi:=1144070325) (u:=10276) (v:=6333) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248028160=1144058874 :=
  positive_midpoint (a:=26247905280) (b:=26248028160) (c:=26248151040) (lo:=1144053716) (mid:=1144058874) (hi:=1144063992) (u:=5158) (v:=5118) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248273920=1144069093 :=
  positive_midpoint (a:=26248151040) (b:=26248273920) (c:=26248303704) (lo:=1144063992) (mid:=1144069093) (hi:=1144070325) (u:=5101) (v:=1232) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank381071FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26241828950:ℕ).primeCounting=1143800107 := c387 h0 h1
theorem rank381061FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26242517602:ℕ).primeCounting=1143828826 := c394 h0 h1
theorem rank381047FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26243481775:ℕ).primeCounting=1143869009 := c403 h0 h1
theorem rank381037FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26244170513:ℕ).primeCounting=1143897769 := c409 h0 h1
theorem rank381019FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26245410333:ℕ).primeCounting=1143949496 := c420 h0 h1
theorem rank381011FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26245961402:ℕ).primeCounting=1143972558 := c426 h0 h1
theorem rank381001FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26246650271:ℕ).primeCounting=1144001294 := c432 h0 h1
theorem rank380983FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26247890325:ℕ).primeCounting=1144053062 := c443 h0 h1
end ConfirmedCensus26200104960To26703421440
