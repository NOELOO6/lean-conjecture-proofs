module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c480 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229358080=1017919797 :=
  positive_midpoint (a:=23226040320) (b:=23229358080) (c:=23232798720) (lo:=1017780557) (mid:=1017919797) (hi:=1018063831) (u:=139240) (v:=144034) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227883520=1017857921 :=
  positive_midpoint (a:=23226040320) (b:=23227883520) (c:=23229358080) (lo:=1017780557) (mid:=1017857921) (hi:=1017919797) (u:=77364) (v:=61876) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226900480=1017816506 :=
  positive_midpoint (a:=23226040320) (b:=23226900480) (c:=23227883520) (lo:=1017780557) (mid:=1017816506) (hi:=1017857921) (u:=35949) (v:=41415) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226483766=1017799170 :=
  positive_midpoint (a:=23226040320) (b:=23226483766) (c:=23226900480) (lo:=1017780557) (mid:=1017799170) (hi:=1017816506) (u:=18613) (v:=17336) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226286080=1017790841 :=
  positive_midpoint (a:=23226040320) (b:=23226286080) (c:=23226483766) (lo:=1017780557) (mid:=1017790841) (hi:=1017799170) (u:=10284) (v:=8329) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226163200=1017785674 :=
  positive_midpoint (a:=23226040320) (b:=23226163200) (c:=23226286080) (lo:=1017780557) (mid:=1017785674) (hi:=1017790841) (u:=5117) (v:=5167) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226408960=1017796071 :=
  positive_midpoint (a:=23226286080) (b:=23226408960) (c:=23226483766) (lo:=1017790841) (mid:=1017796071) (hi:=1017799170) (u:=5230) (v:=3099) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226654720=1017806308 :=
  positive_midpoint (a:=23226483766) (b:=23226654720) (c:=23226900480) (lo:=1017799170) (mid:=1017806308) (hi:=1017816506) (u:=7138) (v:=10198) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226531840=1017801155 :=
  positive_midpoint (a:=23226483766) (b:=23226531840) (c:=23226654720) (lo:=1017799170) (mid:=1017801155) (hi:=1017806308) (u:=1985) (v:=5153) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226777600=1017811406 :=
  positive_midpoint (a:=23226654720) (b:=23226777600) (c:=23226900480) (lo:=1017806308) (mid:=1017811406) (hi:=1017816506) (u:=5098) (v:=5100) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227392000=1017837175 :=
  positive_midpoint (a:=23226900480) (b:=23227392000) (c:=23227883520) (lo:=1017816506) (mid:=1017837175) (hi:=1017857921) (u:=20669) (v:=20746) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227146240=1017826818 :=
  positive_midpoint (a:=23226900480) (b:=23227146240) (c:=23227392000) (lo:=1017816506) (mid:=1017826818) (hi:=1017837175) (u:=10312) (v:=10357) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227023360=1017821719 :=
  positive_midpoint (a:=23226900480) (b:=23227023360) (c:=23227146240) (lo:=1017816506) (mid:=1017821719) (hi:=1017826818) (u:=5213) (v:=5099) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227269120=1017832027 :=
  positive_midpoint (a:=23227146240) (b:=23227269120) (c:=23227392000) (lo:=1017826818) (mid:=1017832027) (hi:=1017837175) (u:=5209) (v:=5148) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227637760=1017847490 :=
  positive_midpoint (a:=23227392000) (b:=23227637760) (c:=23227883520) (lo:=1017837175) (mid:=1017847490) (hi:=1017857921) (u:=10315) (v:=10431) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227514880=1017842350 :=
  positive_midpoint (a:=23227392000) (b:=23227514880) (c:=23227637760) (lo:=1017837175) (mid:=1017842350) (hi:=1017847490) (u:=5175) (v:=5140) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227760640=1017852681 :=
  positive_midpoint (a:=23227637760) (b:=23227760640) (c:=23227883520) (lo:=1017847490) (mid:=1017852681) (hi:=1017857921) (u:=5191) (v:=5240) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228497920=1017883671 :=
  positive_midpoint (a:=23227883520) (b:=23228497920) (c:=23229358080) (lo:=1017857921) (mid:=1017883671) (hi:=1017919797) (u:=25750) (v:=36126) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228129280=1017868142 :=
  positive_midpoint (a:=23227883520) (b:=23228129280) (c:=23228497920) (lo:=1017857921) (mid:=1017868142) (hi:=1017883671) (u:=10221) (v:=15529) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228006400=1017863057 :=
  positive_midpoint (a:=23227883520) (b:=23228006400) (c:=23228129280) (lo:=1017857921) (mid:=1017863057) (hi:=1017868142) (u:=5136) (v:=5085) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23227886472=1017858042 :=
  positive_midpoint (a:=23227883520) (b:=23227886472) (c:=23228006400) (lo:=1017857921) (mid:=1017858042) (hi:=1017863057) (u:=121) (v:=5015) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228102288=1017867028 :=
  positive_midpoint (a:=23228006400) (b:=23228102288) (c:=23228129280) (lo:=1017863057) (mid:=1017867028) (hi:=1017868142) (u:=3971) (v:=1114) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228252160=1017873361 :=
  positive_midpoint (a:=23228129280) (b:=23228252160) (c:=23228497920) (lo:=1017868142) (mid:=1017873361) (hi:=1017883671) (u:=5219) (v:=10310) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228210197=1017871580 :=
  positive_midpoint (a:=23228129280) (b:=23228210197) (c:=23228252160) (lo:=1017868142) (mid:=1017871580) (hi:=1017873361) (u:=3438) (v:=1781) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228375040=1017878536 :=
  positive_midpoint (a:=23228252160) (b:=23228375040) (c:=23228497920) (lo:=1017873361) (mid:=1017878536) (hi:=1017883671) (u:=5175) (v:=5135) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228866560=1017899193 :=
  positive_midpoint (a:=23228497920) (b:=23228866560) (c:=23229358080) (lo:=1017883671) (mid:=1017899193) (hi:=1017919797) (u:=15522) (v:=20604) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228743680=1017893969 :=
  positive_midpoint (a:=23228497920) (b:=23228743680) (c:=23228866560) (lo:=1017883671) (mid:=1017893969) (hi:=1017899193) (u:=10298) (v:=5224) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228620800=1017888842 :=
  positive_midpoint (a:=23228497920) (b:=23228620800) (c:=23228743680) (lo:=1017883671) (mid:=1017888842) (hi:=1017893969) (u:=5171) (v:=5127) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228857675=1017898807 :=
  positive_midpoint (a:=23228743680) (b:=23228857675) (c:=23228866560) (lo:=1017893969) (mid:=1017898807) (hi:=1017899193) (u:=4838) (v:=386) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229112320=1017909550 :=
  positive_midpoint (a:=23228866560) (b:=23229112320) (c:=23229358080) (lo:=1017899193) (mid:=1017909550) (hi:=1017919797) (u:=10357) (v:=10247) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23228989440=1017904382 :=
  positive_midpoint (a:=23228866560) (b:=23228989440) (c:=23229112320) (lo:=1017899193) (mid:=1017904382) (hi:=1017909550) (u:=5189) (v:=5168) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229235200=1017914683 :=
  positive_midpoint (a:=23229112320) (b:=23229235200) (c:=23229358080) (lo:=1017909550) (mid:=1017914683) (hi:=1017919797) (u:=5133) (v:=5114) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231201280=1017996840 :=
  positive_midpoint (a:=23229358080) (b:=23231201280) (c:=23232798720) (lo:=1017919797) (mid:=1017996840) (hi:=1018063831) (u:=77043) (v:=66991) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230218240=1017955775 :=
  positive_midpoint (a:=23229358080) (b:=23230218240) (c:=23231201280) (lo:=1017919797) (mid:=1017955775) (hi:=1017996840) (u:=35978) (v:=41065) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229726720=1017935315 :=
  positive_midpoint (a:=23229358080) (b:=23229726720) (c:=23230218240) (lo:=1017919797) (mid:=1017935315) (hi:=1017955775) (u:=15518) (v:=20460) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229505189=1017926011 :=
  positive_midpoint (a:=23229358080) (b:=23229505189) (c:=23229726720) (lo:=1017919797) (mid:=1017926011) (hi:=1017935315) (u:=6214) (v:=9304) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229480960=1017924986 :=
  positive_midpoint (a:=23229358080) (b:=23229480960) (c:=23229505189) (lo:=1017919797) (mid:=1017924986) (hi:=1017926011) (u:=5189) (v:=1025) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229603840=1017930095 :=
  positive_midpoint (a:=23229505189) (b:=23229603840) (c:=23229726720) (lo:=1017926011) (mid:=1017930095) (hi:=1017935315) (u:=4084) (v:=5220) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229972480=1017945691 :=
  positive_midpoint (a:=23229726720) (b:=23229972480) (c:=23230218240) (lo:=1017935315) (mid:=1017945691) (hi:=1017955775) (u:=10376) (v:=10084) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23229849600=1017940556 :=
  positive_midpoint (a:=23229726720) (b:=23229849600) (c:=23229972480) (lo:=1017935315) (mid:=1017940556) (hi:=1017945691) (u:=5241) (v:=5135) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230095360=1017950690 :=
  positive_midpoint (a:=23229972480) (b:=23230095360) (c:=23230218240) (lo:=1017945691) (mid:=1017950690) (hi:=1017955775) (u:=4999) (v:=5085) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230709760=1017976397 :=
  positive_midpoint (a:=23230218240) (b:=23230709760) (c:=23231201280) (lo:=1017955775) (mid:=1017976397) (hi:=1017996840) (u:=20622) (v:=20443) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230464000=1017966008 :=
  positive_midpoint (a:=23230218240) (b:=23230464000) (c:=23230709760) (lo:=1017955775) (mid:=1017966008) (hi:=1017976397) (u:=10233) (v:=10389) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230341120=1017960916 :=
  positive_midpoint (a:=23230218240) (b:=23230341120) (c:=23230464000) (lo:=1017955775) (mid:=1017960916) (hi:=1017966008) (u:=5141) (v:=5092) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230586880=1017971179 :=
  positive_midpoint (a:=23230464000) (b:=23230586880) (c:=23230709760) (lo:=1017966008) (mid:=1017971179) (hi:=1017976397) (u:=5171) (v:=5218) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230955520=1017986528 :=
  positive_midpoint (a:=23230709760) (b:=23230955520) (c:=23231201280) (lo:=1017976397) (mid:=1017986528) (hi:=1017996840) (u:=10131) (v:=10312) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23230832640=1017981456 :=
  positive_midpoint (a:=23230709760) (b:=23230832640) (c:=23230955520) (lo:=1017976397) (mid:=1017981456) (hi:=1017986528) (u:=5059) (v:=5072) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231078400=1017991685 :=
  positive_midpoint (a:=23230955520) (b:=23231078400) (c:=23231201280) (lo:=1017986528) (mid:=1017991685) (hi:=1017996840) (u:=5157) (v:=5155) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232061440=1018032952 :=
  positive_midpoint (a:=23231201280) (b:=23232061440) (c:=23232798720) (lo:=1017996840) (mid:=1018032952) (hi:=1018063831) (u:=36112) (v:=30879) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231569920=1018012184 :=
  positive_midpoint (a:=23231201280) (b:=23231569920) (c:=23232061440) (lo:=1017996840) (mid:=1018012184) (hi:=1018032952) (u:=15344) (v:=20768) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231340007=1018002649 :=
  positive_midpoint (a:=23231201280) (b:=23231340007) (c:=23231569920) (lo:=1017996840) (mid:=1018002649) (hi:=1018012184) (u:=5809) (v:=9535) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231324160=1018001976 :=
  positive_midpoint (a:=23231201280) (b:=23231324160) (c:=23231340007) (lo:=1017996840) (mid:=1018001976) (hi:=1018002649) (u:=5136) (v:=673) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231447040=1018007060 :=
  positive_midpoint (a:=23231340007) (b:=23231447040) (c:=23231569920) (lo:=1018002649) (mid:=1018007060) (hi:=1018012184) (u:=4411) (v:=5124) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231815680=1018022476 :=
  positive_midpoint (a:=23231569920) (b:=23231815680) (c:=23232061440) (lo:=1018012184) (mid:=1018022476) (hi:=1018032952) (u:=10292) (v:=10476) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231692800=1018017330 :=
  positive_midpoint (a:=23231569920) (b:=23231692800) (c:=23231815680) (lo:=1018012184) (mid:=1018017330) (hi:=1018022476) (u:=5146) (v:=5146) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23231938560=1018027753 :=
  positive_midpoint (a:=23231815680) (b:=23231938560) (c:=23232061440) (lo:=1018022476) (mid:=1018027753) (hi:=1018032952) (u:=5277) (v:=5199) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232430080=1018048354 :=
  positive_midpoint (a:=23232061440) (b:=23232430080) (c:=23232798720) (lo:=1018032952) (mid:=1018048354) (hi:=1018063831) (u:=15402) (v:=15477) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232307200=1018043300 :=
  positive_midpoint (a:=23232061440) (b:=23232307200) (c:=23232430080) (lo:=1018032952) (mid:=1018043300) (hi:=1018048354) (u:=10348) (v:=5054) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232184320=1018038061 :=
  positive_midpoint (a:=23232061440) (b:=23232184320) (c:=23232307200) (lo:=1018032952) (mid:=1018038061) (hi:=1018043300) (u:=5109) (v:=5239) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232419448=1018047914 :=
  positive_midpoint (a:=23232307200) (b:=23232419448) (c:=23232430080) (lo:=1018043300) (mid:=1018047914) (hi:=1018048354) (u:=4614) (v:=440) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232675840=1018058648 :=
  positive_midpoint (a:=23232430080) (b:=23232675840) (c:=23232798720) (lo:=1018048354) (mid:=1018058648) (hi:=1018063831) (u:=10294) (v:=5183) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232552960=1018053468 :=
  positive_midpoint (a:=23232430080) (b:=23232552960) (c:=23232675840) (lo:=1018048354) (mid:=1018053468) (hi:=1018058648) (u:=5114) (v:=5180) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232743300=1018061433 :=
  positive_midpoint (a:=23232675840) (b:=23232743300) (c:=23232798720) (lo:=1018058648) (mid:=1018061433) (hi:=1018063831) (u:=2785) (v:=2398) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank430543FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23226483765:ℕ).primeCounting=1017799170 := c452 h0 h1
theorem rank430517FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23227886471:ℕ).primeCounting=1017858042 := c465 h0 h1
theorem rank430513FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23228102287:ℕ).primeCounting=1017867028 := c467 h0 h1
theorem rank430511FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23228210196:ℕ).primeCounting=1017871580 := c469 h0 h1
theorem rank430499FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23228857674:ℕ).primeCounting=1017898807 := c475 h0 h1
theorem rank430487FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23229505188:ℕ).primeCounting=1017926011 := c482 h0 h1
theorem rank430453FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23231340006:ℕ).primeCounting=1018002649 := c498 h0 h1
theorem rank430433FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23232419447:ℕ).primeCounting=1018047914 := c507 h0 h1
theorem rank430427FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23232743299:ℕ).primeCounting=1018061433 := c511 h0 h1
end ConfirmedCensus23180206080To23683522560
