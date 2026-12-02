module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27710054400To28213370880Bounds0
import ConfirmedCensus27710054400To28213370880Bounds1
import ConfirmedCensus27710054400To28213370880Bounds10
import ConfirmedCensus27710054400To28213370880Bounds11
import ConfirmedCensus27710054400To28213370880Bounds12
import ConfirmedCensus27710054400To28213370880Bounds13
import ConfirmedCensus27710054400To28213370880Bounds14
import ConfirmedCensus27710054400To28213370880Bounds15
import ConfirmedCensus27710054400To28213370880Bounds16
import ConfirmedCensus27710054400To28213370880Bounds17
import ConfirmedCensus27710054400To28213370880Bounds18
import ConfirmedCensus27710054400To28213370880Bounds19
import ConfirmedCensus27710054400To28213370880Bounds2
import ConfirmedCensus27710054400To28213370880Bounds20
import ConfirmedCensus27710054400To28213370880Bounds21
import ConfirmedCensus27710054400To28213370880Bounds22
import ConfirmedCensus27710054400To28213370880Bounds23
import ConfirmedCensus27710054400To28213370880Bounds24
import ConfirmedCensus27710054400To28213370880Bounds25
import ConfirmedCensus27710054400To28213370880Bounds26
import ConfirmedCensus27710054400To28213370880Bounds27
import ConfirmedCensus27710054400To28213370880Bounds28
import ConfirmedCensus27710054400To28213370880Bounds29
import ConfirmedCensus27710054400To28213370880Bounds3
import ConfirmedCensus27710054400To28213370880Bounds30
import ConfirmedCensus27710054400To28213370880Bounds31
import ConfirmedCensus27710054400To28213370880Bounds32
import ConfirmedCensus27710054400To28213370880Bounds33
import ConfirmedCensus27710054400To28213370880Bounds34
import ConfirmedCensus27710054400To28213370880Bounds35
import ConfirmedCensus27710054400To28213370880Bounds36
import ConfirmedCensus27710054400To28213370880Bounds37
import ConfirmedCensus27710054400To28213370880Bounds38
import ConfirmedCensus27710054400To28213370880Bounds39
import ConfirmedCensus27710054400To28213370880Bounds4
import ConfirmedCensus27710054400To28213370880Bounds40
import ConfirmedCensus27710054400To28213370880Bounds41
import ConfirmedCensus27710054400To28213370880Bounds42
import ConfirmedCensus27710054400To28213370880Bounds43
import ConfirmedCensus27710054400To28213370880Bounds44
import ConfirmedCensus27710054400To28213370880Bounds45
import ConfirmedCensus27710054400To28213370880Bounds46
import ConfirmedCensus27710054400To28213370880Bounds47
import ConfirmedCensus27710054400To28213370880Bounds48
import ConfirmedCensus27710054400To28213370880Bounds49
import ConfirmedCensus27710054400To28213370880Bounds5
import ConfirmedCensus27710054400To28213370880Bounds50
import ConfirmedCensus27710054400To28213370880Bounds51
import ConfirmedCensus27710054400To28213370880Bounds52
import ConfirmedCensus27710054400To28213370880Bounds53
import ConfirmedCensus27710054400To28213370880Bounds54
import ConfirmedCensus27710054400To28213370880Bounds55
import ConfirmedCensus27710054400To28213370880Bounds56
import ConfirmedCensus27710054400To28213370880Bounds57
import ConfirmedCensus27710054400To28213370880Bounds58
import ConfirmedCensus27710054400To28213370880Bounds59
import ConfirmedCensus27710054400To28213370880Bounds6
import ConfirmedCensus27710054400To28213370880Bounds60
import ConfirmedCensus27710054400To28213370880Bounds61
import ConfirmedCensus27710054400To28213370880Bounds62
import ConfirmedCensus27710054400To28213370880Bounds63
import ConfirmedCensus27710054400To28213370880Bounds64
import ConfirmedCensus27710054400To28213370880Bounds65
import ConfirmedCensus27710054400To28213370880Bounds66
import ConfirmedCensus27710054400To28213370880Bounds67
import ConfirmedCensus27710054400To28213370880Bounds68
import ConfirmedCensus27710054400To28213370880Bounds69
import ConfirmedCensus27710054400To28213370880Bounds7
import ConfirmedCensus27710054400To28213370880Bounds70
import ConfirmedCensus27710054400To28213370880Bounds71
import ConfirmedCensus27710054400To28213370880Bounds8
import ConfirmedCensus27710054400To28213370880Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27710054400To28213370880
theorem b0_128 : Nat.count Nat.Prime 27710054400+587744 ≤ Nat.count Nat.Prime 27724185600 :=
  join_positive_delta (a:=27710054400) (b:=27716812800) (c:=27724185600) (u:=281121) (v:=306623) (w:=587744) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 27710054400+894718 ≤ Nat.count Nat.Prime 27731558400 :=
  join_positive_delta (a:=27710054400) (b:=27724185600) (c:=27731558400) (u:=587744) (v:=306974) (w:=894718) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 27731558400+597936 ≤ Nat.count Nat.Prime 27745935360 :=
  join_positive_delta (a:=27731558400) (b:=27738685440) (c:=27745935360) (u:=296650) (v:=301286) (w:=597936) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 27710054400+1492654 ≤ Nat.count Nat.Prime 27745935360 :=
  join_positive_delta (a:=27710054400) (b:=27731558400) (c:=27745935360) (u:=894718) (v:=597936) (w:=1492654) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 27745935360+588394 ≤ Nat.count Nat.Prime 27760066560 :=
  join_positive_delta (a:=27745935360) (b:=27753308160) (c:=27760066560) (u:=306972) (v:=281422) (w:=588394) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 27760066560+582215 ≤ Nat.count Nat.Prime 27774074880 :=
  join_positive_delta (a:=27760066560) (b:=27766824960) (c:=27774074880) (u:=280771) (v:=301444) (w:=582215) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 27745935360+1170609 ≤ Nat.count Nat.Prime 27774074880 :=
  join_positive_delta (a:=27745935360) (b:=27760066560) (c:=27774074880) (u:=588394) (v:=582215) (w:=1170609) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 27710054400+2663263 ≤ Nat.count Nat.Prime 27774074880 :=
  join_positive_delta (a:=27710054400) (b:=27745935360) (c:=27774074880) (u:=1492654) (v:=1170609) (w:=2663263) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 27774074880+607656 ≤ Nat.count Nat.Prime 27788697600 :=
  join_positive_delta (a:=27774074880) (b:=27781324800) (c:=27788697600) (u:=301317) (v:=306339) (w:=607656) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 27774074880+914038 ≤ Nat.count Nat.Prime 27796070400 :=
  join_positive_delta (a:=27774074880) (b:=27788697600) (c:=27796070400) (u:=607656) (v:=306382) (w:=914038) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 27796070400+582013 ≤ Nat.count Nat.Prime 27810078720 :=
  join_positive_delta (a:=27796070400) (b:=27803074560) (c:=27810078720) (u:=291354) (v:=290659) (w:=582013) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 27774074880+1496051 ≤ Nat.count Nat.Prime 27810078720 :=
  join_positive_delta (a:=27774074880) (b:=27796070400) (c:=27810078720) (u:=914038) (v:=582013) (w:=1496051) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 27810078720+577255 ≤ Nat.count Nat.Prime 27823964160 :=
  join_positive_delta (a:=27810078720) (b:=27817082880) (c:=27823964160) (u:=291302) (v:=285953) (w:=577255) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 27823964160+577086 ≤ Nat.count Nat.Prime 27837849600 :=
  join_positive_delta (a:=27823964160) (b:=27831043303) (c:=27837849600) (u:=294149) (v:=282937) (w:=577086) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 27810078720+1154341 ≤ Nat.count Nat.Prime 27837849600 :=
  join_positive_delta (a:=27810078720) (b:=27823964160) (c:=27837849600) (u:=577255) (v:=577086) (w:=1154341) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 27774074880+2650392 ≤ Nat.count Nat.Prime 27837849600 :=
  join_positive_delta (a:=27774074880) (b:=27810078720) (c:=27837849600) (u:=1496051) (v:=1154341) (w:=2650392) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 27710054400+5313655 ≤ Nat.count Nat.Prime 27837849600 :=
  join_positive_delta (a:=27710054400) (b:=27774074880) (c:=27837849600) (u:=2663263) (v:=2650392) (w:=5313655) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 27837849600+587003 ≤ Nat.count Nat.Prime 27851972338 :=
  join_positive_delta (a:=27837849600) (b:=27844730880) (c:=27851972338) (u:=285576) (v:=301427) (w:=587003) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 27837849600+867903 ≤ Nat.count Nat.Prime 27858739200 :=
  join_positive_delta (a:=27837849600) (b:=27851972338) (c:=27858739200) (u:=587003) (v:=280900) (w:=867903) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 27858739200+572097 ≤ Nat.count Nat.Prime 27872501760 :=
  join_positive_delta (a:=27858739200) (b:=27865497600) (c:=27872501760) (u:=281061) (v:=291036) (w:=572097) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 27837849600+1440000 ≤ Nat.count Nat.Prime 27872501760 :=
  join_positive_delta (a:=27837849600) (b:=27858739200) (c:=27872501760) (u:=867903) (v:=572097) (w:=1440000) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 27872501760+567418 ≤ Nat.count Nat.Prime 27886146442 :=
  join_positive_delta (a:=27872501760) (b:=27879149463) (c:=27886146442) (u:=276486) (v:=290932) (w:=567418) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 27886146442+576695 ≤ Nat.count Nat.Prime 27900026880 :=
  join_positive_delta (a:=27886146442) (b:=27893268480) (c:=27900026880) (u:=296437) (v:=280258) (w:=576695) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 27872501760+1144113 ≤ Nat.count Nat.Prime 27900026880 :=
  join_positive_delta (a:=27872501760) (b:=27886146442) (c:=27900026880) (u:=567418) (v:=576695) (w:=1144113) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 27837849600+2584113 ≤ Nat.count Nat.Prime 27900026880 :=
  join_positive_delta (a:=27837849600) (b:=27872501760) (c:=27900026880) (u:=1440000) (v:=1144113) (w:=2584113) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 27900026880+583045 ≤ Nat.count Nat.Prime 27914035200 :=
  join_positive_delta (a:=27900026880) (b:=27907399680) (c:=27914035200) (u:=306951) (v:=276094) (w:=583045) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 27900026880+869394 ≤ Nat.count Nat.Prime 27920916480 :=
  join_positive_delta (a:=27900026880) (b:=27914035200) (c:=27920916480) (u:=583045) (v:=286349) (w:=869394) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 27920916480+592886 ≤ Nat.count Nat.Prime 27935170560 :=
  join_positive_delta (a:=27920916480) (b:=27928043520) (c:=27935170560) (u:=296383) (v:=296503) (w:=592886) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 27900026880+1462280 ≤ Nat.count Nat.Prime 27935170560 :=
  join_positive_delta (a:=27900026880) (b:=27920916480) (c:=27935170560) (u:=869394) (v:=592886) (w:=1462280) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 27935170560+599212 ≤ Nat.count Nat.Prime 27949590120 :=
  join_positive_delta (a:=27935170560) (b:=27942666240) (c:=27949590120) (u:=311398) (v:=287814) (w:=599212) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 27949590120+559850 ≤ Nat.count Nat.Prime 27963064320 :=
  join_positive_delta (a:=27949590120) (b:=27956428800) (c:=27963064320) (u:=284123) (v:=275727) (w:=559850) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 27935170560+1159062 ≤ Nat.count Nat.Prime 27963064320 :=
  join_positive_delta (a:=27935170560) (b:=27949590120) (c:=27963064320) (u:=599212) (v:=559850) (w:=1159062) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 27900026880+2621342 ≤ Nat.count Nat.Prime 27963064320 :=
  join_positive_delta (a:=27900026880) (b:=27935170560) (c:=27963064320) (u:=1462280) (v:=1159062) (w:=2621342) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 27837849600+5205455 ≤ Nat.count Nat.Prime 27963064320 :=
  join_positive_delta (a:=27837849600) (b:=27900026880) (c:=27963064320) (u:=2584113) (v:=2621342) (w:=5205455) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 27710054400+10519110 ≤ Nat.count Nat.Prime 27963064320 :=
  join_positive_delta (a:=27710054400) (b:=27837849600) (c:=27963064320) (u:=5313655) (v:=5205455) (w:=10519110) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 27963064320+577579 ≤ Nat.count Nat.Prime 27976958178 :=
  join_positive_delta (a:=27963064320) (b:=27969699840) (c:=27976958178) (u:=276042) (v:=301537) (w:=577579) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 27963064320+868460 ≤ Nat.count Nat.Prime 27983953920 :=
  join_positive_delta (a:=27963064320) (b:=27976958178) (c:=27983953920) (u:=577579) (v:=290881) (w:=868460) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 27983953920+581705 ≤ Nat.count Nat.Prime 27997950551 :=
  join_positive_delta (a:=27983953920) (b:=27990958080) (c:=27997950551) (u:=290955) (v:=290750) (w:=581705) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 27963064320+1450165 ≤ Nat.count Nat.Prime 27997950551 :=
  join_positive_delta (a:=27963064320) (b:=27983953920) (c:=27997950551) (u:=868460) (v:=581705) (w:=1450165) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 27997950551+588704 ≤ Nat.count Nat.Prime 28012093440 :=
  join_positive_delta (a:=27997950551) (b:=28004966400) (c:=28012093440) (u:=292119) (v:=296585) (w:=588704) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 28012093440+582431 ≤ Nat.count Nat.Prime 28026101760 :=
  join_positive_delta (a:=28012093440) (b:=28018974720) (c:=28026101760) (u:=286215) (v:=296216) (w:=582431) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 27997950551+1171135 ≤ Nat.count Nat.Prime 28026101760 :=
  join_positive_delta (a:=27997950551) (b:=28012093440) (c:=28026101760) (u:=588704) (v:=582431) (w:=1171135) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 27963064320+2621300 ≤ Nat.count Nat.Prime 28026101760 :=
  join_positive_delta (a:=27963064320) (b:=27997950551) (c:=28026101760) (u:=1450165) (v:=1171135) (w:=2621300) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 28026101760+608135 ≤ Nat.count Nat.Prime 28040724480 :=
  join_positive_delta (a:=28026101760) (b:=28033351680) (c:=28040724480) (u:=301673) (v:=306462) (w:=608135) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 28026101760+899158 ≤ Nat.count Nat.Prime 28047728640 :=
  join_positive_delta (a:=28026101760) (b:=28040724480) (c:=28047728640) (u:=608135) (v:=291023) (w:=899158) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 28047728640+597819 ≤ Nat.count Nat.Prime 28062105600 :=
  join_positive_delta (a:=28047728640) (b:=28054732800) (c:=28062105600) (u:=291586) (v:=306233) (w:=597819) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 28026101760+1496977 ≤ Nat.count Nat.Prime 28062105600 :=
  join_positive_delta (a:=28026101760) (b:=28047728640) (c:=28062105600) (u:=899158) (v:=597819) (w:=1496977) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 28062105600+592278 ≤ Nat.count Nat.Prime 28076359680 :=
  join_positive_delta (a:=28062105600) (b:=28069151161) (c:=28076359680) (u:=292672) (v:=299606) (w:=592278) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 28076359680+591786 ≤ Nat.count Nat.Prime 28090613760 :=
  join_positive_delta (a:=28076359680) (b:=28083118080) (c:=28090613760) (u:=280509) (v:=311277) (w:=591786) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 28062105600+1184064 ≤ Nat.count Nat.Prime 28090613760 :=
  join_positive_delta (a:=28062105600) (b:=28076359680) (c:=28090613760) (u:=592278) (v:=591786) (w:=1184064) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 28026101760+2681041 ≤ Nat.count Nat.Prime 28090613760 :=
  join_positive_delta (a:=28026101760) (b:=28062105600) (c:=28090613760) (u:=1496977) (v:=1184064) (w:=2681041) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 27963064320+5302341 ≤ Nat.count Nat.Prime 28090613760 :=
  join_positive_delta (a:=27963064320) (b:=28026101760) (c:=28090613760) (u:=2621300) (v:=2681041) (w:=5302341) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 28090613760+582728 ≤ Nat.count Nat.Prime 28104622080 :=
  join_positive_delta (a:=28090613760) (b:=28097495040) (c:=28104622080) (u:=286327) (v:=296401) (w:=582728) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 28090613760+879335 ≤ Nat.count Nat.Prime 28111749120 :=
  join_positive_delta (a:=28090613760) (b:=28104622080) (c:=28111749120) (u:=582728) (v:=296607) (w:=879335) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 28111749120+577007 ≤ Nat.count Nat.Prime 28125634560 :=
  join_positive_delta (a:=28111749120) (b:=28118630400) (c:=28125634560) (u:=285946) (v:=291061) (w:=577007) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 28090613760+1456342 ≤ Nat.count Nat.Prime 28125634560 :=
  join_positive_delta (a:=28090613760) (b:=28111749120) (c:=28125634560) (u:=879335) (v:=577007) (w:=1456342) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 28125634560+577039 ≤ Nat.count Nat.Prime 28139520000 :=
  join_positive_delta (a:=28125634560) (b:=28132323196) (c:=28139520000) (u:=277785) (v:=299254) (w:=577039) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 28139520000+597721 ≤ Nat.count Nat.Prime 28153896960 :=
  join_positive_delta (a:=28139520000) (b:=28146401280) (c:=28153896960) (u:=286333) (v:=311388) (w:=597721) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 28125634560+1174760 ≤ Nat.count Nat.Prime 28153896960 :=
  join_positive_delta (a:=28125634560) (b:=28139520000) (c:=28153896960) (u:=577039) (v:=597721) (w:=1174760) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 28090613760+2631102 ≤ Nat.count Nat.Prime 28153896960 :=
  join_positive_delta (a:=28090613760) (b:=28125634560) (c:=28153896960) (u:=1456342) (v:=1174760) (w:=2631102) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 28153896960+571820 ≤ Nat.count Nat.Prime 28167659520 :=
  join_positive_delta (a:=28153896960) (b:=28161146880) (c:=28167659520) (u:=301098) (v:=270722) (w:=571820) b4032_4096 b4096_4160 (by decide)
theorem b4032_4224 : Nat.count Nat.Prime 28153896960+852782 ≤ Nat.count Nat.Prime 28174417920 :=
  join_positive_delta (a:=28153896960) (b:=28167659520) (c:=28174417920) (u:=571820) (v:=280962) (w:=852782) b4032_4160 b4160_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 28174417920+586608 ≤ Nat.count Nat.Prime 28188549120 :=
  join_positive_delta (a:=28174417920) (b:=28181544960) (c:=28188549120) (u:=295714) (v:=290894) (w:=586608) b4224_4288 b4288_4352 (by decide)
theorem b4032_4352 : Nat.count Nat.Prime 28153896960+1439390 ≤ Nat.count Nat.Prime 28188549120 :=
  join_positive_delta (a:=28153896960) (b:=28174417920) (c:=28188549120) (u:=852782) (v:=586608) (w:=1439390) b4032_4224 b4224_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 28188549120+576958 ≤ Nat.count Nat.Prime 28202434560 :=
  join_positive_delta (a:=28188549120) (b:=28195430400) (c:=28202434560) (u:=286042) (v:=290916) (w:=576958) b4352_4416 b4416_4480 (by decide)
theorem b4480_4579 : Nat.count Nat.Prime 28202434560+454606 ≤ Nat.count Nat.Prime 28213370880 :=
  join_positive_delta (a:=28202434560) (b:=28209807360) (c:=28213370880) (u:=306541) (v:=148065) (w:=454606) b4480_4544 b4544_4579 (by decide)
theorem b4352_4579 : Nat.count Nat.Prime 28188549120+1031564 ≤ Nat.count Nat.Prime 28213370880 :=
  join_positive_delta (a:=28188549120) (b:=28202434560) (c:=28213370880) (u:=576958) (v:=454606) (w:=1031564) b4352_4480 b4480_4579 (by decide)
theorem b4032_4579 : Nat.count Nat.Prime 28153896960+2470954 ≤ Nat.count Nat.Prime 28213370880 :=
  join_positive_delta (a:=28153896960) (b:=28188549120) (c:=28213370880) (u:=1439390) (v:=1031564) (w:=2470954) b4032_4352 b4352_4579 (by decide)
theorem b3456_4579 : Nat.count Nat.Prime 28090613760+5102056 ≤ Nat.count Nat.Prime 28213370880 :=
  join_positive_delta (a:=28090613760) (b:=28153896960) (c:=28213370880) (u:=2631102) (v:=2470954) (w:=5102056) b3456_4032 b4032_4579 (by decide)
theorem b2304_4579 : Nat.count Nat.Prime 27963064320+10404397 ≤ Nat.count Nat.Prime 28213370880 :=
  join_positive_delta (a:=27963064320) (b:=28090613760) (c:=28213370880) (u:=5302341) (v:=5102056) (w:=10404397) b2304_3456 b3456_4579 (by decide)
theorem b0_4579 : Nat.count Nat.Prime 27710054400+20923507 ≤ Nat.count Nat.Prime 28213370880 :=
  join_positive_delta (a:=27710054400) (b:=27963064320) (c:=28213370880) (u:=10519110) (v:=10404397) (w:=20923507) b0_2304 b2304_4579 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27710054400=1204933133 := h0
theorem c4579 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28213370880=1225856640 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27963064320=1215452243 :=
  positive_midpoint (a:=27710054400) (b:=27963064320) (c:=28213370880) (lo:=1204933133) (mid:=1215452243) (hi:=1225856640) (u:=10519110) (v:=10404397) b0_2304 b2304_4579 (c0 h0 h1) (c4579 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27837849600=1210246788 :=
  positive_midpoint (a:=27710054400) (b:=27837849600) (c:=27963064320) (lo:=1204933133) (mid:=1210246788) (hi:=1215452243) (u:=5313655) (v:=5205455) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27774074880=1207596396 :=
  positive_midpoint (a:=27710054400) (b:=27774074880) (c:=27837849600) (lo:=1204933133) (mid:=1207596396) (hi:=1210246788) (u:=2663263) (v:=2650392) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27745935360=1206425787 :=
  positive_midpoint (a:=27710054400) (b:=27745935360) (c:=27774074880) (lo:=1204933133) (mid:=1206425787) (hi:=1207596396) (u:=1492654) (v:=1170609) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731558400=1205827851 :=
  positive_midpoint (a:=27710054400) (b:=27731558400) (c:=27745935360) (lo:=1204933133) (mid:=1205827851) (hi:=1206425787) (u:=894718) (v:=597936) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27724185600=1205520877 :=
  positive_midpoint (a:=27710054400) (b:=27724185600) (c:=27731558400) (lo:=1204933133) (mid:=1205520877) (hi:=1205827851) (u:=587744) (v:=306974) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27716812800=1205214254 :=
  positive_midpoint (a:=27710054400) (b:=27716812800) (c:=27724185600) (lo:=1204933133) (mid:=1205214254) (hi:=1205520877) (u:=281121) (v:=306623) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27738685440=1206124501 :=
  positive_midpoint (a:=27731558400) (b:=27738685440) (c:=27745935360) (lo:=1205827851) (mid:=1206124501) (hi:=1206425787) (u:=296650) (v:=301286) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27760066560=1207014181 :=
  positive_midpoint (a:=27745935360) (b:=27760066560) (c:=27774074880) (lo:=1206425787) (mid:=1207014181) (hi:=1207596396) (u:=588394) (v:=582215) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27753308160=1206732759 :=
  positive_midpoint (a:=27745935360) (b:=27753308160) (c:=27760066560) (lo:=1206425787) (mid:=1206732759) (hi:=1207014181) (u:=306972) (v:=281422) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27766824960=1207294952 :=
  positive_midpoint (a:=27760066560) (b:=27766824960) (c:=27774074880) (lo:=1207014181) (mid:=1207294952) (hi:=1207596396) (u:=280771) (v:=301444) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27810078720=1209092447 :=
  positive_midpoint (a:=27774074880) (b:=27810078720) (c:=27837849600) (lo:=1207596396) (mid:=1209092447) (hi:=1210246788) (u:=1496051) (v:=1154341) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27796070400=1208510434 :=
  positive_midpoint (a:=27774074880) (b:=27796070400) (c:=27810078720) (lo:=1207596396) (mid:=1208510434) (hi:=1209092447) (u:=914038) (v:=582013) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27788697600=1208204052 :=
  positive_midpoint (a:=27774074880) (b:=27788697600) (c:=27796070400) (lo:=1207596396) (mid:=1208204052) (hi:=1208510434) (u:=607656) (v:=306382) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27781324800=1207897713 :=
  positive_midpoint (a:=27774074880) (b:=27781324800) (c:=27788697600) (lo:=1207596396) (mid:=1207897713) (hi:=1208204052) (u:=301317) (v:=306339) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27803074560=1208801788 :=
  positive_midpoint (a:=27796070400) (b:=27803074560) (c:=27810078720) (lo:=1208510434) (mid:=1208801788) (hi:=1209092447) (u:=291354) (v:=290659) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27823964160=1209669702 :=
  positive_midpoint (a:=27810078720) (b:=27823964160) (c:=27837849600) (lo:=1209092447) (mid:=1209669702) (hi:=1210246788) (u:=577255) (v:=577086) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27817082880=1209383749 :=
  positive_midpoint (a:=27810078720) (b:=27817082880) (c:=27823964160) (lo:=1209092447) (mid:=1209383749) (hi:=1209669702) (u:=291302) (v:=285953) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27831043303=1209963851 :=
  positive_midpoint (a:=27823964160) (b:=27831043303) (c:=27837849600) (lo:=1209669702) (mid:=1209963851) (hi:=1210246788) (u:=294149) (v:=282937) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27900026880=1212830901 :=
  positive_midpoint (a:=27837849600) (b:=27900026880) (c:=27963064320) (lo:=1210246788) (mid:=1212830901) (hi:=1215452243) (u:=2584113) (v:=2621342) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27872501760=1211686788 :=
  positive_midpoint (a:=27837849600) (b:=27872501760) (c:=27900026880) (lo:=1210246788) (mid:=1211686788) (hi:=1212830901) (u:=1440000) (v:=1144113) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27858739200=1211114691 :=
  positive_midpoint (a:=27837849600) (b:=27858739200) (c:=27872501760) (lo:=1210246788) (mid:=1211114691) (hi:=1211686788) (u:=867903) (v:=572097) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27851972338=1210833791 :=
  positive_midpoint (a:=27837849600) (b:=27851972338) (c:=27858739200) (lo:=1210246788) (mid:=1210833791) (hi:=1211114691) (u:=587003) (v:=280900) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27844730880=1210532364 :=
  positive_midpoint (a:=27837849600) (b:=27844730880) (c:=27851972338) (lo:=1210246788) (mid:=1210532364) (hi:=1210833791) (u:=285576) (v:=301427) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27865497600=1211395752 :=
  positive_midpoint (a:=27858739200) (b:=27865497600) (c:=27872501760) (lo:=1211114691) (mid:=1211395752) (hi:=1211686788) (u:=281061) (v:=291036) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27886146442=1212254206 :=
  positive_midpoint (a:=27872501760) (b:=27886146442) (c:=27900026880) (lo:=1211686788) (mid:=1212254206) (hi:=1212830901) (u:=567418) (v:=576695) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27879149463=1211963274 :=
  positive_midpoint (a:=27872501760) (b:=27879149463) (c:=27886146442) (lo:=1211686788) (mid:=1211963274) (hi:=1212254206) (u:=276486) (v:=290932) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27893268480=1212550643 :=
  positive_midpoint (a:=27886146442) (b:=27893268480) (c:=27900026880) (lo:=1212254206) (mid:=1212550643) (hi:=1212830901) (u:=296437) (v:=280258) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27935170560=1214293181 :=
  positive_midpoint (a:=27900026880) (b:=27935170560) (c:=27963064320) (lo:=1212830901) (mid:=1214293181) (hi:=1215452243) (u:=1462280) (v:=1159062) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27920916480=1213700295 :=
  positive_midpoint (a:=27900026880) (b:=27920916480) (c:=27935170560) (lo:=1212830901) (mid:=1213700295) (hi:=1214293181) (u:=869394) (v:=592886) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27914035200=1213413946 :=
  positive_midpoint (a:=27900026880) (b:=27914035200) (c:=27920916480) (lo:=1212830901) (mid:=1213413946) (hi:=1213700295) (u:=583045) (v:=286349) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27907399680=1213137852 :=
  positive_midpoint (a:=27900026880) (b:=27907399680) (c:=27914035200) (lo:=1212830901) (mid:=1213137852) (hi:=1213413946) (u:=306951) (v:=276094) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27928043520=1213996678 :=
  positive_midpoint (a:=27920916480) (b:=27928043520) (c:=27935170560) (lo:=1213700295) (mid:=1213996678) (hi:=1214293181) (u:=296383) (v:=296503) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27949590120=1214892393 :=
  positive_midpoint (a:=27935170560) (b:=27949590120) (c:=27963064320) (lo:=1214293181) (mid:=1214892393) (hi:=1215452243) (u:=599212) (v:=559850) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27942666240=1214604579 :=
  positive_midpoint (a:=27935170560) (b:=27942666240) (c:=27949590120) (lo:=1214293181) (mid:=1214604579) (hi:=1214892393) (u:=311398) (v:=287814) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27956428800=1215176516 :=
  positive_midpoint (a:=27949590120) (b:=27956428800) (c:=27963064320) (lo:=1214892393) (mid:=1215176516) (hi:=1215452243) (u:=284123) (v:=275727) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28090613760=1220754584 :=
  positive_midpoint (a:=27963064320) (b:=28090613760) (c:=28213370880) (lo:=1215452243) (mid:=1220754584) (hi:=1225856640) (u:=5302341) (v:=5102056) b2304_3456 b3456_4579 (c2304 h0 h1) (c4579 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28026101760=1218073543 :=
  positive_midpoint (a:=27963064320) (b:=28026101760) (c:=28090613760) (lo:=1215452243) (mid:=1218073543) (hi:=1220754584) (u:=2621300) (v:=2681041) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27997950551=1216902408 :=
  positive_midpoint (a:=27963064320) (b:=27997950551) (c:=28026101760) (lo:=1215452243) (mid:=1216902408) (hi:=1218073543) (u:=1450165) (v:=1171135) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27983953920=1216320703 :=
  positive_midpoint (a:=27963064320) (b:=27983953920) (c:=27997950551) (lo:=1215452243) (mid:=1216320703) (hi:=1216902408) (u:=868460) (v:=581705) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27976958178=1216029822 :=
  positive_midpoint (a:=27963064320) (b:=27976958178) (c:=27983953920) (lo:=1215452243) (mid:=1216029822) (hi:=1216320703) (u:=577579) (v:=290881) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27969699840=1215728285 :=
  positive_midpoint (a:=27963064320) (b:=27969699840) (c:=27976958178) (lo:=1215452243) (mid:=1215728285) (hi:=1216029822) (u:=276042) (v:=301537) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27990958080=1216611658 :=
  positive_midpoint (a:=27983953920) (b:=27990958080) (c:=27997950551) (lo:=1216320703) (mid:=1216611658) (hi:=1216902408) (u:=290955) (v:=290750) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28012093440=1217491112 :=
  positive_midpoint (a:=27997950551) (b:=28012093440) (c:=28026101760) (lo:=1216902408) (mid:=1217491112) (hi:=1218073543) (u:=588704) (v:=582431) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28004966400=1217194527 :=
  positive_midpoint (a:=27997950551) (b:=28004966400) (c:=28012093440) (lo:=1216902408) (mid:=1217194527) (hi:=1217491112) (u:=292119) (v:=296585) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28018974720=1217777327 :=
  positive_midpoint (a:=28012093440) (b:=28018974720) (c:=28026101760) (lo:=1217491112) (mid:=1217777327) (hi:=1218073543) (u:=286215) (v:=296216) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28062105600=1219570520 :=
  positive_midpoint (a:=28026101760) (b:=28062105600) (c:=28090613760) (lo:=1218073543) (mid:=1219570520) (hi:=1220754584) (u:=1496977) (v:=1184064) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28047728640=1218972701 :=
  positive_midpoint (a:=28026101760) (b:=28047728640) (c:=28062105600) (lo:=1218073543) (mid:=1218972701) (hi:=1219570520) (u:=899158) (v:=597819) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28040724480=1218681678 :=
  positive_midpoint (a:=28026101760) (b:=28040724480) (c:=28047728640) (lo:=1218073543) (mid:=1218681678) (hi:=1218972701) (u:=608135) (v:=291023) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28033351680=1218375216 :=
  positive_midpoint (a:=28026101760) (b:=28033351680) (c:=28040724480) (lo:=1218073543) (mid:=1218375216) (hi:=1218681678) (u:=301673) (v:=306462) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28054732800=1219264287 :=
  positive_midpoint (a:=28047728640) (b:=28054732800) (c:=28062105600) (lo:=1218972701) (mid:=1219264287) (hi:=1219570520) (u:=291586) (v:=306233) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28076359680=1220162798 :=
  positive_midpoint (a:=28062105600) (b:=28076359680) (c:=28090613760) (lo:=1219570520) (mid:=1220162798) (hi:=1220754584) (u:=592278) (v:=591786) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28069151161=1219863192 :=
  positive_midpoint (a:=28062105600) (b:=28069151161) (c:=28076359680) (lo:=1219570520) (mid:=1219863192) (hi:=1220162798) (u:=292672) (v:=299606) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28083118080=1220443307 :=
  positive_midpoint (a:=28076359680) (b:=28083118080) (c:=28090613760) (lo:=1220162798) (mid:=1220443307) (hi:=1220754584) (u:=280509) (v:=311277) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28153896960=1223385686 :=
  positive_midpoint (a:=28090613760) (b:=28153896960) (c:=28213370880) (lo:=1220754584) (mid:=1223385686) (hi:=1225856640) (u:=2631102) (v:=2470954) b3456_4032 b4032_4579 (c3456 h0 h1) (c4579 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28125634560=1222210926 :=
  positive_midpoint (a:=28090613760) (b:=28125634560) (c:=28153896960) (lo:=1220754584) (mid:=1222210926) (hi:=1223385686) (u:=1456342) (v:=1174760) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28111749120=1221633919 :=
  positive_midpoint (a:=28090613760) (b:=28111749120) (c:=28125634560) (lo:=1220754584) (mid:=1221633919) (hi:=1222210926) (u:=879335) (v:=577007) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28104622080=1221337312 :=
  positive_midpoint (a:=28090613760) (b:=28104622080) (c:=28111749120) (lo:=1220754584) (mid:=1221337312) (hi:=1221633919) (u:=582728) (v:=296607) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28097495040=1221040911 :=
  positive_midpoint (a:=28090613760) (b:=28097495040) (c:=28104622080) (lo:=1220754584) (mid:=1221040911) (hi:=1221337312) (u:=286327) (v:=296401) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28118630400=1221919865 :=
  positive_midpoint (a:=28111749120) (b:=28118630400) (c:=28125634560) (lo:=1221633919) (mid:=1221919865) (hi:=1222210926) (u:=285946) (v:=291061) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28139520000=1222787965 :=
  positive_midpoint (a:=28125634560) (b:=28139520000) (c:=28153896960) (lo:=1222210926) (mid:=1222787965) (hi:=1223385686) (u:=577039) (v:=597721) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28132323196=1222488711 :=
  positive_midpoint (a:=28125634560) (b:=28132323196) (c:=28139520000) (lo:=1222210926) (mid:=1222488711) (hi:=1222787965) (u:=277785) (v:=299254) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28146401280=1223074298 :=
  positive_midpoint (a:=28139520000) (b:=28146401280) (c:=28153896960) (lo:=1222787965) (mid:=1223074298) (hi:=1223385686) (u:=286333) (v:=311388) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28188549120=1224825076 :=
  positive_midpoint (a:=28153896960) (b:=28188549120) (c:=28213370880) (lo:=1223385686) (mid:=1224825076) (hi:=1225856640) (u:=1439390) (v:=1031564) b4032_4352 b4352_4579 (c4032 h0 h1) (c4579 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28174417920=1224238468 :=
  positive_midpoint (a:=28153896960) (b:=28174417920) (c:=28188549120) (lo:=1223385686) (mid:=1224238468) (hi:=1224825076) (u:=852782) (v:=586608) b4032_4224 b4224_4352 (c4032 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28167659520=1223957506 :=
  positive_midpoint (a:=28153896960) (b:=28167659520) (c:=28174417920) (lo:=1223385686) (mid:=1223957506) (hi:=1224238468) (u:=571820) (v:=280962) b4032_4160 b4160_4224 (c4032 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28161146880=1223686784 :=
  positive_midpoint (a:=28153896960) (b:=28161146880) (c:=28167659520) (lo:=1223385686) (mid:=1223686784) (hi:=1223957506) (u:=301098) (v:=270722) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28181544960=1224534182 :=
  positive_midpoint (a:=28174417920) (b:=28181544960) (c:=28188549120) (lo:=1224238468) (mid:=1224534182) (hi:=1224825076) (u:=295714) (v:=290894) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28202434560=1225402034 :=
  positive_midpoint (a:=28188549120) (b:=28202434560) (c:=28213370880) (lo:=1224825076) (mid:=1225402034) (hi:=1225856640) (u:=576958) (v:=454606) b4352_4480 b4480_4579 (c4352 h0 h1) (c4579 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28195430400=1225111118 :=
  positive_midpoint (a:=28188549120) (b:=28195430400) (c:=28202434560) (lo:=1224825076) (mid:=1225111118) (hi:=1225402034) (u:=286042) (v:=290916) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 28209807360=1225708575 :=
  positive_midpoint (a:=28202434560) (b:=28209807360) (c:=28213370880) (lo:=1225402034) (mid:=1225708575) (hi:=1225856640) (u:=306541) (v:=148065) b4480_4544 b4544_4579 (c4480 h0 h1) (c4579 h0 h1) (by decide) (by decide)
end ConfirmedCensus27710054400To28213370880
