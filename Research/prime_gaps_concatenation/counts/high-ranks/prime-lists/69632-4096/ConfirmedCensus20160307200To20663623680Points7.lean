module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c480 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207247360=890942864 :=
  positive_midpoint (a:=20204175360) (b:=20207247360) (c:=20210688000) (lo:=890813244) (mid:=890942864) (hi:=891087715) (u:=129620) (v:=144851) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205649920=890875413 :=
  positive_midpoint (a:=20204175360) (b:=20205649920) (c:=20207247360) (lo:=890813244) (mid:=890875413) (hi:=890942864) (u:=62169) (v:=67451) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204912640=890844343 :=
  positive_midpoint (a:=20204175360) (b:=20204912640) (c:=20205649920) (lo:=890813244) (mid:=890844343) (hi:=890875413) (u:=31099) (v:=31070) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204544000=890828778 :=
  positive_midpoint (a:=20204175360) (b:=20204544000) (c:=20204912640) (lo:=890813244) (mid:=890828778) (hi:=890844343) (u:=15534) (v:=15565) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204421120=890823580 :=
  positive_midpoint (a:=20204175360) (b:=20204421120) (c:=20204544000) (lo:=890813244) (mid:=890823580) (hi:=890828778) (u:=10336) (v:=5198) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204298240=890818351 :=
  positive_midpoint (a:=20204175360) (b:=20204298240) (c:=20204421120) (lo:=890813244) (mid:=890818351) (hi:=890823580) (u:=5107) (v:=5229) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204510051=890827344 :=
  positive_midpoint (a:=20204421120) (b:=20204510051) (c:=20204544000) (lo:=890823580) (mid:=890827344) (hi:=890828778) (u:=3764) (v:=1434) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204754988=890837720 :=
  positive_midpoint (a:=20204544000) (b:=20204754988) (c:=20204912640) (lo:=890828778) (mid:=890837720) (hi:=890844343) (u:=8942) (v:=6623) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204666880=890833968 :=
  positive_midpoint (a:=20204544000) (b:=20204666880) (c:=20204754988) (lo:=890828778) (mid:=890833968) (hi:=890837720) (u:=5190) (v:=3752) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204789760=890839187 :=
  positive_midpoint (a:=20204754988) (b:=20204789760) (c:=20204912640) (lo:=890837720) (mid:=890839187) (hi:=890844343) (u:=1467) (v:=5156) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205281280=890859857 :=
  positive_midpoint (a:=20204912640) (b:=20205281280) (c:=20205649920) (lo:=890844343) (mid:=890859857) (hi:=890875413) (u:=15514) (v:=15556) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205035520=890849508 :=
  positive_midpoint (a:=20204912640) (b:=20205035520) (c:=20205281280) (lo:=890844343) (mid:=890849508) (hi:=890859857) (u:=5165) (v:=10349) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204999930=890847983 :=
  positive_midpoint (a:=20204912640) (b:=20204999930) (c:=20205035520) (lo:=890844343) (mid:=890847983) (hi:=890849508) (u:=3640) (v:=1525) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205158400=890854685 :=
  positive_midpoint (a:=20205035520) (b:=20205158400) (c:=20205281280) (lo:=890849508) (mid:=890854685) (hi:=890859857) (u:=5177) (v:=5172) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205408180=890865264 :=
  positive_midpoint (a:=20205281280) (b:=20205408180) (c:=20205649920) (lo:=890859857) (mid:=890865264) (hi:=890875413) (u:=5407) (v:=10149) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205404160=890865099 :=
  positive_midpoint (a:=20205281280) (b:=20205404160) (c:=20205408180) (lo:=890859857) (mid:=890865099) (hi:=890865264) (u:=5242) (v:=165) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205527040=890870236 :=
  positive_midpoint (a:=20205408180) (b:=20205527040) (c:=20205649920) (lo:=890865264) (mid:=890870236) (hi:=890875413) (u:=4972) (v:=5177) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206387200=890906584 :=
  positive_midpoint (a:=20205649920) (b:=20206387200) (c:=20207247360) (lo:=890875413) (mid:=890906584) (hi:=890942864) (u:=31171) (v:=36280) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206018560=890890868 :=
  positive_midpoint (a:=20205649920) (b:=20206018560) (c:=20206387200) (lo:=890875413) (mid:=890890868) (hi:=890906584) (u:=15455) (v:=15716) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205895680=890885700 :=
  positive_midpoint (a:=20205649920) (b:=20205895680) (c:=20206018560) (lo:=890875413) (mid:=890885700) (hi:=890890868) (u:=10287) (v:=5168) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205772800=890880503 :=
  positive_midpoint (a:=20205649920) (b:=20205772800) (c:=20205895680) (lo:=890875413) (mid:=890880503) (hi:=890885700) (u:=5090) (v:=5197) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20205979758=890889215 :=
  positive_midpoint (a:=20205895680) (b:=20205979758) (c:=20206018560) (lo:=890885700) (mid:=890889215) (hi:=890890868) (u:=3515) (v:=1653) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206143072=890896184 :=
  positive_midpoint (a:=20206018560) (b:=20206143072) (c:=20206387200) (lo:=890890868) (mid:=890896184) (hi:=890906584) (u:=5316) (v:=10400) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206141440=890896119 :=
  positive_midpoint (a:=20206018560) (b:=20206141440) (c:=20206143072) (lo:=890890868) (mid:=890896119) (hi:=890896184) (u:=5251) (v:=65) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206264320=890901341 :=
  positive_midpoint (a:=20206143072) (b:=20206264320) (c:=20206387200) (lo:=890896184) (mid:=890901341) (hi:=890906584) (u:=5157) (v:=5243) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206878720=890927370 :=
  positive_midpoint (a:=20206387200) (b:=20206878720) (c:=20207247360) (lo:=890906584) (mid:=890927370) (hi:=890942864) (u:=20786) (v:=15494) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206632960=890916969 :=
  positive_midpoint (a:=20206387200) (b:=20206632960) (c:=20206878720) (lo:=890906584) (mid:=890916969) (hi:=890927370) (u:=10385) (v:=10401) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206510080=890911788 :=
  positive_midpoint (a:=20206387200) (b:=20206510080) (c:=20206632960) (lo:=890906584) (mid:=890911788) (hi:=890916969) (u:=5204) (v:=5181) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20206755840=890922169 :=
  positive_midpoint (a:=20206632960) (b:=20206755840) (c:=20206878720) (lo:=890916969) (mid:=890922169) (hi:=890927370) (u:=5200) (v:=5201) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207124480=890937710 :=
  positive_midpoint (a:=20206878720) (b:=20207124480) (c:=20207247360) (lo:=890927370) (mid:=890937710) (hi:=890942864) (u:=10340) (v:=5154) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207001600=890932542 :=
  positive_midpoint (a:=20206878720) (b:=20207001600) (c:=20207124480) (lo:=890927370) (mid:=890932542) (hi:=890937710) (u:=5172) (v:=5168) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207204677=890941084 :=
  positive_midpoint (a:=20207124480) (b:=20207204677) (c:=20207247360) (lo:=890937710) (mid:=890941084) (hi:=890942864) (u:=3374) (v:=1780) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208967680=891015276 :=
  positive_midpoint (a:=20207247360) (b:=20208967680) (c:=20210688000) (lo:=890942864) (mid:=891015276) (hi:=891087715) (u:=72412) (v:=72439) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208184719=890982337 :=
  positive_midpoint (a:=20207247360) (b:=20208184719) (c:=20208967680) (lo:=890942864) (mid:=890982337) (hi:=891015276) (u:=39473) (v:=32939) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207738880=890963614 :=
  positive_midpoint (a:=20207247360) (b:=20207738880) (c:=20208184719) (lo:=890942864) (mid:=890963614) (hi:=890982337) (u:=20750) (v:=18723) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207493120=890953277 :=
  positive_midpoint (a:=20207247360) (b:=20207493120) (c:=20207738880) (lo:=890942864) (mid:=890953277) (hi:=890963614) (u:=10413) (v:=10337) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207370240=890948059 :=
  positive_midpoint (a:=20207247360) (b:=20207370240) (c:=20207493120) (lo:=890942864) (mid:=890948059) (hi:=890953277) (u:=5195) (v:=5218) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207616000=890958431 :=
  positive_midpoint (a:=20207493120) (b:=20207616000) (c:=20207738880) (lo:=890953277) (mid:=890958431) (hi:=890963614) (u:=5154) (v:=5183) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207984640=890973863 :=
  positive_midpoint (a:=20207738880) (b:=20207984640) (c:=20208184719) (lo:=890963614) (mid:=890973863) (hi:=890982337) (u:=10249) (v:=8474) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20207861760=890968785 :=
  positive_midpoint (a:=20207738880) (b:=20207861760) (c:=20207984640) (lo:=890963614) (mid:=890968785) (hi:=890973863) (u:=5171) (v:=5078) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208107520=890979085 :=
  positive_midpoint (a:=20207984640) (b:=20208107520) (c:=20208184719) (lo:=890973863) (mid:=890979085) (hi:=890982337) (u:=5222) (v:=3252) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208476160=890994562 :=
  positive_midpoint (a:=20208184719) (b:=20208476160) (c:=20208967680) (lo:=890982337) (mid:=890994562) (hi:=891015276) (u:=12225) (v:=20714) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208353280=890989425 :=
  positive_midpoint (a:=20208184719) (b:=20208353280) (c:=20208476160) (lo:=890982337) (mid:=890989425) (hi:=890994562) (u:=7088) (v:=5137) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208230400=890984245 :=
  positive_midpoint (a:=20208184719) (b:=20208230400) (c:=20208353280) (lo:=890982337) (mid:=890984245) (hi:=890989425) (u:=1908) (v:=5180) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208429745=890992581 :=
  positive_midpoint (a:=20208353280) (b:=20208429745) (c:=20208476160) (lo:=890989425) (mid:=890992581) (hi:=890994562) (u:=3156) (v:=1981) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208721920=891004941 :=
  positive_midpoint (a:=20208476160) (b:=20208721920) (c:=20208967680) (lo:=890994562) (mid:=891004941) (hi:=891015276) (u:=10379) (v:=10335) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208599040=890999787 :=
  positive_midpoint (a:=20208476160) (b:=20208599040) (c:=20208721920) (lo:=890994562) (mid:=890999787) (hi:=891004941) (u:=5225) (v:=5154) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20208844800=891010108 :=
  positive_midpoint (a:=20208721920) (b:=20208844800) (c:=20208967680) (lo:=891004941) (mid:=891010108) (hi:=891015276) (u:=5167) (v:=5168) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209950720=891056594 :=
  positive_midpoint (a:=20208967680) (b:=20209950720) (c:=20210688000) (lo:=891015276) (mid:=891056594) (hi:=891087715) (u:=41318) (v:=31121) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209459200=891035939 :=
  positive_midpoint (a:=20208967680) (b:=20209459200) (c:=20209950720) (lo:=891015276) (mid:=891035939) (hi:=891056594) (u:=20663) (v:=20655) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209213440=891025597 :=
  positive_midpoint (a:=20208967680) (b:=20209213440) (c:=20209459200) (lo:=891015276) (mid:=891025597) (hi:=891035939) (u:=10321) (v:=10342) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209090560=891020357 :=
  positive_midpoint (a:=20208967680) (b:=20209090560) (c:=20209213440) (lo:=891015276) (mid:=891020357) (hi:=891025597) (u:=5081) (v:=5240) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209336320=891030800 :=
  positive_midpoint (a:=20209213440) (b:=20209336320) (c:=20209459200) (lo:=891025597) (mid:=891030800) (hi:=891035939) (u:=5203) (v:=5139) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209704960=891046218 :=
  positive_midpoint (a:=20209459200) (b:=20209704960) (c:=20209950720) (lo:=891035939) (mid:=891046218) (hi:=891056594) (u:=10279) (v:=10376) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209582080=891041101 :=
  positive_midpoint (a:=20209459200) (b:=20209582080) (c:=20209704960) (lo:=891035939) (mid:=891041101) (hi:=891046218) (u:=5162) (v:=5117) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20209827840=891051397 :=
  positive_midpoint (a:=20209704960) (b:=20209827840) (c:=20209950720) (lo:=891046218) (mid:=891051397) (hi:=891056594) (u:=5179) (v:=5197) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210319360=891072044 :=
  positive_midpoint (a:=20209950720) (b:=20210319360) (c:=20210688000) (lo:=891056594) (mid:=891072044) (hi:=891087715) (u:=15450) (v:=15671) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210073600=891061778 :=
  positive_midpoint (a:=20209950720) (b:=20210073600) (c:=20210319360) (lo:=891056594) (mid:=891061778) (hi:=891072044) (u:=5184) (v:=10266) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210063399=891061341 :=
  positive_midpoint (a:=20209950720) (b:=20210063399) (c:=20210073600) (lo:=891056594) (mid:=891061341) (hi:=891061778) (u:=4747) (v:=437) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210196480=891066911 :=
  positive_midpoint (a:=20210073600) (b:=20210196480) (c:=20210319360) (lo:=891061778) (mid:=891066911) (hi:=891072044) (u:=5133) (v:=5133) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210565120=891082539 :=
  positive_midpoint (a:=20210319360) (b:=20210565120) (c:=20210688000) (lo:=891072044) (mid:=891082539) (hi:=891087715) (u:=10495) (v:=5176) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210442240=891077351 :=
  positive_midpoint (a:=20210319360) (b:=20210442240) (c:=20210565120) (lo:=891072044) (mid:=891077351) (hi:=891082539) (u:=5307) (v:=5188) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210635241=891085468 :=
  positive_midpoint (a:=20210565120) (b:=20210635241) (c:=20210688000) (lo:=891082539) (mid:=891085468) (hi:=891087715) (u:=2929) (v:=2247) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank494939FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20204510050:ℕ).primeCounting=890827344 := c451 h0 h1
theorem rank494933FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20204754987:ℕ).primeCounting=890837720 := c454 h0 h1
theorem rank494927FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20204999929:ℕ).primeCounting=890847983 := c457 h0 h1
theorem rank494917FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20205408179:ℕ).primeCounting=890865264 := c462 h0 h1
theorem rank494903FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20205979757:ℕ).primeCounting=890889215 := c467 h0 h1
theorem rank494899FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20206143071:ℕ).primeCounting=890896184 := c470 h0 h1
theorem rank494873FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20207204676:ℕ).primeCounting=890941084 := c479 h0 h1
theorem rank494849FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20208184718:ℕ).primeCounting=890982337 := c488 h0 h1
theorem rank494843FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20208429744:ℕ).primeCounting=890992581 := c491 h0 h1
theorem rank494803FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20210063398:ℕ).primeCounting=891061341 := c505 h0 h1
theorem rank494789FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20210635240:ℕ).primeCounting=891085468 := c511 h0 h1
end ConfirmedCensus20160307200To20663623680
