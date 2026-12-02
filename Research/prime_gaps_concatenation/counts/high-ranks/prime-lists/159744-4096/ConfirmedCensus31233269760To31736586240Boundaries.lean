module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31233269760To31736586240Bounds0
import ConfirmedCensus31233269760To31736586240Bounds1
import ConfirmedCensus31233269760To31736586240Bounds10
import ConfirmedCensus31233269760To31736586240Bounds11
import ConfirmedCensus31233269760To31736586240Bounds12
import ConfirmedCensus31233269760To31736586240Bounds13
import ConfirmedCensus31233269760To31736586240Bounds14
import ConfirmedCensus31233269760To31736586240Bounds15
import ConfirmedCensus31233269760To31736586240Bounds16
import ConfirmedCensus31233269760To31736586240Bounds17
import ConfirmedCensus31233269760To31736586240Bounds18
import ConfirmedCensus31233269760To31736586240Bounds19
import ConfirmedCensus31233269760To31736586240Bounds2
import ConfirmedCensus31233269760To31736586240Bounds20
import ConfirmedCensus31233269760To31736586240Bounds21
import ConfirmedCensus31233269760To31736586240Bounds22
import ConfirmedCensus31233269760To31736586240Bounds23
import ConfirmedCensus31233269760To31736586240Bounds24
import ConfirmedCensus31233269760To31736586240Bounds25
import ConfirmedCensus31233269760To31736586240Bounds26
import ConfirmedCensus31233269760To31736586240Bounds27
import ConfirmedCensus31233269760To31736586240Bounds28
import ConfirmedCensus31233269760To31736586240Bounds29
import ConfirmedCensus31233269760To31736586240Bounds3
import ConfirmedCensus31233269760To31736586240Bounds30
import ConfirmedCensus31233269760To31736586240Bounds31
import ConfirmedCensus31233269760To31736586240Bounds32
import ConfirmedCensus31233269760To31736586240Bounds33
import ConfirmedCensus31233269760To31736586240Bounds34
import ConfirmedCensus31233269760To31736586240Bounds35
import ConfirmedCensus31233269760To31736586240Bounds36
import ConfirmedCensus31233269760To31736586240Bounds37
import ConfirmedCensus31233269760To31736586240Bounds38
import ConfirmedCensus31233269760To31736586240Bounds39
import ConfirmedCensus31233269760To31736586240Bounds4
import ConfirmedCensus31233269760To31736586240Bounds40
import ConfirmedCensus31233269760To31736586240Bounds41
import ConfirmedCensus31233269760To31736586240Bounds42
import ConfirmedCensus31233269760To31736586240Bounds43
import ConfirmedCensus31233269760To31736586240Bounds44
import ConfirmedCensus31233269760To31736586240Bounds45
import ConfirmedCensus31233269760To31736586240Bounds46
import ConfirmedCensus31233269760To31736586240Bounds47
import ConfirmedCensus31233269760To31736586240Bounds48
import ConfirmedCensus31233269760To31736586240Bounds49
import ConfirmedCensus31233269760To31736586240Bounds5
import ConfirmedCensus31233269760To31736586240Bounds50
import ConfirmedCensus31233269760To31736586240Bounds51
import ConfirmedCensus31233269760To31736586240Bounds52
import ConfirmedCensus31233269760To31736586240Bounds53
import ConfirmedCensus31233269760To31736586240Bounds54
import ConfirmedCensus31233269760To31736586240Bounds55
import ConfirmedCensus31233269760To31736586240Bounds56
import ConfirmedCensus31233269760To31736586240Bounds57
import ConfirmedCensus31233269760To31736586240Bounds58
import ConfirmedCensus31233269760To31736586240Bounds59
import ConfirmedCensus31233269760To31736586240Bounds6
import ConfirmedCensus31233269760To31736586240Bounds60
import ConfirmedCensus31233269760To31736586240Bounds61
import ConfirmedCensus31233269760To31736586240Bounds62
import ConfirmedCensus31233269760To31736586240Bounds63
import ConfirmedCensus31233269760To31736586240Bounds64
import ConfirmedCensus31233269760To31736586240Bounds65
import ConfirmedCensus31233269760To31736586240Bounds66
import ConfirmedCensus31233269760To31736586240Bounds67
import ConfirmedCensus31233269760To31736586240Bounds68
import ConfirmedCensus31233269760To31736586240Bounds69
import ConfirmedCensus31233269760To31736586240Bounds7
import ConfirmedCensus31233269760To31736586240Bounds70
import ConfirmedCensus31233269760To31736586240Bounds8
import ConfirmedCensus31233269760To31736586240Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31233269760To31736586240
theorem b0_128 : Nat.count Nat.Prime 31233269760+575553 ≤ Nat.count Nat.Prime 31247155200 :=
  join_positive_delta (a:=31233269760) (b:=31240151040) (c:=31247155200) (u:=285134) (v:=290419) (w:=575553) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 31233269760+866027 ≤ Nat.count Nat.Prime 31254159360 :=
  join_positive_delta (a:=31233269760) (b:=31247155200) (c:=31254159360) (u:=575553) (v:=290474) (w:=866027) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 31254159360+589335 ≤ Nat.count Nat.Prime 31268413440 :=
  join_positive_delta (a:=31254159360) (b:=31261286400) (c:=31268413440) (u:=294364) (v:=294971) (w:=589335) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 31233269760+1455362 ≤ Nat.count Nat.Prime 31268413440 :=
  join_positive_delta (a:=31233269760) (b:=31254159360) (c:=31268413440) (u:=866027) (v:=589335) (w:=1455362) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 31268413440+584969 ≤ Nat.count Nat.Prime 31282544640 :=
  join_positive_delta (a:=31268413440) (b:=31275786240) (c:=31282544640) (u:=305314) (v:=279655) (w:=584969) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 31282544640+599599 ≤ Nat.count Nat.Prime 31297044480 :=
  join_positive_delta (a:=31282544640) (b:=31289992522) (c:=31297044480) (u:=308028) (v:=291571) (w:=599599) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 31268413440+1184568 ≤ Nat.count Nat.Prime 31297044480 :=
  join_positive_delta (a:=31268413440) (b:=31282544640) (c:=31297044480) (u:=584969) (v:=599599) (w:=1184568) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 31233269760+2639930 ≤ Nat.count Nat.Prime 31297044480 :=
  join_positive_delta (a:=31233269760) (b:=31268413440) (c:=31297044480) (u:=1455362) (v:=1184568) (w:=2639930) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 31297044480+574587 ≤ Nat.count Nat.Prime 31310929920 :=
  join_positive_delta (a:=31297044480) (b:=31304048640) (c:=31310929920) (u:=289763) (v:=284824) (w:=574587) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 31297044480+864783 ≤ Nat.count Nat.Prime 31317934080 :=
  join_positive_delta (a:=31297044480) (b:=31310929920) (c:=31317934080) (u:=574587) (v:=290196) (w:=864783) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 31317934080+599607 ≤ Nat.count Nat.Prime 31332433920 :=
  join_positive_delta (a:=31317934080) (b:=31325306880) (c:=31332433920) (u:=304687) (v:=294920) (w:=599607) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 31297044480+1464390 ≤ Nat.count Nat.Prime 31332433920 :=
  join_positive_delta (a:=31297044480) (b:=31317934080) (c:=31332433920) (u:=864783) (v:=599607) (w:=1464390) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 31332433920+580006 ≤ Nat.count Nat.Prime 31346442240 :=
  join_positive_delta (a:=31332433920) (b:=31339438080) (c:=31346442240) (u:=290096) (v:=289910) (w:=580006) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 31346442240+599841 ≤ Nat.count Nat.Prime 31360942080 :=
  join_positive_delta (a:=31346442240) (b:=31353937920) (c:=31360942080) (u:=310560) (v:=289281) (w:=599841) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 31332433920+1179847 ≤ Nat.count Nat.Prime 31360942080 :=
  join_positive_delta (a:=31332433920) (b:=31346442240) (c:=31360942080) (u:=580006) (v:=599841) (w:=1179847) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 31297044480+2644237 ≤ Nat.count Nat.Prime 31360942080 :=
  join_positive_delta (a:=31297044480) (b:=31332433920) (c:=31360942080) (u:=1464390) (v:=1179847) (w:=2644237) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 31233269760+5284167 ≤ Nat.count Nat.Prime 31360942080 :=
  join_positive_delta (a:=31233269760) (b:=31297044480) (c:=31360942080) (u:=2639930) (v:=2644237) (w:=5284167) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 31360942080+584559 ≤ Nat.count Nat.Prime 31375073280 :=
  join_positive_delta (a:=31360942080) (b:=31367946240) (c:=31375073280) (u:=289481) (v:=295078) (w:=584559) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 31360942080+874121 ≤ Nat.count Nat.Prime 31382077440 :=
  join_positive_delta (a:=31360942080) (b:=31375073280) (c:=31382077440) (u:=584559) (v:=289562) (w:=874121) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 31382077440+600269 ≤ Nat.count Nat.Prime 31396577280 :=
  join_positive_delta (a:=31382077440) (b:=31389204480) (c:=31396577280) (u:=295486) (v:=304783) (w:=600269) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 31360942080+1474390 ≤ Nat.count Nat.Prime 31396577280 :=
  join_positive_delta (a:=31360942080) (b:=31382077440) (c:=31396577280) (u:=874121) (v:=600269) (w:=1474390) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 31396577280+599827 ≤ Nat.count Nat.Prime 31411077120 :=
  join_positive_delta (a:=31396577280) (b:=31403827200) (c:=31411077120) (u:=299681) (v:=300146) (w:=599827) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 31411077120+569004 ≤ Nat.count Nat.Prime 31424839680 :=
  join_positive_delta (a:=31411077120) (b:=31417958400) (c:=31424839680) (u:=284413) (v:=284591) (w:=569004) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 31396577280+1168831 ≤ Nat.count Nat.Prime 31424839680 :=
  join_positive_delta (a:=31396577280) (b:=31411077120) (c:=31424839680) (u:=599827) (v:=569004) (w:=1168831) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 31360942080+2643221 ≤ Nat.count Nat.Prime 31424839680 :=
  join_positive_delta (a:=31360942080) (b:=31396577280) (c:=31424839680) (u:=1474390) (v:=1168831) (w:=2643221) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 31424839680+585177 ≤ Nat.count Nat.Prime 31438970880 :=
  join_positive_delta (a:=31424839680) (b:=31431720960) (c:=31438970880) (u:=284654) (v:=300523) (w:=585177) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 31424839680+895388 ≤ Nat.count Nat.Prime 31446466560 :=
  join_positive_delta (a:=31424839680) (b:=31438970880) (c:=31446466560) (u:=585177) (v:=310211) (w:=895388) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 31446466560+590205 ≤ Nat.count Nat.Prime 31460720640 :=
  join_positive_delta (a:=31446466560) (b:=31453470720) (c:=31460720640) (u:=289954) (v:=300251) (w:=590205) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 31424839680+1485593 ≤ Nat.count Nat.Prime 31460720640 :=
  join_positive_delta (a:=31424839680) (b:=31446466560) (c:=31460720640) (u:=895388) (v:=590205) (w:=1485593) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 31460720640+579468 ≤ Nat.count Nat.Prime 31474728960 :=
  join_positive_delta (a:=31460720640) (b:=31467970560) (c:=31474728960) (u:=299915) (v:=279553) (w:=579468) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 31474728960+584396 ≤ Nat.count Nat.Prime 31488860160 :=
  join_positive_delta (a:=31474728960) (b:=31481856000) (c:=31488860160) (u:=294573) (v:=289823) (w:=584396) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 31460720640+1163864 ≤ Nat.count Nat.Prime 31488860160 :=
  join_positive_delta (a:=31460720640) (b:=31474728960) (c:=31488860160) (u:=579468) (v:=584396) (w:=1163864) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 31424839680+2649457 ≤ Nat.count Nat.Prime 31488860160 :=
  join_positive_delta (a:=31424839680) (b:=31460720640) (c:=31488860160) (u:=1485593) (v:=1163864) (w:=2649457) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 31360942080+5292678 ≤ Nat.count Nat.Prime 31488860160 :=
  join_positive_delta (a:=31360942080) (b:=31424839680) (c:=31488860160) (u:=2643221) (v:=2649457) (w:=5292678) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 31233269760+10576845 ≤ Nat.count Nat.Prime 31488860160 :=
  join_positive_delta (a:=31233269760) (b:=31360942080) (c:=31488860160) (u:=5284167) (v:=5292678) (w:=10576845) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 31488860160+594485 ≤ Nat.count Nat.Prime 31503237120 :=
  join_positive_delta (a:=31488860160) (b:=31496232960) (c:=31503237120) (u:=305005) (v:=289480) (w:=594485) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 31488860160+894235 ≤ Nat.count Nat.Prime 31510487040 :=
  join_positive_delta (a:=31488860160) (b:=31503237120) (c:=31510487040) (u:=594485) (v:=299750) (w:=894235) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 31510487040+589369 ≤ Nat.count Nat.Prime 31524741120 :=
  join_positive_delta (a:=31510487040) (b:=31517614080) (c:=31524741120) (u:=294746) (v:=294623) (w:=589369) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 31488860160+1483604 ≤ Nat.count Nat.Prime 31524741120 :=
  join_positive_delta (a:=31488860160) (b:=31510487040) (c:=31524741120) (u:=894235) (v:=589369) (w:=1483604) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 31524741120+594279 ≤ Nat.count Nat.Prime 31539118080 :=
  join_positive_delta (a:=31524741120) (b:=31531868160) (c:=31539118080) (u:=294782) (v:=299497) (w:=594279) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 31539118080+594780 ≤ Nat.count Nat.Prime 31553495040 :=
  join_positive_delta (a:=31539118080) (b:=31546245120) (c:=31553495040) (u:=294569) (v:=300211) (w:=594780) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 31524741120+1189059 ≤ Nat.count Nat.Prime 31553495040 :=
  join_positive_delta (a:=31524741120) (b:=31539118080) (c:=31553495040) (u:=594279) (v:=594780) (w:=1189059) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 31488860160+2672663 ≤ Nat.count Nat.Prime 31553495040 :=
  join_positive_delta (a:=31488860160) (b:=31524741120) (c:=31553495040) (u:=1483604) (v:=1189059) (w:=2672663) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 31553495040+579510 ≤ Nat.count Nat.Prime 31567503360 :=
  join_positive_delta (a:=31553495040) (b:=31560376579) (c:=31567503360) (u:=284987) (v:=294523) (w:=579510) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 31553495040+879200 ≤ Nat.count Nat.Prime 31574753280 :=
  join_positive_delta (a:=31553495040) (b:=31567503360) (c:=31574753280) (u:=579510) (v:=299690) (w:=879200) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 31574753280+578913 ≤ Nat.count Nat.Prime 31588761600 :=
  join_positive_delta (a:=31574753280) (b:=31581634560) (c:=31588761600) (u:=284716) (v:=294197) (w:=578913) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 31553495040+1458113 ≤ Nat.count Nat.Prime 31588761600 :=
  join_positive_delta (a:=31553495040) (b:=31574753280) (c:=31588761600) (u:=879200) (v:=578913) (w:=1458113) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 31588761600+595422 ≤ Nat.count Nat.Prime 31603138560 :=
  join_positive_delta (a:=31588761600) (b:=31596011520) (c:=31603138560) (u:=299938) (v:=295484) (w:=595422) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 31603138560+594661 ≤ Nat.count Nat.Prime 31617515520 :=
  join_positive_delta (a:=31603138560) (b:=31610388480) (c:=31617515520) (u:=299700) (v:=294961) (w:=594661) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 31588761600+1190083 ≤ Nat.count Nat.Prime 31617515520 :=
  join_positive_delta (a:=31588761600) (b:=31603138560) (c:=31617515520) (u:=595422) (v:=594661) (w:=1190083) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 31553495040+2648196 ≤ Nat.count Nat.Prime 31617515520 :=
  join_positive_delta (a:=31553495040) (b:=31588761600) (c:=31617515520) (u:=1458113) (v:=1190083) (w:=2648196) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 31488860160+5320859 ≤ Nat.count Nat.Prime 31617515520 :=
  join_positive_delta (a:=31488860160) (b:=31553495040) (c:=31617515520) (u:=2672663) (v:=2648196) (w:=5320859) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 31617515520+584686 ≤ Nat.count Nat.Prime 31631655696 :=
  join_positive_delta (a:=31617515520) (b:=31624519680) (c:=31631655696) (u:=289234) (v:=295452) (w:=584686) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 31617515520+882672 ≤ Nat.count Nat.Prime 31638861381 :=
  join_positive_delta (a:=31617515520) (b:=31631655696) (c:=31638861381) (u:=584686) (v:=297986) (w:=882672) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 31638861381+595919 ≤ Nat.count Nat.Prime 31653273600 :=
  join_positive_delta (a:=31638861381) (b:=31646023680) (c:=31653273600) (u:=296383) (v:=299536) (w:=595919) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 31617515520+1478591 ≤ Nat.count Nat.Prime 31653273600 :=
  join_positive_delta (a:=31617515520) (b:=31638861381) (c:=31653273600) (u:=882672) (v:=595919) (w:=1478591) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 31653273600+597865 ≤ Nat.count Nat.Prime 31667716980 :=
  join_positive_delta (a:=31653273600) (b:=31660400640) (c:=31667716980) (u:=295196) (v:=302669) (w:=597865) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 31667716980+596706 ≤ Nat.count Nat.Prime 31682150400 :=
  join_positive_delta (a:=31667716980) (b:=31675146240) (c:=31682150400) (u:=307121) (v:=289585) (w:=596706) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 31653273600+1194571 ≤ Nat.count Nat.Prime 31682150400 :=
  join_positive_delta (a:=31653273600) (b:=31667716980) (c:=31682150400) (u:=597865) (v:=596706) (w:=1194571) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 31617515520+2673162 ≤ Nat.count Nat.Prime 31682150400 :=
  join_positive_delta (a:=31617515520) (b:=31653273600) (c:=31682150400) (u:=1478591) (v:=1194571) (w:=2673162) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 31682150400+579455 ≤ Nat.count Nat.Prime 31696158720 :=
  join_positive_delta (a:=31682150400) (b:=31689154560) (c:=31696158720) (u:=289618) (v:=289837) (w:=579455) b4032_4096 b4096_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 31696158720+579336 ≤ Nat.count Nat.Prime 31710167040 :=
  join_positive_delta (a:=31696158720) (b:=31703162880) (c:=31710167040) (u:=289482) (v:=289854) (w:=579336) b4160_4224 b4224_4288 (by decide)
theorem b4032_4288 : Nat.count Nat.Prime 31682150400+1158791 ≤ Nat.count Nat.Prime 31710167040 :=
  join_positive_delta (a:=31682150400) (b:=31696158720) (c:=31710167040) (u:=579455) (v:=579336) (w:=1158791) b4032_4160 b4160_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 31710167040+609546 ≤ Nat.count Nat.Prime 31724912640 :=
  join_positive_delta (a:=31710167040) (b:=31717737511) (c:=31724912640) (u:=313083) (v:=296463) (w:=609546) b4288_4352 b4352_4416 (by decide)
theorem b4416_4519 : Nat.count Nat.Prime 31724912640+482517 ≤ Nat.count Nat.Prime 31736586240 :=
  join_positive_delta (a:=31724912640) (b:=31732285440) (c:=31736586240) (u:=304683) (v:=177834) (w:=482517) b4416_4480 b4480_4519 (by decide)
theorem b4288_4519 : Nat.count Nat.Prime 31710167040+1092063 ≤ Nat.count Nat.Prime 31736586240 :=
  join_positive_delta (a:=31710167040) (b:=31724912640) (c:=31736586240) (u:=609546) (v:=482517) (w:=1092063) b4288_4416 b4416_4519 (by decide)
theorem b4032_4519 : Nat.count Nat.Prime 31682150400+2250854 ≤ Nat.count Nat.Prime 31736586240 :=
  join_positive_delta (a:=31682150400) (b:=31710167040) (c:=31736586240) (u:=1158791) (v:=1092063) (w:=2250854) b4032_4288 b4288_4519 (by decide)
theorem b3456_4519 : Nat.count Nat.Prime 31617515520+4924016 ≤ Nat.count Nat.Prime 31736586240 :=
  join_positive_delta (a:=31617515520) (b:=31682150400) (c:=31736586240) (u:=2673162) (v:=2250854) (w:=4924016) b3456_4032 b4032_4519 (by decide)
theorem b2304_4519 : Nat.count Nat.Prime 31488860160+10244875 ≤ Nat.count Nat.Prime 31736586240 :=
  join_positive_delta (a:=31488860160) (b:=31617515520) (c:=31736586240) (u:=5320859) (v:=4924016) (w:=10244875) b2304_3456 b3456_4519 (by decide)
theorem b0_4519 : Nat.count Nat.Prime 31233269760+20821720 ≤ Nat.count Nat.Prime 31736586240 :=
  join_positive_delta (a:=31233269760) (b:=31488860160) (c:=31736586240) (u:=10576845) (v:=10244875) (w:=20821720) b0_2304 b2304_4519 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31233269760=1351084807 := h0
theorem c4519 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31736586240=1371906527 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31488860160=1361661652 :=
  positive_midpoint (a:=31233269760) (b:=31488860160) (c:=31736586240) (lo:=1351084807) (mid:=1361661652) (hi:=1371906527) (u:=10576845) (v:=10244875) b0_2304 b2304_4519 (c0 h0 h1) (c4519 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31360942080=1356368974 :=
  positive_midpoint (a:=31233269760) (b:=31360942080) (c:=31488860160) (lo:=1351084807) (mid:=1356368974) (hi:=1361661652) (u:=5284167) (v:=5292678) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31297044480=1353724737 :=
  positive_midpoint (a:=31233269760) (b:=31297044480) (c:=31360942080) (lo:=1351084807) (mid:=1353724737) (hi:=1356368974) (u:=2639930) (v:=2644237) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31268413440=1352540169 :=
  positive_midpoint (a:=31233269760) (b:=31268413440) (c:=31297044480) (lo:=1351084807) (mid:=1352540169) (hi:=1353724737) (u:=1455362) (v:=1184568) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254159360=1351950834 :=
  positive_midpoint (a:=31233269760) (b:=31254159360) (c:=31268413440) (lo:=1351084807) (mid:=1351950834) (hi:=1352540169) (u:=866027) (v:=589335) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247155200=1351660360 :=
  positive_midpoint (a:=31233269760) (b:=31247155200) (c:=31254159360) (lo:=1351084807) (mid:=1351660360) (hi:=1351950834) (u:=575553) (v:=290474) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31240151040=1351369941 :=
  positive_midpoint (a:=31233269760) (b:=31240151040) (c:=31247155200) (lo:=1351084807) (mid:=1351369941) (hi:=1351660360) (u:=285134) (v:=290419) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31261286400=1352245198 :=
  positive_midpoint (a:=31254159360) (b:=31261286400) (c:=31268413440) (lo:=1351950834) (mid:=1352245198) (hi:=1352540169) (u:=294364) (v:=294971) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31282544640=1353125138 :=
  positive_midpoint (a:=31268413440) (b:=31282544640) (c:=31297044480) (lo:=1352540169) (mid:=1353125138) (hi:=1353724737) (u:=584969) (v:=599599) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31275786240=1352845483 :=
  positive_midpoint (a:=31268413440) (b:=31275786240) (c:=31282544640) (lo:=1352540169) (mid:=1352845483) (hi:=1353125138) (u:=305314) (v:=279655) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31289992522=1353433166 :=
  positive_midpoint (a:=31282544640) (b:=31289992522) (c:=31297044480) (lo:=1353125138) (mid:=1353433166) (hi:=1353724737) (u:=308028) (v:=291571) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31332433920=1355189127 :=
  positive_midpoint (a:=31297044480) (b:=31332433920) (c:=31360942080) (lo:=1353724737) (mid:=1355189127) (hi:=1356368974) (u:=1464390) (v:=1179847) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31317934080=1354589520 :=
  positive_midpoint (a:=31297044480) (b:=31317934080) (c:=31332433920) (lo:=1353724737) (mid:=1354589520) (hi:=1355189127) (u:=864783) (v:=599607) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31310929920=1354299324 :=
  positive_midpoint (a:=31297044480) (b:=31310929920) (c:=31317934080) (lo:=1353724737) (mid:=1354299324) (hi:=1354589520) (u:=574587) (v:=290196) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31304048640=1354014500 :=
  positive_midpoint (a:=31297044480) (b:=31304048640) (c:=31310929920) (lo:=1353724737) (mid:=1354014500) (hi:=1354299324) (u:=289763) (v:=284824) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31325306880=1354894207 :=
  positive_midpoint (a:=31317934080) (b:=31325306880) (c:=31332433920) (lo:=1354589520) (mid:=1354894207) (hi:=1355189127) (u:=304687) (v:=294920) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31346442240=1355769133 :=
  positive_midpoint (a:=31332433920) (b:=31346442240) (c:=31360942080) (lo:=1355189127) (mid:=1355769133) (hi:=1356368974) (u:=580006) (v:=599841) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31339438080=1355479223 :=
  positive_midpoint (a:=31332433920) (b:=31339438080) (c:=31346442240) (lo:=1355189127) (mid:=1355479223) (hi:=1355769133) (u:=290096) (v:=289910) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31353937920=1356079693 :=
  positive_midpoint (a:=31346442240) (b:=31353937920) (c:=31360942080) (lo:=1355769133) (mid:=1356079693) (hi:=1356368974) (u:=310560) (v:=289281) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31424839680=1359012195 :=
  positive_midpoint (a:=31360942080) (b:=31424839680) (c:=31488860160) (lo:=1356368974) (mid:=1359012195) (hi:=1361661652) (u:=2643221) (v:=2649457) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31396577280=1357843364 :=
  positive_midpoint (a:=31360942080) (b:=31396577280) (c:=31424839680) (lo:=1356368974) (mid:=1357843364) (hi:=1359012195) (u:=1474390) (v:=1168831) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31382077440=1357243095 :=
  positive_midpoint (a:=31360942080) (b:=31382077440) (c:=31396577280) (lo:=1356368974) (mid:=1357243095) (hi:=1357843364) (u:=874121) (v:=600269) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31375073280=1356953533 :=
  positive_midpoint (a:=31360942080) (b:=31375073280) (c:=31382077440) (lo:=1356368974) (mid:=1356953533) (hi:=1357243095) (u:=584559) (v:=289562) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31367946240=1356658455 :=
  positive_midpoint (a:=31360942080) (b:=31367946240) (c:=31375073280) (lo:=1356368974) (mid:=1356658455) (hi:=1356953533) (u:=289481) (v:=295078) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31389204480=1357538581 :=
  positive_midpoint (a:=31382077440) (b:=31389204480) (c:=31396577280) (lo:=1357243095) (mid:=1357538581) (hi:=1357843364) (u:=295486) (v:=304783) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31411077120=1358443191 :=
  positive_midpoint (a:=31396577280) (b:=31411077120) (c:=31424839680) (lo:=1357843364) (mid:=1358443191) (hi:=1359012195) (u:=599827) (v:=569004) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31403827200=1358143045 :=
  positive_midpoint (a:=31396577280) (b:=31403827200) (c:=31411077120) (lo:=1357843364) (mid:=1358143045) (hi:=1358443191) (u:=299681) (v:=300146) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31417958400=1358727604 :=
  positive_midpoint (a:=31411077120) (b:=31417958400) (c:=31424839680) (lo:=1358443191) (mid:=1358727604) (hi:=1359012195) (u:=284413) (v:=284591) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31460720640=1360497788 :=
  positive_midpoint (a:=31424839680) (b:=31460720640) (c:=31488860160) (lo:=1359012195) (mid:=1360497788) (hi:=1361661652) (u:=1485593) (v:=1163864) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31446466560=1359907583 :=
  positive_midpoint (a:=31424839680) (b:=31446466560) (c:=31460720640) (lo:=1359012195) (mid:=1359907583) (hi:=1360497788) (u:=895388) (v:=590205) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31438970880=1359597372 :=
  positive_midpoint (a:=31424839680) (b:=31438970880) (c:=31446466560) (lo:=1359012195) (mid:=1359597372) (hi:=1359907583) (u:=585177) (v:=310211) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31431720960=1359296849 :=
  positive_midpoint (a:=31424839680) (b:=31431720960) (c:=31438970880) (lo:=1359012195) (mid:=1359296849) (hi:=1359597372) (u:=284654) (v:=300523) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31453470720=1360197537 :=
  positive_midpoint (a:=31446466560) (b:=31453470720) (c:=31460720640) (lo:=1359907583) (mid:=1360197537) (hi:=1360497788) (u:=289954) (v:=300251) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31474728960=1361077256 :=
  positive_midpoint (a:=31460720640) (b:=31474728960) (c:=31488860160) (lo:=1360497788) (mid:=1361077256) (hi:=1361661652) (u:=579468) (v:=584396) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31467970560=1360797703 :=
  positive_midpoint (a:=31460720640) (b:=31467970560) (c:=31474728960) (lo:=1360497788) (mid:=1360797703) (hi:=1361077256) (u:=299915) (v:=279553) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31481856000=1361371829 :=
  positive_midpoint (a:=31474728960) (b:=31481856000) (c:=31488860160) (lo:=1361077256) (mid:=1361371829) (hi:=1361661652) (u:=294573) (v:=289823) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31617515520=1366982511 :=
  positive_midpoint (a:=31488860160) (b:=31617515520) (c:=31736586240) (lo:=1361661652) (mid:=1366982511) (hi:=1371906527) (u:=5320859) (v:=4924016) b2304_3456 b3456_4519 (c2304 h0 h1) (c4519 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31553495040=1364334315 :=
  positive_midpoint (a:=31488860160) (b:=31553495040) (c:=31617515520) (lo:=1361661652) (mid:=1364334315) (hi:=1366982511) (u:=2672663) (v:=2648196) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31524741120=1363145256 :=
  positive_midpoint (a:=31488860160) (b:=31524741120) (c:=31553495040) (lo:=1361661652) (mid:=1363145256) (hi:=1364334315) (u:=1483604) (v:=1189059) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31510487040=1362555887 :=
  positive_midpoint (a:=31488860160) (b:=31510487040) (c:=31524741120) (lo:=1361661652) (mid:=1362555887) (hi:=1363145256) (u:=894235) (v:=589369) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31503237120=1362256137 :=
  positive_midpoint (a:=31488860160) (b:=31503237120) (c:=31510487040) (lo:=1361661652) (mid:=1362256137) (hi:=1362555887) (u:=594485) (v:=299750) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31496232960=1361966657 :=
  positive_midpoint (a:=31488860160) (b:=31496232960) (c:=31503237120) (lo:=1361661652) (mid:=1361966657) (hi:=1362256137) (u:=305005) (v:=289480) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31517614080=1362850633 :=
  positive_midpoint (a:=31510487040) (b:=31517614080) (c:=31524741120) (lo:=1362555887) (mid:=1362850633) (hi:=1363145256) (u:=294746) (v:=294623) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31539118080=1363739535 :=
  positive_midpoint (a:=31524741120) (b:=31539118080) (c:=31553495040) (lo:=1363145256) (mid:=1363739535) (hi:=1364334315) (u:=594279) (v:=594780) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31531868160=1363440038 :=
  positive_midpoint (a:=31524741120) (b:=31531868160) (c:=31539118080) (lo:=1363145256) (mid:=1363440038) (hi:=1363739535) (u:=294782) (v:=299497) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31546245120=1364034104 :=
  positive_midpoint (a:=31539118080) (b:=31546245120) (c:=31553495040) (lo:=1363739535) (mid:=1364034104) (hi:=1364334315) (u:=294569) (v:=300211) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31588761600=1365792428 :=
  positive_midpoint (a:=31553495040) (b:=31588761600) (c:=31617515520) (lo:=1364334315) (mid:=1365792428) (hi:=1366982511) (u:=1458113) (v:=1190083) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31574753280=1365213515 :=
  positive_midpoint (a:=31553495040) (b:=31574753280) (c:=31588761600) (lo:=1364334315) (mid:=1365213515) (hi:=1365792428) (u:=879200) (v:=578913) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31567503360=1364913825 :=
  positive_midpoint (a:=31553495040) (b:=31567503360) (c:=31574753280) (lo:=1364334315) (mid:=1364913825) (hi:=1365213515) (u:=579510) (v:=299690) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31560376579=1364619302 :=
  positive_midpoint (a:=31553495040) (b:=31560376579) (c:=31567503360) (lo:=1364334315) (mid:=1364619302) (hi:=1364913825) (u:=284987) (v:=294523) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31581634560=1365498231 :=
  positive_midpoint (a:=31574753280) (b:=31581634560) (c:=31588761600) (lo:=1365213515) (mid:=1365498231) (hi:=1365792428) (u:=284716) (v:=294197) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31603138560=1366387850 :=
  positive_midpoint (a:=31588761600) (b:=31603138560) (c:=31617515520) (lo:=1365792428) (mid:=1366387850) (hi:=1366982511) (u:=595422) (v:=594661) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31596011520=1366092366 :=
  positive_midpoint (a:=31588761600) (b:=31596011520) (c:=31603138560) (lo:=1365792428) (mid:=1366092366) (hi:=1366387850) (u:=299938) (v:=295484) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31610388480=1366687550 :=
  positive_midpoint (a:=31603138560) (b:=31610388480) (c:=31617515520) (lo:=1366387850) (mid:=1366687550) (hi:=1366982511) (u:=299700) (v:=294961) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31682150400=1369655673 :=
  positive_midpoint (a:=31617515520) (b:=31682150400) (c:=31736586240) (lo:=1366982511) (mid:=1369655673) (hi:=1371906527) (u:=2673162) (v:=2250854) b3456_4032 b4032_4519 (c3456 h0 h1) (c4519 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31653273600=1368461102 :=
  positive_midpoint (a:=31617515520) (b:=31653273600) (c:=31682150400) (lo:=1366982511) (mid:=1368461102) (hi:=1369655673) (u:=1478591) (v:=1194571) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31638861381=1367865183 :=
  positive_midpoint (a:=31617515520) (b:=31638861381) (c:=31653273600) (lo:=1366982511) (mid:=1367865183) (hi:=1368461102) (u:=882672) (v:=595919) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31631655696=1367567197 :=
  positive_midpoint (a:=31617515520) (b:=31631655696) (c:=31638861381) (lo:=1366982511) (mid:=1367567197) (hi:=1367865183) (u:=584686) (v:=297986) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31624519680=1367271745 :=
  positive_midpoint (a:=31617515520) (b:=31624519680) (c:=31631655696) (lo:=1366982511) (mid:=1367271745) (hi:=1367567197) (u:=289234) (v:=295452) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31646023680=1368161566 :=
  positive_midpoint (a:=31638861381) (b:=31646023680) (c:=31653273600) (lo:=1367865183) (mid:=1368161566) (hi:=1368461102) (u:=296383) (v:=299536) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31667716980=1369058967 :=
  positive_midpoint (a:=31653273600) (b:=31667716980) (c:=31682150400) (lo:=1368461102) (mid:=1369058967) (hi:=1369655673) (u:=597865) (v:=596706) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31660400640=1368756298 :=
  positive_midpoint (a:=31653273600) (b:=31660400640) (c:=31667716980) (lo:=1368461102) (mid:=1368756298) (hi:=1369058967) (u:=295196) (v:=302669) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31675146240=1369366088 :=
  positive_midpoint (a:=31667716980) (b:=31675146240) (c:=31682150400) (lo:=1369058967) (mid:=1369366088) (hi:=1369655673) (u:=307121) (v:=289585) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31710167040=1370814464 :=
  positive_midpoint (a:=31682150400) (b:=31710167040) (c:=31736586240) (lo:=1369655673) (mid:=1370814464) (hi:=1371906527) (u:=1158791) (v:=1092063) b4032_4288 b4288_4519 (c4032 h0 h1) (c4519 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31696158720=1370235128 :=
  positive_midpoint (a:=31682150400) (b:=31696158720) (c:=31710167040) (lo:=1369655673) (mid:=1370235128) (hi:=1370814464) (u:=579455) (v:=579336) b4032_4160 b4160_4288 (c4032 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31689154560=1369945291 :=
  positive_midpoint (a:=31682150400) (b:=31689154560) (c:=31696158720) (lo:=1369655673) (mid:=1369945291) (hi:=1370235128) (u:=289618) (v:=289837) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31703162880=1370524610 :=
  positive_midpoint (a:=31696158720) (b:=31703162880) (c:=31710167040) (lo:=1370235128) (mid:=1370524610) (hi:=1370814464) (u:=289482) (v:=289854) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31724912640=1371424010 :=
  positive_midpoint (a:=31710167040) (b:=31724912640) (c:=31736586240) (lo:=1370814464) (mid:=1371424010) (hi:=1371906527) (u:=609546) (v:=482517) b4288_4416 b4416_4519 (c4288 h0 h1) (c4519 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31717737511=1371127547 :=
  positive_midpoint (a:=31710167040) (b:=31717737511) (c:=31724912640) (lo:=1370814464) (mid:=1371127547) (hi:=1371424010) (u:=313083) (v:=296463) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31732285440=1371728693 :=
  positive_midpoint (a:=31724912640) (b:=31732285440) (c:=31736586240) (lo:=1371424010) (mid:=1371728693) (hi:=1371906527) (u:=304683) (v:=177834) b4416_4480 b4480_4519 (c4416 h0 h1) (c4519 h0 h1) (by decide) (by decide)
end ConfirmedCensus31233269760To31736586240
