module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c480 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168552960=677374066 :=
  positive_midpoint (a:=15165480960) (b:=15168552960) (c:=15171352845) (lo:=677242810) (mid:=677374066) (hi:=677493253) (u:=131256) (v:=119187) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166980876=677306979 :=
  positive_midpoint (a:=15165480960) (b:=15166980876) (c:=15168552960) (lo:=677242810) (mid:=677306979) (hi:=677374066) (u:=64169) (v:=67087) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166341120=677279616 :=
  positive_midpoint (a:=15165480960) (b:=15166341120) (c:=15166980876) (lo:=677242810) (mid:=677279616) (hi:=677306979) (u:=36806) (v:=27363) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165968780=677263641 :=
  positive_midpoint (a:=15165480960) (b:=15165968780) (c:=15166341120) (lo:=677242810) (mid:=677263641) (hi:=677279616) (u:=20831) (v:=15975) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165726720=677253318 :=
  positive_midpoint (a:=15165480960) (b:=15165726720) (c:=15165968780) (lo:=677242810) (mid:=677253318) (hi:=677263641) (u:=10508) (v:=10323) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165603840=677248127 :=
  positive_midpoint (a:=15165480960) (b:=15165603840) (c:=15165726720) (lo:=677242810) (mid:=677248127) (hi:=677253318) (u:=5317) (v:=5191) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165849600=677258551 :=
  positive_midpoint (a:=15165726720) (b:=15165849600) (c:=15165968780) (lo:=677253318) (mid:=677258551) (hi:=677263641) (u:=5233) (v:=5090) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166095360=677269063 :=
  positive_midpoint (a:=15165968780) (b:=15166095360) (c:=15166341120) (lo:=677263641) (mid:=677269063) (hi:=677279616) (u:=5422) (v:=10553) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165972480=677263783 :=
  positive_midpoint (a:=15165968780) (b:=15165972480) (c:=15166095360) (lo:=677263641) (mid:=677263783) (hi:=677269063) (u:=142) (v:=5280) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166218240=677274330 :=
  positive_midpoint (a:=15166095360) (b:=15166218240) (c:=15166341120) (lo:=677269063) (mid:=677274330) (hi:=677279616) (u:=5267) (v:=5286) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166709760=677295398 :=
  positive_midpoint (a:=15166341120) (b:=15166709760) (c:=15166980876) (lo:=677279616) (mid:=677295398) (hi:=677306979) (u:=15782) (v:=11581) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166464000=677284887 :=
  positive_midpoint (a:=15166341120) (b:=15166464000) (c:=15166709760) (lo:=677279616) (mid:=677284887) (hi:=677295398) (u:=5271) (v:=10511) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166382803=677281391 :=
  positive_midpoint (a:=15166341120) (b:=15166382803) (c:=15166464000) (lo:=677279616) (mid:=677281391) (hi:=677284887) (u:=1775) (v:=3496) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166586880=677290092 :=
  positive_midpoint (a:=15166464000) (b:=15166586880) (c:=15166709760) (lo:=677284887) (mid:=677290092) (hi:=677295398) (u:=5205) (v:=5306) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166842855=677301086 :=
  positive_midpoint (a:=15166709760) (b:=15166842855) (c:=15166980876) (lo:=677295398) (mid:=677301086) (hi:=677306979) (u:=5688) (v:=5893) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166832640=677300674 :=
  positive_midpoint (a:=15166709760) (b:=15166832640) (c:=15166842855) (lo:=677295398) (mid:=677300674) (hi:=677301086) (u:=5276) (v:=412) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15166955520=677305897 :=
  positive_midpoint (a:=15166842855) (b:=15166955520) (c:=15166980876) (lo:=677301086) (mid:=677305897) (hi:=677306979) (u:=4811) (v:=1082) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167692800=677337396 :=
  positive_midpoint (a:=15166980876) (b:=15167692800) (c:=15168552960) (lo:=677306979) (mid:=677337396) (hi:=677374066) (u:=30417) (v:=36670) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167324160=677321686 :=
  positive_midpoint (a:=15166980876) (b:=15167324160) (c:=15167692800) (lo:=677306979) (mid:=677321686) (hi:=677337396) (u:=14707) (v:=15710) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167201280=677316425 :=
  positive_midpoint (a:=15166980876) (b:=15167201280) (c:=15167324160) (lo:=677306979) (mid:=677316425) (hi:=677321686) (u:=9446) (v:=5261) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167078400=677311105 :=
  positive_midpoint (a:=15166980876) (b:=15167078400) (c:=15167201280) (lo:=677306979) (mid:=677311105) (hi:=677316425) (u:=4126) (v:=5320) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167210917=677316842 :=
  positive_midpoint (a:=15167201280) (b:=15167210917) (c:=15167324160) (lo:=677316425) (mid:=677316842) (hi:=677321686) (u:=417) (v:=4844) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167569920=677332178 :=
  positive_midpoint (a:=15167324160) (b:=15167569920) (c:=15167692800) (lo:=677321686) (mid:=677332178) (hi:=677337396) (u:=10492) (v:=5218) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167447040=677326919 :=
  positive_midpoint (a:=15167324160) (b:=15167447040) (c:=15167569920) (lo:=677321686) (mid:=677326919) (hi:=677332178) (u:=5233) (v:=5259) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167625008=677334465 :=
  positive_midpoint (a:=15167569920) (b:=15167625008) (c:=15167692800) (lo:=677332178) (mid:=677334465) (hi:=677337396) (u:=2287) (v:=2931) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168085136=677354115 :=
  positive_midpoint (a:=15167692800) (b:=15168085136) (c:=15168552960) (lo:=677337396) (mid:=677354115) (hi:=677374066) (u:=16719) (v:=19951) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167938560=677347827 :=
  positive_midpoint (a:=15167692800) (b:=15167938560) (c:=15168085136) (lo:=677337396) (mid:=677347827) (hi:=677354115) (u:=10431) (v:=6288) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15167815680=677342629 :=
  positive_midpoint (a:=15167692800) (b:=15167815680) (c:=15167938560) (lo:=677337396) (mid:=677342629) (hi:=677347827) (u:=5233) (v:=5198) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168061440=677353109 :=
  positive_midpoint (a:=15167938560) (b:=15168061440) (c:=15168085136) (lo:=677347827) (mid:=677353109) (hi:=677354115) (u:=5282) (v:=1006) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168307200=677363638 :=
  positive_midpoint (a:=15168085136) (b:=15168307200) (c:=15168552960) (lo:=677354115) (mid:=677363638) (hi:=677374066) (u:=9523) (v:=10428) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168184320=677358420 :=
  positive_midpoint (a:=15168085136) (b:=15168184320) (c:=15168307200) (lo:=677354115) (mid:=677358420) (hi:=677363638) (u:=4305) (v:=5218) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168430080=677368822 :=
  positive_midpoint (a:=15168307200) (b:=15168430080) (c:=15168552960) (lo:=677363638) (mid:=677368822) (hi:=677374066) (u:=5184) (v:=5244) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170027520=677436754 :=
  positive_midpoint (a:=15168552960) (b:=15170027520) (c:=15171352845) (lo:=677374066) (mid:=677436754) (hi:=677493253) (u:=62688) (v:=56499) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169189556=677401119 :=
  positive_midpoint (a:=15168552960) (b:=15169189556) (c:=15170027520) (lo:=677374066) (mid:=677401119) (hi:=677436754) (u:=27053) (v:=35635) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168921600=677389718 :=
  positive_midpoint (a:=15168552960) (b:=15168921600) (c:=15169189556) (lo:=677374066) (mid:=677389718) (hi:=677401119) (u:=15652) (v:=11401) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168729362=677381463 :=
  positive_midpoint (a:=15168552960) (b:=15168729362) (c:=15168921600) (lo:=677374066) (mid:=677381463) (hi:=677389718) (u:=7397) (v:=8255) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168675840=677379238 :=
  positive_midpoint (a:=15168552960) (b:=15168675840) (c:=15168729362) (lo:=677374066) (mid:=677379238) (hi:=677381463) (u:=5172) (v:=2225) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15168798720=677384406 :=
  positive_midpoint (a:=15168729362) (b:=15168798720) (c:=15168921600) (lo:=677381463) (mid:=677384406) (hi:=677389718) (u:=2943) (v:=5312) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169051495=677395260 :=
  positive_midpoint (a:=15168921600) (b:=15169051495) (c:=15169189556) (lo:=677389718) (mid:=677395260) (hi:=677401119) (u:=5542) (v:=5859) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169044480=677394953 :=
  positive_midpoint (a:=15168921600) (b:=15169044480) (c:=15169051495) (lo:=677389718) (mid:=677394953) (hi:=677395260) (u:=5235) (v:=307) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169167360=677400146 :=
  positive_midpoint (a:=15169051495) (b:=15169167360) (c:=15169189556) (lo:=677395260) (mid:=677400146) (hi:=677401119) (u:=4886) (v:=973) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169536000=677415914 :=
  positive_midpoint (a:=15169189556) (b:=15169536000) (c:=15170027520) (lo:=677401119) (mid:=677415914) (hi:=677436754) (u:=14795) (v:=20840) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169413120=677410640 :=
  positive_midpoint (a:=15169189556) (b:=15169413120) (c:=15169536000) (lo:=677401119) (mid:=677410640) (hi:=677415914) (u:=9521) (v:=5274) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169290240=677405396 :=
  positive_midpoint (a:=15169189556) (b:=15169290240) (c:=15169413120) (lo:=677401119) (mid:=677405396) (hi:=677410640) (u:=4277) (v:=5244) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169419664=677410922 :=
  positive_midpoint (a:=15169413120) (b:=15169419664) (c:=15169536000) (lo:=677410640) (mid:=677410922) (hi:=677415914) (u:=282) (v:=4992) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169781760=677426415 :=
  positive_midpoint (a:=15169536000) (b:=15169781760) (c:=15170027520) (lo:=677415914) (mid:=677426415) (hi:=677436754) (u:=10501) (v:=10339) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169658880=677421150 :=
  positive_midpoint (a:=15169536000) (b:=15169658880) (c:=15169781760) (lo:=677415914) (mid:=677421150) (hi:=677426415) (u:=5236) (v:=5265) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15169904640=677431666 :=
  positive_midpoint (a:=15169781760) (b:=15169904640) (c:=15170027520) (lo:=677426415) (mid:=677431666) (hi:=677436754) (u:=5251) (v:=5088) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170570308=677459786 :=
  positive_midpoint (a:=15170027520) (b:=15170570308) (c:=15171352845) (lo:=677436754) (mid:=677459786) (hi:=677493253) (u:=23032) (v:=33467) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170396160=677452407 :=
  positive_midpoint (a:=15170027520) (b:=15170396160) (c:=15170570308) (lo:=677436754) (mid:=677452407) (hi:=677459786) (u:=15653) (v:=7379) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170156056=677442252 :=
  positive_midpoint (a:=15170027520) (b:=15170156056) (c:=15170396160) (lo:=677436754) (mid:=677442252) (hi:=677452407) (u:=5498) (v:=10155) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170150400=677442005 :=
  positive_midpoint (a:=15170027520) (b:=15170150400) (c:=15170156056) (lo:=677436754) (mid:=677442005) (hi:=677442252) (u:=5251) (v:=247) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170273280=677447172 :=
  positive_midpoint (a:=15170156056) (b:=15170273280) (c:=15170396160) (lo:=677442252) (mid:=677447172) (hi:=677452407) (u:=4920) (v:=5235) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170519040=677457618 :=
  positive_midpoint (a:=15170396160) (b:=15170519040) (c:=15170570308) (lo:=677452407) (mid:=677457618) (hi:=677459786) (u:=5211) (v:=2168) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170432221=677453968 :=
  positive_midpoint (a:=15170396160) (b:=15170432221) (c:=15170519040) (lo:=677452407) (mid:=677453968) (hi:=677457618) (u:=1561) (v:=3650) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170524279=677457835 :=
  positive_midpoint (a:=15170519040) (b:=15170524279) (c:=15170570308) (lo:=677457618) (mid:=677457835) (hi:=677459786) (u:=217) (v:=1951) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170887680=677473362 :=
  positive_midpoint (a:=15170570308) (b:=15170887680) (c:=15171352845) (lo:=677459786) (mid:=677473362) (hi:=677493253) (u:=13576) (v:=19891) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170764800=677468060 :=
  positive_midpoint (a:=15170570308) (b:=15170764800) (c:=15170887680) (lo:=677459786) (mid:=677468060) (hi:=677473362) (u:=8274) (v:=5302) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170641920=677462827 :=
  positive_midpoint (a:=15170570308) (b:=15170641920) (c:=15170764800) (lo:=677459786) (mid:=677462827) (hi:=677468060) (u:=3041) (v:=5233) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15170846488=677471585 :=
  positive_midpoint (a:=15170764800) (b:=15170846488) (c:=15170887680) (lo:=677468060) (mid:=677471585) (hi:=677473362) (u:=3525) (v:=1777) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171133440=677483840 :=
  positive_midpoint (a:=15170887680) (b:=15171133440) (c:=15171352845) (lo:=677473362) (mid:=677483840) (hi:=677493253) (u:=10478) (v:=9413) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171010560=677478636 :=
  positive_midpoint (a:=15170887680) (b:=15171010560) (c:=15171133440) (lo:=677473362) (mid:=677478636) (hi:=677483840) (u:=5274) (v:=5204) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171256320=677489137 :=
  positive_midpoint (a:=15171133440) (b:=15171256320) (c:=15171352845) (lo:=677483840) (mid:=677489137) (hi:=677493253) (u:=5297) (v:=4116) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank659371FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15165968779:ℕ).primeCounting=677263641 := c452 h0 h1
theorem rank659353FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15166382802:ℕ).primeCounting=677281391 := c457 h0 h1
theorem rank659333FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15166842854:ℕ).primeCounting=677301086 := c462 h0 h1
theorem rank659327FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15166980875:ℕ).primeCounting=677306979 := c464 h0 h1
theorem rank659317FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15167210916:ℕ).primeCounting=677316842 := c467 h0 h1
theorem rank659299FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15167625007:ℕ).primeCounting=677334465 := c471 h0 h1
theorem rank659279FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15168085135:ℕ).primeCounting=677354115 := c476 h0 h1
theorem rank659251FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15168729361:ℕ).primeCounting=677381463 := c482 h0 h1
theorem rank659237FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15169051494:ℕ).primeCounting=677395260 := c486 h0 h1
theorem rank659231FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15169189555:ℕ).primeCounting=677401119 := c488 h0 h1
theorem rank659221FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15169419663:ℕ).primeCounting=677410922 := c491 h0 h1
theorem rank659189FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15170156055:ℕ).primeCounting=677442252 := c498 h0 h1
theorem rank659177FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15170432220:ℕ).primeCounting=677453968 := c501 h0 h1
theorem rank659173FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15170524278:ℕ).primeCounting=677457835 := c503 h0 h1
theorem rank659171FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15170570307:ℕ).primeCounting=677459786 := c504 h0 h1
theorem rank659159FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15170846487:ℕ).primeCounting=677471585 := c507 h0 h1
end ConfirmedCensus15127142400To15630458880
