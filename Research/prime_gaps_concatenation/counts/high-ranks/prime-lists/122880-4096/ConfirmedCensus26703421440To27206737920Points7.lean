module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Boundaries
import ConfirmedCensus26703421440To27206737920Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem c480 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755522560=1165205577 :=
  positive_midpoint (a:=26751959040) (b:=26755522560) (c:=26759086080) (lo:=1165057175) (mid:=1165205577) (hi:=1165354455) (u:=148402) (v:=148878) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753802240=1165133969 :=
  positive_midpoint (a:=26751959040) (b:=26753802240) (c:=26755522560) (lo:=1165057175) (mid:=1165133969) (hi:=1165205577) (u:=76794) (v:=71608) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752942080=1165098375 :=
  positive_midpoint (a:=26751959040) (b:=26752942080) (c:=26753802240) (lo:=1165057175) (mid:=1165098375) (hi:=1165133969) (u:=41200) (v:=35594) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752450560=1165077856 :=
  positive_midpoint (a:=26751959040) (b:=26752450560) (c:=26752942080) (lo:=1165057175) (mid:=1165077856) (hi:=1165098375) (u:=20681) (v:=20519) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752204800=1165067538 :=
  positive_midpoint (a:=26751959040) (b:=26752204800) (c:=26752450560) (lo:=1165057175) (mid:=1165067538) (hi:=1165077856) (u:=10363) (v:=10318) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752081920=1165062319 :=
  positive_midpoint (a:=26751959040) (b:=26752081920) (c:=26752204800) (lo:=1165057175) (mid:=1165062319) (hi:=1165067538) (u:=5144) (v:=5219) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752327680=1165072719 :=
  positive_midpoint (a:=26752204800) (b:=26752327680) (c:=26752450560) (lo:=1165067538) (mid:=1165072719) (hi:=1165077856) (u:=5181) (v:=5137) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752696320=1165088127 :=
  positive_midpoint (a:=26752450560) (b:=26752696320) (c:=26752942080) (lo:=1165077856) (mid:=1165088127) (hi:=1165098375) (u:=10271) (v:=10248) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752573440=1165082952 :=
  positive_midpoint (a:=26752450560) (b:=26752573440) (c:=26752696320) (lo:=1165077856) (mid:=1165082952) (hi:=1165088127) (u:=5096) (v:=5175) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26752819200=1165093237 :=
  positive_midpoint (a:=26752696320) (b:=26752819200) (c:=26752942080) (lo:=1165088127) (mid:=1165093237) (hi:=1165098375) (u:=5110) (v:=5138) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753433600=1165118676 :=
  positive_midpoint (a:=26752942080) (b:=26753433600) (c:=26753802240) (lo:=1165098375) (mid:=1165118676) (hi:=1165133969) (u:=20301) (v:=15293) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753187840=1165108539 :=
  positive_midpoint (a:=26752942080) (b:=26753187840) (c:=26753433600) (lo:=1165098375) (mid:=1165108539) (hi:=1165118676) (u:=10164) (v:=10137) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753064960=1165103492 :=
  positive_midpoint (a:=26752942080) (b:=26753064960) (c:=26753187840) (lo:=1165098375) (mid:=1165103492) (hi:=1165108539) (u:=5117) (v:=5047) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753310720=1165113646 :=
  positive_midpoint (a:=26753187840) (b:=26753310720) (c:=26753433600) (lo:=1165108539) (mid:=1165113646) (hi:=1165118676) (u:=5107) (v:=5030) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753556480=1165123789 :=
  positive_midpoint (a:=26753433600) (b:=26753556480) (c:=26753802240) (lo:=1165118676) (mid:=1165123789) (hi:=1165133969) (u:=5113) (v:=10180) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753490662=1165121078 :=
  positive_midpoint (a:=26753433600) (b:=26753490662) (c:=26753556480) (lo:=1165118676) (mid:=1165121078) (hi:=1165123789) (u:=2402) (v:=2711) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753679360=1165128862 :=
  positive_midpoint (a:=26753556480) (b:=26753679360) (c:=26753802240) (lo:=1165123789) (mid:=1165128862) (hi:=1165133969) (u:=5073) (v:=5107) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754662400=1165169670 :=
  positive_midpoint (a:=26753802240) (b:=26754662400) (c:=26755522560) (lo:=1165133969) (mid:=1165169670) (hi:=1165205577) (u:=35701) (v:=35907) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754170880=1165149248 :=
  positive_midpoint (a:=26753802240) (b:=26754170880) (c:=26754662400) (lo:=1165133969) (mid:=1165149248) (hi:=1165169670) (u:=15279) (v:=20422) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753925120=1165139097 :=
  positive_midpoint (a:=26753802240) (b:=26753925120) (c:=26754170880) (lo:=1165133969) (mid:=1165139097) (hi:=1165149248) (u:=5128) (v:=10151) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26753920119=1165138896 :=
  positive_midpoint (a:=26753802240) (b:=26753920119) (c:=26753925120) (lo:=1165133969) (mid:=1165138896) (hi:=1165139097) (u:=4927) (v:=201) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754048000=1165144143 :=
  positive_midpoint (a:=26753925120) (b:=26754048000) (c:=26754170880) (lo:=1165139097) (mid:=1165144143) (hi:=1165149248) (u:=5046) (v:=5105) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754416640=1165159344 :=
  positive_midpoint (a:=26754170880) (b:=26754416640) (c:=26754662400) (lo:=1165149248) (mid:=1165159344) (hi:=1165169670) (u:=10096) (v:=10326) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754293760=1165154364 :=
  positive_midpoint (a:=26754170880) (b:=26754293760) (c:=26754416640) (lo:=1165149248) (mid:=1165154364) (hi:=1165159344) (u:=5116) (v:=4980) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754539520=1165164529 :=
  positive_midpoint (a:=26754416640) (b:=26754539520) (c:=26754662400) (lo:=1165159344) (mid:=1165164529) (hi:=1165169670) (u:=5185) (v:=5141) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755153920=1165190163 :=
  positive_midpoint (a:=26754662400) (b:=26755153920) (c:=26755522560) (lo:=1165169670) (mid:=1165190163) (hi:=1165205577) (u:=20493) (v:=15414) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754908160=1165179944 :=
  positive_midpoint (a:=26754662400) (b:=26754908160) (c:=26755153920) (lo:=1165169670) (mid:=1165179944) (hi:=1165190163) (u:=10274) (v:=10219) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26754785280=1165174802 :=
  positive_midpoint (a:=26754662400) (b:=26754785280) (c:=26754908160) (lo:=1165169670) (mid:=1165174802) (hi:=1165179944) (u:=5132) (v:=5142) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755031040=1165185054 :=
  positive_midpoint (a:=26754908160) (b:=26755031040) (c:=26755153920) (lo:=1165179944) (mid:=1165185054) (hi:=1165190163) (u:=5110) (v:=5109) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755351740=1165198506 :=
  positive_midpoint (a:=26755153920) (b:=26755351740) (c:=26755522560) (lo:=1165190163) (mid:=1165198506) (hi:=1165205577) (u:=8343) (v:=7071) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755276800=1165195363 :=
  positive_midpoint (a:=26755153920) (b:=26755276800) (c:=26755351740) (lo:=1165190163) (mid:=1165195363) (hi:=1165198506) (u:=5200) (v:=3143) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755399680=1165200510 :=
  positive_midpoint (a:=26755351740) (b:=26755399680) (c:=26755522560) (lo:=1165198506) (mid:=1165200510) (hi:=1165205577) (u:=2004) (v:=5067) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757365760=1165282585 :=
  positive_midpoint (a:=26755522560) (b:=26757365760) (c:=26759086080) (lo:=1165205577) (mid:=1165282585) (hi:=1165354455) (u:=77008) (v:=71870) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756382720=1165241493 :=
  positive_midpoint (a:=26755522560) (b:=26756382720) (c:=26757365760) (lo:=1165205577) (mid:=1165241493) (hi:=1165282585) (u:=35916) (v:=41092) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755891200=1165220992 :=
  positive_midpoint (a:=26755522560) (b:=26755891200) (c:=26756382720) (lo:=1165205577) (mid:=1165220992) (hi:=1165241493) (u:=15415) (v:=20501) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755645440=1165210699 :=
  positive_midpoint (a:=26755522560) (b:=26755645440) (c:=26755891200) (lo:=1165205577) (mid:=1165210699) (hi:=1165220992) (u:=5122) (v:=10293) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755638082=1165210399 :=
  positive_midpoint (a:=26755522560) (b:=26755638082) (c:=26755645440) (lo:=1165205577) (mid:=1165210399) (hi:=1165210699) (u:=4822) (v:=300) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26755768320=1165215859 :=
  positive_midpoint (a:=26755645440) (b:=26755768320) (c:=26755891200) (lo:=1165210699) (mid:=1165215859) (hi:=1165220992) (u:=5160) (v:=5133) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756136960=1165231281 :=
  positive_midpoint (a:=26755891200) (b:=26756136960) (c:=26756382720) (lo:=1165220992) (mid:=1165231281) (hi:=1165241493) (u:=10289) (v:=10212) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756014080=1165226149 :=
  positive_midpoint (a:=26755891200) (b:=26756014080) (c:=26756136960) (lo:=1165220992) (mid:=1165226149) (hi:=1165231281) (u:=5157) (v:=5132) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756259840=1165236336 :=
  positive_midpoint (a:=26756136960) (b:=26756259840) (c:=26756382720) (lo:=1165231281) (mid:=1165236336) (hi:=1165241493) (u:=5055) (v:=5157) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756874240=1165262016 :=
  positive_midpoint (a:=26756382720) (b:=26756874240) (c:=26757365760) (lo:=1165241493) (mid:=1165262016) (hi:=1165282585) (u:=20523) (v:=20569) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756628480=1165251705 :=
  positive_midpoint (a:=26756382720) (b:=26756628480) (c:=26756874240) (lo:=1165241493) (mid:=1165251705) (hi:=1165262016) (u:=10212) (v:=10311) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756505600=1165246557 :=
  positive_midpoint (a:=26756382720) (b:=26756505600) (c:=26756628480) (lo:=1165241493) (mid:=1165246557) (hi:=1165251705) (u:=5064) (v:=5148) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756751360=1165256819 :=
  positive_midpoint (a:=26756628480) (b:=26756751360) (c:=26756874240) (lo:=1165251705) (mid:=1165256819) (hi:=1165262016) (u:=5114) (v:=5197) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757120000=1165272329 :=
  positive_midpoint (a:=26756874240) (b:=26757120000) (c:=26757365760) (lo:=1165262016) (mid:=1165272329) (hi:=1165282585) (u:=10313) (v:=10256) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26756997120=1165267182 :=
  positive_midpoint (a:=26756874240) (b:=26756997120) (c:=26757120000) (lo:=1165262016) (mid:=1165267182) (hi:=1165272329) (u:=5166) (v:=5147) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757242880=1165277437 :=
  positive_midpoint (a:=26757120000) (b:=26757242880) (c:=26757365760) (lo:=1165272329) (mid:=1165277437) (hi:=1165282585) (u:=5108) (v:=5148) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758215442=1165318027 :=
  positive_midpoint (a:=26757365760) (b:=26758215442) (c:=26759086080) (lo:=1165282585) (mid:=1165318027) (hi:=1165354455) (u:=35442) (v:=36428) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757857280=1165303129 :=
  positive_midpoint (a:=26757365760) (b:=26757857280) (c:=26758215442) (lo:=1165282585) (mid:=1165303129) (hi:=1165318027) (u:=20544) (v:=14898) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757611520=1165292845 :=
  positive_midpoint (a:=26757365760) (b:=26757611520) (c:=26757857280) (lo:=1165282585) (mid:=1165292845) (hi:=1165303129) (u:=10260) (v:=10284) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757488640=1165287708 :=
  positive_midpoint (a:=26757365760) (b:=26757488640) (c:=26757611520) (lo:=1165282585) (mid:=1165287708) (hi:=1165292845) (u:=5123) (v:=5137) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757734400=1165297997 :=
  positive_midpoint (a:=26757611520) (b:=26757734400) (c:=26757857280) (lo:=1165292845) (mid:=1165297997) (hi:=1165303129) (u:=5152) (v:=5132) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757980160=1165308319 :=
  positive_midpoint (a:=26757857280) (b:=26757980160) (c:=26758215442) (lo:=1165303129) (mid:=1165308319) (hi:=1165318027) (u:=5190) (v:=9708) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26757929044=1165306169 :=
  positive_midpoint (a:=26757857280) (b:=26757929044) (c:=26757980160) (lo:=1165303129) (mid:=1165306169) (hi:=1165308319) (u:=3040) (v:=2150) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758103040=1165313376 :=
  positive_midpoint (a:=26757980160) (b:=26758103040) (c:=26758215442) (lo:=1165308319) (mid:=1165313376) (hi:=1165318027) (u:=5057) (v:=4651) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758594560=1165333910 :=
  positive_midpoint (a:=26758215442) (b:=26758594560) (c:=26759086080) (lo:=1165318027) (mid:=1165333910) (hi:=1165354455) (u:=15883) (v:=20545) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758348800=1165323613 :=
  positive_midpoint (a:=26758215442) (b:=26758348800) (c:=26758594560) (lo:=1165318027) (mid:=1165323613) (hi:=1165333910) (u:=5586) (v:=10297) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758225920=1165318452 :=
  positive_midpoint (a:=26758215442) (b:=26758225920) (c:=26758348800) (lo:=1165318027) (mid:=1165318452) (hi:=1165323613) (u:=425) (v:=5161) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758471680=1165328846 :=
  positive_midpoint (a:=26758348800) (b:=26758471680) (c:=26758594560) (lo:=1165323613) (mid:=1165328846) (hi:=1165333910) (u:=5233) (v:=5064) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758840320=1165344270 :=
  positive_midpoint (a:=26758594560) (b:=26758840320) (c:=26759086080) (lo:=1165333910) (mid:=1165344270) (hi:=1165354455) (u:=10360) (v:=10185) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758717440=1165339128 :=
  positive_midpoint (a:=26758594560) (b:=26758717440) (c:=26758840320) (lo:=1165333910) (mid:=1165339128) (hi:=1165344270) (u:=5218) (v:=5142) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26758963200=1165349332 :=
  positive_midpoint (a:=26758840320) (b:=26758963200) (c:=26759086080) (lo:=1165344270) (mid:=1165349332) (hi:=1165354455) (u:=5062) (v:=5123) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank373783FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26753490661:ℕ).primeCounting=1165121078 := c461 h0 h1
theorem rank373777FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26753920118:ℕ).primeCounting=1165138896 := c465 h0 h1
theorem rank373757FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26755351739:ℕ).primeCounting=1165198506 := c478 h0 h1
theorem rank373753FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26755638081:ℕ).primeCounting=1165210399 := c481 h0 h1
theorem rank373721FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26757929043:ℕ).primeCounting=1165306169 := c501 h0 h1
theorem rank373717FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26758215441:ℕ).primeCounting=1165318027 := c504 h0 h1
end ConfirmedCensus26703421440To27206737920
