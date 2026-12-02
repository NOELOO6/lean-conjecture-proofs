module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c416 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675198811=741511033 :=
  positive_midpoint (a:=16672358400) (b:=16675198811) (c:=16678035528) (lo:=741390469) (mid:=741511033) (hi:=741631911) (u:=120564) (v:=120878) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673864219=741454284 :=
  positive_midpoint (a:=16672358400) (b:=16673864219) (c:=16675198811) (lo:=741390469) (mid:=741454284) (hi:=741511033) (u:=63815) (v:=56749) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673095680=741421740 :=
  positive_midpoint (a:=16672358400) (b:=16673095680) (c:=16673864219) (lo:=741390469) (mid:=741421740) (hi:=741454284) (u:=31271) (v:=32544) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672727040=741406076 :=
  positive_midpoint (a:=16672358400) (b:=16672727040) (c:=16673095680) (lo:=741390469) (mid:=741406076) (hi:=741421740) (u:=15607) (v:=15664) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672604160=741400938 :=
  positive_midpoint (a:=16672358400) (b:=16672604160) (c:=16672727040) (lo:=741390469) (mid:=741400938) (hi:=741406076) (u:=10469) (v:=5138) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672481280=741395782 :=
  positive_midpoint (a:=16672358400) (b:=16672481280) (c:=16672604160) (lo:=741390469) (mid:=741395782) (hi:=741400938) (u:=5313) (v:=5156) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672696626=741404814 :=
  positive_midpoint (a:=16672604160) (b:=16672696626) (c:=16672727040) (lo:=741400938) (mid:=741404814) (hi:=741406076) (u:=3876) (v:=1262) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672849920=741411374 :=
  positive_midpoint (a:=16672727040) (b:=16672849920) (c:=16673095680) (lo:=741406076) (mid:=741411374) (hi:=741421740) (u:=5298) (v:=10366) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672807818=741409574 :=
  positive_midpoint (a:=16672727040) (b:=16672807818) (c:=16672849920) (lo:=741406076) (mid:=741409574) (hi:=741411374) (u:=3498) (v:=1800) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16672972800=741416566 :=
  positive_midpoint (a:=16672849920) (b:=16672972800) (c:=16673095680) (lo:=741411374) (mid:=741416566) (hi:=741421740) (u:=5192) (v:=5174) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673464320=741437390 :=
  positive_midpoint (a:=16673095680) (b:=16673464320) (c:=16673864219) (lo:=741421740) (mid:=741437390) (hi:=741454284) (u:=15650) (v:=16894) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673341440=741432183 :=
  positive_midpoint (a:=16673095680) (b:=16673341440) (c:=16673464320) (lo:=741421740) (mid:=741432183) (hi:=741437390) (u:=10443) (v:=5207) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673218560=741426944 :=
  positive_midpoint (a:=16673095680) (b:=16673218560) (c:=16673341440) (lo:=741421740) (mid:=741426944) (hi:=741432183) (u:=5204) (v:=5239) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673363802=741433136 :=
  positive_midpoint (a:=16673341440) (b:=16673363802) (c:=16673464320) (lo:=741432183) (mid:=741433136) (hi:=741437390) (u:=953) (v:=4254) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673710080=741447793 :=
  positive_midpoint (a:=16673464320) (b:=16673710080) (c:=16673864219) (lo:=741437390) (mid:=741447793) (hi:=741454284) (u:=10403) (v:=6491) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673587200=741442618 :=
  positive_midpoint (a:=16673464320) (b:=16673587200) (c:=16673710080) (lo:=741437390) (mid:=741442618) (hi:=741447793) (u:=5228) (v:=5175) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673832960=741452959 :=
  positive_midpoint (a:=16673710080) (b:=16673832960) (c:=16673864219) (lo:=741447793) (mid:=741452959) (hi:=741454284) (u:=5166) (v:=1325) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674642705=741487459 :=
  positive_midpoint (a:=16673864219) (b:=16674642705) (c:=16675198811) (lo:=741454284) (mid:=741487459) (hi:=741511033) (u:=33175) (v:=23574) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674324480=741473952 :=
  positive_midpoint (a:=16673864219) (b:=16674324480) (c:=16674642705) (lo:=741454284) (mid:=741473952) (hi:=741487459) (u:=19668) (v:=13507) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674078720=741463441 :=
  positive_midpoint (a:=16673864219) (b:=16674078720) (c:=16674324480) (lo:=741454284) (mid:=741463441) (hi:=741473952) (u:=9157) (v:=10511) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16673955840=741458225 :=
  positive_midpoint (a:=16673864219) (b:=16673955840) (c:=16674078720) (lo:=741454284) (mid:=741458225) (hi:=741463441) (u:=3941) (v:=5216) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674201600=741468703 :=
  positive_midpoint (a:=16674078720) (b:=16674201600) (c:=16674324480) (lo:=741463441) (mid:=741468703) (hi:=741473952) (u:=5262) (v:=5249) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674475880=741480391 :=
  positive_midpoint (a:=16674324480) (b:=16674475880) (c:=16674642705) (lo:=741473952) (mid:=741480391) (hi:=741487459) (u:=6439) (v:=7068) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674447360=741479161 :=
  positive_midpoint (a:=16674324480) (b:=16674447360) (c:=16674475880) (lo:=741473952) (mid:=741479161) (hi:=741480391) (u:=5209) (v:=1230) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674570240=741484411 :=
  positive_midpoint (a:=16674475880) (b:=16674570240) (c:=16674642705) (lo:=741480391) (mid:=741484411) (hi:=741487459) (u:=4020) (v:=3048) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674976364=741501573 :=
  positive_midpoint (a:=16674642705) (b:=16674976364) (c:=16675198811) (lo:=741487459) (mid:=741501573) (hi:=741511033) (u:=14114) (v:=9460) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674816000=741494847 :=
  positive_midpoint (a:=16674642705) (b:=16674816000) (c:=16674976364) (lo:=741487459) (mid:=741494847) (hi:=741501573) (u:=7388) (v:=6726) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674693120=741489638 :=
  positive_midpoint (a:=16674642705) (b:=16674693120) (c:=16674816000) (lo:=741487459) (mid:=741489638) (hi:=741494847) (u:=2179) (v:=5209) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16674938880=741500019 :=
  positive_midpoint (a:=16674816000) (b:=16674938880) (c:=16674976364) (lo:=741494847) (mid:=741500019) (hi:=741501573) (u:=5172) (v:=1554) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675061760=741505181 :=
  positive_midpoint (a:=16674976364) (b:=16675061760) (c:=16675198811) (lo:=741501573) (mid:=741505181) (hi:=741511033) (u:=3608) (v:=5852) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675031975=741503912 :=
  positive_midpoint (a:=16674976364) (b:=16675031975) (c:=16675061760) (lo:=741501573) (mid:=741503912) (hi:=741505181) (u:=2339) (v:=1269) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675184640=741510439 :=
  positive_midpoint (a:=16675061760) (b:=16675184640) (c:=16675198811) (lo:=741505181) (mid:=741510439) (hi:=741511033) (u:=5258) (v:=594) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676782080=741578643 :=
  positive_midpoint (a:=16675198811) (b:=16676782080) (c:=16678035528) (lo:=741511033) (mid:=741578643) (hi:=741631911) (u:=67610) (v:=53268) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676033039=741546687 :=
  positive_midpoint (a:=16675198811) (b:=16676033039) (c:=16676782080) (lo:=741511033) (mid:=741546687) (hi:=741578643) (u:=35654) (v:=31956) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675553280=741526050 :=
  positive_midpoint (a:=16675198811) (b:=16675553280) (c:=16676033039) (lo:=741511033) (mid:=741526050) (hi:=741546687) (u:=15017) (v:=20637) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675430400=741520857 :=
  positive_midpoint (a:=16675198811) (b:=16675430400) (c:=16675553280) (lo:=741511033) (mid:=741520857) (hi:=741526050) (u:=9824) (v:=5193) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675307520=741515629 :=
  positive_midpoint (a:=16675198811) (b:=16675307520) (c:=16675430400) (lo:=741511033) (mid:=741515629) (hi:=741520857) (u:=4596) (v:=5228) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675532492=741525177 :=
  positive_midpoint (a:=16675430400) (b:=16675532492) (c:=16675553280) (lo:=741520857) (mid:=741525177) (hi:=741526050) (u:=4320) (v:=873) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675799040=741536677 :=
  positive_midpoint (a:=16675553280) (b:=16675799040) (c:=16676033039) (lo:=741526050) (mid:=741536677) (hi:=741546687) (u:=10627) (v:=10010) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675676160=741531379 :=
  positive_midpoint (a:=16675553280) (b:=16675676160) (c:=16675799040) (lo:=741526050) (mid:=741531379) (hi:=741536677) (u:=5329) (v:=5298) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16675921920=741541903 :=
  positive_midpoint (a:=16675799040) (b:=16675921920) (c:=16676033039) (lo:=741536677) (mid:=741541903) (hi:=741546687) (u:=5226) (v:=4784) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676290560=741557682 :=
  positive_midpoint (a:=16676033039) (b:=16676290560) (c:=16676782080) (lo:=741546687) (mid:=741557682) (hi:=741578643) (u:=10995) (v:=20961) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676167680=741552421 :=
  positive_midpoint (a:=16676033039) (b:=16676167680) (c:=16676290560) (lo:=741546687) (mid:=741552421) (hi:=741557682) (u:=5734) (v:=5261) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676044800=741547190 :=
  positive_midpoint (a:=16676033039) (b:=16676044800) (c:=16676167680) (lo:=741546687) (mid:=741547190) (hi:=741552421) (u:=503) (v:=5231) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676199895=741553782 :=
  positive_midpoint (a:=16676167680) (b:=16676199895) (c:=16676290560) (lo:=741552421) (mid:=741553782) (hi:=741557682) (u:=1361) (v:=3900) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676536320=741568199 :=
  positive_midpoint (a:=16676290560) (b:=16676536320) (c:=16676782080) (lo:=741557682) (mid:=741568199) (hi:=741578643) (u:=10517) (v:=10444) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676413440=741562918 :=
  positive_midpoint (a:=16676290560) (b:=16676413440) (c:=16676536320) (lo:=741557682) (mid:=741562918) (hi:=741568199) (u:=5236) (v:=5281) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676659200=741573437 :=
  positive_midpoint (a:=16676536320) (b:=16676659200) (c:=16676782080) (lo:=741568199) (mid:=741573437) (hi:=741578643) (u:=5238) (v:=5206) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677479233=741608121 :=
  positive_midpoint (a:=16676782080) (b:=16677479233) (c:=16678035528) (lo:=741578643) (mid:=741608121) (hi:=741631911) (u:=29478) (v:=23790) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677145474=741593963 :=
  positive_midpoint (a:=16676782080) (b:=16677145474) (c:=16677479233) (lo:=741578643) (mid:=741593963) (hi:=741608121) (u:=15320) (v:=14158) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676978599=741586939 :=
  positive_midpoint (a:=16676782080) (b:=16676978599) (c:=16677145474) (lo:=741578643) (mid:=741586939) (hi:=741593963) (u:=8296) (v:=7024) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16676904960=741583793 :=
  positive_midpoint (a:=16676782080) (b:=16676904960) (c:=16676978599) (lo:=741578643) (mid:=741583793) (hi:=741586939) (u:=5150) (v:=3146) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677027840=741589026 :=
  positive_midpoint (a:=16676978599) (b:=16677027840) (c:=16677145474) (lo:=741586939) (mid:=741589026) (hi:=741593963) (u:=2087) (v:=4937) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677273600=741599381 :=
  positive_midpoint (a:=16677145474) (b:=16677273600) (c:=16677479233) (lo:=741593963) (mid:=741599381) (hi:=741608121) (u:=5418) (v:=8740) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677150720=741594177 :=
  positive_midpoint (a:=16677145474) (b:=16677150720) (c:=16677273600) (lo:=741593963) (mid:=741594177) (hi:=741599381) (u:=214) (v:=5204) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677396480=741604575 :=
  positive_midpoint (a:=16677273600) (b:=16677396480) (c:=16677479233) (lo:=741599381) (mid:=741604575) (hi:=741608121) (u:=5194) (v:=3546) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677765120=741620378 :=
  positive_midpoint (a:=16677479233) (b:=16677765120) (c:=16678035528) (lo:=741608121) (mid:=741620378) (hi:=741631911) (u:=12257) (v:=11533) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677642240=741615040 :=
  positive_midpoint (a:=16677479233) (b:=16677642240) (c:=16677765120) (lo:=741608121) (mid:=741615040) (hi:=741620378) (u:=6919) (v:=5338) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677519360=741609821 :=
  positive_midpoint (a:=16677479233) (b:=16677519360) (c:=16677642240) (lo:=741608121) (mid:=741609821) (hi:=741615040) (u:=1700) (v:=5219) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677701746=741617672 :=
  positive_midpoint (a:=16677642240) (b:=16677701746) (c:=16677765120) (lo:=741615040) (mid:=741617672) (hi:=741620378) (u:=2632) (v:=2706) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677888000=741625619 :=
  positive_midpoint (a:=16677765120) (b:=16677888000) (c:=16678035528) (lo:=741620378) (mid:=741625619) (hi:=741631911) (u:=5241) (v:=6292) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16677868636=741624818 :=
  positive_midpoint (a:=16677765120) (b:=16677868636) (c:=16677888000) (lo:=741620378) (mid:=741624818) (hi:=741625619) (u:=4440) (v:=801) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678010880=741630867 :=
  positive_midpoint (a:=16677888000) (b:=16678010880) (c:=16678035528) (lo:=741625619) (mid:=741630867) (hi:=741631911) (u:=5248) (v:=1044) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank599783FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16672696625:ℕ).primeCounting=741404814 := c387 h0 h1
theorem rank599779FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16672807817:ℕ).primeCounting=741409574 := c389 h0 h1
theorem rank599759FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16673363801:ℕ).primeCounting=741433136 := c395 h0 h1
theorem rank599741FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16673864218:ℕ).primeCounting=741454284 := c400 h0 h1
theorem rank599719FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16674475879:ℕ).primeCounting=741480391 := c406 h0 h1
theorem rank599713FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16674642704:ℕ).primeCounting=741487459 := c408 h0 h1
theorem rank599701FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16674976363:ℕ).primeCounting=741501573 := c412 h0 h1
theorem rank599699FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16675031974:ℕ).primeCounting=741503912 := c413 h0 h1
theorem rank599693FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16675198810:ℕ).primeCounting=741511033 := c416 h0 h1
theorem rank599681FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16675532491:ℕ).primeCounting=741525177 := c419 h0 h1
theorem rank599663FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16676033038:ℕ).primeCounting=741546687 := c424 h0 h1
theorem rank599657FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16676199894:ℕ).primeCounting=741553782 := c427 h0 h1
theorem rank599629FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16676978598:ℕ).primeCounting=741586939 := c434 h0 h1
theorem rank599623FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16677145473:ℕ).primeCounting=741593963 := c436 h0 h1
theorem rank599611FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16677479232:ℕ).primeCounting=741608121 := c440 h0 h1
theorem rank599603FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16677701745:ℕ).primeCounting=741617672 := c443 h0 h1
theorem rank599597FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16677868635:ℕ).primeCounting=741624818 := c445 h0 h1
end ConfirmedCensus16637091840To17140408320
