module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Bounds0
import ConfirmedCensus19153674240To19656990720Bounds1
import ConfirmedCensus19153674240To19656990720Bounds10
import ConfirmedCensus19153674240To19656990720Bounds11
import ConfirmedCensus19153674240To19656990720Bounds12
import ConfirmedCensus19153674240To19656990720Bounds13
import ConfirmedCensus19153674240To19656990720Bounds14
import ConfirmedCensus19153674240To19656990720Bounds15
import ConfirmedCensus19153674240To19656990720Bounds16
import ConfirmedCensus19153674240To19656990720Bounds17
import ConfirmedCensus19153674240To19656990720Bounds18
import ConfirmedCensus19153674240To19656990720Bounds19
import ConfirmedCensus19153674240To19656990720Bounds2
import ConfirmedCensus19153674240To19656990720Bounds20
import ConfirmedCensus19153674240To19656990720Bounds21
import ConfirmedCensus19153674240To19656990720Bounds22
import ConfirmedCensus19153674240To19656990720Bounds23
import ConfirmedCensus19153674240To19656990720Bounds24
import ConfirmedCensus19153674240To19656990720Bounds25
import ConfirmedCensus19153674240To19656990720Bounds26
import ConfirmedCensus19153674240To19656990720Bounds27
import ConfirmedCensus19153674240To19656990720Bounds28
import ConfirmedCensus19153674240To19656990720Bounds29
import ConfirmedCensus19153674240To19656990720Bounds3
import ConfirmedCensus19153674240To19656990720Bounds30
import ConfirmedCensus19153674240To19656990720Bounds31
import ConfirmedCensus19153674240To19656990720Bounds32
import ConfirmedCensus19153674240To19656990720Bounds33
import ConfirmedCensus19153674240To19656990720Bounds34
import ConfirmedCensus19153674240To19656990720Bounds35
import ConfirmedCensus19153674240To19656990720Bounds36
import ConfirmedCensus19153674240To19656990720Bounds37
import ConfirmedCensus19153674240To19656990720Bounds38
import ConfirmedCensus19153674240To19656990720Bounds39
import ConfirmedCensus19153674240To19656990720Bounds4
import ConfirmedCensus19153674240To19656990720Bounds40
import ConfirmedCensus19153674240To19656990720Bounds41
import ConfirmedCensus19153674240To19656990720Bounds42
import ConfirmedCensus19153674240To19656990720Bounds43
import ConfirmedCensus19153674240To19656990720Bounds44
import ConfirmedCensus19153674240To19656990720Bounds45
import ConfirmedCensus19153674240To19656990720Bounds46
import ConfirmedCensus19153674240To19656990720Bounds47
import ConfirmedCensus19153674240To19656990720Bounds48
import ConfirmedCensus19153674240To19656990720Bounds49
import ConfirmedCensus19153674240To19656990720Bounds5
import ConfirmedCensus19153674240To19656990720Bounds50
import ConfirmedCensus19153674240To19656990720Bounds51
import ConfirmedCensus19153674240To19656990720Bounds52
import ConfirmedCensus19153674240To19656990720Bounds53
import ConfirmedCensus19153674240To19656990720Bounds54
import ConfirmedCensus19153674240To19656990720Bounds55
import ConfirmedCensus19153674240To19656990720Bounds56
import ConfirmedCensus19153674240To19656990720Bounds57
import ConfirmedCensus19153674240To19656990720Bounds58
import ConfirmedCensus19153674240To19656990720Bounds59
import ConfirmedCensus19153674240To19656990720Bounds6
import ConfirmedCensus19153674240To19656990720Bounds60
import ConfirmedCensus19153674240To19656990720Bounds61
import ConfirmedCensus19153674240To19656990720Bounds62
import ConfirmedCensus19153674240To19656990720Bounds63
import ConfirmedCensus19153674240To19656990720Bounds64
import ConfirmedCensus19153674240To19656990720Bounds65
import ConfirmedCensus19153674240To19656990720Bounds66
import ConfirmedCensus19153674240To19656990720Bounds67
import ConfirmedCensus19153674240To19656990720Bounds68
import ConfirmedCensus19153674240To19656990720Bounds69
import ConfirmedCensus19153674240To19656990720Bounds7
import ConfirmedCensus19153674240To19656990720Bounds70
import ConfirmedCensus19153674240To19656990720Bounds71
import ConfirmedCensus19153674240To19656990720Bounds72
import ConfirmedCensus19153674240To19656990720Bounds73
import ConfirmedCensus19153674240To19656990720Bounds74
import ConfirmedCensus19153674240To19656990720Bounds75
import ConfirmedCensus19153674240To19656990720Bounds76
import ConfirmedCensus19153674240To19656990720Bounds77
import ConfirmedCensus19153674240To19656990720Bounds78
import ConfirmedCensus19153674240To19656990720Bounds79
import ConfirmedCensus19153674240To19656990720Bounds8
import ConfirmedCensus19153674240To19656990720Bounds80
import ConfirmedCensus19153674240To19656990720Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem b0_128 : Nat.count Nat.Prime 19153674240+519283 ≤ Nat.count Nat.Prime 19165962240 :=
  join_positive_delta (a:=19153674240) (b:=19159941120) (c:=19165962240) (u:=264956) (v:=254327) (w:=519283) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 19153674240+789083 ≤ Nat.count Nat.Prime 19172352000 :=
  join_positive_delta (a:=19153674240) (b:=19165962240) (c:=19172352000) (u:=519283) (v:=269800) (w:=789083) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 19172352000+508477 ≤ Nat.count Nat.Prime 19184394240 :=
  join_positive_delta (a:=19172352000) (b:=19178250240) (c:=19184394240) (u:=248797) (v:=259680) (w:=508477) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 19172352000+773313 ≤ Nat.count Nat.Prime 19190661120 :=
  join_positive_delta (a:=19172352000) (b:=19184394240) (c:=19190661120) (u:=508477) (v:=264836) (w:=773313) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 19153674240+1562396 ≤ Nat.count Nat.Prime 19190661120 :=
  join_positive_delta (a:=19153674240) (b:=19172352000) (c:=19190661120) (u:=789083) (v:=773313) (w:=1562396) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 19190661120+529554 ≤ Nat.count Nat.Prime 19203194880 :=
  join_positive_delta (a:=19190661120) (b:=19196768800) (c:=19203194880) (u:=258084) (v:=271470) (w:=529554) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 19190661120+794316 ≤ Nat.count Nat.Prime 19209461760 :=
  join_positive_delta (a:=19190661120) (b:=19203194880) (c:=19209461760) (u:=529554) (v:=264762) (w:=794316) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 19209461760+523254 ≤ Nat.count Nat.Prime 19221860638 :=
  join_positive_delta (a:=19209461760) (b:=19215851520) (c:=19221860638) (u:=269401) (v:=253853) (w:=523254) b576_640 b640_704 (by decide)
theorem b384_704 : Nat.count Nat.Prime 19190661120+1317570 ≤ Nat.count Nat.Prime 19221860638 :=
  join_positive_delta (a:=19190661120) (b:=19209461760) (c:=19221860638) (u:=794316) (v:=523254) (w:=1317570) b384_576 b576_704 (by decide)
theorem b0_704 : Nat.count Nat.Prime 19153674240+2879966 ≤ Nat.count Nat.Prime 19221860638 :=
  join_positive_delta (a:=19153674240) (b:=19190661120) (c:=19221860638) (u:=1562396) (v:=1317570) (w:=2879966) b0_384 b384_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 19221860638+535121 ≤ Nat.count Nat.Prime 19234529280 :=
  join_positive_delta (a:=19221860638) (b:=19228439632) (c:=19234529280) (u:=277785) (v:=257336) (w:=535121) b704_768 b768_832 (by decide)
theorem b704_896 : Nat.count Nat.Prime 19221860638+810353 ≤ Nat.count Nat.Prime 19241041920 :=
  join_positive_delta (a:=19221860638) (b:=19234529280) (c:=19241041920) (u:=535121) (v:=275232) (w:=810353) b704_832 b832_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 19241041920+529887 ≤ Nat.count Nat.Prime 19253575680 :=
  join_positive_delta (a:=19241041920) (b:=19247314519) (c:=19253575680) (u:=264913) (v:=264974) (w:=529887) b896_960 b960_1024 (by decide)
theorem b704_1024 : Nat.count Nat.Prime 19221860638+1340240 ≤ Nat.count Nat.Prime 19253575680 :=
  join_positive_delta (a:=19221860638) (b:=19241041920) (c:=19253575680) (u:=810353) (v:=529887) (w:=1340240) b704_896 b896_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 19253575680+518817 ≤ Nat.count Nat.Prime 19265863680 :=
  join_positive_delta (a:=19253575680) (b:=19259596800) (c:=19265863680) (u:=254005) (v:=264812) (w:=518817) b1024_1088 b1088_1152 (by decide)
theorem b1024_1216 : Nat.count Nat.Prime 19253575680+799001 ≤ Nat.count Nat.Prime 19272499200 :=
  join_positive_delta (a:=19253575680) (b:=19265863680) (c:=19272499200) (u:=518817) (v:=280184) (w:=799001) b1024_1152 b1152_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 19272499200+524703 ≤ Nat.count Nat.Prime 19284910080 :=
  join_positive_delta (a:=19272499200) (b:=19278274560) (c:=19284910080) (u:=244632) (v:=280071) (w:=524703) b1216_1280 b1280_1344 (by decide)
theorem b1024_1344 : Nat.count Nat.Prime 19253575680+1323704 ≤ Nat.count Nat.Prime 19284910080 :=
  join_positive_delta (a:=19253575680) (b:=19272499200) (c:=19284910080) (u:=799001) (v:=524703) (w:=1323704) b1024_1216 b1216_1344 (by decide)
theorem b704_1344 : Nat.count Nat.Prime 19221860638+2663944 ≤ Nat.count Nat.Prime 19284910080 :=
  join_positive_delta (a:=19221860638) (b:=19253575680) (c:=19284910080) (u:=1340240) (v:=1323704) (w:=2663944) b704_1024 b1024_1344 (by decide)
theorem b0_1344 : Nat.count Nat.Prime 19153674240+5543910 ≤ Nat.count Nat.Prime 19284910080 :=
  join_positive_delta (a:=19153674240) (b:=19221860638) (c:=19284910080) (u:=2879966) (v:=2663944) (w:=5543910) b0_704 b704_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 19284910080+534439 ≤ Nat.count Nat.Prime 19297566720 :=
  join_positive_delta (a:=19284910080) (b:=19291176960) (c:=19297566720) (u:=264574) (v:=269865) (w:=534439) b1344_1408 b1408_1472 (by decide)
theorem b1344_1536 : Nat.count Nat.Prime 19284910080+782729 ≤ Nat.count Nat.Prime 19303464960 :=
  join_positive_delta (a:=19284910080) (b:=19297566720) (c:=19303464960) (u:=534439) (v:=248290) (w:=782729) b1344_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 19303464960+544907 ≤ Nat.count Nat.Prime 19316367360 :=
  join_positive_delta (a:=19303464960) (b:=19309854720) (c:=19316367360) (u:=269758) (v:=275149) (w:=544907) b1536_1600 b1600_1664 (by decide)
theorem b1344_1664 : Nat.count Nat.Prime 19284910080+1327636 ≤ Nat.count Nat.Prime 19316367360 :=
  join_positive_delta (a:=19284910080) (b:=19303464960) (c:=19316367360) (u:=782729) (v:=544907) (w:=1327636) b1344_1536 b1536_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 19316367360+508991 ≤ Nat.count Nat.Prime 19328409600 :=
  join_positive_delta (a:=19316367360) (b:=19322634240) (c:=19328409600) (u:=264964) (v:=244027) (w:=508991) b1664_1728 b1728_1792 (by decide)
theorem b1664_1856 : Nat.count Nat.Prime 19316367360+764474 ≤ Nat.count Nat.Prime 19334468912 :=
  join_positive_delta (a:=19316367360) (b:=19328409600) (c:=19334468912) (u:=508991) (v:=255483) (w:=764474) b1664_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 19334468912+521781 ≤ Nat.count Nat.Prime 19346841600 :=
  join_positive_delta (a:=19334468912) (b:=19340574720) (c:=19346841600) (u:=257792) (v:=263989) (w:=521781) b1856_1920 b1920_1984 (by decide)
theorem b1664_1984 : Nat.count Nat.Prime 19316367360+1286255 ≤ Nat.count Nat.Prime 19346841600 :=
  join_positive_delta (a:=19316367360) (b:=19334468912) (c:=19346841600) (u:=764474) (v:=521781) (w:=1286255) b1664_1856 b1856_1984 (by decide)
theorem b1344_1984 : Nat.count Nat.Prime 19284910080+2613891 ≤ Nat.count Nat.Prime 19346841600 :=
  join_positive_delta (a:=19284910080) (b:=19316367360) (c:=19346841600) (u:=1327636) (v:=1286255) (w:=2613891) b1344_1664 b1664_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 19346841600+524257 ≤ Nat.count Nat.Prime 19359252480 :=
  join_positive_delta (a:=19346841600) (b:=19353231360) (c:=19359252480) (u:=269882) (v:=254375) (w:=524257) b1984_2048 b2048_2112 (by decide)
theorem b1984_2176 : Nat.count Nat.Prime 19346841600+778734 ≤ Nat.count Nat.Prime 19365273600 :=
  join_positive_delta (a:=19346841600) (b:=19359252480) (c:=19365273600) (u:=524257) (v:=254477) (w:=778734) b1984_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 19365273600+518486 ≤ Nat.count Nat.Prime 19377561600 :=
  join_positive_delta (a:=19365273600) (b:=19371323081) (c:=19377561600) (u:=255358) (v:=263128) (w:=518486) b2176_2240 b2240_2304 (by decide)
theorem b1984_2304 : Nat.count Nat.Prime 19346841600+1297220 ≤ Nat.count Nat.Prime 19377561600 :=
  join_positive_delta (a:=19346841600) (b:=19365273600) (c:=19377561600) (u:=778734) (v:=518486) (w:=1297220) b1984_2176 b2176_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 19377561600+529090 ≤ Nat.count Nat.Prime 19390095360 :=
  join_positive_delta (a:=19377561600) (b:=19384074240) (c:=19390095360) (u:=274492) (v:=254598) (w:=529090) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 19377561600+788724 ≤ Nat.count Nat.Prime 19396239360 :=
  join_positive_delta (a:=19377561600) (b:=19390095360) (c:=19396239360) (u:=529090) (v:=259634) (w:=788724) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 19396239360+554610 ≤ Nat.count Nat.Prime 19409387520 :=
  join_positive_delta (a:=19396239360) (b:=19403121187) (c:=19409387520) (u:=290316) (v:=264294) (w:=554610) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 19377561600+1343334 ≤ Nat.count Nat.Prime 19409387520 :=
  join_positive_delta (a:=19377561600) (b:=19396239360) (c:=19409387520) (u:=788724) (v:=554610) (w:=1343334) b2304_2496 b2496_2624 (by decide)
theorem b1984_2624 : Nat.count Nat.Prime 19346841600+2640554 ≤ Nat.count Nat.Prime 19409387520 :=
  join_positive_delta (a:=19346841600) (b:=19377561600) (c:=19409387520) (u:=1297220) (v:=1343334) (w:=2640554) b1984_2304 b2304_2624 (by decide)
theorem b1344_2624 : Nat.count Nat.Prime 19284910080+5254445 ≤ Nat.count Nat.Prime 19409387520 :=
  join_positive_delta (a:=19284910080) (b:=19346841600) (c:=19409387520) (u:=2613891) (v:=2640554) (w:=5254445) b1344_1984 b1984_2624 (by decide)
theorem b0_2624 : Nat.count Nat.Prime 19153674240+10798355 ≤ Nat.count Nat.Prime 19409387520 :=
  join_positive_delta (a:=19153674240) (b:=19284910080) (c:=19409387520) (u:=5543910) (v:=5254445) (w:=10798355) b0_1344 b1344_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 19409387520+571055 ≤ Nat.count Nat.Prime 19422904320 :=
  join_positive_delta (a:=19409387520) (b:=19416145920) (c:=19422904320) (u:=285267) (v:=285788) (w:=571055) b2624_2688 b2688_2752 (by decide)
theorem b2624_2816 : Nat.count Nat.Prime 19409387520+820183 ≤ Nat.count Nat.Prime 19428802560 :=
  join_positive_delta (a:=19409387520) (b:=19422904320) (c:=19428802560) (u:=571055) (v:=249128) (w:=820183) b2624_2752 b2752_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 19428802560+540161 ≤ Nat.count Nat.Prime 19441598411 :=
  join_positive_delta (a:=19428802560) (b:=19435192320) (c:=19441598411) (u:=269621) (v:=270540) (w:=540161) b2816_2880 b2880_2944 (by decide)
theorem b2624_2944 : Nat.count Nat.Prime 19409387520+1360344 ≤ Nat.count Nat.Prime 19441598411 :=
  join_positive_delta (a:=19409387520) (b:=19428802560) (c:=19441598411) (u:=820183) (v:=540161) (w:=1360344) b2624_2816 b2816_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 19441598411+517792 ≤ Nat.count Nat.Prime 19453870080 :=
  join_positive_delta (a:=19441598411) (b:=19447726080) (c:=19453870080) (u:=258603) (v:=259189) (w:=517792) b2944_3008 b3008_3072 (by decide)
theorem b2944_3136 : Nat.count Nat.Prime 19441598411+782061 ≤ Nat.count Nat.Prime 19460136960 :=
  join_positive_delta (a:=19441598411) (b:=19453870080) (c:=19460136960) (u:=517792) (v:=264269) (w:=782061) b2944_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 19460136960+547589 ≤ Nat.count Nat.Prime 19473096943 :=
  join_positive_delta (a:=19460136960) (b:=19466526720) (c:=19473096943) (u:=270272) (v:=277317) (w:=547589) b3136_3200 b3200_3264 (by decide)
theorem b2944_3264 : Nat.count Nat.Prime 19441598411+1329650 ≤ Nat.count Nat.Prime 19473096943 :=
  join_positive_delta (a:=19441598411) (b:=19460136960) (c:=19473096943) (u:=782061) (v:=547589) (w:=1329650) b2944_3136 b3136_3264 (by decide)
theorem b2624_3264 : Nat.count Nat.Prime 19409387520+2689994 ≤ Nat.count Nat.Prime 19473096943 :=
  join_positive_delta (a:=19409387520) (b:=19441598411) (c:=19473096943) (u:=1360344) (v:=1329650) (w:=2689994) b2624_2944 b2944_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 19473096943+526273 ≤ Nat.count Nat.Prime 19485573120 :=
  join_positive_delta (a:=19473096943) (b:=19479306240) (c:=19485573120) (u:=262054) (v:=264219) (w:=526273) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 19473096943+781443 ≤ Nat.count Nat.Prime 19491619579 :=
  join_positive_delta (a:=19473096943) (b:=19485573120) (c:=19491619579) (u:=526273) (v:=255170) (w:=781443) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 19491619579+523158 ≤ Nat.count Nat.Prime 19504005120 :=
  join_positive_delta (a:=19491619579) (b:=19497615360) (c:=19504005120) (u:=253285) (v:=269873) (w:=523158) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 19473096943+1304601 ≤ Nat.count Nat.Prime 19504005120 :=
  join_positive_delta (a:=19473096943) (b:=19491619579) (c:=19504005120) (u:=781443) (v:=523158) (w:=1304601) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 19504005120+523309 ≤ Nat.count Nat.Prime 19516416000 :=
  join_positive_delta (a:=19504005120) (b:=19509903360) (c:=19516416000) (u:=248575) (v:=274734) (w:=523309) b3584_3648 b3648_3712 (by decide)
theorem b3584_3776 : Nat.count Nat.Prime 19504005120+808546 ≤ Nat.count Nat.Prime 19523174400 :=
  join_positive_delta (a:=19504005120) (b:=19516416000) (c:=19523174400) (u:=523309) (v:=285237) (w:=808546) b3584_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 19523174400+554613 ≤ Nat.count Nat.Prime 19536322560 :=
  join_positive_delta (a:=19523174400) (b:=19530055680) (c:=19536322560) (u:=290315) (v:=264298) (w:=554613) b3776_3840 b3840_3904 (by decide)
theorem b3584_3904 : Nat.count Nat.Prime 19504005120+1363159 ≤ Nat.count Nat.Prime 19536322560 :=
  join_positive_delta (a:=19504005120) (b:=19523174400) (c:=19536322560) (u:=808546) (v:=554613) (w:=1363159) b3584_3776 b3776_3904 (by decide)
theorem b3264_3904 : Nat.count Nat.Prime 19473096943+2667760 ≤ Nat.count Nat.Prime 19536322560 :=
  join_positive_delta (a:=19473096943) (b:=19504005120) (c:=19536322560) (u:=1304601) (v:=1363159) (w:=2667760) b3264_3584 b3584_3904 (by decide)
theorem b2624_3904 : Nat.count Nat.Prime 19409387520+5357754 ≤ Nat.count Nat.Prime 19536322560 :=
  join_positive_delta (a:=19409387520) (b:=19473096943) (c:=19536322560) (u:=2689994) (v:=2667760) (w:=5357754) b2624_3264 b3264_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 19536322560+533817 ≤ Nat.count Nat.Prime 19548979200 :=
  join_positive_delta (a:=19536322560) (b:=19542712320) (c:=19548979200) (u:=269367) (v:=264450) (w:=533817) b3904_3968 b3968_4032 (by decide)
theorem b3904_4096 : Nat.count Nat.Prime 19536322560+793191 ≤ Nat.count Nat.Prime 19555123200 :=
  join_positive_delta (a:=19536322560) (b:=19548979200) (c:=19555123200) (u:=533817) (v:=259374) (w:=793191) b3904_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 19555123200+518394 ≤ Nat.count Nat.Prime 19567411200 :=
  join_positive_delta (a:=19555123200) (b:=19561390080) (c:=19567411200) (u:=263976) (v:=254418) (w:=518394) b4096_4160 b4160_4224 (by decide)
theorem b3904_4224 : Nat.count Nat.Prime 19536322560+1311585 ≤ Nat.count Nat.Prime 19567411200 :=
  join_positive_delta (a:=19536322560) (b:=19555123200) (c:=19567411200) (u:=793191) (v:=518394) (w:=1311585) b3904_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 19567411200+554252 ≤ Nat.count Nat.Prime 19580559360 :=
  join_positive_delta (a:=19567411200) (b:=19573800960) (c:=19580559360) (u:=269206) (v:=285046) (w:=554252) b4224_4288 b4288_4352 (by decide)
theorem b4224_4416 : Nat.count Nat.Prime 19567411200+812345 ≤ Nat.count Nat.Prime 19586681840 :=
  join_positive_delta (a:=19567411200) (b:=19580559360) (c:=19586681840) (u:=554252) (v:=258093) (w:=812345) b4224_4352 b4352_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 19586681840+540945 ≤ Nat.count Nat.Prime 19599503741 :=
  join_positive_delta (a:=19586681840) (b:=19593282639) (c:=19599503741) (u:=278670) (v:=262275) (w:=540945) b4416_4480 b4480_4544 (by decide)
theorem b4224_4544 : Nat.count Nat.Prime 19567411200+1353290 ≤ Nat.count Nat.Prime 19599503741 :=
  join_positive_delta (a:=19567411200) (b:=19586681840) (c:=19599503741) (u:=812345) (v:=540945) (w:=1353290) b4224_4416 b4416_4544 (by decide)
theorem b3904_4544 : Nat.count Nat.Prime 19536322560+2664875 ≤ Nat.count Nat.Prime 19599503741 :=
  join_positive_delta (a:=19536322560) (b:=19567411200) (c:=19599503741) (u:=1311585) (v:=1353290) (w:=2664875) b3904_4224 b4224_4544 (by decide)
theorem b4544_4672 : Nat.count Nat.Prime 19599503741+528275 ≤ Nat.count Nat.Prime 19612016640 :=
  join_positive_delta (a:=19599503741) (b:=19605626880) (c:=19612016640) (u:=258513) (v:=269762) (w:=528275) b4544_4608 b4608_4672 (by decide)
theorem b4544_4736 : Nat.count Nat.Prime 19599503741+792663 ≤ Nat.count Nat.Prime 19618283520 :=
  join_positive_delta (a:=19599503741) (b:=19612016640) (c:=19618283520) (u:=528275) (v:=264388) (w:=792663) b4544_4672 b4672_4736 (by decide)
theorem b4736_4864 : Nat.count Nat.Prime 19618283520+518452 ≤ Nat.count Nat.Prime 19630571520 :=
  join_positive_delta (a:=19618283520) (b:=19624304640) (c:=19630571520) (u:=254004) (v:=264448) (w:=518452) b4736_4800 b4800_4864 (by decide)
theorem b4544_4864 : Nat.count Nat.Prime 19599503741+1311115 ≤ Nat.count Nat.Prime 19630571520 :=
  join_positive_delta (a:=19599503741) (b:=19618283520) (c:=19630571520) (u:=792663) (v:=518452) (w:=1311115) b4544_4736 b4736_4864 (by decide)
theorem b4864_4992 : Nat.count Nat.Prime 19630571520+551140 ≤ Nat.count Nat.Prime 19643625349 :=
  join_positive_delta (a:=19630571520) (b:=19637084160) (c:=19643625349) (u:=275292) (v:=275848) (w:=551140) b4864_4928 b4928_4992 (by decide)
theorem b4864_5056 : Nat.count Nat.Prime 19630571520+809242 ≤ Nat.count Nat.Prime 19649740800 :=
  join_positive_delta (a:=19630571520) (b:=19643625349) (c:=19649740800) (u:=551140) (v:=258102) (w:=809242) b4864_4992 b4992_5056 (by decide)
theorem b5056_5127 : Nat.count Nat.Prime 19649740800+306237 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19649740800) (b:=19656253440) (c:=19656990720) (u:=274968) (v:=31269) (w:=306237) b5056_5120 b5120_5127 (by decide)
theorem b4864_5127 : Nat.count Nat.Prime 19630571520+1115479 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19630571520) (b:=19649740800) (c:=19656990720) (u:=809242) (v:=306237) (w:=1115479) b4864_5056 b5056_5127 (by decide)
theorem b4544_5127 : Nat.count Nat.Prime 19599503741+2426594 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19599503741) (b:=19630571520) (c:=19656990720) (u:=1311115) (v:=1115479) (w:=2426594) b4544_4864 b4864_5127 (by decide)
theorem b3904_5127 : Nat.count Nat.Prime 19536322560+5091469 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19536322560) (b:=19599503741) (c:=19656990720) (u:=2664875) (v:=2426594) (w:=5091469) b3904_4544 b4544_5127 (by decide)
theorem b2624_5127 : Nat.count Nat.Prime 19409387520+10449223 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19409387520) (b:=19536322560) (c:=19656990720) (u:=5357754) (v:=5091469) (w:=10449223) b2624_3904 b3904_5127 (by decide)
theorem b0_5127 : Nat.count Nat.Prime 19153674240+21247578 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19153674240) (b:=19409387520) (c:=19656990720) (u:=10798355) (v:=10449223) (w:=21247578) b0_2624 b2624_5127 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19153674240=846493163 := h0
theorem c5127 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656990720=867740741 := h1
theorem c2624 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19409387520=857291518 :=
  positive_midpoint (a:=19153674240) (b:=19409387520) (c:=19656990720) (lo:=846493163) (mid:=857291518) (hi:=867740741) (u:=10798355) (v:=10449223) b0_2624 b2624_5127 (c0 h0 h1) (c5127 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19284910080=852037073 :=
  positive_midpoint (a:=19153674240) (b:=19284910080) (c:=19409387520) (lo:=846493163) (mid:=852037073) (hi:=857291518) (u:=5543910) (v:=5254445) b0_1344 b1344_2624 (c0 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19221860638=849373129 :=
  positive_midpoint (a:=19153674240) (b:=19221860638) (c:=19284910080) (lo:=846493163) (mid:=849373129) (hi:=852037073) (u:=2879966) (v:=2663944) b0_704 b704_1344 (c0 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19190661120=848055559 :=
  positive_midpoint (a:=19153674240) (b:=19190661120) (c:=19221860638) (lo:=846493163) (mid:=848055559) (hi:=849373129) (u:=1562396) (v:=1317570) b0_384 b384_704 (c0 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19172352000=847282246 :=
  positive_midpoint (a:=19153674240) (b:=19172352000) (c:=19190661120) (lo:=846493163) (mid:=847282246) (hi:=848055559) (u:=789083) (v:=773313) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19165962240=847012446 :=
  positive_midpoint (a:=19153674240) (b:=19165962240) (c:=19172352000) (lo:=846493163) (mid:=847012446) (hi:=847282246) (u:=519283) (v:=269800) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19159941120=846758119 :=
  positive_midpoint (a:=19153674240) (b:=19159941120) (c:=19165962240) (lo:=846493163) (mid:=846758119) (hi:=847012446) (u:=264956) (v:=254327) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19184394240=847790723 :=
  positive_midpoint (a:=19172352000) (b:=19184394240) (c:=19190661120) (lo:=847282246) (mid:=847790723) (hi:=848055559) (u:=508477) (v:=264836) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19178250240=847531043 :=
  positive_midpoint (a:=19172352000) (b:=19178250240) (c:=19184394240) (lo:=847282246) (mid:=847531043) (hi:=847790723) (u:=248797) (v:=259680) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19209461760=848849875 :=
  positive_midpoint (a:=19190661120) (b:=19209461760) (c:=19221860638) (lo:=848055559) (mid:=848849875) (hi:=849373129) (u:=794316) (v:=523254) b384_576 b576_704 (c384 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19203194880=848585113 :=
  positive_midpoint (a:=19190661120) (b:=19203194880) (c:=19209461760) (lo:=848055559) (mid:=848585113) (hi:=848849875) (u:=529554) (v:=264762) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19196768800=848313643 :=
  positive_midpoint (a:=19190661120) (b:=19196768800) (c:=19203194880) (lo:=848055559) (mid:=848313643) (hi:=848585113) (u:=258084) (v:=271470) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19215851520=849119276 :=
  positive_midpoint (a:=19209461760) (b:=19215851520) (c:=19221860638) (lo:=848849875) (mid:=849119276) (hi:=849373129) (u:=269401) (v:=253853) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19253575680=850713369 :=
  positive_midpoint (a:=19221860638) (b:=19253575680) (c:=19284910080) (lo:=849373129) (mid:=850713369) (hi:=852037073) (u:=1340240) (v:=1323704) b704_1024 b1024_1344 (c704 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19241041920=850183482 :=
  positive_midpoint (a:=19221860638) (b:=19241041920) (c:=19253575680) (lo:=849373129) (mid:=850183482) (hi:=850713369) (u:=810353) (v:=529887) b704_896 b896_1024 (c704 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19234529280=849908250 :=
  positive_midpoint (a:=19221860638) (b:=19234529280) (c:=19241041920) (lo:=849373129) (mid:=849908250) (hi:=850183482) (u:=535121) (v:=275232) b704_832 b832_896 (c704 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19228439632=849650914 :=
  positive_midpoint (a:=19221860638) (b:=19228439632) (c:=19234529280) (lo:=849373129) (mid:=849650914) (hi:=849908250) (u:=277785) (v:=257336) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19247314519=850448395 :=
  positive_midpoint (a:=19241041920) (b:=19247314519) (c:=19253575680) (lo:=850183482) (mid:=850448395) (hi:=850713369) (u:=264913) (v:=264974) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19272499200=851512370 :=
  positive_midpoint (a:=19253575680) (b:=19272499200) (c:=19284910080) (lo:=850713369) (mid:=851512370) (hi:=852037073) (u:=799001) (v:=524703) b1024_1216 b1216_1344 (c1024 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19265863680=851232186 :=
  positive_midpoint (a:=19253575680) (b:=19265863680) (c:=19272499200) (lo:=850713369) (mid:=851232186) (hi:=851512370) (u:=518817) (v:=280184) b1024_1152 b1152_1216 (c1024 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19259596800=850967374 :=
  positive_midpoint (a:=19253575680) (b:=19259596800) (c:=19265863680) (lo:=850713369) (mid:=850967374) (hi:=851232186) (u:=254005) (v:=264812) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19278274560=851757002 :=
  positive_midpoint (a:=19272499200) (b:=19278274560) (c:=19284910080) (lo:=851512370) (mid:=851757002) (hi:=852037073) (u:=244632) (v:=280071) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19346841600=854650964 :=
  positive_midpoint (a:=19284910080) (b:=19346841600) (c:=19409387520) (lo:=852037073) (mid:=854650964) (hi:=857291518) (u:=2613891) (v:=2640554) b1344_1984 b1984_2624 (c1344 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19316367360=853364709 :=
  positive_midpoint (a:=19284910080) (b:=19316367360) (c:=19346841600) (lo:=852037073) (mid:=853364709) (hi:=854650964) (u:=1327636) (v:=1286255) b1344_1664 b1664_1984 (c1344 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19303464960=852819802 :=
  positive_midpoint (a:=19284910080) (b:=19303464960) (c:=19316367360) (lo:=852037073) (mid:=852819802) (hi:=853364709) (u:=782729) (v:=544907) b1344_1536 b1536_1664 (c1344 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19297566720=852571512 :=
  positive_midpoint (a:=19284910080) (b:=19297566720) (c:=19303464960) (lo:=852037073) (mid:=852571512) (hi:=852819802) (u:=534439) (v:=248290) b1344_1472 b1472_1536 (c1344 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19291176960=852301647 :=
  positive_midpoint (a:=19284910080) (b:=19291176960) (c:=19297566720) (lo:=852037073) (mid:=852301647) (hi:=852571512) (u:=264574) (v:=269865) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19309854720=853089560 :=
  positive_midpoint (a:=19303464960) (b:=19309854720) (c:=19316367360) (lo:=852819802) (mid:=853089560) (hi:=853364709) (u:=269758) (v:=275149) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19334468912=854129183 :=
  positive_midpoint (a:=19316367360) (b:=19334468912) (c:=19346841600) (lo:=853364709) (mid:=854129183) (hi:=854650964) (u:=764474) (v:=521781) b1664_1856 b1856_1984 (c1664 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19328409600=853873700 :=
  positive_midpoint (a:=19316367360) (b:=19328409600) (c:=19334468912) (lo:=853364709) (mid:=853873700) (hi:=854129183) (u:=508991) (v:=255483) b1664_1792 b1792_1856 (c1664 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19322634240=853629673 :=
  positive_midpoint (a:=19316367360) (b:=19322634240) (c:=19328409600) (lo:=853364709) (mid:=853629673) (hi:=853873700) (u:=264964) (v:=244027) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19340574720=854386975 :=
  positive_midpoint (a:=19334468912) (b:=19340574720) (c:=19346841600) (lo:=854129183) (mid:=854386975) (hi:=854650964) (u:=257792) (v:=263989) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19377561600=855948184 :=
  positive_midpoint (a:=19346841600) (b:=19377561600) (c:=19409387520) (lo:=854650964) (mid:=855948184) (hi:=857291518) (u:=1297220) (v:=1343334) b1984_2304 b2304_2624 (c1984 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19365273600=855429698 :=
  positive_midpoint (a:=19346841600) (b:=19365273600) (c:=19377561600) (lo:=854650964) (mid:=855429698) (hi:=855948184) (u:=778734) (v:=518486) b1984_2176 b2176_2304 (c1984 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19359252480=855175221 :=
  positive_midpoint (a:=19346841600) (b:=19359252480) (c:=19365273600) (lo:=854650964) (mid:=855175221) (hi:=855429698) (u:=524257) (v:=254477) b1984_2112 b2112_2176 (c1984 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353231360=854920846 :=
  positive_midpoint (a:=19346841600) (b:=19353231360) (c:=19359252480) (lo:=854650964) (mid:=854920846) (hi:=855175221) (u:=269882) (v:=254375) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19371323081=855685056 :=
  positive_midpoint (a:=19365273600) (b:=19371323081) (c:=19377561600) (lo:=855429698) (mid:=855685056) (hi:=855948184) (u:=255358) (v:=263128) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19396239360=856736908 :=
  positive_midpoint (a:=19377561600) (b:=19396239360) (c:=19409387520) (lo:=855948184) (mid:=856736908) (hi:=857291518) (u:=788724) (v:=554610) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19390095360=856477274 :=
  positive_midpoint (a:=19377561600) (b:=19390095360) (c:=19396239360) (lo:=855948184) (mid:=856477274) (hi:=856736908) (u:=529090) (v:=259634) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19384074240=856222676 :=
  positive_midpoint (a:=19377561600) (b:=19384074240) (c:=19390095360) (lo:=855948184) (mid:=856222676) (hi:=856477274) (u:=274492) (v:=254598) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19403121187=857027224 :=
  positive_midpoint (a:=19396239360) (b:=19403121187) (c:=19409387520) (lo:=856736908) (mid:=857027224) (hi:=857291518) (u:=290316) (v:=264294) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19536322560=862649272 :=
  positive_midpoint (a:=19409387520) (b:=19536322560) (c:=19656990720) (lo:=857291518) (mid:=862649272) (hi:=867740741) (u:=5357754) (v:=5091469) b2624_3904 b3904_5127 (c2624 h0 h1) (c5127 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19473096943=859981512 :=
  positive_midpoint (a:=19409387520) (b:=19473096943) (c:=19536322560) (lo:=857291518) (mid:=859981512) (hi:=862649272) (u:=2689994) (v:=2667760) b2624_3264 b3264_3904 (c2624 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19441598411=858651862 :=
  positive_midpoint (a:=19409387520) (b:=19441598411) (c:=19473096943) (lo:=857291518) (mid:=858651862) (hi:=859981512) (u:=1360344) (v:=1329650) b2624_2944 b2944_3264 (c2624 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19428802560=858111701 :=
  positive_midpoint (a:=19409387520) (b:=19428802560) (c:=19441598411) (lo:=857291518) (mid:=858111701) (hi:=858651862) (u:=820183) (v:=540161) b2624_2816 b2816_2944 (c2624 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19422904320=857862573 :=
  positive_midpoint (a:=19409387520) (b:=19422904320) (c:=19428802560) (lo:=857291518) (mid:=857862573) (hi:=858111701) (u:=571055) (v:=249128) b2624_2752 b2752_2816 (c2624 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19416145920=857576785 :=
  positive_midpoint (a:=19409387520) (b:=19416145920) (c:=19422904320) (lo:=857291518) (mid:=857576785) (hi:=857862573) (u:=285267) (v:=285788) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19435192320=858381322 :=
  positive_midpoint (a:=19428802560) (b:=19435192320) (c:=19441598411) (lo:=858111701) (mid:=858381322) (hi:=858651862) (u:=269621) (v:=270540) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19460136960=859433923 :=
  positive_midpoint (a:=19441598411) (b:=19460136960) (c:=19473096943) (lo:=858651862) (mid:=859433923) (hi:=859981512) (u:=782061) (v:=547589) b2944_3136 b3136_3264 (c2944 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19453870080=859169654 :=
  positive_midpoint (a:=19441598411) (b:=19453870080) (c:=19460136960) (lo:=858651862) (mid:=859169654) (hi:=859433923) (u:=517792) (v:=264269) b2944_3072 b3072_3136 (c2944 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19447726080=858910465 :=
  positive_midpoint (a:=19441598411) (b:=19447726080) (c:=19453870080) (lo:=858651862) (mid:=858910465) (hi:=859169654) (u:=258603) (v:=259189) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19466526720=859704195 :=
  positive_midpoint (a:=19460136960) (b:=19466526720) (c:=19473096943) (lo:=859433923) (mid:=859704195) (hi:=859981512) (u:=270272) (v:=277317) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19504005120=861286113 :=
  positive_midpoint (a:=19473096943) (b:=19504005120) (c:=19536322560) (lo:=859981512) (mid:=861286113) (hi:=862649272) (u:=1304601) (v:=1363159) b3264_3584 b3584_3904 (c3264 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19491619579=860762955 :=
  positive_midpoint (a:=19473096943) (b:=19491619579) (c:=19504005120) (lo:=859981512) (mid:=860762955) (hi:=861286113) (u:=781443) (v:=523158) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19485573120=860507785 :=
  positive_midpoint (a:=19473096943) (b:=19485573120) (c:=19491619579) (lo:=859981512) (mid:=860507785) (hi:=860762955) (u:=526273) (v:=255170) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19479306240=860243566 :=
  positive_midpoint (a:=19473096943) (b:=19479306240) (c:=19485573120) (lo:=859981512) (mid:=860243566) (hi:=860507785) (u:=262054) (v:=264219) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19497615360=861016240 :=
  positive_midpoint (a:=19491619579) (b:=19497615360) (c:=19504005120) (lo:=860762955) (mid:=861016240) (hi:=861286113) (u:=253285) (v:=269873) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19523174400=862094659 :=
  positive_midpoint (a:=19504005120) (b:=19523174400) (c:=19536322560) (lo:=861286113) (mid:=862094659) (hi:=862649272) (u:=808546) (v:=554613) b3584_3776 b3776_3904 (c3584 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19516416000=861809422 :=
  positive_midpoint (a:=19504005120) (b:=19516416000) (c:=19523174400) (lo:=861286113) (mid:=861809422) (hi:=862094659) (u:=523309) (v:=285237) b3584_3712 b3712_3776 (c3584 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19509903360=861534688 :=
  positive_midpoint (a:=19504005120) (b:=19509903360) (c:=19516416000) (lo:=861286113) (mid:=861534688) (hi:=861809422) (u:=248575) (v:=274734) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19530055680=862384974 :=
  positive_midpoint (a:=19523174400) (b:=19530055680) (c:=19536322560) (lo:=862094659) (mid:=862384974) (hi:=862649272) (u:=290315) (v:=264298) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19599503741=865314147 :=
  positive_midpoint (a:=19536322560) (b:=19599503741) (c:=19656990720) (lo:=862649272) (mid:=865314147) (hi:=867740741) (u:=2664875) (v:=2426594) b3904_4544 b4544_5127 (c3904 h0 h1) (c5127 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19567411200=863960857 :=
  positive_midpoint (a:=19536322560) (b:=19567411200) (c:=19599503741) (lo:=862649272) (mid:=863960857) (hi:=865314147) (u:=1311585) (v:=1353290) b3904_4224 b4224_4544 (c3904 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19555123200=863442463 :=
  positive_midpoint (a:=19536322560) (b:=19555123200) (c:=19567411200) (lo:=862649272) (mid:=863442463) (hi:=863960857) (u:=793191) (v:=518394) b3904_4096 b4096_4224 (c3904 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19548979200=863183089 :=
  positive_midpoint (a:=19536322560) (b:=19548979200) (c:=19555123200) (lo:=862649272) (mid:=863183089) (hi:=863442463) (u:=533817) (v:=259374) b3904_4032 b4032_4096 (c3904 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19542712320=862918639 :=
  positive_midpoint (a:=19536322560) (b:=19542712320) (c:=19548979200) (lo:=862649272) (mid:=862918639) (hi:=863183089) (u:=269367) (v:=264450) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19561390080=863706439 :=
  positive_midpoint (a:=19555123200) (b:=19561390080) (c:=19567411200) (lo:=863442463) (mid:=863706439) (hi:=863960857) (u:=263976) (v:=254418) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19586681840=864773202 :=
  positive_midpoint (a:=19567411200) (b:=19586681840) (c:=19599503741) (lo:=863960857) (mid:=864773202) (hi:=865314147) (u:=812345) (v:=540945) b4224_4416 b4416_4544 (c4224 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19580559360=864515109 :=
  positive_midpoint (a:=19567411200) (b:=19580559360) (c:=19586681840) (lo:=863960857) (mid:=864515109) (hi:=864773202) (u:=554252) (v:=258093) b4224_4352 b4352_4416 (c4224 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19573800960=864230063 :=
  positive_midpoint (a:=19567411200) (b:=19573800960) (c:=19580559360) (lo:=863960857) (mid:=864230063) (hi:=864515109) (u:=269206) (v:=285046) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19593282639=865051872 :=
  positive_midpoint (a:=19586681840) (b:=19593282639) (c:=19599503741) (lo:=864773202) (mid:=865051872) (hi:=865314147) (u:=278670) (v:=262275) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19630571520=866625262 :=
  positive_midpoint (a:=19599503741) (b:=19630571520) (c:=19656990720) (lo:=865314147) (mid:=866625262) (hi:=867740741) (u:=1311115) (v:=1115479) b4544_4864 b4864_5127 (c4544 h0 h1) (c5127 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19618283520=866106810 :=
  positive_midpoint (a:=19599503741) (b:=19618283520) (c:=19630571520) (lo:=865314147) (mid:=866106810) (hi:=866625262) (u:=792663) (v:=518452) b4544_4736 b4736_4864 (c4544 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19612016640=865842422 :=
  positive_midpoint (a:=19599503741) (b:=19612016640) (c:=19618283520) (lo:=865314147) (mid:=865842422) (hi:=866106810) (u:=528275) (v:=264388) b4544_4672 b4672_4736 (c4544 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19605626880=865572660 :=
  positive_midpoint (a:=19599503741) (b:=19605626880) (c:=19612016640) (lo:=865314147) (mid:=865572660) (hi:=865842422) (u:=258513) (v:=269762) b4544_4608 b4608_4672 (c4544 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19624304640=866360814 :=
  positive_midpoint (a:=19618283520) (b:=19624304640) (c:=19630571520) (lo:=866106810) (mid:=866360814) (hi:=866625262) (u:=254004) (v:=264448) b4736_4800 b4800_4864 (c4736 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19649740800=867434504 :=
  positive_midpoint (a:=19630571520) (b:=19649740800) (c:=19656990720) (lo:=866625262) (mid:=867434504) (hi:=867740741) (u:=809242) (v:=306237) b4864_5056 b5056_5127 (c4864 h0 h1) (c5127 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19643625349=867176402 :=
  positive_midpoint (a:=19630571520) (b:=19643625349) (c:=19649740800) (lo:=866625262) (mid:=867176402) (hi:=867434504) (u:=551140) (v:=258102) b4864_4992 b4992_5056 (c4864 h0 h1) (c5056 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19637084160=866900554 :=
  positive_midpoint (a:=19630571520) (b:=19637084160) (c:=19643625349) (lo:=866625262) (mid:=866900554) (hi:=867176402) (u:=275292) (v:=275848) b4864_4928 b4928_4992 (c4864 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19656253440=867709472 :=
  positive_midpoint (a:=19649740800) (b:=19656253440) (c:=19656990720) (lo:=867434504) (mid:=867709472) (hi:=867740741) (u:=274968) (v:=31269) b5056_5120 b5120_5127 (c5056 h0 h1) (c5127 h0 h1) (by decide) (by decide)
end ConfirmedCensus19153674240To19656990720
