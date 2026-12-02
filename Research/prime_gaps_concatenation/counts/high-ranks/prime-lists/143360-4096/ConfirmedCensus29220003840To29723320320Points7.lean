module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c480 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272965120=1269855656 :=
  positive_midpoint (a:=29269647360) (b:=29272965120) (c:=29276528640) (lo:=1269717715) (mid:=1269855656) (hi:=1270003375) (u:=137941) (v:=147719) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271367680=1269789373 :=
  positive_midpoint (a:=29269647360) (b:=29271367680) (c:=29272965120) (lo:=1269717715) (mid:=1269789373) (hi:=1269855656) (u:=71658) (v:=66283) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270491540=1269752776 :=
  positive_midpoint (a:=29269647360) (b:=29270491540) (c:=29271367680) (lo:=1269717715) (mid:=1269752776) (hi:=1269789373) (u:=35061) (v:=36597) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270016000=1269732992 :=
  positive_midpoint (a:=29269647360) (b:=29270016000) (c:=29270491540) (lo:=1269717715) (mid:=1269732992) (hi:=1269752776) (u:=15277) (v:=19784) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29269893120=1269727866 :=
  positive_midpoint (a:=29269647360) (b:=29269893120) (c:=29270016000) (lo:=1269717715) (mid:=1269727866) (hi:=1269732992) (u:=10151) (v:=5126) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29269770240=1269722730 :=
  positive_midpoint (a:=29269647360) (b:=29269770240) (c:=29269893120) (lo:=1269717715) (mid:=1269722730) (hi:=1269727866) (u:=5015) (v:=5136) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29269977492=1269731405 :=
  positive_midpoint (a:=29269893120) (b:=29269977492) (c:=29270016000) (lo:=1269727866) (mid:=1269731405) (hi:=1269732992) (u:=3539) (v:=1587) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270261760=1269743299 :=
  positive_midpoint (a:=29270016000) (b:=29270261760) (c:=29270491540) (lo:=1269732992) (mid:=1269743299) (hi:=1269752776) (u:=10307) (v:=9477) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270138880=1269738194 :=
  positive_midpoint (a:=29270016000) (b:=29270138880) (c:=29270261760) (lo:=1269732992) (mid:=1269738194) (hi:=1269743299) (u:=5202) (v:=5105) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270384640=1269748371 :=
  positive_midpoint (a:=29270261760) (b:=29270384640) (c:=29270491540) (lo:=1269743299) (mid:=1269748371) (hi:=1269752776) (u:=5072) (v:=4405) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270876160=1269768924 :=
  positive_midpoint (a:=29270491540) (b:=29270876160) (c:=29271367680) (lo:=1269752776) (mid:=1269768924) (hi:=1269789373) (u:=16148) (v:=20449) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270630400=1269758558 :=
  positive_midpoint (a:=29270491540) (b:=29270630400) (c:=29270876160) (lo:=1269752776) (mid:=1269758558) (hi:=1269768924) (u:=5782) (v:=10366) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270507520=1269753434 :=
  positive_midpoint (a:=29270491540) (b:=29270507520) (c:=29270630400) (lo:=1269752776) (mid:=1269753434) (hi:=1269758558) (u:=658) (v:=5124) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270753280=1269763698 :=
  positive_midpoint (a:=29270630400) (b:=29270753280) (c:=29270876160) (lo:=1269758558) (mid:=1269763698) (hi:=1269768924) (u:=5140) (v:=5226) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271121920=1269779128 :=
  positive_midpoint (a:=29270876160) (b:=29271121920) (c:=29271367680) (lo:=1269768924) (mid:=1269779128) (hi:=1269789373) (u:=10204) (v:=10245) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29270999040=1269773932 :=
  positive_midpoint (a:=29270876160) (b:=29270999040) (c:=29271121920) (lo:=1269768924) (mid:=1269773932) (hi:=1269779128) (u:=5008) (v:=5196) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271244800=1269784218 :=
  positive_midpoint (a:=29271121920) (b:=29271244800) (c:=29271367680) (lo:=1269779128) (mid:=1269784218) (hi:=1269789373) (u:=5090) (v:=5155) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272104960=1269820017 :=
  positive_midpoint (a:=29271367680) (b:=29272104960) (c:=29272965120) (lo:=1269789373) (mid:=1269820017) (hi:=1269855656) (u:=30644) (v:=35639) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271736320=1269804741 :=
  positive_midpoint (a:=29271367680) (b:=29271736320) (c:=29272104960) (lo:=1269789373) (mid:=1269804741) (hi:=1269820017) (u:=15368) (v:=15276) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271519690=1269795729 :=
  positive_midpoint (a:=29271367680) (b:=29271519690) (c:=29271736320) (lo:=1269789373) (mid:=1269795729) (hi:=1269804741) (u:=6356) (v:=9012) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271490560=1269794494 :=
  positive_midpoint (a:=29271367680) (b:=29271490560) (c:=29271519690) (lo:=1269789373) (mid:=1269794494) (hi:=1269795729) (u:=5121) (v:=1235) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271613440=1269799607 :=
  positive_midpoint (a:=29271519690) (b:=29271613440) (c:=29271736320) (lo:=1269795729) (mid:=1269799607) (hi:=1269804741) (u:=3878) (v:=5134) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271982080=1269814940 :=
  positive_midpoint (a:=29271736320) (b:=29271982080) (c:=29272104960) (lo:=1269804741) (mid:=1269814940) (hi:=1269820017) (u:=10199) (v:=5077) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29271859200=1269809892 :=
  positive_midpoint (a:=29271736320) (b:=29271859200) (c:=29271982080) (lo:=1269804741) (mid:=1269809892) (hi:=1269814940) (u:=5151) (v:=5048) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272033792=1269817095 :=
  positive_midpoint (a:=29271982080) (b:=29272033792) (c:=29272104960) (lo:=1269814940) (mid:=1269817095) (hi:=1269820017) (u:=2155) (v:=2922) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272547912=1269838340 :=
  positive_midpoint (a:=29272104960) (b:=29272547912) (c:=29272965120) (lo:=1269820017) (mid:=1269838340) (hi:=1269855656) (u:=18323) (v:=17316) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272350720=1269830239 :=
  positive_midpoint (a:=29272104960) (b:=29272350720) (c:=29272547912) (lo:=1269820017) (mid:=1269830239) (hi:=1269838340) (u:=10222) (v:=8101) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272227840=1269825095 :=
  positive_midpoint (a:=29272104960) (b:=29272227840) (c:=29272350720) (lo:=1269820017) (mid:=1269825095) (hi:=1269830239) (u:=5078) (v:=5144) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272473600=1269835338 :=
  positive_midpoint (a:=29272350720) (b:=29272473600) (c:=29272547912) (lo:=1269830239) (mid:=1269835338) (hi:=1269838340) (u:=5099) (v:=3002) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272719360=1269845514 :=
  positive_midpoint (a:=29272547912) (b:=29272719360) (c:=29272965120) (lo:=1269838340) (mid:=1269845514) (hi:=1269855656) (u:=7174) (v:=10142) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272596480=1269840330 :=
  positive_midpoint (a:=29272547912) (b:=29272596480) (c:=29272719360) (lo:=1269838340) (mid:=1269840330) (hi:=1269845514) (u:=1990) (v:=5184) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29272842240=1269850560 :=
  positive_midpoint (a:=29272719360) (b:=29272842240) (c:=29272965120) (lo:=1269845514) (mid:=1269850560) (hi:=1269855656) (u:=5046) (v:=5096) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274685440=1269926888 :=
  positive_midpoint (a:=29272965120) (b:=29274685440) (c:=29276528640) (lo:=1269855656) (mid:=1269926888) (hi:=1270003375) (u:=71232) (v:=76487) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273825280=1269891358 :=
  positive_midpoint (a:=29272965120) (b:=29273825280) (c:=29274685440) (lo:=1269855656) (mid:=1269891358) (hi:=1269926888) (u:=35702) (v:=35530) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273456640=1269876128 :=
  positive_midpoint (a:=29272965120) (b:=29273456640) (c:=29273825280) (lo:=1269855656) (mid:=1269876128) (hi:=1269891358) (u:=20472) (v:=15230) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273210880=1269865834 :=
  positive_midpoint (a:=29272965120) (b:=29273210880) (c:=29273456640) (lo:=1269855656) (mid:=1269865834) (hi:=1269876128) (u:=10178) (v:=10294) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273088000=1269860708 :=
  positive_midpoint (a:=29272965120) (b:=29273088000) (c:=29273210880) (lo:=1269855656) (mid:=1269860708) (hi:=1269865834) (u:=5052) (v:=5126) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273333760=1269870949 :=
  positive_midpoint (a:=29273210880) (b:=29273333760) (c:=29273456640) (lo:=1269865834) (mid:=1269870949) (hi:=1269876128) (u:=5115) (v:=5179) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273702400=1269886248 :=
  positive_midpoint (a:=29273456640) (b:=29273702400) (c:=29273825280) (lo:=1269876128) (mid:=1269886248) (hi:=1269891358) (u:=10120) (v:=5110) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273579520=1269881171 :=
  positive_midpoint (a:=29273456640) (b:=29273579520) (c:=29273702400) (lo:=1269876128) (mid:=1269881171) (hi:=1269886248) (u:=5043) (v:=5077) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273747596=1269888136 :=
  positive_midpoint (a:=29273702400) (b:=29273747596) (c:=29273825280) (lo:=1269886248) (mid:=1269888136) (hi:=1269891358) (u:=1888) (v:=3222) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274261777=1269909370 :=
  positive_midpoint (a:=29273825280) (b:=29274261777) (c:=29274685440) (lo:=1269891358) (mid:=1269909370) (hi:=1269926888) (u:=18012) (v:=17518) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274071040=1269901509 :=
  positive_midpoint (a:=29273825280) (b:=29274071040) (c:=29274261777) (lo:=1269891358) (mid:=1269901509) (hi:=1269909370) (u:=10151) (v:=7861) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29273948160=1269896453 :=
  positive_midpoint (a:=29273825280) (b:=29273948160) (c:=29274071040) (lo:=1269891358) (mid:=1269896453) (hi:=1269901509) (u:=5095) (v:=5056) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274193920=1269906573 :=
  positive_midpoint (a:=29274071040) (b:=29274193920) (c:=29274261777) (lo:=1269901509) (mid:=1269906573) (hi:=1269909370) (u:=5064) (v:=2797) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274439680=1269916767 :=
  positive_midpoint (a:=29274261777) (b:=29274439680) (c:=29274685440) (lo:=1269909370) (mid:=1269916767) (hi:=1269926888) (u:=7397) (v:=10121) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274316800=1269911710 :=
  positive_midpoint (a:=29274261777) (b:=29274316800) (c:=29274439680) (lo:=1269909370) (mid:=1269911710) (hi:=1269916767) (u:=2340) (v:=5057) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274562560=1269921897 :=
  positive_midpoint (a:=29274439680) (b:=29274562560) (c:=29274685440) (lo:=1269916767) (mid:=1269921897) (hi:=1269926888) (u:=5130) (v:=4991) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275545600=1269962459 :=
  positive_midpoint (a:=29274685440) (b:=29275545600) (c:=29276528640) (lo:=1269926888) (mid:=1269962459) (hi:=1270003375) (u:=35571) (v:=40916) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275118784=1269944857 :=
  positive_midpoint (a:=29274685440) (b:=29275118784) (c:=29275545600) (lo:=1269926888) (mid:=1269944857) (hi:=1269962459) (u:=17969) (v:=17602) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274931200=1269937076 :=
  positive_midpoint (a:=29274685440) (b:=29274931200) (c:=29275118784) (lo:=1269926888) (mid:=1269937076) (hi:=1269944857) (u:=10188) (v:=7781) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29274808320=1269932014 :=
  positive_midpoint (a:=29274685440) (b:=29274808320) (c:=29274931200) (lo:=1269926888) (mid:=1269932014) (hi:=1269937076) (u:=5126) (v:=5062) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275054080=1269942160 :=
  positive_midpoint (a:=29274931200) (b:=29275054080) (c:=29275118784) (lo:=1269937076) (mid:=1269942160) (hi:=1269944857) (u:=5084) (v:=2697) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275299840=1269952326 :=
  positive_midpoint (a:=29275118784) (b:=29275299840) (c:=29275545600) (lo:=1269944857) (mid:=1269952326) (hi:=1269962459) (u:=7469) (v:=10133) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275176960=1269947223 :=
  positive_midpoint (a:=29275118784) (b:=29275176960) (c:=29275299840) (lo:=1269944857) (mid:=1269947223) (hi:=1269952326) (u:=2366) (v:=5103) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275422720=1269957385 :=
  positive_midpoint (a:=29275299840) (b:=29275422720) (c:=29275545600) (lo:=1269952326) (mid:=1269957385) (hi:=1269962459) (u:=5059) (v:=5074) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29276037120=1269982864 :=
  positive_midpoint (a:=29275545600) (b:=29276037120) (c:=29276528640) (lo:=1269962459) (mid:=1269982864) (hi:=1270003375) (u:=20405) (v:=20511) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275791360=1269972662 :=
  positive_midpoint (a:=29275545600) (b:=29275791360) (c:=29276037120) (lo:=1269962459) (mid:=1269972662) (hi:=1269982864) (u:=10203) (v:=10202) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275668480=1269967559 :=
  positive_midpoint (a:=29275545600) (b:=29275668480) (c:=29275791360) (lo:=1269962459) (mid:=1269967559) (hi:=1269972662) (u:=5100) (v:=5103) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29275914240=1269977793 :=
  positive_midpoint (a:=29275791360) (b:=29275914240) (c:=29276037120) (lo:=1269972662) (mid:=1269977793) (hi:=1269982864) (u:=5131) (v:=5071) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29276282880=1269993119 :=
  positive_midpoint (a:=29276037120) (b:=29276282880) (c:=29276528640) (lo:=1269982864) (mid:=1269993119) (hi:=1270003375) (u:=10255) (v:=10256) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29276160000=1269988008 :=
  positive_midpoint (a:=29276037120) (b:=29276160000) (c:=29276282880) (lo:=1269982864) (mid:=1269988008) (hi:=1269993119) (u:=5144) (v:=5111) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29276405760=1269998241 :=
  positive_midpoint (a:=29276282880) (b:=29276405760) (c:=29276528640) (lo:=1269993119) (mid:=1269998241) (hi:=1270003375) (u:=5122) (v:=5134) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank341647FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29269977491:ℕ).primeCounting=1269731405 := c451 h0 h1
theorem rank341641FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29270491539:ℕ).primeCounting=1269752776 := c456 h0 h1
theorem rank341629FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29271519689:ℕ).primeCounting=1269795729 := c466 h0 h1
theorem rank341623FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29272033791:ℕ).primeCounting=1269817095 := c471 h0 h1
theorem rank341617FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29272547911:ℕ).primeCounting=1269838340 := c476 h0 h1
theorem rank341603FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29273747595:ℕ).primeCounting=1269888136 := c487 h0 h1
theorem rank341597FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29274261776:ℕ).primeCounting=1269909370 := c492 h0 h1
theorem rank341587FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29275118783:ℕ).primeCounting=1269944857 := c500 h0 h1
end ConfirmedCensus29220003840To29723320320
