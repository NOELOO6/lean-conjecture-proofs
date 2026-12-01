module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13617192960To14120509440Boundaries
import ConfirmedCensus13617192960To14120509440Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem c480 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657251840=612762627 :=
  positive_midpoint (a:=13654917120) (b:=13657251840) (c:=13659727981) (lo:=612662770) (mid:=612762627) (hi:=612868974) (u:=99857) (v:=106347) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656023040=612710005 :=
  positive_midpoint (a:=13654917120) (b:=13656023040) (c:=13657251840) (lo:=612662770) (mid:=612710005) (hi:=612762627) (u:=47235) (v:=52622) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655531520=612689008 :=
  positive_midpoint (a:=13654917120) (b:=13655531520) (c:=13656023040) (lo:=612662770) (mid:=612689008) (hi:=612710005) (u:=26238) (v:=20997) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655176746=612673761 :=
  positive_midpoint (a:=13654917120) (b:=13655176746) (c:=13655531520) (lo:=612662770) (mid:=612673761) (hi:=612689008) (u:=10991) (v:=15247) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655040000=612667984 :=
  positive_midpoint (a:=13654917120) (b:=13655040000) (c:=13655176746) (lo:=612662770) (mid:=612667984) (hi:=612673761) (u:=5214) (v:=5777) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655027577=612667468 :=
  positive_midpoint (a:=13654917120) (b:=13655027577) (c:=13655040000) (lo:=612662770) (mid:=612667468) (hi:=612667984) (u:=4698) (v:=516) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655162880=612673162 :=
  positive_midpoint (a:=13655040000) (b:=13655162880) (c:=13655176746) (lo:=612667984) (mid:=612673162) (hi:=612673761) (u:=5178) (v:=599) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655400507=612683343 :=
  positive_midpoint (a:=13655176746) (b:=13655400507) (c:=13655531520) (lo:=612673761) (mid:=612683343) (hi:=612689008) (u:=9582) (v:=5665) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655285760=612678411 :=
  positive_midpoint (a:=13655176746) (b:=13655285760) (c:=13655400507) (lo:=612673761) (mid:=612678411) (hi:=612683343) (u:=4650) (v:=4932) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655408640=612683681 :=
  positive_midpoint (a:=13655400507) (b:=13655408640) (c:=13655531520) (lo:=612683343) (mid:=612683681) (hi:=612689008) (u:=338) (v:=5327) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655777280=612699464 :=
  positive_midpoint (a:=13655531520) (b:=13655777280) (c:=13656023040) (lo:=612689008) (mid:=612699464) (hi:=612710005) (u:=10456) (v:=10541) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655654400=612694283 :=
  positive_midpoint (a:=13655531520) (b:=13655654400) (c:=13655777280) (lo:=612689008) (mid:=612694283) (hi:=612699464) (u:=5275) (v:=5181) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655624274=612692953 :=
  positive_midpoint (a:=13655531520) (b:=13655624274) (c:=13655654400) (lo:=612689008) (mid:=612692953) (hi:=612694283) (u:=3945) (v:=1330) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655736161=612697719 :=
  positive_midpoint (a:=13655654400) (b:=13655736161) (c:=13655777280) (lo:=612694283) (mid:=612697719) (hi:=612699464) (u:=3436) (v:=1745) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655900160=612704762 :=
  positive_midpoint (a:=13655777280) (b:=13655900160) (c:=13656023040) (lo:=612699464) (mid:=612704762) (hi:=612710005) (u:=5298) (v:=5243) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655848049=612702503 :=
  positive_midpoint (a:=13655777280) (b:=13655848049) (c:=13655900160) (lo:=612699464) (mid:=612702503) (hi:=612704762) (u:=3039) (v:=2259) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13655922642=612705726 :=
  positive_midpoint (a:=13655900160) (b:=13655922642) (c:=13656023040) (lo:=612704762) (mid:=612705726) (hi:=612710005) (u:=964) (v:=4279) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656743222=612740835 :=
  positive_midpoint (a:=13656023040) (b:=13656743222) (c:=13657251840) (lo:=612710005) (mid:=612740835) (hi:=612762627) (u:=30830) (v:=21792) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656391680=612725777 :=
  positive_midpoint (a:=13656023040) (b:=13656391680) (c:=13656743222) (lo:=612710005) (mid:=612725777) (hi:=612740835) (u:=15772) (v:=15058) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656146427=612715279 :=
  positive_midpoint (a:=13656023040) (b:=13656146427) (c:=13656391680) (lo:=612710005) (mid:=612715279) (hi:=612725777) (u:=5274) (v:=10498) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656145920=612715255 :=
  positive_midpoint (a:=13656023040) (b:=13656145920) (c:=13656146427) (lo:=612710005) (mid:=612715255) (hi:=612715279) (u:=5250) (v:=24) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656268800=612720488 :=
  positive_midpoint (a:=13656146427) (b:=13656268800) (c:=13656391680) (lo:=612715279) (mid:=612720488) (hi:=612725777) (u:=5209) (v:=5289) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656514560=612731085 :=
  positive_midpoint (a:=13656391680) (b:=13656514560) (c:=13656743222) (lo:=612725777) (mid:=612731085) (hi:=612740835) (u:=5308) (v:=9750) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656407519=612726450 :=
  positive_midpoint (a:=13656391680) (b:=13656407519) (c:=13656514560) (lo:=612725777) (mid:=612726450) (hi:=612731085) (u:=673) (v:=4635) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656637440=612736315 :=
  positive_midpoint (a:=13656514560) (b:=13656637440) (c:=13656743222) (lo:=612731085) (mid:=612736315) (hi:=612740835) (u:=5230) (v:=4520) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656929731=612748799 :=
  positive_midpoint (a:=13656743222) (b:=13656929731) (c:=13657251840) (lo:=612740835) (mid:=612748799) (hi:=612762627) (u:=7964) (v:=13828) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656855127=612745619 :=
  positive_midpoint (a:=13656743222) (b:=13656855127) (c:=13656929731) (lo:=612740835) (mid:=612745619) (hi:=612748799) (u:=4784) (v:=3180) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656760320=612741568 :=
  positive_midpoint (a:=13656743222) (b:=13656760320) (c:=13656855127) (lo:=612740835) (mid:=612741568) (hi:=612745619) (u:=733) (v:=4051) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13656883200=612746800 :=
  positive_midpoint (a:=13656855127) (b:=13656883200) (c:=13656929731) (lo:=612745619) (mid:=612746800) (hi:=612748799) (u:=1181) (v:=1999) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657128960=612757321 :=
  positive_midpoint (a:=13656929731) (b:=13657128960) (c:=13657251840) (lo:=612748799) (mid:=612757321) (hi:=612762627) (u:=8522) (v:=5306) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657006080=612752126 :=
  positive_midpoint (a:=13656929731) (b:=13657006080) (c:=13657128960) (lo:=612748799) (mid:=612752126) (hi:=612757321) (u:=3327) (v:=5195) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657153549=612758417 :=
  positive_midpoint (a:=13657128960) (b:=13657153549) (c:=13657251840) (lo:=612757321) (mid:=612758417) (hi:=612762627) (u:=1096) (v:=4210) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658272748=612806521 :=
  positive_midpoint (a:=13657251840) (b:=13658272748) (c:=13659727981) (lo:=612762627) (mid:=612806521) (hi:=612868974) (u:=43894) (v:=62453) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657713126=612782540 :=
  positive_midpoint (a:=13657251840) (b:=13657713126) (c:=13658272748) (lo:=612762627) (mid:=612782540) (hi:=612806521) (u:=19913) (v:=23981) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657497600=612773237 :=
  positive_midpoint (a:=13657251840) (b:=13657497600) (c:=13657713126) (lo:=612762627) (mid:=612773237) (hi:=612782540) (u:=10610) (v:=9303) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657302765=612764815 :=
  positive_midpoint (a:=13657251840) (b:=13657302765) (c:=13657497600) (lo:=612762627) (mid:=612764815) (hi:=612773237) (u:=2188) (v:=8422) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657265461=612763208 :=
  positive_midpoint (a:=13657251840) (b:=13657265461) (c:=13657302765) (lo:=612762627) (mid:=612763208) (hi:=612764815) (u:=581) (v:=1607) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657374720=612767942 :=
  positive_midpoint (a:=13657302765) (b:=13657374720) (c:=13657497600) (lo:=612764815) (mid:=612767942) (hi:=612773237) (u:=3127) (v:=5295) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657620480=612778516 :=
  positive_midpoint (a:=13657497600) (b:=13657620480) (c:=13657713126) (lo:=612773237) (mid:=612778516) (hi:=612782540) (u:=5279) (v:=4024) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657526595=612774481 :=
  positive_midpoint (a:=13657497600) (b:=13657526595) (c:=13657620480) (lo:=612773237) (mid:=612774481) (hi:=612778516) (u:=1244) (v:=4035) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657638513=612779299 :=
  positive_midpoint (a:=13657620480) (b:=13657638513) (c:=13657713126) (lo:=612778516) (mid:=612779299) (hi:=612782540) (u:=783) (v:=3241) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657989120=612794313 :=
  positive_midpoint (a:=13657713126) (b:=13657989120) (c:=13658272748) (lo:=612782540) (mid:=612794313) (hi:=612806521) (u:=11773) (v:=12208) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657825046=612787380 :=
  positive_midpoint (a:=13657713126) (b:=13657825046) (c:=13657989120) (lo:=612782540) (mid:=612787380) (hi:=612794313) (u:=4840) (v:=6933) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657743360=612783885 :=
  positive_midpoint (a:=13657713126) (b:=13657743360) (c:=13657825046) (lo:=612782540) (mid:=612783885) (hi:=612787380) (u:=1345) (v:=3495) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13657866240=612789096 :=
  positive_midpoint (a:=13657825046) (b:=13657866240) (c:=13657989120) (lo:=612787380) (mid:=612789096) (hi:=612794313) (u:=1716) (v:=5217) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658112000=612799666 :=
  positive_midpoint (a:=13657989120) (b:=13658112000) (c:=13658272748) (lo:=612794313) (mid:=612799666) (hi:=612806521) (u:=5353) (v:=6855) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658048894=612796938 :=
  positive_midpoint (a:=13657989120) (b:=13658048894) (c:=13658112000) (lo:=612794313) (mid:=612796938) (hi:=612799666) (u:=2625) (v:=2728) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658234880=612804883 :=
  positive_midpoint (a:=13658112000) (b:=13658234880) (c:=13658272748) (lo:=612799666) (mid:=612804883) (hi:=612806521) (u:=5217) (v:=1638) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659095040=612841849 :=
  positive_midpoint (a:=13658272748) (b:=13659095040) (c:=13659727981) (lo:=612806521) (mid:=612841849) (hi:=612868974) (u:=35328) (v:=27125) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658720479=612825776 :=
  positive_midpoint (a:=13658272748) (b:=13658720479) (c:=13659095040) (lo:=612806521) (mid:=612825776) (hi:=612841849) (u:=19255) (v:=16073) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658480640=612815470 :=
  positive_midpoint (a:=13658272748) (b:=13658480640) (c:=13658720479) (lo:=612806521) (mid:=612815470) (hi:=612825776) (u:=8949) (v:=10306) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658357760=612810201 :=
  positive_midpoint (a:=13658272748) (b:=13658357760) (c:=13658480640) (lo:=612806521) (mid:=612810201) (hi:=612815470) (u:=3680) (v:=5269) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658603520=612820809 :=
  positive_midpoint (a:=13658480640) (b:=13658603520) (c:=13658720479) (lo:=612815470) (mid:=612820809) (hi:=612825776) (u:=5339) (v:=4967) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658849280=612831299 :=
  positive_midpoint (a:=13658720479) (b:=13658849280) (c:=13659095040) (lo:=612825776) (mid:=612831299) (hi:=612841849) (u:=5523) (v:=10550) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658726400=612826018 :=
  positive_midpoint (a:=13658720479) (b:=13658726400) (c:=13658849280) (lo:=612825776) (mid:=612826018) (hi:=612831299) (u:=242) (v:=5281) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13658972160=612836544 :=
  positive_midpoint (a:=13658849280) (b:=13658972160) (c:=13659095040) (lo:=612831299) (mid:=612836544) (hi:=612841849) (u:=5245) (v:=5305) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659392130=612854618 :=
  positive_midpoint (a:=13659095040) (b:=13659392130) (c:=13659727981) (lo:=612841849) (mid:=612854618) (hi:=612868974) (u:=12769) (v:=14356) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659317499=612851419 :=
  positive_midpoint (a:=13659095040) (b:=13659317499) (c:=13659392130) (lo:=612841849) (mid:=612851419) (hi:=612854618) (u:=9570) (v:=3199) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659217920=612847155 :=
  positive_midpoint (a:=13659095040) (b:=13659217920) (c:=13659317499) (lo:=612841849) (mid:=612847155) (hi:=612851419) (u:=5306) (v:=4264) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659340800=612852428 :=
  positive_midpoint (a:=13659317499) (b:=13659340800) (c:=13659392130) (lo:=612851419) (mid:=612852428) (hi:=612854618) (u:=1009) (v:=2190) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659586560=612862890 :=
  positive_midpoint (a:=13659392130) (b:=13659586560) (c:=13659727981) (lo:=612854618) (mid:=612862890) (hi:=612868974) (u:=8272) (v:=6084) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659463680=612857643 :=
  positive_midpoint (a:=13659392130) (b:=13659463680) (c:=13659586560) (lo:=612854618) (mid:=612857643) (hi:=612862890) (u:=3025) (v:=5247) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13659709440=612868188 :=
  positive_midpoint (a:=13659586560) (b:=13659709440) (c:=13659727981) (lo:=612862890) (mid:=612868188) (hi:=612868974) (u:=5298) (v:=786) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank732331FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13655027576:ℕ).primeCounting=612667468 := c449 h0 h1
theorem rank732323FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13655176745:ℕ).primeCounting=612673761 := c452 h0 h1
theorem rank732311FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13655400506:ℕ).primeCounting=612683343 := c454 h0 h1
theorem rank732299FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13655624273:ℕ).primeCounting=612692953 := c457 h0 h1
theorem rank732293FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13655736160:ℕ).primeCounting=612697719 := c459 h0 h1
theorem rank732287FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13655848048:ℕ).primeCounting=612702503 := c461 h0 h1
theorem rank732283FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13655922641:ℕ).primeCounting=612705726 := c463 h0 h1
theorem rank732271FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13656146426:ℕ).primeCounting=612715279 := c466 h0 h1
theorem rank732257FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13656407518:ℕ).primeCounting=612726450 := c469 h0 h1
theorem rank732239FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13656743221:ℕ).primeCounting=612740835 := c472 h0 h1
theorem rank732233FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13656855126:ℕ).primeCounting=612745619 := c474 h0 h1
theorem rank732229FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13656929730:ℕ).primeCounting=612748799 := c476 h0 h1
theorem rank732217FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13657153548:ℕ).primeCounting=612758417 := c479 h0 h1
theorem rank732211FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13657265460:ℕ).primeCounting=612763208 := c481 h0 h1
theorem rank732209FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13657302764:ℕ).primeCounting=612764815 := c482 h0 h1
theorem rank732197FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13657526594:ℕ).primeCounting=612774481 := c485 h0 h1
theorem rank732191FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13657638512:ℕ).primeCounting=612779299 := c487 h0 h1
theorem rank732187FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13657713125:ℕ).primeCounting=612782540 := c488 h0 h1
theorem rank732181FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13657825045:ℕ).primeCounting=612787380 := c490 h0 h1
theorem rank732169FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13658048893:ℕ).primeCounting=612796938 := c493 h0 h1
theorem rank732157FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13658272747:ℕ).primeCounting=612806521 := c496 h0 h1
theorem rank732133FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13658720478:ℕ).primeCounting=612825776 := c500 h0 h1
theorem rank732101FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13659317498:ℕ).primeCounting=612851419 := c506 h0 h1
theorem rank732097FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13659392129:ℕ).primeCounting=612854618 := c508 h0 h1
end ConfirmedCensus13617192960To14120509440
