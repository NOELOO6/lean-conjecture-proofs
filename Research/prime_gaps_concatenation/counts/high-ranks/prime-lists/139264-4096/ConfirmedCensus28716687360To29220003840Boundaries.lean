module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28716687360To29220003840Bounds0
import ConfirmedCensus28716687360To29220003840Bounds1
import ConfirmedCensus28716687360To29220003840Bounds10
import ConfirmedCensus28716687360To29220003840Bounds11
import ConfirmedCensus28716687360To29220003840Bounds12
import ConfirmedCensus28716687360To29220003840Bounds13
import ConfirmedCensus28716687360To29220003840Bounds14
import ConfirmedCensus28716687360To29220003840Bounds15
import ConfirmedCensus28716687360To29220003840Bounds16
import ConfirmedCensus28716687360To29220003840Bounds17
import ConfirmedCensus28716687360To29220003840Bounds18
import ConfirmedCensus28716687360To29220003840Bounds19
import ConfirmedCensus28716687360To29220003840Bounds2
import ConfirmedCensus28716687360To29220003840Bounds20
import ConfirmedCensus28716687360To29220003840Bounds21
import ConfirmedCensus28716687360To29220003840Bounds22
import ConfirmedCensus28716687360To29220003840Bounds23
import ConfirmedCensus28716687360To29220003840Bounds24
import ConfirmedCensus28716687360To29220003840Bounds25
import ConfirmedCensus28716687360To29220003840Bounds26
import ConfirmedCensus28716687360To29220003840Bounds27
import ConfirmedCensus28716687360To29220003840Bounds28
import ConfirmedCensus28716687360To29220003840Bounds29
import ConfirmedCensus28716687360To29220003840Bounds3
import ConfirmedCensus28716687360To29220003840Bounds30
import ConfirmedCensus28716687360To29220003840Bounds31
import ConfirmedCensus28716687360To29220003840Bounds32
import ConfirmedCensus28716687360To29220003840Bounds33
import ConfirmedCensus28716687360To29220003840Bounds34
import ConfirmedCensus28716687360To29220003840Bounds35
import ConfirmedCensus28716687360To29220003840Bounds36
import ConfirmedCensus28716687360To29220003840Bounds37
import ConfirmedCensus28716687360To29220003840Bounds38
import ConfirmedCensus28716687360To29220003840Bounds39
import ConfirmedCensus28716687360To29220003840Bounds4
import ConfirmedCensus28716687360To29220003840Bounds40
import ConfirmedCensus28716687360To29220003840Bounds41
import ConfirmedCensus28716687360To29220003840Bounds42
import ConfirmedCensus28716687360To29220003840Bounds43
import ConfirmedCensus28716687360To29220003840Bounds44
import ConfirmedCensus28716687360To29220003840Bounds45
import ConfirmedCensus28716687360To29220003840Bounds46
import ConfirmedCensus28716687360To29220003840Bounds47
import ConfirmedCensus28716687360To29220003840Bounds48
import ConfirmedCensus28716687360To29220003840Bounds49
import ConfirmedCensus28716687360To29220003840Bounds5
import ConfirmedCensus28716687360To29220003840Bounds50
import ConfirmedCensus28716687360To29220003840Bounds51
import ConfirmedCensus28716687360To29220003840Bounds52
import ConfirmedCensus28716687360To29220003840Bounds53
import ConfirmedCensus28716687360To29220003840Bounds54
import ConfirmedCensus28716687360To29220003840Bounds55
import ConfirmedCensus28716687360To29220003840Bounds56
import ConfirmedCensus28716687360To29220003840Bounds57
import ConfirmedCensus28716687360To29220003840Bounds58
import ConfirmedCensus28716687360To29220003840Bounds59
import ConfirmedCensus28716687360To29220003840Bounds6
import ConfirmedCensus28716687360To29220003840Bounds60
import ConfirmedCensus28716687360To29220003840Bounds61
import ConfirmedCensus28716687360To29220003840Bounds62
import ConfirmedCensus28716687360To29220003840Bounds63
import ConfirmedCensus28716687360To29220003840Bounds64
import ConfirmedCensus28716687360To29220003840Bounds65
import ConfirmedCensus28716687360To29220003840Bounds66
import ConfirmedCensus28716687360To29220003840Bounds67
import ConfirmedCensus28716687360To29220003840Bounds68
import ConfirmedCensus28716687360To29220003840Bounds69
import ConfirmedCensus28716687360To29220003840Bounds7
import ConfirmedCensus28716687360To29220003840Bounds70
import ConfirmedCensus28716687360To29220003840Bounds71
import ConfirmedCensus28716687360To29220003840Bounds8
import ConfirmedCensus28716687360To29220003840Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28716687360To29220003840
theorem b0_128 : Nat.count Nat.Prime 28716687360+602617 ≤ Nat.count Nat.Prime 28731187200 :=
  join_positive_delta (a:=28716687360) (b:=28723691520) (c:=28731187200) (u:=291350) (v:=311267) (w:=602617) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 28716687360+873213 ≤ Nat.count Nat.Prime 28737699840 :=
  join_positive_delta (a:=28716687360) (b:=28731187200) (c:=28737699840) (u:=602617) (v:=270596) (w:=873213) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 28737699840+586811 ≤ Nat.count Nat.Prime 28751831040 :=
  join_positive_delta (a:=28737699840) (b:=28744635533) (c:=28751831040) (u:=288001) (v:=298810) (w:=586811) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 28716687360+1460024 ≤ Nat.count Nat.Prime 28751831040 :=
  join_positive_delta (a:=28716687360) (b:=28737699840) (c:=28751831040) (u:=873213) (v:=586811) (w:=1460024) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 28751831040+591951 ≤ Nat.count Nat.Prime 28766085120 :=
  join_positive_delta (a:=28751831040) (b:=28758712320) (c:=28766085120) (u:=285772) (v:=306179) (w:=591951) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 28766085120+581701 ≤ Nat.count Nat.Prime 28780093440 :=
  join_positive_delta (a:=28766085120) (b:=28772966400) (c:=28780093440) (u:=285333) (v:=296368) (w:=581701) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 28751831040+1173652 ≤ Nat.count Nat.Prime 28780093440 :=
  join_positive_delta (a:=28751831040) (b:=28766085120) (c:=28780093440) (u:=591951) (v:=581701) (w:=1173652) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 28716687360+2633676 ≤ Nat.count Nat.Prime 28780093440 :=
  join_positive_delta (a:=28716687360) (b:=28751831040) (c:=28780093440) (u:=1460024) (v:=1173652) (w:=2633676) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 28780093440+602558 ≤ Nat.count Nat.Prime 28794593280 :=
  join_positive_delta (a:=28780093440) (b:=28787466240) (c:=28794593280) (u:=306146) (v:=296412) (w:=602558) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 28780093440+893358 ≤ Nat.count Nat.Prime 28801597440 :=
  join_positive_delta (a:=28780093440) (b:=28794593280) (c:=28801597440) (u:=602558) (v:=290800) (w:=893358) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 28801597440+557690 ≤ Nat.count Nat.Prime 28815039146 :=
  join_positive_delta (a:=28801597440) (b:=28808110080) (c:=28815039146) (u:=270371) (v:=287319) (w:=557690) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 28780093440+1451048 ≤ Nat.count Nat.Prime 28815039146 :=
  join_positive_delta (a:=28780093440) (b:=28801597440) (c:=28815039146) (u:=893358) (v:=557690) (w:=1451048) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 28815039146+594496 ≤ Nat.count Nat.Prime 28829368320 :=
  join_positive_delta (a:=28815039146) (b:=28822364160) (c:=28829368320) (u:=303700) (v:=290796) (w:=594496) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 28829368320+602022 ≤ Nat.count Nat.Prime 28843868160 :=
  join_positive_delta (a:=28829368320) (b:=28836741120) (c:=28843868160) (u:=305941) (v:=296081) (w:=602022) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 28815039146+1196518 ≤ Nat.count Nat.Prime 28843868160 :=
  join_positive_delta (a:=28815039146) (b:=28829368320) (c:=28843868160) (u:=594496) (v:=602022) (w:=1196518) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 28780093440+2647566 ≤ Nat.count Nat.Prime 28843868160 :=
  join_positive_delta (a:=28780093440) (b:=28815039146) (c:=28843868160) (u:=1451048) (v:=1196518) (w:=2647566) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 28716687360+5281242 ≤ Nat.count Nat.Prime 28843868160 :=
  join_positive_delta (a:=28716687360) (b:=28780093440) (c:=28843868160) (u:=2633676) (v:=2647566) (w:=5281242) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 28843868160+571276 ≤ Nat.count Nat.Prime 28857630720 :=
  join_positive_delta (a:=28843868160) (b:=28850872320) (c:=28857630720) (u:=290908) (v:=280368) (w:=571276) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 28843868160+874854 ≤ Nat.count Nat.Prime 28864943815 :=
  join_positive_delta (a:=28843868160) (b:=28857630720) (c:=28864943815) (u:=571276) (v:=303578) (w:=874854) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 28864943815+558611 ≤ Nat.count Nat.Prime 28878397440 :=
  join_positive_delta (a:=28864943815) (b:=28871393280) (c:=28878397440) (u:=267986) (v:=290625) (w:=558611) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 28843868160+1433465 ≤ Nat.count Nat.Prime 28878397440 :=
  join_positive_delta (a:=28843868160) (b:=28864943815) (c:=28878397440) (u:=874854) (v:=558611) (w:=1433465) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 28878397440+582186 ≤ Nat.count Nat.Prime 28892405760 :=
  join_positive_delta (a:=28878397440) (b:=28885401600) (c:=28892405760) (u:=291142) (v:=291044) (w:=582186) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 28892405760+596913 ≤ Nat.count Nat.Prime 28906782720 :=
  join_positive_delta (a:=28892405760) (b:=28899409920) (c:=28906782720) (u:=290651) (v:=306262) (w:=596913) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 28878397440+1179099 ≤ Nat.count Nat.Prime 28906782720 :=
  join_positive_delta (a:=28878397440) (b:=28892405760) (c:=28906782720) (u:=582186) (v:=596913) (w:=1179099) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 28843868160+2612564 ≤ Nat.count Nat.Prime 28906782720 :=
  join_positive_delta (a:=28843868160) (b:=28878397440) (c:=28906782720) (u:=1433465) (v:=1179099) (w:=2612564) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 28906782720+581558 ≤ Nat.count Nat.Prime 28920791040 :=
  join_positive_delta (a:=28906782720) (b:=28913786880) (c:=28920791040) (u:=290890) (v:=290668) (w:=581558) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 28906782720+862201 ≤ Nat.count Nat.Prime 28927549440 :=
  join_positive_delta (a:=28906782720) (b:=28920791040) (c:=28927549440) (u:=581558) (v:=280643) (w:=862201) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 28927549440+571492 ≤ Nat.count Nat.Prime 28941312000 :=
  join_positive_delta (a:=28927549440) (b:=28934553600) (c:=28941312000) (u:=290681) (v:=280811) (w:=571492) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 28906782720+1433693 ≤ Nat.count Nat.Prime 28941312000 :=
  join_positive_delta (a:=28906782720) (b:=28927549440) (c:=28941312000) (u:=862201) (v:=571492) (w:=1433693) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 28941312000+596191 ≤ Nat.count Nat.Prime 28955688960 :=
  join_positive_delta (a:=28941312000) (b:=28948193280) (c:=28955688960) (u:=285315) (v:=310876) (w:=596191) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 28955688960+602100 ≤ Nat.count Nat.Prime 28970188800 :=
  join_positive_delta (a:=28955688960) (b:=28963061760) (c:=28970188800) (u:=306275) (v:=295825) (w:=602100) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 28941312000+1198291 ≤ Nat.count Nat.Prime 28970188800 :=
  join_positive_delta (a:=28941312000) (b:=28955688960) (c:=28970188800) (u:=596191) (v:=602100) (w:=1198291) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 28906782720+2631984 ≤ Nat.count Nat.Prime 28970188800 :=
  join_positive_delta (a:=28906782720) (b:=28941312000) (c:=28970188800) (u:=1433693) (v:=1198291) (w:=2631984) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 28843868160+5244548 ≤ Nat.count Nat.Prime 28970188800 :=
  join_positive_delta (a:=28843868160) (b:=28906782720) (c:=28970188800) (u:=2612564) (v:=2631984) (w:=5244548) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 28716687360+10525790 ≤ Nat.count Nat.Prime 28970188800 :=
  join_positive_delta (a:=28716687360) (b:=28843868160) (c:=28970188800) (u:=5281242) (v:=5244548) (w:=10525790) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 28970188800+596508 ≤ Nat.count Nat.Prime 28984565760 :=
  join_positive_delta (a:=28970188800) (b:=28977438720) (c:=28984565760) (u:=300836) (v:=295672) (w:=596508) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 28970188800+882797 ≤ Nat.count Nat.Prime 28991447040 :=
  join_positive_delta (a:=28970188800) (b:=28984565760) (c:=28991447040) (u:=596508) (v:=286289) (w:=882797) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 28991447040+576865 ≤ Nat.count Nat.Prime 29005332480 :=
  join_positive_delta (a:=28991447040) (b:=28998328320) (c:=29005332480) (u:=286123) (v:=290742) (w:=576865) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 28970188800+1459662 ≤ Nat.count Nat.Prime 29005332480 :=
  join_positive_delta (a:=28970188800) (b:=28991447040) (c:=29005332480) (u:=882797) (v:=576865) (w:=1459662) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 29005332480+580950 ≤ Nat.count Nat.Prime 29019340800 :=
  join_positive_delta (a:=29005332480) (b:=29012336640) (c:=29019340800) (u:=290613) (v:=290337) (w:=580950) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 29019340800+611729 ≤ Nat.count Nat.Prime 29034065670 :=
  join_positive_delta (a:=29019340800) (b:=29026836480) (c:=29034065670) (u:=311792) (v:=299937) (w:=611729) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 29005332480+1192679 ≤ Nat.count Nat.Prime 29034065670 :=
  join_positive_delta (a:=29005332480) (b:=29019340800) (c:=29034065670) (u:=580950) (v:=611729) (w:=1192679) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 28970188800+2652341 ≤ Nat.count Nat.Prime 29034065670 :=
  join_positive_delta (a:=28970188800) (b:=29005332480) (c:=29034065670) (u:=1459662) (v:=1192679) (w:=2652341) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 29034065670+581980 ≤ Nat.count Nat.Prime 29048094720 :=
  join_positive_delta (a:=29034065670) (b:=29041213440) (c:=29048094720) (u:=296390) (v:=285590) (w:=581980) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 29034065670+857316 ≤ Nat.count Nat.Prime 29054730240 :=
  join_positive_delta (a:=29034065670) (b:=29048094720) (c:=29054730240) (u:=581980) (v:=275336) (w:=857316) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 29054730240+586161 ≤ Nat.count Nat.Prime 29068861440 :=
  join_positive_delta (a:=29054730240) (b:=29061611520) (c:=29068861440) (u:=285712) (v:=300449) (w:=586161) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 29034065670+1443477 ≤ Nat.count Nat.Prime 29068861440 :=
  join_positive_delta (a:=29034065670) (b:=29054730240) (c:=29068861440) (u:=857316) (v:=586161) (w:=1443477) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 29068861440+601583 ≤ Nat.count Nat.Prime 29083361280 :=
  join_positive_delta (a:=29068861440) (b:=29075988480) (c:=29083361280) (u:=295867) (v:=305716) (w:=601583) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 29083361280+587207 ≤ Nat.count Nat.Prime 29097492480 :=
  join_positive_delta (a:=29083361280) (b:=29089996800) (c:=29097492480) (u:=275948) (v:=311259) (w:=587207) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 29068861440+1188790 ≤ Nat.count Nat.Prime 29097492480 :=
  join_positive_delta (a:=29068861440) (b:=29083361280) (c:=29097492480) (u:=601583) (v:=587207) (w:=1188790) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 29034065670+2632267 ≤ Nat.count Nat.Prime 29097492480 :=
  join_positive_delta (a:=29034065670) (b:=29068861440) (c:=29097492480) (u:=1443477) (v:=1188790) (w:=2632267) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 28970188800+5284608 ≤ Nat.count Nat.Prime 29097492480 :=
  join_positive_delta (a:=28970188800) (b:=29034065670) (c:=29097492480) (u:=2652341) (v:=2632267) (w:=5284608) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 29097492480+560684 ≤ Nat.count Nat.Prime 29111009280 :=
  join_positive_delta (a:=29097492480) (b:=29104373760) (c:=29111009280) (u:=285363) (v:=275321) (w:=560684) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 29097492480+872214 ≤ Nat.count Nat.Prime 29118504960 :=
  join_positive_delta (a:=29097492480) (b:=29111009280) (c:=29118504960) (u:=560684) (v:=311530) (w:=872214) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 29118504960+571109 ≤ Nat.count Nat.Prime 29132267520 :=
  join_positive_delta (a:=29118504960) (b:=29125509120) (c:=29132267520) (u:=290576) (v:=280533) (w:=571109) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 29097492480+1443323 ≤ Nat.count Nat.Prime 29132267520 :=
  join_positive_delta (a:=29097492480) (b:=29118504960) (c:=29132267520) (u:=872214) (v:=571109) (w:=1443323) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 29132267520+586021 ≤ Nat.count Nat.Prime 29146398720 :=
  join_positive_delta (a:=29132267520) (b:=29139271680) (c:=29146398720) (u:=290393) (v:=295628) (w:=586021) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 29146398720+596605 ≤ Nat.count Nat.Prime 29160775680 :=
  join_positive_delta (a:=29146398720) (b:=29153402880) (c:=29160775680) (u:=290503) (v:=306102) (w:=596605) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 29132267520+1182626 ≤ Nat.count Nat.Prime 29160775680 :=
  join_positive_delta (a:=29132267520) (b:=29146398720) (c:=29160775680) (u:=586021) (v:=596605) (w:=1182626) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 29097492480+2625949 ≤ Nat.count Nat.Prime 29160775680 :=
  join_positive_delta (a:=29097492480) (b:=29132267520) (c:=29160775680) (u:=1443323) (v:=1182626) (w:=2625949) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 29160775680+586627 ≤ Nat.count Nat.Prime 29174906880 :=
  join_positive_delta (a:=29160775680) (b:=29167902720) (c:=29174906880) (u:=295719) (v:=290908) (w:=586627) b4032_4096 b4096_4160 (by decide)
theorem b4032_4224 : Nat.count Nat.Prime 29160775680+887547 ≤ Nat.count Nat.Prime 29182156800 :=
  join_positive_delta (a:=29160775680) (b:=29174906880) (c:=29182156800) (u:=586627) (v:=300920) (w:=887547) b4032_4160 b4160_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 29182156800+591105 ≤ Nat.count Nat.Prime 29196410880 :=
  join_positive_delta (a:=29182156800) (b:=29189160960) (c:=29196410880) (u:=290115) (v:=300990) (w:=591105) b4224_4288 b4288_4352 (by decide)
theorem b4032_4352 : Nat.count Nat.Prime 29160775680+1478652 ≤ Nat.count Nat.Prime 29196410880 :=
  join_positive_delta (a:=29160775680) (b:=29182156800) (c:=29196410880) (u:=887547) (v:=591105) (w:=1478652) b4032_4224 b4224_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 29196410880+580720 ≤ Nat.count Nat.Prime 29210419200 :=
  join_positive_delta (a:=29196410880) (b:=29203537920) (c:=29210419200) (u:=295276) (v:=285444) (w:=580720) b4352_4416 b4416_4480 (by decide)
theorem b4480_4569 : Nat.count Nat.Prime 29210419200+397691 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29210419200) (b:=29217423360) (c:=29220003840) (u:=290399) (v:=107292) (w:=397691) b4480_4544 b4544_4569 (by decide)
theorem b4352_4569 : Nat.count Nat.Prime 29196410880+978411 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29196410880) (b:=29210419200) (c:=29220003840) (u:=580720) (v:=397691) (w:=978411) b4352_4480 b4480_4569 (by decide)
theorem b4032_4569 : Nat.count Nat.Prime 29160775680+2457063 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29160775680) (b:=29196410880) (c:=29220003840) (u:=1478652) (v:=978411) (w:=2457063) b4032_4352 b4352_4569 (by decide)
theorem b3456_4569 : Nat.count Nat.Prime 29097492480+5083012 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=29097492480) (b:=29160775680) (c:=29220003840) (u:=2625949) (v:=2457063) (w:=5083012) b3456_4032 b4032_4569 (by decide)
theorem b2304_4569 : Nat.count Nat.Prime 28970188800+10367620 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=28970188800) (b:=29097492480) (c:=29220003840) (u:=5284608) (v:=5083012) (w:=10367620) b2304_3456 b3456_4569 (by decide)
theorem b0_4569 : Nat.count Nat.Prime 28716687360+20893410 ≤ Nat.count Nat.Prime 29220003840 :=
  join_positive_delta (a:=28716687360) (b:=28970188800) (c:=29220003840) (u:=10525790) (v:=10367620) (w:=20893410) b0_2304 b2304_4569 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28716687360=1246764152 := h0
theorem c4569 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29220003840=1267657562 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28970188800=1257289942 :=
  positive_midpoint (a:=28716687360) (b:=28970188800) (c:=29220003840) (lo:=1246764152) (mid:=1257289942) (hi:=1267657562) (u:=10525790) (v:=10367620) b0_2304 b2304_4569 (c0 h0 h1) (c4569 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28843868160=1252045394 :=
  positive_midpoint (a:=28716687360) (b:=28843868160) (c:=28970188800) (lo:=1246764152) (mid:=1252045394) (hi:=1257289942) (u:=5281242) (v:=5244548) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28780093440=1249397828 :=
  positive_midpoint (a:=28716687360) (b:=28780093440) (c:=28843868160) (lo:=1246764152) (mid:=1249397828) (hi:=1252045394) (u:=2633676) (v:=2647566) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751831040=1248224176 :=
  positive_midpoint (a:=28716687360) (b:=28751831040) (c:=28780093440) (lo:=1246764152) (mid:=1248224176) (hi:=1249397828) (u:=1460024) (v:=1173652) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28737699840=1247637365 :=
  positive_midpoint (a:=28716687360) (b:=28737699840) (c:=28751831040) (lo:=1246764152) (mid:=1247637365) (hi:=1248224176) (u:=873213) (v:=586811) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28731187200=1247366769 :=
  positive_midpoint (a:=28716687360) (b:=28731187200) (c:=28737699840) (lo:=1246764152) (mid:=1247366769) (hi:=1247637365) (u:=602617) (v:=270596) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28723691520=1247055502 :=
  positive_midpoint (a:=28716687360) (b:=28723691520) (c:=28731187200) (lo:=1246764152) (mid:=1247055502) (hi:=1247366769) (u:=291350) (v:=311267) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28744635533=1247925366 :=
  positive_midpoint (a:=28737699840) (b:=28744635533) (c:=28751831040) (lo:=1247637365) (mid:=1247925366) (hi:=1248224176) (u:=288001) (v:=298810) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28766085120=1248816127 :=
  positive_midpoint (a:=28751831040) (b:=28766085120) (c:=28780093440) (lo:=1248224176) (mid:=1248816127) (hi:=1249397828) (u:=591951) (v:=581701) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28758712320=1248509948 :=
  positive_midpoint (a:=28751831040) (b:=28758712320) (c:=28766085120) (lo:=1248224176) (mid:=1248509948) (hi:=1248816127) (u:=285772) (v:=306179) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28772966400=1249101460 :=
  positive_midpoint (a:=28766085120) (b:=28772966400) (c:=28780093440) (lo:=1248816127) (mid:=1249101460) (hi:=1249397828) (u:=285333) (v:=296368) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28815039146=1250848876 :=
  positive_midpoint (a:=28780093440) (b:=28815039146) (c:=28843868160) (lo:=1249397828) (mid:=1250848876) (hi:=1252045394) (u:=1451048) (v:=1196518) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28801597440=1250291186 :=
  positive_midpoint (a:=28780093440) (b:=28801597440) (c:=28815039146) (lo:=1249397828) (mid:=1250291186) (hi:=1250848876) (u:=893358) (v:=557690) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28794593280=1250000386 :=
  positive_midpoint (a:=28780093440) (b:=28794593280) (c:=28801597440) (lo:=1249397828) (mid:=1250000386) (hi:=1250291186) (u:=602558) (v:=290800) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28787466240=1249703974 :=
  positive_midpoint (a:=28780093440) (b:=28787466240) (c:=28794593280) (lo:=1249397828) (mid:=1249703974) (hi:=1250000386) (u:=306146) (v:=296412) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28808110080=1250561557 :=
  positive_midpoint (a:=28801597440) (b:=28808110080) (c:=28815039146) (lo:=1250291186) (mid:=1250561557) (hi:=1250848876) (u:=270371) (v:=287319) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28829368320=1251443372 :=
  positive_midpoint (a:=28815039146) (b:=28829368320) (c:=28843868160) (lo:=1250848876) (mid:=1251443372) (hi:=1252045394) (u:=594496) (v:=602022) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28822364160=1251152576 :=
  positive_midpoint (a:=28815039146) (b:=28822364160) (c:=28829368320) (lo:=1250848876) (mid:=1251152576) (hi:=1251443372) (u:=303700) (v:=290796) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28836741120=1251749313 :=
  positive_midpoint (a:=28829368320) (b:=28836741120) (c:=28843868160) (lo:=1251443372) (mid:=1251749313) (hi:=1252045394) (u:=305941) (v:=296081) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28906782720=1254657958 :=
  positive_midpoint (a:=28843868160) (b:=28906782720) (c:=28970188800) (lo:=1252045394) (mid:=1254657958) (hi:=1257289942) (u:=2612564) (v:=2631984) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28878397440=1253478859 :=
  positive_midpoint (a:=28843868160) (b:=28878397440) (c:=28906782720) (lo:=1252045394) (mid:=1253478859) (hi:=1254657958) (u:=1433465) (v:=1179099) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28864943815=1252920248 :=
  positive_midpoint (a:=28843868160) (b:=28864943815) (c:=28878397440) (lo:=1252045394) (mid:=1252920248) (hi:=1253478859) (u:=874854) (v:=558611) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28857630720=1252616670 :=
  positive_midpoint (a:=28843868160) (b:=28857630720) (c:=28864943815) (lo:=1252045394) (mid:=1252616670) (hi:=1252920248) (u:=571276) (v:=303578) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28850872320=1252336302 :=
  positive_midpoint (a:=28843868160) (b:=28850872320) (c:=28857630720) (lo:=1252045394) (mid:=1252336302) (hi:=1252616670) (u:=290908) (v:=280368) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28871393280=1253188234 :=
  positive_midpoint (a:=28864943815) (b:=28871393280) (c:=28878397440) (lo:=1252920248) (mid:=1253188234) (hi:=1253478859) (u:=267986) (v:=290625) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28892405760=1254061045 :=
  positive_midpoint (a:=28878397440) (b:=28892405760) (c:=28906782720) (lo:=1253478859) (mid:=1254061045) (hi:=1254657958) (u:=582186) (v:=596913) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28885401600=1253770001 :=
  positive_midpoint (a:=28878397440) (b:=28885401600) (c:=28892405760) (lo:=1253478859) (mid:=1253770001) (hi:=1254061045) (u:=291142) (v:=291044) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28899409920=1254351696 :=
  positive_midpoint (a:=28892405760) (b:=28899409920) (c:=28906782720) (lo:=1254061045) (mid:=1254351696) (hi:=1254657958) (u:=290651) (v:=306262) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28941312000=1256091651 :=
  positive_midpoint (a:=28906782720) (b:=28941312000) (c:=28970188800) (lo:=1254657958) (mid:=1256091651) (hi:=1257289942) (u:=1433693) (v:=1198291) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28927549440=1255520159 :=
  positive_midpoint (a:=28906782720) (b:=28927549440) (c:=28941312000) (lo:=1254657958) (mid:=1255520159) (hi:=1256091651) (u:=862201) (v:=571492) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28920791040=1255239516 :=
  positive_midpoint (a:=28906782720) (b:=28920791040) (c:=28927549440) (lo:=1254657958) (mid:=1255239516) (hi:=1255520159) (u:=581558) (v:=280643) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28913786880=1254948848 :=
  positive_midpoint (a:=28906782720) (b:=28913786880) (c:=28920791040) (lo:=1254657958) (mid:=1254948848) (hi:=1255239516) (u:=290890) (v:=290668) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28934553600=1255810840 :=
  positive_midpoint (a:=28927549440) (b:=28934553600) (c:=28941312000) (lo:=1255520159) (mid:=1255810840) (hi:=1256091651) (u:=290681) (v:=280811) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28955688960=1256687842 :=
  positive_midpoint (a:=28941312000) (b:=28955688960) (c:=28970188800) (lo:=1256091651) (mid:=1256687842) (hi:=1257289942) (u:=596191) (v:=602100) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28948193280=1256376966 :=
  positive_midpoint (a:=28941312000) (b:=28948193280) (c:=28955688960) (lo:=1256091651) (mid:=1256376966) (hi:=1256687842) (u:=285315) (v:=310876) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28963061760=1256994117 :=
  positive_midpoint (a:=28955688960) (b:=28963061760) (c:=28970188800) (lo:=1256687842) (mid:=1256994117) (hi:=1257289942) (u:=306275) (v:=295825) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29097492480=1262574550 :=
  positive_midpoint (a:=28970188800) (b:=29097492480) (c:=29220003840) (lo:=1257289942) (mid:=1262574550) (hi:=1267657562) (u:=5284608) (v:=5083012) b2304_3456 b3456_4569 (c2304 h0 h1) (c4569 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29034065670=1259942283 :=
  positive_midpoint (a:=28970188800) (b:=29034065670) (c:=29097492480) (lo:=1257289942) (mid:=1259942283) (hi:=1262574550) (u:=2652341) (v:=2632267) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29005332480=1258749604 :=
  positive_midpoint (a:=28970188800) (b:=29005332480) (c:=29034065670) (lo:=1257289942) (mid:=1258749604) (hi:=1259942283) (u:=1459662) (v:=1192679) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28991447040=1258172739 :=
  positive_midpoint (a:=28970188800) (b:=28991447040) (c:=29005332480) (lo:=1257289942) (mid:=1258172739) (hi:=1258749604) (u:=882797) (v:=576865) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28984565760=1257886450 :=
  positive_midpoint (a:=28970188800) (b:=28984565760) (c:=28991447040) (lo:=1257289942) (mid:=1257886450) (hi:=1258172739) (u:=596508) (v:=286289) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28977438720=1257590778 :=
  positive_midpoint (a:=28970188800) (b:=28977438720) (c:=28984565760) (lo:=1257289942) (mid:=1257590778) (hi:=1257886450) (u:=300836) (v:=295672) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28998328320=1258458862 :=
  positive_midpoint (a:=28991447040) (b:=28998328320) (c:=29005332480) (lo:=1258172739) (mid:=1258458862) (hi:=1258749604) (u:=286123) (v:=290742) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29019340800=1259330554 :=
  positive_midpoint (a:=29005332480) (b:=29019340800) (c:=29034065670) (lo:=1258749604) (mid:=1259330554) (hi:=1259942283) (u:=580950) (v:=611729) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29012336640=1259040217 :=
  positive_midpoint (a:=29005332480) (b:=29012336640) (c:=29019340800) (lo:=1258749604) (mid:=1259040217) (hi:=1259330554) (u:=290613) (v:=290337) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29026836480=1259642346 :=
  positive_midpoint (a:=29019340800) (b:=29026836480) (c:=29034065670) (lo:=1259330554) (mid:=1259642346) (hi:=1259942283) (u:=311792) (v:=299937) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29068861440=1261385760 :=
  positive_midpoint (a:=29034065670) (b:=29068861440) (c:=29097492480) (lo:=1259942283) (mid:=1261385760) (hi:=1262574550) (u:=1443477) (v:=1188790) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29054730240=1260799599 :=
  positive_midpoint (a:=29034065670) (b:=29054730240) (c:=29068861440) (lo:=1259942283) (mid:=1260799599) (hi:=1261385760) (u:=857316) (v:=586161) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29048094720=1260524263 :=
  positive_midpoint (a:=29034065670) (b:=29048094720) (c:=29054730240) (lo:=1259942283) (mid:=1260524263) (hi:=1260799599) (u:=581980) (v:=275336) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29041213440=1260238673 :=
  positive_midpoint (a:=29034065670) (b:=29041213440) (c:=29048094720) (lo:=1259942283) (mid:=1260238673) (hi:=1260524263) (u:=296390) (v:=285590) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29061611520=1261085311 :=
  positive_midpoint (a:=29054730240) (b:=29061611520) (c:=29068861440) (lo:=1260799599) (mid:=1261085311) (hi:=1261385760) (u:=285712) (v:=300449) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29083361280=1261987343 :=
  positive_midpoint (a:=29068861440) (b:=29083361280) (c:=29097492480) (lo:=1261385760) (mid:=1261987343) (hi:=1262574550) (u:=601583) (v:=587207) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29075988480=1261681627 :=
  positive_midpoint (a:=29068861440) (b:=29075988480) (c:=29083361280) (lo:=1261385760) (mid:=1261681627) (hi:=1261987343) (u:=295867) (v:=305716) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29089996800=1262263291 :=
  positive_midpoint (a:=29083361280) (b:=29089996800) (c:=29097492480) (lo:=1261987343) (mid:=1262263291) (hi:=1262574550) (u:=275948) (v:=311259) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29160775680=1265200499 :=
  positive_midpoint (a:=29097492480) (b:=29160775680) (c:=29220003840) (lo:=1262574550) (mid:=1265200499) (hi:=1267657562) (u:=2625949) (v:=2457063) b3456_4032 b4032_4569 (c3456 h0 h1) (c4569 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29132267520=1264017873 :=
  positive_midpoint (a:=29097492480) (b:=29132267520) (c:=29160775680) (lo:=1262574550) (mid:=1264017873) (hi:=1265200499) (u:=1443323) (v:=1182626) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29118504960=1263446764 :=
  positive_midpoint (a:=29097492480) (b:=29118504960) (c:=29132267520) (lo:=1262574550) (mid:=1263446764) (hi:=1264017873) (u:=872214) (v:=571109) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29111009280=1263135234 :=
  positive_midpoint (a:=29097492480) (b:=29111009280) (c:=29118504960) (lo:=1262574550) (mid:=1263135234) (hi:=1263446764) (u:=560684) (v:=311530) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29104373760=1262859913 :=
  positive_midpoint (a:=29097492480) (b:=29104373760) (c:=29111009280) (lo:=1262574550) (mid:=1262859913) (hi:=1263135234) (u:=285363) (v:=275321) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29125509120=1263737340 :=
  positive_midpoint (a:=29118504960) (b:=29125509120) (c:=29132267520) (lo:=1263446764) (mid:=1263737340) (hi:=1264017873) (u:=290576) (v:=280533) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29146398720=1264603894 :=
  positive_midpoint (a:=29132267520) (b:=29146398720) (c:=29160775680) (lo:=1264017873) (mid:=1264603894) (hi:=1265200499) (u:=586021) (v:=596605) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29139271680=1264308266 :=
  positive_midpoint (a:=29132267520) (b:=29139271680) (c:=29146398720) (lo:=1264017873) (mid:=1264308266) (hi:=1264603894) (u:=290393) (v:=295628) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29153402880=1264894397 :=
  positive_midpoint (a:=29146398720) (b:=29153402880) (c:=29160775680) (lo:=1264603894) (mid:=1264894397) (hi:=1265200499) (u:=290503) (v:=306102) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29196410880=1266679151 :=
  positive_midpoint (a:=29160775680) (b:=29196410880) (c:=29220003840) (lo:=1265200499) (mid:=1266679151) (hi:=1267657562) (u:=1478652) (v:=978411) b4032_4352 b4352_4569 (c4032 h0 h1) (c4569 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29182156800=1266088046 :=
  positive_midpoint (a:=29160775680) (b:=29182156800) (c:=29196410880) (lo:=1265200499) (mid:=1266088046) (hi:=1266679151) (u:=887547) (v:=591105) b4032_4224 b4224_4352 (c4032 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29174906880=1265787126 :=
  positive_midpoint (a:=29160775680) (b:=29174906880) (c:=29182156800) (lo:=1265200499) (mid:=1265787126) (hi:=1266088046) (u:=586627) (v:=300920) b4032_4160 b4160_4224 (c4032 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29167902720=1265496218 :=
  positive_midpoint (a:=29160775680) (b:=29167902720) (c:=29174906880) (lo:=1265200499) (mid:=1265496218) (hi:=1265787126) (u:=295719) (v:=290908) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29189160960=1266378161 :=
  positive_midpoint (a:=29182156800) (b:=29189160960) (c:=29196410880) (lo:=1266088046) (mid:=1266378161) (hi:=1266679151) (u:=290115) (v:=300990) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29210419200=1267259871 :=
  positive_midpoint (a:=29196410880) (b:=29210419200) (c:=29220003840) (lo:=1266679151) (mid:=1267259871) (hi:=1267657562) (u:=580720) (v:=397691) b4352_4480 b4480_4569 (c4352 h0 h1) (c4569 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29203537920=1266974427 :=
  positive_midpoint (a:=29196410880) (b:=29203537920) (c:=29210419200) (lo:=1266679151) (mid:=1266974427) (hi:=1267259871) (u:=295276) (v:=285444) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 29217423360=1267550270 :=
  positive_midpoint (a:=29210419200) (b:=29217423360) (c:=29220003840) (lo:=1267259871) (mid:=1267550270) (hi:=1267657562) (u:=290399) (v:=107292) b4480_4544 b4544_4569 (c4480 h0 h1) (c4569 h0 h1) (by decide) (by decide)
end ConfirmedCensus28716687360To29220003840
