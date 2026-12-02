module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25696788480To26200104960Boundaries
import ConfirmedCensus25696788480To26200104960Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25696788480To26200104960
theorem c480 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748520960=1123228368 :=
  positive_midpoint (a:=25744957440) (b:=25748520960) (c:=25752023466) (lo:=1123079907) (mid:=1123228368) (hi:=1123374190) (u:=148461) (v:=145822) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746800640=1123156628 :=
  positive_midpoint (a:=25744957440) (b:=25746800640) (c:=25748520960) (lo:=1123079907) (mid:=1123156628) (hi:=1123228368) (u:=76721) (v:=71740) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745940480=1123120885 :=
  positive_midpoint (a:=25744957440) (b:=25745940480) (c:=25746800640) (lo:=1123079907) (mid:=1123120885) (hi:=1123156628) (u:=40978) (v:=35743) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745448960=1123100395 :=
  positive_midpoint (a:=25744957440) (b:=25745448960) (c:=25745940480) (lo:=1123079907) (mid:=1123100395) (hi:=1123120885) (u:=20488) (v:=20490) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745203200=1123090143 :=
  positive_midpoint (a:=25744957440) (b:=25745203200) (c:=25745448960) (lo:=1123079907) (mid:=1123090143) (hi:=1123100395) (u:=10236) (v:=10252) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745080320=1123085135 :=
  positive_midpoint (a:=25744957440) (b:=25745080320) (c:=25745203200) (lo:=1123079907) (mid:=1123085135) (hi:=1123090143) (u:=5228) (v:=5008) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745326080=1123095211 :=
  positive_midpoint (a:=25745203200) (b:=25745326080) (c:=25745448960) (lo:=1123090143) (mid:=1123095211) (hi:=1123100395) (u:=5068) (v:=5184) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745694720=1123110607 :=
  positive_midpoint (a:=25745448960) (b:=25745694720) (c:=25745940480) (lo:=1123100395) (mid:=1123110607) (hi:=1123120885) (u:=10212) (v:=10278) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745571840=1123105570 :=
  positive_midpoint (a:=25745448960) (b:=25745571840) (c:=25745694720) (lo:=1123100395) (mid:=1123105570) (hi:=1123110607) (u:=5175) (v:=5037) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25745817600=1123115757 :=
  positive_midpoint (a:=25745694720) (b:=25745817600) (c:=25745940480) (lo:=1123110607) (mid:=1123115757) (hi:=1123120885) (u:=5150) (v:=5128) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746432000=1123141378 :=
  positive_midpoint (a:=25745940480) (b:=25746432000) (c:=25746800640) (lo:=1123120885) (mid:=1123141378) (hi:=1123156628) (u:=20493) (v:=15250) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746186240=1123131177 :=
  positive_midpoint (a:=25745940480) (b:=25746186240) (c:=25746432000) (lo:=1123120885) (mid:=1123131177) (hi:=1123141378) (u:=10292) (v:=10201) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746063360=1123126029 :=
  positive_midpoint (a:=25745940480) (b:=25746063360) (c:=25746186240) (lo:=1123120885) (mid:=1123126029) (hi:=1123131177) (u:=5144) (v:=5148) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746309120=1123136306 :=
  positive_midpoint (a:=25746186240) (b:=25746309120) (c:=25746432000) (lo:=1123131177) (mid:=1123136306) (hi:=1123141378) (u:=5129) (v:=5072) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746554880=1123146412 :=
  positive_midpoint (a:=25746432000) (b:=25746554880) (c:=25746800640) (lo:=1123141378) (mid:=1123146412) (hi:=1123156628) (u:=5034) (v:=10216) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746454070=1123142319 :=
  positive_midpoint (a:=25746432000) (b:=25746454070) (c:=25746554880) (lo:=1123141378) (mid:=1123142319) (hi:=1123146412) (u:=941) (v:=4093) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746677760=1123151618 :=
  positive_midpoint (a:=25746554880) (b:=25746677760) (c:=25746800640) (lo:=1123146412) (mid:=1123151618) (hi:=1123156628) (u:=5206) (v:=5010) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747660800=1123192498 :=
  positive_midpoint (a:=25746800640) (b:=25747660800) (c:=25748520960) (lo:=1123156628) (mid:=1123192498) (hi:=1123228368) (u:=35870) (v:=35870) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747249551=1123175379 :=
  positive_midpoint (a:=25746800640) (b:=25747249551) (c:=25747660800) (lo:=1123156628) (mid:=1123175379) (hi:=1123192498) (u:=18751) (v:=17119) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747046400=1123166882 :=
  positive_midpoint (a:=25746800640) (b:=25747046400) (c:=25747249551) (lo:=1123156628) (mid:=1123166882) (hi:=1123175379) (u:=10254) (v:=8497) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25746923520=1123161770 :=
  positive_midpoint (a:=25746800640) (b:=25746923520) (c:=25747046400) (lo:=1123156628) (mid:=1123161770) (hi:=1123166882) (u:=5142) (v:=5112) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747169280=1123172036 :=
  positive_midpoint (a:=25747046400) (b:=25747169280) (c:=25747249551) (lo:=1123166882) (mid:=1123172036) (hi:=1123175379) (u:=5154) (v:=3343) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747415040=1123182296 :=
  positive_midpoint (a:=25747249551) (b:=25747415040) (c:=25747660800) (lo:=1123175379) (mid:=1123182296) (hi:=1123192498) (u:=6917) (v:=10202) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747292160=1123177157 :=
  positive_midpoint (a:=25747249551) (b:=25747292160) (c:=25747415040) (lo:=1123175379) (mid:=1123177157) (hi:=1123182296) (u:=1778) (v:=5139) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747537920=1123187436 :=
  positive_midpoint (a:=25747415040) (b:=25747537920) (c:=25747660800) (lo:=1123182296) (mid:=1123187436) (hi:=1123192498) (u:=5140) (v:=5062) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748152320=1123213073 :=
  positive_midpoint (a:=25747660800) (b:=25748152320) (c:=25748520960) (lo:=1123192498) (mid:=1123213073) (hi:=1123228368) (u:=20575) (v:=15295) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747906560=1123202818 :=
  positive_midpoint (a:=25747660800) (b:=25747906560) (c:=25748152320) (lo:=1123192498) (mid:=1123202818) (hi:=1123213073) (u:=10320) (v:=10255) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25747783680=1123197666 :=
  positive_midpoint (a:=25747660800) (b:=25747783680) (c:=25747906560) (lo:=1123192498) (mid:=1123197666) (hi:=1123202818) (u:=5168) (v:=5152) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748029440=1123207943 :=
  positive_midpoint (a:=25747906560) (b:=25748029440) (c:=25748152320) (lo:=1123202818) (mid:=1123207943) (hi:=1123213073) (u:=5125) (v:=5130) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748398080=1123223182 :=
  positive_midpoint (a:=25748152320) (b:=25748398080) (c:=25748520960) (lo:=1123213073) (mid:=1123223182) (hi:=1123228368) (u:=10109) (v:=5186) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748275200=1123218152 :=
  positive_midpoint (a:=25748152320) (b:=25748275200) (c:=25748398080) (lo:=1123213073) (mid:=1123218152) (hi:=1123223182) (u:=5079) (v:=5030) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748442863=1123225078 :=
  positive_midpoint (a:=25748398080) (b:=25748442863) (c:=25748520960) (lo:=1123223182) (mid:=1123225078) (hi:=1123228368) (u:=1896) (v:=3290) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750118400=1123294825 :=
  positive_midpoint (a:=25748520960) (b:=25750118400) (c:=25752023466) (lo:=1123228368) (mid:=1123294825) (hi:=1123374190) (u:=66457) (v:=79365) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749258240=1123259104 :=
  positive_midpoint (a:=25748520960) (b:=25749258240) (c:=25750118400) (lo:=1123228368) (mid:=1123259104) (hi:=1123294825) (u:=30736) (v:=35721) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748889600=1123243732 :=
  positive_midpoint (a:=25748520960) (b:=25748889600) (c:=25749258240) (lo:=1123228368) (mid:=1123243732) (hi:=1123259104) (u:=15364) (v:=15372) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748708059=1123236226 :=
  positive_midpoint (a:=25748520960) (b:=25748708059) (c:=25748889600) (lo:=1123228368) (mid:=1123236226) (hi:=1123243732) (u:=7858) (v:=7506) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748643840=1123233491 :=
  positive_midpoint (a:=25748520960) (b:=25748643840) (c:=25748708059) (lo:=1123228368) (mid:=1123233491) (hi:=1123236226) (u:=5123) (v:=2735) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25748766720=1123238653 :=
  positive_midpoint (a:=25748708059) (b:=25748766720) (c:=25748889600) (lo:=1123236226) (mid:=1123238653) (hi:=1123243732) (u:=2427) (v:=5079) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749105863=1123252713 :=
  positive_midpoint (a:=25748889600) (b:=25749105863) (c:=25749258240) (lo:=1123243732) (mid:=1123252713) (hi:=1123259104) (u:=8981) (v:=6391) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749012480=1123248853 :=
  positive_midpoint (a:=25748889600) (b:=25749012480) (c:=25749105863) (lo:=1123243732) (mid:=1123248853) (hi:=1123252713) (u:=5121) (v:=3860) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749135360=1123253931 :=
  positive_midpoint (a:=25749105863) (b:=25749135360) (c:=25749258240) (lo:=1123252713) (mid:=1123253931) (hi:=1123259104) (u:=1218) (v:=5173) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749749760=1123279645 :=
  positive_midpoint (a:=25749258240) (b:=25749749760) (c:=25750118400) (lo:=1123259104) (mid:=1123279645) (hi:=1123294825) (u:=20541) (v:=15180) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749504000=1123269415 :=
  positive_midpoint (a:=25749258240) (b:=25749504000) (c:=25749749760) (lo:=1123259104) (mid:=1123269415) (hi:=1123279645) (u:=10311) (v:=10230) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749381120=1123264196 :=
  positive_midpoint (a:=25749258240) (b:=25749381120) (c:=25749504000) (lo:=1123259104) (mid:=1123264196) (hi:=1123269415) (u:=5092) (v:=5219) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749626880=1123274501 :=
  positive_midpoint (a:=25749504000) (b:=25749626880) (c:=25749749760) (lo:=1123269415) (mid:=1123274501) (hi:=1123279645) (u:=5086) (v:=5144) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749901507=1123285879 :=
  positive_midpoint (a:=25749749760) (b:=25749901507) (c:=25750118400) (lo:=1123279645) (mid:=1123285879) (hi:=1123294825) (u:=6234) (v:=8946) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749872640=1123284707 :=
  positive_midpoint (a:=25749749760) (b:=25749872640) (c:=25749901507) (lo:=1123279645) (mid:=1123284707) (hi:=1123285879) (u:=5062) (v:=1172) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25749995520=1123289783 :=
  positive_midpoint (a:=25749901507) (b:=25749995520) (c:=25750118400) (lo:=1123285879) (mid:=1123289783) (hi:=1123294825) (u:=3904) (v:=5042) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751101440=1123335838 :=
  positive_midpoint (a:=25750118400) (b:=25751101440) (c:=25752023466) (lo:=1123294825) (mid:=1123335838) (hi:=1123374190) (u:=41013) (v:=38352) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750609920=1123315387 :=
  positive_midpoint (a:=25750118400) (b:=25750609920) (c:=25751101440) (lo:=1123294825) (mid:=1123315387) (hi:=1123335838) (u:=20562) (v:=20451) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750364160=1123305125 :=
  positive_midpoint (a:=25750118400) (b:=25750364160) (c:=25750609920) (lo:=1123294825) (mid:=1123305125) (hi:=1123315387) (u:=10300) (v:=10262) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750241280=1123299939 :=
  positive_midpoint (a:=25750118400) (b:=25750241280) (c:=25750364160) (lo:=1123294825) (mid:=1123299939) (hi:=1123305125) (u:=5114) (v:=5186) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750487040=1123310272 :=
  positive_midpoint (a:=25750364160) (b:=25750487040) (c:=25750609920) (lo:=1123305125) (mid:=1123310272) (hi:=1123315387) (u:=5147) (v:=5115) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750855680=1123325647 :=
  positive_midpoint (a:=25750609920) (b:=25750855680) (c:=25751101440) (lo:=1123315387) (mid:=1123325647) (hi:=1123335838) (u:=10260) (v:=10191) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750732800=1123320525 :=
  positive_midpoint (a:=25750609920) (b:=25750732800) (c:=25750855680) (lo:=1123315387) (mid:=1123320525) (hi:=1123325647) (u:=5138) (v:=5122) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25750978560=1123330789 :=
  positive_midpoint (a:=25750855680) (b:=25750978560) (c:=25751101440) (lo:=1123325647) (mid:=1123330789) (hi:=1123335838) (u:=5142) (v:=5049) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751592960=1123356274 :=
  positive_midpoint (a:=25751101440) (b:=25751592960) (c:=25752023466) (lo:=1123335838) (mid:=1123356274) (hi:=1123374190) (u:=20436) (v:=17916) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751347200=1123346024 :=
  positive_midpoint (a:=25751101440) (b:=25751347200) (c:=25751592960) (lo:=1123335838) (mid:=1123346024) (hi:=1123356274) (u:=10186) (v:=10250) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751224320=1123340876 :=
  positive_midpoint (a:=25751101440) (b:=25751224320) (c:=25751347200) (lo:=1123335838) (mid:=1123340876) (hi:=1123346024) (u:=5038) (v:=5148) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751470080=1123351085 :=
  positive_midpoint (a:=25751347200) (b:=25751470080) (c:=25751592960) (lo:=1123346024) (mid:=1123351085) (hi:=1123356274) (u:=5061) (v:=5189) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751838720=1123366445 :=
  positive_midpoint (a:=25751592960) (b:=25751838720) (c:=25752023466) (lo:=1123356274) (mid:=1123366445) (hi:=1123374190) (u:=10171) (v:=7745) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751715840=1123361374 :=
  positive_midpoint (a:=25751592960) (b:=25751715840) (c:=25751838720) (lo:=1123356274) (mid:=1123361374) (hi:=1123366445) (u:=5100) (v:=5071) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25751961600=1123371606 :=
  positive_midpoint (a:=25751838720) (b:=25751961600) (c:=25752023466) (lo:=1123366445) (mid:=1123371606) (hi:=1123374190) (u:=5161) (v:=2584) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank388403FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25746454069:ℕ).primeCounting=1123142319 := c461 h0 h1
theorem rank388391FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25747249550:ℕ).primeCounting=1123175379 := c468 h0 h1
theorem rank388373FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25748442862:ℕ).primeCounting=1123225078 := c479 h0 h1
theorem rank388369FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25748708058:ℕ).primeCounting=1123236226 := c482 h0 h1
theorem rank388363FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25749105862:ℕ).primeCounting=1123252713 := c486 h0 h1
theorem rank388351FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25749901506:ℕ).primeCounting=1123285879 := c494 h0 h1
end ConfirmedCensus25696788480To26200104960
