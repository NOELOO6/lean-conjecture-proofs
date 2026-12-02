module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Boundaries
import ConfirmedCensus41802915840To42306232320Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem c480 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859194880=1788041452 :=
  positive_midpoint (a:=41855385600) (b:=41859194880) (c:=41862758400) (lo:=1787885755) (mid:=1788041452) (hi:=1788186803) (u:=155697) (v:=145351) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857351680=1787966248 :=
  positive_midpoint (a:=41855385600) (b:=41857351680) (c:=41859194880) (lo:=1787885755) (mid:=1787966248) (hi:=1788041452) (u:=80493) (v:=75204) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856368640=1787925871 :=
  positive_midpoint (a:=41855385600) (b:=41856368640) (c:=41857351680) (lo:=1787885755) (mid:=1787925871) (hi:=1787966248) (u:=40116) (v:=40377) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41855877120=1787905762 :=
  positive_midpoint (a:=41855385600) (b:=41855877120) (c:=41856368640) (lo:=1787885755) (mid:=1787905762) (hi:=1787925871) (u:=20007) (v:=20109) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41855631360=1787895782 :=
  positive_midpoint (a:=41855385600) (b:=41855631360) (c:=41855877120) (lo:=1787885755) (mid:=1787895782) (hi:=1787905762) (u:=10027) (v:=9980) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41855508480=1787890722 :=
  positive_midpoint (a:=41855385600) (b:=41855508480) (c:=41855631360) (lo:=1787885755) (mid:=1787890722) (hi:=1787895782) (u:=4967) (v:=5060) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41855754240=1787900769 :=
  positive_midpoint (a:=41855631360) (b:=41855754240) (c:=41855877120) (lo:=1787895782) (mid:=1787900769) (hi:=1787905762) (u:=4987) (v:=4993) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856122880=1787915780 :=
  positive_midpoint (a:=41855877120) (b:=41856122880) (c:=41856368640) (lo:=1787905762) (mid:=1787915780) (hi:=1787925871) (u:=10018) (v:=10091) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856000000=1787910798 :=
  positive_midpoint (a:=41855877120) (b:=41856000000) (c:=41856122880) (lo:=1787905762) (mid:=1787910798) (hi:=1787915780) (u:=5036) (v:=4982) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856245760=1787920883 :=
  positive_midpoint (a:=41856122880) (b:=41856245760) (c:=41856368640) (lo:=1787915780) (mid:=1787920883) (hi:=1787925871) (u:=5103) (v:=4988) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856860160=1787946043 :=
  positive_midpoint (a:=41856368640) (b:=41856860160) (c:=41857351680) (lo:=1787925871) (mid:=1787946043) (hi:=1787966248) (u:=20172) (v:=20205) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856614400=1787936029 :=
  positive_midpoint (a:=41856368640) (b:=41856614400) (c:=41856860160) (lo:=1787925871) (mid:=1787936029) (hi:=1787946043) (u:=10158) (v:=10014) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856491520=1787930971 :=
  positive_midpoint (a:=41856368640) (b:=41856491520) (c:=41856614400) (lo:=1787925871) (mid:=1787930971) (hi:=1787936029) (u:=5100) (v:=5058) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856737280=1787941063 :=
  positive_midpoint (a:=41856614400) (b:=41856737280) (c:=41856860160) (lo:=1787936029) (mid:=1787941063) (hi:=1787946043) (u:=5034) (v:=4980) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857105920=1787956084 :=
  positive_midpoint (a:=41856860160) (b:=41857105920) (c:=41857351680) (lo:=1787946043) (mid:=1787956084) (hi:=1787966248) (u:=10041) (v:=10164) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41856983040=1787951044 :=
  positive_midpoint (a:=41856860160) (b:=41856983040) (c:=41857105920) (lo:=1787946043) (mid:=1787951044) (hi:=1787956084) (u:=5001) (v:=5040) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857228800=1787961156 :=
  positive_midpoint (a:=41857105920) (b:=41857228800) (c:=41857351680) (lo:=1787956084) (mid:=1787961156) (hi:=1787966248) (u:=5072) (v:=5092) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858334720=1788006413 :=
  positive_midpoint (a:=41857351680) (b:=41858334720) (c:=41859194880) (lo:=1787966248) (mid:=1788006413) (hi:=1788041452) (u:=40165) (v:=35039) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857843200=1787986288 :=
  positive_midpoint (a:=41857351680) (b:=41857843200) (c:=41858334720) (lo:=1787966248) (mid:=1787986288) (hi:=1788006413) (u:=20040) (v:=20125) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857597440=1787976323 :=
  positive_midpoint (a:=41857351680) (b:=41857597440) (c:=41857843200) (lo:=1787966248) (mid:=1787976323) (hi:=1787986288) (u:=10075) (v:=9965) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857474560=1787971320 :=
  positive_midpoint (a:=41857351680) (b:=41857474560) (c:=41857597440) (lo:=1787966248) (mid:=1787971320) (hi:=1787976323) (u:=5072) (v:=5003) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857720320=1787981318 :=
  positive_midpoint (a:=41857597440) (b:=41857720320) (c:=41857843200) (lo:=1787976323) (mid:=1787981318) (hi:=1787986288) (u:=4995) (v:=4970) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858088960=1787996409 :=
  positive_midpoint (a:=41857843200) (b:=41858088960) (c:=41858334720) (lo:=1787986288) (mid:=1787996409) (hi:=1788006413) (u:=10121) (v:=10004) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41857966080=1787991370 :=
  positive_midpoint (a:=41857843200) (b:=41857966080) (c:=41858088960) (lo:=1787986288) (mid:=1787991370) (hi:=1787996409) (u:=5082) (v:=5039) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858211840=1788001506 :=
  positive_midpoint (a:=41858088960) (b:=41858211840) (c:=41858334720) (lo:=1787996409) (mid:=1788001506) (hi:=1788006413) (u:=5097) (v:=4907) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858826240=1788026335 :=
  positive_midpoint (a:=41858334720) (b:=41858826240) (c:=41859194880) (lo:=1788006413) (mid:=1788026335) (hi:=1788041452) (u:=19922) (v:=15117) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858580480=1788016385 :=
  positive_midpoint (a:=41858334720) (b:=41858580480) (c:=41858826240) (lo:=1788006413) (mid:=1788016385) (hi:=1788026335) (u:=9972) (v:=9950) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858457600=1788011405 :=
  positive_midpoint (a:=41858334720) (b:=41858457600) (c:=41858580480) (lo:=1788006413) (mid:=1788011405) (hi:=1788016385) (u:=4992) (v:=4980) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858703360=1788021402 :=
  positive_midpoint (a:=41858580480) (b:=41858703360) (c:=41858826240) (lo:=1788016385) (mid:=1788021402) (hi:=1788026335) (u:=5017) (v:=4933) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859043856=1788035237 :=
  positive_midpoint (a:=41858826240) (b:=41859043856) (c:=41859194880) (lo:=1788026335) (mid:=1788035237) (hi:=1788041452) (u:=8902) (v:=6215) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41858949120=1788031299 :=
  positive_midpoint (a:=41858826240) (b:=41858949120) (c:=41859043856) (lo:=1788026335) (mid:=1788031299) (hi:=1788035237) (u:=4964) (v:=3938) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859072000=1788036404 :=
  positive_midpoint (a:=41859043856) (b:=41859072000) (c:=41859194880) (lo:=1788035237) (mid:=1788036404) (hi:=1788041452) (u:=1167) (v:=5048) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861160960=1788121530 :=
  positive_midpoint (a:=41859194880) (b:=41861160960) (c:=41862758400) (lo:=1788041452) (mid:=1788121530) (hi:=1788186803) (u:=80078) (v:=65273) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860177920=1788081528 :=
  positive_midpoint (a:=41859194880) (b:=41860177920) (c:=41861160960) (lo:=1788041452) (mid:=1788081528) (hi:=1788121530) (u:=40076) (v:=40002) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859686400=1788061497 :=
  positive_midpoint (a:=41859194880) (b:=41859686400) (c:=41860177920) (lo:=1788041452) (mid:=1788061497) (hi:=1788081528) (u:=20045) (v:=20031) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859440640=1788051473 :=
  positive_midpoint (a:=41859194880) (b:=41859440640) (c:=41859686400) (lo:=1788041452) (mid:=1788051473) (hi:=1788061497) (u:=10021) (v:=10024) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859317760=1788046517 :=
  positive_midpoint (a:=41859194880) (b:=41859317760) (c:=41859440640) (lo:=1788041452) (mid:=1788046517) (hi:=1788051473) (u:=5065) (v:=4956) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859563520=1788056458 :=
  positive_midpoint (a:=41859440640) (b:=41859563520) (c:=41859686400) (lo:=1788051473) (mid:=1788056458) (hi:=1788061497) (u:=4985) (v:=5039) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859932160=1788071569 :=
  positive_midpoint (a:=41859686400) (b:=41859932160) (c:=41860177920) (lo:=1788061497) (mid:=1788071569) (hi:=1788081528) (u:=10072) (v:=9959) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41859809280=1788066620 :=
  positive_midpoint (a:=41859686400) (b:=41859809280) (c:=41859932160) (lo:=1788061497) (mid:=1788066620) (hi:=1788071569) (u:=5123) (v:=4949) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860055040=1788076487 :=
  positive_midpoint (a:=41859932160) (b:=41860055040) (c:=41860177920) (lo:=1788071569) (mid:=1788076487) (hi:=1788081528) (u:=4918) (v:=5041) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860669440=1788101536 :=
  positive_midpoint (a:=41860177920) (b:=41860669440) (c:=41861160960) (lo:=1788081528) (mid:=1788101536) (hi:=1788121530) (u:=20008) (v:=19994) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860423680=1788091465 :=
  positive_midpoint (a:=41860177920) (b:=41860423680) (c:=41860669440) (lo:=1788081528) (mid:=1788091465) (hi:=1788101536) (u:=9937) (v:=10071) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860300800=1788086505 :=
  positive_midpoint (a:=41860177920) (b:=41860300800) (c:=41860423680) (lo:=1788081528) (mid:=1788086505) (hi:=1788091465) (u:=4977) (v:=4960) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860546560=1788096567 :=
  positive_midpoint (a:=41860423680) (b:=41860546560) (c:=41860669440) (lo:=1788091465) (mid:=1788096567) (hi:=1788101536) (u:=5102) (v:=4969) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860915200=1788111515 :=
  positive_midpoint (a:=41860669440) (b:=41860915200) (c:=41861160960) (lo:=1788101536) (mid:=1788111515) (hi:=1788121530) (u:=9979) (v:=10015) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41860792320=1788106536 :=
  positive_midpoint (a:=41860669440) (b:=41860792320) (c:=41860915200) (lo:=1788101536) (mid:=1788106536) (hi:=1788111515) (u:=5000) (v:=4979) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861038080=1788116583 :=
  positive_midpoint (a:=41860915200) (b:=41861038080) (c:=41861160960) (lo:=1788111515) (mid:=1788116583) (hi:=1788121530) (u:=5068) (v:=4947) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862021120=1788156656 :=
  positive_midpoint (a:=41861160960) (b:=41862021120) (c:=41862758400) (lo:=1788121530) (mid:=1788156656) (hi:=1788186803) (u:=35126) (v:=30147) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861529600=1788136667 :=
  positive_midpoint (a:=41861160960) (b:=41861529600) (c:=41862021120) (lo:=1788121530) (mid:=1788136667) (hi:=1788156656) (u:=15137) (v:=19989) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861406720=1788131611 :=
  positive_midpoint (a:=41861160960) (b:=41861406720) (c:=41861529600) (lo:=1788121530) (mid:=1788131611) (hi:=1788136667) (u:=10081) (v:=5056) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861283840=1788126578 :=
  positive_midpoint (a:=41861160960) (b:=41861283840) (c:=41861406720) (lo:=1788121530) (mid:=1788126578) (hi:=1788131611) (u:=5048) (v:=5033) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861497051=1788135348 :=
  positive_midpoint (a:=41861406720) (b:=41861497051) (c:=41861529600) (lo:=1788131611) (mid:=1788135348) (hi:=1788136667) (u:=3737) (v:=1319) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861775360=1788146628 :=
  positive_midpoint (a:=41861529600) (b:=41861775360) (c:=41862021120) (lo:=1788136667) (mid:=1788146628) (hi:=1788156656) (u:=9961) (v:=10028) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861652480=1788141665 :=
  positive_midpoint (a:=41861529600) (b:=41861652480) (c:=41861775360) (lo:=1788136667) (mid:=1788141665) (hi:=1788146628) (u:=4998) (v:=4963) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41861898240=1788151634 :=
  positive_midpoint (a:=41861775360) (b:=41861898240) (c:=41862021120) (lo:=1788146628) (mid:=1788151634) (hi:=1788156656) (u:=5006) (v:=5022) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862389760=1788171736 :=
  positive_midpoint (a:=41862021120) (b:=41862389760) (c:=41862758400) (lo:=1788156656) (mid:=1788171736) (hi:=1788186803) (u:=15080) (v:=15067) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862198017=1788163914 :=
  positive_midpoint (a:=41862021120) (b:=41862198017) (c:=41862389760) (lo:=1788156656) (mid:=1788163914) (hi:=1788171736) (u:=7258) (v:=7822) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862144000=1788161670 :=
  positive_midpoint (a:=41862021120) (b:=41862144000) (c:=41862198017) (lo:=1788156656) (mid:=1788161670) (hi:=1788163914) (u:=5014) (v:=2244) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862266880=1788166721 :=
  positive_midpoint (a:=41862198017) (b:=41862266880) (c:=41862389760) (lo:=1788163914) (mid:=1788166721) (hi:=1788171736) (u:=2807) (v:=5015) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862548509=1788178130 :=
  positive_midpoint (a:=41862389760) (b:=41862548509) (c:=41862758400) (lo:=1788171736) (mid:=1788178130) (hi:=1788186803) (u:=6394) (v:=8673) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862512640=1788176660 :=
  positive_midpoint (a:=41862389760) (b:=41862512640) (c:=41862548509) (lo:=1788171736) (mid:=1788176660) (hi:=1788178130) (u:=4924) (v:=1470) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862635520=1788181699 :=
  positive_midpoint (a:=41862548509) (b:=41862635520) (c:=41862758400) (lo:=1788178130) (mid:=1788181699) (hi:=1788186803) (u:=3569) (v:=5104) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank238897FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41859043855:ℕ).primeCounting=1788035237 := c478 h0 h1
theorem rank238883FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41861497050:ℕ).primeCounting=1788135348 := c499 h0 h1
theorem rank238879FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41862198016:ℕ).primeCounting=1788163914 := c506 h0 h1
theorem rank238877FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41862548508:ℕ).primeCounting=1788178130 := c510 h0 h1
end ConfirmedCensus41802915840To42306232320
