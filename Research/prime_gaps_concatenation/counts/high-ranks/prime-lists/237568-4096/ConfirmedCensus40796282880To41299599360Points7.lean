module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Boundaries
import ConfirmedCensus40796282880To41299599360Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem c480 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852316160=1746853818 :=
  positive_midpoint (a:=40848506880) (b:=40852316160) (c:=40856125440) (lo:=1746698330) (mid:=1746853818) (hi:=1747009805) (u:=155488) (v:=155987) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850472960=1746778567 :=
  positive_midpoint (a:=40848506880) (b:=40850472960) (c:=40852316160) (lo:=1746698330) (mid:=1746778567) (hi:=1746853818) (u:=80237) (v:=75251) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849489920=1746738412 :=
  positive_midpoint (a:=40848506880) (b:=40849489920) (c:=40850472960) (lo:=1746698330) (mid:=1746738412) (hi:=1746778567) (u:=40082) (v:=40155) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40848998400=1746718332 :=
  positive_midpoint (a:=40848506880) (b:=40848998400) (c:=40849489920) (lo:=1746698330) (mid:=1746718332) (hi:=1746738412) (u:=20002) (v:=20080) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40848752640=1746708354 :=
  positive_midpoint (a:=40848506880) (b:=40848752640) (c:=40848998400) (lo:=1746698330) (mid:=1746708354) (hi:=1746718332) (u:=10024) (v:=9978) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40848629760=1746703403 :=
  positive_midpoint (a:=40848506880) (b:=40848629760) (c:=40848752640) (lo:=1746698330) (mid:=1746703403) (hi:=1746708354) (u:=5073) (v:=4951) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40848875520=1746713374 :=
  positive_midpoint (a:=40848752640) (b:=40848875520) (c:=40848998400) (lo:=1746708354) (mid:=1746713374) (hi:=1746718332) (u:=5020) (v:=4958) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849244160=1746728323 :=
  positive_midpoint (a:=40848998400) (b:=40849244160) (c:=40849489920) (lo:=1746718332) (mid:=1746728323) (hi:=1746738412) (u:=9991) (v:=10089) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849121280=1746723304 :=
  positive_midpoint (a:=40848998400) (b:=40849121280) (c:=40849244160) (lo:=1746718332) (mid:=1746723304) (hi:=1746728323) (u:=4972) (v:=5019) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849367040=1746733389 :=
  positive_midpoint (a:=40849244160) (b:=40849367040) (c:=40849489920) (lo:=1746728323) (mid:=1746733389) (hi:=1746738412) (u:=5066) (v:=5023) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849981440=1746758422 :=
  positive_midpoint (a:=40849489920) (b:=40849981440) (c:=40850472960) (lo:=1746738412) (mid:=1746758422) (hi:=1746778567) (u:=20010) (v:=20145) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849735680=1746748438 :=
  positive_midpoint (a:=40849489920) (b:=40849735680) (c:=40849981440) (lo:=1746738412) (mid:=1746748438) (hi:=1746758422) (u:=10026) (v:=9984) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849612800=1746743470 :=
  positive_midpoint (a:=40849489920) (b:=40849612800) (c:=40849735680) (lo:=1746738412) (mid:=1746743470) (hi:=1746748438) (u:=5058) (v:=4968) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40849858560=1746753389 :=
  positive_midpoint (a:=40849735680) (b:=40849858560) (c:=40849981440) (lo:=1746748438) (mid:=1746753389) (hi:=1746758422) (u:=4951) (v:=5033) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850227200=1746768483 :=
  positive_midpoint (a:=40849981440) (b:=40850227200) (c:=40850472960) (lo:=1746758422) (mid:=1746768483) (hi:=1746778567) (u:=10061) (v:=10084) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850104320=1746763543 :=
  positive_midpoint (a:=40849981440) (b:=40850104320) (c:=40850227200) (lo:=1746758422) (mid:=1746763543) (hi:=1746768483) (u:=5121) (v:=4940) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850350080=1746773542 :=
  positive_midpoint (a:=40850227200) (b:=40850350080) (c:=40850472960) (lo:=1746768483) (mid:=1746773542) (hi:=1746778567) (u:=5059) (v:=5025) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851456000=1746818758 :=
  positive_midpoint (a:=40850472960) (b:=40851456000) (c:=40852316160) (lo:=1746778567) (mid:=1746818758) (hi:=1746853818) (u:=40191) (v:=35060) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850964480=1746798595 :=
  positive_midpoint (a:=40850472960) (b:=40850964480) (c:=40851456000) (lo:=1746778567) (mid:=1746798595) (hi:=1746818758) (u:=20028) (v:=20163) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850718720=1746788609 :=
  positive_midpoint (a:=40850472960) (b:=40850718720) (c:=40850964480) (lo:=1746778567) (mid:=1746788609) (hi:=1746798595) (u:=10042) (v:=9986) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850595840=1746783533 :=
  positive_midpoint (a:=40850472960) (b:=40850595840) (c:=40850718720) (lo:=1746778567) (mid:=1746783533) (hi:=1746788609) (u:=4966) (v:=5076) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40850841600=1746793648 :=
  positive_midpoint (a:=40850718720) (b:=40850841600) (c:=40850964480) (lo:=1746788609) (mid:=1746793648) (hi:=1746798595) (u:=5039) (v:=4947) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851210240=1746808567 :=
  positive_midpoint (a:=40850964480) (b:=40851210240) (c:=40851456000) (lo:=1746798595) (mid:=1746808567) (hi:=1746818758) (u:=9972) (v:=10191) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851087360=1746803556 :=
  positive_midpoint (a:=40850964480) (b:=40851087360) (c:=40851210240) (lo:=1746798595) (mid:=1746803556) (hi:=1746808567) (u:=4961) (v:=5011) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851333120=1746813630 :=
  positive_midpoint (a:=40851210240) (b:=40851333120) (c:=40851456000) (lo:=1746808567) (mid:=1746813630) (hi:=1746818758) (u:=5063) (v:=5128) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851842623=1746834526 :=
  positive_midpoint (a:=40851456000) (b:=40851842623) (c:=40852316160) (lo:=1746818758) (mid:=1746834526) (hi:=1746853818) (u:=15768) (v:=19292) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851701760=1746828695 :=
  positive_midpoint (a:=40851456000) (b:=40851701760) (c:=40851842623) (lo:=1746818758) (mid:=1746828695) (hi:=1746834526) (u:=9937) (v:=5831) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851578880=1746823779 :=
  positive_midpoint (a:=40851456000) (b:=40851578880) (c:=40851701760) (lo:=1746818758) (mid:=1746823779) (hi:=1746828695) (u:=5021) (v:=4916) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851824640=1746833785 :=
  positive_midpoint (a:=40851701760) (b:=40851824640) (c:=40851842623) (lo:=1746828695) (mid:=1746833785) (hi:=1746834526) (u:=5090) (v:=741) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852070400=1746843850 :=
  positive_midpoint (a:=40851842623) (b:=40852070400) (c:=40852316160) (lo:=1746834526) (mid:=1746843850) (hi:=1746853818) (u:=9324) (v:=9968) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40851947520=1746838833 :=
  positive_midpoint (a:=40851842623) (b:=40851947520) (c:=40852070400) (lo:=1746834526) (mid:=1746838833) (hi:=1746843850) (u:=4307) (v:=5017) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852193280=1746848769 :=
  positive_midpoint (a:=40852070400) (b:=40852193280) (c:=40852316160) (lo:=1746843850) (mid:=1746848769) (hi:=1746853818) (u:=4919) (v:=5049) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854159360=1746929199 :=
  positive_midpoint (a:=40852316160) (b:=40854159360) (c:=40856125440) (lo:=1746853818) (mid:=1746929199) (hi:=1747009805) (u:=75381) (v:=80606) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853176320=1746888959 :=
  positive_midpoint (a:=40852316160) (b:=40853176320) (c:=40854159360) (lo:=1746853818) (mid:=1746888959) (hi:=1746929199) (u:=35141) (v:=40240) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852807680=1746874009 :=
  positive_midpoint (a:=40852316160) (b:=40852807680) (c:=40853176320) (lo:=1746853818) (mid:=1746874009) (hi:=1746888959) (u:=20191) (v:=14950) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852561920=1746863942 :=
  positive_midpoint (a:=40852316160) (b:=40852561920) (c:=40852807680) (lo:=1746853818) (mid:=1746863942) (hi:=1746874009) (u:=10124) (v:=10067) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852439040=1746858900 :=
  positive_midpoint (a:=40852316160) (b:=40852439040) (c:=40852561920) (lo:=1746853818) (mid:=1746858900) (hi:=1746863942) (u:=5082) (v:=5042) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852684800=1746868968 :=
  positive_midpoint (a:=40852561920) (b:=40852684800) (c:=40852807680) (lo:=1746863942) (mid:=1746868968) (hi:=1746874009) (u:=5026) (v:=5041) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852930560=1746879003 :=
  positive_midpoint (a:=40852807680) (b:=40852930560) (c:=40853176320) (lo:=1746874009) (mid:=1746879003) (hi:=1746888959) (u:=4994) (v:=9956) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40852843971=1746875479 :=
  positive_midpoint (a:=40852807680) (b:=40852843971) (c:=40852930560) (lo:=1746874009) (mid:=1746875479) (hi:=1746879003) (u:=1470) (v:=3524) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853053440=1746883952 :=
  positive_midpoint (a:=40852930560) (b:=40853053440) (c:=40853176320) (lo:=1746879003) (mid:=1746883952) (hi:=1746888959) (u:=4949) (v:=5007) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853667840=1746909149 :=
  positive_midpoint (a:=40853176320) (b:=40853667840) (c:=40854159360) (lo:=1746888959) (mid:=1746909149) (hi:=1746929199) (u:=20190) (v:=20050) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853422080=1746899019 :=
  positive_midpoint (a:=40853176320) (b:=40853422080) (c:=40853667840) (lo:=1746888959) (mid:=1746899019) (hi:=1746909149) (u:=10060) (v:=10130) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853299200=1746894030 :=
  positive_midpoint (a:=40853176320) (b:=40853299200) (c:=40853422080) (lo:=1746888959) (mid:=1746894030) (hi:=1746899019) (u:=5071) (v:=4989) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853544960=1746904104 :=
  positive_midpoint (a:=40853422080) (b:=40853544960) (c:=40853667840) (lo:=1746899019) (mid:=1746904104) (hi:=1746909149) (u:=5085) (v:=5045) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853913600=1746919091 :=
  positive_midpoint (a:=40853667840) (b:=40853913600) (c:=40854159360) (lo:=1746909149) (mid:=1746919091) (hi:=1746929199) (u:=9942) (v:=10108) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40853790720=1746914105 :=
  positive_midpoint (a:=40853667840) (b:=40853790720) (c:=40853913600) (lo:=1746909149) (mid:=1746914105) (hi:=1746919091) (u:=4956) (v:=4986) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854036480=1746924198 :=
  positive_midpoint (a:=40853913600) (b:=40854036480) (c:=40854159360) (lo:=1746919091) (mid:=1746924198) (hi:=1746929199) (u:=5107) (v:=5001) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855142400=1746969540 :=
  positive_midpoint (a:=40854159360) (b:=40855142400) (c:=40856125440) (lo:=1746929199) (mid:=1746969540) (hi:=1747009805) (u:=40341) (v:=40265) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854650880=1746949382 :=
  positive_midpoint (a:=40854159360) (b:=40854650880) (c:=40855142400) (lo:=1746929199) (mid:=1746949382) (hi:=1746969540) (u:=20183) (v:=20158) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854405120=1746939254 :=
  positive_midpoint (a:=40854159360) (b:=40854405120) (c:=40854650880) (lo:=1746929199) (mid:=1746939254) (hi:=1746949382) (u:=10055) (v:=10128) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854282240=1746934226 :=
  positive_midpoint (a:=40854159360) (b:=40854282240) (c:=40854405120) (lo:=1746929199) (mid:=1746934226) (hi:=1746939254) (u:=5027) (v:=5028) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854528000=1746944392 :=
  positive_midpoint (a:=40854405120) (b:=40854528000) (c:=40854650880) (lo:=1746939254) (mid:=1746944392) (hi:=1746949382) (u:=5138) (v:=4990) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854896640=1746959424 :=
  positive_midpoint (a:=40854650880) (b:=40854896640) (c:=40855142400) (lo:=1746949382) (mid:=1746959424) (hi:=1746969540) (u:=10042) (v:=10116) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40854773760=1746954388 :=
  positive_midpoint (a:=40854650880) (b:=40854773760) (c:=40854896640) (lo:=1746949382) (mid:=1746954388) (hi:=1746959424) (u:=5006) (v:=5036) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855019520=1746964537 :=
  positive_midpoint (a:=40854896640) (b:=40855019520) (c:=40855142400) (lo:=1746959424) (mid:=1746964537) (hi:=1746969540) (u:=5113) (v:=5003) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855633920=1746989673 :=
  positive_midpoint (a:=40855142400) (b:=40855633920) (c:=40856125440) (lo:=1746969540) (mid:=1746989673) (hi:=1747009805) (u:=20133) (v:=20132) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855388160=1746979575 :=
  positive_midpoint (a:=40855142400) (b:=40855388160) (c:=40855633920) (lo:=1746969540) (mid:=1746979575) (hi:=1746989673) (u:=10035) (v:=10098) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855265280=1746974574 :=
  positive_midpoint (a:=40855142400) (b:=40855265280) (c:=40855388160) (lo:=1746969540) (mid:=1746974574) (hi:=1746979575) (u:=5034) (v:=5001) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855511040=1746984664 :=
  positive_midpoint (a:=40855388160) (b:=40855511040) (c:=40855633920) (lo:=1746979575) (mid:=1746984664) (hi:=1746989673) (u:=5089) (v:=5009) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855879680=1746999779 :=
  positive_midpoint (a:=40855633920) (b:=40855879680) (c:=40856125440) (lo:=1746989673) (mid:=1746999779) (hi:=1747009805) (u:=10106) (v:=10026) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40855756800=1746994734 :=
  positive_midpoint (a:=40855633920) (b:=40855756800) (c:=40855879680) (lo:=1746989673) (mid:=1746994734) (hi:=1746999779) (u:=5061) (v:=5045) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40856002560=1747004743 :=
  positive_midpoint (a:=40855879680) (b:=40856002560) (c:=40856125440) (lo:=1746999779) (mid:=1747004743) (hi:=1747009805) (u:=4964) (v:=5062) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank244787FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40851842622:ℕ).primeCounting=1746834526 := c476 h0 h1
theorem rank244781FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40852843970:ℕ).primeCounting=1746875479 := c485 h0 h1
end ConfirmedCensus40796282880To41299599360
