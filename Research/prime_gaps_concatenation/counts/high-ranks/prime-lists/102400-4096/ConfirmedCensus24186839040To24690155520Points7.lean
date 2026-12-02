module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24186839040To24690155520Boundaries
import ConfirmedCensus24186839040To24690155520Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24186839040To24690155520
theorem c480 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238325760=1060155867 :=
  positive_midpoint (a:=24235130880) (b:=24238325760) (c:=24241889280) (lo:=1060022481) (mid:=1060155867) (hi:=1060305060) (u:=133386) (v:=149193) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236728320=1060089049 :=
  positive_midpoint (a:=24235130880) (b:=24236728320) (c:=24238325760) (lo:=1060022481) (mid:=1060089049) (hi:=1060155867) (u:=66568) (v:=66818) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235991040=1060058284 :=
  positive_midpoint (a:=24235130880) (b:=24235991040) (c:=24236728320) (lo:=1060022481) (mid:=1060058284) (hi:=1060089049) (u:=35803) (v:=30765) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235499520=1060037784 :=
  positive_midpoint (a:=24235130880) (b:=24235499520) (c:=24235991040) (lo:=1060022481) (mid:=1060037784) (hi:=1060058284) (u:=15303) (v:=20500) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235376640=1060032663 :=
  positive_midpoint (a:=24235130880) (b:=24235376640) (c:=24235499520) (lo:=1060022481) (mid:=1060032663) (hi:=1060037784) (u:=10182) (v:=5121) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235253760=1060027614 :=
  positive_midpoint (a:=24235130880) (b:=24235253760) (c:=24235376640) (lo:=1060022481) (mid:=1060027614) (hi:=1060032663) (u:=5133) (v:=5049) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235432688=1060034982 :=
  positive_midpoint (a:=24235376640) (b:=24235432688) (c:=24235499520) (lo:=1060032663) (mid:=1060034982) (hi:=1060037784) (u:=2319) (v:=2802) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235745280=1060048099 :=
  positive_midpoint (a:=24235499520) (b:=24235745280) (c:=24235991040) (lo:=1060037784) (mid:=1060048099) (hi:=1060058284) (u:=10315) (v:=10185) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235622400=1060042931 :=
  positive_midpoint (a:=24235499520) (b:=24235622400) (c:=24235745280) (lo:=1060037784) (mid:=1060042931) (hi:=1060048099) (u:=5147) (v:=5168) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235868160=1060053156 :=
  positive_midpoint (a:=24235745280) (b:=24235868160) (c:=24235991040) (lo:=1060048099) (mid:=1060053156) (hi:=1060058284) (u:=5057) (v:=5128) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236359680=1060073652 :=
  positive_midpoint (a:=24235991040) (b:=24236359680) (c:=24236728320) (lo:=1060058284) (mid:=1060073652) (hi:=1060089049) (u:=15368) (v:=15397) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236113920=1060063412 :=
  positive_midpoint (a:=24235991040) (b:=24236113920) (c:=24236359680) (lo:=1060058284) (mid:=1060063412) (hi:=1060073652) (u:=5128) (v:=10240) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236020058=1060059497 :=
  positive_midpoint (a:=24235991040) (b:=24236020058) (c:=24236113920) (lo:=1060058284) (mid:=1060059497) (hi:=1060063412) (u:=1213) (v:=3915) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236236800=1060068541 :=
  positive_midpoint (a:=24236113920) (b:=24236236800) (c:=24236359680) (lo:=1060063412) (mid:=1060068541) (hi:=1060073652) (u:=5129) (v:=5111) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236482560=1060078807 :=
  positive_midpoint (a:=24236359680) (b:=24236482560) (c:=24236728320) (lo:=1060073652) (mid:=1060078807) (hi:=1060089049) (u:=5155) (v:=10242) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236372494=1060074156 :=
  positive_midpoint (a:=24236359680) (b:=24236372494) (c:=24236482560) (lo:=1060073652) (mid:=1060074156) (hi:=1060078807) (u:=504) (v:=4651) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236605440=1060083896 :=
  positive_midpoint (a:=24236482560) (b:=24236605440) (c:=24236728320) (lo:=1060078807) (mid:=1060083896) (hi:=1060089049) (u:=5089) (v:=5153) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237465600=1060119827 :=
  positive_midpoint (a:=24236728320) (b:=24237465600) (c:=24238325760) (lo:=1060089049) (mid:=1060119827) (hi:=1060155867) (u:=30778) (v:=36040) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237096960=1060104421 :=
  positive_midpoint (a:=24236728320) (b:=24237096960) (c:=24237465600) (lo:=1060089049) (mid:=1060104421) (hi:=1060119827) (u:=15372) (v:=15406) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236974080=1060099313 :=
  positive_midpoint (a:=24236728320) (b:=24236974080) (c:=24237096960) (lo:=1060089049) (mid:=1060099313) (hi:=1060104421) (u:=10264) (v:=5108) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24236851200=1060094188 :=
  positive_midpoint (a:=24236728320) (b:=24236851200) (c:=24236974080) (lo:=1060089049) (mid:=1060094188) (hi:=1060099313) (u:=5139) (v:=5125) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237077397=1060103615 :=
  positive_midpoint (a:=24236974080) (b:=24237077397) (c:=24237096960) (lo:=1060099313) (mid:=1060103615) (hi:=1060104421) (u:=4302) (v:=806) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237219840=1060109521 :=
  positive_midpoint (a:=24237096960) (b:=24237219840) (c:=24237465600) (lo:=1060104421) (mid:=1060109521) (hi:=1060119827) (u:=5100) (v:=10306) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237194885=1060108504 :=
  positive_midpoint (a:=24237096960) (b:=24237194885) (c:=24237219840) (lo:=1060104421) (mid:=1060108504) (hi:=1060109521) (u:=4083) (v:=1017) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237342720=1060114671 :=
  positive_midpoint (a:=24237219840) (b:=24237342720) (c:=24237465600) (lo:=1060109521) (mid:=1060114671) (hi:=1060119827) (u:=5150) (v:=5156) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237957120=1060140314 :=
  positive_midpoint (a:=24237465600) (b:=24237957120) (c:=24238325760) (lo:=1060119827) (mid:=1060140314) (hi:=1060155867) (u:=20487) (v:=15553) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237711360=1060130062 :=
  positive_midpoint (a:=24237465600) (b:=24237711360) (c:=24237957120) (lo:=1060119827) (mid:=1060130062) (hi:=1060140314) (u:=10235) (v:=10252) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237588480=1060124991 :=
  positive_midpoint (a:=24237465600) (b:=24237588480) (c:=24237711360) (lo:=1060119827) (mid:=1060124991) (hi:=1060130062) (u:=5164) (v:=5071) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24237834240=1060135158 :=
  positive_midpoint (a:=24237711360) (b:=24237834240) (c:=24237957120) (lo:=1060130062) (mid:=1060135158) (hi:=1060140314) (u:=5096) (v:=5156) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238202880=1060150714 :=
  positive_midpoint (a:=24237957120) (b:=24238202880) (c:=24238325760) (lo:=1060140314) (mid:=1060150714) (hi:=1060155867) (u:=10400) (v:=5153) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238080000=1060145488 :=
  positive_midpoint (a:=24237957120) (b:=24238080000) (c:=24238202880) (lo:=1060140314) (mid:=1060145488) (hi:=1060150714) (u:=5174) (v:=5226) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238252326=1060152796 :=
  positive_midpoint (a:=24238202880) (b:=24238252326) (c:=24238325760) (lo:=1060150714) (mid:=1060152796) (hi:=1060155867) (u:=2082) (v:=3071) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240046080=1060227851 :=
  positive_midpoint (a:=24238325760) (b:=24240046080) (c:=24241889280) (lo:=1060155867) (mid:=1060227851) (hi:=1060305060) (u:=71984) (v:=77209) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239063040=1060186682 :=
  positive_midpoint (a:=24238325760) (b:=24239063040) (c:=24240046080) (lo:=1060155867) (mid:=1060186682) (hi:=1060227851) (u:=30815) (v:=41169) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238694400=1060171242 :=
  positive_midpoint (a:=24238325760) (b:=24238694400) (c:=24239063040) (lo:=1060155867) (mid:=1060171242) (hi:=1060186682) (u:=15375) (v:=15440) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238487325=1060162558 :=
  positive_midpoint (a:=24238325760) (b:=24238487325) (c:=24238694400) (lo:=1060155867) (mid:=1060162558) (hi:=1060171242) (u:=6691) (v:=8684) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238448640=1060160945 :=
  positive_midpoint (a:=24238325760) (b:=24238448640) (c:=24238487325) (lo:=1060155867) (mid:=1060160945) (hi:=1060162558) (u:=5078) (v:=1613) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238571520=1060166086 :=
  positive_midpoint (a:=24238487325) (b:=24238571520) (c:=24238694400) (lo:=1060162558) (mid:=1060166086) (hi:=1060171242) (u:=3528) (v:=5156) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238839833=1060177394 :=
  positive_midpoint (a:=24238694400) (b:=24238839833) (c:=24239063040) (lo:=1060171242) (mid:=1060177394) (hi:=1060186682) (u:=6152) (v:=9288) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238817280=1060176413 :=
  positive_midpoint (a:=24238694400) (b:=24238817280) (c:=24238839833) (lo:=1060171242) (mid:=1060176413) (hi:=1060177394) (u:=5171) (v:=981) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24238940160=1060181615 :=
  positive_midpoint (a:=24238839833) (b:=24238940160) (c:=24239063040) (lo:=1060177394) (mid:=1060181615) (hi:=1060186682) (u:=4221) (v:=5067) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239554560=1060207203 :=
  positive_midpoint (a:=24239063040) (b:=24239554560) (c:=24240046080) (lo:=1060186682) (mid:=1060207203) (hi:=1060227851) (u:=20521) (v:=20648) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239308800=1060196987 :=
  positive_midpoint (a:=24239063040) (b:=24239308800) (c:=24239554560) (lo:=1060186682) (mid:=1060196987) (hi:=1060207203) (u:=10305) (v:=10216) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239185920=1060191871 :=
  positive_midpoint (a:=24239063040) (b:=24239185920) (c:=24239308800) (lo:=1060186682) (mid:=1060191871) (hi:=1060196987) (u:=5189) (v:=5116) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239431680=1060202085 :=
  positive_midpoint (a:=24239308800) (b:=24239431680) (c:=24239554560) (lo:=1060196987) (mid:=1060202085) (hi:=1060207203) (u:=5098) (v:=5118) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239800320=1060217555 :=
  positive_midpoint (a:=24239554560) (b:=24239800320) (c:=24240046080) (lo:=1060207203) (mid:=1060217555) (hi:=1060227851) (u:=10352) (v:=10296) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239677440=1060212377 :=
  positive_midpoint (a:=24239554560) (b:=24239677440) (c:=24239800320) (lo:=1060207203) (mid:=1060212377) (hi:=1060217555) (u:=5174) (v:=5178) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24239923200=1060222736 :=
  positive_midpoint (a:=24239800320) (b:=24239923200) (c:=24240046080) (lo:=1060217555) (mid:=1060222736) (hi:=1060227851) (u:=5181) (v:=5115) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240906240=1060263896 :=
  positive_midpoint (a:=24240046080) (b:=24240906240) (c:=24241889280) (lo:=1060227851) (mid:=1060263896) (hi:=1060305060) (u:=36045) (v:=41164) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240414720=1060243278 :=
  positive_midpoint (a:=24240046080) (b:=24240414720) (c:=24240906240) (lo:=1060227851) (mid:=1060243278) (hi:=1060263896) (u:=15427) (v:=20618) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240249966=1060236370 :=
  positive_midpoint (a:=24240046080) (b:=24240249966) (c:=24240414720) (lo:=1060227851) (mid:=1060236370) (hi:=1060243278) (u:=8519) (v:=6908) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240168960=1060233040 :=
  positive_midpoint (a:=24240046080) (b:=24240168960) (c:=24240249966) (lo:=1060227851) (mid:=1060233040) (hi:=1060236370) (u:=5189) (v:=3330) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240291840=1060238099 :=
  positive_midpoint (a:=24240249966) (b:=24240291840) (c:=24240414720) (lo:=1060236370) (mid:=1060238099) (hi:=1060243278) (u:=1729) (v:=5179) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240660480=1060253711 :=
  positive_midpoint (a:=24240414720) (b:=24240660480) (c:=24240906240) (lo:=1060243278) (mid:=1060253711) (hi:=1060263896) (u:=10433) (v:=10185) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240537600=1060248469 :=
  positive_midpoint (a:=24240414720) (b:=24240537600) (c:=24240660480) (lo:=1060243278) (mid:=1060248469) (hi:=1060253711) (u:=5191) (v:=5242) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24240783360=1060258812 :=
  positive_midpoint (a:=24240660480) (b:=24240783360) (c:=24240906240) (lo:=1060253711) (mid:=1060258812) (hi:=1060263896) (u:=5101) (v:=5084) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241397760=1060284530 :=
  positive_midpoint (a:=24240906240) (b:=24241397760) (c:=24241889280) (lo:=1060263896) (mid:=1060284530) (hi:=1060305060) (u:=20634) (v:=20530) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241152000=1060274251 :=
  positive_midpoint (a:=24240906240) (b:=24241152000) (c:=24241397760) (lo:=1060263896) (mid:=1060274251) (hi:=1060284530) (u:=10355) (v:=10279) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241029120=1060269061 :=
  positive_midpoint (a:=24240906240) (b:=24241029120) (c:=24241152000) (lo:=1060263896) (mid:=1060269061) (hi:=1060274251) (u:=5165) (v:=5190) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241274880=1060279327 :=
  positive_midpoint (a:=24241152000) (b:=24241274880) (c:=24241397760) (lo:=1060274251) (mid:=1060279327) (hi:=1060284530) (u:=5076) (v:=5203) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241643520=1060294811 :=
  positive_midpoint (a:=24241397760) (b:=24241643520) (c:=24241889280) (lo:=1060284530) (mid:=1060294811) (hi:=1060305060) (u:=10281) (v:=10249) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241520640=1060289693 :=
  positive_midpoint (a:=24241397760) (b:=24241520640) (c:=24241643520) (lo:=1060284530) (mid:=1060289693) (hi:=1060294811) (u:=5163) (v:=5118) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241766400=1060299992 :=
  positive_midpoint (a:=24241643520) (b:=24241766400) (c:=24241889280) (lo:=1060294811) (mid:=1060299992) (hi:=1060305060) (u:=5181) (v:=5068) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank412619FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24235432687:ℕ).primeCounting=1060034982 := c451 h0 h1
theorem rank412609FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24236020057:ℕ).primeCounting=1060059497 := c457 h0 h1
theorem rank412603FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24236372493:ℕ).primeCounting=1060074156 := c461 h0 h1
theorem rank412591FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24237077396:ℕ).primeCounting=1060103615 := c467 h0 h1
theorem rank412589FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24237194884:ℕ).primeCounting=1060108504 := c469 h0 h1
theorem rank412571FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24238252325:ℕ).primeCounting=1060152796 := c479 h0 h1
theorem rank412567FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24238487324:ℕ).primeCounting=1060162558 := c482 h0 h1
theorem rank412561FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24238839832:ℕ).primeCounting=1060177394 := c486 h0 h1
theorem rank412537FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24240249965:ℕ).primeCounting=1060236370 := c498 h0 h1
end ConfirmedCensus24186839040To24690155520
