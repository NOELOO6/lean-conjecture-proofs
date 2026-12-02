module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c480 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185382400=763172715 :=
  positive_midpoint (a:=17182433280) (b:=17185382400) (c:=17188331520) (lo:=763047708) (mid:=763172715) (hi:=763298382) (u:=125007) (v:=125667) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183872592=763108684 :=
  positive_midpoint (a:=17182433280) (b:=17183872592) (c:=17185382400) (lo:=763047708) (mid:=763108684) (hi:=763172715) (u:=60976) (v:=64031) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183170560=763078898 :=
  positive_midpoint (a:=17182433280) (b:=17183170560) (c:=17183872592) (lo:=763047708) (mid:=763078898) (hi:=763108684) (u:=31190) (v:=29786) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182691532=763058575 :=
  positive_midpoint (a:=17182433280) (b:=17182691532) (c:=17183170560) (lo:=763047708) (mid:=763058575) (hi:=763078898) (u:=10867) (v:=20323) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182632483=763056085 :=
  positive_midpoint (a:=17182433280) (b:=17182632483) (c:=17182691532) (lo:=763047708) (mid:=763056085) (hi:=763058575) (u:=8377) (v:=2490) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182556160=763052847 :=
  positive_midpoint (a:=17182433280) (b:=17182556160) (c:=17182632483) (lo:=763047708) (mid:=763052847) (hi:=763056085) (u:=5139) (v:=3238) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182679040=763058057 :=
  positive_midpoint (a:=17182632483) (b:=17182679040) (c:=17182691532) (lo:=763056085) (mid:=763058057) (hi:=763058575) (u:=1972) (v:=518) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182924800=763068448 :=
  positive_midpoint (a:=17182691532) (b:=17182924800) (c:=17183170560) (lo:=763058575) (mid:=763068448) (hi:=763078898) (u:=9873) (v:=10450) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182801920=763063239 :=
  positive_midpoint (a:=17182691532) (b:=17182801920) (c:=17182924800) (lo:=763058575) (mid:=763063239) (hi:=763068448) (u:=4664) (v:=5209) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183047680=763073707 :=
  positive_midpoint (a:=17182924800) (b:=17183047680) (c:=17183170560) (lo:=763068448) (mid:=763073707) (hi:=763078898) (u:=5259) (v:=5191) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183539200=763094571 :=
  positive_midpoint (a:=17183170560) (b:=17183539200) (c:=17183872592) (lo:=763078898) (mid:=763094571) (hi:=763108684) (u:=15673) (v:=14113) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183416320=763089397 :=
  positive_midpoint (a:=17183170560) (b:=17183416320) (c:=17183539200) (lo:=763078898) (mid:=763089397) (hi:=763094571) (u:=10499) (v:=5174) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183293440=763084114 :=
  positive_midpoint (a:=17183170560) (b:=17183293440) (c:=17183416320) (lo:=763078898) (mid:=763084114) (hi:=763089397) (u:=5216) (v:=5283) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183518257=763093673 :=
  positive_midpoint (a:=17183416320) (b:=17183518257) (c:=17183539200) (lo:=763089397) (mid:=763093673) (hi:=763094571) (u:=4276) (v:=898) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183695423=763101194 :=
  positive_midpoint (a:=17183539200) (b:=17183695423) (c:=17183872592) (lo:=763094571) (mid:=763101194) (hi:=763108684) (u:=6623) (v:=7490) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183662080=763099804 :=
  positive_midpoint (a:=17183539200) (b:=17183662080) (c:=17183695423) (lo:=763094571) (mid:=763099804) (hi:=763101194) (u:=5233) (v:=1390) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183784960=763105041 :=
  positive_midpoint (a:=17183695423) (b:=17183784960) (c:=17183872592) (lo:=763101194) (mid:=763105041) (hi:=763108684) (u:=3847) (v:=3643) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184645120=763141497 :=
  positive_midpoint (a:=17183872592) (b:=17184645120) (c:=17185382400) (lo:=763108684) (mid:=763141497) (hi:=763172715) (u:=32813) (v:=31218) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184276480=763125907 :=
  positive_midpoint (a:=17183872592) (b:=17184276480) (c:=17184645120) (lo:=763108684) (mid:=763125907) (hi:=763141497) (u:=17223) (v:=15590) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184030720=763115429 :=
  positive_midpoint (a:=17183872592) (b:=17184030720) (c:=17184276480) (lo:=763108684) (mid:=763115429) (hi:=763125907) (u:=6745) (v:=10478) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17183907840=763110170 :=
  positive_midpoint (a:=17183872592) (b:=17183907840) (c:=17184030720) (lo:=763108684) (mid:=763110170) (hi:=763115429) (u:=1486) (v:=5259) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184153600=763120695 :=
  positive_midpoint (a:=17184030720) (b:=17184153600) (c:=17184276480) (lo:=763115429) (mid:=763120695) (hi:=763125907) (u:=5266) (v:=5212) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184463184=763133753 :=
  positive_midpoint (a:=17184276480) (b:=17184463184) (c:=17184645120) (lo:=763125907) (mid:=763133753) (hi:=763141497) (u:=7846) (v:=7744) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184399360=763131112 :=
  positive_midpoint (a:=17184276480) (b:=17184399360) (c:=17184463184) (lo:=763125907) (mid:=763131112) (hi:=763133753) (u:=5205) (v:=2641) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184522240=763136214 :=
  positive_midpoint (a:=17184463184) (b:=17184522240) (c:=17184645120) (lo:=763133753) (mid:=763136214) (hi:=763141497) (u:=2461) (v:=5283) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185013760=763157071 :=
  positive_midpoint (a:=17184645120) (b:=17185013760) (c:=17185382400) (lo:=763141497) (mid:=763157071) (hi:=763172715) (u:=15574) (v:=15644) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184817558=763148800 :=
  positive_midpoint (a:=17184645120) (b:=17184817558) (c:=17185013760) (lo:=763141497) (mid:=763148800) (hi:=763157071) (u:=7303) (v:=8271) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184768000=763146681 :=
  positive_midpoint (a:=17184645120) (b:=17184768000) (c:=17184817558) (lo:=763141497) (mid:=763146681) (hi:=763148800) (u:=5184) (v:=2119) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17184890880=763151891 :=
  positive_midpoint (a:=17184817558) (b:=17184890880) (c:=17185013760) (lo:=763148800) (mid:=763151891) (hi:=763157071) (u:=3091) (v:=5180) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185259520=763167447 :=
  positive_midpoint (a:=17185013760) (b:=17185259520) (c:=17185382400) (lo:=763157071) (mid:=763167447) (hi:=763172715) (u:=10376) (v:=5268) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185136640=763162234 :=
  positive_midpoint (a:=17185013760) (b:=17185136640) (c:=17185259520) (lo:=763157071) (mid:=763162234) (hi:=763167447) (u:=5163) (v:=5213) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185349147=763171301 :=
  positive_midpoint (a:=17185259520) (b:=17185349147) (c:=17185382400) (lo:=763167447) (mid:=763171301) (hi:=763172715) (u:=3854) (v:=1414) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186766877=763231801 :=
  positive_midpoint (a:=17185382400) (b:=17186766877) (c:=17188331520) (lo:=763172715) (mid:=763231801) (hi:=763298382) (u:=59086) (v:=66581) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186119680=763204306 :=
  positive_midpoint (a:=17185382400) (b:=17186119680) (c:=17186766877) (lo:=763172715) (mid:=763204306) (hi:=763231801) (u:=31591) (v:=27495) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185873920=763193782 :=
  positive_midpoint (a:=17185382400) (b:=17185873920) (c:=17186119680) (lo:=763172715) (mid:=763193782) (hi:=763204306) (u:=21067) (v:=10524) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185628160=763183106 :=
  positive_midpoint (a:=17185382400) (b:=17185628160) (c:=17185873920) (lo:=763172715) (mid:=763183106) (hi:=763193782) (u:=10391) (v:=10676) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185505280=763177910 :=
  positive_midpoint (a:=17185382400) (b:=17185505280) (c:=17185628160) (lo:=763172715) (mid:=763177910) (hi:=763183106) (u:=5195) (v:=5196) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185751040=763188448 :=
  positive_midpoint (a:=17185628160) (b:=17185751040) (c:=17185873920) (lo:=763183106) (mid:=763188448) (hi:=763193782) (u:=5342) (v:=5334) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185996800=763199035 :=
  positive_midpoint (a:=17185873920) (b:=17185996800) (c:=17186119680) (lo:=763193782) (mid:=763199035) (hi:=763204306) (u:=5253) (v:=5271) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185880768=763194060 :=
  positive_midpoint (a:=17185873920) (b:=17185880768) (c:=17185996800) (lo:=763193782) (mid:=763194060) (hi:=763199035) (u:=278) (v:=4975) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17185998911=763199110 :=
  positive_midpoint (a:=17185996800) (b:=17185998911) (c:=17186119680) (lo:=763199035) (mid:=763199110) (hi:=763204306) (u:=75) (v:=5196) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186365440=763214667 :=
  positive_midpoint (a:=17186119680) (b:=17186365440) (c:=17186766877) (lo:=763204306) (mid:=763214667) (hi:=763231801) (u:=10361) (v:=17134) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186242560=763209422 :=
  positive_midpoint (a:=17186119680) (b:=17186242560) (c:=17186365440) (lo:=763204306) (mid:=763209422) (hi:=763214667) (u:=5116) (v:=5245) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186176128=763206675 :=
  positive_midpoint (a:=17186119680) (b:=17186176128) (c:=17186242560) (lo:=763204306) (mid:=763206675) (hi:=763209422) (u:=2369) (v:=2747) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186353348=763214140 :=
  positive_midpoint (a:=17186242560) (b:=17186353348) (c:=17186365440) (lo:=763209422) (mid:=763214140) (hi:=763214667) (u:=4718) (v:=527) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186611200=763225207 :=
  positive_midpoint (a:=17186365440) (b:=17186611200) (c:=17186766877) (lo:=763214667) (mid:=763225207) (hi:=763231801) (u:=10540) (v:=6594) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186488320=763219960 :=
  positive_midpoint (a:=17186365440) (b:=17186488320) (c:=17186611200) (lo:=763214667) (mid:=763219960) (hi:=763225207) (u:=5293) (v:=5247) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186734080=763230412 :=
  positive_midpoint (a:=17186611200) (b:=17186734080) (c:=17186766877) (lo:=763225207) (mid:=763230412) (hi:=763231801) (u:=5205) (v:=1389) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187594240=763267004 :=
  positive_midpoint (a:=17186766877) (b:=17187594240) (c:=17188331520) (lo:=763231801) (mid:=763267004) (hi:=763298382) (u:=35203) (v:=31378) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187225600=763251352 :=
  positive_midpoint (a:=17186766877) (b:=17187225600) (c:=17187594240) (lo:=763231801) (mid:=763251352) (hi:=763267004) (u:=19551) (v:=15652) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186979840=763240762 :=
  positive_midpoint (a:=17186766877) (b:=17186979840) (c:=17187225600) (lo:=763231801) (mid:=763240762) (hi:=763251352) (u:=8961) (v:=10590) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17186856960=763235592 :=
  positive_midpoint (a:=17186766877) (b:=17186856960) (c:=17186979840) (lo:=763231801) (mid:=763235592) (hi:=763240762) (u:=3791) (v:=5170) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187102720=763246008 :=
  positive_midpoint (a:=17186979840) (b:=17187102720) (c:=17187225600) (lo:=763240762) (mid:=763246008) (hi:=763251352) (u:=5246) (v:=5344) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187416749=763259389 :=
  positive_midpoint (a:=17187225600) (b:=17187416749) (c:=17187594240) (lo:=763251352) (mid:=763259389) (hi:=763267004) (u:=8037) (v:=7615) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187348480=763256509 :=
  positive_midpoint (a:=17187225600) (b:=17187348480) (c:=17187416749) (lo:=763251352) (mid:=763256509) (hi:=763259389) (u:=5157) (v:=2880) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187471360=763261762 :=
  positive_midpoint (a:=17187416749) (b:=17187471360) (c:=17187594240) (lo:=763259389) (mid:=763261762) (hi:=763267004) (u:=2373) (v:=5242) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187962880=763282718 :=
  positive_midpoint (a:=17187594240) (b:=17187962880) (c:=17188331520) (lo:=763267004) (mid:=763282718) (hi:=763298382) (u:=15714) (v:=15664) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187771245=763274488 :=
  positive_midpoint (a:=17187594240) (b:=17187771245) (c:=17187962880) (lo:=763267004) (mid:=763274488) (hi:=763282718) (u:=7484) (v:=8230) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187717120=763272190 :=
  positive_midpoint (a:=17187594240) (b:=17187717120) (c:=17187771245) (lo:=763267004) (mid:=763272190) (hi:=763274488) (u:=5186) (v:=2298) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17187840000=763277471 :=
  positive_midpoint (a:=17187771245) (b:=17187840000) (c:=17187962880) (lo:=763274488) (mid:=763277471) (hi:=763282718) (u:=2983) (v:=5247) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188125756=763289608 :=
  positive_midpoint (a:=17187962880) (b:=17188125756) (c:=17188331520) (lo:=763282718) (mid:=763289608) (hi:=763298382) (u:=6890) (v:=8774) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188085760=763287942 :=
  positive_midpoint (a:=17187962880) (b:=17188085760) (c:=17188125756) (lo:=763282718) (mid:=763287942) (hi:=763289608) (u:=5224) (v:=1666) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188208640=763293167 :=
  positive_midpoint (a:=17188125756) (b:=17188208640) (c:=17188331520) (lo:=763289608) (mid:=763293167) (hi:=763298382) (u:=3559) (v:=5215) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank581983FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17182632482:ℕ).primeCounting=763056085 := c450 h0 h1
theorem rank581981FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17182691531:ℕ).primeCounting=763058575 := c452 h0 h1
theorem rank581953FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17183518256:ℕ).primeCounting=763093673 := c459 h0 h1
theorem rank581947FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17183695422:ℕ).primeCounting=763101194 := c462 h0 h1
theorem rank581941FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17183872591:ℕ).primeCounting=763108684 := c464 h0 h1
theorem rank581921FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17184463183:ℕ).primeCounting=763133753 := c470 h0 h1
theorem rank581909FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17184817557:ℕ).primeCounting=763148800 := c474 h0 h1
theorem rank581891FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17185349146:ℕ).primeCounting=763171301 := c479 h0 h1
theorem rank581873FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17185880767:ℕ).primeCounting=763194060 := c485 h0 h1
theorem rank581869FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17185998910:ℕ).primeCounting=763199110 := c487 h0 h1
theorem rank581863FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17186176127:ℕ).primeCounting=763206675 := c489 h0 h1
theorem rank581857FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17186353347:ℕ).primeCounting=763214140 := c491 h0 h1
theorem rank581843FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17186766876:ℕ).primeCounting=763231801 := c496 h0 h1
theorem rank581821FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17187416748:ℕ).primeCounting=763259389 := c502 h0 h1
theorem rank581809FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17187771244:ℕ).primeCounting=763274488 := c506 h0 h1
theorem rank581797FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17188125755:ℕ).primeCounting=763289608 := c510 h0 h1
end ConfirmedCensus17140408320To17643724800
