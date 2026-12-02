module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c480 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251714560=1144212123 :=
  positive_midpoint (a:=26248303704) (b:=26251714560) (c:=26255155200) (lo:=1144070325) (mid:=1144212123) (hi:=1144355502) (u:=141798) (v:=143379) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249994240=1144140465 :=
  positive_midpoint (a:=26248303704) (b:=26249994240) (c:=26251714560) (lo:=1144070325) (mid:=1144140465) (hi:=1144212123) (u:=70140) (v:=71658) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249134080=1144104736 :=
  positive_midpoint (a:=26248303704) (b:=26249134080) (c:=26249994240) (lo:=1144070325) (mid:=1144104736) (hi:=1144140465) (u:=34411) (v:=35729) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248717094=1144087413 :=
  positive_midpoint (a:=26248303704) (b:=26248717094) (c:=26249134080) (lo:=1144070325) (mid:=1144087413) (hi:=1144104736) (u:=17088) (v:=17323) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248519680=1144079288 :=
  positive_midpoint (a:=26248303704) (b:=26248519680) (c:=26248717094) (lo:=1144070325) (mid:=1144079288) (hi:=1144087413) (u:=8963) (v:=8125) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248396800=1144074188 :=
  positive_midpoint (a:=26248303704) (b:=26248396800) (c:=26248519680) (lo:=1144070325) (mid:=1144074188) (hi:=1144079288) (u:=3863) (v:=5100) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248642560=1144084319 :=
  positive_midpoint (a:=26248519680) (b:=26248642560) (c:=26248717094) (lo:=1144079288) (mid:=1144084319) (hi:=1144087413) (u:=5031) (v:=3094) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248888320=1144094453 :=
  positive_midpoint (a:=26248717094) (b:=26248888320) (c:=26249134080) (lo:=1144087413) (mid:=1144094453) (hi:=1144104736) (u:=7040) (v:=10283) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248765440=1144089396 :=
  positive_midpoint (a:=26248717094) (b:=26248765440) (c:=26248888320) (lo:=1144087413) (mid:=1144089396) (hi:=1144094453) (u:=1983) (v:=5057) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249011200=1144099530 :=
  positive_midpoint (a:=26248888320) (b:=26249011200) (c:=26249134080) (lo:=1144094453) (mid:=1144099530) (hi:=1144104736) (u:=5077) (v:=5206) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249625600=1144125272 :=
  positive_midpoint (a:=26249134080) (b:=26249625600) (c:=26249994240) (lo:=1144104736) (mid:=1144125272) (hi:=1144140465) (u:=20536) (v:=15193) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249379840=1144115053 :=
  positive_midpoint (a:=26249134080) (b:=26249379840) (c:=26249625600) (lo:=1144104736) (mid:=1144115053) (hi:=1144125272) (u:=10317) (v:=10219) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249256960=1144109874 :=
  positive_midpoint (a:=26249134080) (b:=26249256960) (c:=26249379840) (lo:=1144104736) (mid:=1144109874) (hi:=1144115053) (u:=5138) (v:=5179) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249502720=1144120204 :=
  positive_midpoint (a:=26249379840) (b:=26249502720) (c:=26249625600) (lo:=1144115053) (mid:=1144120204) (hi:=1144125272) (u:=5151) (v:=5068) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249748480=1144130387 :=
  positive_midpoint (a:=26249625600) (b:=26249748480) (c:=26249994240) (lo:=1144125272) (mid:=1144130387) (hi:=1144140465) (u:=5115) (v:=10078) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249681723=1144127610 :=
  positive_midpoint (a:=26249625600) (b:=26249681723) (c:=26249748480) (lo:=1144125272) (mid:=1144127610) (hi:=1144130387) (u:=2338) (v:=2777) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26249871360=1144135426 :=
  positive_midpoint (a:=26249748480) (b:=26249871360) (c:=26249994240) (lo:=1144130387) (mid:=1144135426) (hi:=1144140465) (u:=5039) (v:=5039) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250854400=1144176338 :=
  positive_midpoint (a:=26249994240) (b:=26250854400) (c:=26251714560) (lo:=1144140465) (mid:=1144176338) (hi:=1144212123) (u:=35873) (v:=35785) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250362880=1144155786 :=
  positive_midpoint (a:=26249994240) (b:=26250362880) (c:=26250854400) (lo:=1144140465) (mid:=1144155786) (hi:=1144176338) (u:=15321) (v:=20552) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250117120=1144145580 :=
  positive_midpoint (a:=26249994240) (b:=26250117120) (c:=26250362880) (lo:=1144140465) (mid:=1144145580) (hi:=1144155786) (u:=5115) (v:=10206) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250095157=1144144667 :=
  positive_midpoint (a:=26249994240) (b:=26250095157) (c:=26250117120) (lo:=1144140465) (mid:=1144144667) (hi:=1144145580) (u:=4202) (v:=913) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250240000=1144150695 :=
  positive_midpoint (a:=26250117120) (b:=26250240000) (c:=26250362880) (lo:=1144145580) (mid:=1144150695) (hi:=1144155786) (u:=5115) (v:=5091) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250608640=1144166025 :=
  positive_midpoint (a:=26250362880) (b:=26250608640) (c:=26250854400) (lo:=1144155786) (mid:=1144166025) (hi:=1144176338) (u:=10239) (v:=10313) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250485760=1144160897 :=
  positive_midpoint (a:=26250362880) (b:=26250485760) (c:=26250608640) (lo:=1144155786) (mid:=1144160897) (hi:=1144166025) (u:=5111) (v:=5128) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250731520=1144171149 :=
  positive_midpoint (a:=26250608640) (b:=26250731520) (c:=26250854400) (lo:=1144166025) (mid:=1144171149) (hi:=1144176338) (u:=5124) (v:=5189) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251345920=1144196756 :=
  positive_midpoint (a:=26250854400) (b:=26251345920) (c:=26251714560) (lo:=1144176338) (mid:=1144196756) (hi:=1144212123) (u:=20418) (v:=15367) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251100160=1144186564 :=
  positive_midpoint (a:=26250854400) (b:=26251100160) (c:=26251345920) (lo:=1144176338) (mid:=1144186564) (hi:=1144196756) (u:=10226) (v:=10192) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26250977280=1144181489 :=
  positive_midpoint (a:=26250854400) (b:=26250977280) (c:=26251100160) (lo:=1144176338) (mid:=1144181489) (hi:=1144186564) (u:=5151) (v:=5075) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251223040=1144191664 :=
  positive_midpoint (a:=26251100160) (b:=26251223040) (c:=26251345920) (lo:=1144186564) (mid:=1144191664) (hi:=1144196756) (u:=5100) (v:=5092) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251591680=1144207055 :=
  positive_midpoint (a:=26251345920) (b:=26251591680) (c:=26251714560) (lo:=1144196756) (mid:=1144207055) (hi:=1144212123) (u:=10299) (v:=5068) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251468800=1144201959 :=
  positive_midpoint (a:=26251345920) (b:=26251468800) (c:=26251591680) (lo:=1144196756) (mid:=1144201959) (hi:=1144207055) (u:=5203) (v:=5096) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251611193=1144207835 :=
  positive_midpoint (a:=26251591680) (b:=26251611193) (c:=26251714560) (lo:=1144207055) (mid:=1144207835) (hi:=1144212123) (u:=780) (v:=4288) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253434880=1144283933 :=
  positive_midpoint (a:=26251714560) (b:=26253434880) (c:=26255155200) (lo:=1144212123) (mid:=1144283933) (hi:=1144355502) (u:=71810) (v:=71569) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252574720=1144248042 :=
  positive_midpoint (a:=26251714560) (b:=26252574720) (c:=26253434880) (lo:=1144212123) (mid:=1144248042) (hi:=1144283933) (u:=35919) (v:=35891) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252206080=1144232681 :=
  positive_midpoint (a:=26251714560) (b:=26252206080) (c:=26252574720) (lo:=1144212123) (mid:=1144232681) (hi:=1144248042) (u:=20558) (v:=15361) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251960320=1144222490 :=
  positive_midpoint (a:=26251714560) (b:=26251960320) (c:=26252206080) (lo:=1144212123) (mid:=1144222490) (hi:=1144232681) (u:=10367) (v:=10191) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26251837440=1144217392 :=
  positive_midpoint (a:=26251714560) (b:=26251837440) (c:=26251960320) (lo:=1144212123) (mid:=1144217392) (hi:=1144222490) (u:=5269) (v:=5098) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252083200=1144227597 :=
  positive_midpoint (a:=26251960320) (b:=26252083200) (c:=26252206080) (lo:=1144222490) (mid:=1144227597) (hi:=1144232681) (u:=5107) (v:=5084) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252438196=1144242251 :=
  positive_midpoint (a:=26252206080) (b:=26252438196) (c:=26252574720) (lo:=1144232681) (mid:=1144242251) (hi:=1144248042) (u:=9570) (v:=5791) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252328960=1144237782 :=
  positive_midpoint (a:=26252206080) (b:=26252328960) (c:=26252438196) (lo:=1144232681) (mid:=1144237782) (hi:=1144242251) (u:=5101) (v:=4469) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252451840=1144242849 :=
  positive_midpoint (a:=26252438196) (b:=26252451840) (c:=26252574720) (lo:=1144242251) (mid:=1144242849) (hi:=1144248042) (u:=598) (v:=5193) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252989560=1144265399 :=
  positive_midpoint (a:=26252574720) (b:=26252989560) (c:=26253434880) (lo:=1144248042) (mid:=1144265399) (hi:=1144283933) (u:=17357) (v:=18534) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252820480=1144258267 :=
  positive_midpoint (a:=26252574720) (b:=26252820480) (c:=26252989560) (lo:=1144248042) (mid:=1144258267) (hi:=1144265399) (u:=10225) (v:=7132) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252697600=1144253195 :=
  positive_midpoint (a:=26252574720) (b:=26252697600) (c:=26252820480) (lo:=1144248042) (mid:=1144253195) (hi:=1144258267) (u:=5153) (v:=5072) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26252943360=1144263470 :=
  positive_midpoint (a:=26252820480) (b:=26252943360) (c:=26252989560) (lo:=1144258267) (mid:=1144263470) (hi:=1144265399) (u:=5203) (v:=1929) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253189120=1144273665 :=
  positive_midpoint (a:=26252989560) (b:=26253189120) (c:=26253434880) (lo:=1144265399) (mid:=1144273665) (hi:=1144283933) (u:=8266) (v:=10268) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253066240=1144268602 :=
  positive_midpoint (a:=26252989560) (b:=26253066240) (c:=26253189120) (lo:=1144265399) (mid:=1144268602) (hi:=1144273665) (u:=3203) (v:=5063) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253312000=1144278819 :=
  positive_midpoint (a:=26253189120) (b:=26253312000) (c:=26253434880) (lo:=1144273665) (mid:=1144278819) (hi:=1144283933) (u:=5154) (v:=5114) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254417920=1144324833 :=
  positive_midpoint (a:=26253434880) (b:=26254417920) (c:=26255155200) (lo:=1144283933) (mid:=1144324833) (hi:=1144355502) (u:=40900) (v:=30669) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253926400=1144304363 :=
  positive_midpoint (a:=26253434880) (b:=26253926400) (c:=26254417920) (lo:=1144283933) (mid:=1144304363) (hi:=1144324833) (u:=20430) (v:=20470) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253680640=1144294124 :=
  positive_midpoint (a:=26253434880) (b:=26253680640) (c:=26253926400) (lo:=1144283933) (mid:=1144294124) (hi:=1144304363) (u:=10191) (v:=10239) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253557760=1144289039 :=
  positive_midpoint (a:=26253434880) (b:=26253557760) (c:=26253680640) (lo:=1144283933) (mid:=1144289039) (hi:=1144294124) (u:=5106) (v:=5085) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26253803520=1144299259 :=
  positive_midpoint (a:=26253680640) (b:=26253803520) (c:=26253926400) (lo:=1144294124) (mid:=1144299259) (hi:=1144304363) (u:=5135) (v:=5104) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254172160=1144314684 :=
  positive_midpoint (a:=26253926400) (b:=26254172160) (c:=26254417920) (lo:=1144304363) (mid:=1144314684) (hi:=1144324833) (u:=10321) (v:=10149) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254049280=1144309544 :=
  positive_midpoint (a:=26253926400) (b:=26254049280) (c:=26254172160) (lo:=1144304363) (mid:=1144309544) (hi:=1144314684) (u:=5181) (v:=5140) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254295040=1144319723 :=
  positive_midpoint (a:=26254172160) (b:=26254295040) (c:=26254417920) (lo:=1144314684) (mid:=1144319723) (hi:=1144324833) (u:=5039) (v:=5110) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254909440=1144345180 :=
  positive_midpoint (a:=26254417920) (b:=26254909440) (c:=26255155200) (lo:=1144324833) (mid:=1144345180) (hi:=1144355502) (u:=20347) (v:=10322) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254663680=1144335076 :=
  positive_midpoint (a:=26254417920) (b:=26254663680) (c:=26254909440) (lo:=1144324833) (mid:=1144335076) (hi:=1144345180) (u:=10243) (v:=10104) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254540800=1144329971 :=
  positive_midpoint (a:=26254417920) (b:=26254540800) (c:=26254663680) (lo:=1144324833) (mid:=1144329971) (hi:=1144335076) (u:=5138) (v:=5105) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254786560=1144340095 :=
  positive_midpoint (a:=26254663680) (b:=26254786560) (c:=26254909440) (lo:=1144335076) (mid:=1144340095) (hi:=1144345180) (u:=5019) (v:=5085) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255032320=1144350336 :=
  positive_midpoint (a:=26254909440) (b:=26255032320) (c:=26255155200) (lo:=1144345180) (mid:=1144350336) (hi:=1144355502) (u:=5156) (v:=5166) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26254919516=1144345590 :=
  positive_midpoint (a:=26254909440) (b:=26254919516) (c:=26255032320) (lo:=1144345180) (mid:=1144345590) (hi:=1144350336) (u:=410) (v:=4746) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255057381=1144351414 :=
  positive_midpoint (a:=26255032320) (b:=26255057381) (c:=26255155200) (lo:=1144350336) (mid:=1144351414) (hi:=1144355502) (u:=1078) (v:=4088) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank380977FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26248303703:ℕ).primeCounting=1144070325 := c448 h0 h1
theorem rank380971FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26248717093:ℕ).primeCounting=1144087413 := c452 h0 h1
theorem rank380957FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26249681722:ℕ).primeCounting=1144127610 := c461 h0 h1
theorem rank380951FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26250095156:ℕ).primeCounting=1144144667 := c465 h0 h1
theorem rank380929FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26251611192:ℕ).primeCounting=1144207835 := c479 h0 h1
theorem rank380917FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26252438195:ℕ).primeCounting=1144242251 := c486 h0 h1
theorem rank380909FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26252989559:ℕ).primeCounting=1144265399 := c492 h0 h1
theorem rank380881FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26254919515:ℕ).primeCounting=1144345590 := c509 h0 h1
theorem rank380879FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26255057380:ℕ).primeCounting=1144351414 := c511 h0 h1
end ConfirmedCensus26200104960To26703421440
