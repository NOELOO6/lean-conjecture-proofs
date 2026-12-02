module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c480 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348016640=1726207666 :=
  positive_midpoint (a:=40344330240) (b:=40348016640) (c:=40351825920) (lo:=1726056623) (mid:=1726207666) (hi:=1726363550) (u:=151043) (v:=155884) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346296320=1726137255 :=
  positive_midpoint (a:=40344330240) (b:=40346296320) (c:=40348016640) (lo:=1726056623) (mid:=1726137255) (hi:=1726207666) (u:=80632) (v:=70411) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345313280=1726096944 :=
  positive_midpoint (a:=40344330240) (b:=40345313280) (c:=40346296320) (lo:=1726056623) (mid:=1726096944) (hi:=1726137255) (u:=40321) (v:=40311) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344821760=1726076638 :=
  positive_midpoint (a:=40344330240) (b:=40344821760) (c:=40345313280) (lo:=1726056623) (mid:=1726076638) (hi:=1726096944) (u:=20015) (v:=20306) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344576000=1726066608 :=
  positive_midpoint (a:=40344330240) (b:=40344576000) (c:=40344821760) (lo:=1726056623) (mid:=1726066608) (hi:=1726076638) (u:=9985) (v:=10030) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344453120=1726061607 :=
  positive_midpoint (a:=40344330240) (b:=40344453120) (c:=40344576000) (lo:=1726056623) (mid:=1726061607) (hi:=1726066608) (u:=4984) (v:=5001) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344698880=1726071646 :=
  positive_midpoint (a:=40344576000) (b:=40344698880) (c:=40344821760) (lo:=1726066608) (mid:=1726071646) (hi:=1726076638) (u:=5038) (v:=4992) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345067520=1726086804 :=
  positive_midpoint (a:=40344821760) (b:=40345067520) (c:=40345313280) (lo:=1726076638) (mid:=1726086804) (hi:=1726096944) (u:=10166) (v:=10140) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344944640=1726081730 :=
  positive_midpoint (a:=40344821760) (b:=40344944640) (c:=40345067520) (lo:=1726076638) (mid:=1726081730) (hi:=1726086804) (u:=5092) (v:=5074) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345190400=1726091896 :=
  positive_midpoint (a:=40345067520) (b:=40345190400) (c:=40345313280) (lo:=1726086804) (mid:=1726091896) (hi:=1726096944) (u:=5092) (v:=5048) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345804800=1726117194 :=
  positive_midpoint (a:=40345313280) (b:=40345804800) (c:=40346296320) (lo:=1726096944) (mid:=1726117194) (hi:=1726137255) (u:=20250) (v:=20061) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345559040=1726107004 :=
  positive_midpoint (a:=40345313280) (b:=40345559040) (c:=40345804800) (lo:=1726096944) (mid:=1726107004) (hi:=1726117194) (u:=10060) (v:=10190) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345436160=1726102021 :=
  positive_midpoint (a:=40345313280) (b:=40345436160) (c:=40345559040) (lo:=1726096944) (mid:=1726102021) (hi:=1726107004) (u:=5077) (v:=4983) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345681920=1726112152 :=
  positive_midpoint (a:=40345559040) (b:=40345681920) (c:=40345804800) (lo:=1726107004) (mid:=1726112152) (hi:=1726117194) (u:=5148) (v:=5042) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346050560=1726127133 :=
  positive_midpoint (a:=40345804800) (b:=40346050560) (c:=40346296320) (lo:=1726117194) (mid:=1726127133) (hi:=1726137255) (u:=9939) (v:=10122) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40345927680=1726122147 :=
  positive_midpoint (a:=40345804800) (b:=40345927680) (c:=40346050560) (lo:=1726117194) (mid:=1726122147) (hi:=1726127133) (u:=4953) (v:=4986) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346173440=1726132207 :=
  positive_midpoint (a:=40346050560) (b:=40346173440) (c:=40346296320) (lo:=1726127133) (mid:=1726132207) (hi:=1726137255) (u:=5074) (v:=5048) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347156480=1726172404 :=
  positive_midpoint (a:=40346296320) (b:=40347156480) (c:=40348016640) (lo:=1726137255) (mid:=1726172404) (hi:=1726207666) (u:=35149) (v:=35262) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346664960=1726152274 :=
  positive_midpoint (a:=40346296320) (b:=40346664960) (c:=40347156480) (lo:=1726137255) (mid:=1726152274) (hi:=1726172404) (u:=15019) (v:=20130) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346495706=1726145330 :=
  positive_midpoint (a:=40346296320) (b:=40346495706) (c:=40346664960) (lo:=1726137255) (mid:=1726145330) (hi:=1726152274) (u:=8075) (v:=6944) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346419200=1726142232 :=
  positive_midpoint (a:=40346296320) (b:=40346419200) (c:=40346495706) (lo:=1726137255) (mid:=1726142232) (hi:=1726145330) (u:=4977) (v:=3098) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346542080=1726147226 :=
  positive_midpoint (a:=40346495706) (b:=40346542080) (c:=40346664960) (lo:=1726145330) (mid:=1726147226) (hi:=1726152274) (u:=1896) (v:=5048) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346910720=1726162316 :=
  positive_midpoint (a:=40346664960) (b:=40346910720) (c:=40347156480) (lo:=1726152274) (mid:=1726162316) (hi:=1726172404) (u:=10042) (v:=10088) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40346787840=1726157348 :=
  positive_midpoint (a:=40346664960) (b:=40346787840) (c:=40346910720) (lo:=1726152274) (mid:=1726157348) (hi:=1726162316) (u:=5074) (v:=4968) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347033600=1726167348 :=
  positive_midpoint (a:=40346910720) (b:=40347033600) (c:=40347156480) (lo:=1726162316) (mid:=1726167348) (hi:=1726172404) (u:=5032) (v:=5056) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347525120=1726187406 :=
  positive_midpoint (a:=40347156480) (b:=40347525120) (c:=40348016640) (lo:=1726172404) (mid:=1726187406) (hi:=1726207666) (u:=15002) (v:=20260) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347402240=1726182404 :=
  positive_midpoint (a:=40347156480) (b:=40347402240) (c:=40347525120) (lo:=1726172404) (mid:=1726182404) (hi:=1726187406) (u:=10000) (v:=5002) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347279360=1726177425 :=
  positive_midpoint (a:=40347156480) (b:=40347279360) (c:=40347402240) (lo:=1726172404) (mid:=1726177425) (hi:=1726182404) (u:=5021) (v:=4979) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347472433=1726185276 :=
  positive_midpoint (a:=40347402240) (b:=40347472433) (c:=40347525120) (lo:=1726182404) (mid:=1726185276) (hi:=1726187406) (u:=2872) (v:=2130) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347770880=1726197528 :=
  positive_midpoint (a:=40347525120) (b:=40347770880) (c:=40348016640) (lo:=1726187406) (mid:=1726197528) (hi:=1726207666) (u:=10122) (v:=10138) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347648000=1726192457 :=
  positive_midpoint (a:=40347525120) (b:=40347648000) (c:=40347770880) (lo:=1726187406) (mid:=1726192457) (hi:=1726197528) (u:=5051) (v:=5071) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40347893760=1726202610 :=
  positive_midpoint (a:=40347770880) (b:=40347893760) (c:=40348016640) (lo:=1726197528) (mid:=1726202610) (hi:=1726207666) (u:=5082) (v:=5056) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349982720=1726288140 :=
  positive_midpoint (a:=40348016640) (b:=40349982720) (c:=40351825920) (lo:=1726207666) (mid:=1726288140) (hi:=1726363550) (u:=80474) (v:=75410) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348999680=1726247883 :=
  positive_midpoint (a:=40348016640) (b:=40348999680) (c:=40349982720) (lo:=1726207666) (mid:=1726247883) (hi:=1726288140) (u:=40217) (v:=40257) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348508160=1726227819 :=
  positive_midpoint (a:=40348016640) (b:=40348508160) (c:=40348999680) (lo:=1726207666) (mid:=1726227819) (hi:=1726247883) (u:=20153) (v:=20064) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348262400=1726217711 :=
  positive_midpoint (a:=40348016640) (b:=40348262400) (c:=40348508160) (lo:=1726207666) (mid:=1726217711) (hi:=1726227819) (u:=10045) (v:=10108) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348139520=1726212699 :=
  positive_midpoint (a:=40348016640) (b:=40348139520) (c:=40348262400) (lo:=1726207666) (mid:=1726212699) (hi:=1726217711) (u:=5033) (v:=5012) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348385280=1726222735 :=
  positive_midpoint (a:=40348262400) (b:=40348385280) (c:=40348508160) (lo:=1726217711) (mid:=1726222735) (hi:=1726227819) (u:=5024) (v:=5084) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348753920=1726237857 :=
  positive_midpoint (a:=40348508160) (b:=40348753920) (c:=40348999680) (lo:=1726227819) (mid:=1726237857) (hi:=1726247883) (u:=10038) (v:=10026) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348631040=1726232803 :=
  positive_midpoint (a:=40348508160) (b:=40348631040) (c:=40348753920) (lo:=1726227819) (mid:=1726232803) (hi:=1726237857) (u:=4984) (v:=5054) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40348876800=1726242889 :=
  positive_midpoint (a:=40348753920) (b:=40348876800) (c:=40348999680) (lo:=1726237857) (mid:=1726242889) (hi:=1726247883) (u:=5032) (v:=4994) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349491200=1726268005 :=
  positive_midpoint (a:=40348999680) (b:=40349491200) (c:=40349982720) (lo:=1726247883) (mid:=1726268005) (hi:=1726288140) (u:=20122) (v:=20135) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349245440=1726257920 :=
  positive_midpoint (a:=40348999680) (b:=40349245440) (c:=40349491200) (lo:=1726247883) (mid:=1726257920) (hi:=1726268005) (u:=10037) (v:=10085) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349122560=1726252895 :=
  positive_midpoint (a:=40348999680) (b:=40349122560) (c:=40349245440) (lo:=1726247883) (mid:=1726252895) (hi:=1726257920) (u:=5012) (v:=5025) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349368320=1726262963 :=
  positive_midpoint (a:=40349245440) (b:=40349368320) (c:=40349491200) (lo:=1726257920) (mid:=1726262963) (hi:=1726268005) (u:=5043) (v:=5042) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349736960=1726278046 :=
  positive_midpoint (a:=40349491200) (b:=40349736960) (c:=40349982720) (lo:=1726268005) (mid:=1726278046) (hi:=1726288140) (u:=10041) (v:=10094) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349614080=1726272931 :=
  positive_midpoint (a:=40349491200) (b:=40349614080) (c:=40349736960) (lo:=1726268005) (mid:=1726272931) (hi:=1726278046) (u:=4926) (v:=5115) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40349859840=1726283040 :=
  positive_midpoint (a:=40349736960) (b:=40349859840) (c:=40349982720) (lo:=1726278046) (mid:=1726283040) (hi:=1726288140) (u:=4994) (v:=5100) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350842880=1726323283 :=
  positive_midpoint (a:=40349982720) (b:=40350842880) (c:=40351825920) (lo:=1726288140) (mid:=1726323283) (hi:=1726363550) (u:=35143) (v:=40267) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350402899=1726305356 :=
  positive_midpoint (a:=40349982720) (b:=40350402899) (c:=40350842880) (lo:=1726288140) (mid:=1726305356) (hi:=1726323283) (u:=17216) (v:=17927) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350228480=1726298294 :=
  positive_midpoint (a:=40349982720) (b:=40350228480) (c:=40350402899) (lo:=1726288140) (mid:=1726298294) (hi:=1726305356) (u:=10154) (v:=7062) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350105600=1726293205 :=
  positive_midpoint (a:=40349982720) (b:=40350105600) (c:=40350228480) (lo:=1726288140) (mid:=1726293205) (hi:=1726298294) (u:=5065) (v:=5089) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350351360=1726303242 :=
  positive_midpoint (a:=40350228480) (b:=40350351360) (c:=40350402899) (lo:=1726298294) (mid:=1726303242) (hi:=1726305356) (u:=4948) (v:=2114) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350597120=1726313321 :=
  positive_midpoint (a:=40350402899) (b:=40350597120) (c:=40350842880) (lo:=1726305356) (mid:=1726313321) (hi:=1726323283) (u:=7965) (v:=9962) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350474240=1726308303 :=
  positive_midpoint (a:=40350402899) (b:=40350474240) (c:=40350597120) (lo:=1726305356) (mid:=1726308303) (hi:=1726313321) (u:=2947) (v:=5018) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350720000=1726318320 :=
  positive_midpoint (a:=40350597120) (b:=40350720000) (c:=40350842880) (lo:=1726313321) (mid:=1726318320) (hi:=1726323283) (u:=4999) (v:=4963) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40351334400=1726343439 :=
  positive_midpoint (a:=40350842880) (b:=40351334400) (c:=40351825920) (lo:=1726323283) (mid:=1726343439) (hi:=1726363550) (u:=20156) (v:=20111) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40351088640=1726333423 :=
  positive_midpoint (a:=40350842880) (b:=40351088640) (c:=40351334400) (lo:=1726323283) (mid:=1726333423) (hi:=1726343439) (u:=10140) (v:=10016) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40350965760=1726328368 :=
  positive_midpoint (a:=40350842880) (b:=40350965760) (c:=40351088640) (lo:=1726323283) (mid:=1726328368) (hi:=1726333423) (u:=5085) (v:=5055) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40351211520=1726338477 :=
  positive_midpoint (a:=40351088640) (b:=40351211520) (c:=40351334400) (lo:=1726333423) (mid:=1726338477) (hi:=1726343439) (u:=5054) (v:=4962) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40351580160=1726353583 :=
  positive_midpoint (a:=40351334400) (b:=40351580160) (c:=40351825920) (lo:=1726343439) (mid:=1726353583) (hi:=1726363550) (u:=10144) (v:=9967) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40351457280=1726348535 :=
  positive_midpoint (a:=40351334400) (b:=40351457280) (c:=40351580160) (lo:=1726343439) (mid:=1726348535) (hi:=1726353583) (u:=5096) (v:=5048) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40351703040=1726358476 :=
  positive_midpoint (a:=40351580160) (b:=40351703040) (c:=40351825920) (lo:=1726353583) (mid:=1726358476) (hi:=1726363550) (u:=4893) (v:=5074) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank247853FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40346495705:ℕ).primeCounting=1726145330 := c466 h0 h1
theorem rank247847FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40347472432:ℕ).primeCounting=1726185276 := c475 h0 h1
theorem rank247829FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40350402898:ℕ).primeCounting=1726305356 := c500 h0 h1
end ConfirmedCensus40292966400To40796282880
