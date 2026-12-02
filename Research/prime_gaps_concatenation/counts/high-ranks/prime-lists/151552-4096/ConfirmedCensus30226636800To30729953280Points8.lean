module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c544 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286970880=1311900947 :=
  positive_midpoint (a:=30283284480) (b:=30286970880) (c:=30290534400) (lo:=1311748141) (mid:=1311900947) (hi:=1312048759) (u:=152806) (v:=147812) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285004800=1311819750 :=
  positive_midpoint (a:=30283284480) (b:=30285004800) (c:=30286970880) (lo:=1311748141) (mid:=1311819750) (hi:=1311900947) (u:=71609) (v:=81197) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284267520=1311789028 :=
  positive_midpoint (a:=30283284480) (b:=30284267520) (c:=30285004800) (lo:=1311748141) (mid:=1311789028) (hi:=1311819750) (u:=40887) (v:=30722) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30283776000=1311768606 :=
  positive_midpoint (a:=30283284480) (b:=30283776000) (c:=30284267520) (lo:=1311748141) (mid:=1311768606) (hi:=1311789028) (u:=20465) (v:=20422) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30283530240=1311758342 :=
  positive_midpoint (a:=30283284480) (b:=30283530240) (c:=30283776000) (lo:=1311748141) (mid:=1311758342) (hi:=1311768606) (u:=10201) (v:=10264) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30283407360=1311753245 :=
  positive_midpoint (a:=30283284480) (b:=30283407360) (c:=30283530240) (lo:=1311748141) (mid:=1311753245) (hi:=1311758342) (u:=5104) (v:=5097) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30283653120=1311763448 :=
  positive_midpoint (a:=30283530240) (b:=30283653120) (c:=30283776000) (lo:=1311758342) (mid:=1311763448) (hi:=1311768606) (u:=5106) (v:=5158) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284021760=1311778803 :=
  positive_midpoint (a:=30283776000) (b:=30284021760) (c:=30284267520) (lo:=1311768606) (mid:=1311778803) (hi:=1311789028) (u:=10197) (v:=10225) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30283898880=1311773685 :=
  positive_midpoint (a:=30283776000) (b:=30283898880) (c:=30284021760) (lo:=1311768606) (mid:=1311773685) (hi:=1311778803) (u:=5079) (v:=5118) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284144640=1311783876 :=
  positive_midpoint (a:=30284021760) (b:=30284144640) (c:=30284267520) (lo:=1311778803) (mid:=1311783876) (hi:=1311789028) (u:=5073) (v:=5152) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284636160=1311804343 :=
  positive_midpoint (a:=30284267520) (b:=30284636160) (c:=30285004800) (lo:=1311789028) (mid:=1311804343) (hi:=1311819750) (u:=15315) (v:=15407) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284400808=1311794554 :=
  positive_midpoint (a:=30284267520) (b:=30284400808) (c:=30284636160) (lo:=1311789028) (mid:=1311794554) (hi:=1311804343) (u:=5526) (v:=9789) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284390400=1311794120 :=
  positive_midpoint (a:=30284267520) (b:=30284390400) (c:=30284400808) (lo:=1311789028) (mid:=1311794120) (hi:=1311794554) (u:=5092) (v:=434) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284513280=1311799265 :=
  positive_midpoint (a:=30284400808) (b:=30284513280) (c:=30284636160) (lo:=1311794554) (mid:=1311799265) (hi:=1311804343) (u:=4711) (v:=5078) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284767671=1311809899 :=
  positive_midpoint (a:=30284636160) (b:=30284767671) (c:=30285004800) (lo:=1311804343) (mid:=1311809899) (hi:=1311819750) (u:=5556) (v:=9851) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284759040=1311809542 :=
  positive_midpoint (a:=30284636160) (b:=30284759040) (c:=30284767671) (lo:=1311804343) (mid:=1311809542) (hi:=1311809899) (u:=5199) (v:=357) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30284881920=1311814684 :=
  positive_midpoint (a:=30284767671) (b:=30284881920) (c:=30285004800) (lo:=1311809899) (mid:=1311814684) (hi:=1311819750) (u:=4785) (v:=5066) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285987840=1311860274 :=
  positive_midpoint (a:=30285004800) (b:=30285987840) (c:=30286970880) (lo:=1311819750) (mid:=1311860274) (hi:=1311900947) (u:=40524) (v:=40673) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285496320=1311840091 :=
  positive_midpoint (a:=30285004800) (b:=30285496320) (c:=30285987840) (lo:=1311819750) (mid:=1311840091) (hi:=1311860274) (u:=20341) (v:=20183) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285250560=1311829948 :=
  positive_midpoint (a:=30285004800) (b:=30285250560) (c:=30285496320) (lo:=1311819750) (mid:=1311829948) (hi:=1311840091) (u:=10198) (v:=10143) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285127680=1311824794 :=
  positive_midpoint (a:=30285004800) (b:=30285127680) (c:=30285250560) (lo:=1311819750) (mid:=1311824794) (hi:=1311829948) (u:=5044) (v:=5154) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285373440=1311835073 :=
  positive_midpoint (a:=30285250560) (b:=30285373440) (c:=30285496320) (lo:=1311829948) (mid:=1311835073) (hi:=1311840091) (u:=5125) (v:=5018) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285742080=1311850243 :=
  positive_midpoint (a:=30285496320) (b:=30285742080) (c:=30285987840) (lo:=1311840091) (mid:=1311850243) (hi:=1311860274) (u:=10152) (v:=10031) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285619200=1311845145 :=
  positive_midpoint (a:=30285496320) (b:=30285619200) (c:=30285742080) (lo:=1311840091) (mid:=1311845145) (hi:=1311850243) (u:=5054) (v:=5098) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30285864960=1311855245 :=
  positive_midpoint (a:=30285742080) (b:=30285864960) (c:=30285987840) (lo:=1311850243) (mid:=1311855245) (hi:=1311860274) (u:=5002) (v:=5029) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286479360=1311880674 :=
  positive_midpoint (a:=30285987840) (b:=30286479360) (c:=30286970880) (lo:=1311860274) (mid:=1311880674) (hi:=1311900947) (u:=20400) (v:=20273) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286233600=1311870461 :=
  positive_midpoint (a:=30285987840) (b:=30286233600) (c:=30286479360) (lo:=1311860274) (mid:=1311870461) (hi:=1311880674) (u:=10187) (v:=10213) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286110720=1311865440 :=
  positive_midpoint (a:=30285987840) (b:=30286110720) (c:=30286233600) (lo:=1311860274) (mid:=1311865440) (hi:=1311870461) (u:=5166) (v:=5021) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286356480=1311875547 :=
  positive_midpoint (a:=30286233600) (b:=30286356480) (c:=30286479360) (lo:=1311870461) (mid:=1311875547) (hi:=1311880674) (u:=5086) (v:=5127) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286725120=1311890810 :=
  positive_midpoint (a:=30286479360) (b:=30286725120) (c:=30286970880) (lo:=1311880674) (mid:=1311890810) (hi:=1311900947) (u:=10136) (v:=10137) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286602240=1311885753 :=
  positive_midpoint (a:=30286479360) (b:=30286602240) (c:=30286725120) (lo:=1311880674) (mid:=1311885753) (hi:=1311890810) (u:=5079) (v:=5057) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30286848000=1311895860 :=
  positive_midpoint (a:=30286725120) (b:=30286848000) (c:=30286970880) (lo:=1311890810) (mid:=1311895860) (hi:=1311900947) (u:=5050) (v:=5087) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288814080=1311977302 :=
  positive_midpoint (a:=30286970880) (b:=30288814080) (c:=30290534400) (lo:=1311900947) (mid:=1311977302) (hi:=1312048759) (u:=76355) (v:=71457) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287831040=1311936434 :=
  positive_midpoint (a:=30286970880) (b:=30287831040) (c:=30288814080) (lo:=1311900947) (mid:=1311936434) (hi:=1311977302) (u:=35487) (v:=40868) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287462400=1311921341 :=
  positive_midpoint (a:=30286970880) (b:=30287462400) (c:=30287831040) (lo:=1311900947) (mid:=1311921341) (hi:=1311936434) (u:=20394) (v:=15093) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287216640=1311911207 :=
  positive_midpoint (a:=30286970880) (b:=30287216640) (c:=30287462400) (lo:=1311900947) (mid:=1311911207) (hi:=1311921341) (u:=10260) (v:=10134) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287093760=1311906095 :=
  positive_midpoint (a:=30286970880) (b:=30287093760) (c:=30287216640) (lo:=1311900947) (mid:=1311906095) (hi:=1311911207) (u:=5148) (v:=5112) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287339520=1311916279 :=
  positive_midpoint (a:=30287216640) (b:=30287339520) (c:=30287462400) (lo:=1311911207) (mid:=1311916279) (hi:=1311921341) (u:=5072) (v:=5062) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287702890=1311931131 :=
  positive_midpoint (a:=30287462400) (b:=30287702890) (c:=30287831040) (lo:=1311921341) (mid:=1311931131) (hi:=1311936434) (u:=9790) (v:=5303) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287585280=1311926264 :=
  positive_midpoint (a:=30287462400) (b:=30287585280) (c:=30287702890) (lo:=1311921341) (mid:=1311926264) (hi:=1311931131) (u:=4923) (v:=4867) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287708160=1311931366 :=
  positive_midpoint (a:=30287702890) (b:=30287708160) (c:=30287831040) (lo:=1311931131) (mid:=1311931366) (hi:=1311936434) (u:=235) (v:=5068) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288322560=1311956832 :=
  positive_midpoint (a:=30287831040) (b:=30288322560) (c:=30288814080) (lo:=1311936434) (mid:=1311956832) (hi:=1311977302) (u:=20398) (v:=20470) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288076800=1311946651 :=
  positive_midpoint (a:=30287831040) (b:=30288076800) (c:=30288322560) (lo:=1311936434) (mid:=1311946651) (hi:=1311956832) (u:=10217) (v:=10181) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30287953920=1311941575 :=
  positive_midpoint (a:=30287831040) (b:=30287953920) (c:=30288076800) (lo:=1311936434) (mid:=1311941575) (hi:=1311946651) (u:=5141) (v:=5076) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288199680=1311951781 :=
  positive_midpoint (a:=30288076800) (b:=30288199680) (c:=30288322560) (lo:=1311946651) (mid:=1311951781) (hi:=1311956832) (u:=5130) (v:=5051) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288568320=1311967071 :=
  positive_midpoint (a:=30288322560) (b:=30288568320) (c:=30288814080) (lo:=1311956832) (mid:=1311967071) (hi:=1311977302) (u:=10239) (v:=10231) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288445440=1311961939 :=
  positive_midpoint (a:=30288322560) (b:=30288445440) (c:=30288568320) (lo:=1311956832) (mid:=1311961939) (hi:=1311967071) (u:=5107) (v:=5132) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288691200=1311972200 :=
  positive_midpoint (a:=30288568320) (b:=30288691200) (c:=30288814080) (lo:=1311967071) (mid:=1311972200) (hi:=1311977302) (u:=5129) (v:=5102) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289674240=1312012875 :=
  positive_midpoint (a:=30288814080) (b:=30289674240) (c:=30290534400) (lo:=1311977302) (mid:=1312012875) (hi:=1312048759) (u:=35573) (v:=35884) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289305600=1311997676 :=
  positive_midpoint (a:=30288814080) (b:=30289305600) (c:=30289674240) (lo:=1311977302) (mid:=1311997676) (hi:=1312012875) (u:=20374) (v:=15199) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289059840=1311987483 :=
  positive_midpoint (a:=30288814080) (b:=30289059840) (c:=30289305600) (lo:=1311977302) (mid:=1311987483) (hi:=1311997676) (u:=10181) (v:=10193) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30288936960=1311982384 :=
  positive_midpoint (a:=30288814080) (b:=30288936960) (c:=30289059840) (lo:=1311977302) (mid:=1311982384) (hi:=1311987483) (u:=5082) (v:=5099) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289182720=1311992583 :=
  positive_midpoint (a:=30289059840) (b:=30289182720) (c:=30289305600) (lo:=1311987483) (mid:=1311992583) (hi:=1311997676) (u:=5100) (v:=5093) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289428480=1312002761 :=
  positive_midpoint (a:=30289305600) (b:=30289428480) (c:=30289674240) (lo:=1311997676) (mid:=1312002761) (hi:=1312012875) (u:=5085) (v:=10114) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289354201=1311999689 :=
  positive_midpoint (a:=30289305600) (b:=30289354201) (c:=30289428480) (lo:=1311997676) (mid:=1311999689) (hi:=1312002761) (u:=2013) (v:=3072) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289551360=1312007786 :=
  positive_midpoint (a:=30289428480) (b:=30289551360) (c:=30289674240) (lo:=1312002761) (mid:=1312007786) (hi:=1312012875) (u:=5025) (v:=5089) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30290165760=1312033350 :=
  positive_midpoint (a:=30289674240) (b:=30290165760) (c:=30290534400) (lo:=1312012875) (mid:=1312033350) (hi:=1312048759) (u:=20475) (v:=15409) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289920000=1312023071 :=
  positive_midpoint (a:=30289674240) (b:=30289920000) (c:=30290165760) (lo:=1312012875) (mid:=1312023071) (hi:=1312033350) (u:=10196) (v:=10279) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30289797120=1312017995 :=
  positive_midpoint (a:=30289674240) (b:=30289797120) (c:=30289920000) (lo:=1312012875) (mid:=1312017995) (hi:=1312023071) (u:=5120) (v:=5076) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30290042880=1312028216 :=
  positive_midpoint (a:=30289920000) (b:=30290042880) (c:=30290165760) (lo:=1312023071) (mid:=1312028216) (hi:=1312033350) (u:=5145) (v:=5134) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30290288640=1312038563 :=
  positive_midpoint (a:=30290165760) (b:=30290288640) (c:=30290534400) (lo:=1312033350) (mid:=1312038563) (hi:=1312048759) (u:=5213) (v:=10196) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30290271674=1312037842 :=
  positive_midpoint (a:=30290165760) (b:=30290271674) (c:=30290288640) (lo:=1312033350) (mid:=1312037842) (hi:=1312038563) (u:=4492) (v:=721) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30290411520=1312043677 :=
  positive_midpoint (a:=30290288640) (b:=30290411520) (c:=30290534400) (lo:=1312038563) (mid:=1312043677) (hi:=1312048759) (u:=5114) (v:=5082) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank330203FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30284400807:ℕ).primeCounting=1311794554 := c522 h0 h1
theorem rank330199FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30284767670:ℕ).primeCounting=1311809899 := c526 h0 h1
theorem rank330167FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30287702889:ℕ).primeCounting=1311931131 := c550 h0 h1
theorem rank330149FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30289354200:ℕ).primeCounting=1311999689 := c565 h0 h1
theorem rank330139FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30290271673:ℕ).primeCounting=1312037842 := c573 h0 h1
end ConfirmedCensus30226636800To30729953280
