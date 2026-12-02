module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36266434560To36769751040Boundaries
import ConfirmedCensus36266434560To36769751040Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36266434560To36769751040
theorem c480 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320975727=1560960216 :=
  positive_midpoint (a:=36317184000) (b:=36320975727) (c:=36324433920) (lo:=1560804048) (mid:=1560960216) (hi:=1561102533) (u:=156168) (v:=142317) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319027200=1560880018 :=
  positive_midpoint (a:=36317184000) (b:=36319027200) (c:=36320975727) (lo:=1560804048) (mid:=1560880018) (hi:=1560960216) (u:=75970) (v:=80198) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318167040=1560844823 :=
  positive_midpoint (a:=36317184000) (b:=36318167040) (c:=36319027200) (lo:=1560804048) (mid:=1560844823) (hi:=1560880018) (u:=40775) (v:=35195) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36317675520=1560824394 :=
  positive_midpoint (a:=36317184000) (b:=36317675520) (c:=36318167040) (lo:=1560804048) (mid:=1560824394) (hi:=1560844823) (u:=20346) (v:=20429) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36317429760=1560814136 :=
  positive_midpoint (a:=36317184000) (b:=36317429760) (c:=36317675520) (lo:=1560804048) (mid:=1560814136) (hi:=1560824394) (u:=10088) (v:=10258) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36317306880=1560809101 :=
  positive_midpoint (a:=36317184000) (b:=36317306880) (c:=36317429760) (lo:=1560804048) (mid:=1560809101) (hi:=1560814136) (u:=5053) (v:=5035) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36317552640=1560819200 :=
  positive_midpoint (a:=36317429760) (b:=36317552640) (c:=36317675520) (lo:=1560814136) (mid:=1560819200) (hi:=1560824394) (u:=5064) (v:=5194) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36317921280=1560834492 :=
  positive_midpoint (a:=36317675520) (b:=36317921280) (c:=36318167040) (lo:=1560824394) (mid:=1560834492) (hi:=1560844823) (u:=10098) (v:=10331) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36317798400=1560829427 :=
  positive_midpoint (a:=36317675520) (b:=36317798400) (c:=36317921280) (lo:=1560824394) (mid:=1560829427) (hi:=1560834492) (u:=5033) (v:=5065) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318044160=1560839620 :=
  positive_midpoint (a:=36317921280) (b:=36318044160) (c:=36318167040) (lo:=1560834492) (mid:=1560839620) (hi:=1560844823) (u:=5128) (v:=5203) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318658560=1560865016 :=
  positive_midpoint (a:=36318167040) (b:=36318658560) (c:=36319027200) (lo:=1560844823) (mid:=1560865016) (hi:=1560880018) (u:=20193) (v:=15002) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318412800=1560854930 :=
  positive_midpoint (a:=36318167040) (b:=36318412800) (c:=36318658560) (lo:=1560844823) (mid:=1560854930) (hi:=1560865016) (u:=10107) (v:=10086) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318289920=1560849839 :=
  positive_midpoint (a:=36318167040) (b:=36318289920) (c:=36318412800) (lo:=1560844823) (mid:=1560849839) (hi:=1560854930) (u:=5016) (v:=5091) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318535680=1560859944 :=
  positive_midpoint (a:=36318412800) (b:=36318535680) (c:=36318658560) (lo:=1560854930) (mid:=1560859944) (hi:=1560865016) (u:=5014) (v:=5072) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318865109=1560873420 :=
  positive_midpoint (a:=36318658560) (b:=36318865109) (c:=36319027200) (lo:=1560865016) (mid:=1560873420) (hi:=1560880018) (u:=8404) (v:=6598) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318781440=1560870052 :=
  positive_midpoint (a:=36318658560) (b:=36318781440) (c:=36318865109) (lo:=1560865016) (mid:=1560870052) (hi:=1560873420) (u:=5036) (v:=3368) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36318904320=1560875029 :=
  positive_midpoint (a:=36318865109) (b:=36318904320) (c:=36319027200) (lo:=1560873420) (mid:=1560875029) (hi:=1560880018) (u:=1609) (v:=4989) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320010240=1560920294 :=
  positive_midpoint (a:=36319027200) (b:=36320010240) (c:=36320975727) (lo:=1560880018) (mid:=1560920294) (hi:=1560960216) (u:=40276) (v:=39922) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319518720=1560900212 :=
  positive_midpoint (a:=36319027200) (b:=36319518720) (c:=36320010240) (lo:=1560880018) (mid:=1560900212) (hi:=1560920294) (u:=20194) (v:=20082) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319272960=1560890118 :=
  positive_midpoint (a:=36319027200) (b:=36319272960) (c:=36319518720) (lo:=1560880018) (mid:=1560890118) (hi:=1560900212) (u:=10100) (v:=10094) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319150080=1560885028 :=
  positive_midpoint (a:=36319027200) (b:=36319150080) (c:=36319272960) (lo:=1560880018) (mid:=1560885028) (hi:=1560890118) (u:=5010) (v:=5090) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319395840=1560895153 :=
  positive_midpoint (a:=36319272960) (b:=36319395840) (c:=36319518720) (lo:=1560890118) (mid:=1560895153) (hi:=1560900212) (u:=5035) (v:=5059) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319764480=1560910308 :=
  positive_midpoint (a:=36319518720) (b:=36319764480) (c:=36320010240) (lo:=1560900212) (mid:=1560910308) (hi:=1560920294) (u:=10096) (v:=9986) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319641600=1560905267 :=
  positive_midpoint (a:=36319518720) (b:=36319641600) (c:=36319764480) (lo:=1560900212) (mid:=1560905267) (hi:=1560910308) (u:=5055) (v:=5041) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36319887360=1560915321 :=
  positive_midpoint (a:=36319764480) (b:=36319887360) (c:=36320010240) (lo:=1560910308) (mid:=1560915321) (hi:=1560920294) (u:=5013) (v:=4973) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320501760=1560940530 :=
  positive_midpoint (a:=36320010240) (b:=36320501760) (c:=36320975727) (lo:=1560920294) (mid:=1560940530) (hi:=1560960216) (u:=20236) (v:=19686) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320256000=1560930418 :=
  positive_midpoint (a:=36320010240) (b:=36320256000) (c:=36320501760) (lo:=1560920294) (mid:=1560930418) (hi:=1560940530) (u:=10124) (v:=10112) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320133120=1560925316 :=
  positive_midpoint (a:=36320010240) (b:=36320133120) (c:=36320256000) (lo:=1560920294) (mid:=1560925316) (hi:=1560930418) (u:=5022) (v:=5102) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320378880=1560935474 :=
  positive_midpoint (a:=36320256000) (b:=36320378880) (c:=36320501760) (lo:=1560930418) (mid:=1560935474) (hi:=1560940530) (u:=5056) (v:=5056) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320747520=1560950699 :=
  positive_midpoint (a:=36320501760) (b:=36320747520) (c:=36320975727) (lo:=1560940530) (mid:=1560950699) (hi:=1560960216) (u:=10169) (v:=9517) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320624640=1560945632 :=
  positive_midpoint (a:=36320501760) (b:=36320624640) (c:=36320747520) (lo:=1560940530) (mid:=1560945632) (hi:=1560950699) (u:=5102) (v:=5067) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320870400=1560955801 :=
  positive_midpoint (a:=36320747520) (b:=36320870400) (c:=36320975727) (lo:=1560950699) (mid:=1560955801) (hi:=1560960216) (u:=5102) (v:=4415) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322713600=1561031779 :=
  positive_midpoint (a:=36320975727) (b:=36322713600) (c:=36324433920) (lo:=1560960216) (mid:=1561031779) (hi:=1561102533) (u:=71563) (v:=70754) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321730560=1560991325 :=
  positive_midpoint (a:=36320975727) (b:=36321730560) (c:=36322713600) (lo:=1560960216) (mid:=1560991325) (hi:=1561031779) (u:=31109) (v:=40454) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321239572=1560971029 :=
  positive_midpoint (a:=36320975727) (b:=36321239572) (c:=36321730560) (lo:=1560960216) (mid:=1560971029) (hi:=1560991325) (u:=10813) (v:=20296) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321116160=1560965986 :=
  positive_midpoint (a:=36320975727) (b:=36321116160) (c:=36321239572) (lo:=1560960216) (mid:=1560965986) (hi:=1560971029) (u:=5770) (v:=5043) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36320993280=1560960946 :=
  positive_midpoint (a:=36320975727) (b:=36320993280) (c:=36321116160) (lo:=1560960216) (mid:=1560960946) (hi:=1560965986) (u:=730) (v:=5040) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321239040=1560971011 :=
  positive_midpoint (a:=36321116160) (b:=36321239040) (c:=36321239572) (lo:=1560965986) (mid:=1560971011) (hi:=1560971029) (u:=5025) (v:=18) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321484800=1560981132 :=
  positive_midpoint (a:=36321239572) (b:=36321484800) (c:=36321730560) (lo:=1560971029) (mid:=1560981132) (hi:=1560991325) (u:=10103) (v:=10193) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321361920=1560976074 :=
  positive_midpoint (a:=36321239572) (b:=36321361920) (c:=36321484800) (lo:=1560971029) (mid:=1560976074) (hi:=1560981132) (u:=5045) (v:=5058) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321607680=1560986268 :=
  positive_midpoint (a:=36321484800) (b:=36321607680) (c:=36321730560) (lo:=1560981132) (mid:=1560986268) (hi:=1560991325) (u:=5136) (v:=5057) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322222080=1561011459 :=
  positive_midpoint (a:=36321730560) (b:=36322222080) (c:=36322713600) (lo:=1560991325) (mid:=1561011459) (hi:=1561031779) (u:=20134) (v:=20320) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321976320=1561001406 :=
  positive_midpoint (a:=36321730560) (b:=36321976320) (c:=36322222080) (lo:=1560991325) (mid:=1561001406) (hi:=1561011459) (u:=10081) (v:=10053) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36321853440=1560996438 :=
  positive_midpoint (a:=36321730560) (b:=36321853440) (c:=36321976320) (lo:=1560991325) (mid:=1560996438) (hi:=1561001406) (u:=5113) (v:=4968) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322099200=1561006426 :=
  positive_midpoint (a:=36321976320) (b:=36322099200) (c:=36322222080) (lo:=1561001406) (mid:=1561006426) (hi:=1561011459) (u:=5020) (v:=5033) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322467840=1561021613 :=
  positive_midpoint (a:=36322222080) (b:=36322467840) (c:=36322713600) (lo:=1561011459) (mid:=1561021613) (hi:=1561031779) (u:=10154) (v:=10166) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322344960=1561016548 :=
  positive_midpoint (a:=36322222080) (b:=36322344960) (c:=36322467840) (lo:=1561011459) (mid:=1561016548) (hi:=1561021613) (u:=5089) (v:=5065) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322590720=1561026722 :=
  positive_midpoint (a:=36322467840) (b:=36322590720) (c:=36322713600) (lo:=1561021613) (mid:=1561026722) (hi:=1561031779) (u:=5109) (v:=5057) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323573760=1561067248 :=
  positive_midpoint (a:=36322713600) (b:=36323573760) (c:=36324433920) (lo:=1561031779) (mid:=1561067248) (hi:=1561102533) (u:=35469) (v:=35285) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323082240=1561046942 :=
  positive_midpoint (a:=36322713600) (b:=36323082240) (c:=36323573760) (lo:=1561031779) (mid:=1561046942) (hi:=1561067248) (u:=15163) (v:=20306) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322836480=1561036868 :=
  positive_midpoint (a:=36322713600) (b:=36322836480) (c:=36323082240) (lo:=1561031779) (mid:=1561036868) (hi:=1561046942) (u:=5089) (v:=10074) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322822720=1561036299 :=
  positive_midpoint (a:=36322713600) (b:=36322822720) (c:=36322836480) (lo:=1561031779) (mid:=1561036299) (hi:=1561036868) (u:=4520) (v:=569) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36322959360=1561041907 :=
  positive_midpoint (a:=36322836480) (b:=36322959360) (c:=36323082240) (lo:=1561036868) (mid:=1561041907) (hi:=1561046942) (u:=5039) (v:=5035) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323328000=1561057092 :=
  positive_midpoint (a:=36323082240) (b:=36323328000) (c:=36323573760) (lo:=1561046942) (mid:=1561057092) (hi:=1561067248) (u:=10150) (v:=10156) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323205120=1561051991 :=
  positive_midpoint (a:=36323082240) (b:=36323205120) (c:=36323328000) (lo:=1561046942) (mid:=1561051991) (hi:=1561057092) (u:=5049) (v:=5101) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323450880=1561062115 :=
  positive_midpoint (a:=36323328000) (b:=36323450880) (c:=36323573760) (lo:=1561057092) (mid:=1561062115) (hi:=1561067248) (u:=5023) (v:=5133) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324065280=1561087462 :=
  positive_midpoint (a:=36323573760) (b:=36324065280) (c:=36324433920) (lo:=1561067248) (mid:=1561087462) (hi:=1561102533) (u:=20214) (v:=15071) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323819520=1561077456 :=
  positive_midpoint (a:=36323573760) (b:=36323819520) (c:=36324065280) (lo:=1561067248) (mid:=1561077456) (hi:=1561087462) (u:=10208) (v:=10006) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323696640=1561072334 :=
  positive_midpoint (a:=36323573760) (b:=36323696640) (c:=36323819520) (lo:=1561067248) (mid:=1561072334) (hi:=1561077456) (u:=5086) (v:=5122) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36323942400=1561082429 :=
  positive_midpoint (a:=36323819520) (b:=36323942400) (c:=36324065280) (lo:=1561077456) (mid:=1561082429) (hi:=1561087462) (u:=4973) (v:=5033) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324188160=1561092481 :=
  positive_midpoint (a:=36324065280) (b:=36324188160) (c:=36324433920) (lo:=1561087462) (mid:=1561092481) (hi:=1561102533) (u:=5019) (v:=10052) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324142115=1561090622 :=
  positive_midpoint (a:=36324065280) (b:=36324142115) (c:=36324188160) (lo:=1561087462) (mid:=1561090622) (hi:=1561092481) (u:=3160) (v:=1859) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324311040=1561097491 :=
  positive_midpoint (a:=36324188160) (b:=36324311040) (c:=36324433920) (lo:=1561092481) (mid:=1561097491) (hi:=1561102533) (u:=5010) (v:=5042) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank275339FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36318865108:ℕ).primeCounting=1560873420 := c462 h0 h1
theorem rank275323FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36320975726:ℕ).primeCounting=1560960216 := c480 h0 h1
theorem rank275321FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36321239571:ℕ).primeCounting=1560971029 := c484 h0 h1
theorem rank275309FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36322822719:ℕ).primeCounting=1561036299 := c497 h0 h1
theorem rank275299FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36324142114:ℕ).primeCounting=1561090622 := c509 h0 h1
end ConfirmedCensus36266434560To36769751040
