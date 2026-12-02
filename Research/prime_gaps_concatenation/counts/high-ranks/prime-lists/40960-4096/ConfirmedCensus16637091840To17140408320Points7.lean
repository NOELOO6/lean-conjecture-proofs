module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c480 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681151467=741763929 :=
  positive_midpoint (a:=16678035528) (b:=16681151467) (c:=16684032000) (lo:=741631911) (mid:=741763929) (hi:=741886310) (u:=132018) (v:=122381) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679608320=741698416 :=
  positive_midpoint (a:=16678035528) (b:=16679608320) (c:=16681151467) (lo:=741631911) (mid:=741698416) (hi:=741763929) (u:=66505) (v:=65513) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678871040=741667079 :=
  positive_midpoint (a:=16678035528) (b:=16678871040) (c:=16679608320) (lo:=741631911) (mid:=741667079) (hi:=741698416) (u:=35168) (v:=31337) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678502400=741651533 :=
  positive_midpoint (a:=16678035528) (b:=16678502400) (c:=16678871040) (lo:=741631911) (mid:=741651533) (hi:=741667079) (u:=19622) (v:=15546) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678256640=741641189 :=
  positive_midpoint (a:=16678035528) (b:=16678256640) (c:=16678502400) (lo:=741631911) (mid:=741641189) (hi:=741651533) (u:=9278) (v:=10344) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678133760=741636058 :=
  positive_midpoint (a:=16678035528) (b:=16678133760) (c:=16678256640) (lo:=741631911) (mid:=741636058) (hi:=741641189) (u:=4147) (v:=5131) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678379520=741646360 :=
  positive_midpoint (a:=16678256640) (b:=16678379520) (c:=16678502400) (lo:=741641189) (mid:=741646360) (hi:=741651533) (u:=5171) (v:=5173) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678748160=741661889 :=
  positive_midpoint (a:=16678502400) (b:=16678748160) (c:=16678871040) (lo:=741651533) (mid:=741661889) (hi:=741667079) (u:=10356) (v:=5190) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678625280=741656750 :=
  positive_midpoint (a:=16678502400) (b:=16678625280) (c:=16678748160) (lo:=741651533) (mid:=741656750) (hi:=741661889) (u:=5217) (v:=5139) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678870040=741667032 :=
  positive_midpoint (a:=16678748160) (b:=16678870040) (c:=16678871040) (lo:=741661889) (mid:=741667032) (hi:=741667079) (u:=5143) (v:=47) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679239680=741682644 :=
  positive_midpoint (a:=16678871040) (b:=16679239680) (c:=16679608320) (lo:=741667079) (mid:=741682644) (hi:=741698416) (u:=15565) (v:=15772) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679116800=741677485 :=
  positive_midpoint (a:=16678871040) (b:=16679116800) (c:=16679239680) (lo:=741667079) (mid:=741677485) (hi:=741682644) (u:=10406) (v:=5159) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16678993920=741672296 :=
  positive_midpoint (a:=16678871040) (b:=16678993920) (c:=16679116800) (lo:=741667079) (mid:=741672296) (hi:=741677485) (u:=5217) (v:=5189) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679148230=741678781 :=
  positive_midpoint (a:=16679116800) (b:=16679148230) (c:=16679239680) (lo:=741677485) (mid:=741678781) (hi:=741682644) (u:=1296) (v:=3863) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679485440=741693153 :=
  positive_midpoint (a:=16679239680) (b:=16679485440) (c:=16679608320) (lo:=741682644) (mid:=741693153) (hi:=741698416) (u:=10509) (v:=5263) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679362560=741687905 :=
  positive_midpoint (a:=16679239680) (b:=16679362560) (c:=16679485440) (lo:=741682644) (mid:=741687905) (hi:=741693153) (u:=5261) (v:=5248) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679537710=741695401 :=
  positive_midpoint (a:=16679485440) (b:=16679537710) (c:=16679608320) (lo:=741693153) (mid:=741695401) (hi:=741698416) (u:=2248) (v:=3015) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680345600=741729591 :=
  positive_midpoint (a:=16679608320) (b:=16680345600) (c:=16681151467) (lo:=741698416) (mid:=741729591) (hi:=741763929) (u:=31175) (v:=34338) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680038498=741716640 :=
  positive_midpoint (a:=16679608320) (b:=16680038498) (c:=16680345600) (lo:=741698416) (mid:=741716640) (hi:=741729591) (u:=18224) (v:=12951) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679854080=741708817 :=
  positive_midpoint (a:=16679608320) (b:=16679854080) (c:=16680038498) (lo:=741698416) (mid:=741708817) (hi:=741716640) (u:=10401) (v:=7823) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679731200=741703654 :=
  positive_midpoint (a:=16679608320) (b:=16679731200) (c:=16679854080) (lo:=741698416) (mid:=741703654) (hi:=741708817) (u:=5238) (v:=5163) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16679976960=741713981 :=
  positive_midpoint (a:=16679854080) (b:=16679976960) (c:=16680038498) (lo:=741708817) (mid:=741713981) (hi:=741716640) (u:=5164) (v:=2659) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680205434=741723730 :=
  positive_midpoint (a:=16680038498) (b:=16680205434) (c:=16680345600) (lo:=741716640) (mid:=741723730) (hi:=741729591) (u:=7090) (v:=5861) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680099840=741719281 :=
  positive_midpoint (a:=16680038498) (b:=16680099840) (c:=16680205434) (lo:=741716640) (mid:=741719281) (hi:=741723730) (u:=2641) (v:=4449) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680222720=741724461 :=
  positive_midpoint (a:=16680205434) (b:=16680222720) (c:=16680345600) (lo:=741723730) (mid:=741724461) (hi:=741729591) (u:=731) (v:=5130) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680817561=741749747 :=
  positive_midpoint (a:=16680345600) (b:=16680817561) (c:=16681151467) (lo:=741729591) (mid:=741749747) (hi:=741763929) (u:=20156) (v:=14182) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680591360=741740062 :=
  positive_midpoint (a:=16680345600) (b:=16680591360) (c:=16680817561) (lo:=741729591) (mid:=741740062) (hi:=741749747) (u:=10471) (v:=9685) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680468480=741734847 :=
  positive_midpoint (a:=16680345600) (b:=16680468480) (c:=16680591360) (lo:=741729591) (mid:=741734847) (hi:=741740062) (u:=5256) (v:=5215) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680714240=741745386 :=
  positive_midpoint (a:=16680591360) (b:=16680714240) (c:=16680817561) (lo:=741740062) (mid:=741745386) (hi:=741749747) (u:=5324) (v:=4361) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680960000=741755745 :=
  positive_midpoint (a:=16680817561) (b:=16680960000) (c:=16681151467) (lo:=741749747) (mid:=741755745) (hi:=741763929) (u:=5998) (v:=8184) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16680837120=741750573 :=
  positive_midpoint (a:=16680817561) (b:=16680837120) (c:=16680960000) (lo:=741749747) (mid:=741750573) (hi:=741755745) (u:=826) (v:=5172) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681082880=741760965 :=
  positive_midpoint (a:=16680960000) (b:=16681082880) (c:=16681151467) (lo:=741755745) (mid:=741760965) (hi:=741763929) (u:=5220) (v:=2964) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682803200=741834101 :=
  positive_midpoint (a:=16681151467) (b:=16682803200) (c:=16684032000) (lo:=741763929) (mid:=741834101) (hi:=741886310) (u:=70172) (v:=52209) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681943040=741797516 :=
  positive_midpoint (a:=16681151467) (b:=16681943040) (c:=16682803200) (lo:=741763929) (mid:=741797516) (hi:=741834101) (u:=33587) (v:=36585) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681451520=741776635 :=
  positive_midpoint (a:=16681151467) (b:=16681451520) (c:=16681943040) (lo:=741763929) (mid:=741776635) (hi:=741797516) (u:=12706) (v:=20881) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681207119=741766274 :=
  positive_midpoint (a:=16681151467) (b:=16681207119) (c:=16681451520) (lo:=741763929) (mid:=741766274) (hi:=741776635) (u:=2345) (v:=10361) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681205760=741766213 :=
  positive_midpoint (a:=16681151467) (b:=16681205760) (c:=16681207119) (lo:=741763929) (mid:=741766213) (hi:=741766274) (u:=2284) (v:=61) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681328640=741771455 :=
  positive_midpoint (a:=16681207119) (b:=16681328640) (c:=16681451520) (lo:=741766274) (mid:=741771455) (hi:=741776635) (u:=5181) (v:=5180) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681697280=741787011 :=
  positive_midpoint (a:=16681451520) (b:=16681697280) (c:=16681943040) (lo:=741776635) (mid:=741787011) (hi:=741797516) (u:=10376) (v:=10505) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681574400=741781775 :=
  positive_midpoint (a:=16681451520) (b:=16681574400) (c:=16681697280) (lo:=741776635) (mid:=741781775) (hi:=741787011) (u:=5140) (v:=5236) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16681820160=741792306 :=
  positive_midpoint (a:=16681697280) (b:=16681820160) (c:=16681943040) (lo:=741787011) (mid:=741792306) (hi:=741797516) (u:=5295) (v:=5210) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682434560=741818390 :=
  positive_midpoint (a:=16681943040) (b:=16682434560) (c:=16682803200) (lo:=741797516) (mid:=741818390) (hi:=741834101) (u:=20874) (v:=15711) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682188800=741807991 :=
  positive_midpoint (a:=16681943040) (b:=16682188800) (c:=16682434560) (lo:=741797516) (mid:=741807991) (hi:=741818390) (u:=10475) (v:=10399) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682065920=741802787 :=
  positive_midpoint (a:=16681943040) (b:=16682065920) (c:=16682188800) (lo:=741797516) (mid:=741802787) (hi:=741807991) (u:=5271) (v:=5204) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682311680=741813246 :=
  positive_midpoint (a:=16682188800) (b:=16682311680) (c:=16682434560) (lo:=741807991) (mid:=741813246) (hi:=741818390) (u:=5255) (v:=5144) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682557440=741823666 :=
  positive_midpoint (a:=16682434560) (b:=16682557440) (c:=16682803200) (lo:=741818390) (mid:=741823666) (hi:=741834101) (u:=5276) (v:=10435) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682542887=741823060 :=
  positive_midpoint (a:=16682434560) (b:=16682542887) (c:=16682557440) (lo:=741818390) (mid:=741823060) (hi:=741823666) (u:=4670) (v:=606) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682680320=741828883 :=
  positive_midpoint (a:=16682557440) (b:=16682680320) (c:=16682803200) (lo:=741823666) (mid:=741828883) (hi:=741834101) (u:=5217) (v:=5218) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683377851=741858434 :=
  positive_midpoint (a:=16682803200) (b:=16683377851) (c:=16684032000) (lo:=741834101) (mid:=741858434) (hi:=741886310) (u:=24333) (v:=27876) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683048960=741844535 :=
  positive_midpoint (a:=16682803200) (b:=16683048960) (c:=16683377851) (lo:=741834101) (mid:=741844535) (hi:=741858434) (u:=10434) (v:=13899) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682926080=741839277 :=
  positive_midpoint (a:=16682803200) (b:=16682926080) (c:=16683048960) (lo:=741834101) (mid:=741839277) (hi:=741844535) (u:=5176) (v:=5258) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682821199=741834855 :=
  positive_midpoint (a:=16682803200) (b:=16682821199) (c:=16682926080) (lo:=741834101) (mid:=741834855) (hi:=741839277) (u:=754) (v:=4422) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16682988191=741841926 :=
  positive_midpoint (a:=16682926080) (b:=16682988191) (c:=16683048960) (lo:=741839277) (mid:=741841926) (hi:=741844535) (u:=2649) (v:=2609) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683171840=741849693 :=
  positive_midpoint (a:=16683048960) (b:=16683171840) (c:=16683377851) (lo:=741844535) (mid:=741849693) (hi:=741858434) (u:=5158) (v:=8741) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683155186=741848972 :=
  positive_midpoint (a:=16683048960) (b:=16683155186) (c:=16683171840) (lo:=741844535) (mid:=741848972) (hi:=741849693) (u:=4437) (v:=721) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683294720=741854926 :=
  positive_midpoint (a:=16683171840) (b:=16683294720) (c:=16683377851) (lo:=741849693) (mid:=741854926) (hi:=741858434) (u:=5233) (v:=3508) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683711859=741872725 :=
  positive_midpoint (a:=16683377851) (b:=16683711859) (c:=16684032000) (lo:=741858434) (mid:=741872725) (hi:=741886310) (u:=14291) (v:=13585) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683540480=741865340 :=
  positive_midpoint (a:=16683377851) (b:=16683540480) (c:=16683711859) (lo:=741858434) (mid:=741865340) (hi:=741872725) (u:=6906) (v:=7385) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683417600=741860157 :=
  positive_midpoint (a:=16683377851) (b:=16683417600) (c:=16683540480) (lo:=741858434) (mid:=741860157) (hi:=741865340) (u:=1723) (v:=5183) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683663360=741870662 :=
  positive_midpoint (a:=16683540480) (b:=16683663360) (c:=16683711859) (lo:=741865340) (mid:=741870662) (hi:=741872725) (u:=5322) (v:=2063) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683823199=741877466 :=
  positive_midpoint (a:=16683711859) (b:=16683823199) (c:=16684032000) (lo:=741872725) (mid:=741877466) (hi:=741886310) (u:=4741) (v:=8844) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683786240=741875909 :=
  positive_midpoint (a:=16683711859) (b:=16683786240) (c:=16683823199) (lo:=741872725) (mid:=741875909) (hi:=741877466) (u:=3184) (v:=1557) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16683909120=741881154 :=
  positive_midpoint (a:=16683823199) (b:=16683909120) (c:=16684032000) (lo:=741877466) (mid:=741881154) (hi:=741886310) (u:=3688) (v:=5156) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank599591FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16678035527:ℕ).primeCounting=741631911 := c448 h0 h1
theorem rank599561FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16678870039:ℕ).primeCounting=741667032 := c455 h0 h1
theorem rank599551FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16679148229:ℕ).primeCounting=741678781 := c459 h0 h1
theorem rank599537FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16679537709:ℕ).primeCounting=741695401 := c463 h0 h1
theorem rank599519FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16680038497:ℕ).primeCounting=741716640 := c468 h0 h1
theorem rank599513FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16680205433:ℕ).primeCounting=741723730 := c470 h0 h1
theorem rank599491FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16680817560:ℕ).primeCounting=741749747 := c476 h0 h1
theorem rank599479FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16681151466:ℕ).primeCounting=741763929 := c480 h0 h1
theorem rank599477FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16681207118:ℕ).primeCounting=741766274 := c482 h0 h1
theorem rank599429FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16682542886:ℕ).primeCounting=741823060 := c493 h0 h1
theorem rank599419FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16682821198:ℕ).primeCounting=741834855 := c497 h0 h1
theorem rank599413FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16682988190:ℕ).primeCounting=741841926 := c499 h0 h1
theorem rank599407FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16683155185:ℕ).primeCounting=741848972 := c501 h0 h1
theorem rank599399FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16683377850:ℕ).primeCounting=741858434 := c504 h0 h1
theorem rank599387FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16683711858:ℕ).primeCounting=741872725 := c508 h0 h1
theorem rank599383FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16683823198:ℕ).primeCounting=741877466 := c510 h0 h1
end ConfirmedCensus16637091840To17140408320
