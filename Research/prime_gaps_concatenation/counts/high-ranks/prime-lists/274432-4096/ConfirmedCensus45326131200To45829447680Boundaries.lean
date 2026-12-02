module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus45326131200To45829447680Bounds0
import ConfirmedCensus45326131200To45829447680Bounds1
import ConfirmedCensus45326131200To45829447680Bounds10
import ConfirmedCensus45326131200To45829447680Bounds11
import ConfirmedCensus45326131200To45829447680Bounds12
import ConfirmedCensus45326131200To45829447680Bounds13
import ConfirmedCensus45326131200To45829447680Bounds14
import ConfirmedCensus45326131200To45829447680Bounds15
import ConfirmedCensus45326131200To45829447680Bounds16
import ConfirmedCensus45326131200To45829447680Bounds17
import ConfirmedCensus45326131200To45829447680Bounds18
import ConfirmedCensus45326131200To45829447680Bounds19
import ConfirmedCensus45326131200To45829447680Bounds2
import ConfirmedCensus45326131200To45829447680Bounds20
import ConfirmedCensus45326131200To45829447680Bounds21
import ConfirmedCensus45326131200To45829447680Bounds22
import ConfirmedCensus45326131200To45829447680Bounds23
import ConfirmedCensus45326131200To45829447680Bounds24
import ConfirmedCensus45326131200To45829447680Bounds25
import ConfirmedCensus45326131200To45829447680Bounds26
import ConfirmedCensus45326131200To45829447680Bounds27
import ConfirmedCensus45326131200To45829447680Bounds28
import ConfirmedCensus45326131200To45829447680Bounds29
import ConfirmedCensus45326131200To45829447680Bounds3
import ConfirmedCensus45326131200To45829447680Bounds30
import ConfirmedCensus45326131200To45829447680Bounds31
import ConfirmedCensus45326131200To45829447680Bounds32
import ConfirmedCensus45326131200To45829447680Bounds33
import ConfirmedCensus45326131200To45829447680Bounds34
import ConfirmedCensus45326131200To45829447680Bounds35
import ConfirmedCensus45326131200To45829447680Bounds36
import ConfirmedCensus45326131200To45829447680Bounds37
import ConfirmedCensus45326131200To45829447680Bounds38
import ConfirmedCensus45326131200To45829447680Bounds39
import ConfirmedCensus45326131200To45829447680Bounds4
import ConfirmedCensus45326131200To45829447680Bounds40
import ConfirmedCensus45326131200To45829447680Bounds41
import ConfirmedCensus45326131200To45829447680Bounds42
import ConfirmedCensus45326131200To45829447680Bounds43
import ConfirmedCensus45326131200To45829447680Bounds44
import ConfirmedCensus45326131200To45829447680Bounds45
import ConfirmedCensus45326131200To45829447680Bounds46
import ConfirmedCensus45326131200To45829447680Bounds47
import ConfirmedCensus45326131200To45829447680Bounds48
import ConfirmedCensus45326131200To45829447680Bounds49
import ConfirmedCensus45326131200To45829447680Bounds5
import ConfirmedCensus45326131200To45829447680Bounds50
import ConfirmedCensus45326131200To45829447680Bounds51
import ConfirmedCensus45326131200To45829447680Bounds52
import ConfirmedCensus45326131200To45829447680Bounds53
import ConfirmedCensus45326131200To45829447680Bounds54
import ConfirmedCensus45326131200To45829447680Bounds55
import ConfirmedCensus45326131200To45829447680Bounds56
import ConfirmedCensus45326131200To45829447680Bounds57
import ConfirmedCensus45326131200To45829447680Bounds58
import ConfirmedCensus45326131200To45829447680Bounds59
import ConfirmedCensus45326131200To45829447680Bounds6
import ConfirmedCensus45326131200To45829447680Bounds60
import ConfirmedCensus45326131200To45829447680Bounds61
import ConfirmedCensus45326131200To45829447680Bounds62
import ConfirmedCensus45326131200To45829447680Bounds63
import ConfirmedCensus45326131200To45829447680Bounds64
import ConfirmedCensus45326131200To45829447680Bounds65
import ConfirmedCensus45326131200To45829447680Bounds66
import ConfirmedCensus45326131200To45829447680Bounds67
import ConfirmedCensus45326131200To45829447680Bounds7
import ConfirmedCensus45326131200To45829447680Bounds8
import ConfirmedCensus45326131200To45829447680Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus45326131200To45829447680
theorem b0_128 : Nat.count Nat.Prime 45326131200+611125 ≤ Nat.count Nat.Prime 45341122560 :=
  join_positive_delta (a:=45326131200) (b:=45333749760) (c:=45341122560) (u:=310806) (v:=300319) (w:=611125) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 45326131200+916708 ≤ Nat.count Nat.Prime 45348618240 :=
  join_positive_delta (a:=45326131200) (b:=45341122560) (c:=45348618240) (u:=611125) (v:=305583) (w:=916708) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 45348618240+615904 ≤ Nat.count Nat.Prime 45363732480 :=
  join_positive_delta (a:=45348618240) (b:=45356236800) (c:=45363732480) (u:=310495) (v:=305409) (w:=615904) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 45326131200+1532612 ≤ Nat.count Nat.Prime 45363732480 :=
  join_positive_delta (a:=45326131200) (b:=45348618240) (c:=45363732480) (u:=916708) (v:=615904) (w:=1532612) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 45363732480+606393 ≤ Nat.count Nat.Prime 45378600960 :=
  join_positive_delta (a:=45363732480) (b:=45371351040) (c:=45378600960) (u:=310405) (v:=295988) (w:=606393) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 45378600960+605599 ≤ Nat.count Nat.Prime 45393469440 :=
  join_positive_delta (a:=45378600960) (b:=45385973760) (c:=45393469440) (u:=300241) (v:=305358) (w:=605599) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 45363732480+1211992 ≤ Nat.count Nat.Prime 45393469440 :=
  join_positive_delta (a:=45363732480) (b:=45378600960) (c:=45393469440) (u:=606393) (v:=605599) (w:=1211992) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 45326131200+2744604 ≤ Nat.count Nat.Prime 45393469440 :=
  join_positive_delta (a:=45326131200) (b:=45363732480) (c:=45393469440) (u:=1532612) (v:=1211992) (w:=2744604) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 45393469440+626416 ≤ Nat.count Nat.Prime 45408829440 :=
  join_positive_delta (a:=45393469440) (b:=45401088000) (c:=45408829440) (u:=310504) (v:=315912) (w:=626416) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 45408829440+609860 ≤ Nat.count Nat.Prime 45423820800 :=
  join_positive_delta (a:=45408829440) (b:=45416448000) (c:=45423820800) (u:=309774) (v:=300086) (w:=609860) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 45393469440+1236276 ≤ Nat.count Nat.Prime 45423820800 :=
  join_positive_delta (a:=45393469440) (b:=45408829440) (c:=45423820800) (u:=626416) (v:=609860) (w:=1236276) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 45423820800+626205 ≤ Nat.count Nat.Prime 45439180800 :=
  join_positive_delta (a:=45423820800) (b:=45431316480) (c:=45439180800) (u:=305435) (v:=320770) (w:=626205) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 45439180800+610272 ≤ Nat.count Nat.Prime 45454172160 :=
  join_positive_delta (a:=45439180800) (b:=45446799360) (c:=45454172160) (u:=310003) (v:=300269) (w:=610272) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 45423820800+1236477 ≤ Nat.count Nat.Prime 45454172160 :=
  join_positive_delta (a:=45423820800) (b:=45439180800) (c:=45454172160) (u:=626205) (v:=610272) (w:=1236477) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 45393469440+2472753 ≤ Nat.count Nat.Prime 45454172160 :=
  join_positive_delta (a:=45393469440) (b:=45423820800) (c:=45454172160) (u:=1236276) (v:=1236477) (w:=2472753) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 45326131200+5217357 ≤ Nat.count Nat.Prime 45454172160 :=
  join_positive_delta (a:=45326131200) (b:=45393469440) (c:=45454172160) (u:=2744604) (v:=2472753) (w:=5217357) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 45454172160+595172 ≤ Nat.count Nat.Prime 45468794880 :=
  join_positive_delta (a:=45454172160) (b:=45461544960) (c:=45468794880) (u:=300075) (v:=295097) (w:=595172) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 45454172160+900897 ≤ Nat.count Nat.Prime 45476290560 :=
  join_positive_delta (a:=45454172160) (b:=45468794880) (c:=45476290560) (u:=595172) (v:=305725) (w:=900897) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 45476290560+604921 ≤ Nat.count Nat.Prime 45491145149 :=
  join_positive_delta (a:=45476290560) (b:=45483786240) (c:=45491145149) (u:=305281) (v:=299640) (w:=604921) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 45454172160+1505818 ≤ Nat.count Nat.Prime 45491145149 :=
  join_positive_delta (a:=45454172160) (b:=45476290560) (c:=45491145149) (u:=900897) (v:=604921) (w:=1505818) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 45491145149+596619 ≤ Nat.count Nat.Prime 45505781760 :=
  join_positive_delta (a:=45491145149) (b:=45498531840) (c:=45505781760) (u:=301056) (v:=295563) (w:=596619) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 45505781760+606150 ≤ Nat.count Nat.Prime 45520650240 :=
  join_positive_delta (a:=45505781760) (b:=45513154560) (c:=45520650240) (u:=300485) (v:=305665) (w:=606150) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 45491145149+1202769 ≤ Nat.count Nat.Prime 45520650240 :=
  join_positive_delta (a:=45491145149) (b:=45505781760) (c:=45520650240) (u:=596619) (v:=606150) (w:=1202769) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 45454172160+2708587 ≤ Nat.count Nat.Prime 45520650240 :=
  join_positive_delta (a:=45454172160) (b:=45491145149) (c:=45520650240) (u:=1505818) (v:=1202769) (w:=2708587) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 45520650240+605660 ≤ Nat.count Nat.Prime 45535518720 :=
  join_positive_delta (a:=45520650240) (b:=45528023040) (c:=45535518720) (u:=300122) (v:=305538) (w:=605660) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 45535518720+616093 ≤ Nat.count Nat.Prime 45550632960 :=
  join_positive_delta (a:=45535518720) (b:=45542891520) (c:=45550632960) (u:=300409) (v:=315684) (w:=616093) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 45520650240+1221753 ≤ Nat.count Nat.Prime 45550632960 :=
  join_positive_delta (a:=45520650240) (b:=45535518720) (c:=45550632960) (u:=605660) (v:=616093) (w:=1221753) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 45550632960+606506 ≤ Nat.count Nat.Prime 45565501440 :=
  join_positive_delta (a:=45550632960) (b:=45557882880) (c:=45565501440) (u:=295812) (v:=310694) (w:=606506) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 45565501440+610350 ≤ Nat.count Nat.Prime 45580492800 :=
  join_positive_delta (a:=45565501440) (b:=45572874240) (c:=45580492800) (u:=300720) (v:=309630) (w:=610350) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 45550632960+1216856 ≤ Nat.count Nat.Prime 45580492800 :=
  join_positive_delta (a:=45550632960) (b:=45565501440) (c:=45580492800) (u:=606506) (v:=610350) (w:=1216856) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 45520650240+2438609 ≤ Nat.count Nat.Prime 45580492800 :=
  join_positive_delta (a:=45520650240) (b:=45550632960) (c:=45580492800) (u:=1221753) (v:=1216856) (w:=2438609) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 45454172160+5147196 ≤ Nat.count Nat.Prime 45580492800 :=
  join_positive_delta (a:=45454172160) (b:=45520650240) (c:=45580492800) (u:=2708587) (v:=2438609) (w:=5147196) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 45326131200+10364553 ≤ Nat.count Nat.Prime 45580492800 :=
  join_positive_delta (a:=45326131200) (b:=45454172160) (c:=45580492800) (u:=5217357) (v:=5147196) (w:=10364553) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 45580492800+615648 ≤ Nat.count Nat.Prime 45595607040 :=
  join_positive_delta (a:=45580492800) (b:=45587865600) (c:=45595607040) (u:=300164) (v:=315484) (w:=615648) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 45580492800+915990 ≤ Nat.count Nat.Prime 45602979840 :=
  join_positive_delta (a:=45580492800) (b:=45595607040) (c:=45602979840) (u:=615648) (v:=300342) (w:=915990) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 45602979840+616087 ≤ Nat.count Nat.Prime 45618094080 :=
  join_positive_delta (a:=45602979840) (b:=45610475520) (c:=45618094080) (u:=305293) (v:=310794) (w:=616087) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 45580492800+1532077 ≤ Nat.count Nat.Prime 45618094080 :=
  join_positive_delta (a:=45580492800) (b:=45602979840) (c:=45618094080) (u:=915990) (v:=616087) (w:=1532077) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 45618094080+625978 ≤ Nat.count Nat.Prime 45633454080 :=
  join_positive_delta (a:=45618094080) (b:=45625835520) (c:=45633454080) (u:=315715) (v:=310263) (w:=625978) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 45633454080+606157 ≤ Nat.count Nat.Prime 45648322560 :=
  join_positive_delta (a:=45633454080) (b:=45640949760) (c:=45648322560) (u:=305650) (v:=300507) (w:=606157) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 45618094080+1232135 ≤ Nat.count Nat.Prime 45648322560 :=
  join_positive_delta (a:=45618094080) (b:=45633454080) (c:=45648322560) (u:=625978) (v:=606157) (w:=1232135) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 45580492800+2764212 ≤ Nat.count Nat.Prime 45648322560 :=
  join_positive_delta (a:=45580492800) (b:=45618094080) (c:=45648322560) (u:=1532077) (v:=1232135) (w:=2764212) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 45648322560+605712 ≤ Nat.count Nat.Prime 45663191040 :=
  join_positive_delta (a:=45648322560) (b:=45655695360) (c:=45663191040) (u:=300362) (v:=305350) (w:=605712) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 45663191040+600610 ≤ Nat.count Nat.Prime 45677936640 :=
  join_positive_delta (a:=45663191040) (b:=45670318080) (c:=45677936640) (u:=290064) (v:=310546) (w:=600610) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 45648322560+1206322 ≤ Nat.count Nat.Prime 45677936640 :=
  join_positive_delta (a:=45648322560) (b:=45663191040) (c:=45677936640) (u:=605712) (v:=600610) (w:=1206322) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 45677936640+621422 ≤ Nat.count Nat.Prime 45693173760 :=
  join_positive_delta (a:=45677936640) (b:=45685673430) (c:=45693173760) (u:=315655) (v:=305767) (w:=621422) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 45693173760+600642 ≤ Nat.count Nat.Prime 45707919360 :=
  join_positive_delta (a:=45693173760) (b:=45700423680) (c:=45707919360) (u:=295354) (v:=305288) (w:=600642) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 45677936640+1222064 ≤ Nat.count Nat.Prime 45707919360 :=
  join_positive_delta (a:=45677936640) (b:=45693173760) (c:=45707919360) (u:=621422) (v:=600642) (w:=1222064) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 45648322560+2428386 ≤ Nat.count Nat.Prime 45707919360 :=
  join_positive_delta (a:=45648322560) (b:=45677936640) (c:=45707919360) (u:=1206322) (v:=1222064) (w:=2428386) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 45580492800+5192598 ≤ Nat.count Nat.Prime 45707919360 :=
  join_positive_delta (a:=45580492800) (b:=45648322560) (c:=45707919360) (u:=2764212) (v:=2428386) (w:=5192598) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 45707919360+605490 ≤ Nat.count Nat.Prime 45722787840 :=
  join_positive_delta (a:=45707919360) (b:=45715537920) (c:=45722787840) (u:=310395) (v:=295095) (w:=605490) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 45707919360+916090 ≤ Nat.count Nat.Prime 45730406400 :=
  join_positive_delta (a:=45707919360) (b:=45722787840) (c:=45730406400) (u:=605490) (v:=310600) (w:=916090) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 45730406400+605598 ≤ Nat.count Nat.Prime 45745274880 :=
  join_positive_delta (a:=45730406400) (b:=45737902080) (c:=45745274880) (u:=305763) (v:=299835) (w:=605598) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 45707919360+1521688 ≤ Nat.count Nat.Prime 45745274880 :=
  join_positive_delta (a:=45707919360) (b:=45730406400) (c:=45745274880) (u:=916090) (v:=605598) (w:=1521688) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 45745274880+611056 ≤ Nat.count Nat.Prime 45760266240 :=
  join_positive_delta (a:=45745274880) (b:=45752770560) (c:=45760266240) (u:=305552) (v:=305504) (w:=611056) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 45760266240+607363 ≤ Nat.count Nat.Prime 45775179783 :=
  join_positive_delta (a:=45760266240) (b:=45767639040) (c:=45775179783) (u:=299989) (v:=307374) (w:=607363) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 45745274880+1218419 ≤ Nat.count Nat.Prime 45775179783 :=
  join_positive_delta (a:=45745274880) (b:=45760266240) (c:=45775179783) (u:=611056) (v:=607363) (w:=1218419) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 45707919360+2740107 ≤ Nat.count Nat.Prime 45775179783 :=
  join_positive_delta (a:=45707919360) (b:=45745274880) (c:=45775179783) (u:=1521688) (v:=1218419) (w:=2740107) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 45775179783+598912 ≤ Nat.count Nat.Prime 45789880320 :=
  join_positive_delta (a:=45775179783) (b:=45782630400) (c:=45789880320) (u:=303413) (v:=295499) (w:=598912) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 45789880320+621390 ≤ Nat.count Nat.Prime 45805117440 :=
  join_positive_delta (a:=45789880320) (b:=45797253120) (c:=45805117440) (u:=300521) (v:=320869) (w:=621390) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 45775179783+1220302 ≤ Nat.count Nat.Prime 45805117440 :=
  join_positive_delta (a:=45775179783) (b:=45789880320) (c:=45805117440) (u:=598912) (v:=621390) (w:=1220302) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 45805117440+625989 ≤ Nat.count Nat.Prime 45820477440 :=
  join_positive_delta (a:=45805117440) (b:=45812858880) (c:=45820477440) (u:=315821) (v:=310168) (w:=625989) b4096_4160 b4160_4224 (by decide)
theorem b4224_4300 : Nat.count Nat.Prime 45820477440+365302 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45820477440) (b:=45827973120) (c:=45829447680) (u:=305117) (v:=60185) (w:=365302) b4224_4288 b4288_4300 (by decide)
theorem b4096_4300 : Nat.count Nat.Prime 45805117440+991291 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45805117440) (b:=45820477440) (c:=45829447680) (u:=625989) (v:=365302) (w:=991291) b4096_4224 b4224_4300 (by decide)
theorem b3840_4300 : Nat.count Nat.Prime 45775179783+2211593 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45775179783) (b:=45805117440) (c:=45829447680) (u:=1220302) (v:=991291) (w:=2211593) b3840_4096 b4096_4300 (by decide)
theorem b3264_4300 : Nat.count Nat.Prime 45707919360+4951700 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45707919360) (b:=45775179783) (c:=45829447680) (u:=2740107) (v:=2211593) (w:=4951700) b3264_3840 b3840_4300 (by decide)
theorem b2176_4300 : Nat.count Nat.Prime 45580492800+10144298 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45580492800) (b:=45707919360) (c:=45829447680) (u:=5192598) (v:=4951700) (w:=10144298) b2176_3264 b3264_4300 (by decide)
theorem b0_4300 : Nat.count Nat.Prime 45326131200+20508851 ≤ Nat.count Nat.Prime 45829447680 :=
  join_positive_delta (a:=45326131200) (b:=45580492800) (c:=45829447680) (u:=10364553) (v:=10144298) (w:=20508851) b0_2176 b2176_4300 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45326131200=1929562516 := h0
theorem c4300 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45829447680=1950071367 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45580492800=1939927069 :=
  positive_midpoint (a:=45326131200) (b:=45580492800) (c:=45829447680) (lo:=1929562516) (mid:=1939927069) (hi:=1950071367) (u:=10364553) (v:=10144298) b0_2176 b2176_4300 (c0 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45454172160=1934779873 :=
  positive_midpoint (a:=45326131200) (b:=45454172160) (c:=45580492800) (lo:=1929562516) (mid:=1934779873) (hi:=1939927069) (u:=5217357) (v:=5147196) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45393469440=1932307120 :=
  positive_midpoint (a:=45326131200) (b:=45393469440) (c:=45454172160) (lo:=1929562516) (mid:=1932307120) (hi:=1934779873) (u:=2744604) (v:=2472753) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45363732480=1931095128 :=
  positive_midpoint (a:=45326131200) (b:=45363732480) (c:=45393469440) (lo:=1929562516) (mid:=1931095128) (hi:=1932307120) (u:=1532612) (v:=1211992) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45348618240=1930479224 :=
  positive_midpoint (a:=45326131200) (b:=45348618240) (c:=45363732480) (lo:=1929562516) (mid:=1930479224) (hi:=1931095128) (u:=916708) (v:=615904) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45341122560=1930173641 :=
  positive_midpoint (a:=45326131200) (b:=45341122560) (c:=45348618240) (lo:=1929562516) (mid:=1930173641) (hi:=1930479224) (u:=611125) (v:=305583) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45333749760=1929873322 :=
  positive_midpoint (a:=45326131200) (b:=45333749760) (c:=45341122560) (lo:=1929562516) (mid:=1929873322) (hi:=1930173641) (u:=310806) (v:=300319) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45356236800=1930789719 :=
  positive_midpoint (a:=45348618240) (b:=45356236800) (c:=45363732480) (lo:=1930479224) (mid:=1930789719) (hi:=1931095128) (u:=310495) (v:=305409) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45378600960=1931701521 :=
  positive_midpoint (a:=45363732480) (b:=45378600960) (c:=45393469440) (lo:=1931095128) (mid:=1931701521) (hi:=1932307120) (u:=606393) (v:=605599) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45371351040=1931405533 :=
  positive_midpoint (a:=45363732480) (b:=45371351040) (c:=45378600960) (lo:=1931095128) (mid:=1931405533) (hi:=1931701521) (u:=310405) (v:=295988) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45385973760=1932001762 :=
  positive_midpoint (a:=45378600960) (b:=45385973760) (c:=45393469440) (lo:=1931701521) (mid:=1932001762) (hi:=1932307120) (u:=300241) (v:=305358) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45423820800=1933543396 :=
  positive_midpoint (a:=45393469440) (b:=45423820800) (c:=45454172160) (lo:=1932307120) (mid:=1933543396) (hi:=1934779873) (u:=1236276) (v:=1236477) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45408829440=1932933536 :=
  positive_midpoint (a:=45393469440) (b:=45408829440) (c:=45423820800) (lo:=1932307120) (mid:=1932933536) (hi:=1933543396) (u:=626416) (v:=609860) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45401088000=1932617624 :=
  positive_midpoint (a:=45393469440) (b:=45401088000) (c:=45408829440) (lo:=1932307120) (mid:=1932617624) (hi:=1932933536) (u:=310504) (v:=315912) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45416448000=1933243310 :=
  positive_midpoint (a:=45408829440) (b:=45416448000) (c:=45423820800) (lo:=1932933536) (mid:=1933243310) (hi:=1933543396) (u:=309774) (v:=300086) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45439180800=1934169601 :=
  positive_midpoint (a:=45423820800) (b:=45439180800) (c:=45454172160) (lo:=1933543396) (mid:=1934169601) (hi:=1934779873) (u:=626205) (v:=610272) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45431316480=1933848831 :=
  positive_midpoint (a:=45423820800) (b:=45431316480) (c:=45439180800) (lo:=1933543396) (mid:=1933848831) (hi:=1934169601) (u:=305435) (v:=320770) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45446799360=1934479604 :=
  positive_midpoint (a:=45439180800) (b:=45446799360) (c:=45454172160) (lo:=1934169601) (mid:=1934479604) (hi:=1934779873) (u:=310003) (v:=300269) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45520650240=1937488460 :=
  positive_midpoint (a:=45454172160) (b:=45520650240) (c:=45580492800) (lo:=1934779873) (mid:=1937488460) (hi:=1939927069) (u:=2708587) (v:=2438609) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45491145149=1936285691 :=
  positive_midpoint (a:=45454172160) (b:=45491145149) (c:=45520650240) (lo:=1934779873) (mid:=1936285691) (hi:=1937488460) (u:=1505818) (v:=1202769) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45476290560=1935680770 :=
  positive_midpoint (a:=45454172160) (b:=45476290560) (c:=45491145149) (lo:=1934779873) (mid:=1935680770) (hi:=1936285691) (u:=900897) (v:=604921) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45468794880=1935375045 :=
  positive_midpoint (a:=45454172160) (b:=45468794880) (c:=45476290560) (lo:=1934779873) (mid:=1935375045) (hi:=1935680770) (u:=595172) (v:=305725) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45461544960=1935079948 :=
  positive_midpoint (a:=45454172160) (b:=45461544960) (c:=45468794880) (lo:=1934779873) (mid:=1935079948) (hi:=1935375045) (u:=300075) (v:=295097) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45483786240=1935986051 :=
  positive_midpoint (a:=45476290560) (b:=45483786240) (c:=45491145149) (lo:=1935680770) (mid:=1935986051) (hi:=1936285691) (u:=305281) (v:=299640) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45505781760=1936882310 :=
  positive_midpoint (a:=45491145149) (b:=45505781760) (c:=45520650240) (lo:=1936285691) (mid:=1936882310) (hi:=1937488460) (u:=596619) (v:=606150) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45498531840=1936586747 :=
  positive_midpoint (a:=45491145149) (b:=45498531840) (c:=45505781760) (lo:=1936285691) (mid:=1936586747) (hi:=1936882310) (u:=301056) (v:=295563) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45513154560=1937182795 :=
  positive_midpoint (a:=45505781760) (b:=45513154560) (c:=45520650240) (lo:=1936882310) (mid:=1937182795) (hi:=1937488460) (u:=300485) (v:=305665) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45550632960=1938710213 :=
  positive_midpoint (a:=45520650240) (b:=45550632960) (c:=45580492800) (lo:=1937488460) (mid:=1938710213) (hi:=1939927069) (u:=1221753) (v:=1216856) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45535518720=1938094120 :=
  positive_midpoint (a:=45520650240) (b:=45535518720) (c:=45550632960) (lo:=1937488460) (mid:=1938094120) (hi:=1938710213) (u:=605660) (v:=616093) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45528023040=1937788582 :=
  positive_midpoint (a:=45520650240) (b:=45528023040) (c:=45535518720) (lo:=1937488460) (mid:=1937788582) (hi:=1938094120) (u:=300122) (v:=305538) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45542891520=1938394529 :=
  positive_midpoint (a:=45535518720) (b:=45542891520) (c:=45550632960) (lo:=1938094120) (mid:=1938394529) (hi:=1938710213) (u:=300409) (v:=315684) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45565501440=1939316719 :=
  positive_midpoint (a:=45550632960) (b:=45565501440) (c:=45580492800) (lo:=1938710213) (mid:=1939316719) (hi:=1939927069) (u:=606506) (v:=610350) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45557882880=1939006025 :=
  positive_midpoint (a:=45550632960) (b:=45557882880) (c:=45565501440) (lo:=1938710213) (mid:=1939006025) (hi:=1939316719) (u:=295812) (v:=310694) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45572874240=1939617439 :=
  positive_midpoint (a:=45565501440) (b:=45572874240) (c:=45580492800) (lo:=1939316719) (mid:=1939617439) (hi:=1939927069) (u:=300720) (v:=309630) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45707919360=1945119667 :=
  positive_midpoint (a:=45580492800) (b:=45707919360) (c:=45829447680) (lo:=1939927069) (mid:=1945119667) (hi:=1950071367) (u:=5192598) (v:=4951700) b2176_3264 b3264_4300 (c2176 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45648322560=1942691281 :=
  positive_midpoint (a:=45580492800) (b:=45648322560) (c:=45707919360) (lo:=1939927069) (mid:=1942691281) (hi:=1945119667) (u:=2764212) (v:=2428386) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45618094080=1941459146 :=
  positive_midpoint (a:=45580492800) (b:=45618094080) (c:=45648322560) (lo:=1939927069) (mid:=1941459146) (hi:=1942691281) (u:=1532077) (v:=1232135) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45602979840=1940843059 :=
  positive_midpoint (a:=45580492800) (b:=45602979840) (c:=45618094080) (lo:=1939927069) (mid:=1940843059) (hi:=1941459146) (u:=915990) (v:=616087) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45595607040=1940542717 :=
  positive_midpoint (a:=45580492800) (b:=45595607040) (c:=45602979840) (lo:=1939927069) (mid:=1940542717) (hi:=1940843059) (u:=615648) (v:=300342) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45587865600=1940227233 :=
  positive_midpoint (a:=45580492800) (b:=45587865600) (c:=45595607040) (lo:=1939927069) (mid:=1940227233) (hi:=1940542717) (u:=300164) (v:=315484) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45610475520=1941148352 :=
  positive_midpoint (a:=45602979840) (b:=45610475520) (c:=45618094080) (lo:=1940843059) (mid:=1941148352) (hi:=1941459146) (u:=305293) (v:=310794) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45633454080=1942085124 :=
  positive_midpoint (a:=45618094080) (b:=45633454080) (c:=45648322560) (lo:=1941459146) (mid:=1942085124) (hi:=1942691281) (u:=625978) (v:=606157) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45625835520=1941774861 :=
  positive_midpoint (a:=45618094080) (b:=45625835520) (c:=45633454080) (lo:=1941459146) (mid:=1941774861) (hi:=1942085124) (u:=315715) (v:=310263) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45640949760=1942390774 :=
  positive_midpoint (a:=45633454080) (b:=45640949760) (c:=45648322560) (lo:=1942085124) (mid:=1942390774) (hi:=1942691281) (u:=305650) (v:=300507) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45677936640=1943897603 :=
  positive_midpoint (a:=45648322560) (b:=45677936640) (c:=45707919360) (lo:=1942691281) (mid:=1943897603) (hi:=1945119667) (u:=1206322) (v:=1222064) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45663191040=1943296993 :=
  positive_midpoint (a:=45648322560) (b:=45663191040) (c:=45677936640) (lo:=1942691281) (mid:=1943296993) (hi:=1943897603) (u:=605712) (v:=600610) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45655695360=1942991643 :=
  positive_midpoint (a:=45648322560) (b:=45655695360) (c:=45663191040) (lo:=1942691281) (mid:=1942991643) (hi:=1943296993) (u:=300362) (v:=305350) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45670318080=1943587057 :=
  positive_midpoint (a:=45663191040) (b:=45670318080) (c:=45677936640) (lo:=1943296993) (mid:=1943587057) (hi:=1943897603) (u:=290064) (v:=310546) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45693173760=1944519025 :=
  positive_midpoint (a:=45677936640) (b:=45693173760) (c:=45707919360) (lo:=1943897603) (mid:=1944519025) (hi:=1945119667) (u:=621422) (v:=600642) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45685673430=1944213258 :=
  positive_midpoint (a:=45677936640) (b:=45685673430) (c:=45693173760) (lo:=1943897603) (mid:=1944213258) (hi:=1944519025) (u:=315655) (v:=305767) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45700423680=1944814379 :=
  positive_midpoint (a:=45693173760) (b:=45700423680) (c:=45707919360) (lo:=1944519025) (mid:=1944814379) (hi:=1945119667) (u:=295354) (v:=305288) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45775179783=1947859774 :=
  positive_midpoint (a:=45707919360) (b:=45775179783) (c:=45829447680) (lo:=1945119667) (mid:=1947859774) (hi:=1950071367) (u:=2740107) (v:=2211593) b3264_3840 b3840_4300 (c3264 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45745274880=1946641355 :=
  positive_midpoint (a:=45707919360) (b:=45745274880) (c:=45775179783) (lo:=1945119667) (mid:=1946641355) (hi:=1947859774) (u:=1521688) (v:=1218419) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45730406400=1946035757 :=
  positive_midpoint (a:=45707919360) (b:=45730406400) (c:=45745274880) (lo:=1945119667) (mid:=1946035757) (hi:=1946641355) (u:=916090) (v:=605598) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45722787840=1945725157 :=
  positive_midpoint (a:=45707919360) (b:=45722787840) (c:=45730406400) (lo:=1945119667) (mid:=1945725157) (hi:=1946035757) (u:=605490) (v:=310600) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45715537920=1945430062 :=
  positive_midpoint (a:=45707919360) (b:=45715537920) (c:=45722787840) (lo:=1945119667) (mid:=1945430062) (hi:=1945725157) (u:=310395) (v:=295095) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45737902080=1946341520 :=
  positive_midpoint (a:=45730406400) (b:=45737902080) (c:=45745274880) (lo:=1946035757) (mid:=1946341520) (hi:=1946641355) (u:=305763) (v:=299835) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45760266240=1947252411 :=
  positive_midpoint (a:=45745274880) (b:=45760266240) (c:=45775179783) (lo:=1946641355) (mid:=1947252411) (hi:=1947859774) (u:=611056) (v:=607363) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45752770560=1946946907 :=
  positive_midpoint (a:=45745274880) (b:=45752770560) (c:=45760266240) (lo:=1946641355) (mid:=1946946907) (hi:=1947252411) (u:=305552) (v:=305504) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45767639040=1947552400 :=
  positive_midpoint (a:=45760266240) (b:=45767639040) (c:=45775179783) (lo:=1947252411) (mid:=1947552400) (hi:=1947859774) (u:=299989) (v:=307374) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45805117440=1949080076 :=
  positive_midpoint (a:=45775179783) (b:=45805117440) (c:=45829447680) (lo:=1947859774) (mid:=1949080076) (hi:=1950071367) (u:=1220302) (v:=991291) b3840_4096 b4096_4300 (c3840 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45789880320=1948458686 :=
  positive_midpoint (a:=45775179783) (b:=45789880320) (c:=45805117440) (lo:=1947859774) (mid:=1948458686) (hi:=1949080076) (u:=598912) (v:=621390) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45782630400=1948163187 :=
  positive_midpoint (a:=45775179783) (b:=45782630400) (c:=45789880320) (lo:=1947859774) (mid:=1948163187) (hi:=1948458686) (u:=303413) (v:=295499) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45797253120=1948759207 :=
  positive_midpoint (a:=45789880320) (b:=45797253120) (c:=45805117440) (lo:=1948458686) (mid:=1948759207) (hi:=1949080076) (u:=300521) (v:=320869) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45820477440=1949706065 :=
  positive_midpoint (a:=45805117440) (b:=45820477440) (c:=45829447680) (lo:=1949080076) (mid:=1949706065) (hi:=1950071367) (u:=625989) (v:=365302) b4096_4224 b4224_4300 (c4096 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45812858880=1949395897 :=
  positive_midpoint (a:=45805117440) (b:=45812858880) (c:=45820477440) (lo:=1949080076) (mid:=1949395897) (hi:=1949706065) (u:=315821) (v:=310168) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 45326131200=1929562516) (h1 : Nat.count Nat.Prime 45829447680=1950071367) : Nat.count Nat.Prime 45827973120=1950011182 :=
  positive_midpoint (a:=45820477440) (b:=45827973120) (c:=45829447680) (lo:=1949706065) (mid:=1950011182) (hi:=1950071367) (u:=305117) (v:=60185) b4224_4288 b4288_4300 (c4224 h0 h1) (c4300 h0 h1) (by decide) (by decide)
end ConfirmedCensus45326131200To45829447680
