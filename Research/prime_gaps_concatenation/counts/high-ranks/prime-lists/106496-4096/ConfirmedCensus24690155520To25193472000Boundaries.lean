module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24690155520To25193472000Bounds0
import ConfirmedCensus24690155520To25193472000Bounds1
import ConfirmedCensus24690155520To25193472000Bounds10
import ConfirmedCensus24690155520To25193472000Bounds11
import ConfirmedCensus24690155520To25193472000Bounds12
import ConfirmedCensus24690155520To25193472000Bounds13
import ConfirmedCensus24690155520To25193472000Bounds14
import ConfirmedCensus24690155520To25193472000Bounds15
import ConfirmedCensus24690155520To25193472000Bounds16
import ConfirmedCensus24690155520To25193472000Bounds17
import ConfirmedCensus24690155520To25193472000Bounds18
import ConfirmedCensus24690155520To25193472000Bounds19
import ConfirmedCensus24690155520To25193472000Bounds2
import ConfirmedCensus24690155520To25193472000Bounds20
import ConfirmedCensus24690155520To25193472000Bounds21
import ConfirmedCensus24690155520To25193472000Bounds22
import ConfirmedCensus24690155520To25193472000Bounds23
import ConfirmedCensus24690155520To25193472000Bounds24
import ConfirmedCensus24690155520To25193472000Bounds25
import ConfirmedCensus24690155520To25193472000Bounds26
import ConfirmedCensus24690155520To25193472000Bounds27
import ConfirmedCensus24690155520To25193472000Bounds28
import ConfirmedCensus24690155520To25193472000Bounds29
import ConfirmedCensus24690155520To25193472000Bounds3
import ConfirmedCensus24690155520To25193472000Bounds30
import ConfirmedCensus24690155520To25193472000Bounds31
import ConfirmedCensus24690155520To25193472000Bounds32
import ConfirmedCensus24690155520To25193472000Bounds33
import ConfirmedCensus24690155520To25193472000Bounds34
import ConfirmedCensus24690155520To25193472000Bounds35
import ConfirmedCensus24690155520To25193472000Bounds36
import ConfirmedCensus24690155520To25193472000Bounds37
import ConfirmedCensus24690155520To25193472000Bounds38
import ConfirmedCensus24690155520To25193472000Bounds39
import ConfirmedCensus24690155520To25193472000Bounds4
import ConfirmedCensus24690155520To25193472000Bounds40
import ConfirmedCensus24690155520To25193472000Bounds41
import ConfirmedCensus24690155520To25193472000Bounds42
import ConfirmedCensus24690155520To25193472000Bounds43
import ConfirmedCensus24690155520To25193472000Bounds44
import ConfirmedCensus24690155520To25193472000Bounds45
import ConfirmedCensus24690155520To25193472000Bounds46
import ConfirmedCensus24690155520To25193472000Bounds47
import ConfirmedCensus24690155520To25193472000Bounds48
import ConfirmedCensus24690155520To25193472000Bounds49
import ConfirmedCensus24690155520To25193472000Bounds5
import ConfirmedCensus24690155520To25193472000Bounds50
import ConfirmedCensus24690155520To25193472000Bounds51
import ConfirmedCensus24690155520To25193472000Bounds52
import ConfirmedCensus24690155520To25193472000Bounds53
import ConfirmedCensus24690155520To25193472000Bounds54
import ConfirmedCensus24690155520To25193472000Bounds55
import ConfirmedCensus24690155520To25193472000Bounds56
import ConfirmedCensus24690155520To25193472000Bounds57
import ConfirmedCensus24690155520To25193472000Bounds58
import ConfirmedCensus24690155520To25193472000Bounds59
import ConfirmedCensus24690155520To25193472000Bounds6
import ConfirmedCensus24690155520To25193472000Bounds60
import ConfirmedCensus24690155520To25193472000Bounds61
import ConfirmedCensus24690155520To25193472000Bounds62
import ConfirmedCensus24690155520To25193472000Bounds63
import ConfirmedCensus24690155520To25193472000Bounds64
import ConfirmedCensus24690155520To25193472000Bounds65
import ConfirmedCensus24690155520To25193472000Bounds66
import ConfirmedCensus24690155520To25193472000Bounds67
import ConfirmedCensus24690155520To25193472000Bounds68
import ConfirmedCensus24690155520To25193472000Bounds69
import ConfirmedCensus24690155520To25193472000Bounds7
import ConfirmedCensus24690155520To25193472000Bounds70
import ConfirmedCensus24690155520To25193472000Bounds71
import ConfirmedCensus24690155520To25193472000Bounds72
import ConfirmedCensus24690155520To25193472000Bounds73
import ConfirmedCensus24690155520To25193472000Bounds8
import ConfirmedCensus24690155520To25193472000Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24690155520To25193472000
theorem b0_128 : Nat.count Nat.Prime 24690155520+580153 ≤ Nat.count Nat.Prime 24704040960 :=
  join_positive_delta (a:=24690155520) (b:=24696913920) (c:=24704040960) (u:=282569) (v:=297584) (w:=580153) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 24690155520+877847 ≤ Nat.count Nat.Prime 24711168000 :=
  join_positive_delta (a:=24690155520) (b:=24704040960) (c:=24711168000) (u:=580153) (v:=297694) (w:=877847) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 24711168000+585635 ≤ Nat.count Nat.Prime 24725176320 :=
  join_positive_delta (a:=24711168000) (b:=24718663680) (c:=24725176320) (u:=313698) (v:=271937) (w:=585635) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 24690155520+1463482 ≤ Nat.count Nat.Prime 24725176320 :=
  join_positive_delta (a:=24690155520) (b:=24711168000) (c:=24725176320) (u:=877847) (v:=585635) (w:=1463482) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 24725176320+564139 ≤ Nat.count Nat.Prime 24738693120 :=
  join_positive_delta (a:=24725176320) (b:=24731934720) (c:=24738693120) (u:=282261) (v:=281878) (w:=564139) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 24725176320+841086 ≤ Nat.count Nat.Prime 24745328640 :=
  join_positive_delta (a:=24725176320) (b:=24738693120) (c:=24745328640) (u:=564139) (v:=276947) (w:=841086) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 24745328640+569736 ≤ Nat.count Nat.Prime 24758968320 :=
  join_positive_delta (a:=24745328640) (b:=24752087040) (c:=24758968320) (u:=282472) (v:=287264) (w:=569736) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 24725176320+1410822 ≤ Nat.count Nat.Prime 24758968320 :=
  join_positive_delta (a:=24725176320) (b:=24745328640) (c:=24758968320) (u:=841086) (v:=569736) (w:=1410822) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 24690155520+2874304 ≤ Nat.count Nat.Prime 24758968320 :=
  join_positive_delta (a:=24690155520) (b:=24725176320) (c:=24758968320) (u:=1463482) (v:=1410822) (w:=2874304) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 24758968320+564017 ≤ Nat.count Nat.Prime 24772485120 :=
  join_positive_delta (a:=24758968320) (b:=24765726720) (c:=24772485120) (u:=281777) (v:=282240) (w:=564017) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 24758968320+852703 ≤ Nat.count Nat.Prime 24779366400 :=
  join_positive_delta (a:=24758968320) (b:=24772485120) (c:=24779366400) (u:=564017) (v:=288686) (w:=852703) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 24779366400+585280 ≤ Nat.count Nat.Prime 24793374720 :=
  join_positive_delta (a:=24779366400) (b:=24786370560) (c:=24793374720) (u:=292913) (v:=292367) (w:=585280) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 24758968320+1437983 ≤ Nat.count Nat.Prime 24793374720 :=
  join_positive_delta (a:=24758968320) (b:=24779366400) (c:=24793374720) (u:=852703) (v:=585280) (w:=1437983) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 24793374720+574703 ≤ Nat.count Nat.Prime 24807137280 :=
  join_positive_delta (a:=24793374720) (b:=24800010240) (c:=24807137280) (u:=276963) (v:=297740) (w:=574703) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 24807137280+575774 ≤ Nat.count Nat.Prime 24820899840 :=
  join_positive_delta (a:=24807137280) (b:=24813772800) (c:=24820899840) (u:=277545) (v:=298229) (w:=575774) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 24793374720+1150477 ≤ Nat.count Nat.Prime 24820899840 :=
  join_positive_delta (a:=24793374720) (b:=24807137280) (c:=24820899840) (u:=574703) (v:=575774) (w:=1150477) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 24758968320+2588460 ≤ Nat.count Nat.Prime 24820899840 :=
  join_positive_delta (a:=24758968320) (b:=24793374720) (c:=24820899840) (u:=1437983) (v:=1150477) (w:=2588460) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 24690155520+5462764 ≤ Nat.count Nat.Prime 24820899840 :=
  join_positive_delta (a:=24690155520) (b:=24758968320) (c:=24820899840) (u:=2874304) (v:=2588460) (w:=5462764) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 24820899840+559439 ≤ Nat.count Nat.Prime 24834293760 :=
  join_positive_delta (a:=24820899840) (b:=24827535360) (c:=24834293760) (u:=276791) (v:=282648) (w:=559439) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 24820899840+847106 ≤ Nat.count Nat.Prime 24841175040 :=
  join_positive_delta (a:=24820899840) (b:=24834293760) (c:=24841175040) (u:=559439) (v:=287667) (w:=847106) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 24841175040+564286 ≤ Nat.count Nat.Prime 24854691840 :=
  join_positive_delta (a:=24841175040) (b:=24848056320) (c:=24854691840) (u:=287264) (v:=277022) (w:=564286) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 24820899840+1411392 ≤ Nat.count Nat.Prime 24854691840 :=
  join_positive_delta (a:=24820899840) (b:=24841175040) (c:=24854691840) (u:=847106) (v:=564286) (w:=1411392) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 24854691840+575224 ≤ Nat.count Nat.Prime 24868454400 :=
  join_positive_delta (a:=24854691840) (b:=24861450240) (c:=24868454400) (u:=282697) (v:=292527) (w:=575224) b1536_1600 b1600_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 24868454400+554566 ≤ Nat.count Nat.Prime 24881725440 :=
  join_positive_delta (a:=24868454400) (b:=24875089920) (c:=24881725440) (u:=277401) (v:=277165) (w:=554566) b1664_1728 b1728_1792 (by decide)
theorem b1536_1792 : Nat.count Nat.Prime 24854691840+1129790 ≤ Nat.count Nat.Prime 24881725440 :=
  join_positive_delta (a:=24854691840) (b:=24868454400) (c:=24881725440) (u:=575224) (v:=554566) (w:=1129790) b1536_1664 b1664_1792 (by decide)
theorem b1216_1792 : Nat.count Nat.Prime 24820899840+2541182 ≤ Nat.count Nat.Prime 24881725440 :=
  join_positive_delta (a:=24820899840) (b:=24854691840) (c:=24881725440) (u:=1411392) (v:=1129790) (w:=2541182) b1216_1536 b1536_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 24881725440+589710 ≤ Nat.count Nat.Prime 24895856640 :=
  join_positive_delta (a:=24881725440) (b:=24888729600) (c:=24895856640) (u:=292388) (v:=297322) (w:=589710) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 24881725440+877486 ≤ Nat.count Nat.Prime 24902737920 :=
  join_positive_delta (a:=24881725440) (b:=24895856640) (c:=24902737920) (u:=589710) (v:=287776) (w:=877486) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 24902737920+580294 ≤ Nat.count Nat.Prime 24916623360 :=
  join_positive_delta (a:=24902737920) (b:=24909742080) (c:=24916623360) (u:=292586) (v:=287708) (w:=580294) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 24881725440+1457780 ≤ Nat.count Nat.Prime 24916623360 :=
  join_positive_delta (a:=24881725440) (b:=24902737920) (c:=24916623360) (u:=877486) (v:=580294) (w:=1457780) b1792_1984 b1984_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 24916623360+579663 ≤ Nat.count Nat.Prime 24930508800 :=
  join_positive_delta (a:=24916623360) (b:=24923381760) (c:=24930508800) (u:=282196) (v:=297467) (w:=579663) b2112_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 24930508800+569275 ≤ Nat.count Nat.Prime 24944148480 :=
  join_positive_delta (a:=24930508800) (b:=24937144320) (c:=24944148480) (u:=276880) (v:=292395) (w:=569275) b2240_2304 b2304_2368 (by decide)
theorem b2112_2368 : Nat.count Nat.Prime 24916623360+1148938 ≤ Nat.count Nat.Prime 24944148480 :=
  join_positive_delta (a:=24916623360) (b:=24930508800) (c:=24944148480) (u:=579663) (v:=569275) (w:=1148938) b2112_2240 b2240_2368 (by decide)
theorem b1792_2368 : Nat.count Nat.Prime 24881725440+2606718 ≤ Nat.count Nat.Prime 24944148480 :=
  join_positive_delta (a:=24881725440) (b:=24916623360) (c:=24944148480) (u:=1457780) (v:=1148938) (w:=2606718) b1792_2112 b2112_2368 (by decide)
theorem b1216_2368 : Nat.count Nat.Prime 24820899840+5147900 ≤ Nat.count Nat.Prime 24944148480 :=
  join_positive_delta (a:=24820899840) (b:=24881725440) (c:=24944148480) (u:=2541182) (v:=2606718) (w:=5147900) b1216_1792 b1792_2368 (by decide)
theorem b0_2368 : Nat.count Nat.Prime 24690155520+10610664 ≤ Nat.count Nat.Prime 24944148480 :=
  join_positive_delta (a:=24690155520) (b:=24820899840) (c:=24944148480) (u:=5462764) (v:=5147900) (w:=10610664) b0_1216 b1216_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 24944148480+580412 ≤ Nat.count Nat.Prime 24958033920 :=
  join_positive_delta (a:=24944148480) (b:=24951275520) (c:=24958033920) (u:=297902) (v:=282510) (w:=580412) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 24944148480+867990 ≤ Nat.count Nat.Prime 24964915200 :=
  join_positive_delta (a:=24944148480) (b:=24958033920) (c:=24964915200) (u:=580412) (v:=287578) (w:=867990) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 24964915200+595440 ≤ Nat.count Nat.Prime 24979169280 :=
  join_positive_delta (a:=24964915200) (b:=24972165120) (c:=24979169280) (u:=302949) (v:=292491) (w:=595440) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 24944148480+1463430 ≤ Nat.count Nat.Prime 24979169280 :=
  join_positive_delta (a:=24944148480) (b:=24964915200) (c:=24979169280) (u:=867990) (v:=595440) (w:=1463430) b2368_2560 b2560_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 24979169280+559737 ≤ Nat.count Nat.Prime 24992563200 :=
  join_positive_delta (a:=24979169280) (b:=24985559040) (c:=24992563200) (u:=267428) (v:=292309) (w:=559737) b2688_2752 b2752_2816 (by decide)
theorem b2688_2880 : Nat.count Nat.Prime 24979169280+847103 ≤ Nat.count Nat.Prime 24999437513 :=
  join_positive_delta (a:=24979169280) (b:=24992563200) (c:=24999437513) (u:=559737) (v:=287366) (w:=847103) b2688_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 24999437513+579343 ≤ Nat.count Nat.Prime 25013319593 :=
  join_positive_delta (a:=24999437513) (b:=25006202880) (c:=25013319593) (u:=282424) (v:=296919) (w:=579343) b2880_2944 b2944_3008 (by decide)
theorem b2688_3008 : Nat.count Nat.Prime 24979169280+1426446 ≤ Nat.count Nat.Prime 25013319593 :=
  join_positive_delta (a:=24979169280) (b:=24999437513) (c:=25013319593) (u:=847103) (v:=579343) (w:=1426446) b2688_2880 b2880_3008 (by decide)
theorem b2368_3008 : Nat.count Nat.Prime 24944148480+2889876 ≤ Nat.count Nat.Prime 25013319593 :=
  join_positive_delta (a:=24944148480) (b:=24979169280) (c:=25013319593) (u:=1463430) (v:=1426446) (w:=2889876) b2368_2688 b2688_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 25013319593+550305 ≤ Nat.count Nat.Prime 25026478080 :=
  join_positive_delta (a:=25013319593) (b:=25019842560) (c:=25026478080) (u:=272903) (v:=277402) (w:=550305) b3008_3072 b3072_3136 (by decide)
theorem b3008_3200 : Nat.count Nat.Prime 25013319593+827301 ≤ Nat.count Nat.Prime 25033113600 :=
  join_positive_delta (a:=25013319593) (b:=25026478080) (c:=25033113600) (u:=550305) (v:=276996) (w:=827301) b3008_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 25033113600+585277 ≤ Nat.count Nat.Prime 25047121920 :=
  join_positive_delta (a:=25033113600) (b:=25039994880) (c:=25047121920) (u:=287521) (v:=297756) (w:=585277) b3200_3264 b3264_3328 (by decide)
theorem b3008_3328 : Nat.count Nat.Prime 25013319593+1412578 ≤ Nat.count Nat.Prime 25047121920 :=
  join_positive_delta (a:=25013319593) (b:=25033113600) (c:=25047121920) (u:=827301) (v:=585277) (w:=1412578) b3008_3200 b3200_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 25047121920+554582 ≤ Nat.count Nat.Prime 25060392960 :=
  join_positive_delta (a:=25047121920) (b:=25053757440) (c:=25060392960) (u:=277536) (v:=277046) (w:=554582) b3328_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 25060392960+574450 ≤ Nat.count Nat.Prime 25074155520 :=
  join_positive_delta (a:=25060392960) (b:=25067397120) (c:=25074155520) (u:=292429) (v:=282021) (w:=574450) b3456_3520 b3520_3584 (by decide)
theorem b3328_3584 : Nat.count Nat.Prime 25047121920+1129032 ≤ Nat.count Nat.Prime 25074155520 :=
  join_positive_delta (a:=25047121920) (b:=25060392960) (c:=25074155520) (u:=554582) (v:=574450) (w:=1129032) b3328_3456 b3456_3584 (by decide)
theorem b3008_3584 : Nat.count Nat.Prime 25013319593+2541610 ≤ Nat.count Nat.Prime 25074155520 :=
  join_positive_delta (a:=25013319593) (b:=25047121920) (c:=25074155520) (u:=1412578) (v:=1129032) (w:=2541610) b3008_3328 b3328_3584 (by decide)
theorem b2368_3584 : Nat.count Nat.Prime 24944148480+5431486 ≤ Nat.count Nat.Prime 25074155520 :=
  join_positive_delta (a:=24944148480) (b:=25013319593) (c:=25074155520) (u:=2889876) (v:=2541610) (w:=5431486) b2368_3008 b3008_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 25074155520+584807 ≤ Nat.count Nat.Prime 25088163840 :=
  join_positive_delta (a:=25074155520) (b:=25081282560) (c:=25088163840) (u:=297439) (v:=287368) (w:=584807) b3584_3648 b3648_3712 (by decide)
theorem b3584_3776 : Nat.count Nat.Prime 25074155520+866687 ≤ Nat.count Nat.Prime 25094922240 :=
  join_positive_delta (a:=25074155520) (b:=25088163840) (c:=25094922240) (u:=584807) (v:=281880) (w:=866687) b3584_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 25094922240+554246 ≤ Nat.count Nat.Prime 25108193280 :=
  join_positive_delta (a:=25094922240) (b:=25101557760) (c:=25108193280) (u:=277052) (v:=277194) (w:=554246) b3776_3840 b3840_3904 (by decide)
theorem b3584_3904 : Nat.count Nat.Prime 25074155520+1420933 ≤ Nat.count Nat.Prime 25108193280 :=
  join_positive_delta (a:=25074155520) (b:=25094922240) (c:=25108193280) (u:=866687) (v:=554246) (w:=1420933) b3584_3776 b3776_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 25108193280+564287 ≤ Nat.count Nat.Prime 25121710080 :=
  join_positive_delta (a:=25108193280) (b:=25114951680) (c:=25121710080) (u:=282363) (v:=281924) (w:=564287) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 25121710080+569145 ≤ Nat.count Nat.Prime 25135349760 :=
  join_positive_delta (a:=25121710080) (b:=25128345600) (c:=25135349760) (u:=276886) (v:=292259) (w:=569145) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 25108193280+1133432 ≤ Nat.count Nat.Prime 25135349760 :=
  join_positive_delta (a:=25108193280) (b:=25121710080) (c:=25135349760) (u:=564287) (v:=569145) (w:=1133432) b3904_4032 b4032_4160 (by decide)
theorem b3584_4160 : Nat.count Nat.Prime 25074155520+2554365 ≤ Nat.count Nat.Prime 25135349760 :=
  join_positive_delta (a:=25074155520) (b:=25108193280) (c:=25135349760) (u:=1420933) (v:=1133432) (w:=2554365) b3584_3904 b3904_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 25135349760+569791 ≤ Nat.count Nat.Prime 25148989440 :=
  join_positive_delta (a:=25135349760) (b:=25142108160) (c:=25148989440) (u:=282438) (v:=287353) (w:=569791) b4160_4224 b4224_4288 (by decide)
theorem b4160_4352 : Nat.count Nat.Prime 25135349760+856717 ≤ Nat.count Nat.Prime 25155870720 :=
  join_positive_delta (a:=25135349760) (b:=25148989440) (c:=25155870720) (u:=569791) (v:=286926) (w:=856717) b4160_4288 b4288_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 25155870720+577936 ≤ Nat.count Nat.Prime 25169706748 :=
  join_positive_delta (a:=25155870720) (b:=25162629120) (c:=25169706748) (u:=282288) (v:=295648) (w:=577936) b4352_4416 b4416_4480 (by decide)
theorem b4160_4480 : Nat.count Nat.Prime 25135349760+1434653 ≤ Nat.count Nat.Prime 25169706748 :=
  join_positive_delta (a:=25135349760) (b:=25155870720) (c:=25169706748) (u:=856717) (v:=577936) (w:=1434653) b4160_4352 b4352_4480 (by decide)
theorem b4480_4608 : Nat.count Nat.Prime 25169706748+566327 ≤ Nat.count Nat.Prime 25183272960 :=
  join_positive_delta (a:=25169706748) (b:=25176268800) (c:=25183272960) (u:=273835) (v:=292492) (w:=566327) b4480_4544 b4544_4608 (by decide)
theorem b4608_4706 : Nat.count Nat.Prime 25183272960+426722 ≤ Nat.count Nat.Prime 25193472000 :=
  join_positive_delta (a:=25183272960) (b:=25190031360) (c:=25193472000) (u:=282755) (v:=143967) (w:=426722) b4608_4672 b4672_4706 (by decide)
theorem b4480_4706 : Nat.count Nat.Prime 25169706748+993049 ≤ Nat.count Nat.Prime 25193472000 :=
  join_positive_delta (a:=25169706748) (b:=25183272960) (c:=25193472000) (u:=566327) (v:=426722) (w:=993049) b4480_4608 b4608_4706 (by decide)
theorem b4160_4706 : Nat.count Nat.Prime 25135349760+2427702 ≤ Nat.count Nat.Prime 25193472000 :=
  join_positive_delta (a:=25135349760) (b:=25169706748) (c:=25193472000) (u:=1434653) (v:=993049) (w:=2427702) b4160_4480 b4480_4706 (by decide)
theorem b3584_4706 : Nat.count Nat.Prime 25074155520+4982067 ≤ Nat.count Nat.Prime 25193472000 :=
  join_positive_delta (a:=25074155520) (b:=25135349760) (c:=25193472000) (u:=2554365) (v:=2427702) (w:=4982067) b3584_4160 b4160_4706 (by decide)
theorem b2368_4706 : Nat.count Nat.Prime 24944148480+10413553 ≤ Nat.count Nat.Prime 25193472000 :=
  join_positive_delta (a:=24944148480) (b:=25074155520) (c:=25193472000) (u:=5431486) (v:=4982067) (w:=10413553) b2368_3584 b3584_4706 (by decide)
theorem b0_4706 : Nat.count Nat.Prime 24690155520+21024217 ≤ Nat.count Nat.Prime 25193472000 :=
  join_positive_delta (a:=24690155520) (b:=24944148480) (c:=25193472000) (u:=10610664) (v:=10413553) (w:=21024217) b0_2368 b2368_4706 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24690155520=1079042718 := h0
theorem c4706 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25193472000=1100066935 := h1
theorem c2368 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24944148480=1089653382 :=
  positive_midpoint (a:=24690155520) (b:=24944148480) (c:=25193472000) (lo:=1079042718) (mid:=1089653382) (hi:=1100066935) (u:=10610664) (v:=10413553) b0_2368 b2368_4706 (c0 h0 h1) (c4706 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24820899840=1084505482 :=
  positive_midpoint (a:=24690155520) (b:=24820899840) (c:=24944148480) (lo:=1079042718) (mid:=1084505482) (hi:=1089653382) (u:=5462764) (v:=5147900) b0_1216 b1216_2368 (c0 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24758968320=1081917022 :=
  positive_midpoint (a:=24690155520) (b:=24758968320) (c:=24820899840) (lo:=1079042718) (mid:=1081917022) (hi:=1084505482) (u:=2874304) (v:=2588460) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24725176320=1080506200 :=
  positive_midpoint (a:=24690155520) (b:=24725176320) (c:=24758968320) (lo:=1079042718) (mid:=1080506200) (hi:=1081917022) (u:=1463482) (v:=1410822) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711168000=1079920565 :=
  positive_midpoint (a:=24690155520) (b:=24711168000) (c:=24725176320) (lo:=1079042718) (mid:=1079920565) (hi:=1080506200) (u:=877847) (v:=585635) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704040960=1079622871 :=
  positive_midpoint (a:=24690155520) (b:=24704040960) (c:=24711168000) (lo:=1079042718) (mid:=1079622871) (hi:=1079920565) (u:=580153) (v:=297694) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24696913920=1079325287 :=
  positive_midpoint (a:=24690155520) (b:=24696913920) (c:=24704040960) (lo:=1079042718) (mid:=1079325287) (hi:=1079622871) (u:=282569) (v:=297584) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718663680=1080234263 :=
  positive_midpoint (a:=24711168000) (b:=24718663680) (c:=24725176320) (lo:=1079920565) (mid:=1080234263) (hi:=1080506200) (u:=313698) (v:=271937) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24745328640=1081347286 :=
  positive_midpoint (a:=24725176320) (b:=24745328640) (c:=24758968320) (lo:=1080506200) (mid:=1081347286) (hi:=1081917022) (u:=841086) (v:=569736) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24738693120=1081070339 :=
  positive_midpoint (a:=24725176320) (b:=24738693120) (c:=24745328640) (lo:=1080506200) (mid:=1081070339) (hi:=1081347286) (u:=564139) (v:=276947) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24731934720=1080788461 :=
  positive_midpoint (a:=24725176320) (b:=24731934720) (c:=24738693120) (lo:=1080506200) (mid:=1080788461) (hi:=1081070339) (u:=282261) (v:=281878) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24752087040=1081629758 :=
  positive_midpoint (a:=24745328640) (b:=24752087040) (c:=24758968320) (lo:=1081347286) (mid:=1081629758) (hi:=1081917022) (u:=282472) (v:=287264) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24793374720=1083355005 :=
  positive_midpoint (a:=24758968320) (b:=24793374720) (c:=24820899840) (lo:=1081917022) (mid:=1083355005) (hi:=1084505482) (u:=1437983) (v:=1150477) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24779366400=1082769725 :=
  positive_midpoint (a:=24758968320) (b:=24779366400) (c:=24793374720) (lo:=1081917022) (mid:=1082769725) (hi:=1083355005) (u:=852703) (v:=585280) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24772485120=1082481039 :=
  positive_midpoint (a:=24758968320) (b:=24772485120) (c:=24779366400) (lo:=1081917022) (mid:=1082481039) (hi:=1082769725) (u:=564017) (v:=288686) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24765726720=1082198799 :=
  positive_midpoint (a:=24758968320) (b:=24765726720) (c:=24772485120) (lo:=1081917022) (mid:=1082198799) (hi:=1082481039) (u:=281777) (v:=282240) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24786370560=1083062638 :=
  positive_midpoint (a:=24779366400) (b:=24786370560) (c:=24793374720) (lo:=1082769725) (mid:=1083062638) (hi:=1083355005) (u:=292913) (v:=292367) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24807137280=1083929708 :=
  positive_midpoint (a:=24793374720) (b:=24807137280) (c:=24820899840) (lo:=1083355005) (mid:=1083929708) (hi:=1084505482) (u:=574703) (v:=575774) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24800010240=1083631968 :=
  positive_midpoint (a:=24793374720) (b:=24800010240) (c:=24807137280) (lo:=1083355005) (mid:=1083631968) (hi:=1083929708) (u:=276963) (v:=297740) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24813772800=1084207253 :=
  positive_midpoint (a:=24807137280) (b:=24813772800) (c:=24820899840) (lo:=1083929708) (mid:=1084207253) (hi:=1084505482) (u:=277545) (v:=298229) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24881725440=1087046664 :=
  positive_midpoint (a:=24820899840) (b:=24881725440) (c:=24944148480) (lo:=1084505482) (mid:=1087046664) (hi:=1089653382) (u:=2541182) (v:=2606718) b1216_1792 b1792_2368 (c1216 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24854691840=1085916874 :=
  positive_midpoint (a:=24820899840) (b:=24854691840) (c:=24881725440) (lo:=1084505482) (mid:=1085916874) (hi:=1087046664) (u:=1411392) (v:=1129790) b1216_1536 b1536_1792 (c1216 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24841175040=1085352588 :=
  positive_midpoint (a:=24820899840) (b:=24841175040) (c:=24854691840) (lo:=1084505482) (mid:=1085352588) (hi:=1085916874) (u:=847106) (v:=564286) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24834293760=1085064921 :=
  positive_midpoint (a:=24820899840) (b:=24834293760) (c:=24841175040) (lo:=1084505482) (mid:=1085064921) (hi:=1085352588) (u:=559439) (v:=287667) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24827535360=1084782273 :=
  positive_midpoint (a:=24820899840) (b:=24827535360) (c:=24834293760) (lo:=1084505482) (mid:=1084782273) (hi:=1085064921) (u:=276791) (v:=282648) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24848056320=1085639852 :=
  positive_midpoint (a:=24841175040) (b:=24848056320) (c:=24854691840) (lo:=1085352588) (mid:=1085639852) (hi:=1085916874) (u:=287264) (v:=277022) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24868454400=1086492098 :=
  positive_midpoint (a:=24854691840) (b:=24868454400) (c:=24881725440) (lo:=1085916874) (mid:=1086492098) (hi:=1087046664) (u:=575224) (v:=554566) b1536_1664 b1664_1792 (c1536 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24861450240=1086199571 :=
  positive_midpoint (a:=24854691840) (b:=24861450240) (c:=24868454400) (lo:=1085916874) (mid:=1086199571) (hi:=1086492098) (u:=282697) (v:=292527) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24875089920=1086769499 :=
  positive_midpoint (a:=24868454400) (b:=24875089920) (c:=24881725440) (lo:=1086492098) (mid:=1086769499) (hi:=1087046664) (u:=277401) (v:=277165) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24916623360=1088504444 :=
  positive_midpoint (a:=24881725440) (b:=24916623360) (c:=24944148480) (lo:=1087046664) (mid:=1088504444) (hi:=1089653382) (u:=1457780) (v:=1148938) b1792_2112 b2112_2368 (c1792 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24902737920=1087924150 :=
  positive_midpoint (a:=24881725440) (b:=24902737920) (c:=24916623360) (lo:=1087046664) (mid:=1087924150) (hi:=1088504444) (u:=877486) (v:=580294) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24895856640=1087636374 :=
  positive_midpoint (a:=24881725440) (b:=24895856640) (c:=24902737920) (lo:=1087046664) (mid:=1087636374) (hi:=1087924150) (u:=589710) (v:=287776) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24888729600=1087339052 :=
  positive_midpoint (a:=24881725440) (b:=24888729600) (c:=24895856640) (lo:=1087046664) (mid:=1087339052) (hi:=1087636374) (u:=292388) (v:=297322) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24909742080=1088216736 :=
  positive_midpoint (a:=24902737920) (b:=24909742080) (c:=24916623360) (lo:=1087924150) (mid:=1088216736) (hi:=1088504444) (u:=292586) (v:=287708) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24930508800=1089084107 :=
  positive_midpoint (a:=24916623360) (b:=24930508800) (c:=24944148480) (lo:=1088504444) (mid:=1089084107) (hi:=1089653382) (u:=579663) (v:=569275) b2112_2240 b2240_2368 (c2112 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24923381760=1088786640 :=
  positive_midpoint (a:=24916623360) (b:=24923381760) (c:=24930508800) (lo:=1088504444) (mid:=1088786640) (hi:=1089084107) (u:=282196) (v:=297467) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24937144320=1089360987 :=
  positive_midpoint (a:=24930508800) (b:=24937144320) (c:=24944148480) (lo:=1089084107) (mid:=1089360987) (hi:=1089653382) (u:=276880) (v:=292395) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25074155520=1095084868 :=
  positive_midpoint (a:=24944148480) (b:=25074155520) (c:=25193472000) (lo:=1089653382) (mid:=1095084868) (hi:=1100066935) (u:=5431486) (v:=4982067) b2368_3584 b3584_4706 (c2368 h0 h1) (c4706 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25013319593=1092543258 :=
  positive_midpoint (a:=24944148480) (b:=25013319593) (c:=25074155520) (lo:=1089653382) (mid:=1092543258) (hi:=1095084868) (u:=2889876) (v:=2541610) b2368_3008 b3008_3584 (c2368 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24979169280=1091116812 :=
  positive_midpoint (a:=24944148480) (b:=24979169280) (c:=25013319593) (lo:=1089653382) (mid:=1091116812) (hi:=1092543258) (u:=1463430) (v:=1426446) b2368_2688 b2688_3008 (c2368 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24964915200=1090521372 :=
  positive_midpoint (a:=24944148480) (b:=24964915200) (c:=24979169280) (lo:=1089653382) (mid:=1090521372) (hi:=1091116812) (u:=867990) (v:=595440) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24958033920=1090233794 :=
  positive_midpoint (a:=24944148480) (b:=24958033920) (c:=24964915200) (lo:=1089653382) (mid:=1090233794) (hi:=1090521372) (u:=580412) (v:=287578) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24951275520=1089951284 :=
  positive_midpoint (a:=24944148480) (b:=24951275520) (c:=24958033920) (lo:=1089653382) (mid:=1089951284) (hi:=1090233794) (u:=297902) (v:=282510) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24972165120=1090824321 :=
  positive_midpoint (a:=24964915200) (b:=24972165120) (c:=24979169280) (lo:=1090521372) (mid:=1090824321) (hi:=1091116812) (u:=302949) (v:=292491) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24999437513=1091963915 :=
  positive_midpoint (a:=24979169280) (b:=24999437513) (c:=25013319593) (lo:=1091116812) (mid:=1091963915) (hi:=1092543258) (u:=847103) (v:=579343) b2688_2880 b2880_3008 (c2688 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24992563200=1091676549 :=
  positive_midpoint (a:=24979169280) (b:=24992563200) (c:=24999437513) (lo:=1091116812) (mid:=1091676549) (hi:=1091963915) (u:=559737) (v:=287366) b2688_2816 b2816_2880 (c2688 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24985559040=1091384240 :=
  positive_midpoint (a:=24979169280) (b:=24985559040) (c:=24992563200) (lo:=1091116812) (mid:=1091384240) (hi:=1091676549) (u:=267428) (v:=292309) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25006202880=1092246339 :=
  positive_midpoint (a:=24999437513) (b:=25006202880) (c:=25013319593) (lo:=1091963915) (mid:=1092246339) (hi:=1092543258) (u:=282424) (v:=296919) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25047121920=1093955836 :=
  positive_midpoint (a:=25013319593) (b:=25047121920) (c:=25074155520) (lo:=1092543258) (mid:=1093955836) (hi:=1095084868) (u:=1412578) (v:=1129032) b3008_3328 b3328_3584 (c3008 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25033113600=1093370559 :=
  positive_midpoint (a:=25013319593) (b:=25033113600) (c:=25047121920) (lo:=1092543258) (mid:=1093370559) (hi:=1093955836) (u:=827301) (v:=585277) b3008_3200 b3200_3328 (c3008 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25026478080=1093093563 :=
  positive_midpoint (a:=25013319593) (b:=25026478080) (c:=25033113600) (lo:=1092543258) (mid:=1093093563) (hi:=1093370559) (u:=550305) (v:=276996) b3008_3136 b3136_3200 (c3008 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25019842560=1092816161 :=
  positive_midpoint (a:=25013319593) (b:=25019842560) (c:=25026478080) (lo:=1092543258) (mid:=1092816161) (hi:=1093093563) (u:=272903) (v:=277402) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25039994880=1093658080 :=
  positive_midpoint (a:=25033113600) (b:=25039994880) (c:=25047121920) (lo:=1093370559) (mid:=1093658080) (hi:=1093955836) (u:=287521) (v:=297756) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25060392960=1094510418 :=
  positive_midpoint (a:=25047121920) (b:=25060392960) (c:=25074155520) (lo:=1093955836) (mid:=1094510418) (hi:=1095084868) (u:=554582) (v:=574450) b3328_3456 b3456_3584 (c3328 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25053757440=1094233372 :=
  positive_midpoint (a:=25047121920) (b:=25053757440) (c:=25060392960) (lo:=1093955836) (mid:=1094233372) (hi:=1094510418) (u:=277536) (v:=277046) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25067397120=1094802847 :=
  positive_midpoint (a:=25060392960) (b:=25067397120) (c:=25074155520) (lo:=1094510418) (mid:=1094802847) (hi:=1095084868) (u:=292429) (v:=282021) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25135349760=1097639233 :=
  positive_midpoint (a:=25074155520) (b:=25135349760) (c:=25193472000) (lo:=1095084868) (mid:=1097639233) (hi:=1100066935) (u:=2554365) (v:=2427702) b3584_4160 b4160_4706 (c3584 h0 h1) (c4706 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25108193280=1096505801 :=
  positive_midpoint (a:=25074155520) (b:=25108193280) (c:=25135349760) (lo:=1095084868) (mid:=1096505801) (hi:=1097639233) (u:=1420933) (v:=1133432) b3584_3904 b3904_4160 (c3584 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25094922240=1095951555 :=
  positive_midpoint (a:=25074155520) (b:=25094922240) (c:=25108193280) (lo:=1095084868) (mid:=1095951555) (hi:=1096505801) (u:=866687) (v:=554246) b3584_3776 b3776_3904 (c3584 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25088163840=1095669675 :=
  positive_midpoint (a:=25074155520) (b:=25088163840) (c:=25094922240) (lo:=1095084868) (mid:=1095669675) (hi:=1095951555) (u:=584807) (v:=281880) b3584_3712 b3712_3776 (c3584 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25081282560=1095382307 :=
  positive_midpoint (a:=25074155520) (b:=25081282560) (c:=25088163840) (lo:=1095084868) (mid:=1095382307) (hi:=1095669675) (u:=297439) (v:=287368) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25101557760=1096228607 :=
  positive_midpoint (a:=25094922240) (b:=25101557760) (c:=25108193280) (lo:=1095951555) (mid:=1096228607) (hi:=1096505801) (u:=277052) (v:=277194) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25121710080=1097070088 :=
  positive_midpoint (a:=25108193280) (b:=25121710080) (c:=25135349760) (lo:=1096505801) (mid:=1097070088) (hi:=1097639233) (u:=564287) (v:=569145) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25114951680=1096788164 :=
  positive_midpoint (a:=25108193280) (b:=25114951680) (c:=25121710080) (lo:=1096505801) (mid:=1096788164) (hi:=1097070088) (u:=282363) (v:=281924) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25128345600=1097346974 :=
  positive_midpoint (a:=25121710080) (b:=25128345600) (c:=25135349760) (lo:=1097070088) (mid:=1097346974) (hi:=1097639233) (u:=276886) (v:=292259) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25169706748=1099073886 :=
  positive_midpoint (a:=25135349760) (b:=25169706748) (c:=25193472000) (lo:=1097639233) (mid:=1099073886) (hi:=1100066935) (u:=1434653) (v:=993049) b4160_4480 b4480_4706 (c4160 h0 h1) (c4706 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25155870720=1098495950 :=
  positive_midpoint (a:=25135349760) (b:=25155870720) (c:=25169706748) (lo:=1097639233) (mid:=1098495950) (hi:=1099073886) (u:=856717) (v:=577936) b4160_4352 b4352_4480 (c4160 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25148989440=1098209024 :=
  positive_midpoint (a:=25135349760) (b:=25148989440) (c:=25155870720) (lo:=1097639233) (mid:=1098209024) (hi:=1098495950) (u:=569791) (v:=286926) b4160_4288 b4288_4352 (c4160 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25142108160=1097921671 :=
  positive_midpoint (a:=25135349760) (b:=25142108160) (c:=25148989440) (lo:=1097639233) (mid:=1097921671) (hi:=1098209024) (u:=282438) (v:=287353) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25162629120=1098778238 :=
  positive_midpoint (a:=25155870720) (b:=25162629120) (c:=25169706748) (lo:=1098495950) (mid:=1098778238) (hi:=1099073886) (u:=282288) (v:=295648) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25183272960=1099640213 :=
  positive_midpoint (a:=25169706748) (b:=25183272960) (c:=25193472000) (lo:=1099073886) (mid:=1099640213) (hi:=1100066935) (u:=566327) (v:=426722) b4480_4608 b4608_4706 (c4480 h0 h1) (c4706 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25176268800=1099347721 :=
  positive_midpoint (a:=25169706748) (b:=25176268800) (c:=25183272960) (lo:=1099073886) (mid:=1099347721) (hi:=1099640213) (u:=273835) (v:=292492) b4480_4544 b4544_4608 (c4480 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 25190031360=1099922968 :=
  positive_midpoint (a:=25183272960) (b:=25190031360) (c:=25193472000) (lo:=1099640213) (mid:=1099922968) (hi:=1100066935) (u:=282755) (v:=143967) b4608_4672 b4672_4706 (c4608 h0 h1) (c4706 h0 h1) (by decide) (by decide)
end ConfirmedCensus24690155520To25193472000
