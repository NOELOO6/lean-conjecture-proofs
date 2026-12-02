module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36266434560To36769751040Boundaries
import ConfirmedCensus36266434560To36769751040Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36266434560To36769751040
theorem c544 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328243200=1561259344 :=
  positive_midpoint (a:=36324433920) (b:=36328243200) (c:=36331929600) (lo:=1561102533) (mid:=1561259344) (hi:=1561410850) (u:=156811) (v:=151506) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326400000=1561183419 :=
  positive_midpoint (a:=36324433920) (b:=36326400000) (c:=36328243200) (lo:=1561102533) (mid:=1561183419) (hi:=1561259344) (u:=80886) (v:=75925) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325416960=1561143056 :=
  positive_midpoint (a:=36324433920) (b:=36325416960) (c:=36326400000) (lo:=1561102533) (mid:=1561143056) (hi:=1561183419) (u:=40523) (v:=40363) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324925440=1561122867 :=
  positive_midpoint (a:=36324433920) (b:=36324925440) (c:=36325416960) (lo:=1561102533) (mid:=1561122867) (hi:=1561143056) (u:=20334) (v:=20189) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324679680=1561112658 :=
  positive_midpoint (a:=36324433920) (b:=36324679680) (c:=36324925440) (lo:=1561102533) (mid:=1561112658) (hi:=1561122867) (u:=10125) (v:=10209) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324556800=1561107603 :=
  positive_midpoint (a:=36324433920) (b:=36324556800) (c:=36324679680) (lo:=1561102533) (mid:=1561107603) (hi:=1561112658) (u:=5070) (v:=5055) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324802560=1561117779 :=
  positive_midpoint (a:=36324679680) (b:=36324802560) (c:=36324925440) (lo:=1561112658) (mid:=1561117779) (hi:=1561122867) (u:=5121) (v:=5088) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325171200=1561132999 :=
  positive_midpoint (a:=36324925440) (b:=36325171200) (c:=36325416960) (lo:=1561122867) (mid:=1561132999) (hi:=1561143056) (u:=10132) (v:=10057) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325048320=1561127898 :=
  positive_midpoint (a:=36324925440) (b:=36325048320) (c:=36325171200) (lo:=1561122867) (mid:=1561127898) (hi:=1561132999) (u:=5031) (v:=5101) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325294080=1561138075 :=
  positive_midpoint (a:=36325171200) (b:=36325294080) (c:=36325416960) (lo:=1561132999) (mid:=1561138075) (hi:=1561143056) (u:=5076) (v:=4981) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325908480=1561163337 :=
  positive_midpoint (a:=36325416960) (b:=36325908480) (c:=36326400000) (lo:=1561143056) (mid:=1561163337) (hi:=1561183419) (u:=20281) (v:=20082) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325662720=1561153234 :=
  positive_midpoint (a:=36325416960) (b:=36325662720) (c:=36325908480) (lo:=1561143056) (mid:=1561153234) (hi:=1561163337) (u:=10178) (v:=10103) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325539840=1561148161 :=
  positive_midpoint (a:=36325416960) (b:=36325539840) (c:=36325662720) (lo:=1561143056) (mid:=1561148161) (hi:=1561153234) (u:=5105) (v:=5073) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36325785600=1561158274 :=
  positive_midpoint (a:=36325662720) (b:=36325785600) (c:=36325908480) (lo:=1561153234) (mid:=1561158274) (hi:=1561163337) (u:=5040) (v:=5063) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326154240=1561173383 :=
  positive_midpoint (a:=36325908480) (b:=36326154240) (c:=36326400000) (lo:=1561163337) (mid:=1561173383) (hi:=1561183419) (u:=10046) (v:=10036) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326031360=1561168428 :=
  positive_midpoint (a:=36325908480) (b:=36326031360) (c:=36326154240) (lo:=1561163337) (mid:=1561168428) (hi:=1561173383) (u:=5091) (v:=4955) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326277120=1561178482 :=
  positive_midpoint (a:=36326154240) (b:=36326277120) (c:=36326400000) (lo:=1561173383) (mid:=1561178482) (hi:=1561183419) (u:=5099) (v:=4937) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327383040=1561223916 :=
  positive_midpoint (a:=36326400000) (b:=36327383040) (c:=36328243200) (lo:=1561183419) (mid:=1561223916) (hi:=1561259344) (u:=40497) (v:=35428) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326891520=1561203670 :=
  positive_midpoint (a:=36326400000) (b:=36326891520) (c:=36327383040) (lo:=1561183419) (mid:=1561203670) (hi:=1561223916) (u:=20251) (v:=20246) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326645760=1561193587 :=
  positive_midpoint (a:=36326400000) (b:=36326645760) (c:=36326891520) (lo:=1561183419) (mid:=1561193587) (hi:=1561203670) (u:=10168) (v:=10083) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326522880=1561188549 :=
  positive_midpoint (a:=36326400000) (b:=36326522880) (c:=36326645760) (lo:=1561183419) (mid:=1561188549) (hi:=1561193587) (u:=5130) (v:=5038) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36326768640=1561198657 :=
  positive_midpoint (a:=36326645760) (b:=36326768640) (c:=36326891520) (lo:=1561193587) (mid:=1561198657) (hi:=1561203670) (u:=5070) (v:=5013) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327137280=1561213760 :=
  positive_midpoint (a:=36326891520) (b:=36327137280) (c:=36327383040) (lo:=1561203670) (mid:=1561213760) (hi:=1561223916) (u:=10090) (v:=10156) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327014400=1561208668 :=
  positive_midpoint (a:=36326891520) (b:=36327014400) (c:=36327137280) (lo:=1561203670) (mid:=1561208668) (hi:=1561213760) (u:=4998) (v:=5092) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327260160=1561218824 :=
  positive_midpoint (a:=36327137280) (b:=36327260160) (c:=36327383040) (lo:=1561213760) (mid:=1561218824) (hi:=1561223916) (u:=5064) (v:=5092) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327874560=1561244174 :=
  positive_midpoint (a:=36327383040) (b:=36327874560) (c:=36328243200) (lo:=1561223916) (mid:=1561244174) (hi:=1561259344) (u:=20258) (v:=15170) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327628800=1561233997 :=
  positive_midpoint (a:=36327383040) (b:=36327628800) (c:=36327874560) (lo:=1561223916) (mid:=1561233997) (hi:=1561244174) (u:=10081) (v:=10177) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327505920=1561228963 :=
  positive_midpoint (a:=36327383040) (b:=36327505920) (c:=36327628800) (lo:=1561223916) (mid:=1561228963) (hi:=1561233997) (u:=5047) (v:=5034) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327751680=1561239014 :=
  positive_midpoint (a:=36327628800) (b:=36327751680) (c:=36327874560) (lo:=1561233997) (mid:=1561239014) (hi:=1561244174) (u:=5017) (v:=5160) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328100876=1561253479 :=
  positive_midpoint (a:=36327874560) (b:=36328100876) (c:=36328243200) (lo:=1561244174) (mid:=1561253479) (hi:=1561259344) (u:=9305) (v:=5865) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36327997440=1561249233 :=
  positive_midpoint (a:=36327874560) (b:=36327997440) (c:=36328100876) (lo:=1561244174) (mid:=1561249233) (hi:=1561253479) (u:=5059) (v:=4246) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328120320=1561254295 :=
  positive_midpoint (a:=36328100876) (b:=36328120320) (c:=36328243200) (lo:=1561253479) (mid:=1561254295) (hi:=1561259344) (u:=816) (v:=5049) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330086400=1561335055 :=
  positive_midpoint (a:=36328243200) (b:=36330086400) (c:=36331929600) (lo:=1561259344) (mid:=1561335055) (hi:=1561410850) (u:=75711) (v:=75795) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329103360=1561294671 :=
  positive_midpoint (a:=36328243200) (b:=36329103360) (c:=36330086400) (lo:=1561259344) (mid:=1561294671) (hi:=1561335055) (u:=35327) (v:=40384) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328734720=1561279662 :=
  positive_midpoint (a:=36328243200) (b:=36328734720) (c:=36329103360) (lo:=1561259344) (mid:=1561279662) (hi:=1561294671) (u:=20318) (v:=15009) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328488960=1561269509 :=
  positive_midpoint (a:=36328243200) (b:=36328488960) (c:=36328734720) (lo:=1561259344) (mid:=1561269509) (hi:=1561279662) (u:=10165) (v:=10153) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328366080=1561264452 :=
  positive_midpoint (a:=36328243200) (b:=36328366080) (c:=36328488960) (lo:=1561259344) (mid:=1561264452) (hi:=1561269509) (u:=5108) (v:=5057) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328611840=1561274594 :=
  positive_midpoint (a:=36328488960) (b:=36328611840) (c:=36328734720) (lo:=1561269509) (mid:=1561274594) (hi:=1561279662) (u:=5085) (v:=5068) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328892732=1561286194 :=
  positive_midpoint (a:=36328734720) (b:=36328892732) (c:=36329103360) (lo:=1561279662) (mid:=1561286194) (hi:=1561294671) (u:=6532) (v:=8477) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328857600=1561284720 :=
  positive_midpoint (a:=36328734720) (b:=36328857600) (c:=36328892732) (lo:=1561279662) (mid:=1561284720) (hi:=1561286194) (u:=5058) (v:=1474) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36328980480=1561289730 :=
  positive_midpoint (a:=36328892732) (b:=36328980480) (c:=36329103360) (lo:=1561286194) (mid:=1561289730) (hi:=1561294671) (u:=3536) (v:=4941) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329594880=1561314906 :=
  positive_midpoint (a:=36329103360) (b:=36329594880) (c:=36330086400) (lo:=1561294671) (mid:=1561314906) (hi:=1561335055) (u:=20235) (v:=20149) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329349120=1561304837 :=
  positive_midpoint (a:=36329103360) (b:=36329349120) (c:=36329594880) (lo:=1561294671) (mid:=1561304837) (hi:=1561314906) (u:=10166) (v:=10069) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329226240=1561299777 :=
  positive_midpoint (a:=36329103360) (b:=36329226240) (c:=36329349120) (lo:=1561294671) (mid:=1561299777) (hi:=1561304837) (u:=5106) (v:=5060) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329472000=1561309903 :=
  positive_midpoint (a:=36329349120) (b:=36329472000) (c:=36329594880) (lo:=1561304837) (mid:=1561309903) (hi:=1561314906) (u:=5066) (v:=5003) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329840640=1561325020 :=
  positive_midpoint (a:=36329594880) (b:=36329840640) (c:=36330086400) (lo:=1561314906) (mid:=1561325020) (hi:=1561335055) (u:=10114) (v:=10035) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329717760=1561319915 :=
  positive_midpoint (a:=36329594880) (b:=36329717760) (c:=36329840640) (lo:=1561314906) (mid:=1561319915) (hi:=1561325020) (u:=5009) (v:=5105) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36329963520=1561330125 :=
  positive_midpoint (a:=36329840640) (b:=36329963520) (c:=36330086400) (lo:=1561325020) (mid:=1561330125) (hi:=1561335055) (u:=5105) (v:=4930) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330946560=1561370376 :=
  positive_midpoint (a:=36330086400) (b:=36330946560) (c:=36331929600) (lo:=1561335055) (mid:=1561370376) (hi:=1561410850) (u:=35321) (v:=40474) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330476547=1561351119 :=
  positive_midpoint (a:=36330086400) (b:=36330476547) (c:=36330946560) (lo:=1561335055) (mid:=1561351119) (hi:=1561370376) (u:=16064) (v:=19257) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330332160=1561345121 :=
  positive_midpoint (a:=36330086400) (b:=36330332160) (c:=36330476547) (lo:=1561335055) (mid:=1561345121) (hi:=1561351119) (u:=10066) (v:=5998) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330209280=1561340074 :=
  positive_midpoint (a:=36330086400) (b:=36330209280) (c:=36330332160) (lo:=1561335055) (mid:=1561340074) (hi:=1561345121) (u:=5019) (v:=5047) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330455040=1561350212 :=
  positive_midpoint (a:=36330332160) (b:=36330455040) (c:=36330476547) (lo:=1561345121) (mid:=1561350212) (hi:=1561351119) (u:=5091) (v:=907) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330700800=1561360299 :=
  positive_midpoint (a:=36330476547) (b:=36330700800) (c:=36330946560) (lo:=1561351119) (mid:=1561360299) (hi:=1561370376) (u:=9180) (v:=10077) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330577920=1561355252 :=
  positive_midpoint (a:=36330476547) (b:=36330577920) (c:=36330700800) (lo:=1561351119) (mid:=1561355252) (hi:=1561360299) (u:=4133) (v:=5047) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36330823680=1561365342 :=
  positive_midpoint (a:=36330700800) (b:=36330823680) (c:=36330946560) (lo:=1561360299) (mid:=1561365342) (hi:=1561370376) (u:=5043) (v:=5034) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331438080=1561390542 :=
  positive_midpoint (a:=36330946560) (b:=36331438080) (c:=36331929600) (lo:=1561370376) (mid:=1561390542) (hi:=1561410850) (u:=20166) (v:=20308) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331192320=1561380444 :=
  positive_midpoint (a:=36330946560) (b:=36331192320) (c:=36331438080) (lo:=1561370376) (mid:=1561380444) (hi:=1561390542) (u:=10068) (v:=10098) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331069440=1561375361 :=
  positive_midpoint (a:=36330946560) (b:=36331069440) (c:=36331192320) (lo:=1561370376) (mid:=1561375361) (hi:=1561380444) (u:=4985) (v:=5083) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331315200=1561385512 :=
  positive_midpoint (a:=36331192320) (b:=36331315200) (c:=36331438080) (lo:=1561380444) (mid:=1561385512) (hi:=1561390542) (u:=5068) (v:=5030) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331683840=1561400725 :=
  positive_midpoint (a:=36331438080) (b:=36331683840) (c:=36331929600) (lo:=1561390542) (mid:=1561400725) (hi:=1561410850) (u:=10183) (v:=10125) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331560960=1561395673 :=
  positive_midpoint (a:=36331438080) (b:=36331560960) (c:=36331683840) (lo:=1561390542) (mid:=1561395673) (hi:=1561400725) (u:=5131) (v:=5052) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331806720=1561405755 :=
  positive_midpoint (a:=36331683840) (b:=36331806720) (c:=36331929600) (lo:=1561400725) (mid:=1561405755) (hi:=1561410850) (u:=5030) (v:=5095) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank275269FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36328100875:ℕ).primeCounting=1561253479 := c542 h0 h1
theorem rank275263FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36328892731:ℕ).primeCounting=1561286194 := c550 h0 h1
theorem rank275251FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36330476546:ℕ).primeCounting=1561351119 := c564 h0 h1
end ConfirmedCensus36266434560To36769751040
