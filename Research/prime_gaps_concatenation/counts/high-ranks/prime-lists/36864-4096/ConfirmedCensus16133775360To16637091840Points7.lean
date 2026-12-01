module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c480 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178012160=720374667 :=
  positive_midpoint (a:=16174817280) (b:=16178012160) (c:=16181084160) (lo:=720238910) (mid:=720374667) (hi:=720505308) (u:=135757) (v:=130641) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176414720=720306741 :=
  positive_midpoint (a:=16174817280) (b:=16176414720) (c:=16178012160) (lo:=720238910) (mid:=720306741) (hi:=720374667) (u:=67831) (v:=67926) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175554560=720270254 :=
  positive_midpoint (a:=16174817280) (b:=16175554560) (c:=16176414720) (lo:=720238910) (mid:=720270254) (hi:=720306741) (u:=31344) (v:=36487) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175236038=720256766 :=
  positive_midpoint (a:=16174817280) (b:=16175236038) (c:=16175554560) (lo:=720238910) (mid:=720256766) (hi:=720270254) (u:=17856) (v:=13488) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175063040=720249395 :=
  positive_midpoint (a:=16174817280) (b:=16175063040) (c:=16175236038) (lo:=720238910) (mid:=720249395) (hi:=720256766) (u:=10485) (v:=7371) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16174940160=720244149 :=
  positive_midpoint (a:=16174817280) (b:=16174940160) (c:=16175063040) (lo:=720238910) (mid:=720244149) (hi:=720249395) (u:=5239) (v:=5246) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175185920=720254640 :=
  positive_midpoint (a:=16175063040) (b:=16175185920) (c:=16175236038) (lo:=720249395) (mid:=720254640) (hi:=720256766) (u:=5245) (v:=2126) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175308800=720259824 :=
  positive_midpoint (a:=16175236038) (b:=16175308800) (c:=16175554560) (lo:=720256766) (mid:=720259824) (hi:=720270254) (u:=3058) (v:=10430) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175288365=720258959 :=
  positive_midpoint (a:=16175236038) (b:=16175288365) (c:=16175308800) (lo:=720256766) (mid:=720258959) (hi:=720259824) (u:=2193) (v:=865) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175431680=720265050 :=
  positive_midpoint (a:=16175308800) (b:=16175431680) (c:=16175554560) (lo:=720259824) (mid:=720265050) (hi:=720270254) (u:=5226) (v:=5204) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176020991=720290061 :=
  positive_midpoint (a:=16175554560) (b:=16176020991) (c:=16176414720) (lo:=720270254) (mid:=720290061) (hi:=720306741) (u:=19807) (v:=16680) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175800320=720280635 :=
  positive_midpoint (a:=16175554560) (b:=16175800320) (c:=16176020991) (lo:=720270254) (mid:=720280635) (hi:=720290061) (u:=10381) (v:=9426) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175677440=720275450 :=
  positive_midpoint (a:=16175554560) (b:=16175677440) (c:=16175800320) (lo:=720270254) (mid:=720275450) (hi:=720280635) (u:=5196) (v:=5185) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16175923200=720285873 :=
  positive_midpoint (a:=16175800320) (b:=16175923200) (c:=16176020991) (lo:=720280635) (mid:=720285873) (hi:=720290061) (u:=5238) (v:=4188) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176168960=720296333 :=
  positive_midpoint (a:=16176020991) (b:=16176168960) (c:=16176414720) (lo:=720290061) (mid:=720296333) (hi:=720306741) (u:=6272) (v:=10408) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176046080=720291141 :=
  positive_midpoint (a:=16176020991) (b:=16176046080) (c:=16176168960) (lo:=720290061) (mid:=720291141) (hi:=720296333) (u:=1080) (v:=5192) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176291840=720301491 :=
  positive_midpoint (a:=16176168960) (b:=16176291840) (c:=16176414720) (lo:=720296333) (mid:=720301491) (hi:=720306741) (u:=5158) (v:=5250) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177152000=720338081 :=
  positive_midpoint (a:=16176414720) (b:=16177152000) (c:=16178012160) (lo:=720306741) (mid:=720338081) (hi:=720374667) (u:=31340) (v:=36586) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176783360=720322342 :=
  positive_midpoint (a:=16176414720) (b:=16176783360) (c:=16177152000) (lo:=720306741) (mid:=720322342) (hi:=720338081) (u:=15601) (v:=15739) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176660480=720317156 :=
  positive_midpoint (a:=16176414720) (b:=16176660480) (c:=16176783360) (lo:=720306741) (mid:=720317156) (hi:=720322342) (u:=10415) (v:=5186) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176537600=720311965 :=
  positive_midpoint (a:=16176414720) (b:=16176537600) (c:=16176660480) (lo:=720306741) (mid:=720311965) (hi:=720317156) (u:=5224) (v:=5191) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176701345=720318861 :=
  positive_midpoint (a:=16176660480) (b:=16176701345) (c:=16176783360) (lo:=720317156) (mid:=720318861) (hi:=720322342) (u:=1705) (v:=3481) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177015374=720332291 :=
  positive_midpoint (a:=16176783360) (b:=16177015374) (c:=16177152000) (lo:=720322342) (mid:=720332291) (hi:=720338081) (u:=9949) (v:=5790) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16176906240=720327634 :=
  positive_midpoint (a:=16176783360) (b:=16176906240) (c:=16177015374) (lo:=720322342) (mid:=720327634) (hi:=720332291) (u:=5292) (v:=4657) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177029120=720332867 :=
  positive_midpoint (a:=16177015374) (b:=16177029120) (c:=16177152000) (lo:=720332291) (mid:=720332867) (hi:=720338081) (u:=576) (v:=5214) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177643520=720359041 :=
  positive_midpoint (a:=16177152000) (b:=16177643520) (c:=16178012160) (lo:=720338081) (mid:=720359041) (hi:=720374667) (u:=20960) (v:=15626) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177397760=720348557 :=
  positive_midpoint (a:=16177152000) (b:=16177397760) (c:=16177643520) (lo:=720338081) (mid:=720348557) (hi:=720359041) (u:=10476) (v:=10484) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177274880=720343304 :=
  positive_midpoint (a:=16177152000) (b:=16177274880) (c:=16177397760) (lo:=720338081) (mid:=720343304) (hi:=720348557) (u:=5223) (v:=5253) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177520640=720353744 :=
  positive_midpoint (a:=16177397760) (b:=16177520640) (c:=16177643520) (lo:=720348557) (mid:=720353744) (hi:=720359041) (u:=5187) (v:=5297) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177800499=720365695 :=
  positive_midpoint (a:=16177643520) (b:=16177800499) (c:=16178012160) (lo:=720359041) (mid:=720365695) (hi:=720374667) (u:=6654) (v:=8972) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177766400=720364241 :=
  positive_midpoint (a:=16177643520) (b:=16177766400) (c:=16177800499) (lo:=720359041) (mid:=720364241) (hi:=720365695) (u:=5200) (v:=1454) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16177889280=720369518 :=
  positive_midpoint (a:=16177800499) (b:=16177889280) (c:=16178012160) (lo:=720365695) (mid:=720369518) (hi:=720374667) (u:=3823) (v:=5149) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179732480=720447759 :=
  positive_midpoint (a:=16178012160) (b:=16179732480) (c:=16181084160) (lo:=720374667) (mid:=720447759) (hi:=720505308) (u:=73092) (v:=57549) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178872320=720411078 :=
  positive_midpoint (a:=16178012160) (b:=16178872320) (c:=16179732480) (lo:=720374667) (mid:=720411078) (hi:=720447759) (u:=36411) (v:=36681) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178380800=720390117 :=
  positive_midpoint (a:=16178012160) (b:=16178380800) (c:=16178872320) (lo:=720374667) (mid:=720390117) (hi:=720411078) (u:=15450) (v:=20961) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178135040=720379855 :=
  positive_midpoint (a:=16178012160) (b:=16178135040) (c:=16178380800) (lo:=720374667) (mid:=720379855) (hi:=720390117) (u:=5188) (v:=10262) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178114571=720378996 :=
  positive_midpoint (a:=16178012160) (b:=16178114571) (c:=16178135040) (lo:=720374667) (mid:=720378996) (hi:=720379855) (u:=4329) (v:=859) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178257920=720384999 :=
  positive_midpoint (a:=16178135040) (b:=16178257920) (c:=16178380800) (lo:=720379855) (mid:=720384999) (hi:=720390117) (u:=5144) (v:=5118) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178626560=720400622 :=
  positive_midpoint (a:=16178380800) (b:=16178626560) (c:=16178872320) (lo:=720390117) (mid:=720400622) (hi:=720411078) (u:=10505) (v:=10456) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178503680=720395380 :=
  positive_midpoint (a:=16178380800) (b:=16178503680) (c:=16178626560) (lo:=720390117) (mid:=720395380) (hi:=720400622) (u:=5263) (v:=5242) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178749440=720405847 :=
  positive_midpoint (a:=16178626560) (b:=16178749440) (c:=16178872320) (lo:=720400622) (mid:=720405847) (hi:=720411078) (u:=5225) (v:=5231) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179240960=720426825 :=
  positive_midpoint (a:=16178872320) (b:=16179240960) (c:=16179732480) (lo:=720411078) (mid:=720426825) (hi:=720447759) (u:=15747) (v:=20934) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179056859=720418939 :=
  positive_midpoint (a:=16178872320) (b:=16179056859) (c:=16179240960) (lo:=720411078) (mid:=720418939) (hi:=720426825) (u:=7861) (v:=7886) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16178995200=720416303 :=
  positive_midpoint (a:=16178872320) (b:=16178995200) (c:=16179056859) (lo:=720411078) (mid:=720416303) (hi:=720418939) (u:=5225) (v:=2636) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179118080=720421529 :=
  positive_midpoint (a:=16179056859) (b:=16179118080) (c:=16179240960) (lo:=720418939) (mid:=720421529) (hi:=720426825) (u:=2590) (v:=5296) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179486720=720437263 :=
  positive_midpoint (a:=16179240960) (b:=16179486720) (c:=16179732480) (lo:=720426825) (mid:=720437263) (hi:=720447759) (u:=10438) (v:=10496) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179363840=720432024 :=
  positive_midpoint (a:=16179240960) (b:=16179363840) (c:=16179486720) (lo:=720426825) (mid:=720432024) (hi:=720437263) (u:=5199) (v:=5239) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179609600=720442545 :=
  positive_midpoint (a:=16179486720) (b:=16179609600) (c:=16179732480) (lo:=720437263) (mid:=720442545) (hi:=720447759) (u:=5282) (v:=5214) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180346880=720474013 :=
  positive_midpoint (a:=16179732480) (b:=16180346880) (c:=16181084160) (lo:=720447759) (mid:=720474013) (hi:=720505308) (u:=26254) (v:=31295) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179978240=720458207 :=
  positive_midpoint (a:=16179732480) (b:=16179978240) (c:=16180346880) (lo:=720447759) (mid:=720458207) (hi:=720474013) (u:=10448) (v:=15806) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179855360=720452978 :=
  positive_midpoint (a:=16179732480) (b:=16179855360) (c:=16179978240) (lo:=720447759) (mid:=720452978) (hi:=720458207) (u:=5219) (v:=5229) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179842182=720452419 :=
  positive_midpoint (a:=16179732480) (b:=16179842182) (c:=16179855360) (lo:=720447759) (mid:=720452419) (hi:=720452978) (u:=4660) (v:=559) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16179946898=720456900 :=
  positive_midpoint (a:=16179855360) (b:=16179946898) (c:=16179978240) (lo:=720452978) (mid:=720456900) (hi:=720458207) (u:=3922) (v:=1307) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180156333=720465809 :=
  positive_midpoint (a:=16179978240) (b:=16180156333) (c:=16180346880) (lo:=720458207) (mid:=720465809) (hi:=720474013) (u:=7602) (v:=8204) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180101120=720463496 :=
  positive_midpoint (a:=16179978240) (b:=16180101120) (c:=16180156333) (lo:=720458207) (mid:=720463496) (hi:=720465809) (u:=5289) (v:=2313) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180224000=720468709 :=
  positive_midpoint (a:=16180156333) (b:=16180224000) (c:=16180346880) (lo:=720465809) (mid:=720468709) (hi:=720474013) (u:=2900) (v:=5304) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180592640=720484436 :=
  positive_midpoint (a:=16180346880) (b:=16180592640) (c:=16181084160) (lo:=720474013) (mid:=720484436) (hi:=720505308) (u:=10423) (v:=20872) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180469760=720479222 :=
  positive_midpoint (a:=16180346880) (b:=16180469760) (c:=16180592640) (lo:=720474013) (mid:=720479222) (hi:=720484436) (u:=5209) (v:=5214) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180418135=720477028 :=
  positive_midpoint (a:=16180346880) (b:=16180418135) (c:=16180469760) (lo:=720474013) (mid:=720477028) (hi:=720479222) (u:=3015) (v:=2194) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180470496=720479256 :=
  positive_midpoint (a:=16180469760) (b:=16180470496) (c:=16180592640) (lo:=720479222) (mid:=720479256) (hi:=720484436) (u:=34) (v:=5180) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180838400=720494808 :=
  positive_midpoint (a:=16180592640) (b:=16180838400) (c:=16181084160) (lo:=720484436) (mid:=720494808) (hi:=720505308) (u:=10372) (v:=10500) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180715520=720489659 :=
  positive_midpoint (a:=16180592640) (b:=16180715520) (c:=16180838400) (lo:=720484436) (mid:=720489659) (hi:=720494808) (u:=5223) (v:=5149) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16180961280=720500076 :=
  positive_midpoint (a:=16180838400) (b:=16180961280) (c:=16181084160) (lo:=720494808) (mid:=720500076) (hi:=720505308) (u:=5268) (v:=5232) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank618229FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16175236037:ℕ).primeCounting=720256766 := c452 h0 h1
theorem rank618227FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16175288364:ℕ).primeCounting=720258959 := c453 h0 h1
theorem rank618199FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16176020990:ℕ).primeCounting=720290061 := c460 h0 h1
theorem rank618173FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16176701344:ℕ).primeCounting=720318861 := c467 h0 h1
theorem rank618161FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16177015373:ℕ).primeCounting=720332291 := c470 h0 h1
theorem rank618131FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16177800498:ℕ).primeCounting=720365695 := c478 h0 h1
theorem rank618119FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16178114570:ℕ).primeCounting=720378996 := c481 h0 h1
theorem rank618083FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16179056858:ℕ).primeCounting=720418939 := c490 h0 h1
theorem rank618053FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16179842181:ℕ).primeCounting=720452419 := c497 h0 h1
theorem rank618049FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16179946897:ℕ).primeCounting=720456900 := c499 h0 h1
theorem rank618041FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16180156332:ℕ).primeCounting=720465809 := c502 h0 h1
theorem rank618031FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16180418134:ℕ).primeCounting=720477028 := c505 h0 h1
theorem rank618029FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16180470495:ℕ).primeCounting=720479256 := c507 h0 h1
end ConfirmedCensus16133775360To16637091840
