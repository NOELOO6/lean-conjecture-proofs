module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Bounds0
import ConfirmedCensus26703421440To27206737920Bounds1
import ConfirmedCensus26703421440To27206737920Bounds10
import ConfirmedCensus26703421440To27206737920Bounds11
import ConfirmedCensus26703421440To27206737920Bounds12
import ConfirmedCensus26703421440To27206737920Bounds13
import ConfirmedCensus26703421440To27206737920Bounds14
import ConfirmedCensus26703421440To27206737920Bounds15
import ConfirmedCensus26703421440To27206737920Bounds16
import ConfirmedCensus26703421440To27206737920Bounds17
import ConfirmedCensus26703421440To27206737920Bounds18
import ConfirmedCensus26703421440To27206737920Bounds19
import ConfirmedCensus26703421440To27206737920Bounds2
import ConfirmedCensus26703421440To27206737920Bounds20
import ConfirmedCensus26703421440To27206737920Bounds21
import ConfirmedCensus26703421440To27206737920Bounds22
import ConfirmedCensus26703421440To27206737920Bounds23
import ConfirmedCensus26703421440To27206737920Bounds24
import ConfirmedCensus26703421440To27206737920Bounds25
import ConfirmedCensus26703421440To27206737920Bounds26
import ConfirmedCensus26703421440To27206737920Bounds27
import ConfirmedCensus26703421440To27206737920Bounds28
import ConfirmedCensus26703421440To27206737920Bounds29
import ConfirmedCensus26703421440To27206737920Bounds3
import ConfirmedCensus26703421440To27206737920Bounds30
import ConfirmedCensus26703421440To27206737920Bounds31
import ConfirmedCensus26703421440To27206737920Bounds32
import ConfirmedCensus26703421440To27206737920Bounds33
import ConfirmedCensus26703421440To27206737920Bounds34
import ConfirmedCensus26703421440To27206737920Bounds35
import ConfirmedCensus26703421440To27206737920Bounds36
import ConfirmedCensus26703421440To27206737920Bounds37
import ConfirmedCensus26703421440To27206737920Bounds38
import ConfirmedCensus26703421440To27206737920Bounds39
import ConfirmedCensus26703421440To27206737920Bounds4
import ConfirmedCensus26703421440To27206737920Bounds40
import ConfirmedCensus26703421440To27206737920Bounds41
import ConfirmedCensus26703421440To27206737920Bounds42
import ConfirmedCensus26703421440To27206737920Bounds43
import ConfirmedCensus26703421440To27206737920Bounds44
import ConfirmedCensus26703421440To27206737920Bounds45
import ConfirmedCensus26703421440To27206737920Bounds46
import ConfirmedCensus26703421440To27206737920Bounds47
import ConfirmedCensus26703421440To27206737920Bounds48
import ConfirmedCensus26703421440To27206737920Bounds49
import ConfirmedCensus26703421440To27206737920Bounds5
import ConfirmedCensus26703421440To27206737920Bounds50
import ConfirmedCensus26703421440To27206737920Bounds51
import ConfirmedCensus26703421440To27206737920Bounds52
import ConfirmedCensus26703421440To27206737920Bounds53
import ConfirmedCensus26703421440To27206737920Bounds54
import ConfirmedCensus26703421440To27206737920Bounds55
import ConfirmedCensus26703421440To27206737920Bounds56
import ConfirmedCensus26703421440To27206737920Bounds57
import ConfirmedCensus26703421440To27206737920Bounds58
import ConfirmedCensus26703421440To27206737920Bounds59
import ConfirmedCensus26703421440To27206737920Bounds6
import ConfirmedCensus26703421440To27206737920Bounds60
import ConfirmedCensus26703421440To27206737920Bounds61
import ConfirmedCensus26703421440To27206737920Bounds62
import ConfirmedCensus26703421440To27206737920Bounds63
import ConfirmedCensus26703421440To27206737920Bounds64
import ConfirmedCensus26703421440To27206737920Bounds65
import ConfirmedCensus26703421440To27206737920Bounds66
import ConfirmedCensus26703421440To27206737920Bounds67
import ConfirmedCensus26703421440To27206737920Bounds68
import ConfirmedCensus26703421440To27206737920Bounds69
import ConfirmedCensus26703421440To27206737920Bounds7
import ConfirmedCensus26703421440To27206737920Bounds70
import ConfirmedCensus26703421440To27206737920Bounds71
import ConfirmedCensus26703421440To27206737920Bounds72
import ConfirmedCensus26703421440To27206737920Bounds8
import ConfirmedCensus26703421440To27206737920Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem b0_128 : Nat.count Nat.Prime 26703421440+572860 ≤ Nat.count Nat.Prime 26717184000 :=
  join_positive_delta (a:=26703421440) (b:=26710425600) (c:=26717184000) (u:=291377) (v:=281483) (w:=572860) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 26703421440+876333 ≤ Nat.count Nat.Prime 26724462772 :=
  join_positive_delta (a:=26703421440) (b:=26717184000) (c:=26724462772) (u:=572860) (v:=303473) (w:=876333) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 26724462772+561861 ≤ Nat.count Nat.Prime 26737950720 :=
  join_positive_delta (a:=26724462772) (b:=26731315200) (c:=26737950720) (u:=284967) (v:=276894) (w:=561861) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 26703421440+1438194 ≤ Nat.count Nat.Prime 26737950720 :=
  join_positive_delta (a:=26703421440) (b:=26724462772) (c:=26737950720) (u:=876333) (v:=561861) (w:=1438194) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 26737950720+583430 ≤ Nat.count Nat.Prime 26751959040 :=
  join_positive_delta (a:=26737950720) (b:=26744709120) (c:=26751959040) (u:=281425) (v:=302005) (w:=583430) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 26737950720+880710 ≤ Nat.count Nat.Prime 26759086080 :=
  join_positive_delta (a:=26737950720) (b:=26751959040) (c:=26759086080) (u:=583430) (v:=297280) (w:=880710) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 26759086080+592432 ≤ Nat.count Nat.Prime 26773340160 :=
  join_positive_delta (a:=26759086080) (b:=26765967360) (c:=26773340160) (u:=286192) (v:=306240) (w:=592432) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 26737950720+1473142 ≤ Nat.count Nat.Prime 26773340160 :=
  join_positive_delta (a:=26737950720) (b:=26759086080) (c:=26773340160) (u:=880710) (v:=592432) (w:=1473142) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 26703421440+2911336 ≤ Nat.count Nat.Prime 26773340160 :=
  join_positive_delta (a:=26703421440) (b:=26737950720) (c:=26773340160) (u:=1438194) (v:=1473142) (w:=2911336) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 26773340160+573416 ≤ Nat.count Nat.Prime 26787102720 :=
  join_positive_delta (a:=26773340160) (b:=26780344320) (c:=26787102720) (u:=292346) (v:=281070) (w:=573416) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 26773340160+870717 ≤ Nat.count Nat.Prime 26794229760 :=
  join_positive_delta (a:=26773340160) (b:=26787102720) (c:=26794229760) (u:=573416) (v:=297301) (w:=870717) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 26794229760+572776 ≤ Nat.count Nat.Prime 26807992320 :=
  join_positive_delta (a:=26794229760) (b:=26800619520) (c:=26807992320) (u:=265894) (v:=306882) (w:=572776) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 26773340160+1443493 ≤ Nat.count Nat.Prime 26807992320 :=
  join_positive_delta (a:=26773340160) (b:=26794229760) (c:=26807992320) (u:=870717) (v:=572776) (w:=1443493) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 26807992320+569086 ≤ Nat.count Nat.Prime 26821660100 :=
  join_positive_delta (a:=26807992320) (b:=26814873600) (c:=26821660100) (u:=286621) (v:=282465) (w:=569086) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 26821660100+556106 ≤ Nat.count Nat.Prime 26835025920 :=
  join_positive_delta (a:=26821660100) (b:=26828390400) (c:=26835025920) (u:=280076) (v:=276030) (w:=556106) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 26807992320+1125192 ≤ Nat.count Nat.Prime 26835025920 :=
  join_positive_delta (a:=26807992320) (b:=26821660100) (c:=26835025920) (u:=569086) (v:=556106) (w:=1125192) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 26773340160+2568685 ≤ Nat.count Nat.Prime 26835025920 :=
  join_positive_delta (a:=26773340160) (b:=26807992320) (c:=26835025920) (u:=1443493) (v:=1125192) (w:=2568685) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 26703421440+5480021 ≤ Nat.count Nat.Prime 26835025920 :=
  join_positive_delta (a:=26703421440) (b:=26773340160) (c:=26835025920) (u:=2911336) (v:=2568685) (w:=5480021) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 26835025920+588648 ≤ Nat.count Nat.Prime 26849169421 :=
  join_positive_delta (a:=26835025920) (b:=26842275840) (c:=26849169421) (u:=301623) (v:=287025) (w:=588648) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 26835025920+874877 ≤ Nat.count Nat.Prime 26856038400 :=
  join_positive_delta (a:=26835025920) (b:=26849169421) (c:=26856038400) (u:=588648) (v:=286229) (w:=874877) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 26856038400+577676 ≤ Nat.count Nat.Prime 26869923840 :=
  join_positive_delta (a:=26856038400) (b:=26862728770) (c:=26869923840) (u:=278356) (v:=299320) (w:=577676) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 26835025920+1452553 ≤ Nat.count Nat.Prime 26869923840 :=
  join_positive_delta (a:=26835025920) (b:=26856038400) (c:=26869923840) (u:=874877) (v:=577676) (w:=1452553) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 26869923840+579229 ≤ Nat.count Nat.Prime 26883816212 :=
  join_positive_delta (a:=26869923840) (b:=26877050880) (c:=26883816212) (u:=297113) (v:=282116) (w:=579229) b1536_1600 b1600_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 26883816212+577996 ≤ Nat.count Nat.Prime 26897694720 :=
  join_positive_delta (a:=26883816212) (b:=26890813440) (c:=26897694720) (u:=291481) (v:=286515) (w:=577996) b1664_1728 b1728_1792 (by decide)
theorem b1536_1792 : Nat.count Nat.Prime 26869923840+1157225 ≤ Nat.count Nat.Prime 26897694720 :=
  join_positive_delta (a:=26869923840) (b:=26883816212) (c:=26897694720) (u:=579229) (v:=577996) (w:=1157225) b1536_1664 b1664_1792 (by decide)
theorem b1216_1792 : Nat.count Nat.Prime 26835025920+2609778 ≤ Nat.count Nat.Prime 26897694720 :=
  join_positive_delta (a:=26835025920) (b:=26869923840) (c:=26897694720) (u:=1452553) (v:=1157225) (w:=2609778) b1216_1536 b1536_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 26897694720+598561 ≤ Nat.count Nat.Prime 26912071680 :=
  join_positive_delta (a:=26897694720) (b:=26905067520) (c:=26912071680) (u:=306836) (v:=291725) (w:=598561) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 26897694720+895346 ≤ Nat.count Nat.Prime 26919198720 :=
  join_positive_delta (a:=26897694720) (b:=26912071680) (c:=26919198720) (u:=598561) (v:=296785) (w:=895346) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 26919198720+567782 ≤ Nat.count Nat.Prime 26932838400 :=
  join_positive_delta (a:=26919198720) (b:=26926202880) (c:=26932838400) (u:=291604) (v:=276178) (w:=567782) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 26897694720+1463128 ≤ Nat.count Nat.Prime 26932838400 :=
  join_positive_delta (a:=26897694720) (b:=26919198720) (c:=26932838400) (u:=895346) (v:=567782) (w:=1463128) b1792_1984 b1984_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 26932838400+573835 ≤ Nat.count Nat.Prime 26946600960 :=
  join_positive_delta (a:=26932838400) (b:=26939596800) (c:=26946600960) (u:=282094) (v:=291741) (w:=573835) b2112_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 26946600960+603907 ≤ Nat.count Nat.Prime 26961100800 :=
  join_positive_delta (a:=26946600960) (b:=26953482240) (c:=26961100800) (u:=286354) (v:=317553) (w:=603907) b2240_2304 b2304_2368 (by decide)
theorem b2112_2368 : Nat.count Nat.Prime 26932838400+1177742 ≤ Nat.count Nat.Prime 26961100800 :=
  join_positive_delta (a:=26932838400) (b:=26946600960) (c:=26961100800) (u:=573835) (v:=603907) (w:=1177742) b2112_2240 b2240_2368 (by decide)
theorem b1792_2368 : Nat.count Nat.Prime 26897694720+2640870 ≤ Nat.count Nat.Prime 26961100800 :=
  join_positive_delta (a:=26897694720) (b:=26932838400) (c:=26961100800) (u:=1463128) (v:=1177742) (w:=2640870) b1792_2112 b2112_2368 (by decide)
theorem b1216_2368 : Nat.count Nat.Prime 26835025920+5250648 ≤ Nat.count Nat.Prime 26961100800 :=
  join_positive_delta (a:=26835025920) (b:=26897694720) (c:=26961100800) (u:=2609778) (v:=2640870) (w:=5250648) b1216_1792 b1792_2368 (by decide)
theorem b0_2368 : Nat.count Nat.Prime 26703421440+10730669 ≤ Nat.count Nat.Prime 26961100800 :=
  join_positive_delta (a:=26703421440) (b:=26835025920) (c:=26961100800) (u:=5480021) (v:=5250648) (w:=10730669) b0_1216 b1216_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 26961100800+592911 ≤ Nat.count Nat.Prime 26975354880 :=
  join_positive_delta (a:=26961100800) (b:=26967982080) (c:=26975354880) (u:=286171) (v:=306740) (w:=592911) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 26961100800+879396 ≤ Nat.count Nat.Prime 26982236160 :=
  join_positive_delta (a:=26961100800) (b:=26975354880) (c:=26982236160) (u:=592911) (v:=286485) (w:=879396) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 26982236160+562771 ≤ Nat.count Nat.Prime 26995752960 :=
  join_positive_delta (a:=26982236160) (b:=26988994560) (c:=26995752960) (u:=281468) (v:=281303) (w:=562771) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 26961100800+1442167 ≤ Nat.count Nat.Prime 26995752960 :=
  join_positive_delta (a:=26961100800) (b:=26982236160) (c:=26995752960) (u:=879396) (v:=562771) (w:=1442167) b2368_2560 b2560_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 26995752960+603456 ≤ Nat.count Nat.Prime 27010252800 :=
  join_positive_delta (a:=26995752960) (b:=27002757120) (c:=27010252800) (u:=291677) (v:=311779) (w:=603456) b2688_2752 b2752_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 27010252800+573037 ≤ Nat.count Nat.Prime 27024015360 :=
  join_positive_delta (a:=27010252800) (b:=27017134080) (c:=27024015360) (u:=286584) (v:=286453) (w:=573037) b2816_2880 b2880_2944 (by decide)
theorem b2688_2944 : Nat.count Nat.Prime 26995752960+1176493 ≤ Nat.count Nat.Prime 27024015360 :=
  join_positive_delta (a:=26995752960) (b:=27010252800) (c:=27024015360) (u:=603456) (v:=573037) (w:=1176493) b2688_2816 b2816_2944 (by decide)
theorem b2368_2944 : Nat.count Nat.Prime 26961100800+2618660 ≤ Nat.count Nat.Prime 27024015360 :=
  join_positive_delta (a:=26961100800) (b:=26995752960) (c:=27024015360) (u:=1442167) (v:=1176493) (w:=2618660) b2368_2688 b2688_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 27024015360+578381 ≤ Nat.count Nat.Prime 27037900800 :=
  join_positive_delta (a:=27024015360) (b:=27030650880) (c:=27037900800) (u:=276559) (v:=301822) (w:=578381) b2944_3008 b3008_3072 (by decide)
theorem b2944_3136 : Nat.count Nat.Prime 27024015360+865178 ≤ Nat.count Nat.Prime 27044782080 :=
  join_positive_delta (a:=27024015360) (b:=27037900800) (c:=27044782080) (u:=578381) (v:=286797) (w:=865178) b2944_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 27044782080+598471 ≤ Nat.count Nat.Prime 27059159040 :=
  join_positive_delta (a:=27044782080) (b:=27051812337) (c:=27059159040) (u:=292450) (v:=306021) (w:=598471) b3136_3200 b3200_3264 (by decide)
theorem b2944_3264 : Nat.count Nat.Prime 27024015360+1463649 ≤ Nat.count Nat.Prime 27059159040 :=
  join_positive_delta (a:=27024015360) (b:=27044782080) (c:=27059159040) (u:=865178) (v:=598471) (w:=1463649) b2944_3136 b3136_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 27059159040+609150 ≤ Nat.count Nat.Prime 27073781760 :=
  join_positive_delta (a:=27059159040) (b:=27066286080) (c:=27073781760) (u:=296506) (v:=312644) (w:=609150) b3264_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 27073781760+578302 ≤ Nat.count Nat.Prime 27087667200 :=
  join_positive_delta (a:=27073781760) (b:=27080663040) (c:=27087667200) (u:=286228) (v:=292074) (w:=578302) b3392_3456 b3456_3520 (by decide)
theorem b3264_3520 : Nat.count Nat.Prime 27059159040+1187452 ≤ Nat.count Nat.Prime 27087667200 :=
  join_positive_delta (a:=27059159040) (b:=27073781760) (c:=27087667200) (u:=609150) (v:=578302) (w:=1187452) b3264_3392 b3392_3520 (by decide)
theorem b2944_3520 : Nat.count Nat.Prime 27024015360+2651101 ≤ Nat.count Nat.Prime 27087667200 :=
  join_positive_delta (a:=27024015360) (b:=27059159040) (c:=27087667200) (u:=1463649) (v:=1187452) (w:=2651101) b2944_3264 b3264_3520 (by decide)
theorem b2368_3520 : Nat.count Nat.Prime 26961100800+5269761 ≤ Nat.count Nat.Prime 27087667200 :=
  join_positive_delta (a:=26961100800) (b:=27024015360) (c:=27087667200) (u:=2618660) (v:=2651101) (w:=5269761) b2368_2944 b2944_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 27087667200+582997 ≤ Nat.count Nat.Prime 27101675520 :=
  join_positive_delta (a:=27087667200) (b:=27094617113) (c:=27101675520) (u:=289213) (v:=293784) (w:=582997) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 27087667200+884559 ≤ Nat.count Nat.Prime 27108925440 :=
  join_positive_delta (a:=27087667200) (b:=27101675520) (c:=27108925440) (u:=582997) (v:=301562) (w:=884559) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 27108925440+582703 ≤ Nat.count Nat.Prime 27122933760 :=
  join_positive_delta (a:=27108925440) (b:=27115806720) (c:=27122933760) (u:=286567) (v:=296136) (w:=582703) b3712_3776 b3776_3840 (by decide)
theorem b3520_3840 : Nat.count Nat.Prime 27087667200+1467262 ≤ Nat.count Nat.Prime 27122933760 :=
  join_positive_delta (a:=27087667200) (b:=27108925440) (c:=27122933760) (u:=884559) (v:=582703) (w:=1467262) b3520_3712 b3712_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 27122933760+577914 ≤ Nat.count Nat.Prime 27136819200 :=
  join_positive_delta (a:=27122933760) (b:=27129937920) (c:=27136819200) (u:=291589) (v:=286325) (w:=577914) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 27136819200+593636 ≤ Nat.count Nat.Prime 27151073280 :=
  join_positive_delta (a:=27136819200) (b:=27143946240) (c:=27151073280) (u:=296549) (v:=297087) (w:=593636) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 27122933760+1171550 ≤ Nat.count Nat.Prime 27151073280 :=
  join_positive_delta (a:=27122933760) (b:=27136819200) (c:=27151073280) (u:=577914) (v:=593636) (w:=1171550) b3840_3968 b3968_4096 (by decide)
theorem b3520_4096 : Nat.count Nat.Prime 27087667200+2638812 ≤ Nat.count Nat.Prime 27151073280 :=
  join_positive_delta (a:=27087667200) (b:=27122933760) (c:=27151073280) (u:=1467262) (v:=1171550) (w:=2638812) b3520_3840 b3840_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 27151073280+577361 ≤ Nat.count Nat.Prime 27164958720 :=
  join_positive_delta (a:=27151073280) (b:=27157954560) (c:=27164958720) (u:=286075) (v:=291286) (w:=577361) b4096_4160 b4160_4224 (by decide)
theorem b4096_4288 : Nat.count Nat.Prime 27151073280+858869 ≤ Nat.count Nat.Prime 27171717120 :=
  join_positive_delta (a:=27151073280) (b:=27164958720) (c:=27171717120) (u:=577361) (v:=281508) (w:=858869) b4096_4224 b4224_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 27171717120+593864 ≤ Nat.count Nat.Prime 27185971200 :=
  join_positive_delta (a:=27171717120) (b:=27179089920) (c:=27185971200) (u:=307511) (v:=286353) (w:=593864) b4288_4352 b4352_4416 (by decide)
theorem b4096_4416 : Nat.count Nat.Prime 27151073280+1452733 ≤ Nat.count Nat.Prime 27185971200 :=
  join_positive_delta (a:=27151073280) (b:=27171717120) (c:=27185971200) (u:=858869) (v:=593864) (w:=1452733) b4096_4288 b4288_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 27185971200+571761 ≤ Nat.count Nat.Prime 27199708420 :=
  join_positive_delta (a:=27185971200) (b:=27192852480) (c:=27199708420) (u:=286476) (v:=285285) (w:=571761) b4416_4480 b4480_4544 (by decide)
theorem b4544_4611 : Nat.count Nat.Prime 27199708420+292245 ≤ Nat.count Nat.Prime 27206737920 :=
  join_positive_delta (a:=27199708420) (b:=27206492160) (c:=27206737920) (u:=282028) (v:=10217) (w:=292245) b4544_4608 b4608_4611 (by decide)
theorem b4416_4611 : Nat.count Nat.Prime 27185971200+864006 ≤ Nat.count Nat.Prime 27206737920 :=
  join_positive_delta (a:=27185971200) (b:=27199708420) (c:=27206737920) (u:=571761) (v:=292245) (w:=864006) b4416_4544 b4544_4611 (by decide)
theorem b4096_4611 : Nat.count Nat.Prime 27151073280+2316739 ≤ Nat.count Nat.Prime 27206737920 :=
  join_positive_delta (a:=27151073280) (b:=27185971200) (c:=27206737920) (u:=1452733) (v:=864006) (w:=2316739) b4096_4416 b4416_4611 (by decide)
theorem b3520_4611 : Nat.count Nat.Prime 27087667200+4955551 ≤ Nat.count Nat.Prime 27206737920 :=
  join_positive_delta (a:=27087667200) (b:=27151073280) (c:=27206737920) (u:=2638812) (v:=2316739) (w:=4955551) b3520_4096 b4096_4611 (by decide)
theorem b2368_4611 : Nat.count Nat.Prime 26961100800+10225312 ≤ Nat.count Nat.Prime 27206737920 :=
  join_positive_delta (a:=26961100800) (b:=27087667200) (c:=27206737920) (u:=5269761) (v:=4955551) (w:=10225312) b2368_3520 b3520_4611 (by decide)
theorem b0_4611 : Nat.count Nat.Prime 26703421440+20955981 ≤ Nat.count Nat.Prime 27206737920 :=
  join_positive_delta (a:=26703421440) (b:=26961100800) (c:=27206737920) (u:=10730669) (v:=10225312) (w:=20955981) b0_2368 b2368_4611 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26703421440=1163035551 := h0
theorem c4611 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27206737920=1183991532 := h1
theorem c2368 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26961100800=1173766220 :=
  positive_midpoint (a:=26703421440) (b:=26961100800) (c:=27206737920) (lo:=1163035551) (mid:=1173766220) (hi:=1183991532) (u:=10730669) (v:=10225312) b0_2368 b2368_4611 (c0 h0 h1) (c4611 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26835025920=1168515572 :=
  positive_midpoint (a:=26703421440) (b:=26835025920) (c:=26961100800) (lo:=1163035551) (mid:=1168515572) (hi:=1173766220) (u:=5480021) (v:=5250648) b0_1216 b1216_2368 (c0 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26773340160=1165946887 :=
  positive_midpoint (a:=26703421440) (b:=26773340160) (c:=26835025920) (lo:=1163035551) (mid:=1165946887) (hi:=1168515572) (u:=2911336) (v:=2568685) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26737950720=1164473745 :=
  positive_midpoint (a:=26703421440) (b:=26737950720) (c:=26773340160) (lo:=1163035551) (mid:=1164473745) (hi:=1165946887) (u:=1438194) (v:=1473142) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724462772=1163911884 :=
  positive_midpoint (a:=26703421440) (b:=26724462772) (c:=26737950720) (lo:=1163035551) (mid:=1163911884) (hi:=1164473745) (u:=876333) (v:=561861) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717184000=1163608411 :=
  positive_midpoint (a:=26703421440) (b:=26717184000) (c:=26724462772) (lo:=1163035551) (mid:=1163608411) (hi:=1163911884) (u:=572860) (v:=303473) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26710425600=1163326928 :=
  positive_midpoint (a:=26703421440) (b:=26710425600) (c:=26717184000) (lo:=1163035551) (mid:=1163326928) (hi:=1163608411) (u:=291377) (v:=281483) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26731315200=1164196851 :=
  positive_midpoint (a:=26724462772) (b:=26731315200) (c:=26737950720) (lo:=1163911884) (mid:=1164196851) (hi:=1164473745) (u:=284967) (v:=276894) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26759086080=1165354455 :=
  positive_midpoint (a:=26737950720) (b:=26759086080) (c:=26773340160) (lo:=1164473745) (mid:=1165354455) (hi:=1165946887) (u:=880710) (v:=592432) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26751959040=1165057175 :=
  positive_midpoint (a:=26737950720) (b:=26751959040) (c:=26759086080) (lo:=1164473745) (mid:=1165057175) (hi:=1165354455) (u:=583430) (v:=297280) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26744709120=1164755170 :=
  positive_midpoint (a:=26737950720) (b:=26744709120) (c:=26751959040) (lo:=1164473745) (mid:=1164755170) (hi:=1165057175) (u:=281425) (v:=302005) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26765967360=1165640647 :=
  positive_midpoint (a:=26759086080) (b:=26765967360) (c:=26773340160) (lo:=1165354455) (mid:=1165640647) (hi:=1165946887) (u:=286192) (v:=306240) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26807992320=1167390380 :=
  positive_midpoint (a:=26773340160) (b:=26807992320) (c:=26835025920) (lo:=1165946887) (mid:=1167390380) (hi:=1168515572) (u:=1443493) (v:=1125192) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26794229760=1166817604 :=
  positive_midpoint (a:=26773340160) (b:=26794229760) (c:=26807992320) (lo:=1165946887) (mid:=1166817604) (hi:=1167390380) (u:=870717) (v:=572776) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26787102720=1166520303 :=
  positive_midpoint (a:=26773340160) (b:=26787102720) (c:=26794229760) (lo:=1165946887) (mid:=1166520303) (hi:=1166817604) (u:=573416) (v:=297301) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26780344320=1166239233 :=
  positive_midpoint (a:=26773340160) (b:=26780344320) (c:=26787102720) (lo:=1165946887) (mid:=1166239233) (hi:=1166520303) (u:=292346) (v:=281070) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26800619520=1167083498 :=
  positive_midpoint (a:=26794229760) (b:=26800619520) (c:=26807992320) (lo:=1166817604) (mid:=1167083498) (hi:=1167390380) (u:=265894) (v:=306882) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26821660100=1167959466 :=
  positive_midpoint (a:=26807992320) (b:=26821660100) (c:=26835025920) (lo:=1167390380) (mid:=1167959466) (hi:=1168515572) (u:=569086) (v:=556106) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26814873600=1167677001 :=
  positive_midpoint (a:=26807992320) (b:=26814873600) (c:=26821660100) (lo:=1167390380) (mid:=1167677001) (hi:=1167959466) (u:=286621) (v:=282465) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26828390400=1168239542 :=
  positive_midpoint (a:=26821660100) (b:=26828390400) (c:=26835025920) (lo:=1167959466) (mid:=1168239542) (hi:=1168515572) (u:=280076) (v:=276030) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26897694720=1171125350 :=
  positive_midpoint (a:=26835025920) (b:=26897694720) (c:=26961100800) (lo:=1168515572) (mid:=1171125350) (hi:=1173766220) (u:=2609778) (v:=2640870) b1216_1792 b1792_2368 (c1216 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26869923840=1169968125 :=
  positive_midpoint (a:=26835025920) (b:=26869923840) (c:=26897694720) (lo:=1168515572) (mid:=1169968125) (hi:=1171125350) (u:=1452553) (v:=1157225) b1216_1536 b1536_1792 (c1216 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26856038400=1169390449 :=
  positive_midpoint (a:=26835025920) (b:=26856038400) (c:=26869923840) (lo:=1168515572) (mid:=1169390449) (hi:=1169968125) (u:=874877) (v:=577676) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26849169421=1169104220 :=
  positive_midpoint (a:=26835025920) (b:=26849169421) (c:=26856038400) (lo:=1168515572) (mid:=1169104220) (hi:=1169390449) (u:=588648) (v:=286229) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26842275840=1168817195 :=
  positive_midpoint (a:=26835025920) (b:=26842275840) (c:=26849169421) (lo:=1168515572) (mid:=1168817195) (hi:=1169104220) (u:=301623) (v:=287025) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26862728770=1169668805 :=
  positive_midpoint (a:=26856038400) (b:=26862728770) (c:=26869923840) (lo:=1169390449) (mid:=1169668805) (hi:=1169968125) (u:=278356) (v:=299320) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26883816212=1170547354 :=
  positive_midpoint (a:=26869923840) (b:=26883816212) (c:=26897694720) (lo:=1169968125) (mid:=1170547354) (hi:=1171125350) (u:=579229) (v:=577996) b1536_1664 b1664_1792 (c1536 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26877050880=1170265238 :=
  positive_midpoint (a:=26869923840) (b:=26877050880) (c:=26883816212) (lo:=1169968125) (mid:=1170265238) (hi:=1170547354) (u:=297113) (v:=282116) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26890813440=1170838835 :=
  positive_midpoint (a:=26883816212) (b:=26890813440) (c:=26897694720) (lo:=1170547354) (mid:=1170838835) (hi:=1171125350) (u:=291481) (v:=286515) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26932838400=1172588478 :=
  positive_midpoint (a:=26897694720) (b:=26932838400) (c:=26961100800) (lo:=1171125350) (mid:=1172588478) (hi:=1173766220) (u:=1463128) (v:=1177742) b1792_2112 b2112_2368 (c1792 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26919198720=1172020696 :=
  positive_midpoint (a:=26897694720) (b:=26919198720) (c:=26932838400) (lo:=1171125350) (mid:=1172020696) (hi:=1172588478) (u:=895346) (v:=567782) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26912071680=1171723911 :=
  positive_midpoint (a:=26897694720) (b:=26912071680) (c:=26919198720) (lo:=1171125350) (mid:=1171723911) (hi:=1172020696) (u:=598561) (v:=296785) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26905067520=1171432186 :=
  positive_midpoint (a:=26897694720) (b:=26905067520) (c:=26912071680) (lo:=1171125350) (mid:=1171432186) (hi:=1171723911) (u:=306836) (v:=291725) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26926202880=1172312300 :=
  positive_midpoint (a:=26919198720) (b:=26926202880) (c:=26932838400) (lo:=1172020696) (mid:=1172312300) (hi:=1172588478) (u:=291604) (v:=276178) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26946600960=1173162313 :=
  positive_midpoint (a:=26932838400) (b:=26946600960) (c:=26961100800) (lo:=1172588478) (mid:=1173162313) (hi:=1173766220) (u:=573835) (v:=603907) b2112_2240 b2240_2368 (c2112 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26939596800=1172870572 :=
  positive_midpoint (a:=26932838400) (b:=26939596800) (c:=26946600960) (lo:=1172588478) (mid:=1172870572) (hi:=1173162313) (u:=282094) (v:=291741) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26953482240=1173448667 :=
  positive_midpoint (a:=26946600960) (b:=26953482240) (c:=26961100800) (lo:=1173162313) (mid:=1173448667) (hi:=1173766220) (u:=286354) (v:=317553) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27087667200=1179035981 :=
  positive_midpoint (a:=26961100800) (b:=27087667200) (c:=27206737920) (lo:=1173766220) (mid:=1179035981) (hi:=1183991532) (u:=5269761) (v:=4955551) b2368_3520 b3520_4611 (c2368 h0 h1) (c4611 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27024015360=1176384880 :=
  positive_midpoint (a:=26961100800) (b:=27024015360) (c:=27087667200) (lo:=1173766220) (mid:=1176384880) (hi:=1179035981) (u:=2618660) (v:=2651101) b2368_2944 b2944_3520 (c2368 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26995752960=1175208387 :=
  positive_midpoint (a:=26961100800) (b:=26995752960) (c:=27024015360) (lo:=1173766220) (mid:=1175208387) (hi:=1176384880) (u:=1442167) (v:=1176493) b2368_2688 b2688_2944 (c2368 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26982236160=1174645616 :=
  positive_midpoint (a:=26961100800) (b:=26982236160) (c:=26995752960) (lo:=1173766220) (mid:=1174645616) (hi:=1175208387) (u:=879396) (v:=562771) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26975354880=1174359131 :=
  positive_midpoint (a:=26961100800) (b:=26975354880) (c:=26982236160) (lo:=1173766220) (mid:=1174359131) (hi:=1174645616) (u:=592911) (v:=286485) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26967982080=1174052391 :=
  positive_midpoint (a:=26961100800) (b:=26967982080) (c:=26975354880) (lo:=1173766220) (mid:=1174052391) (hi:=1174359131) (u:=286171) (v:=306740) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26988994560=1174927084 :=
  positive_midpoint (a:=26982236160) (b:=26988994560) (c:=26995752960) (lo:=1174645616) (mid:=1174927084) (hi:=1175208387) (u:=281468) (v:=281303) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27010252800=1175811843 :=
  positive_midpoint (a:=26995752960) (b:=27010252800) (c:=27024015360) (lo:=1175208387) (mid:=1175811843) (hi:=1176384880) (u:=603456) (v:=573037) b2688_2816 b2816_2944 (c2688 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27002757120=1175500064 :=
  positive_midpoint (a:=26995752960) (b:=27002757120) (c:=27010252800) (lo:=1175208387) (mid:=1175500064) (hi:=1175811843) (u:=291677) (v:=311779) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27017134080=1176098427 :=
  positive_midpoint (a:=27010252800) (b:=27017134080) (c:=27024015360) (lo:=1175811843) (mid:=1176098427) (hi:=1176384880) (u:=286584) (v:=286453) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27059159040=1177848529 :=
  positive_midpoint (a:=27024015360) (b:=27059159040) (c:=27087667200) (lo:=1176384880) (mid:=1177848529) (hi:=1179035981) (u:=1463649) (v:=1187452) b2944_3264 b3264_3520 (c2944 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27044782080=1177250058 :=
  positive_midpoint (a:=27024015360) (b:=27044782080) (c:=27059159040) (lo:=1176384880) (mid:=1177250058) (hi:=1177848529) (u:=865178) (v:=598471) b2944_3136 b3136_3264 (c2944 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27037900800=1176963261 :=
  positive_midpoint (a:=27024015360) (b:=27037900800) (c:=27044782080) (lo:=1176384880) (mid:=1176963261) (hi:=1177250058) (u:=578381) (v:=286797) b2944_3072 b3072_3136 (c2944 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27030650880=1176661439 :=
  positive_midpoint (a:=27024015360) (b:=27030650880) (c:=27037900800) (lo:=1176384880) (mid:=1176661439) (hi:=1176963261) (u:=276559) (v:=301822) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27051812337=1177542508 :=
  positive_midpoint (a:=27044782080) (b:=27051812337) (c:=27059159040) (lo:=1177250058) (mid:=1177542508) (hi:=1177848529) (u:=292450) (v:=306021) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27073781760=1178457679 :=
  positive_midpoint (a:=27059159040) (b:=27073781760) (c:=27087667200) (lo:=1177848529) (mid:=1178457679) (hi:=1179035981) (u:=609150) (v:=578302) b3264_3392 b3392_3520 (c3264 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27066286080=1178145035 :=
  positive_midpoint (a:=27059159040) (b:=27066286080) (c:=27073781760) (lo:=1177848529) (mid:=1178145035) (hi:=1178457679) (u:=296506) (v:=312644) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27080663040=1178743907 :=
  positive_midpoint (a:=27073781760) (b:=27080663040) (c:=27087667200) (lo:=1178457679) (mid:=1178743907) (hi:=1179035981) (u:=286228) (v:=292074) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27151073280=1181674793 :=
  positive_midpoint (a:=27087667200) (b:=27151073280) (c:=27206737920) (lo:=1179035981) (mid:=1181674793) (hi:=1183991532) (u:=2638812) (v:=2316739) b3520_4096 b4096_4611 (c3520 h0 h1) (c4611 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27122933760=1180503243 :=
  positive_midpoint (a:=27087667200) (b:=27122933760) (c:=27151073280) (lo:=1179035981) (mid:=1180503243) (hi:=1181674793) (u:=1467262) (v:=1171550) b3520_3840 b3840_4096 (c3520 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27108925440=1179920540 :=
  positive_midpoint (a:=27087667200) (b:=27108925440) (c:=27122933760) (lo:=1179035981) (mid:=1179920540) (hi:=1180503243) (u:=884559) (v:=582703) b3520_3712 b3712_3840 (c3520 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27101675520=1179618978 :=
  positive_midpoint (a:=27087667200) (b:=27101675520) (c:=27108925440) (lo:=1179035981) (mid:=1179618978) (hi:=1179920540) (u:=582997) (v:=301562) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27094617113=1179325194 :=
  positive_midpoint (a:=27087667200) (b:=27094617113) (c:=27101675520) (lo:=1179035981) (mid:=1179325194) (hi:=1179618978) (u:=289213) (v:=293784) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27115806720=1180207107 :=
  positive_midpoint (a:=27108925440) (b:=27115806720) (c:=27122933760) (lo:=1179920540) (mid:=1180207107) (hi:=1180503243) (u:=286567) (v:=296136) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27136819200=1181081157 :=
  positive_midpoint (a:=27122933760) (b:=27136819200) (c:=27151073280) (lo:=1180503243) (mid:=1181081157) (hi:=1181674793) (u:=577914) (v:=593636) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27129937920=1180794832 :=
  positive_midpoint (a:=27122933760) (b:=27129937920) (c:=27136819200) (lo:=1180503243) (mid:=1180794832) (hi:=1181081157) (u:=291589) (v:=286325) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27143946240=1181377706 :=
  positive_midpoint (a:=27136819200) (b:=27143946240) (c:=27151073280) (lo:=1181081157) (mid:=1181377706) (hi:=1181674793) (u:=296549) (v:=297087) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27185971200=1183127526 :=
  positive_midpoint (a:=27151073280) (b:=27185971200) (c:=27206737920) (lo:=1181674793) (mid:=1183127526) (hi:=1183991532) (u:=1452733) (v:=864006) b4096_4416 b4416_4611 (c4096 h0 h1) (c4611 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27171717120=1182533662 :=
  positive_midpoint (a:=27151073280) (b:=27171717120) (c:=27185971200) (lo:=1181674793) (mid:=1182533662) (hi:=1183127526) (u:=858869) (v:=593864) b4096_4288 b4288_4416 (c4096 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27164958720=1182252154 :=
  positive_midpoint (a:=27151073280) (b:=27164958720) (c:=27171717120) (lo:=1181674793) (mid:=1182252154) (hi:=1182533662) (u:=577361) (v:=281508) b4096_4224 b4224_4288 (c4096 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27157954560=1181960868 :=
  positive_midpoint (a:=27151073280) (b:=27157954560) (c:=27164958720) (lo:=1181674793) (mid:=1181960868) (hi:=1182252154) (u:=286075) (v:=291286) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27179089920=1182841173 :=
  positive_midpoint (a:=27171717120) (b:=27179089920) (c:=27185971200) (lo:=1182533662) (mid:=1182841173) (hi:=1183127526) (u:=307511) (v:=286353) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27199708420=1183699287 :=
  positive_midpoint (a:=27185971200) (b:=27199708420) (c:=27206737920) (lo:=1183127526) (mid:=1183699287) (hi:=1183991532) (u:=571761) (v:=292245) b4416_4544 b4544_4611 (c4416 h0 h1) (c4611 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27192852480=1183414002 :=
  positive_midpoint (a:=27185971200) (b:=27192852480) (c:=27199708420) (lo:=1183127526) (mid:=1183414002) (hi:=1183699287) (u:=286476) (v:=285285) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27206492160=1183981315 :=
  positive_midpoint (a:=27199708420) (b:=27206492160) (c:=27206737920) (lo:=1183699287) (mid:=1183981315) (hi:=1183991532) (u:=282028) (v:=10217) b4544_4608 b4608_4611 (c4544 h0 h1) (c4611 h0 h1) (by decide) (by decide)
end ConfirmedCensus26703421440To27206737920
