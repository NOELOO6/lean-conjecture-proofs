module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c480 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674941440=698960415 :=
  positive_midpoint (a:=15671746560) (b:=15674941440) (c:=15678013440) (lo:=698824301) (mid:=698960415) (hi:=699091420) (u:=136114) (v:=131005) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673098240=698881894 :=
  positive_midpoint (a:=15671746560) (b:=15673098240) (c:=15674941440) (lo:=698824301) (mid:=698881894) (hi:=698960415) (u:=57593) (v:=78521) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672483840=698855746 :=
  positive_midpoint (a:=15671746560) (b:=15672483840) (c:=15673098240) (lo:=698824301) (mid:=698855746) (hi:=698881894) (u:=31445) (v:=26148) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672115200=698840039 :=
  positive_midpoint (a:=15671746560) (b:=15672115200) (c:=15672483840) (lo:=698824301) (mid:=698840039) (hi:=698855746) (u:=15738) (v:=15707) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15671991487=698834839 :=
  positive_midpoint (a:=15671746560) (b:=15671991487) (c:=15672115200) (lo:=698824301) (mid:=698834839) (hi:=698840039) (u:=10538) (v:=5200) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15671869440=698829620 :=
  positive_midpoint (a:=15671746560) (b:=15671869440) (c:=15671991487) (lo:=698824301) (mid:=698829620) (hi:=698834839) (u:=5319) (v:=5219) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15671992320=698834875 :=
  positive_midpoint (a:=15671991487) (b:=15671992320) (c:=15672115200) (lo:=698834839) (mid:=698834875) (hi:=698840039) (u:=36) (v:=5164) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672360960=698850515 :=
  positive_midpoint (a:=15672115200) (b:=15672360960) (c:=15672483840) (lo:=698840039) (mid:=698850515) (hi:=698855746) (u:=10476) (v:=5231) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672238080=698845284 :=
  positive_midpoint (a:=15672115200) (b:=15672238080) (c:=15672360960) (lo:=698840039) (mid:=698845284) (hi:=698850515) (u:=5245) (v:=5231) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672433600=698853582 :=
  positive_midpoint (a:=15672360960) (b:=15672433600) (c:=15672483840) (lo:=698850515) (mid:=698853582) (hi:=698855746) (u:=3067) (v:=2164) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672729600=698866277 :=
  positive_midpoint (a:=15672483840) (b:=15672729600) (c:=15673098240) (lo:=698855746) (mid:=698866277) (hi:=698881894) (u:=10531) (v:=15617) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672606720=698860985 :=
  positive_midpoint (a:=15672483840) (b:=15672606720) (c:=15672729600) (lo:=698855746) (mid:=698860985) (hi:=698866277) (u:=5239) (v:=5292) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672531851=698857747 :=
  positive_midpoint (a:=15672483840) (b:=15672531851) (c:=15672606720) (lo:=698855746) (mid:=698857747) (hi:=698860985) (u:=2001) (v:=3238) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672728356=698866223 :=
  positive_midpoint (a:=15672606720) (b:=15672728356) (c:=15672729600) (lo:=698860985) (mid:=698866223) (hi:=698866277) (u:=5238) (v:=54) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672852480=698871421 :=
  positive_midpoint (a:=15672729600) (b:=15672852480) (c:=15673098240) (lo:=698866277) (mid:=698871421) (hi:=698881894) (u:=5144) (v:=10473) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672826610=698870346 :=
  positive_midpoint (a:=15672729600) (b:=15672826610) (c:=15672852480) (lo:=698866277) (mid:=698870346) (hi:=698871421) (u:=4069) (v:=1075) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15672975360=698876671 :=
  positive_midpoint (a:=15672852480) (b:=15672975360) (c:=15673098240) (lo:=698871421) (mid:=698876671) (hi:=698881894) (u:=5250) (v:=5223) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673958400=698918436 :=
  positive_midpoint (a:=15673098240) (b:=15673958400) (c:=15674941440) (lo:=698881894) (mid:=698918436) (hi:=698960415) (u:=36542) (v:=41979) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673466880=698897589 :=
  positive_midpoint (a:=15673098240) (b:=15673466880) (c:=15673958400) (lo:=698881894) (mid:=698897589) (hi:=698918436) (u:=15695) (v:=20847) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673344000=698892299 :=
  positive_midpoint (a:=15673098240) (b:=15673344000) (c:=15673466880) (lo:=698881894) (mid:=698892299) (hi:=698897589) (u:=10405) (v:=5290) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673221120=698887077 :=
  positive_midpoint (a:=15673098240) (b:=15673221120) (c:=15673344000) (lo:=698881894) (mid:=698887077) (hi:=698892299) (u:=5183) (v:=5222) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673416163=698895460 :=
  positive_midpoint (a:=15673344000) (b:=15673416163) (c:=15673466880) (lo:=698892299) (mid:=698895460) (hi:=698897589) (u:=3161) (v:=2129) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673712640=698908051 :=
  positive_midpoint (a:=15673466880) (b:=15673712640) (c:=15673958400) (lo:=698897589) (mid:=698908051) (hi:=698918436) (u:=10462) (v:=10385) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673589760=698902847 :=
  positive_midpoint (a:=15673466880) (b:=15673589760) (c:=15673712640) (lo:=698897589) (mid:=698902847) (hi:=698908051) (u:=5258) (v:=5204) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15673835520=698913153 :=
  positive_midpoint (a:=15673712640) (b:=15673835520) (c:=15673958400) (lo:=698908051) (mid:=698913153) (hi:=698918436) (u:=5102) (v:=5283) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674449920=698939419 :=
  positive_midpoint (a:=15673958400) (b:=15674449920) (c:=15674941440) (lo:=698918436) (mid:=698939419) (hi:=698960415) (u:=20983) (v:=20996) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674204160=698928932 :=
  positive_midpoint (a:=15673958400) (b:=15674204160) (c:=15674449920) (lo:=698918436) (mid:=698928932) (hi:=698939419) (u:=10496) (v:=10487) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674081280=698923664 :=
  positive_midpoint (a:=15673958400) (b:=15674081280) (c:=15674204160) (lo:=698918436) (mid:=698923664) (hi:=698928932) (u:=5228) (v:=5268) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674327040=698934248 :=
  positive_midpoint (a:=15674204160) (b:=15674327040) (c:=15674449920) (lo:=698928932) (mid:=698934248) (hi:=698939419) (u:=5316) (v:=5171) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674695680=698949840 :=
  positive_midpoint (a:=15674449920) (b:=15674695680) (c:=15674941440) (lo:=698939419) (mid:=698949840) (hi:=698960415) (u:=10421) (v:=10575) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674572800=698944590 :=
  positive_midpoint (a:=15674449920) (b:=15674572800) (c:=15674695680) (lo:=698939419) (mid:=698944590) (hi:=698949840) (u:=5171) (v:=5250) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15674818560=698955153 :=
  positive_midpoint (a:=15674695680) (b:=15674818560) (c:=15674941440) (lo:=698949840) (mid:=698955153) (hi:=698960415) (u:=5313) (v:=5262) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676416000=699023211 :=
  positive_midpoint (a:=15674941440) (b:=15676416000) (c:=15678013440) (lo:=698960415) (mid:=699023211) (hi:=699091420) (u:=62796) (v:=68209) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675627378=698989774 :=
  positive_midpoint (a:=15674941440) (b:=15675627378) (c:=15676416000) (lo:=698960415) (mid:=698989774) (hi:=699023211) (u:=29359) (v:=33437) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675432960=698981418 :=
  positive_midpoint (a:=15674941440) (b:=15675432960) (c:=15675627378) (lo:=698960415) (mid:=698981418) (hi:=698989774) (u:=21003) (v:=8356) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675187200=698970989 :=
  positive_midpoint (a:=15674941440) (b:=15675187200) (c:=15675432960) (lo:=698960415) (mid:=698970989) (hi:=698981418) (u:=10574) (v:=10429) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675064320=698965654 :=
  positive_midpoint (a:=15674941440) (b:=15675064320) (c:=15675187200) (lo:=698960415) (mid:=698965654) (hi:=698970989) (u:=5239) (v:=5335) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675310080=698976139 :=
  positive_midpoint (a:=15675187200) (b:=15675310080) (c:=15675432960) (lo:=698970989) (mid:=698976139) (hi:=698981418) (u:=5150) (v:=5279) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675529089=698985527 :=
  positive_midpoint (a:=15675432960) (b:=15675529089) (c:=15675627378) (lo:=698981418) (mid:=698985527) (hi:=698989774) (u:=4109) (v:=4247) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675479945=698983433 :=
  positive_midpoint (a:=15675432960) (b:=15675479945) (c:=15675529089) (lo:=698981418) (mid:=698983433) (hi:=698985527) (u:=2015) (v:=2094) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675555840=698986681 :=
  positive_midpoint (a:=15675529089) (b:=15675555840) (c:=15675627378) (lo:=698985527) (mid:=698986681) (hi:=698989774) (u:=1154) (v:=3093) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676047360=699007528 :=
  positive_midpoint (a:=15675627378) (b:=15676047360) (c:=15676416000) (lo:=698989774) (mid:=699007528) (hi:=699023211) (u:=17754) (v:=15683) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675801600=698997146 :=
  positive_midpoint (a:=15675627378) (b:=15675801600) (c:=15676047360) (lo:=698989774) (mid:=698997146) (hi:=699007528) (u:=7372) (v:=10382) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675678720=698991929 :=
  positive_midpoint (a:=15675627378) (b:=15675678720) (c:=15675801600) (lo:=698989774) (mid:=698991929) (hi:=698997146) (u:=2155) (v:=5217) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15675924480=699002370 :=
  positive_midpoint (a:=15675801600) (b:=15675924480) (c:=15676047360) (lo:=698997146) (mid:=699002370) (hi:=699007528) (u:=5224) (v:=5158) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676217141=699014760 :=
  positive_midpoint (a:=15676047360) (b:=15676217141) (c:=15676416000) (lo:=699007528) (mid:=699014760) (hi:=699023211) (u:=7232) (v:=8451) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676170240=699012801 :=
  positive_midpoint (a:=15676047360) (b:=15676170240) (c:=15676217141) (lo:=699007528) (mid:=699012801) (hi:=699014760) (u:=5273) (v:=1959) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676293120=699017986 :=
  positive_midpoint (a:=15676217141) (b:=15676293120) (c:=15676416000) (lo:=699014760) (mid:=699017986) (hi:=699023211) (u:=3226) (v:=5225) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677153280=699054669 :=
  positive_midpoint (a:=15676416000) (b:=15677153280) (c:=15678013440) (lo:=699023211) (mid:=699054669) (hi:=699091420) (u:=31458) (v:=36751) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676856101=699041934 :=
  positive_midpoint (a:=15676416000) (b:=15676856101) (c:=15677153280) (lo:=699023211) (mid:=699041934) (hi:=699054669) (u:=18723) (v:=12735) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676661760=699033584 :=
  positive_midpoint (a:=15676416000) (b:=15676661760) (c:=15676856101) (lo:=699023211) (mid:=699033584) (hi:=699041934) (u:=10373) (v:=8350) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676538880=699028424 :=
  positive_midpoint (a:=15676416000) (b:=15676538880) (c:=15676661760) (lo:=699023211) (mid:=699028424) (hi:=699033584) (u:=5213) (v:=5160) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676784640=699038853 :=
  positive_midpoint (a:=15676661760) (b:=15676784640) (c:=15676856101) (lo:=699033584) (mid:=699038853) (hi:=699041934) (u:=5269) (v:=3081) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677030400=699049371 :=
  positive_midpoint (a:=15676856101) (b:=15677030400) (c:=15677153280) (lo:=699041934) (mid:=699049371) (hi:=699054669) (u:=7437) (v:=5298) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15676907520=699044156 :=
  positive_midpoint (a:=15676856101) (b:=15676907520) (c:=15677030400) (lo:=699041934) (mid:=699044156) (hi:=699049371) (u:=2222) (v:=5215) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677101869=699052492 :=
  positive_midpoint (a:=15677030400) (b:=15677101869) (c:=15677153280) (lo:=699049371) (mid:=699052492) (hi:=699054669) (u:=3121) (v:=2177) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677644800=699075586 :=
  positive_midpoint (a:=15677153280) (b:=15677644800) (c:=15678013440) (lo:=699054669) (mid:=699075586) (hi:=699091420) (u:=20917) (v:=15834) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677399040=699065074 :=
  positive_midpoint (a:=15677153280) (b:=15677399040) (c:=15677644800) (lo:=699054669) (mid:=699065074) (hi:=699075586) (u:=10405) (v:=10512) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677276160=699059806 :=
  positive_midpoint (a:=15677153280) (b:=15677276160) (c:=15677399040) (lo:=699054669) (mid:=699059806) (hi:=699065074) (u:=5137) (v:=5268) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677521920=699070300 :=
  positive_midpoint (a:=15677399040) (b:=15677521920) (c:=15677644800) (lo:=699065074) (mid:=699070300) (hi:=699075586) (u:=5226) (v:=5286) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677888377=699086012 :=
  positive_midpoint (a:=15677644800) (b:=15677888377) (c:=15678013440) (lo:=699075586) (mid:=699086012) (hi:=699091420) (u:=10426) (v:=5408) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677767680=699080851 :=
  positive_midpoint (a:=15677644800) (b:=15677767680) (c:=15677888377) (lo:=699075586) (mid:=699080851) (hi:=699086012) (u:=5265) (v:=5161) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15677890560=699086110 :=
  positive_midpoint (a:=15677888377) (b:=15677890560) (c:=15678013440) (lo:=699086012) (mid:=699086110) (hi:=699091420) (u:=98) (v:=5310) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank638081FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15671991486:ℕ).primeCounting=698834839 := c450 h0 h1
theorem rank638063FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15672433599:ℕ).primeCounting=698853582 := c455 h0 h1
theorem rank638059FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15672531850:ℕ).primeCounting=698857747 := c457 h0 h1
theorem rank638051FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15672728355:ℕ).primeCounting=698866223 := c459 h0 h1
theorem rank638047FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15672826609:ℕ).primeCounting=698870346 := c461 h0 h1
theorem rank638023FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15673416162:ℕ).primeCounting=698895460 := c467 h0 h1
theorem rank637939FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15675479944:ℕ).primeCounting=698983433 := c485 h0 h1
theorem rank637937FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15675529088:ℕ).primeCounting=698985527 := c486 h0 h1
theorem rank637933FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15675627377:ℕ).primeCounting=698989774 := c488 h0 h1
theorem rank637909FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15676217140:ℕ).primeCounting=699014760 := c494 h0 h1
theorem rank637883FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15676856100:ℕ).primeCounting=699041934 := c500 h0 h1
theorem rank637873FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15677101868:ℕ).primeCounting=699052492 := c503 h0 h1
theorem rank637841FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15677888376:ℕ).primeCounting=699086012 := c510 h0 h1
end ConfirmedCensus15630458880To16133775360
