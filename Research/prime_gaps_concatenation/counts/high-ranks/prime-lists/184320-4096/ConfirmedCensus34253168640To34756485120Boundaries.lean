module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34253168640To34756485120Bounds0
import ConfirmedCensus34253168640To34756485120Bounds1
import ConfirmedCensus34253168640To34756485120Bounds10
import ConfirmedCensus34253168640To34756485120Bounds11
import ConfirmedCensus34253168640To34756485120Bounds12
import ConfirmedCensus34253168640To34756485120Bounds13
import ConfirmedCensus34253168640To34756485120Bounds14
import ConfirmedCensus34253168640To34756485120Bounds15
import ConfirmedCensus34253168640To34756485120Bounds16
import ConfirmedCensus34253168640To34756485120Bounds17
import ConfirmedCensus34253168640To34756485120Bounds18
import ConfirmedCensus34253168640To34756485120Bounds19
import ConfirmedCensus34253168640To34756485120Bounds2
import ConfirmedCensus34253168640To34756485120Bounds20
import ConfirmedCensus34253168640To34756485120Bounds21
import ConfirmedCensus34253168640To34756485120Bounds22
import ConfirmedCensus34253168640To34756485120Bounds23
import ConfirmedCensus34253168640To34756485120Bounds24
import ConfirmedCensus34253168640To34756485120Bounds25
import ConfirmedCensus34253168640To34756485120Bounds26
import ConfirmedCensus34253168640To34756485120Bounds27
import ConfirmedCensus34253168640To34756485120Bounds28
import ConfirmedCensus34253168640To34756485120Bounds29
import ConfirmedCensus34253168640To34756485120Bounds3
import ConfirmedCensus34253168640To34756485120Bounds30
import ConfirmedCensus34253168640To34756485120Bounds31
import ConfirmedCensus34253168640To34756485120Bounds32
import ConfirmedCensus34253168640To34756485120Bounds33
import ConfirmedCensus34253168640To34756485120Bounds34
import ConfirmedCensus34253168640To34756485120Bounds35
import ConfirmedCensus34253168640To34756485120Bounds36
import ConfirmedCensus34253168640To34756485120Bounds37
import ConfirmedCensus34253168640To34756485120Bounds38
import ConfirmedCensus34253168640To34756485120Bounds39
import ConfirmedCensus34253168640To34756485120Bounds4
import ConfirmedCensus34253168640To34756485120Bounds40
import ConfirmedCensus34253168640To34756485120Bounds41
import ConfirmedCensus34253168640To34756485120Bounds42
import ConfirmedCensus34253168640To34756485120Bounds43
import ConfirmedCensus34253168640To34756485120Bounds44
import ConfirmedCensus34253168640To34756485120Bounds45
import ConfirmedCensus34253168640To34756485120Bounds46
import ConfirmedCensus34253168640To34756485120Bounds47
import ConfirmedCensus34253168640To34756485120Bounds48
import ConfirmedCensus34253168640To34756485120Bounds49
import ConfirmedCensus34253168640To34756485120Bounds5
import ConfirmedCensus34253168640To34756485120Bounds50
import ConfirmedCensus34253168640To34756485120Bounds51
import ConfirmedCensus34253168640To34756485120Bounds52
import ConfirmedCensus34253168640To34756485120Bounds53
import ConfirmedCensus34253168640To34756485120Bounds54
import ConfirmedCensus34253168640To34756485120Bounds55
import ConfirmedCensus34253168640To34756485120Bounds56
import ConfirmedCensus34253168640To34756485120Bounds57
import ConfirmedCensus34253168640To34756485120Bounds58
import ConfirmedCensus34253168640To34756485120Bounds59
import ConfirmedCensus34253168640To34756485120Bounds6
import ConfirmedCensus34253168640To34756485120Bounds60
import ConfirmedCensus34253168640To34756485120Bounds61
import ConfirmedCensus34253168640To34756485120Bounds62
import ConfirmedCensus34253168640To34756485120Bounds63
import ConfirmedCensus34253168640To34756485120Bounds64
import ConfirmedCensus34253168640To34756485120Bounds65
import ConfirmedCensus34253168640To34756485120Bounds66
import ConfirmedCensus34253168640To34756485120Bounds67
import ConfirmedCensus34253168640To34756485120Bounds68
import ConfirmedCensus34253168640To34756485120Bounds69
import ConfirmedCensus34253168640To34756485120Bounds7
import ConfirmedCensus34253168640To34756485120Bounds8
import ConfirmedCensus34253168640To34756485120Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34253168640To34756485120
theorem b0_128 : Nat.count Nat.Prime 34253168640+597931 ≤ Nat.count Nat.Prime 34267668480 :=
  join_positive_delta (a:=34253168640) (b:=34260541440) (c:=34267668480) (u:=303965) (v:=293966) (w:=597931) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 34253168640+907001 ≤ Nat.count Nat.Prime 34275164160 :=
  join_positive_delta (a:=34253168640) (b:=34267668480) (c:=34275164160) (u:=597931) (v:=309070) (w:=907001) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 34275164160+592366 ≤ Nat.count Nat.Prime 34289541120 :=
  join_positive_delta (a:=34275164160) (b:=34282414080) (c:=34289541120) (u:=298806) (v:=293560) (w:=592366) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 34253168640+1499367 ≤ Nat.count Nat.Prime 34289541120 :=
  join_positive_delta (a:=34253168640) (b:=34275164160) (c:=34289541120) (u:=907001) (v:=592366) (w:=1499367) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 34289541120+608270 ≤ Nat.count Nat.Prime 34304286720 :=
  join_positive_delta (a:=34289541120) (b:=34297198948) (c:=34304286720) (u:=315912) (v:=292358) (w:=608270) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 34304286720+608115 ≤ Nat.count Nat.Prime 34319032320 :=
  join_positive_delta (a:=34304286720) (b:=34311659520) (c:=34319032320) (u:=304431) (v:=303684) (w:=608115) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 34289541120+1216385 ≤ Nat.count Nat.Prime 34319032320 :=
  join_positive_delta (a:=34289541120) (b:=34304286720) (c:=34319032320) (u:=608270) (v:=608115) (w:=1216385) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 34253168640+2715752 ≤ Nat.count Nat.Prime 34319032320 :=
  join_positive_delta (a:=34253168640) (b:=34289541120) (c:=34319032320) (u:=1499367) (v:=1216385) (w:=2715752) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 34319032320+587175 ≤ Nat.count Nat.Prime 34333286400 :=
  join_positive_delta (a:=34319032320) (b:=34325913600) (c:=34333286400) (u:=283438) (v:=303737) (w:=587175) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 34319032320+891083 ≤ Nat.count Nat.Prime 34340659200 :=
  join_positive_delta (a:=34319032320) (b:=34333286400) (c:=34340659200) (u:=587175) (v:=303908) (w:=891083) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 34340659200+592035 ≤ Nat.count Nat.Prime 34355036160 :=
  join_positive_delta (a:=34340659200) (b:=34347786240) (c:=34355036160) (u:=293170) (v:=298865) (w:=592035) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 34319032320+1483118 ≤ Nat.count Nat.Prime 34355036160 :=
  join_positive_delta (a:=34319032320) (b:=34340659200) (c:=34355036160) (u:=891083) (v:=592035) (w:=1483118) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 34355036160+587170 ≤ Nat.count Nat.Prime 34369290240 :=
  join_positive_delta (a:=34355036160) (b:=34362408960) (c:=34369290240) (u:=304086) (v:=283084) (w:=587170) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 34369290240+613762 ≤ Nat.count Nat.Prime 34384158720 :=
  join_positive_delta (a:=34369290240) (b:=34376908800) (c:=34384158720) (u:=314608) (v:=299154) (w:=613762) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 34355036160+1200932 ≤ Nat.count Nat.Prime 34384158720 :=
  join_positive_delta (a:=34355036160) (b:=34369290240) (c:=34384158720) (u:=587170) (v:=613762) (w:=1200932) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 34319032320+2684050 ≤ Nat.count Nat.Prime 34384158720 :=
  join_positive_delta (a:=34319032320) (b:=34355036160) (c:=34384158720) (u:=1483118) (v:=1200932) (w:=2684050) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 34253168640+5399802 ≤ Nat.count Nat.Prime 34384158720 :=
  join_positive_delta (a:=34253168640) (b:=34319032320) (c:=34384158720) (u:=2715752) (v:=2684050) (w:=5399802) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 34384158720+607830 ≤ Nat.count Nat.Prime 34398896484 :=
  join_positive_delta (a:=34384158720) (b:=34391531520) (c:=34398896484) (u:=304252) (v:=303578) (w:=607830) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 34384158720+891453 ≤ Nat.count Nat.Prime 34405785600 :=
  join_positive_delta (a:=34384158720) (b:=34398896484) (c:=34405785600) (u:=607830) (v:=283623) (w:=891453) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 34405785600+592850 ≤ Nat.count Nat.Prime 34420162560 :=
  join_positive_delta (a:=34405785600) (b:=34412789760) (c:=34420162560) (u:=288961) (v:=303889) (w:=592850) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 34384158720+1484303 ≤ Nat.count Nat.Prime 34420162560 :=
  join_positive_delta (a:=34384158720) (b:=34405785600) (c:=34420162560) (u:=891453) (v:=592850) (w:=1484303) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 34420162560+593031 ≤ Nat.count Nat.Prime 34434539520 :=
  join_positive_delta (a:=34420162560) (b:=34427289600) (c:=34434539520) (u:=294082) (v:=298949) (w:=593031) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 34434539520+603155 ≤ Nat.count Nat.Prime 34449162240 :=
  join_positive_delta (a:=34434539520) (b:=34441547528) (c:=34449162240) (u:=289000) (v:=314155) (w:=603155) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 34420162560+1196186 ≤ Nat.count Nat.Prime 34449162240 :=
  join_positive_delta (a:=34420162560) (b:=34434539520) (c:=34449162240) (u:=593031) (v:=603155) (w:=1196186) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 34384158720+2680489 ≤ Nat.count Nat.Prime 34449162240 :=
  join_positive_delta (a:=34384158720) (b:=34420162560) (c:=34449162240) (u:=1484303) (v:=1196186) (w:=2680489) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 34449162240+602237 ≤ Nat.count Nat.Prime 34463784960 :=
  join_positive_delta (a:=34449162240) (b:=34456657920) (c:=34463784960) (u:=308215) (v:=294022) (w:=602237) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 34463784960+597460 ≤ Nat.count Nat.Prime 34478284800 :=
  join_positive_delta (a:=34463784960) (b:=34471034880) (c:=34478284800) (u:=298713) (v:=298747) (w:=597460) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 34449162240+1199697 ≤ Nat.count Nat.Prime 34478284800 :=
  join_positive_delta (a:=34449162240) (b:=34463784960) (c:=34478284800) (u:=602237) (v:=597460) (w:=1199697) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 34478284800+587524 ≤ Nat.count Nat.Prime 34492538880 :=
  join_positive_delta (a:=34478284800) (b:=34485288960) (c:=34492538880) (u:=288829) (v:=298695) (w:=587524) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 34492538880+602654 ≤ Nat.count Nat.Prime 34507161600 :=
  join_positive_delta (a:=34492538880) (b:=34499911680) (c:=34507161600) (u:=303906) (v:=298748) (w:=602654) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 34478284800+1190178 ≤ Nat.count Nat.Prime 34507161600 :=
  join_positive_delta (a:=34478284800) (b:=34492538880) (c:=34507161600) (u:=587524) (v:=602654) (w:=1190178) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 34449162240+2389875 ≤ Nat.count Nat.Prime 34507161600 :=
  join_positive_delta (a:=34449162240) (b:=34478284800) (c:=34507161600) (u:=1199697) (v:=1190178) (w:=2389875) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 34384158720+5070364 ≤ Nat.count Nat.Prime 34507161600 :=
  join_positive_delta (a:=34384158720) (b:=34449162240) (c:=34507161600) (u:=2680489) (v:=2389875) (w:=5070364) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 34253168640+10470166 ≤ Nat.count Nat.Prime 34507161600 :=
  join_positive_delta (a:=34253168640) (b:=34384158720) (c:=34507161600) (u:=5399802) (v:=5070364) (w:=10470166) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 34507161600+602177 ≤ Nat.count Nat.Prime 34521784320 :=
  join_positive_delta (a:=34507161600) (b:=34514411520) (c:=34521784320) (u:=298744) (v:=303433) (w:=602177) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 34507161600+905919 ≤ Nat.count Nat.Prime 34529157120 :=
  join_positive_delta (a:=34507161600) (b:=34521784320) (c:=34529157120) (u:=602177) (v:=303742) (w:=905919) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 34529157120+603343 ≤ Nat.count Nat.Prime 34543779840 :=
  join_positive_delta (a:=34529157120) (b:=34536284160) (c:=34543779840) (u:=294279) (v:=309064) (w:=603343) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 34507161600+1509262 ≤ Nat.count Nat.Prime 34543779840 :=
  join_positive_delta (a:=34507161600) (b:=34529157120) (c:=34543779840) (u:=905919) (v:=603343) (w:=1509262) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 34543779840+597648 ≤ Nat.count Nat.Prime 34558279680 :=
  join_positive_delta (a:=34543779840) (b:=34551029760) (c:=34558279680) (u:=298810) (v:=298838) (w:=597648) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 34558279680+592842 ≤ Nat.count Nat.Prime 34572656640 :=
  join_positive_delta (a:=34558279680) (b:=34565529600) (c:=34572656640) (u:=298941) (v:=293901) (w:=592842) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 34543779840+1190490 ≤ Nat.count Nat.Prime 34572656640 :=
  join_positive_delta (a:=34543779840) (b:=34558279680) (c:=34572656640) (u:=597648) (v:=592842) (w:=1190490) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 34507161600+2699752 ≤ Nat.count Nat.Prime 34572656640 :=
  join_positive_delta (a:=34507161600) (b:=34543779840) (c:=34572656640) (u:=1509262) (v:=1190490) (w:=2699752) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 34572656640+585952 ≤ Nat.count Nat.Prime 34586877048 :=
  join_positive_delta (a:=34572656640) (b:=34579906560) (c:=34586877048) (u:=299119) (v:=286833) (w:=585952) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 34572656640+881618 ≤ Nat.count Nat.Prime 34594056050 :=
  join_positive_delta (a:=34572656640) (b:=34586877048) (c:=34594056050) (u:=585952) (v:=295666) (w:=881618) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 34594056050+581499 ≤ Nat.count Nat.Prime 34608168960 :=
  join_positive_delta (a:=34594056050) (b:=34601041920) (c:=34608168960) (u:=287823) (v:=293676) (w:=581499) b3008_3072 b3072_3136 (by decide)
theorem b2816_3136 : Nat.count Nat.Prime 34572656640+1463117 ≤ Nat.count Nat.Prime 34608168960 :=
  join_positive_delta (a:=34572656640) (b:=34594056050) (c:=34608168960) (u:=881618) (v:=581499) (w:=1463117) b2816_3008 b3008_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 34608168960+597272 ≤ Nat.count Nat.Prime 34622668800 :=
  join_positive_delta (a:=34608168960) (b:=34615418880) (c:=34622668800) (u:=298792) (v:=298480) (w:=597272) b3136_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 34622668800+607581 ≤ Nat.count Nat.Prime 34637414400 :=
  join_positive_delta (a:=34622668800) (b:=34629995810) (c:=34637414400) (u:=302002) (v:=305579) (w:=607581) b3264_3328 b3328_3392 (by decide)
theorem b3136_3392 : Nat.count Nat.Prime 34608168960+1204853 ≤ Nat.count Nat.Prime 34637414400 :=
  join_positive_delta (a:=34608168960) (b:=34622668800) (c:=34637414400) (u:=597272) (v:=607581) (w:=1204853) b3136_3264 b3264_3392 (by decide)
theorem b2816_3392 : Nat.count Nat.Prime 34572656640+2667970 ≤ Nat.count Nat.Prime 34637414400 :=
  join_positive_delta (a:=34572656640) (b:=34608168960) (c:=34637414400) (u:=1463117) (v:=1204853) (w:=2667970) b2816_3136 b3136_3392 (by decide)
theorem b2240_3392 : Nat.count Nat.Prime 34507161600+5367722 ≤ Nat.count Nat.Prime 34637414400 :=
  join_positive_delta (a:=34507161600) (b:=34572656640) (c:=34637414400) (u:=2699752) (v:=2667970) (w:=5367722) b2240_2816 b2816_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 34637414400+604395 ≤ Nat.count Nat.Prime 34652075833 :=
  join_positive_delta (a:=34637414400) (b:=34644392632) (c:=34652075833) (u:=287540) (v:=316855) (w:=604395) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 34637414400+891044 ≤ Nat.count Nat.Prime 34659041280 :=
  join_positive_delta (a:=34637414400) (b:=34652075833) (c:=34659041280) (u:=604395) (v:=286649) (w:=891044) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 34659041280+604726 ≤ Nat.count Nat.Prime 34673703117 :=
  join_positive_delta (a:=34659041280) (b:=34666414080) (c:=34673703117) (u:=303988) (v:=300738) (w:=604726) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 34637414400+1495770 ≤ Nat.count Nat.Prime 34673703117 :=
  join_positive_delta (a:=34637414400) (b:=34659041280) (c:=34673703117) (u:=891044) (v:=604726) (w:=1495770) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 34673703117+595819 ≤ Nat.count Nat.Prime 34688163840 :=
  join_positive_delta (a:=34673703117) (b:=34680913920) (c:=34688163840) (u:=297244) (v:=298575) (w:=595819) b3712_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 34688163840+597527 ≤ Nat.count Nat.Prime 34702663680 :=
  join_positive_delta (a:=34688163840) (b:=34695536640) (c:=34702663680) (u:=303630) (v:=293897) (w:=597527) b3840_3904 b3904_3968 (by decide)
theorem b3712_3968 : Nat.count Nat.Prime 34673703117+1193346 ≤ Nat.count Nat.Prime 34702663680 :=
  join_positive_delta (a:=34673703117) (b:=34688163840) (c:=34702663680) (u:=595819) (v:=597527) (w:=1193346) b3712_3840 b3840_3968 (by decide)
theorem b3392_3968 : Nat.count Nat.Prime 34637414400+2689116 ≤ Nat.count Nat.Prime 34702663680 :=
  join_positive_delta (a:=34637414400) (b:=34673703117) (c:=34702663680) (u:=1495770) (v:=1193346) (w:=2689116) b3392_3712 b3712_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 34702663680+612506 ≤ Nat.count Nat.Prime 34717532160 :=
  join_positive_delta (a:=34702663680) (b:=34710282240) (c:=34717532160) (u:=313840) (v:=298666) (w:=612506) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 34717532160+617732 ≤ Nat.count Nat.Prime 34732523520 :=
  join_positive_delta (a:=34717532160) (b:=34725027840) (c:=34732523520) (u:=308785) (v:=308947) (w:=617732) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 34702663680+1230238 ≤ Nat.count Nat.Prime 34732523520 :=
  join_positive_delta (a:=34702663680) (b:=34717532160) (c:=34732523520) (u:=612506) (v:=617732) (w:=1230238) b3968_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 34732523520+597378 ≤ Nat.count Nat.Prime 34747023360 :=
  join_positive_delta (a:=34732523520) (b:=34739773440) (c:=34747023360) (u:=298692) (v:=298686) (w:=597378) b4224_4288 b4288_4352 (by decide)
theorem b4352_4433 : Nat.count Nat.Prime 34747023360+389662 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34747023360) (b:=34754519040) (c:=34756485120) (u:=308542) (v:=81120) (w:=389662) b4352_4416 b4416_4433 (by decide)
theorem b4224_4433 : Nat.count Nat.Prime 34732523520+987040 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34732523520) (b:=34747023360) (c:=34756485120) (u:=597378) (v:=389662) (w:=987040) b4224_4352 b4352_4433 (by decide)
theorem b3968_4433 : Nat.count Nat.Prime 34702663680+2217278 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34702663680) (b:=34732523520) (c:=34756485120) (u:=1230238) (v:=987040) (w:=2217278) b3968_4224 b4224_4433 (by decide)
theorem b3392_4433 : Nat.count Nat.Prime 34637414400+4906394 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34637414400) (b:=34702663680) (c:=34756485120) (u:=2689116) (v:=2217278) (w:=4906394) b3392_3968 b3968_4433 (by decide)
theorem b2240_4433 : Nat.count Nat.Prime 34507161600+10274116 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34507161600) (b:=34637414400) (c:=34756485120) (u:=5367722) (v:=4906394) (w:=10274116) b2240_3392 b3392_4433 (by decide)
theorem b0_4433 : Nat.count Nat.Prime 34253168640+20744282 ≤ Nat.count Nat.Prime 34756485120 :=
  join_positive_delta (a:=34253168640) (b:=34507161600) (c:=34756485120) (u:=10470166) (v:=10274116) (w:=20744282) b0_2240 b2240_4433 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34253168640=1475813141 := h0
theorem c4433 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34756485120=1496557423 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34507161600=1486283307 :=
  positive_midpoint (a:=34253168640) (b:=34507161600) (c:=34756485120) (lo:=1475813141) (mid:=1486283307) (hi:=1496557423) (u:=10470166) (v:=10274116) b0_2240 b2240_4433 (c0 h0 h1) (c4433 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34384158720=1481212943 :=
  positive_midpoint (a:=34253168640) (b:=34384158720) (c:=34507161600) (lo:=1475813141) (mid:=1481212943) (hi:=1486283307) (u:=5399802) (v:=5070364) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34319032320=1478528893 :=
  positive_midpoint (a:=34253168640) (b:=34319032320) (c:=34384158720) (lo:=1475813141) (mid:=1478528893) (hi:=1481212943) (u:=2715752) (v:=2684050) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34289541120=1477312508 :=
  positive_midpoint (a:=34253168640) (b:=34289541120) (c:=34319032320) (lo:=1475813141) (mid:=1477312508) (hi:=1478528893) (u:=1499367) (v:=1216385) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34275164160=1476720142 :=
  positive_midpoint (a:=34253168640) (b:=34275164160) (c:=34289541120) (lo:=1475813141) (mid:=1476720142) (hi:=1477312508) (u:=907001) (v:=592366) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34267668480=1476411072 :=
  positive_midpoint (a:=34253168640) (b:=34267668480) (c:=34275164160) (lo:=1475813141) (mid:=1476411072) (hi:=1476720142) (u:=597931) (v:=309070) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34260541440=1476117106 :=
  positive_midpoint (a:=34253168640) (b:=34260541440) (c:=34267668480) (lo:=1475813141) (mid:=1476117106) (hi:=1476411072) (u:=303965) (v:=293966) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34282414080=1477018948 :=
  positive_midpoint (a:=34275164160) (b:=34282414080) (c:=34289541120) (lo:=1476720142) (mid:=1477018948) (hi:=1477312508) (u:=298806) (v:=293560) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34304286720=1477920778 :=
  positive_midpoint (a:=34289541120) (b:=34304286720) (c:=34319032320) (lo:=1477312508) (mid:=1477920778) (hi:=1478528893) (u:=608270) (v:=608115) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34297198948=1477628420 :=
  positive_midpoint (a:=34289541120) (b:=34297198948) (c:=34304286720) (lo:=1477312508) (mid:=1477628420) (hi:=1477920778) (u:=315912) (v:=292358) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34311659520=1478225209 :=
  positive_midpoint (a:=34304286720) (b:=34311659520) (c:=34319032320) (lo:=1477920778) (mid:=1478225209) (hi:=1478528893) (u:=304431) (v:=303684) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34355036160=1480012011 :=
  positive_midpoint (a:=34319032320) (b:=34355036160) (c:=34384158720) (lo:=1478528893) (mid:=1480012011) (hi:=1481212943) (u:=1483118) (v:=1200932) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34340659200=1479419976 :=
  positive_midpoint (a:=34319032320) (b:=34340659200) (c:=34355036160) (lo:=1478528893) (mid:=1479419976) (hi:=1480012011) (u:=891083) (v:=592035) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34333286400=1479116068 :=
  positive_midpoint (a:=34319032320) (b:=34333286400) (c:=34340659200) (lo:=1478528893) (mid:=1479116068) (hi:=1479419976) (u:=587175) (v:=303908) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34325913600=1478812331 :=
  positive_midpoint (a:=34319032320) (b:=34325913600) (c:=34333286400) (lo:=1478528893) (mid:=1478812331) (hi:=1479116068) (u:=283438) (v:=303737) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34347786240=1479713146 :=
  positive_midpoint (a:=34340659200) (b:=34347786240) (c:=34355036160) (lo:=1479419976) (mid:=1479713146) (hi:=1480012011) (u:=293170) (v:=298865) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34369290240=1480599181 :=
  positive_midpoint (a:=34355036160) (b:=34369290240) (c:=34384158720) (lo:=1480012011) (mid:=1480599181) (hi:=1481212943) (u:=587170) (v:=613762) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34362408960=1480316097 :=
  positive_midpoint (a:=34355036160) (b:=34362408960) (c:=34369290240) (lo:=1480012011) (mid:=1480316097) (hi:=1480599181) (u:=304086) (v:=283084) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34376908800=1480913789 :=
  positive_midpoint (a:=34369290240) (b:=34376908800) (c:=34384158720) (lo:=1480599181) (mid:=1480913789) (hi:=1481212943) (u:=314608) (v:=299154) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34449162240=1483893432 :=
  positive_midpoint (a:=34384158720) (b:=34449162240) (c:=34507161600) (lo:=1481212943) (mid:=1483893432) (hi:=1486283307) (u:=2680489) (v:=2389875) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34420162560=1482697246 :=
  positive_midpoint (a:=34384158720) (b:=34420162560) (c:=34449162240) (lo:=1481212943) (mid:=1482697246) (hi:=1483893432) (u:=1484303) (v:=1196186) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34405785600=1482104396 :=
  positive_midpoint (a:=34384158720) (b:=34405785600) (c:=34420162560) (lo:=1481212943) (mid:=1482104396) (hi:=1482697246) (u:=891453) (v:=592850) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34398896484=1481820773 :=
  positive_midpoint (a:=34384158720) (b:=34398896484) (c:=34405785600) (lo:=1481212943) (mid:=1481820773) (hi:=1482104396) (u:=607830) (v:=283623) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34391531520=1481517195 :=
  positive_midpoint (a:=34384158720) (b:=34391531520) (c:=34398896484) (lo:=1481212943) (mid:=1481517195) (hi:=1481820773) (u:=304252) (v:=303578) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34412789760=1482393357 :=
  positive_midpoint (a:=34405785600) (b:=34412789760) (c:=34420162560) (lo:=1482104396) (mid:=1482393357) (hi:=1482697246) (u:=288961) (v:=303889) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34434539520=1483290277 :=
  positive_midpoint (a:=34420162560) (b:=34434539520) (c:=34449162240) (lo:=1482697246) (mid:=1483290277) (hi:=1483893432) (u:=593031) (v:=603155) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34427289600=1482991328 :=
  positive_midpoint (a:=34420162560) (b:=34427289600) (c:=34434539520) (lo:=1482697246) (mid:=1482991328) (hi:=1483290277) (u:=294082) (v:=298949) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34441547528=1483579277 :=
  positive_midpoint (a:=34434539520) (b:=34441547528) (c:=34449162240) (lo:=1483290277) (mid:=1483579277) (hi:=1483893432) (u:=289000) (v:=314155) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34478284800=1485093129 :=
  positive_midpoint (a:=34449162240) (b:=34478284800) (c:=34507161600) (lo:=1483893432) (mid:=1485093129) (hi:=1486283307) (u:=1199697) (v:=1190178) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34463784960=1484495669 :=
  positive_midpoint (a:=34449162240) (b:=34463784960) (c:=34478284800) (lo:=1483893432) (mid:=1484495669) (hi:=1485093129) (u:=602237) (v:=597460) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34456657920=1484201647 :=
  positive_midpoint (a:=34449162240) (b:=34456657920) (c:=34463784960) (lo:=1483893432) (mid:=1484201647) (hi:=1484495669) (u:=308215) (v:=294022) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34471034880=1484794382 :=
  positive_midpoint (a:=34463784960) (b:=34471034880) (c:=34478284800) (lo:=1484495669) (mid:=1484794382) (hi:=1485093129) (u:=298713) (v:=298747) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34492538880=1485680653 :=
  positive_midpoint (a:=34478284800) (b:=34492538880) (c:=34507161600) (lo:=1485093129) (mid:=1485680653) (hi:=1486283307) (u:=587524) (v:=602654) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34485288960=1485381958 :=
  positive_midpoint (a:=34478284800) (b:=34485288960) (c:=34492538880) (lo:=1485093129) (mid:=1485381958) (hi:=1485680653) (u:=288829) (v:=298695) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34499911680=1485984559 :=
  positive_midpoint (a:=34492538880) (b:=34499911680) (c:=34507161600) (lo:=1485680653) (mid:=1485984559) (hi:=1486283307) (u:=303906) (v:=298748) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34637414400=1491651029 :=
  positive_midpoint (a:=34507161600) (b:=34637414400) (c:=34756485120) (lo:=1486283307) (mid:=1491651029) (hi:=1496557423) (u:=5367722) (v:=4906394) b2240_3392 b3392_4433 (c2240 h0 h1) (c4433 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34572656640=1488983059 :=
  positive_midpoint (a:=34507161600) (b:=34572656640) (c:=34637414400) (lo:=1486283307) (mid:=1488983059) (hi:=1491651029) (u:=2699752) (v:=2667970) b2240_2816 b2816_3392 (c2240 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34543779840=1487792569 :=
  positive_midpoint (a:=34507161600) (b:=34543779840) (c:=34572656640) (lo:=1486283307) (mid:=1487792569) (hi:=1488983059) (u:=1509262) (v:=1190490) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34529157120=1487189226 :=
  positive_midpoint (a:=34507161600) (b:=34529157120) (c:=34543779840) (lo:=1486283307) (mid:=1487189226) (hi:=1487792569) (u:=905919) (v:=603343) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34521784320=1486885484 :=
  positive_midpoint (a:=34507161600) (b:=34521784320) (c:=34529157120) (lo:=1486283307) (mid:=1486885484) (hi:=1487189226) (u:=602177) (v:=303742) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34514411520=1486582051 :=
  positive_midpoint (a:=34507161600) (b:=34514411520) (c:=34521784320) (lo:=1486283307) (mid:=1486582051) (hi:=1486885484) (u:=298744) (v:=303433) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34536284160=1487483505 :=
  positive_midpoint (a:=34529157120) (b:=34536284160) (c:=34543779840) (lo:=1487189226) (mid:=1487483505) (hi:=1487792569) (u:=294279) (v:=309064) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34558279680=1488390217 :=
  positive_midpoint (a:=34543779840) (b:=34558279680) (c:=34572656640) (lo:=1487792569) (mid:=1488390217) (hi:=1488983059) (u:=597648) (v:=592842) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34551029760=1488091379 :=
  positive_midpoint (a:=34543779840) (b:=34551029760) (c:=34558279680) (lo:=1487792569) (mid:=1488091379) (hi:=1488390217) (u:=298810) (v:=298838) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34565529600=1488689158 :=
  positive_midpoint (a:=34558279680) (b:=34565529600) (c:=34572656640) (lo:=1488390217) (mid:=1488689158) (hi:=1488983059) (u:=298941) (v:=293901) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34608168960=1490446176 :=
  positive_midpoint (a:=34572656640) (b:=34608168960) (c:=34637414400) (lo:=1488983059) (mid:=1490446176) (hi:=1491651029) (u:=1463117) (v:=1204853) b2816_3136 b3136_3392 (c2816 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34594056050=1489864677 :=
  positive_midpoint (a:=34572656640) (b:=34594056050) (c:=34608168960) (lo:=1488983059) (mid:=1489864677) (hi:=1490446176) (u:=881618) (v:=581499) b2816_3008 b3008_3136 (c2816 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34586877048=1489569011 :=
  positive_midpoint (a:=34572656640) (b:=34586877048) (c:=34594056050) (lo:=1488983059) (mid:=1489569011) (hi:=1489864677) (u:=585952) (v:=295666) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34579906560=1489282178 :=
  positive_midpoint (a:=34572656640) (b:=34579906560) (c:=34586877048) (lo:=1488983059) (mid:=1489282178) (hi:=1489569011) (u:=299119) (v:=286833) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34601041920=1490152500 :=
  positive_midpoint (a:=34594056050) (b:=34601041920) (c:=34608168960) (lo:=1489864677) (mid:=1490152500) (hi:=1490446176) (u:=287823) (v:=293676) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34622668800=1491043448 :=
  positive_midpoint (a:=34608168960) (b:=34622668800) (c:=34637414400) (lo:=1490446176) (mid:=1491043448) (hi:=1491651029) (u:=597272) (v:=607581) b3136_3264 b3264_3392 (c3136 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34615418880=1490744968 :=
  positive_midpoint (a:=34608168960) (b:=34615418880) (c:=34622668800) (lo:=1490446176) (mid:=1490744968) (hi:=1491043448) (u:=298792) (v:=298480) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34629995810=1491345450 :=
  positive_midpoint (a:=34622668800) (b:=34629995810) (c:=34637414400) (lo:=1491043448) (mid:=1491345450) (hi:=1491651029) (u:=302002) (v:=305579) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34702663680=1494340145 :=
  positive_midpoint (a:=34637414400) (b:=34702663680) (c:=34756485120) (lo:=1491651029) (mid:=1494340145) (hi:=1496557423) (u:=2689116) (v:=2217278) b3392_3968 b3968_4433 (c3392 h0 h1) (c4433 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34673703117=1493146799 :=
  positive_midpoint (a:=34637414400) (b:=34673703117) (c:=34702663680) (lo:=1491651029) (mid:=1493146799) (hi:=1494340145) (u:=1495770) (v:=1193346) b3392_3712 b3712_3968 (c3392 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34659041280=1492542073 :=
  positive_midpoint (a:=34637414400) (b:=34659041280) (c:=34673703117) (lo:=1491651029) (mid:=1492542073) (hi:=1493146799) (u:=891044) (v:=604726) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34652075833=1492255424 :=
  positive_midpoint (a:=34637414400) (b:=34652075833) (c:=34659041280) (lo:=1491651029) (mid:=1492255424) (hi:=1492542073) (u:=604395) (v:=286649) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34644392632=1491938569 :=
  positive_midpoint (a:=34637414400) (b:=34644392632) (c:=34652075833) (lo:=1491651029) (mid:=1491938569) (hi:=1492255424) (u:=287540) (v:=316855) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34666414080=1492846061 :=
  positive_midpoint (a:=34659041280) (b:=34666414080) (c:=34673703117) (lo:=1492542073) (mid:=1492846061) (hi:=1493146799) (u:=303988) (v:=300738) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34688163840=1493742618 :=
  positive_midpoint (a:=34673703117) (b:=34688163840) (c:=34702663680) (lo:=1493146799) (mid:=1493742618) (hi:=1494340145) (u:=595819) (v:=597527) b3712_3840 b3840_3968 (c3712 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34680913920=1493444043 :=
  positive_midpoint (a:=34673703117) (b:=34680913920) (c:=34688163840) (lo:=1493146799) (mid:=1493444043) (hi:=1493742618) (u:=297244) (v:=298575) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34695536640=1494046248 :=
  positive_midpoint (a:=34688163840) (b:=34695536640) (c:=34702663680) (lo:=1493742618) (mid:=1494046248) (hi:=1494340145) (u:=303630) (v:=293897) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34732523520=1495570383 :=
  positive_midpoint (a:=34702663680) (b:=34732523520) (c:=34756485120) (lo:=1494340145) (mid:=1495570383) (hi:=1496557423) (u:=1230238) (v:=987040) b3968_4224 b4224_4433 (c3968 h0 h1) (c4433 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34717532160=1494952651 :=
  positive_midpoint (a:=34702663680) (b:=34717532160) (c:=34732523520) (lo:=1494340145) (mid:=1494952651) (hi:=1495570383) (u:=612506) (v:=617732) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34710282240=1494653985 :=
  positive_midpoint (a:=34702663680) (b:=34710282240) (c:=34717532160) (lo:=1494340145) (mid:=1494653985) (hi:=1494952651) (u:=313840) (v:=298666) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34725027840=1495261436 :=
  positive_midpoint (a:=34717532160) (b:=34725027840) (c:=34732523520) (lo:=1494952651) (mid:=1495261436) (hi:=1495570383) (u:=308785) (v:=308947) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34747023360=1496167761 :=
  positive_midpoint (a:=34732523520) (b:=34747023360) (c:=34756485120) (lo:=1495570383) (mid:=1496167761) (hi:=1496557423) (u:=597378) (v:=389662) b4224_4352 b4352_4433 (c4224 h0 h1) (c4433 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34739773440=1495869075 :=
  positive_midpoint (a:=34732523520) (b:=34739773440) (c:=34747023360) (lo:=1495570383) (mid:=1495869075) (hi:=1496167761) (u:=298692) (v:=298686) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 34253168640=1475813141) (h1 : Nat.count Nat.Prime 34756485120=1496557423) : Nat.count Nat.Prime 34754519040=1496476303 :=
  positive_midpoint (a:=34747023360) (b:=34754519040) (c:=34756485120) (lo:=1496167761) (mid:=1496476303) (hi:=1496557423) (u:=308542) (v:=81120) b4352_4416 b4416_4433 (c4352 h0 h1) (c4433 h0 h1) (by decide) (by decide)
end ConfirmedCensus34253168640To34756485120
