import CapsuleBounds
import CensusBounds32768At387321856
import CensusBounds32768At387354624
import CensusBounds32768At387387392
import CensusBounds32768At387420160
import CensusBounds32768At387452928
import CensusBounds32768At387485696
import CensusBounds32768At387518464
import CensusBounds32768At387551232
import CensusBounds32768At387584000
import CensusBounds32768At387616768
import CensusBounds32768At387649536
import CensusBounds32768At387682304
import CensusBounds32768At387715072
import CensusBounds32768At387747840
import CensusBounds32768At387780608
import CensusBounds32768At387813376
import CensusBounds32768At387846144
import CensusBounds32768At387878912
import CensusBounds32768At387911680
import CensusBounds32768At387944448
import CensusBounds32768At387977216
import CensusBounds32768At388009984
import CensusBounds32768At388042752
import CensusBounds32768At388075520
import CensusBounds32768At388108288
import CensusBounds32768At388141056
import CensusBounds32768At388173824
import CensusBounds32768At388206592
import CensusBounds32768At388239360
import CensusBounds32768At388272128
import CensusBounds32768At388304896
import CensusBounds32768At388337664
import CensusBounds32768At388370432
import CensusBounds32768At388403200
import CensusBounds32768At388435968
import CensusBounds32768At388468736
import CensusBounds32768At388501504
import CensusBounds32768At388534272
import CensusBounds32768At388567040
import CensusBounds32768At388599808
import CensusBounds32768At388632576
import CensusBounds32768At388665344
import CensusBounds32768At388698112
import CensusBounds32768At388730880
import CensusBounds32768At388763648
import CensusBounds32768At388796416
import CensusBounds32768At388829184
import CensusBounds32768At388861952
import PrimeCensusAnchors15End
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.Wheel30
namespace ConfirmedCensus11619655680To11666841600
private theorem c0 : Nat.count Nat.Prime 11619655680=525156730 := FiroozCount.PrimeCensusAnchors15.tile128
private theorem c636 : Nat.count Nat.Prime 11666841600=527192998 := FiroozCount.PrimeCensusAnchors15.tile512
private theorem b0_2 : Nat.count Nat.Prime 11619778560≤Nat.count Nat.Prime 11619655680+5324 :=
  join_count_delta (a:=11619655680) (b:=11619678623) (c:=11619778560) (u:=1001) (v:=4323) (w:=5324) CensusBounds32768At387321856.bound11619655680_11619678623 CensusBounds32768At387321856.bound11619678623_11619778560 (by decide)
private theorem b2_4 : Nat.count Nat.Prime 11619894655≤Nat.count Nat.Prime 11619778560+4959 :=
  join_count_delta (a:=11619778560) (b:=11619813642) (c:=11619894655) (u:=1488) (v:=3471) (w:=4959) CensusBounds32768At387321856.bound11619778560_11619813642 CensusBounds32768At387321856.bound11619813642_11619894655 (by decide)
private theorem b0_4 : Nat.count Nat.Prime 11619894655≤Nat.count Nat.Prime 11619655680+10283 :=
  join_count_delta (a:=11619655680) (b:=11619778560) (c:=11619894655) (u:=5324) (v:=4959) (w:=10283) b0_2 b2_4 (by decide)
private theorem b4_6 : Nat.count Nat.Prime 11620024320≤Nat.count Nat.Prime 11619894655+5596 :=
  join_count_delta (a:=11619894655) (b:=11619901440) (c:=11620024320) (u:=290) (v:=5306) (w:=5596) CensusBounds32768At387321856.bound11619894655_11619901440 CensusBounds32768At387321856.bound11619901440_11620024320 (by decide)
private theorem b7_9 : Nat.count Nat.Prime 11620147200≤Nat.count Nat.Prime 11620056683+3931 :=
  join_count_delta (a:=11620056683) (b:=11620083688) (c:=11620147200) (u:=1190) (v:=2741) (w:=3931) CensusBounds32768At387321856.bound11620056683_11620083688 CensusBounds32768At387321856.bound11620083688_11620147200 (by decide)
private theorem b6_9 : Nat.count Nat.Prime 11620147200≤Nat.count Nat.Prime 11620024320+5304 :=
  join_count_delta (a:=11620024320) (b:=11620056683) (c:=11620147200) (u:=1373) (v:=3931) (w:=5304) CensusBounds32768At387321856.bound11620024320_11620056683 b7_9 (by decide)
private theorem b4_9 : Nat.count Nat.Prime 11620147200≤Nat.count Nat.Prime 11619894655+10900 :=
  join_count_delta (a:=11619894655) (b:=11620024320) (c:=11620147200) (u:=5596) (v:=5304) (w:=10900) b4_6 b6_9 (by decide)
private theorem b0_9 : Nat.count Nat.Prime 11620147200≤Nat.count Nat.Prime 11619655680+21183 :=
  join_count_delta (a:=11619655680) (b:=11619894655) (c:=11620147200) (u:=10283) (v:=10900) (w:=21183) b0_4 b4_9 (by decide)
private theorem b9_11 : Nat.count Nat.Prime 11620270080≤Nat.count Nat.Prime 11620147200+5250 :=
  join_count_delta (a:=11620147200) (b:=11620218716) (c:=11620270080) (u:=3040) (v:=2210) (w:=5250) CensusBounds32768At387321856.bound11620147200_11620218716 CensusBounds32768At387321856.bound11620218716_11620270080 (by decide)
private theorem b12_14 : Nat.count Nat.Prime 11620569804≤Nat.count Nat.Prime 11620392960+7622 :=
  join_count_delta (a:=11620392960) (b:=11620515840) (c:=11620569804) (u:=5316) (v:=2306) (w:=7622) CensusBounds32768At387321856.bound11620392960_11620515840 CensusBounds32768At387321856.bound11620515840_11620569804 (by decide)
private theorem b11_14 : Nat.count Nat.Prime 11620569804≤Nat.count Nat.Prime 11620270080+12910 :=
  join_count_delta (a:=11620270080) (b:=11620392960) (c:=11620569804) (u:=5288) (v:=7622) (w:=12910) CensusBounds32768At387321856.bound11620270080_11620392960 b12_14 (by decide)
private theorem b9_14 : Nat.count Nat.Prime 11620569804≤Nat.count Nat.Prime 11620147200+18160 :=
  join_count_delta (a:=11620147200) (b:=11620270080) (c:=11620569804) (u:=5250) (v:=12910) (w:=18160) b9_11 b11_14 (by decide)
private theorem b14_16 : Nat.count Nat.Prime 11620704843≤Nat.count Nat.Prime 11620569804+5946 :=
  join_count_delta (a:=11620569804) (b:=11620638720) (c:=11620704843) (u:=3015) (v:=2931) (w:=5946) CensusBounds32768At387321856.bound11620569804_11620638720 CensusBounds32768At387354624.bound11620638720_11620704843 (by decide)
private theorem b17_19 : Nat.count Nat.Prime 11620974931≤Nat.count Nat.Prime 11620761600+9079 :=
  join_count_delta (a:=11620761600) (b:=11620884480) (c:=11620974931) (u:=5252) (v:=3827) (w:=9079) CensusBounds32768At387354624.bound11620761600_11620884480 CensusBounds32768At387354624.bound11620884480_11620974931 (by decide)
private theorem b16_19 : Nat.count Nat.Prime 11620974931≤Nat.count Nat.Prime 11620704843+11540 :=
  join_count_delta (a:=11620704843) (b:=11620761600) (c:=11620974931) (u:=2461) (v:=9079) (w:=11540) CensusBounds32768At387354624.bound11620704843_11620761600 b17_19 (by decide)
private theorem b14_19 : Nat.count Nat.Prime 11620974931≤Nat.count Nat.Prime 11620569804+17486 :=
  join_count_delta (a:=11620569804) (b:=11620704843) (c:=11620974931) (u:=5946) (v:=11540) (w:=17486) b14_16 b16_19 (by decide)
private theorem b9_19 : Nat.count Nat.Prime 11620974931≤Nat.count Nat.Prime 11620147200+35646 :=
  join_count_delta (a:=11620147200) (b:=11620569804) (c:=11620974931) (u:=18160) (v:=17486) (w:=35646) b9_14 b14_19 (by decide)
private theorem b0_19 : Nat.count Nat.Prime 11620974931≤Nat.count Nat.Prime 11619655680+56829 :=
  join_count_delta (a:=11619655680) (b:=11620147200) (c:=11620974931) (u:=21183) (v:=35646) (w:=56829) b0_9 b9_19 (by decide)
private theorem b19_21 : Nat.count Nat.Prime 11621055959≤Nat.count Nat.Prime 11620974931+3560 :=
  join_count_delta (a:=11620974931) (b:=11621007360) (c:=11621055959) (u:=1435) (v:=2125) (w:=3560) CensusBounds32768At387354624.bound11620974931_11621007360 CensusBounds32768At387354624.bound11621007360_11621055959 (by decide)
private theorem b22_24 : Nat.count Nat.Prime 11621253120≤Nat.count Nat.Prime 11621130240+5287 :=
  join_count_delta (a:=11621130240) (b:=11621136989) (c:=11621253120) (u:=283) (v:=5004) (w:=5287) CensusBounds32768At387354624.bound11621130240_11621136989 CensusBounds32768At387354624.bound11621136989_11621253120 (by decide)
private theorem b21_24 : Nat.count Nat.Prime 11621253120≤Nat.count Nat.Prime 11621055959+8490 :=
  join_count_delta (a:=11621055959) (b:=11621130240) (c:=11621253120) (u:=3203) (v:=5287) (w:=8490) CensusBounds32768At387354624.bound11621055959_11621130240 b22_24 (by decide)
private theorem b19_24 : Nat.count Nat.Prime 11621253120≤Nat.count Nat.Prime 11620974931+12050 :=
  join_count_delta (a:=11620974931) (b:=11621055959) (c:=11621253120) (u:=3560) (v:=8490) (w:=12050) b19_21 b21_24 (by decide)
private theorem b24_26 : Nat.count Nat.Prime 11621434109≤Nat.count Nat.Prime 11621253120+7805 :=
  join_count_delta (a:=11621253120) (b:=11621376000) (c:=11621434109) (u:=5338) (v:=2467) (w:=7805) CensusBounds32768At387354624.bound11621253120_11621376000 CensusBounds32768At387354624.bound11621376000_11621434109 (by decide)
private theorem b27_29 : Nat.count Nat.Prime 11621744640≤Nat.count Nat.Prime 11621498880+10627 :=
  join_count_delta (a:=11621498880) (b:=11621621760) (c:=11621744640) (u:=5195) (v:=5432) (w:=10627) CensusBounds32768At387354624.bound11621498880_11621621760 CensusBounds32768At387387392.bound11621621760_11621744640 (by decide)
private theorem b26_29 : Nat.count Nat.Prime 11621744640≤Nat.count Nat.Prime 11621434109+13376 :=
  join_count_delta (a:=11621434109) (b:=11621498880) (c:=11621744640) (u:=2749) (v:=10627) (w:=13376) CensusBounds32768At387354624.bound11621434109_11621498880 b27_29 (by decide)
private theorem b24_29 : Nat.count Nat.Prime 11621744640≤Nat.count Nat.Prime 11621253120+21181 :=
  join_count_delta (a:=11621253120) (b:=11621434109) (c:=11621744640) (u:=7805) (v:=13376) (w:=21181) b24_26 b26_29 (by decide)
private theorem b19_29 : Nat.count Nat.Prime 11621744640≤Nat.count Nat.Prime 11620974931+33231 :=
  join_count_delta (a:=11620974931) (b:=11621253120) (c:=11621744640) (u:=12050) (v:=21181) (w:=33231) b19_24 b24_29 (by decide)
private theorem b29_31 : Nat.count Nat.Prime 11621947351≤Nat.count Nat.Prime 11621744640+8766 :=
  join_count_delta (a:=11621744640) (b:=11621867520) (c:=11621947351) (u:=5314) (v:=3452) (w:=8766) CensusBounds32768At387387392.bound11621744640_11621867520 CensusBounds32768At387387392.bound11621867520_11621947351 (by decide)
private theorem b32_34 : Nat.count Nat.Prime 11622190481≤Nat.count Nat.Prime 11621990400+8616 :=
  join_count_delta (a:=11621990400) (b:=11622113280) (c:=11622190481) (u:=5280) (v:=3336) (w:=8616) CensusBounds32768At387387392.bound11621990400_11622113280 CensusBounds32768At387387392.bound11622113280_11622190481 (by decide)
private theorem b31_34 : Nat.count Nat.Prime 11622190481≤Nat.count Nat.Prime 11621947351+10480 :=
  join_count_delta (a:=11621947351) (b:=11621990400) (c:=11622190481) (u:=1864) (v:=8616) (w:=10480) CensusBounds32768At387387392.bound11621947351_11621990400 b32_34 (by decide)
private theorem b29_34 : Nat.count Nat.Prime 11622190481≤Nat.count Nat.Prime 11621744640+19246 :=
  join_count_delta (a:=11621744640) (b:=11621947351) (c:=11622190481) (u:=8766) (v:=10480) (w:=19246) b29_31 b31_34 (by decide)
private theorem b34_36 : Nat.count Nat.Prime 11622271527≤Nat.count Nat.Prime 11622190481+3496 :=
  join_count_delta (a:=11622190481) (b:=11622236160) (c:=11622271527) (u:=1966) (v:=1530) (w:=3496) CensusBounds32768At387387392.bound11622190481_11622236160 CensusBounds32768At387387392.bound11622236160_11622271527 (by decide)
private theorem b37_39 : Nat.count Nat.Prime 11622481920≤Nat.count Nat.Prime 11622325558+6807 :=
  join_count_delta (a:=11622325558) (b:=11622359040) (c:=11622481920) (u:=1484) (v:=5323) (w:=6807) CensusBounds32768At387387392.bound11622325558_11622359040 CensusBounds32768At387387392.bound11622359040_11622481920 (by decide)
private theorem b36_39 : Nat.count Nat.Prime 11622481920≤Nat.count Nat.Prime 11622271527+9104 :=
  join_count_delta (a:=11622271527) (b:=11622325558) (c:=11622481920) (u:=2297) (v:=6807) (w:=9104) CensusBounds32768At387387392.bound11622271527_11622325558 b37_39 (by decide)
private theorem b34_39 : Nat.count Nat.Prime 11622481920≤Nat.count Nat.Prime 11622190481+12600 :=
  join_count_delta (a:=11622190481) (b:=11622271527) (c:=11622481920) (u:=3496) (v:=9104) (w:=12600) b34_36 b36_39 (by decide)
private theorem b29_39 : Nat.count Nat.Prime 11622481920≤Nat.count Nat.Prime 11621744640+31846 :=
  join_count_delta (a:=11621744640) (b:=11622190481) (c:=11622481920) (u:=19246) (v:=12600) (w:=31846) b29_34 b34_39 (by decide)
private theorem b19_39 : Nat.count Nat.Prime 11622481920≤Nat.count Nat.Prime 11620974931+65077 :=
  join_count_delta (a:=11620974931) (b:=11621744640) (c:=11622481920) (u:=33231) (v:=31846) (w:=65077) b19_29 b29_39 (by decide)
private theorem b0_39 : Nat.count Nat.Prime 11622481920≤Nat.count Nat.Prime 11619655680+121906 :=
  join_count_delta (a:=11619655680) (b:=11620974931) (c:=11622481920) (u:=56829) (v:=65077) (w:=121906) b0_19 b19_39 (by decide)
private theorem b39_41 : Nat.count Nat.Prime 11622595721≤Nat.count Nat.Prime 11622481920+4966 :=
  join_count_delta (a:=11622481920) (b:=11622514671) (c:=11622595721) (u:=1458) (v:=3508) (w:=4966) CensusBounds32768At387387392.bound11622481920_11622514671 CensusBounds32768At387387392.bound11622514671_11622595721 (by decide)
private theorem b42_44 : Nat.count Nat.Prime 11622730808≤Nat.count Nat.Prime 11622604800+5474 :=
  join_count_delta (a:=11622604800) (b:=11622727680) (c:=11622730808) (u:=5335) (v:=139) (w:=5474) CensusBounds32768At387420160.bound11622604800_11622727680 CensusBounds32768At387420160.bound11622727680_11622730808 (by decide)
private theorem b41_44 : Nat.count Nat.Prime 11622730808≤Nat.count Nat.Prime 11622595721+5864 :=
  join_count_delta (a:=11622595721) (b:=11622604800) (c:=11622730808) (u:=390) (v:=5474) (w:=5864) CensusBounds32768At387387392.bound11622595721_11622604800 b42_44 (by decide)
private theorem b39_44 : Nat.count Nat.Prime 11622730808≤Nat.count Nat.Prime 11622481920+10830 :=
  join_count_delta (a:=11622481920) (b:=11622595721) (c:=11622730808) (u:=4966) (v:=5864) (w:=10830) b39_41 b41_44 (by decide)
private theorem b44_46 : Nat.count Nat.Prime 11622850560≤Nat.count Nat.Prime 11622730808+5166 :=
  join_count_delta (a:=11622730808) (b:=11622757825) (c:=11622850560) (u:=1173) (v:=3993) (w:=5166) CensusBounds32768At387420160.bound11622730808_11622757825 CensusBounds32768At387420160.bound11622757825_11622850560 (by decide)
private theorem b47_49 : Nat.count Nat.Prime 11623082047≤Nat.count Nat.Prime 11622919934+6949 :=
  join_count_delta (a:=11622919934) (b:=11622973440) (c:=11623082047) (u:=2287) (v:=4662) (w:=6949) CensusBounds32768At387420160.bound11622919934_11622973440 CensusBounds32768At387420160.bound11622973440_11623082047 (by decide)
private theorem b46_49 : Nat.count Nat.Prime 11623082047≤Nat.count Nat.Prime 11622850560+9902 :=
  join_count_delta (a:=11622850560) (b:=11622919934) (c:=11623082047) (u:=2953) (v:=6949) (w:=9902) CensusBounds32768At387420160.bound11622850560_11622919934 b47_49 (by decide)
private theorem b44_49 : Nat.count Nat.Prime 11623082047≤Nat.count Nat.Prime 11622730808+15068 :=
  join_count_delta (a:=11622730808) (b:=11622850560) (c:=11623082047) (u:=5166) (v:=9902) (w:=15068) b44_46 b46_49 (by decide)
private theorem b39_49 : Nat.count Nat.Prime 11623082047≤Nat.count Nat.Prime 11622481920+25898 :=
  join_count_delta (a:=11622481920) (b:=11622730808) (c:=11623082047) (u:=10830) (v:=15068) (w:=25898) b39_44 b44_49 (by decide)
private theorem b49_51 : Nat.count Nat.Prime 11623163105≤Nat.count Nat.Prime 11623082047+3484 :=
  join_count_delta (a:=11623082047) (b:=11623096320) (c:=11623163105) (u:=584) (v:=2900) (w:=3484) CensusBounds32768At387420160.bound11623082047_11623096320 CensusBounds32768At387420160.bound11623096320_11623163105 (by decide)
private theorem b52_54 : Nat.count Nat.Prime 11623342080≤Nat.count Nat.Prime 11623219200+5290 :=
  join_count_delta (a:=11623219200) (b:=11623298204) (c:=11623342080) (u:=3440) (v:=1850) (w:=5290) CensusBounds32768At387420160.bound11623219200_11623298204 CensusBounds32768At387420160.bound11623298204_11623342080 (by decide)
private theorem b51_54 : Nat.count Nat.Prime 11623342080≤Nat.count Nat.Prime 11623163105+7735 :=
  join_count_delta (a:=11623163105) (b:=11623219200) (c:=11623342080) (u:=2445) (v:=5290) (w:=7735) CensusBounds32768At387420160.bound11623163105_11623219200 b52_54 (by decide)
private theorem b49_54 : Nat.count Nat.Prime 11623342080≤Nat.count Nat.Prime 11623082047+11219 :=
  join_count_delta (a:=11623082047) (b:=11623163105) (c:=11623342080) (u:=3484) (v:=7735) (w:=11219) b49_51 b51_54 (by decide)
private theorem b54_56 : Nat.count Nat.Prime 11623464960≤Nat.count Nat.Prime 11623342080+5355 :=
  join_count_delta (a:=11623342080) (b:=11623406286) (c:=11623464960) (u:=2857) (v:=2498) (w:=5355) CensusBounds32768At387420160.bound11623342080_11623406286 CensusBounds32768At387420160.bound11623406286_11623464960 (by decide)
private theorem b57_59 : Nat.count Nat.Prime 11623622456≤Nat.count Nat.Prime 11623541391+3554 :=
  join_count_delta (a:=11623541391) (b:=11623587840) (c:=11623622456) (u:=2045) (v:=1509) (w:=3554) CensusBounds32768At387420160.bound11623541391_11623587840 CensusBounds32768At387452928.bound11623587840_11623622456 (by decide)
private theorem b56_59 : Nat.count Nat.Prime 11623622456≤Nat.count Nat.Prime 11623464960+6813 :=
  join_count_delta (a:=11623464960) (b:=11623541391) (c:=11623622456) (u:=3259) (v:=3554) (w:=6813) CensusBounds32768At387420160.bound11623464960_11623541391 b57_59 (by decide)
private theorem b54_59 : Nat.count Nat.Prime 11623622456≤Nat.count Nat.Prime 11623342080+12168 :=
  join_count_delta (a:=11623342080) (b:=11623464960) (c:=11623622456) (u:=5355) (v:=6813) (w:=12168) b54_56 b56_59 (by decide)
private theorem b49_59 : Nat.count Nat.Prime 11623622456≤Nat.count Nat.Prime 11623082047+23387 :=
  join_count_delta (a:=11623082047) (b:=11623342080) (c:=11623622456) (u:=11219) (v:=12168) (w:=23387) b49_54 b54_59 (by decide)
private theorem b39_59 : Nat.count Nat.Prime 11623622456≤Nat.count Nat.Prime 11622481920+49285 :=
  join_count_delta (a:=11622481920) (b:=11623082047) (c:=11623622456) (u:=25898) (v:=23387) (w:=49285) b39_49 b49_59 (by decide)
private theorem b59_61 : Nat.count Nat.Prime 11623710720≤Nat.count Nat.Prime 11623622456+3799 :=
  join_count_delta (a:=11623622456) (b:=11623703522) (c:=11623710720) (u:=3485) (v:=314) (w:=3799) CensusBounds32768At387452928.bound11623622456_11623703522 CensusBounds32768At387452928.bound11623703522_11623710720 (by decide)
private theorem b62_64 : Nat.count Nat.Prime 11623892679≤Nat.count Nat.Prime 11623730544+7025 :=
  join_count_delta (a:=11623730544) (b:=11623833600) (c:=11623892679) (u:=4447) (v:=2578) (w:=7025) CensusBounds32768At387452928.bound11623730544_11623833600 CensusBounds32768At387452928.bound11623833600_11623892679 (by decide)
private theorem b61_64 : Nat.count Nat.Prime 11623892679≤Nat.count Nat.Prime 11623710720+7906 :=
  join_count_delta (a:=11623710720) (b:=11623730544) (c:=11623892679) (u:=881) (v:=7025) (w:=7906) CensusBounds32768At387452928.bound11623710720_11623730544 b62_64 (by decide)
private theorem b59_64 : Nat.count Nat.Prime 11623892679≤Nat.count Nat.Prime 11623622456+11705 :=
  join_count_delta (a:=11623622456) (b:=11623710720) (c:=11623892679) (u:=3799) (v:=7906) (w:=11705) b59_61 b61_64 (by decide)
private theorem b64_66 : Nat.count Nat.Prime 11623973749≤Nat.count Nat.Prime 11623892679+3506 :=
  join_count_delta (a:=11623892679) (b:=11623956480) (c:=11623973749) (u:=2755) (v:=751) (w:=3506) CensusBounds32768At387452928.bound11623892679_11623956480 CensusBounds32768At387452928.bound11623956480_11623973749 (by decide)
private theorem b67_69 : Nat.count Nat.Prime 11624298038≤Nat.count Nat.Prime 11624079360+9518 :=
  join_count_delta (a:=11624079360) (b:=11624202240) (c:=11624298038) (u:=5400) (v:=4118) (w:=9518) CensusBounds32768At387452928.bound11624079360_11624202240 CensusBounds32768At387452928.bound11624202240_11624298038 (by decide)
private theorem b66_69 : Nat.count Nat.Prime 11624298038≤Nat.count Nat.Prime 11623973749+14103 :=
  join_count_delta (a:=11623973749) (b:=11624079360) (c:=11624298038) (u:=4585) (v:=9518) (w:=14103) CensusBounds32768At387452928.bound11623973749_11624079360 b67_69 (by decide)
private theorem b64_69 : Nat.count Nat.Prime 11624298038≤Nat.count Nat.Prime 11623892679+17609 :=
  join_count_delta (a:=11623892679) (b:=11623973749) (c:=11624298038) (u:=3506) (v:=14103) (w:=17609) b64_66 b66_69 (by decide)
private theorem b59_69 : Nat.count Nat.Prime 11624298038≤Nat.count Nat.Prime 11623622456+29314 :=
  join_count_delta (a:=11623622456) (b:=11623892679) (c:=11624298038) (u:=11705) (v:=17609) (w:=29314) b59_64 b64_69 (by decide)
private theorem b69_71 : Nat.count Nat.Prime 11624433164≤Nat.count Nat.Prime 11624298038+5873 :=
  join_count_delta (a:=11624298038) (b:=11624325120) (c:=11624433164) (u:=1170) (v:=4703) (w:=5873) CensusBounds32768At387452928.bound11624298038_11624325120 CensusBounds32768At387452928.bound11624325120_11624433164 (by decide)
private theorem b72_74 : Nat.count Nat.Prime 11624676399≤Nat.count Nat.Prime 11624448000+9822 :=
  join_count_delta (a:=11624448000) (b:=11624570880) (c:=11624676399) (u:=5336) (v:=4486) (w:=9822) CensusBounds32768At387452928.bound11624448000_11624570880 CensusBounds32768At387485696.bound11624570880_11624676399 (by decide)
private theorem b71_74 : Nat.count Nat.Prime 11624676399≤Nat.count Nat.Prime 11624433164+10443 :=
  join_count_delta (a:=11624433164) (b:=11624448000) (c:=11624676399) (u:=621) (v:=9822) (w:=10443) CensusBounds32768At387452928.bound11624433164_11624448000 b72_74 (by decide)
private theorem b69_74 : Nat.count Nat.Prime 11624676399≤Nat.count Nat.Prime 11624298038+16316 :=
  join_count_delta (a:=11624298038) (b:=11624433164) (c:=11624676399) (u:=5873) (v:=10443) (w:=16316) b69_71 b71_74 (by decide)
private theorem b74_76 : Nat.count Nat.Prime 11624816640≤Nat.count Nat.Prime 11624676399+6100 :=
  join_count_delta (a:=11624676399) (b:=11624693760) (c:=11624816640) (u:=761) (v:=5339) (w:=6100) CensusBounds32768At387485696.bound11624676399_11624693760 CensusBounds32768At387485696.bound11624693760_11624816640 (by decide)
private theorem b77_79 : Nat.count Nat.Prime 11625185280≤Nat.count Nat.Prime 11624939520+10647 :=
  join_count_delta (a:=11624939520) (b:=11625062400) (c:=11625185280) (u:=5331) (v:=5316) (w:=10647) CensusBounds32768At387485696.bound11624939520_11625062400 CensusBounds32768At387485696.bound11625062400_11625185280 (by decide)
private theorem b76_79 : Nat.count Nat.Prime 11625185280≤Nat.count Nat.Prime 11624816640+15929 :=
  join_count_delta (a:=11624816640) (b:=11624939520) (c:=11625185280) (u:=5282) (v:=10647) (w:=15929) CensusBounds32768At387485696.bound11624816640_11624939520 b77_79 (by decide)
private theorem b74_79 : Nat.count Nat.Prime 11625185280≤Nat.count Nat.Prime 11624676399+22029 :=
  join_count_delta (a:=11624676399) (b:=11624816640) (c:=11625185280) (u:=6100) (v:=15929) (w:=22029) b74_76 b76_79 (by decide)
private theorem b69_79 : Nat.count Nat.Prime 11625185280≤Nat.count Nat.Prime 11624298038+38345 :=
  join_count_delta (a:=11624298038) (b:=11624676399) (c:=11625185280) (u:=16316) (v:=22029) (w:=38345) b69_74 b74_79 (by decide)
private theorem b59_79 : Nat.count Nat.Prime 11625185280≤Nat.count Nat.Prime 11623622456+67659 :=
  join_count_delta (a:=11623622456) (b:=11624298038) (c:=11625185280) (u:=29314) (v:=38345) (w:=67659) b59_69 b69_79 (by decide)
private theorem b39_79 : Nat.count Nat.Prime 11625185280≤Nat.count Nat.Prime 11622481920+116944 :=
  join_count_delta (a:=11622481920) (b:=11623622456) (c:=11625185280) (u:=49285) (v:=67659) (w:=116944) b39_59 b59_79 (by decide)
private theorem b0_79 : Nat.count Nat.Prime 11625185280≤Nat.count Nat.Prime 11619655680+238850 :=
  join_count_delta (a:=11619655680) (b:=11622481920) (c:=11625185280) (u:=121906) (v:=116944) (w:=238850) b0_39 b39_79 (by decide)
private theorem b79_81 : Nat.count Nat.Prime 11625431040≤Nat.count Nat.Prime 11625185280+10517 :=
  join_count_delta (a:=11625185280) (b:=11625308160) (c:=11625431040) (u:=5259) (v:=5258) (w:=10517) CensusBounds32768At387485696.bound11625185280_11625308160 CensusBounds32768At387485696.bound11625308160_11625431040 (by decide)
private theorem b82_84 : Nat.count Nat.Prime 11625799680≤Nat.count Nat.Prime 11625553920+10540 :=
  join_count_delta (a:=11625553920) (b:=11625676800) (c:=11625799680) (u:=5253) (v:=5287) (w:=10540) CensusBounds32768At387518464.bound11625553920_11625676800 CensusBounds32768At387518464.bound11625676800_11625799680 (by decide)
private theorem b81_84 : Nat.count Nat.Prime 11625799680≤Nat.count Nat.Prime 11625431040+15885 :=
  join_count_delta (a:=11625431040) (b:=11625553920) (c:=11625799680) (u:=5345) (v:=10540) (w:=15885) CensusBounds32768At387485696.bound11625431040_11625553920 b82_84 (by decide)
private theorem b79_84 : Nat.count Nat.Prime 11625799680≤Nat.count Nat.Prime 11625185280+26402 :=
  join_count_delta (a:=11625185280) (b:=11625431040) (c:=11625799680) (u:=10517) (v:=15885) (w:=26402) b79_81 b81_84 (by decide)
private theorem b84_86 : Nat.count Nat.Prime 11625973821≤Nat.count Nat.Prime 11625799680+7500 :=
  join_count_delta (a:=11625799680) (b:=11625922560) (c:=11625973821) (u:=5269) (v:=2231) (w:=7500) CensusBounds32768At387518464.bound11625799680_11625922560 CensusBounds32768At387518464.bound11625922560_11625973821 (by decide)
private theorem b87_89 : Nat.count Nat.Prime 11626291200≤Nat.count Nat.Prime 11626045440+10591 :=
  join_count_delta (a:=11626045440) (b:=11626168320) (c:=11626291200) (u:=5230) (v:=5361) (w:=10591) CensusBounds32768At387518464.bound11626045440_11626168320 CensusBounds32768At387518464.bound11626168320_11626291200 (by decide)
private theorem b86_89 : Nat.count Nat.Prime 11626291200≤Nat.count Nat.Prime 11625973821+13644 :=
  join_count_delta (a:=11625973821) (b:=11626045440) (c:=11626291200) (u:=3053) (v:=10591) (w:=13644) CensusBounds32768At387518464.bound11625973821_11626045440 b87_89 (by decide)
private theorem b84_89 : Nat.count Nat.Prime 11626291200≤Nat.count Nat.Prime 11625799680+21144 :=
  join_count_delta (a:=11625799680) (b:=11625973821) (c:=11626291200) (u:=7500) (v:=13644) (w:=21144) b84_86 b86_89 (by decide)
private theorem b79_89 : Nat.count Nat.Prime 11626291200≤Nat.count Nat.Prime 11625185280+47546 :=
  join_count_delta (a:=11625185280) (b:=11625799680) (c:=11626291200) (u:=26402) (v:=21144) (w:=47546) b79_84 b84_89 (by decide)
private theorem b89_91 : Nat.count Nat.Prime 11626379325≤Nat.count Nat.Prime 11626291200+3764 :=
  join_count_delta (a:=11626291200) (b:=11626325256) (c:=11626379325) (u:=1417) (v:=2347) (w:=3764) CensusBounds32768At387518464.bound11626291200_11626325256 CensusBounds32768At387518464.bound11626325256_11626379325 (by decide)
private theorem b92_94 : Nat.count Nat.Prime 11626536960≤Nat.count Nat.Prime 11626414080+5259 :=
  join_count_delta (a:=11626414080) (b:=11626460429) (c:=11626536960) (u:=1982) (v:=3277) (w:=5259) CensusBounds32768At387518464.bound11626414080_11626460429 CensusBounds32768At387518464.bound11626460429_11626536960 (by decide)
private theorem b91_94 : Nat.count Nat.Prime 11626536960≤Nat.count Nat.Prime 11626379325+6737 :=
  join_count_delta (a:=11626379325) (b:=11626414080) (c:=11626536960) (u:=1478) (v:=5259) (w:=6737) CensusBounds32768At387518464.bound11626379325_11626414080 b92_94 (by decide)
private theorem b89_94 : Nat.count Nat.Prime 11626536960≤Nat.count Nat.Prime 11626291200+10501 :=
  join_count_delta (a:=11626291200) (b:=11626379325) (c:=11626536960) (u:=3764) (v:=6737) (w:=10501) b89_91 b91_94 (by decide)
private theorem b94_96 : Nat.count Nat.Prime 11626703749≤Nat.count Nat.Prime 11626536960+7195 :=
  join_count_delta (a:=11626536960) (b:=11626659840) (c:=11626703749) (u:=5352) (v:=1843) (w:=7195) CensusBounds32768At387551232.bound11626536960_11626659840 CensusBounds32768At387551232.bound11626659840_11626703749 (by decide)
private theorem b97_99 : Nat.count Nat.Prime 11626865967≤Nat.count Nat.Prime 11626730785+5796 :=
  join_count_delta (a:=11626730785) (b:=11626782720) (c:=11626865967) (u:=2227) (v:=3569) (w:=5796) CensusBounds32768At387551232.bound11626730785_11626782720 CensusBounds32768At387551232.bound11626782720_11626865967 (by decide)
private theorem b96_99 : Nat.count Nat.Prime 11626865967≤Nat.count Nat.Prime 11626703749+6961 :=
  join_count_delta (a:=11626703749) (b:=11626730785) (c:=11626865967) (u:=1165) (v:=5796) (w:=6961) CensusBounds32768At387551232.bound11626703749_11626730785 b97_99 (by decide)
private theorem b94_99 : Nat.count Nat.Prime 11626865967≤Nat.count Nat.Prime 11626536960+14156 :=
  join_count_delta (a:=11626536960) (b:=11626703749) (c:=11626865967) (u:=7195) (v:=6961) (w:=14156) b94_96 b96_99 (by decide)
private theorem b89_99 : Nat.count Nat.Prime 11626865967≤Nat.count Nat.Prime 11626291200+24657 :=
  join_count_delta (a:=11626291200) (b:=11626536960) (c:=11626865967) (u:=10501) (v:=14156) (w:=24657) b89_94 b94_99 (by decide)
private theorem b79_99 : Nat.count Nat.Prime 11626865967≤Nat.count Nat.Prime 11625185280+72203 :=
  join_count_delta (a:=11625185280) (b:=11626291200) (c:=11626865967) (u:=47546) (v:=24657) (w:=72203) b79_89 b89_99 (by decide)
private theorem b99_101 : Nat.count Nat.Prime 11626947078≤Nat.count Nat.Prime 11626865967+3540 :=
  join_count_delta (a:=11626865967) (b:=11626905600) (c:=11626947078) (u:=1745) (v:=1795) (w:=3540) CensusBounds32768At387551232.bound11626865967_11626905600 CensusBounds32768At387551232.bound11626905600_11626947078 (by decide)
private theorem b102_104 : Nat.count Nat.Prime 11627109303≤Nat.count Nat.Prime 11627028480+3447 :=
  join_count_delta (a:=11627028480) (b:=11627055228) (c:=11627109303) (u:=1132) (v:=2315) (w:=3447) CensusBounds32768At387551232.bound11627028480_11627055228 CensusBounds32768At387551232.bound11627055228_11627109303 (by decide)
private theorem b101_104 : Nat.count Nat.Prime 11627109303≤Nat.count Nat.Prime 11626947078+7003 :=
  join_count_delta (a:=11626947078) (b:=11627028480) (c:=11627109303) (u:=3556) (v:=3447) (w:=7003) CensusBounds32768At387551232.bound11626947078_11627028480 b102_104 (by decide)
private theorem b99_104 : Nat.count Nat.Prime 11627109303≤Nat.count Nat.Prime 11626865967+10543 :=
  join_count_delta (a:=11626865967) (b:=11626947078) (c:=11627109303) (u:=3540) (v:=7003) (w:=10543) b99_101 b101_104 (by decide)
private theorem b104_106 : Nat.count Nat.Prime 11627217456≤Nat.count Nat.Prime 11627109303+4672 :=
  join_count_delta (a:=11627109303) (b:=11627151360) (c:=11627217456) (u:=1817) (v:=2855) (w:=4672) CensusBounds32768At387551232.bound11627109303_11627151360 CensusBounds32768At387551232.bound11627151360_11627217456 (by decide)
private theorem b107_109 : Nat.count Nat.Prime 11627514887≤Nat.count Nat.Prime 11627274240+10258 :=
  join_count_delta (a:=11627274240) (b:=11627397120) (c:=11627514887) (u:=5201) (v:=5057) (w:=10258) CensusBounds32768At387551232.bound11627274240_11627397120 CensusBounds32768At387551232.bound11627397120_11627514887 (by decide)
private theorem b106_109 : Nat.count Nat.Prime 11627514887≤Nat.count Nat.Prime 11627217456+12691 :=
  join_count_delta (a:=11627217456) (b:=11627274240) (c:=11627514887) (u:=2433) (v:=10258) (w:=12691) CensusBounds32768At387551232.bound11627217456_11627274240 b107_109 (by decide)
private theorem b104_109 : Nat.count Nat.Prime 11627514887≤Nat.count Nat.Prime 11627109303+17363 :=
  join_count_delta (a:=11627109303) (b:=11627217456) (c:=11627514887) (u:=4672) (v:=12691) (w:=17363) b104_106 b106_109 (by decide)
private theorem b99_109 : Nat.count Nat.Prime 11627514887≤Nat.count Nat.Prime 11626865967+27906 :=
  join_count_delta (a:=11626865967) (b:=11627109303) (c:=11627514887) (u:=10543) (v:=17363) (w:=27906) b99_104 b104_109 (by decide)
private theorem b109_111 : Nat.count Nat.Prime 11627642880≤Nat.count Nat.Prime 11627514887+5497 :=
  join_count_delta (a:=11627514887) (b:=11627520000) (c:=11627642880) (u:=233) (v:=5264) (w:=5497) CensusBounds32768At387551232.bound11627514887_11627520000 CensusBounds32768At387584000.bound11627520000_11627642880 (by decide)
private theorem b112_114 : Nat.count Nat.Prime 11627785291≤Nat.count Nat.Prime 11627758250+1174 :=
  join_count_delta (a:=11627758250) (b:=11627765760) (c:=11627785291) (u:=322) (v:=852) (w:=1174) CensusBounds32768At387584000.bound11627758250_11627765760 CensusBounds32768At387584000.bound11627765760_11627785291 (by decide)
private theorem b111_114 : Nat.count Nat.Prime 11627785291≤Nat.count Nat.Prime 11627642880+6194 :=
  join_count_delta (a:=11627642880) (b:=11627758250) (c:=11627785291) (u:=5020) (v:=1174) (w:=6194) CensusBounds32768At387584000.bound11627642880_11627758250 b112_114 (by decide)
private theorem b109_114 : Nat.count Nat.Prime 11627785291≤Nat.count Nat.Prime 11627514887+11691 :=
  join_count_delta (a:=11627514887) (b:=11627642880) (c:=11627785291) (u:=5497) (v:=6194) (w:=11691) b109_111 b111_114 (by decide)
private theorem b114_116 : Nat.count Nat.Prime 11628011520≤Nat.count Nat.Prime 11627785291+9862 :=
  join_count_delta (a:=11627785291) (b:=11627888640) (c:=11628011520) (u:=4507) (v:=5355) (w:=9862) CensusBounds32768At387584000.bound11627785291_11627888640 CensusBounds32768At387584000.bound11627888640_11628011520 (by decide)
private theorem b117_119 : Nat.count Nat.Prime 11628163879≤Nat.count Nat.Prime 11628082751+3446 :=
  join_count_delta (a:=11628082751) (b:=11628134400) (c:=11628163879) (u:=2175) (v:=1271) (w:=3446) CensusBounds32768At387584000.bound11628082751_11628134400 CensusBounds32768At387584000.bound11628134400_11628163879 (by decide)
private theorem b116_119 : Nat.count Nat.Prime 11628163879≤Nat.count Nat.Prime 11628011520+6488 :=
  join_count_delta (a:=11628011520) (b:=11628082751) (c:=11628163879) (u:=3042) (v:=3446) (w:=6488) CensusBounds32768At387584000.bound11628011520_11628082751 b117_119 (by decide)
private theorem b114_119 : Nat.count Nat.Prime 11628163879≤Nat.count Nat.Prime 11627785291+16350 :=
  join_count_delta (a:=11627785291) (b:=11628011520) (c:=11628163879) (u:=9862) (v:=6488) (w:=16350) b114_116 b116_119 (by decide)
private theorem b109_119 : Nat.count Nat.Prime 11628163879≤Nat.count Nat.Prime 11627514887+28041 :=
  join_count_delta (a:=11627514887) (b:=11627785291) (c:=11628163879) (u:=11691) (v:=16350) (w:=28041) b109_114 b114_119 (by decide)
private theorem b99_119 : Nat.count Nat.Prime 11628163879≤Nat.count Nat.Prime 11626865967+55947 :=
  join_count_delta (a:=11626865967) (b:=11627514887) (c:=11628163879) (u:=27906) (v:=28041) (w:=55947) b99_109 b109_119 (by decide)
private theorem b79_119 : Nat.count Nat.Prime 11628163879≤Nat.count Nat.Prime 11625185280+128150 :=
  join_count_delta (a:=11625185280) (b:=11626865967) (c:=11628163879) (u:=72203) (v:=55947) (w:=128150) b79_99 b99_119 (by decide)
private theorem b119_121 : Nat.count Nat.Prime 11628272051≤Nat.count Nat.Prime 11628163879+4706 :=
  join_count_delta (a:=11628163879) (b:=11628257280) (c:=11628272051) (u:=4073) (v:=633) (w:=4706) CensusBounds32768At387584000.bound11628163879_11628257280 CensusBounds32768At387584000.bound11628257280_11628272051 (by decide)
private theorem b122_124 : Nat.count Nat.Prime 11628625920≤Nat.count Nat.Prime 11628380160+10648 :=
  join_count_delta (a:=11628380160) (b:=11628503040) (c:=11628625920) (u:=5309) (v:=5339) (w:=10648) CensusBounds32768At387584000.bound11628380160_11628503040 CensusBounds32768At387616768.bound11628503040_11628625920 (by decide)
private theorem b121_124 : Nat.count Nat.Prime 11628625920≤Nat.count Nat.Prime 11628272051+15268 :=
  join_count_delta (a:=11628272051) (b:=11628380160) (c:=11628625920) (u:=4620) (v:=10648) (w:=15268) CensusBounds32768At387584000.bound11628272051_11628380160 b122_124 (by decide)
private theorem b119_124 : Nat.count Nat.Prime 11628625920≤Nat.count Nat.Prime 11628163879+19974 :=
  join_count_delta (a:=11628163879) (b:=11628272051) (c:=11628625920) (u:=4706) (v:=15268) (w:=19974) b119_121 b121_124 (by decide)
private theorem b124_126 : Nat.count Nat.Prime 11628748800≤Nat.count Nat.Prime 11628625920+5408 :=
  join_count_delta (a:=11628625920) (b:=11628731806) (c:=11628748800) (u:=4657) (v:=751) (w:=5408) CensusBounds32768At387616768.bound11628625920_11628731806 CensusBounds32768At387616768.bound11628731806_11628748800 (by decide)
private theorem b127_129 : Nat.count Nat.Prime 11628894081≤Nat.count Nat.Prime 11628812943+3630 :=
  join_count_delta (a:=11628812943) (b:=11628871680) (c:=11628894081) (u:=2627) (v:=1003) (w:=3630) CensusBounds32768At387616768.bound11628812943_11628871680 CensusBounds32768At387616768.bound11628871680_11628894081 (by decide)
private theorem b126_129 : Nat.count Nat.Prime 11628894081≤Nat.count Nat.Prime 11628748800+6380 :=
  join_count_delta (a:=11628748800) (b:=11628812943) (c:=11628894081) (u:=2750) (v:=3630) (w:=6380) CensusBounds32768At387616768.bound11628748800_11628812943 b127_129 (by decide)
private theorem b124_129 : Nat.count Nat.Prime 11628894081≤Nat.count Nat.Prime 11628625920+11788 :=
  join_count_delta (a:=11628625920) (b:=11628748800) (c:=11628894081) (u:=5408) (v:=6380) (w:=11788) b124_126 b126_129 (by decide)
private theorem b119_129 : Nat.count Nat.Prime 11628894081≤Nat.count Nat.Prime 11628163879+31762 :=
  join_count_delta (a:=11628163879) (b:=11628625920) (c:=11628894081) (u:=19974) (v:=11788) (w:=31762) b119_124 b124_129 (by decide)
private theorem b129_131 : Nat.count Nat.Prime 11629002267≤Nat.count Nat.Prime 11628894081+4566 :=
  join_count_delta (a:=11628894081) (b:=11628994560) (c:=11629002267) (u:=4228) (v:=338) (w:=4566) CensusBounds32768At387616768.bound11628894081_11628994560 CensusBounds32768At387616768.bound11628994560_11629002267 (by decide)
private theorem b132_134 : Nat.count Nat.Prime 11629240320≤Nat.count Nat.Prime 11629083408+6677 :=
  join_count_delta (a:=11629083408) (b:=11629117440) (c:=11629240320) (u:=1430) (v:=5247) (w:=6677) CensusBounds32768At387616768.bound11629083408_11629117440 CensusBounds32768At387616768.bound11629117440_11629240320 (by decide)
private theorem b131_134 : Nat.count Nat.Prime 11629240320≤Nat.count Nat.Prime 11629002267+10153 :=
  join_count_delta (a:=11629002267) (b:=11629083408) (c:=11629240320) (u:=3476) (v:=6677) (w:=10153) CensusBounds32768At387616768.bound11629002267_11629083408 b132_134 (by decide)
private theorem b129_134 : Nat.count Nat.Prime 11629240320≤Nat.count Nat.Prime 11628894081+14719 :=
  join_count_delta (a:=11628894081) (b:=11629002267) (c:=11629240320) (u:=4566) (v:=10153) (w:=14719) b129_131 b131_134 (by decide)
private theorem b134_136 : Nat.count Nat.Prime 11629380934≤Nat.count Nat.Prime 11629240320+6088 :=
  join_count_delta (a:=11629240320) (b:=11629363200) (c:=11629380934) (u:=5324) (v:=764) (w:=6088) CensusBounds32768At387616768.bound11629240320_11629363200 CensusBounds32768At387616768.bound11629363200_11629380934 (by decide)
private theorem b137_139 : Nat.count Nat.Prime 11629731840≤Nat.count Nat.Prime 11629486080+10575 :=
  join_count_delta (a:=11629486080) (b:=11629608960) (c:=11629731840) (u:=5261) (v:=5314) (w:=10575) CensusBounds32768At387649536.bound11629486080_11629608960 CensusBounds32768At387649536.bound11629608960_11629731840 (by decide)
private theorem b136_139 : Nat.count Nat.Prime 11629731840≤Nat.count Nat.Prime 11629380934+15150 :=
  join_count_delta (a:=11629380934) (b:=11629486080) (c:=11629731840) (u:=4575) (v:=10575) (w:=15150) CensusBounds32768At387616768.bound11629380934_11629486080 b137_139 (by decide)
private theorem b134_139 : Nat.count Nat.Prime 11629731840≤Nat.count Nat.Prime 11629240320+21238 :=
  join_count_delta (a:=11629240320) (b:=11629380934) (c:=11629731840) (u:=6088) (v:=15150) (w:=21238) b134_136 b136_139 (by decide)
private theorem b129_139 : Nat.count Nat.Prime 11629731840≤Nat.count Nat.Prime 11628894081+35957 :=
  join_count_delta (a:=11628894081) (b:=11629240320) (c:=11629731840) (u:=14719) (v:=21238) (w:=35957) b129_134 b134_139 (by decide)
private theorem b119_139 : Nat.count Nat.Prime 11629731840≤Nat.count Nat.Prime 11628163879+67719 :=
  join_count_delta (a:=11628163879) (b:=11628894081) (c:=11629731840) (u:=31762) (v:=35957) (w:=67719) b119_129 b129_139 (by decide)
private theorem b139_141 : Nat.count Nat.Prime 11629854720≤Nat.count Nat.Prime 11629731840+5395 :=
  join_count_delta (a:=11629731840) (b:=11629786675) (c:=11629854720) (u:=2459) (v:=2936) (w:=5395) CensusBounds32768At387649536.bound11629731840_11629786675 CensusBounds32768At387649536.bound11629786675_11629854720 (by decide)
private theorem b142_144 : Nat.count Nat.Prime 11629977600≤Nat.count Nat.Prime 11629894878+3590 :=
  join_count_delta (a:=11629894878) (b:=11629948980) (c:=11629977600) (u:=2318) (v:=1272) (w:=3590) CensusBounds32768At387649536.bound11629894878_11629948980 CensusBounds32768At387649536.bound11629948980_11629977600 (by decide)
private theorem b141_144 : Nat.count Nat.Prime 11629977600≤Nat.count Nat.Prime 11629854720+5312 :=
  join_count_delta (a:=11629854720) (b:=11629894878) (c:=11629977600) (u:=1722) (v:=3590) (w:=5312) CensusBounds32768At387649536.bound11629854720_11629894878 b142_144 (by decide)
private theorem b139_144 : Nat.count Nat.Prime 11629977600≤Nat.count Nat.Prime 11629731840+10707 :=
  join_count_delta (a:=11629731840) (b:=11629854720) (c:=11629977600) (u:=5395) (v:=5312) (w:=10707) b139_141 b141_144 (by decide)
private theorem b144_146 : Nat.count Nat.Prime 11630100480≤Nat.count Nat.Prime 11629977600+5340 :=
  join_count_delta (a:=11629977600) (b:=11630057185) (c:=11630100480) (u:=3453) (v:=1887) (w:=5340) CensusBounds32768At387649536.bound11629977600_11630057185 CensusBounds32768At387649536.bound11630057185_11630100480 (by decide)
private theorem b147_149 : Nat.count Nat.Prime 11630346240≤Nat.count Nat.Prime 11630223360+5354 :=
  join_count_delta (a:=11630223360) (b:=11630300655) (c:=11630346240) (u:=3410) (v:=1944) (w:=5354) CensusBounds32768At387649536.bound11630223360_11630300655 CensusBounds32768At387649536.bound11630300655_11630346240 (by decide)
private theorem b146_149 : Nat.count Nat.Prime 11630346240≤Nat.count Nat.Prime 11630100480+10637 :=
  join_count_delta (a:=11630100480) (b:=11630223360) (c:=11630346240) (u:=5283) (v:=5354) (w:=10637) CensusBounds32768At387649536.bound11630100480_11630223360 b147_149 (by decide)
private theorem b144_149 : Nat.count Nat.Prime 11630346240≤Nat.count Nat.Prime 11629977600+15977 :=
  join_count_delta (a:=11629977600) (b:=11630100480) (c:=11630346240) (u:=5340) (v:=10637) (w:=15977) b144_146 b146_149 (by decide)
private theorem b139_149 : Nat.count Nat.Prime 11630346240≤Nat.count Nat.Prime 11629731840+26684 :=
  join_count_delta (a:=11629731840) (b:=11629977600) (c:=11630346240) (u:=10707) (v:=15977) (w:=26684) b139_144 b144_149 (by decide)
private theorem b149_151 : Nat.count Nat.Prime 11630592000≤Nat.count Nat.Prime 11630346240+10605 :=
  join_count_delta (a:=11630346240) (b:=11630469120) (c:=11630592000) (u:=5298) (v:=5307) (w:=10605) CensusBounds32768At387649536.bound11630346240_11630469120 CensusBounds32768At387682304.bound11630469120_11630592000 (by decide)
private theorem b152_154 : Nat.count Nat.Prime 11630714880≤Nat.count Nat.Prime 11630598244+5060 :=
  join_count_delta (a:=11630598244) (b:=11630625298) (c:=11630714880) (u:=1194) (v:=3866) (w:=5060) CensusBounds32768At387682304.bound11630598244_11630625298 CensusBounds32768At387682304.bound11630625298_11630714880 (by decide)
private theorem b151_154 : Nat.count Nat.Prime 11630714880≤Nat.count Nat.Prime 11630592000+5332 :=
  join_count_delta (a:=11630592000) (b:=11630598244) (c:=11630714880) (u:=272) (v:=5060) (w:=5332) CensusBounds32768At387682304.bound11630592000_11630598244 b152_154 (by decide)
private theorem b149_154 : Nat.count Nat.Prime 11630714880≤Nat.count Nat.Prime 11630346240+15937 :=
  join_count_delta (a:=11630346240) (b:=11630592000) (c:=11630714880) (u:=10605) (v:=5332) (w:=15937) b149_151 b151_154 (by decide)
private theorem b154_156 : Nat.count Nat.Prime 11630837760≤Nat.count Nat.Prime 11630714880+5313 :=
  join_count_delta (a:=11630714880) (b:=11630787626) (c:=11630837760) (u:=3128) (v:=2185) (w:=5313) CensusBounds32768At387682304.bound11630714880_11630787626 CensusBounds32768At387682304.bound11630787626_11630837760 (by decide)
private theorem b157_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11630841736+10303 :=
  join_count_delta (a:=11630841736) (b:=11630960640) (c:=11631083520) (u:=5008) (v:=5295) (w:=10303) CensusBounds32768At387682304.bound11630841736_11630960640 CensusBounds32768At387682304.bound11630960640_11631083520 (by decide)
private theorem b156_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11630837760+10470 :=
  join_count_delta (a:=11630837760) (b:=11630841736) (c:=11631083520) (u:=167) (v:=10303) (w:=10470) CensusBounds32768At387682304.bound11630837760_11630841736 b157_159 (by decide)
private theorem b154_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11630714880+15783 :=
  join_count_delta (a:=11630714880) (b:=11630837760) (c:=11631083520) (u:=5313) (v:=10470) (w:=15783) b154_156 b156_159 (by decide)
private theorem b149_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11630346240+31720 :=
  join_count_delta (a:=11630346240) (b:=11630714880) (c:=11631083520) (u:=15937) (v:=15783) (w:=31720) b149_154 b154_159 (by decide)
private theorem b139_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11629731840+58404 :=
  join_count_delta (a:=11629731840) (b:=11630346240) (c:=11631083520) (u:=26684) (v:=31720) (w:=58404) b139_149 b149_159 (by decide)
private theorem b119_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11628163879+126123 :=
  join_count_delta (a:=11628163879) (b:=11629731840) (c:=11631083520) (u:=67719) (v:=58404) (w:=126123) b119_139 b139_159 (by decide)
private theorem b79_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11625185280+254273 :=
  join_count_delta (a:=11625185280) (b:=11628163879) (c:=11631083520) (u:=128150) (v:=126123) (w:=254273) b79_119 b119_159 (by decide)
private theorem b0_159 : Nat.count Nat.Prime 11631083520≤Nat.count Nat.Prime 11619655680+493123 :=
  join_count_delta (a:=11619655680) (b:=11625185280) (c:=11631083520) (u:=238850) (v:=254273) (w:=493123) b0_79 b79_159 (by decide)
private theorem b159_161 : Nat.count Nat.Prime 11631274637≤Nat.count Nat.Prime 11631083520+8228 :=
  join_count_delta (a:=11631083520) (b:=11631206400) (c:=11631274637) (u:=5321) (v:=2907) (w:=8228) CensusBounds32768At387682304.bound11631083520_11631206400 CensusBounds32768At387682304.bound11631206400_11631274637 (by decide)
private theorem b161_163 : Nat.count Nat.Prime 11631452160≤Nat.count Nat.Prime 11631274637+7755 :=
  join_count_delta (a:=11631274637) (b:=11631329280) (c:=11631452160) (u:=2375) (v:=5380) (w:=7755) CensusBounds32768At387682304.bound11631274637_11631329280 CensusBounds32768At387682304.bound11631329280_11631452160 (by decide)
private theorem b159_163 : Nat.count Nat.Prime 11631452160≤Nat.count Nat.Prime 11631083520+15983 :=
  join_count_delta (a:=11631083520) (b:=11631274637) (c:=11631452160) (u:=8228) (v:=7755) (w:=15983) b159_161 b161_163 (by decide)
private theorem b163_165 : Nat.count Nat.Prime 11631697920≤Nat.count Nat.Prime 11631452160+10604 :=
  join_count_delta (a:=11631452160) (b:=11631575040) (c:=11631697920) (u:=5328) (v:=5276) (w:=10604) CensusBounds32768At387715072.bound11631452160_11631575040 CensusBounds32768At387715072.bound11631575040_11631697920 (by decide)
private theorem b166_168 : Nat.count Nat.Prime 11631943680≤Nat.count Nat.Prime 11631820800+5346 :=
  join_count_delta (a:=11631820800) (b:=11631842868) (c:=11631943680) (u:=950) (v:=4396) (w:=5346) CensusBounds32768At387715072.bound11631820800_11631842868 CensusBounds32768At387715072.bound11631842868_11631943680 (by decide)
private theorem b165_168 : Nat.count Nat.Prime 11631943680≤Nat.count Nat.Prime 11631697920+10680 :=
  join_count_delta (a:=11631697920) (b:=11631820800) (c:=11631943680) (u:=5334) (v:=5346) (w:=10680) CensusBounds32768At387715072.bound11631697920_11631820800 b166_168 (by decide)
private theorem b163_168 : Nat.count Nat.Prime 11631943680≤Nat.count Nat.Prime 11631452160+21284 :=
  join_count_delta (a:=11631452160) (b:=11631697920) (c:=11631943680) (u:=10604) (v:=10680) (w:=21284) b163_165 b165_168 (by decide)
private theorem b159_168 : Nat.count Nat.Prime 11631943680≤Nat.count Nat.Prime 11631083520+37267 :=
  join_count_delta (a:=11631083520) (b:=11631452160) (c:=11631943680) (u:=15983) (v:=21284) (w:=37267) b159_163 b163_168 (by decide)
private theorem b168_170 : Nat.count Nat.Prime 11632066560≤Nat.count Nat.Prime 11631943680+5363 :=
  join_count_delta (a:=11631943680) (b:=11632005230) (c:=11632066560) (u:=2716) (v:=2647) (w:=5363) CensusBounds32768At387715072.bound11631943680_11632005230 CensusBounds32768At387715072.bound11632005230_11632066560 (by decide)
private theorem b171_173 : Nat.count Nat.Prime 11632248782≤Nat.count Nat.Prime 11632189440+2607 :=
  join_count_delta (a:=11632189440) (b:=11632221720) (c:=11632248782) (u:=1472) (v:=1135) (w:=2607) CensusBounds32768At387715072.bound11632189440_11632221720 CensusBounds32768At387715072.bound11632221720_11632248782 (by decide)
private theorem b170_173 : Nat.count Nat.Prime 11632248782≤Nat.count Nat.Prime 11632066560+7822 :=
  join_count_delta (a:=11632066560) (b:=11632189440) (c:=11632248782) (u:=5215) (v:=2607) (w:=7822) CensusBounds32768At387715072.bound11632066560_11632189440 b171_173 (by decide)
private theorem b168_173 : Nat.count Nat.Prime 11632248782≤Nat.count Nat.Prime 11631943680+13185 :=
  join_count_delta (a:=11631943680) (b:=11632066560) (c:=11632248782) (u:=5363) (v:=7822) (w:=13185) b168_170 b170_173 (by decide)
private theorem b173_175 : Nat.count Nat.Prime 11632384093≤Nat.count Nat.Prime 11632248782+5859 :=
  join_count_delta (a:=11632248782) (b:=11632312320) (c:=11632384093) (u:=2789) (v:=3070) (w:=5859) CensusBounds32768At387715072.bound11632248782_11632312320 CensusBounds32768At387715072.bound11632312320_11632384093 (by decide)
private theorem b176_178 : Nat.count Nat.Prime 11632546470≤Nat.count Nat.Prime 11632411155+5804 :=
  join_count_delta (a:=11632411155) (b:=11632435200) (c:=11632546470) (u:=1059) (v:=4745) (w:=5804) CensusBounds32768At387715072.bound11632411155_11632435200 CensusBounds32768At387747840.bound11632435200_11632546470 (by decide)
private theorem b175_178 : Nat.count Nat.Prime 11632546470≤Nat.count Nat.Prime 11632384093+6981 :=
  join_count_delta (a:=11632384093) (b:=11632411155) (c:=11632546470) (u:=1177) (v:=5804) (w:=6981) CensusBounds32768At387715072.bound11632384093_11632411155 b176_178 (by decide)
private theorem b173_178 : Nat.count Nat.Prime 11632546470≤Nat.count Nat.Prime 11632248782+12840 :=
  join_count_delta (a:=11632248782) (b:=11632384093) (c:=11632546470) (u:=5859) (v:=6981) (w:=12840) b173_175 b175_178 (by decide)
private theorem b168_178 : Nat.count Nat.Prime 11632546470≤Nat.count Nat.Prime 11631943680+26025 :=
  join_count_delta (a:=11631943680) (b:=11632248782) (c:=11632546470) (u:=13185) (v:=12840) (w:=26025) b168_173 b173_178 (by decide)
private theorem b159_178 : Nat.count Nat.Prime 11632546470≤Nat.count Nat.Prime 11631083520+63292 :=
  join_count_delta (a:=11631083520) (b:=11631943680) (c:=11632546470) (u:=37267) (v:=26025) (w:=63292) b159_168 b168_178 (by decide)
private theorem b178_180 : Nat.count Nat.Prime 11632680960≤Nat.count Nat.Prime 11632546470+5780 :=
  join_count_delta (a:=11632546470) (b:=11632558080) (c:=11632680960) (u:=508) (v:=5272) (w:=5780) CensusBounds32768At387747840.bound11632546470_11632558080 CensusBounds32768At387747840.bound11632558080_11632680960 (by decide)
private theorem b181_183 : Nat.count Nat.Prime 11632926720≤Nat.count Nat.Prime 11632803840+5284 :=
  join_count_delta (a:=11632803840) (b:=11632871237) (c:=11632926720) (u:=2925) (v:=2359) (w:=5284) CensusBounds32768At387747840.bound11632803840_11632871237 CensusBounds32768At387747840.bound11632871237_11632926720 (by decide)
private theorem b180_183 : Nat.count Nat.Prime 11632926720≤Nat.count Nat.Prime 11632680960+10512 :=
  join_count_delta (a:=11632680960) (b:=11632803840) (c:=11632926720) (u:=5228) (v:=5284) (w:=10512) CensusBounds32768At387747840.bound11632680960_11632803840 b181_183 (by decide)
private theorem b178_183 : Nat.count Nat.Prime 11632926720≤Nat.count Nat.Prime 11632546470+16292 :=
  join_count_delta (a:=11632546470) (b:=11632680960) (c:=11632926720) (u:=5780) (v:=10512) (w:=16292) b178_180 b180_183 (by decide)
private theorem b183_185 : Nat.count Nat.Prime 11633060694≤Nat.count Nat.Prime 11632926720+5806 :=
  join_count_delta (a:=11632926720) (b:=11633049600) (c:=11633060694) (u:=5311) (v:=495) (w:=5806) CensusBounds32768At387747840.bound11632926720_11633049600 CensusBounds32768At387747840.bound11633049600_11633060694 (by decide)
private theorem b186_188 : Nat.count Nat.Prime 11633277223≤Nat.count Nat.Prime 11633172480+4486 :=
  join_count_delta (a:=11633172480) (b:=11633196023) (c:=11633277223) (u:=1050) (v:=3436) (w:=4486) CensusBounds32768At387747840.bound11633172480_11633196023 CensusBounds32768At387747840.bound11633196023_11633277223 (by decide)
private theorem b185_188 : Nat.count Nat.Prime 11633277223≤Nat.count Nat.Prime 11633060694+9339 :=
  join_count_delta (a:=11633060694) (b:=11633172480) (c:=11633277223) (u:=4853) (v:=4486) (w:=9339) CensusBounds32768At387747840.bound11633060694_11633172480 b186_188 (by decide)
private theorem b183_188 : Nat.count Nat.Prime 11633277223≤Nat.count Nat.Prime 11632926720+15145 :=
  join_count_delta (a:=11632926720) (b:=11633060694) (c:=11633277223) (u:=5806) (v:=9339) (w:=15145) b183_185 b185_188 (by decide)
private theorem b178_188 : Nat.count Nat.Prime 11633277223≤Nat.count Nat.Prime 11632546470+31437 :=
  join_count_delta (a:=11632546470) (b:=11632926720) (c:=11633277223) (u:=16292) (v:=15145) (w:=31437) b178_183 b183_188 (by decide)
private theorem b188_190 : Nat.count Nat.Prime 11633304289≤Nat.count Nat.Prime 11633277223+1167 :=
  join_count_delta (a:=11633277223) (b:=11633295360) (c:=11633304289) (u:=796) (v:=371) (w:=1167) CensusBounds32768At387747840.bound11633277223_11633295360 CensusBounds32768At387747840.bound11633295360_11633304289 (by decide)
private theorem b191_193 : Nat.count Nat.Prime 11633629099≤Nat.count Nat.Prime 11633418240+9100 :=
  join_count_delta (a:=11633418240) (b:=11633541120) (c:=11633629099) (u:=5285) (v:=3815) (w:=9100) CensusBounds32768At387780608.bound11633418240_11633541120 CensusBounds32768At387780608.bound11633541120_11633629099 (by decide)
private theorem b190_193 : Nat.count Nat.Prime 11633629099≤Nat.count Nat.Prime 11633304289+14018 :=
  join_count_delta (a:=11633304289) (b:=11633418240) (c:=11633629099) (u:=4918) (v:=9100) (w:=14018) CensusBounds32768At387747840.bound11633304289_11633418240 b191_193 (by decide)
private theorem b188_193 : Nat.count Nat.Prime 11633629099≤Nat.count Nat.Prime 11633277223+15185 :=
  join_count_delta (a:=11633277223) (b:=11633304289) (c:=11633629099) (u:=1167) (v:=14018) (w:=15185) b188_190 b190_193 (by decide)
private theorem b193_195 : Nat.count Nat.Prime 11633764442≤Nat.count Nat.Prime 11633629099+5836 :=
  join_count_delta (a:=11633629099) (b:=11633664000) (c:=11633764442) (u:=1514) (v:=4322) (w:=5836) CensusBounds32768At387780608.bound11633629099_11633664000 CensusBounds32768At387780608.bound11633664000_11633764442 (by decide)
private theorem b196_198 : Nat.count Nat.Prime 11633872719≤Nat.count Nat.Prime 11633786880+3732 :=
  join_count_delta (a:=11633786880) (b:=11633845650) (c:=11633872719) (u:=2546) (v:=1186) (w:=3732) CensusBounds32768At387780608.bound11633786880_11633845650 CensusBounds32768At387780608.bound11633845650_11633872719 (by decide)
private theorem b195_198 : Nat.count Nat.Prime 11633872719≤Nat.count Nat.Prime 11633764442+4682 :=
  join_count_delta (a:=11633764442) (b:=11633786880) (c:=11633872719) (u:=950) (v:=3732) (w:=4682) CensusBounds32768At387780608.bound11633764442_11633786880 b196_198 (by decide)
private theorem b193_198 : Nat.count Nat.Prime 11633872719≤Nat.count Nat.Prime 11633629099+10518 :=
  join_count_delta (a:=11633629099) (b:=11633764442) (c:=11633872719) (u:=5836) (v:=4682) (w:=10518) b193_195 b195_198 (by decide)
private theorem b188_198 : Nat.count Nat.Prime 11633872719≤Nat.count Nat.Prime 11633277223+25703 :=
  join_count_delta (a:=11633277223) (b:=11633629099) (c:=11633872719) (u:=15185) (v:=10518) (w:=25703) b188_193 b193_198 (by decide)
private theorem b178_198 : Nat.count Nat.Prime 11633872719≤Nat.count Nat.Prime 11632546470+57140 :=
  join_count_delta (a:=11632546470) (b:=11633277223) (c:=11633872719) (u:=31437) (v:=25703) (w:=57140) b178_188 b188_198 (by decide)
private theorem b159_198 : Nat.count Nat.Prime 11633872719≤Nat.count Nat.Prime 11631083520+120432 :=
  join_count_delta (a:=11631083520) (b:=11632546470) (c:=11633872719) (u:=63292) (v:=57140) (w:=120432) b159_178 b178_198 (by decide)
private theorem b198_200 : Nat.count Nat.Prime 11633953928≤Nat.count Nat.Prime 11633872719+3494 :=
  join_count_delta (a:=11633872719) (b:=11633909760) (c:=11633953928) (u:=1581) (v:=1913) (w:=3494) CensusBounds32768At387780608.bound11633872719_11633909760 CensusBounds32768At387780608.bound11633909760_11633953928 (by decide)
private theorem b201_203 : Nat.count Nat.Prime 11634278400≤Nat.count Nat.Prime 11634032640+10546 :=
  join_count_delta (a:=11634032640) (b:=11634155520) (c:=11634278400) (u:=5270) (v:=5276) (w:=10546) CensusBounds32768At387780608.bound11634032640_11634155520 CensusBounds32768At387780608.bound11634155520_11634278400 (by decide)
private theorem b200_203 : Nat.count Nat.Prime 11634278400≤Nat.count Nat.Prime 11633953928+13955 :=
  join_count_delta (a:=11633953928) (b:=11634032640) (c:=11634278400) (u:=3409) (v:=10546) (w:=13955) CensusBounds32768At387780608.bound11633953928_11634032640 b201_203 (by decide)
private theorem b198_203 : Nat.count Nat.Prime 11634278400≤Nat.count Nat.Prime 11633872719+17449 :=
  join_count_delta (a:=11633872719) (b:=11633953928) (c:=11634278400) (u:=3494) (v:=13955) (w:=17449) b198_200 b200_203 (by decide)
private theorem b203_205 : Nat.count Nat.Prime 11634495348≤Nat.count Nat.Prime 11634278400+9448 :=
  join_count_delta (a:=11634278400) (b:=11634401280) (c:=11634495348) (u:=5376) (v:=4072) (w:=9448) CensusBounds32768At387780608.bound11634278400_11634401280 CensusBounds32768At387813376.bound11634401280_11634495348 (by decide)
private theorem b206_208 : Nat.count Nat.Prime 11634766078≤Nat.count Nat.Prime 11634524160+10381 :=
  join_count_delta (a:=11634524160) (b:=11634647040) (c:=11634766078) (u:=5254) (v:=5127) (w:=10381) CensusBounds32768At387813376.bound11634524160_11634647040 CensusBounds32768At387813376.bound11634647040_11634766078 (by decide)
private theorem b205_208 : Nat.count Nat.Prime 11634766078≤Nat.count Nat.Prime 11634495348+11652 :=
  join_count_delta (a:=11634495348) (b:=11634524160) (c:=11634766078) (u:=1271) (v:=10381) (w:=11652) CensusBounds32768At387813376.bound11634495348_11634524160 b206_208 (by decide)
private theorem b203_208 : Nat.count Nat.Prime 11634766078≤Nat.count Nat.Prime 11634278400+21100 :=
  join_count_delta (a:=11634278400) (b:=11634495348) (c:=11634766078) (u:=9448) (v:=11652) (w:=21100) b203_205 b205_208 (by decide)
private theorem b198_208 : Nat.count Nat.Prime 11634766078≤Nat.count Nat.Prime 11633872719+38549 :=
  join_count_delta (a:=11633872719) (b:=11634278400) (c:=11634766078) (u:=17449) (v:=21100) (w:=38549) b198_203 b203_208 (by decide)
private theorem b208_210 : Nat.count Nat.Prime 11634892800≤Nat.count Nat.Prime 11634766078+5448 :=
  join_count_delta (a:=11634766078) (b:=11634769920) (c:=11634892800) (u:=180) (v:=5268) (w:=5448) CensusBounds32768At387813376.bound11634766078_11634769920 CensusBounds32768At387813376.bound11634769920_11634892800 (by decide)
private theorem b211_213 : Nat.count Nat.Prime 11635138560≤Nat.count Nat.Prime 11634982670+6751 :=
  join_count_delta (a:=11634982670) (b:=11635015680) (c:=11635138560) (u:=1391) (v:=5360) (w:=6751) CensusBounds32768At387813376.bound11634982670_11635015680 CensusBounds32768At387813376.bound11635015680_11635138560 (by decide)
private theorem b210_213 : Nat.count Nat.Prime 11635138560≤Nat.count Nat.Prime 11634892800+10650 :=
  join_count_delta (a:=11634892800) (b:=11634982670) (c:=11635138560) (u:=3899) (v:=6751) (w:=10650) CensusBounds32768At387813376.bound11634892800_11634982670 b211_213 (by decide)
private theorem b208_213 : Nat.count Nat.Prime 11635138560≤Nat.count Nat.Prime 11634766078+16098 :=
  join_count_delta (a:=11634766078) (b:=11634892800) (c:=11635138560) (u:=5448) (v:=10650) (w:=16098) b208_210 b210_213 (by decide)
private theorem b213_215 : Nat.count Nat.Prime 11635261440≤Nat.count Nat.Prime 11635138560+5354 :=
  join_count_delta (a:=11635138560) (b:=11635226346) (c:=11635261440) (u:=3813) (v:=1541) (w:=5354) CensusBounds32768At387813376.bound11635138560_11635226346 CensusBounds32768At387813376.bound11635226346_11635261440 (by decide)
private theorem b216_218 : Nat.count Nat.Prime 11635507200≤Nat.count Nat.Prime 11635384320+5268 :=
  join_count_delta (a:=11635384320) (b:=11635388803) (c:=11635507200) (u:=210) (v:=5058) (w:=5268) CensusBounds32768At387846144.bound11635384320_11635388803 CensusBounds32768At387846144.bound11635388803_11635507200 (by decide)
private theorem b215_218 : Nat.count Nat.Prime 11635507200≤Nat.count Nat.Prime 11635261440+10491 :=
  join_count_delta (a:=11635261440) (b:=11635384320) (c:=11635507200) (u:=5223) (v:=5268) (w:=10491) CensusBounds32768At387813376.bound11635261440_11635384320 b216_218 (by decide)
private theorem b213_218 : Nat.count Nat.Prime 11635507200≤Nat.count Nat.Prime 11635138560+15845 :=
  join_count_delta (a:=11635138560) (b:=11635261440) (c:=11635507200) (u:=5354) (v:=10491) (w:=15845) b213_215 b215_218 (by decide)
private theorem b208_218 : Nat.count Nat.Prime 11635507200≤Nat.count Nat.Prime 11634766078+31943 :=
  join_count_delta (a:=11634766078) (b:=11635138560) (c:=11635507200) (u:=16098) (v:=15845) (w:=31943) b208_213 b213_218 (by decide)
private theorem b198_218 : Nat.count Nat.Prime 11635507200≤Nat.count Nat.Prime 11633872719+70492 :=
  join_count_delta (a:=11633872719) (b:=11634766078) (c:=11635507200) (u:=38549) (v:=31943) (w:=70492) b198_208 b208_218 (by decide)
private theorem b218_220 : Nat.count Nat.Prime 11635630080≤Nat.count Nat.Prime 11635507200+5330 :=
  join_count_delta (a:=11635507200) (b:=11635578341) (c:=11635630080) (u:=3085) (v:=2245) (w:=5330) CensusBounds32768At387846144.bound11635507200_11635578341 CensusBounds32768At387846144.bound11635578341_11635630080 (by decide)
private theorem b221_223 : Nat.count Nat.Prime 11635875840≤Nat.count Nat.Prime 11635713729+7111 :=
  join_count_delta (a:=11635713729) (b:=11635752960) (c:=11635875840) (u:=1745) (v:=5366) (w:=7111) CensusBounds32768At387846144.bound11635713729_11635752960 CensusBounds32768At387846144.bound11635752960_11635875840 (by decide)
private theorem b220_223 : Nat.count Nat.Prime 11635875840≤Nat.count Nat.Prime 11635630080+10722 :=
  join_count_delta (a:=11635630080) (b:=11635713729) (c:=11635875840) (u:=3611) (v:=7111) (w:=10722) CensusBounds32768At387846144.bound11635630080_11635713729 b221_223 (by decide)
private theorem b218_223 : Nat.count Nat.Prime 11635875840≤Nat.count Nat.Prime 11635507200+16052 :=
  join_count_delta (a:=11635507200) (b:=11635630080) (c:=11635875840) (u:=5330) (v:=10722) (w:=16052) b218_220 b220_223 (by decide)
private theorem b223_225 : Nat.count Nat.Prime 11636119913≤Nat.count Nat.Prime 11635875840+10506 :=
  join_count_delta (a:=11635875840) (b:=11635998720) (c:=11636119913) (u:=5279) (v:=5227) (w:=10506) CensusBounds32768At387846144.bound11635875840_11635998720 CensusBounds32768At387846144.bound11635998720_11636119913 (by decide)
private theorem b226_228 : Nat.count Nat.Prime 11636282394≤Nat.count Nat.Prime 11636121600+6960 :=
  join_count_delta (a:=11636121600) (b:=11636244480) (c:=11636282394) (u:=5288) (v:=1672) (w:=6960) CensusBounds32768At387846144.bound11636121600_11636244480 CensusBounds32768At387846144.bound11636244480_11636282394 (by decide)
private theorem b225_228 : Nat.count Nat.Prime 11636282394≤Nat.count Nat.Prime 11636119913+7039 :=
  join_count_delta (a:=11636119913) (b:=11636121600) (c:=11636282394) (u:=79) (v:=6960) (w:=7039) CensusBounds32768At387846144.bound11636119913_11636121600 b226_228 (by decide)
private theorem b223_228 : Nat.count Nat.Prime 11636282394≤Nat.count Nat.Prime 11635875840+17545 :=
  join_count_delta (a:=11635875840) (b:=11636119913) (c:=11636282394) (u:=10506) (v:=7039) (w:=17545) b223_225 b225_228 (by decide)
private theorem b218_228 : Nat.count Nat.Prime 11636282394≤Nat.count Nat.Prime 11635507200+33597 :=
  join_count_delta (a:=11635507200) (b:=11635875840) (c:=11636282394) (u:=16052) (v:=17545) (w:=33597) b218_223 b223_228 (by decide)
private theorem b228_230 : Nat.count Nat.Prime 11636390718≤Nat.count Nat.Prime 11636282394+4650 :=
  join_count_delta (a:=11636282394) (b:=11636367360) (c:=11636390718) (u:=3706) (v:=944) (w:=4650) CensusBounds32768At387846144.bound11636282394_11636367360 CensusBounds32768At387878912.bound11636367360_11636390718 (by decide)
private theorem b231_233 : Nat.count Nat.Prime 11636553207≤Nat.count Nat.Prime 11636490240+2701 :=
  join_count_delta (a:=11636490240) (b:=11636526125) (c:=11636553207) (u:=1546) (v:=1155) (w:=2701) CensusBounds32768At387878912.bound11636490240_11636526125 CensusBounds32768At387878912.bound11636526125_11636553207 (by decide)
private theorem b230_233 : Nat.count Nat.Prime 11636553207≤Nat.count Nat.Prime 11636390718+6964 :=
  join_count_delta (a:=11636390718) (b:=11636490240) (c:=11636553207) (u:=4263) (v:=2701) (w:=6964) CensusBounds32768At387878912.bound11636390718_11636490240 b231_233 (by decide)
private theorem b228_233 : Nat.count Nat.Prime 11636553207≤Nat.count Nat.Prime 11636282394+11614 :=
  join_count_delta (a:=11636282394) (b:=11636390718) (c:=11636553207) (u:=4650) (v:=6964) (w:=11614) b228_230 b230_233 (by decide)
private theorem b233_235 : Nat.count Nat.Prime 11636736000≤Nat.count Nat.Prime 11636553207+7964 :=
  join_count_delta (a:=11636553207) (b:=11636613120) (c:=11636736000) (u:=2616) (v:=5348) (w:=7964) CensusBounds32768At387878912.bound11636553207_11636613120 CensusBounds32768At387878912.bound11636613120_11636736000 (by decide)
private theorem b236_238 : Nat.count Nat.Prime 11637094870≤Nat.count Nat.Prime 11636858880+10147 :=
  join_count_delta (a:=11636858880) (b:=11636981760) (c:=11637094870) (u:=5268) (v:=4879) (w:=10147) CensusBounds32768At387878912.bound11636858880_11636981760 CensusBounds32768At387878912.bound11636981760_11637094870 (by decide)
private theorem b235_238 : Nat.count Nat.Prime 11637094870≤Nat.count Nat.Prime 11636736000+15349 :=
  join_count_delta (a:=11636736000) (b:=11636858880) (c:=11637094870) (u:=5202) (v:=10147) (w:=15349) CensusBounds32768At387878912.bound11636736000_11636858880 b236_238 (by decide)
private theorem b233_238 : Nat.count Nat.Prime 11637094870≤Nat.count Nat.Prime 11636553207+23313 :=
  join_count_delta (a:=11636553207) (b:=11636736000) (c:=11637094870) (u:=7964) (v:=15349) (w:=23313) b233_235 b235_238 (by decide)
private theorem b228_238 : Nat.count Nat.Prime 11637094870≤Nat.count Nat.Prime 11636282394+34927 :=
  join_count_delta (a:=11636282394) (b:=11636553207) (c:=11637094870) (u:=11614) (v:=23313) (w:=34927) b228_233 b233_238 (by decide)
private theorem b218_238 : Nat.count Nat.Prime 11637094870≤Nat.count Nat.Prime 11635507200+68524 :=
  join_count_delta (a:=11635507200) (b:=11636282394) (c:=11637094870) (u:=33597) (v:=34927) (w:=68524) b218_228 b228_238 (by decide)
private theorem b198_238 : Nat.count Nat.Prime 11637094870≤Nat.count Nat.Prime 11633872719+139016 :=
  join_count_delta (a:=11633872719) (b:=11635507200) (c:=11637094870) (u:=70492) (v:=68524) (w:=139016) b198_218 b218_238 (by decide)
private theorem b159_238 : Nat.count Nat.Prime 11637094870≤Nat.count Nat.Prime 11631083520+259448 :=
  join_count_delta (a:=11631083520) (b:=11633872719) (c:=11637094870) (u:=120432) (v:=139016) (w:=259448) b159_198 b198_238 (by decide)
private theorem b238_240 : Nat.count Nat.Prime 11637227520≤Nat.count Nat.Prime 11637094870+5673 :=
  join_count_delta (a:=11637094870) (b:=11637104640) (c:=11637227520) (u:=417) (v:=5256) (w:=5673) CensusBounds32768At387878912.bound11637094870_11637104640 CensusBounds32768At387878912.bound11637104640_11637227520 (by decide)
private theorem b241_243 : Nat.count Nat.Prime 11637473280≤Nat.count Nat.Prime 11637350400+5306 :=
  join_count_delta (a:=11637350400) (b:=11637419891) (c:=11637473280) (u:=3023) (v:=2283) (w:=5306) CensusBounds32768At387911680.bound11637350400_11637419891 CensusBounds32768At387911680.bound11637419891_11637473280 (by decide)
private theorem b240_243 : Nat.count Nat.Prime 11637473280≤Nat.count Nat.Prime 11637227520+10528 :=
  join_count_delta (a:=11637227520) (b:=11637350400) (c:=11637473280) (u:=5222) (v:=5306) (w:=10528) CensusBounds32768At387878912.bound11637227520_11637350400 b241_243 (by decide)
private theorem b238_243 : Nat.count Nat.Prime 11637473280≤Nat.count Nat.Prime 11637094870+16201 :=
  join_count_delta (a:=11637094870) (b:=11637227520) (c:=11637473280) (u:=5673) (v:=10528) (w:=16201) b238_240 b240_243 (by decide)
private theorem b243_245 : Nat.count Nat.Prime 11637663670≤Nat.count Nat.Prime 11637473280+8227 :=
  join_count_delta (a:=11637473280) (b:=11637596160) (c:=11637663670) (u:=5301) (v:=2926) (w:=8227) CensusBounds32768At387911680.bound11637473280_11637596160 CensusBounds32768At387911680.bound11637596160_11637663670 (by decide)
private theorem b246_248 : Nat.count Nat.Prime 11637744931≤Nat.count Nat.Prime 11637690757+2277 :=
  join_count_delta (a:=11637690757) (b:=11637719040) (c:=11637744931) (u:=1201) (v:=1076) (w:=2277) CensusBounds32768At387911680.bound11637690757_11637719040 CensusBounds32768At387911680.bound11637719040_11637744931 (by decide)
private theorem b245_248 : Nat.count Nat.Prime 11637744931≤Nat.count Nat.Prime 11637663670+3430 :=
  join_count_delta (a:=11637663670) (b:=11637690757) (c:=11637744931) (u:=1153) (v:=2277) (w:=3430) CensusBounds32768At387911680.bound11637663670_11637690757 b246_248 (by decide)
private theorem b243_248 : Nat.count Nat.Prime 11637744931≤Nat.count Nat.Prime 11637473280+11657 :=
  join_count_delta (a:=11637473280) (b:=11637663670) (c:=11637744931) (u:=8227) (v:=3430) (w:=11657) b243_245 b245_248 (by decide)
private theorem b238_248 : Nat.count Nat.Prime 11637744931≤Nat.count Nat.Prime 11637094870+27858 :=
  join_count_delta (a:=11637094870) (b:=11637473280) (c:=11637744931) (u:=16201) (v:=11657) (w:=27858) b238_243 b243_248 (by decide)
private theorem b248_250 : Nat.count Nat.Prime 11637841920≤Nat.count Nat.Prime 11637744931+4182 :=
  join_count_delta (a:=11637744931) (b:=11637826194) (c:=11637841920) (u:=3460) (v:=722) (w:=4182) CensusBounds32768At387911680.bound11637744931_11637826194 CensusBounds32768At387911680.bound11637826194_11637841920 (by decide)
private theorem b251_253 : Nat.count Nat.Prime 11638069990≤Nat.count Nat.Prime 11637934546+5853 :=
  join_count_delta (a:=11637934546) (b:=11637964800) (c:=11638069990) (u:=1308) (v:=4545) (w:=5853) CensusBounds32768At387911680.bound11637934546_11637964800 CensusBounds32768At387911680.bound11637964800_11638069990 (by decide)
private theorem b250_253 : Nat.count Nat.Prime 11638069990≤Nat.count Nat.Prime 11637841920+9902 :=
  join_count_delta (a:=11637841920) (b:=11637934546) (c:=11638069990) (u:=4049) (v:=5853) (w:=9902) CensusBounds32768At387911680.bound11637841920_11637934546 b251_253 (by decide)
private theorem b248_253 : Nat.count Nat.Prime 11638069990≤Nat.count Nat.Prime 11637744931+14084 :=
  join_count_delta (a:=11637744931) (b:=11637841920) (c:=11638069990) (u:=4182) (v:=9902) (w:=14084) b248_250 b250_253 (by decide)
private theorem b253_255 : Nat.count Nat.Prime 11638210560≤Nat.count Nat.Prime 11638069990+6039 :=
  join_count_delta (a:=11638069990) (b:=11638087680) (c:=11638210560) (u:=750) (v:=5289) (w:=6039) CensusBounds32768At387911680.bound11638069990_11638087680 CensusBounds32768At387911680.bound11638087680_11638210560 (by decide)
private theorem b256_258 : Nat.count Nat.Prime 11638456320≤Nat.count Nat.Prime 11638333440+5243 :=
  join_count_delta (a:=11638333440) (b:=11638422156) (c:=11638456320) (u:=3785) (v:=1458) (w:=5243) CensusBounds32768At387944448.bound11638333440_11638422156 CensusBounds32768At387944448.bound11638422156_11638456320 (by decide)
private theorem b255_258 : Nat.count Nat.Prime 11638456320≤Nat.count Nat.Prime 11638210560+10482 :=
  join_count_delta (a:=11638210560) (b:=11638333440) (c:=11638456320) (u:=5239) (v:=5243) (w:=10482) CensusBounds32768At387911680.bound11638210560_11638333440 b256_258 (by decide)
private theorem b253_258 : Nat.count Nat.Prime 11638456320≤Nat.count Nat.Prime 11638069990+16521 :=
  join_count_delta (a:=11638069990) (b:=11638210560) (c:=11638456320) (u:=6039) (v:=10482) (w:=16521) b253_255 b255_258 (by decide)
private theorem b248_258 : Nat.count Nat.Prime 11638456320≤Nat.count Nat.Prime 11637744931+30605 :=
  join_count_delta (a:=11637744931) (b:=11638069990) (c:=11638456320) (u:=14084) (v:=16521) (w:=30605) b248_253 b253_258 (by decide)
private theorem b238_258 : Nat.count Nat.Prime 11638456320≤Nat.count Nat.Prime 11637094870+58463 :=
  join_count_delta (a:=11637094870) (b:=11637744931) (c:=11638456320) (u:=27858) (v:=30605) (w:=58463) b238_248 b248_258 (by decide)
private theorem b258_260 : Nat.count Nat.Prime 11638579200≤Nat.count Nat.Prime 11638456320+5255 :=
  join_count_delta (a:=11638456320) (b:=11638557611) (c:=11638579200) (u:=4302) (v:=953) (w:=5255) CensusBounds32768At387944448.bound11638456320_11638557611 CensusBounds32768At387944448.bound11638557611_11638579200 (by decide)
private theorem b261_263 : Nat.count Nat.Prime 11638882714≤Nat.count Nat.Prime 11638702080+7818 :=
  join_count_delta (a:=11638702080) (b:=11638824960) (c:=11638882714) (u:=5362) (v:=2456) (w:=7818) CensusBounds32768At387944448.bound11638702080_11638824960 CensusBounds32768At387944448.bound11638824960_11638882714 (by decide)
private theorem b260_263 : Nat.count Nat.Prime 11638882714≤Nat.count Nat.Prime 11638579200+13159 :=
  join_count_delta (a:=11638579200) (b:=11638702080) (c:=11638882714) (u:=5341) (v:=7818) (w:=13159) CensusBounds32768At387944448.bound11638579200_11638702080 b261_263 (by decide)
private theorem b258_263 : Nat.count Nat.Prime 11638882714≤Nat.count Nat.Prime 11638456320+18414 :=
  join_count_delta (a:=11638456320) (b:=11638579200) (c:=11638882714) (u:=5255) (v:=13159) (w:=18414) b258_260 b260_263 (by decide)
private theorem b263_265 : Nat.count Nat.Prime 11638991086≤Nat.count Nat.Prime 11638882714+4710 :=
  join_count_delta (a:=11638882714) (b:=11638947840) (c:=11638991086) (u:=2790) (v:=1920) (w:=4710) CensusBounds32768At387944448.bound11638882714_11638947840 CensusBounds32768At387944448.bound11638947840_11638991086 (by decide)
private theorem b266_268 : Nat.count Nat.Prime 11639316480≤Nat.count Nat.Prime 11639070720+10464 :=
  join_count_delta (a:=11639070720) (b:=11639193600) (c:=11639316480) (u:=5254) (v:=5210) (w:=10464) CensusBounds32768At387944448.bound11639070720_11639193600 CensusBounds32768At387944448.bound11639193600_11639316480 (by decide)
private theorem b265_268 : Nat.count Nat.Prime 11639316480≤Nat.count Nat.Prime 11638991086+13909 :=
  join_count_delta (a:=11638991086) (b:=11639070720) (c:=11639316480) (u:=3445) (v:=10464) (w:=13909) CensusBounds32768At387944448.bound11638991086_11639070720 b266_268 (by decide)
private theorem b263_268 : Nat.count Nat.Prime 11639316480≤Nat.count Nat.Prime 11638882714+18619 :=
  join_count_delta (a:=11638882714) (b:=11638991086) (c:=11639316480) (u:=4710) (v:=13909) (w:=18619) b263_265 b265_268 (by decide)
private theorem b258_268 : Nat.count Nat.Prime 11639316480≤Nat.count Nat.Prime 11638456320+37033 :=
  join_count_delta (a:=11638456320) (b:=11638882714) (c:=11639316480) (u:=18414) (v:=18619) (w:=37033) b258_263 b263_268 (by decide)
private theorem b268_270 : Nat.count Nat.Prime 11639562240≤Nat.count Nat.Prime 11639316480+10541 :=
  join_count_delta (a:=11639316480) (b:=11639439360) (c:=11639562240) (u:=5270) (v:=5271) (w:=10541) CensusBounds32768At387977216.bound11639316480_11639439360 CensusBounds32768At387977216.bound11639439360_11639562240 (by decide)
private theorem b271_273 : Nat.count Nat.Prime 11639808000≤Nat.count Nat.Prime 11639685120+5309 :=
  join_count_delta (a:=11639685120) (b:=11639803940) (c:=11639808000) (u:=5135) (v:=174) (w:=5309) CensusBounds32768At387977216.bound11639685120_11639803940 CensusBounds32768At387977216.bound11639803940_11639808000 (by decide)
private theorem b270_273 : Nat.count Nat.Prime 11639808000≤Nat.count Nat.Prime 11639562240+10580 :=
  join_count_delta (a:=11639562240) (b:=11639685120) (c:=11639808000) (u:=5271) (v:=5309) (w:=10580) CensusBounds32768At387977216.bound11639562240_11639685120 b271_273 (by decide)
private theorem b268_273 : Nat.count Nat.Prime 11639808000≤Nat.count Nat.Prime 11639316480+21121 :=
  join_count_delta (a:=11639316480) (b:=11639562240) (c:=11639808000) (u:=10541) (v:=10580) (w:=21121) b268_270 b270_273 (by decide)
private theorem b273_275 : Nat.count Nat.Prime 11639966524≤Nat.count Nat.Prime 11639808000+6909 :=
  join_count_delta (a:=11639808000) (b:=11639930880) (c:=11639966524) (u:=5360) (v:=1549) (w:=6909) CensusBounds32768At387977216.bound11639808000_11639930880 CensusBounds32768At387977216.bound11639930880_11639966524 (by decide)
private theorem b276_278 : Nat.count Nat.Prime 11640183310≤Nat.count Nat.Prime 11640053760+5662 :=
  join_count_delta (a:=11640053760) (b:=11640176640) (c:=11640183310) (u:=5367) (v:=295) (w:=5662) CensusBounds32768At387977216.bound11640053760_11640176640 CensusBounds32768At387977216.bound11640176640_11640183310 (by decide)
private theorem b275_278 : Nat.count Nat.Prime 11640183310≤Nat.count Nat.Prime 11639966524+9409 :=
  join_count_delta (a:=11639966524) (b:=11640053760) (c:=11640183310) (u:=3747) (v:=5662) (w:=9409) CensusBounds32768At387977216.bound11639966524_11640053760 b276_278 (by decide)
private theorem b273_278 : Nat.count Nat.Prime 11640183310≤Nat.count Nat.Prime 11639808000+16318 :=
  join_count_delta (a:=11639808000) (b:=11639966524) (c:=11640183310) (u:=6909) (v:=9409) (w:=16318) b273_275 b275_278 (by decide)
private theorem b268_278 : Nat.count Nat.Prime 11640183310≤Nat.count Nat.Prime 11639316480+37439 :=
  join_count_delta (a:=11639316480) (b:=11639808000) (c:=11640183310) (u:=21121) (v:=16318) (w:=37439) b268_273 b273_278 (by decide)
private theorem b258_278 : Nat.count Nat.Prime 11640183310≤Nat.count Nat.Prime 11638456320+74472 :=
  join_count_delta (a:=11638456320) (b:=11639316480) (c:=11640183310) (u:=37033) (v:=37439) (w:=74472) b258_268 b268_278 (by decide)
private theorem b238_278 : Nat.count Nat.Prime 11640183310≤Nat.count Nat.Prime 11637094870+132935 :=
  join_count_delta (a:=11637094870) (b:=11638456320) (c:=11640183310) (u:=58463) (v:=74472) (w:=132935) b238_258 b258_278 (by decide)
private theorem b278_280 : Nat.count Nat.Prime 11640299520≤Nat.count Nat.Prime 11640183310+4979 :=
  join_count_delta (a:=11640183310) (b:=11640210409) (c:=11640299520) (u:=1098) (v:=3881) (w:=4979) CensusBounds32768At387977216.bound11640183310_11640210409 CensusBounds32768At387977216.bound11640210409_11640299520 (by decide)
private theorem b281_283 : Nat.count Nat.Prime 11640545280≤Nat.count Nat.Prime 11640345905+8483 :=
  join_count_delta (a:=11640345905) (b:=11640422400) (c:=11640545280) (u:=3217) (v:=5266) (w:=8483) CensusBounds32768At388009984.bound11640345905_11640422400 CensusBounds32768At388009984.bound11640422400_11640545280 (by decide)
private theorem b280_283 : Nat.count Nat.Prime 11640545280≤Nat.count Nat.Prime 11640299520+10510 :=
  join_count_delta (a:=11640299520) (b:=11640345905) (c:=11640545280) (u:=2027) (v:=8483) (w:=10510) CensusBounds32768At388009984.bound11640299520_11640345905 b281_283 (by decide)
private theorem b278_283 : Nat.count Nat.Prime 11640545280≤Nat.count Nat.Prime 11640183310+15489 :=
  join_count_delta (a:=11640183310) (b:=11640299520) (c:=11640545280) (u:=4979) (v:=10510) (w:=15489) b278_280 b280_283 (by decide)
private theorem b283_285 : Nat.count Nat.Prime 11640671108≤Nat.count Nat.Prime 11640545280+5464 :=
  join_count_delta (a:=11640545280) (b:=11640668160) (c:=11640671108) (u:=5326) (v:=138) (w:=5464) CensusBounds32768At388009984.bound11640545280_11640668160 CensusBounds32768At388009984.bound11640668160_11640671108 (by decide)
private theorem b286_288 : Nat.count Nat.Prime 11640791040≤Nat.count Nat.Prime 11640752412+1655 :=
  join_count_delta (a:=11640752412) (b:=11640779514) (c:=11640791040) (u:=1149) (v:=506) (w:=1655) CensusBounds32768At388009984.bound11640752412_11640779514 CensusBounds32768At388009984.bound11640779514_11640791040 (by decide)
private theorem b285_288 : Nat.count Nat.Prime 11640791040≤Nat.count Nat.Prime 11640671108+5068 :=
  join_count_delta (a:=11640671108) (b:=11640752412) (c:=11640791040) (u:=3413) (v:=1655) (w:=5068) CensusBounds32768At388009984.bound11640671108_11640752412 b286_288 (by decide)
private theorem b283_288 : Nat.count Nat.Prime 11640791040≤Nat.count Nat.Prime 11640545280+10532 :=
  join_count_delta (a:=11640545280) (b:=11640671108) (c:=11640791040) (u:=5464) (v:=5068) (w:=10532) b283_285 b285_288 (by decide)
private theorem b278_288 : Nat.count Nat.Prime 11640791040≤Nat.count Nat.Prime 11640183310+26021 :=
  join_count_delta (a:=11640183310) (b:=11640545280) (c:=11640791040) (u:=15489) (v:=10532) (w:=26021) b278_283 b283_288 (by decide)
private theorem b288_290 : Nat.count Nat.Prime 11640942125≤Nat.count Nat.Prime 11640791040+6510 :=
  join_count_delta (a:=11640791040) (b:=11640913920) (c:=11640942125) (u:=5312) (v:=1198) (w:=6510) CensusBounds32768At388009984.bound11640791040_11640913920 CensusBounds32768At388009984.bound11640913920_11640942125 (by decide)
private theorem b291_293 : Nat.count Nat.Prime 11641159680≤Nat.count Nat.Prime 11641023433+5932 :=
  join_count_delta (a:=11641023433) (b:=11641036800) (c:=11641159680) (u:=598) (v:=5334) (w:=5932) CensusBounds32768At388009984.bound11641023433_11641036800 CensusBounds32768At388009984.bound11641036800_11641159680 (by decide)
private theorem b290_293 : Nat.count Nat.Prime 11641159680≤Nat.count Nat.Prime 11640942125+9513 :=
  join_count_delta (a:=11640942125) (b:=11641023433) (c:=11641159680) (u:=3581) (v:=5932) (w:=9513) CensusBounds32768At388009984.bound11640942125_11641023433 b291_293 (by decide)
private theorem b288_293 : Nat.count Nat.Prime 11641159680≤Nat.count Nat.Prime 11640791040+16023 :=
  join_count_delta (a:=11640791040) (b:=11640942125) (c:=11641159680) (u:=6510) (v:=9513) (w:=16023) b288_290 b290_293 (by decide)
private theorem b293_295 : Nat.count Nat.Prime 11641402883≤Nat.count Nat.Prime 11641159680+10591 :=
  join_count_delta (a:=11641159680) (b:=11641282560) (c:=11641402883) (u:=5315) (v:=5276) (w:=10591) CensusBounds32768At388009984.bound11641159680_11641282560 CensusBounds32768At388042752.bound11641282560_11641402883 (by decide)
private theorem b296_298 : Nat.count Nat.Prime 11641528320≤Nat.count Nat.Prime 11641405440+5358 :=
  join_count_delta (a:=11641405440) (b:=11641484197) (c:=11641528320) (u:=3451) (v:=1907) (w:=5358) CensusBounds32768At388042752.bound11641405440_11641484197 CensusBounds32768At388042752.bound11641484197_11641528320 (by decide)
private theorem b295_298 : Nat.count Nat.Prime 11641528320≤Nat.count Nat.Prime 11641402883+5464 :=
  join_count_delta (a:=11641402883) (b:=11641405440) (c:=11641528320) (u:=106) (v:=5358) (w:=5464) CensusBounds32768At388042752.bound11641402883_11641405440 b296_298 (by decide)
private theorem b293_298 : Nat.count Nat.Prime 11641528320≤Nat.count Nat.Prime 11641159680+16055 :=
  join_count_delta (a:=11641159680) (b:=11641402883) (c:=11641528320) (u:=10591) (v:=5464) (w:=16055) b293_295 b295_298 (by decide)
private theorem b288_298 : Nat.count Nat.Prime 11641528320≤Nat.count Nat.Prime 11640791040+32078 :=
  join_count_delta (a:=11640791040) (b:=11641159680) (c:=11641528320) (u:=16023) (v:=16055) (w:=32078) b288_293 b293_298 (by decide)
private theorem b278_298 : Nat.count Nat.Prime 11641528320≤Nat.count Nat.Prime 11640183310+58099 :=
  join_count_delta (a:=11640183310) (b:=11640791040) (c:=11641528320) (u:=26021) (v:=32078) (w:=58099) b278_288 b288_298 (by decide)
private theorem b298_300 : Nat.count Nat.Prime 11641651200≤Nat.count Nat.Prime 11641528320+5371 :=
  join_count_delta (a:=11641528320) (b:=11641592617) (c:=11641651200) (u:=2821) (v:=2550) (w:=5371) CensusBounds32768At388042752.bound11641528320_11641592617 CensusBounds32768At388042752.bound11641592617_11641651200 (by decide)
private theorem b301_303 : Nat.count Nat.Prime 11641972104≤Nat.count Nat.Prime 11641774080+8585 :=
  join_count_delta (a:=11641774080) (b:=11641896960) (c:=11641972104) (u:=5353) (v:=3232) (w:=8585) CensusBounds32768At388042752.bound11641774080_11641896960 CensusBounds32768At388042752.bound11641896960_11641972104 (by decide)
private theorem b300_303 : Nat.count Nat.Prime 11641972104≤Nat.count Nat.Prime 11641651200+13843 :=
  join_count_delta (a:=11641651200) (b:=11641774080) (c:=11641972104) (u:=5258) (v:=8585) (w:=13843) CensusBounds32768At388042752.bound11641651200_11641774080 b301_303 (by decide)
private theorem b298_303 : Nat.count Nat.Prime 11641972104≤Nat.count Nat.Prime 11641528320+19214 :=
  join_count_delta (a:=11641528320) (b:=11641651200) (c:=11641972104) (u:=5371) (v:=13843) (w:=19214) b298_300 b300_303 (by decide)
private theorem b303_305 : Nat.count Nat.Prime 11642080533≤Nat.count Nat.Prime 11641972104+4680 :=
  join_count_delta (a:=11641972104) (b:=11642019840) (c:=11642080533) (u:=2066) (v:=2614) (w:=4680) CensusBounds32768At388042752.bound11641972104_11642019840 CensusBounds32768At388042752.bound11642019840_11642080533 (by decide)
private theorem b306_308 : Nat.count Nat.Prime 11642265600≤Nat.count Nat.Prime 11642142720+5316 :=
  join_count_delta (a:=11642142720) (b:=11642216073) (c:=11642265600) (u:=3200) (v:=2116) (w:=5316) CensusBounds32768At388042752.bound11642142720_11642216073 CensusBounds32768At388042752.bound11642216073_11642265600 (by decide)
private theorem b305_308 : Nat.count Nat.Prime 11642265600≤Nat.count Nat.Prime 11642080533+7984 :=
  join_count_delta (a:=11642080533) (b:=11642142720) (c:=11642265600) (u:=2668) (v:=5316) (w:=7984) CensusBounds32768At388042752.bound11642080533_11642142720 b306_308 (by decide)
private theorem b303_308 : Nat.count Nat.Prime 11642265600≤Nat.count Nat.Prime 11641972104+12664 :=
  join_count_delta (a:=11641972104) (b:=11642080533) (c:=11642265600) (u:=4680) (v:=7984) (w:=12664) b303_305 b305_308 (by decide)
private theorem b298_308 : Nat.count Nat.Prime 11642265600≤Nat.count Nat.Prime 11641528320+31878 :=
  join_count_delta (a:=11641528320) (b:=11641972104) (c:=11642265600) (u:=19214) (v:=12664) (w:=31878) b298_303 b303_308 (by decide)
private theorem b308_310 : Nat.count Nat.Prime 11642388480≤Nat.count Nat.Prime 11642265600+5268 :=
  join_count_delta (a:=11642265600) (b:=11642378725) (c:=11642388480) (u:=4879) (v:=389) (w:=5268) CensusBounds32768At388075520.bound11642265600_11642378725 CensusBounds32768At388075520.bound11642378725_11642388480 (by decide)
private theorem b311_313 : Nat.count Nat.Prime 11642634240≤Nat.count Nat.Prime 11642511360+5336 :=
  join_count_delta (a:=11642511360) (b:=11642541381) (c:=11642634240) (u:=1279) (v:=4057) (w:=5336) CensusBounds32768At388075520.bound11642511360_11642541381 CensusBounds32768At388075520.bound11642541381_11642634240 (by decide)
private theorem b310_313 : Nat.count Nat.Prime 11642634240≤Nat.count Nat.Prime 11642388480+10679 :=
  join_count_delta (a:=11642388480) (b:=11642511360) (c:=11642634240) (u:=5343) (v:=5336) (w:=10679) CensusBounds32768At388075520.bound11642388480_11642511360 b311_313 (by decide)
private theorem b308_313 : Nat.count Nat.Prime 11642634240≤Nat.count Nat.Prime 11642265600+15947 :=
  join_count_delta (a:=11642265600) (b:=11642388480) (c:=11642634240) (u:=5268) (v:=10679) (w:=15947) b308_310 b310_313 (by decide)
private theorem b313_315 : Nat.count Nat.Prime 11642757120≤Nat.count Nat.Prime 11642634240+5259 :=
  join_count_delta (a:=11642634240) (b:=11642649821) (c:=11642757120) (u:=656) (v:=4603) (w:=5259) CensusBounds32768At388075520.bound11642634240_11642649821 CensusBounds32768At388075520.bound11642649821_11642757120 (by decide)
private theorem b316_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11642812485+8287 :=
  join_count_delta (a:=11642812485) (b:=11642880000) (c:=11643002880) (u:=2921) (v:=5366) (w:=8287) CensusBounds32768At388075520.bound11642812485_11642880000 CensusBounds32768At388075520.bound11642880000_11643002880 (by decide)
private theorem b315_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11642757120+10691 :=
  join_count_delta (a:=11642757120) (b:=11642812485) (c:=11643002880) (u:=2404) (v:=8287) (w:=10691) CensusBounds32768At388075520.bound11642757120_11642812485 b316_318 (by decide)
private theorem b313_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11642634240+15950 :=
  join_count_delta (a:=11642634240) (b:=11642757120) (c:=11643002880) (u:=5259) (v:=10691) (w:=15950) b313_315 b315_318 (by decide)
private theorem b308_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11642265600+31897 :=
  join_count_delta (a:=11642265600) (b:=11642634240) (c:=11643002880) (u:=15947) (v:=15950) (w:=31897) b308_313 b313_318 (by decide)
private theorem b298_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11641528320+63775 :=
  join_count_delta (a:=11641528320) (b:=11642265600) (c:=11643002880) (u:=31878) (v:=31897) (w:=63775) b298_308 b308_318 (by decide)
private theorem b278_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11640183310+121874 :=
  join_count_delta (a:=11640183310) (b:=11641528320) (c:=11643002880) (u:=58099) (v:=63775) (w:=121874) b278_298 b298_318 (by decide)
private theorem b238_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11637094870+254809 :=
  join_count_delta (a:=11637094870) (b:=11640183310) (c:=11643002880) (u:=132935) (v:=121874) (w:=254809) b238_278 b278_318 (by decide)
private theorem b159_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11631083520+514257 :=
  join_count_delta (a:=11631083520) (b:=11637094870) (c:=11643002880) (u:=259448) (v:=254809) (w:=514257) b159_238 b238_318 (by decide)
private theorem b0_318 : Nat.count Nat.Prime 11643002880≤Nat.count Nat.Prime 11619655680+1007380 :=
  join_count_delta (a:=11619655680) (b:=11631083520) (c:=11643002880) (u:=493123) (v:=514257) (w:=1007380) b0_159 b159_318 (by decide)
private theorem b318_320 : Nat.count Nat.Prime 11643110714≤Nat.count Nat.Prime 11643002880+4615 :=
  join_count_delta (a:=11643002880) (b:=11643029377) (c:=11643110714) (u:=1111) (v:=3504) (w:=4615) CensusBounds32768At388075520.bound11643002880_11643029377 CensusBounds32768At388075520.bound11643029377_11643110714 (by decide)
private theorem b320_322 : Nat.count Nat.Prime 11643248640≤Nat.count Nat.Prime 11643110714+5883 :=
  join_count_delta (a:=11643110714) (b:=11643125760) (c:=11643248640) (u:=628) (v:=5255) (w:=5883) CensusBounds32768At388075520.bound11643110714_11643125760 CensusBounds32768At388075520.bound11643125760_11643248640 (by decide)
private theorem b318_322 : Nat.count Nat.Prime 11643248640≤Nat.count Nat.Prime 11643002880+10498 :=
  join_count_delta (a:=11643002880) (b:=11643110714) (c:=11643248640) (u:=4615) (v:=5883) (w:=10498) b318_320 b320_322 (by decide)
private theorem b322_324 : Nat.count Nat.Prime 11643371520≤Nat.count Nat.Prime 11643248640+5334 :=
  join_count_delta (a:=11643248640) (b:=11643354730) (c:=11643371520) (u:=4590) (v:=744) (w:=5334) CensusBounds32768At388108288.bound11643248640_11643354730 CensusBounds32768At388108288.bound11643354730_11643371520 (by decide)
private theorem b325_327 : Nat.count Nat.Prime 11643617280≤Nat.count Nat.Prime 11643494400+5294 :=
  join_count_delta (a:=11643494400) (b:=11643598757) (c:=11643617280) (u:=4526) (v:=768) (w:=5294) CensusBounds32768At388108288.bound11643494400_11643598757 CensusBounds32768At388108288.bound11643598757_11643617280 (by decide)
private theorem b324_327 : Nat.count Nat.Prime 11643617280≤Nat.count Nat.Prime 11643371520+10572 :=
  join_count_delta (a:=11643371520) (b:=11643494400) (c:=11643617280) (u:=5278) (v:=5294) (w:=10572) CensusBounds32768At388108288.bound11643371520_11643494400 b325_327 (by decide)
private theorem b322_327 : Nat.count Nat.Prime 11643617280≤Nat.count Nat.Prime 11643248640+15906 :=
  join_count_delta (a:=11643248640) (b:=11643371520) (c:=11643617280) (u:=5334) (v:=10572) (w:=15906) b322_324 b324_327 (by decide)
private theorem b318_327 : Nat.count Nat.Prime 11643617280≤Nat.count Nat.Prime 11643002880+26404 :=
  join_count_delta (a:=11643002880) (b:=11643248640) (c:=11643617280) (u:=10498) (v:=15906) (w:=26404) b318_322 b322_327 (by decide)
private theorem b327_329 : Nat.count Nat.Prime 11643740160≤Nat.count Nat.Prime 11643617280+5338 :=
  join_count_delta (a:=11643617280) (b:=11643707217) (c:=11643740160) (u:=3936) (v:=1402) (w:=5338) CensusBounds32768At388108288.bound11643617280_11643707217 CensusBounds32768At388108288.bound11643707217_11643740160 (by decide)
private theorem b330_332 : Nat.count Nat.Prime 11643924143≤Nat.count Nat.Prime 11643863040+2624 :=
  join_count_delta (a:=11643863040) (b:=11643869911) (c:=11643924143) (u:=277) (v:=2347) (w:=2624) CensusBounds32768At388108288.bound11643863040_11643869911 CensusBounds32768At388108288.bound11643869911_11643924143 (by decide)
private theorem b329_332 : Nat.count Nat.Prime 11643924143≤Nat.count Nat.Prime 11643740160+7961 :=
  join_count_delta (a:=11643740160) (b:=11643863040) (c:=11643924143) (u:=5337) (v:=2624) (w:=7961) CensusBounds32768At388108288.bound11643740160_11643863040 b330_332 (by decide)
private theorem b327_332 : Nat.count Nat.Prime 11643924143≤Nat.count Nat.Prime 11643617280+13299 :=
  join_count_delta (a:=11643617280) (b:=11643740160) (c:=11643924143) (u:=5338) (v:=7961) (w:=13299) b327_329 b329_332 (by decide)
private theorem b332_334 : Nat.count Nat.Prime 11644108800≤Nat.count Nat.Prime 11643924143+7915 :=
  join_count_delta (a:=11643924143) (b:=11643985920) (c:=11644108800) (u:=2621) (v:=5294) (w:=7915) CensusBounds32768At388108288.bound11643924143_11643985920 CensusBounds32768At388108288.bound11643985920_11644108800 (by decide)
private theorem b335_337 : Nat.count Nat.Prime 11644354560≤Nat.count Nat.Prime 11644231680+5272 :=
  join_count_delta (a:=11644231680) (b:=11644330900) (c:=11644354560) (u:=4236) (v:=1036) (w:=5272) CensusBounds32768At388141056.bound11644231680_11644330900 CensusBounds32768At388141056.bound11644330900_11644354560 (by decide)
private theorem b334_337 : Nat.count Nat.Prime 11644354560≤Nat.count Nat.Prime 11644108800+10552 :=
  join_count_delta (a:=11644108800) (b:=11644231680) (c:=11644354560) (u:=5280) (v:=5272) (w:=10552) CensusBounds32768At388108288.bound11644108800_11644231680 b335_337 (by decide)
private theorem b332_337 : Nat.count Nat.Prime 11644354560≤Nat.count Nat.Prime 11643924143+18467 :=
  join_count_delta (a:=11643924143) (b:=11644108800) (c:=11644354560) (u:=7915) (v:=10552) (w:=18467) b332_334 b334_337 (by decide)
private theorem b327_337 : Nat.count Nat.Prime 11644354560≤Nat.count Nat.Prime 11643617280+31766 :=
  join_count_delta (a:=11643617280) (b:=11643924143) (c:=11644354560) (u:=13299) (v:=18467) (w:=31766) b327_332 b332_337 (by decide)
private theorem b318_337 : Nat.count Nat.Prime 11644354560≤Nat.count Nat.Prime 11643002880+58170 :=
  join_count_delta (a:=11643002880) (b:=11643617280) (c:=11644354560) (u:=26404) (v:=31766) (w:=58170) b318_327 b327_337 (by decide)
private theorem b337_339 : Nat.count Nat.Prime 11644574968≤Nat.count Nat.Prime 11644354560+9431 :=
  join_count_delta (a:=11644354560) (b:=11644477440) (c:=11644574968) (u:=5200) (v:=4231) (w:=9431) CensusBounds32768At388141056.bound11644354560_11644477440 CensusBounds32768At388141056.bound11644477440_11644574968 (by decide)
private theorem b340_342 : Nat.count Nat.Prime 11644723200≤Nat.count Nat.Prime 11644600320+5350 :=
  join_count_delta (a:=11644600320) (b:=11644656326) (c:=11644723200) (u:=2441) (v:=2909) (w:=5350) CensusBounds32768At388141056.bound11644600320_11644656326 CensusBounds32768At388141056.bound11644656326_11644723200 (by decide)
private theorem b339_342 : Nat.count Nat.Prime 11644723200≤Nat.count Nat.Prime 11644574968+6398 :=
  join_count_delta (a:=11644574968) (b:=11644600320) (c:=11644723200) (u:=1048) (v:=5350) (w:=6398) CensusBounds32768At388141056.bound11644574968_11644600320 b340_342 (by decide)
private theorem b337_342 : Nat.count Nat.Prime 11644723200≤Nat.count Nat.Prime 11644354560+15829 :=
  join_count_delta (a:=11644354560) (b:=11644574968) (c:=11644723200) (u:=9431) (v:=6398) (w:=15829) b337_339 b339_342 (by decide)
private theorem b342_344 : Nat.count Nat.Prime 11644846080≤Nat.count Nat.Prime 11644723200+5249 :=
  join_count_delta (a:=11644723200) (b:=11644737685) (c:=11644846080) (u:=614) (v:=4635) (w:=5249) CensusBounds32768At388141056.bound11644723200_11644737685 CensusBounds32768At388141056.bound11644737685_11644846080 (by decide)
private theorem b345_347 : Nat.count Nat.Prime 11645091840≤Nat.count Nat.Prime 11644846166+10513 :=
  join_count_delta (a:=11644846166) (b:=11644968960) (c:=11645091840) (u:=5340) (v:=5173) (w:=10513) CensusBounds32768At388141056.bound11644846166_11644968960 CensusBounds32768At388141056.bound11644968960_11645091840 (by decide)
private theorem b344_347 : Nat.count Nat.Prime 11645091840≤Nat.count Nat.Prime 11644846080+10517 :=
  join_count_delta (a:=11644846080) (b:=11644846166) (c:=11645091840) (u:=4) (v:=10513) (w:=10517) CensusBounds32768At388141056.bound11644846080_11644846166 b345_347 (by decide)
private theorem b342_347 : Nat.count Nat.Prime 11645091840≤Nat.count Nat.Prime 11644723200+15766 :=
  join_count_delta (a:=11644723200) (b:=11644846080) (c:=11645091840) (u:=5249) (v:=10517) (w:=15766) b342_344 b344_347 (by decide)
private theorem b337_347 : Nat.count Nat.Prime 11645091840≤Nat.count Nat.Prime 11644354560+31595 :=
  join_count_delta (a:=11644354560) (b:=11644723200) (c:=11645091840) (u:=15829) (v:=15766) (w:=31595) b337_342 b342_347 (by decide)
private theorem b347_349 : Nat.count Nat.Prime 11645334356≤Nat.count Nat.Prime 11645091840+10444 :=
  join_count_delta (a:=11645091840) (b:=11645214720) (c:=11645334356) (u:=5258) (v:=5186) (w:=10444) CensusBounds32768At388141056.bound11645091840_11645214720 CensusBounds32768At388173824.bound11645214720_11645334356 (by decide)
private theorem b350_352 : Nat.count Nat.Prime 11645415724≤Nat.count Nat.Prime 11645337600+3335 :=
  join_count_delta (a:=11645337600) (b:=11645388601) (c:=11645415724) (u:=2198) (v:=1137) (w:=3335) CensusBounds32768At388173824.bound11645337600_11645388601 CensusBounds32768At388173824.bound11645388601_11645415724 (by decide)
private theorem b349_352 : Nat.count Nat.Prime 11645415724≤Nat.count Nat.Prime 11645334356+3481 :=
  join_count_delta (a:=11645334356) (b:=11645337600) (c:=11645415724) (u:=146) (v:=3335) (w:=3481) CensusBounds32768At388173824.bound11645334356_11645337600 b350_352 (by decide)
private theorem b347_352 : Nat.count Nat.Prime 11645415724≤Nat.count Nat.Prime 11645091840+13925 :=
  join_count_delta (a:=11645091840) (b:=11645334356) (c:=11645415724) (u:=10444) (v:=3481) (w:=13925) b347_349 b349_352 (by decide)
private theorem b352_354 : Nat.count Nat.Prime 11645497094≤Nat.count Nat.Prime 11645415724+3487 :=
  join_count_delta (a:=11645415724) (b:=11645460480) (c:=11645497094) (u:=1945) (v:=1542) (w:=3487) CensusBounds32768At388173824.bound11645415724_11645460480 CensusBounds32768At388173824.bound11645460480_11645497094 (by decide)
private theorem b355_357 : Nat.count Nat.Prime 11645706240≤Nat.count Nat.Prime 11645583360+5262 :=
  join_count_delta (a:=11645583360) (b:=11645632714) (c:=11645706240) (u:=2088) (v:=3174) (w:=5262) CensusBounds32768At388173824.bound11645583360_11645632714 CensusBounds32768At388173824.bound11645632714_11645706240 (by decide)
private theorem b354_357 : Nat.count Nat.Prime 11645706240≤Nat.count Nat.Prime 11645497094+8960 :=
  join_count_delta (a:=11645497094) (b:=11645583360) (c:=11645706240) (u:=3698) (v:=5262) (w:=8960) CensusBounds32768At388173824.bound11645497094_11645583360 b355_357 (by decide)
private theorem b352_357 : Nat.count Nat.Prime 11645706240≤Nat.count Nat.Prime 11645415724+12447 :=
  join_count_delta (a:=11645415724) (b:=11645497094) (c:=11645706240) (u:=3487) (v:=8960) (w:=12447) b352_354 b354_357 (by decide)
private theorem b347_357 : Nat.count Nat.Prime 11645706240≤Nat.count Nat.Prime 11645091840+26372 :=
  join_count_delta (a:=11645091840) (b:=11645415724) (c:=11645706240) (u:=13925) (v:=12447) (w:=26372) b347_352 b352_357 (by decide)
private theorem b337_357 : Nat.count Nat.Prime 11645706240≤Nat.count Nat.Prime 11644354560+57967 :=
  join_count_delta (a:=11644354560) (b:=11645091840) (c:=11645706240) (u:=31595) (v:=26372) (w:=57967) b337_347 b347_357 (by decide)
private theorem b318_357 : Nat.count Nat.Prime 11645706240≤Nat.count Nat.Prime 11643002880+116137 :=
  join_count_delta (a:=11643002880) (b:=11644354560) (c:=11645706240) (u:=58170) (v:=57967) (w:=116137) b318_337 b337_357 (by decide)
private theorem b357_359 : Nat.count Nat.Prime 11645876836≤Nat.count Nat.Prime 11645706240+7407 :=
  join_count_delta (a:=11645706240) (b:=11645829120) (c:=11645876836) (u:=5353) (v:=2054) (w:=7407) CensusBounds32768At388173824.bound11645706240_11645829120 CensusBounds32768At388173824.bound11645829120_11645876836 (by decide)
private theorem b360_362 : Nat.count Nat.Prime 11646197760≤Nat.count Nat.Prime 11645952000+10627 :=
  join_count_delta (a:=11645952000) (b:=11646074880) (c:=11646197760) (u:=5285) (v:=5342) (w:=10627) CensusBounds32768At388173824.bound11645952000_11646074880 CensusBounds32768At388173824.bound11646074880_11646197760 (by decide)
private theorem b359_362 : Nat.count Nat.Prime 11646197760≤Nat.count Nat.Prime 11645876836+13878 :=
  join_count_delta (a:=11645876836) (b:=11645952000) (c:=11646197760) (u:=3251) (v:=10627) (w:=13878) CensusBounds32768At388173824.bound11645876836_11645952000 b360_362 (by decide)
private theorem b357_362 : Nat.count Nat.Prime 11646197760≤Nat.count Nat.Prime 11645706240+21285 :=
  join_count_delta (a:=11645706240) (b:=11645876836) (c:=11646197760) (u:=7407) (v:=13878) (w:=21285) b357_359 b359_362 (by decide)
private theorem b362_364 : Nat.count Nat.Prime 11646443520≤Nat.count Nat.Prime 11646197760+10568 :=
  join_count_delta (a:=11646197760) (b:=11646320640) (c:=11646443520) (u:=5299) (v:=5269) (w:=10568) CensusBounds32768At388206592.bound11646197760_11646320640 CensusBounds32768At388206592.bound11646320640_11646443520 (by decide)
private theorem b365_367 : Nat.count Nat.Prime 11646566400≤Nat.count Nat.Prime 11646446495+5181 :=
  join_count_delta (a:=11646446495) (b:=11646555008) (c:=11646566400) (u:=4707) (v:=474) (w:=5181) CensusBounds32768At388206592.bound11646446495_11646555008 CensusBounds32768At388206592.bound11646555008_11646566400 (by decide)
private theorem b364_367 : Nat.count Nat.Prime 11646566400≤Nat.count Nat.Prime 11646443520+5290 :=
  join_count_delta (a:=11646443520) (b:=11646446495) (c:=11646566400) (u:=109) (v:=5181) (w:=5290) CensusBounds32768At388206592.bound11646443520_11646446495 b365_367 (by decide)
private theorem b362_367 : Nat.count Nat.Prime 11646566400≤Nat.count Nat.Prime 11646197760+15858 :=
  join_count_delta (a:=11646197760) (b:=11646443520) (c:=11646566400) (u:=10568) (v:=5290) (w:=15858) b362_364 b364_367 (by decide)
private theorem b357_367 : Nat.count Nat.Prime 11646566400≤Nat.count Nat.Prime 11645706240+37143 :=
  join_count_delta (a:=11645706240) (b:=11646197760) (c:=11646566400) (u:=21285) (v:=15858) (w:=37143) b357_362 b362_367 (by decide)
private theorem b367_369 : Nat.count Nat.Prime 11646812160≤Nat.count Nat.Prime 11646566400+10490 :=
  join_count_delta (a:=11646566400) (b:=11646689280) (c:=11646812160) (u:=5212) (v:=5278) (w:=10490) CensusBounds32768At388206592.bound11646566400_11646689280 CensusBounds32768At388206592.bound11646689280_11646812160 (by decide)
private theorem b370_372 : Nat.count Nat.Prime 11647057920≤Nat.count Nat.Prime 11646935040+5282 :=
  join_count_delta (a:=11646935040) (b:=11647016210) (c:=11647057920) (u:=3535) (v:=1747) (w:=5282) CensusBounds32768At388206592.bound11646935040_11647016210 CensusBounds32768At388206592.bound11647016210_11647057920 (by decide)
private theorem b369_372 : Nat.count Nat.Prime 11647057920≤Nat.count Nat.Prime 11646812160+10620 :=
  join_count_delta (a:=11646812160) (b:=11646935040) (c:=11647057920) (u:=5338) (v:=5282) (w:=10620) CensusBounds32768At388206592.bound11646812160_11646935040 b370_372 (by decide)
private theorem b367_372 : Nat.count Nat.Prime 11647057920≤Nat.count Nat.Prime 11646566400+21110 :=
  join_count_delta (a:=11646566400) (b:=11646812160) (c:=11647057920) (u:=10490) (v:=10620) (w:=21110) b367_369 b369_372 (by decide)
private theorem b372_374 : Nat.count Nat.Prime 11647180800≤Nat.count Nat.Prime 11647057920+5299 :=
  join_count_delta (a:=11647057920) (b:=11647178996) (c:=11647180800) (u:=5222) (v:=77) (w:=5299) CensusBounds32768At388206592.bound11647057920_11647178996 CensusBounds32768At388206592.bound11647178996_11647180800 (by decide)
private theorem b375_377 : Nat.count Nat.Prime 11647426560≤Nat.count Nat.Prime 11647303680+5337 :=
  join_count_delta (a:=11647303680) (b:=11647368918) (c:=11647426560) (u:=2840) (v:=2497) (w:=5337) CensusBounds32768At388239360.bound11647303680_11647368918 CensusBounds32768At388239360.bound11647368918_11647426560 (by decide)
private theorem b374_377 : Nat.count Nat.Prime 11647426560≤Nat.count Nat.Prime 11647180800+10633 :=
  join_count_delta (a:=11647180800) (b:=11647303680) (c:=11647426560) (u:=5296) (v:=5337) (w:=10633) CensusBounds32768At388239360.bound11647180800_11647303680 b375_377 (by decide)
private theorem b372_377 : Nat.count Nat.Prime 11647426560≤Nat.count Nat.Prime 11647057920+15932 :=
  join_count_delta (a:=11647057920) (b:=11647180800) (c:=11647426560) (u:=5299) (v:=10633) (w:=15932) b372_374 b374_377 (by decide)
private theorem b367_377 : Nat.count Nat.Prime 11647426560≤Nat.count Nat.Prime 11646566400+37042 :=
  join_count_delta (a:=11646566400) (b:=11647057920) (c:=11647426560) (u:=21110) (v:=15932) (w:=37042) b367_372 b372_377 (by decide)
private theorem b357_377 : Nat.count Nat.Prime 11647426560≤Nat.count Nat.Prime 11645706240+74185 :=
  join_count_delta (a:=11645706240) (b:=11646566400) (c:=11647426560) (u:=37143) (v:=37042) (w:=74185) b357_367 b367_377 (by decide)
private theorem b377_379 : Nat.count Nat.Prime 11647672320≤Nat.count Nat.Prime 11647426560+10616 :=
  join_count_delta (a:=11647426560) (b:=11647549440) (c:=11647672320) (u:=5338) (v:=5278) (w:=10616) CensusBounds32768At388239360.bound11647426560_11647549440 CensusBounds32768At388239360.bound11647549440_11647672320 (by decide)
private theorem b380_382 : Nat.count Nat.Prime 11647918080≤Nat.count Nat.Prime 11647795200+5282 :=
  join_count_delta (a:=11647795200) (b:=11647857319) (c:=11647918080) (u:=2693) (v:=2589) (w:=5282) CensusBounds32768At388239360.bound11647795200_11647857319 CensusBounds32768At388239360.bound11647857319_11647918080 (by decide)
private theorem b379_382 : Nat.count Nat.Prime 11647918080≤Nat.count Nat.Prime 11647672320+10589 :=
  join_count_delta (a:=11647672320) (b:=11647795200) (c:=11647918080) (u:=5307) (v:=5282) (w:=10589) CensusBounds32768At388239360.bound11647672320_11647795200 b380_382 (by decide)
private theorem b377_382 : Nat.count Nat.Prime 11647918080≤Nat.count Nat.Prime 11647426560+21205 :=
  join_count_delta (a:=11647426560) (b:=11647672320) (c:=11647918080) (u:=10616) (v:=10589) (w:=21205) b377_379 b379_382 (by decide)
private theorem b382_384 : Nat.count Nat.Prime 11648163840≤Nat.count Nat.Prime 11647918080+10719 :=
  join_count_delta (a:=11647918080) (b:=11648040960) (c:=11648163840) (u:=5340) (v:=5379) (w:=10719) CensusBounds32768At388239360.bound11647918080_11648040960 CensusBounds32768At388239360.bound11648040960_11648163840 (by decide)
private theorem b385_387 : Nat.count Nat.Prime 11648286720≤Nat.count Nat.Prime 11648182942+4525 :=
  join_count_delta (a:=11648182942) (b:=11648264351) (c:=11648286720) (u:=3558) (v:=967) (w:=4525) CensusBounds32768At388272128.bound11648182942_11648264351 CensusBounds32768At388272128.bound11648264351_11648286720 (by decide)
private theorem b384_387 : Nat.count Nat.Prime 11648286720≤Nat.count Nat.Prime 11648163840+5358 :=
  join_count_delta (a:=11648163840) (b:=11648182942) (c:=11648286720) (u:=833) (v:=4525) (w:=5358) CensusBounds32768At388272128.bound11648163840_11648182942 b385_387 (by decide)
private theorem b382_387 : Nat.count Nat.Prime 11648286720≤Nat.count Nat.Prime 11647918080+16077 :=
  join_count_delta (a:=11647918080) (b:=11648163840) (c:=11648286720) (u:=10719) (v:=5358) (w:=16077) b382_384 b384_387 (by decide)
private theorem b377_387 : Nat.count Nat.Prime 11648286720≤Nat.count Nat.Prime 11647426560+37282 :=
  join_count_delta (a:=11647426560) (b:=11647918080) (c:=11648286720) (u:=21205) (v:=16077) (w:=37282) b377_382 b382_387 (by decide)
private theorem b387_389 : Nat.count Nat.Prime 11648508584≤Nat.count Nat.Prime 11648286720+9636 :=
  join_count_delta (a:=11648286720) (b:=11648409600) (c:=11648508584) (u:=5281) (v:=4355) (w:=9636) CensusBounds32768At388272128.bound11648286720_11648409600 CensusBounds32768At388272128.bound11648409600_11648508584 (by decide)
private theorem b390_392 : Nat.count Nat.Prime 11648671411≤Nat.count Nat.Prime 11648532480+6011 :=
  join_count_delta (a:=11648532480) (b:=11648655360) (c:=11648671411) (u:=5334) (v:=677) (w:=6011) CensusBounds32768At388272128.bound11648532480_11648655360 CensusBounds32768At388272128.bound11648655360_11648671411 (by decide)
private theorem b389_392 : Nat.count Nat.Prime 11648671411≤Nat.count Nat.Prime 11648508584+7020 :=
  join_count_delta (a:=11648508584) (b:=11648532480) (c:=11648671411) (u:=1009) (v:=6011) (w:=7020) CensusBounds32768At388272128.bound11648508584_11648532480 b390_392 (by decide)
private theorem b387_392 : Nat.count Nat.Prime 11648671411≤Nat.count Nat.Prime 11648286720+16656 :=
  join_count_delta (a:=11648286720) (b:=11648508584) (c:=11648671411) (u:=9636) (v:=7020) (w:=16656) b387_389 b389_392 (by decide)
private theorem b392_394 : Nat.count Nat.Prime 11648778240≤Nat.count Nat.Prime 11648671411+4536 :=
  join_count_delta (a:=11648671411) (b:=11648725688) (c:=11648778240) (u:=2317) (v:=2219) (w:=4536) CensusBounds32768At388272128.bound11648671411_11648725688 CensusBounds32768At388272128.bound11648725688_11648778240 (by decide)
private theorem b395_397 : Nat.count Nat.Prime 11649024000≤Nat.count Nat.Prime 11648807104+9350 :=
  join_count_delta (a:=11648807104) (b:=11648901120) (c:=11649024000) (u:=4071) (v:=5279) (w:=9350) CensusBounds32768At388272128.bound11648807104_11648901120 CensusBounds32768At388272128.bound11648901120_11649024000 (by decide)
private theorem b394_397 : Nat.count Nat.Prime 11649024000≤Nat.count Nat.Prime 11648778240+10581 :=
  join_count_delta (a:=11648778240) (b:=11648807104) (c:=11649024000) (u:=1231) (v:=9350) (w:=10581) CensusBounds32768At388272128.bound11648778240_11648807104 b395_397 (by decide)
private theorem b392_397 : Nat.count Nat.Prime 11649024000≤Nat.count Nat.Prime 11648671411+15117 :=
  join_count_delta (a:=11648671411) (b:=11648778240) (c:=11649024000) (u:=4536) (v:=10581) (w:=15117) b392_394 b394_397 (by decide)
private theorem b387_397 : Nat.count Nat.Prime 11649024000≤Nat.count Nat.Prime 11648286720+31773 :=
  join_count_delta (a:=11648286720) (b:=11648671411) (c:=11649024000) (u:=16656) (v:=15117) (w:=31773) b387_392 b392_397 (by decide)
private theorem b377_397 : Nat.count Nat.Prime 11649024000≤Nat.count Nat.Prime 11647426560+69055 :=
  join_count_delta (a:=11647426560) (b:=11648286720) (c:=11649024000) (u:=37282) (v:=31773) (w:=69055) b377_387 b387_397 (by decide)
private theorem b357_397 : Nat.count Nat.Prime 11649024000≤Nat.count Nat.Prime 11645706240+143240 :=
  join_count_delta (a:=11645706240) (b:=11647426560) (c:=11649024000) (u:=74185) (v:=69055) (w:=143240) b357_377 b377_397 (by decide)
private theorem b318_397 : Nat.count Nat.Prime 11649024000≤Nat.count Nat.Prime 11643002880+259377 :=
  join_count_delta (a:=11643002880) (b:=11645706240) (c:=11649024000) (u:=116137) (v:=143240) (w:=259377) b318_357 b357_397 (by decide)
private theorem b397_399 : Nat.count Nat.Prime 11649146880≤Nat.count Nat.Prime 11649024000+5380 :=
  join_count_delta (a:=11649024000) (b:=11649132781) (c:=11649146880) (u:=4803) (v:=577) (w:=5380) CensusBounds32768At388272128.bound11649024000_11649132781 CensusBounds32768At388272128.bound11649132781_11649146880 (by decide)
private theorem b400_402 : Nat.count Nat.Prime 11649392640≤Nat.count Nat.Prime 11649214203+7684 :=
  join_count_delta (a:=11649214203) (b:=11649269760) (c:=11649392640) (u:=2364) (v:=5320) (w:=7684) CensusBounds32768At388304896.bound11649214203_11649269760 CensusBounds32768At388304896.bound11649269760_11649392640 (by decide)
private theorem b399_402 : Nat.count Nat.Prime 11649392640≤Nat.count Nat.Prime 11649146880+10629 :=
  join_count_delta (a:=11649146880) (b:=11649214203) (c:=11649392640) (u:=2945) (v:=7684) (w:=10629) CensusBounds32768At388304896.bound11649146880_11649214203 b400_402 (by decide)
private theorem b397_402 : Nat.count Nat.Prime 11649392640≤Nat.count Nat.Prime 11649024000+16009 :=
  join_count_delta (a:=11649024000) (b:=11649146880) (c:=11649392640) (u:=5380) (v:=10629) (w:=16009) b397_399 b399_402 (by decide)
private theorem b402_404 : Nat.count Nat.Prime 11649621330≤Nat.count Nat.Prime 11649392640+9839 :=
  join_count_delta (a:=11649392640) (b:=11649515520) (c:=11649621330) (u:=5256) (v:=4583) (w:=9839) CensusBounds32768At388304896.bound11649392640_11649515520 CensusBounds32768At388304896.bound11649515520_11649621330 (by decide)
private theorem b405_407 : Nat.count Nat.Prime 11649884160≤Nat.count Nat.Prime 11649638400+10626 :=
  join_count_delta (a:=11649638400) (b:=11649761280) (c:=11649884160) (u:=5300) (v:=5326) (w:=10626) CensusBounds32768At388304896.bound11649638400_11649761280 CensusBounds32768At388304896.bound11649761280_11649884160 (by decide)
private theorem b404_407 : Nat.count Nat.Prime 11649884160≤Nat.count Nat.Prime 11649621330+11345 :=
  join_count_delta (a:=11649621330) (b:=11649638400) (c:=11649884160) (u:=719) (v:=10626) (w:=11345) CensusBounds32768At388304896.bound11649621330_11649638400 b405_407 (by decide)
private theorem b402_407 : Nat.count Nat.Prime 11649884160≤Nat.count Nat.Prime 11649392640+21184 :=
  join_count_delta (a:=11649392640) (b:=11649621330) (c:=11649884160) (u:=9839) (v:=11345) (w:=21184) b402_404 b404_407 (by decide)
private theorem b397_407 : Nat.count Nat.Prime 11649884160≤Nat.count Nat.Prime 11649024000+37193 :=
  join_count_delta (a:=11649024000) (b:=11649392640) (c:=11649884160) (u:=16009) (v:=21184) (w:=37193) b397_402 b402_407 (by decide)
private theorem b407_409 : Nat.count Nat.Prime 11650007040≤Nat.count Nat.Prime 11649884160+5333 :=
  join_count_delta (a:=11649884160) (b:=11649947051) (c:=11650007040) (u:=2704) (v:=2629) (w:=5333) CensusBounds32768At388304896.bound11649884160_11649947051 CensusBounds32768At388304896.bound11649947051_11650007040 (by decide)
private theorem b410_412 : Nat.count Nat.Prime 11650375680≤Nat.count Nat.Prime 11650129920+10639 :=
  join_count_delta (a:=11650129920) (b:=11650252800) (c:=11650375680) (u:=5309) (v:=5330) (w:=10639) CensusBounds32768At388337664.bound11650129920_11650252800 CensusBounds32768At388337664.bound11650252800_11650375680 (by decide)
private theorem b409_412 : Nat.count Nat.Prime 11650375680≤Nat.count Nat.Prime 11650007040+15919 :=
  join_count_delta (a:=11650007040) (b:=11650129920) (c:=11650375680) (u:=5280) (v:=10639) (w:=15919) CensusBounds32768At388304896.bound11650007040_11650129920 b410_412 (by decide)
private theorem b407_412 : Nat.count Nat.Prime 11650375680≤Nat.count Nat.Prime 11649884160+21252 :=
  join_count_delta (a:=11649884160) (b:=11650007040) (c:=11650375680) (u:=5333) (v:=15919) (w:=21252) b407_409 b409_412 (by decide)
private theorem b412_414 : Nat.count Nat.Prime 11650621440≤Nat.count Nat.Prime 11650375680+10733 :=
  join_count_delta (a:=11650375680) (b:=11650498560) (c:=11650621440) (u:=5419) (v:=5314) (w:=10733) CensusBounds32768At388337664.bound11650375680_11650498560 CensusBounds32768At388337664.bound11650498560_11650621440 (by decide)
private theorem b415_417 : Nat.count Nat.Prime 11650788584≤Nat.count Nat.Prime 11650707140+3520 :=
  join_count_delta (a:=11650707140) (b:=11650744320) (c:=11650788584) (u:=1617) (v:=1903) (w:=3520) CensusBounds32768At388337664.bound11650707140_11650744320 CensusBounds32768At388337664.bound11650744320_11650788584 (by decide)
private theorem b414_417 : Nat.count Nat.Prime 11650788584≤Nat.count Nat.Prime 11650621440+7213 :=
  join_count_delta (a:=11650621440) (b:=11650707140) (c:=11650788584) (u:=3693) (v:=3520) (w:=7213) CensusBounds32768At388337664.bound11650621440_11650707140 b415_417 (by decide)
private theorem b412_417 : Nat.count Nat.Prime 11650788584≤Nat.count Nat.Prime 11650375680+17946 :=
  join_count_delta (a:=11650375680) (b:=11650621440) (c:=11650788584) (u:=10733) (v:=7213) (w:=17946) b412_414 b414_417 (by decide)
private theorem b407_417 : Nat.count Nat.Prime 11650788584≤Nat.count Nat.Prime 11649884160+39198 :=
  join_count_delta (a:=11649884160) (b:=11650375680) (c:=11650788584) (u:=21252) (v:=17946) (w:=39198) b407_412 b412_417 (by decide)
private theorem b397_417 : Nat.count Nat.Prime 11650788584≤Nat.count Nat.Prime 11649024000+76391 :=
  join_count_delta (a:=11649024000) (b:=11649884160) (c:=11650788584) (u:=37193) (v:=39198) (w:=76391) b397_407 b407_417 (by decide)
private theorem b417_419 : Nat.count Nat.Prime 11650867200≤Nat.count Nat.Prime 11650788584+3373 :=
  join_count_delta (a:=11650788584) (b:=11650842881) (c:=11650867200) (u:=2362) (v:=1011) (w:=3373) CensusBounds32768At388337664.bound11650788584_11650842881 CensusBounds32768At388337664.bound11650842881_11650867200 (by decide)
private theorem b420_422 : Nat.count Nat.Prime 11651032923≤Nat.count Nat.Prime 11650924327+4685 :=
  join_count_delta (a:=11650924327) (b:=11650990080) (c:=11651032923) (u:=2837) (v:=1848) (w:=4685) CensusBounds32768At388337664.bound11650924327_11650990080 CensusBounds32768At388337664.bound11650990080_11651032923 (by decide)
private theorem b419_422 : Nat.count Nat.Prime 11651032923≤Nat.count Nat.Prime 11650867200+7103 :=
  join_count_delta (a:=11650867200) (b:=11650924327) (c:=11651032923) (u:=2418) (v:=4685) (w:=7103) CensusBounds32768At388337664.bound11650867200_11650924327 b420_422 (by decide)
private theorem b417_422 : Nat.count Nat.Prime 11651032923≤Nat.count Nat.Prime 11650788584+10476 :=
  join_count_delta (a:=11650788584) (b:=11650867200) (c:=11651032923) (u:=3373) (v:=7103) (w:=10476) b417_419 b419_422 (by decide)
private theorem b422_424 : Nat.count Nat.Prime 11651195821≤Nat.count Nat.Prime 11651032923+7065 :=
  join_count_delta (a:=11651032923) (b:=11651112960) (c:=11651195821) (u:=3438) (v:=3627) (w:=7065) CensusBounds32768At388337664.bound11651032923_11651112960 CensusBounds32768At388370432.bound11651112960_11651195821 (by decide)
private theorem b425_427 : Nat.count Nat.Prime 11651358724≤Nat.count Nat.Prime 11651235840+5173 :=
  join_count_delta (a:=11651235840) (b:=11651358720) (c:=11651358724) (u:=5173) (v:=0) (w:=5173) CensusBounds32768At388370432.bound11651235840_11651358720 CensusBounds32768At388370432.bound11651358720_11651358724 (by decide)
private theorem b424_427 : Nat.count Nat.Prime 11651358724≤Nat.count Nat.Prime 11651195821+6905 :=
  join_count_delta (a:=11651195821) (b:=11651235840) (c:=11651358724) (u:=1732) (v:=5173) (w:=6905) CensusBounds32768At388370432.bound11651195821_11651235840 b425_427 (by decide)
private theorem b422_427 : Nat.count Nat.Prime 11651358724≤Nat.count Nat.Prime 11651032923+13970 :=
  join_count_delta (a:=11651032923) (b:=11651195821) (c:=11651358724) (u:=7065) (v:=6905) (w:=13970) b422_424 b424_427 (by decide)
private theorem b417_427 : Nat.count Nat.Prime 11651358724≤Nat.count Nat.Prime 11650788584+24446 :=
  join_count_delta (a:=11650788584) (b:=11651032923) (c:=11651358724) (u:=10476) (v:=13970) (w:=24446) b417_422 b422_427 (by decide)
private theorem b427_429 : Nat.count Nat.Prime 11651494479≤Nat.count Nat.Prime 11651358724+5856 :=
  join_count_delta (a:=11651358724) (b:=11651481600) (c:=11651494479) (u:=5295) (v:=561) (w:=5856) CensusBounds32768At388370432.bound11651358724_11651481600 CensusBounds32768At388370432.bound11651481600_11651494479 (by decide)
private theorem b430_432 : Nat.count Nat.Prime 11651727360≤Nat.count Nat.Prime 11651603086+5375 :=
  join_count_delta (a:=11651603086) (b:=11651604480) (c:=11651727360) (u:=60) (v:=5315) (w:=5375) CensusBounds32768At388370432.bound11651603086_11651604480 CensusBounds32768At388370432.bound11651604480_11651727360 (by decide)
private theorem b429_432 : Nat.count Nat.Prime 11651727360≤Nat.count Nat.Prime 11651494479+10124 :=
  join_count_delta (a:=11651494479) (b:=11651603086) (c:=11651727360) (u:=4749) (v:=5375) (w:=10124) CensusBounds32768At388370432.bound11651494479_11651603086 b430_432 (by decide)
private theorem b427_432 : Nat.count Nat.Prime 11651727360≤Nat.count Nat.Prime 11651358724+15980 :=
  join_count_delta (a:=11651358724) (b:=11651494479) (c:=11651727360) (u:=5856) (v:=10124) (w:=15980) b427_429 b429_432 (by decide)
private theorem b432_434 : Nat.count Nat.Prime 11651766000≤Nat.count Nat.Prime 11651727360+1680 :=
  join_count_delta (a:=11651727360) (b:=11651738848) (c:=11651766000) (u:=514) (v:=1166) (w:=1680) CensusBounds32768At388370432.bound11651727360_11651738848 CensusBounds32768At388370432.bound11651738848_11651766000 (by decide)
private theorem b435_437 : Nat.count Nat.Prime 11651973120≤Nat.count Nat.Prime 11651847459+5451 :=
  join_count_delta (a:=11651847459) (b:=11651850240) (c:=11651973120) (u:=137) (v:=5314) (w:=5451) CensusBounds32768At388370432.bound11651847459_11651850240 CensusBounds32768At388370432.bound11651850240_11651973120 (by decide)
private theorem b434_437 : Nat.count Nat.Prime 11651973120≤Nat.count Nat.Prime 11651766000+8924 :=
  join_count_delta (a:=11651766000) (b:=11651847459) (c:=11651973120) (u:=3473) (v:=5451) (w:=8924) CensusBounds32768At388370432.bound11651766000_11651847459 b435_437 (by decide)
private theorem b432_437 : Nat.count Nat.Prime 11651973120≤Nat.count Nat.Prime 11651727360+10604 :=
  join_count_delta (a:=11651727360) (b:=11651766000) (c:=11651973120) (u:=1680) (v:=8924) (w:=10604) b432_434 b434_437 (by decide)
private theorem b427_437 : Nat.count Nat.Prime 11651973120≤Nat.count Nat.Prime 11651358724+26584 :=
  join_count_delta (a:=11651358724) (b:=11651727360) (c:=11651973120) (u:=15980) (v:=10604) (w:=26584) b427_432 b432_437 (by decide)
private theorem b417_437 : Nat.count Nat.Prime 11651973120≤Nat.count Nat.Prime 11650788584+51030 :=
  join_count_delta (a:=11650788584) (b:=11651358724) (c:=11651973120) (u:=24446) (v:=26584) (w:=51030) b417_427 b427_437 (by decide)
private theorem b397_437 : Nat.count Nat.Prime 11651973120≤Nat.count Nat.Prime 11649024000+127421 :=
  join_count_delta (a:=11649024000) (b:=11650788584) (c:=11651973120) (u:=76391) (v:=51030) (w:=127421) b397_417 b417_437 (by decide)
private theorem b437_439 : Nat.count Nat.Prime 11652064688≤Nat.count Nat.Prime 11651973120+3958 :=
  join_count_delta (a:=11651973120) (b:=11651983226) (c:=11652064688) (u:=455) (v:=3503) (w:=3958) CensusBounds32768At388370432.bound11651973120_11651983226 CensusBounds32768At388370432.bound11651983226_11652064688 (by decide)
private theorem b440_442 : Nat.count Nat.Prime 11652341760≤Nat.count Nat.Prime 11652096000+10622 :=
  join_count_delta (a:=11652096000) (b:=11652218880) (c:=11652341760) (u:=5364) (v:=5258) (w:=10622) CensusBounds32768At388403200.bound11652096000_11652218880 CensusBounds32768At388403200.bound11652218880_11652341760 (by decide)
private theorem b439_442 : Nat.count Nat.Prime 11652341760≤Nat.count Nat.Prime 11652064688+11929 :=
  join_count_delta (a:=11652064688) (b:=11652096000) (c:=11652341760) (u:=1307) (v:=10622) (w:=11929) CensusBounds32768At388370432.bound11652064688_11652096000 b440_442 (by decide)
private theorem b437_442 : Nat.count Nat.Prime 11652341760≤Nat.count Nat.Prime 11651973120+15887 :=
  join_count_delta (a:=11651973120) (b:=11652064688) (c:=11652341760) (u:=3958) (v:=11929) (w:=15887) b437_439 b439_442 (by decide)
private theorem b442_444 : Nat.count Nat.Prime 11652587520≤Nat.count Nat.Prime 11652341760+10654 :=
  join_count_delta (a:=11652341760) (b:=11652464640) (c:=11652587520) (u:=5320) (v:=5334) (w:=10654) CensusBounds32768At388403200.bound11652341760_11652464640 CensusBounds32768At388403200.bound11652464640_11652587520 (by decide)
private theorem b445_447 : Nat.count Nat.Prime 11652825053≤Nat.count Nat.Prime 11652710400+4980 :=
  join_count_delta (a:=11652710400) (b:=11652743581) (c:=11652825053) (u:=1420) (v:=3560) (w:=4980) CensusBounds32768At388403200.bound11652710400_11652743581 CensusBounds32768At388403200.bound11652743581_11652825053 (by decide)
private theorem b444_447 : Nat.count Nat.Prime 11652825053≤Nat.count Nat.Prime 11652587520+10260 :=
  join_count_delta (a:=11652587520) (b:=11652710400) (c:=11652825053) (u:=5280) (v:=4980) (w:=10260) CensusBounds32768At388403200.bound11652587520_11652710400 b445_447 (by decide)
private theorem b442_447 : Nat.count Nat.Prime 11652825053≤Nat.count Nat.Prime 11652341760+20914 :=
  join_count_delta (a:=11652341760) (b:=11652587520) (c:=11652825053) (u:=10654) (v:=10260) (w:=20914) b442_444 b444_447 (by decide)
private theorem b437_447 : Nat.count Nat.Prime 11652825053≤Nat.count Nat.Prime 11651973120+36801 :=
  join_count_delta (a:=11651973120) (b:=11652341760) (c:=11652825053) (u:=15887) (v:=20914) (w:=36801) b437_442 b442_447 (by decide)
private theorem b447_449 : Nat.count Nat.Prime 11652956160≤Nat.count Nat.Prime 11652825053+5620 :=
  join_count_delta (a:=11652825053) (b:=11652833280) (c:=11652956160) (u:=333) (v:=5287) (w:=5620) CensusBounds32768At388403200.bound11652825053_11652833280 CensusBounds32768At388403200.bound11652833280_11652956160 (by decide)
private theorem b450_452 : Nat.count Nat.Prime 11653201920≤Nat.count Nat.Prime 11652988001+9225 :=
  join_count_delta (a:=11652988001) (b:=11653079040) (c:=11653201920) (u:=3952) (v:=5273) (w:=9225) CensusBounds32768At388403200.bound11652988001_11653079040 CensusBounds32768At388435968.bound11653079040_11653201920 (by decide)
private theorem b449_452 : Nat.count Nat.Prime 11653201920≤Nat.count Nat.Prime 11652956160+10626 :=
  join_count_delta (a:=11652956160) (b:=11652988001) (c:=11653201920) (u:=1401) (v:=9225) (w:=10626) CensusBounds32768At388403200.bound11652956160_11652988001 b450_452 (by decide)
private theorem b447_452 : Nat.count Nat.Prime 11653201920≤Nat.count Nat.Prime 11652825053+16246 :=
  join_count_delta (a:=11652825053) (b:=11652956160) (c:=11653201920) (u:=5620) (v:=10626) (w:=16246) b447_449 b449_452 (by decide)
private theorem b452_454 : Nat.count Nat.Prime 11653324800≤Nat.count Nat.Prime 11653201920+5320 :=
  join_count_delta (a:=11653201920) (b:=11653286752) (c:=11653324800) (u:=3680) (v:=1640) (w:=5320) CensusBounds32768At388435968.bound11653201920_11653286752 CensusBounds32768At388435968.bound11653286752_11653324800 (by decide)
private theorem b455_457 : Nat.count Nat.Prime 11653570560≤Nat.count Nat.Prime 11653447680+5350 :=
  join_count_delta (a:=11653447680) (b:=11653476874) (c:=11653570560) (u:=1289) (v:=4061) (w:=5350) CensusBounds32768At388435968.bound11653447680_11653476874 CensusBounds32768At388435968.bound11653476874_11653570560 (by decide)
private theorem b454_457 : Nat.count Nat.Prime 11653570560≤Nat.count Nat.Prime 11653324800+10626 :=
  join_count_delta (a:=11653324800) (b:=11653447680) (c:=11653570560) (u:=5276) (v:=5350) (w:=10626) CensusBounds32768At388435968.bound11653324800_11653447680 b455_457 (by decide)
private theorem b452_457 : Nat.count Nat.Prime 11653570560≤Nat.count Nat.Prime 11653201920+15946 :=
  join_count_delta (a:=11653201920) (b:=11653324800) (c:=11653570560) (u:=5320) (v:=10626) (w:=15946) b452_454 b454_457 (by decide)
private theorem b447_457 : Nat.count Nat.Prime 11653570560≤Nat.count Nat.Prime 11652825053+32192 :=
  join_count_delta (a:=11652825053) (b:=11653201920) (c:=11653570560) (u:=16246) (v:=15946) (w:=32192) b447_452 b452_457 (by decide)
private theorem b437_457 : Nat.count Nat.Prime 11653570560≤Nat.count Nat.Prime 11651973120+68993 :=
  join_count_delta (a:=11651973120) (b:=11652825053) (c:=11653570560) (u:=36801) (v:=32192) (w:=68993) b437_447 b447_457 (by decide)
private theorem b457_459 : Nat.count Nat.Prime 11653639840≤Nat.count Nat.Prime 11653570560+2945 :=
  join_count_delta (a:=11653570560) (b:=11653612679) (c:=11653639840) (u:=1764) (v:=1181) (w:=2945) CensusBounds32768At388435968.bound11653570560_11653612679 CensusBounds32768At388435968.bound11653612679_11653639840 (by decide)
private theorem b460_462 : Nat.count Nat.Prime 11653884298≤Nat.count Nat.Prime 11653693440+8144 :=
  join_count_delta (a:=11653693440) (b:=11653816320) (c:=11653884298) (u:=5236) (v:=2908) (w:=8144) CensusBounds32768At388435968.bound11653693440_11653816320 CensusBounds32768At388435968.bound11653816320_11653884298 (by decide)
private theorem b459_462 : Nat.count Nat.Prime 11653884298≤Nat.count Nat.Prime 11653639840+10465 :=
  join_count_delta (a:=11653639840) (b:=11653693440) (c:=11653884298) (u:=2321) (v:=8144) (w:=10465) CensusBounds32768At388435968.bound11653639840_11653693440 b460_462 (by decide)
private theorem b457_462 : Nat.count Nat.Prime 11653884298≤Nat.count Nat.Prime 11653570560+13410 :=
  join_count_delta (a:=11653570560) (b:=11653639840) (c:=11653884298) (u:=2945) (v:=10465) (w:=13410) b457_459 b459_462 (by decide)
private theorem b462_464 : Nat.count Nat.Prime 11654020113≤Nat.count Nat.Prime 11653884298+5877 :=
  join_count_delta (a:=11653884298) (b:=11653939200) (c:=11654020113) (u:=2349) (v:=3528) (w:=5877) CensusBounds32768At388435968.bound11653884298_11653939200 CensusBounds32768At388435968.bound11653939200_11654020113 (by decide)
private theorem b465_467 : Nat.count Nat.Prime 11654307840≤Nat.count Nat.Prime 11654062080+10597 :=
  join_count_delta (a:=11654062080) (b:=11654184960) (c:=11654307840) (u:=5285) (v:=5312) (w:=10597) CensusBounds32768At388468736.bound11654062080_11654184960 CensusBounds32768At388468736.bound11654184960_11654307840 (by decide)
private theorem b464_467 : Nat.count Nat.Prime 11654307840≤Nat.count Nat.Prime 11654020113+12442 :=
  join_count_delta (a:=11654020113) (b:=11654062080) (c:=11654307840) (u:=1845) (v:=10597) (w:=12442) CensusBounds32768At388435968.bound11654020113_11654062080 b465_467 (by decide)
private theorem b462_467 : Nat.count Nat.Prime 11654307840≤Nat.count Nat.Prime 11653884298+18319 :=
  join_count_delta (a:=11653884298) (b:=11654020113) (c:=11654307840) (u:=5877) (v:=12442) (w:=18319) b462_464 b464_467 (by decide)
private theorem b457_467 : Nat.count Nat.Prime 11654307840≤Nat.count Nat.Prime 11653570560+31729 :=
  join_count_delta (a:=11653570560) (b:=11653884298) (c:=11654307840) (u:=13410) (v:=18319) (w:=31729) b457_462 b462_467 (by decide)
private theorem b467_469 : Nat.count Nat.Prime 11654430720≤Nat.count Nat.Prime 11654307840+5283 :=
  join_count_delta (a:=11654307840) (b:=11654427576) (c:=11654430720) (u:=5143) (v:=140) (w:=5283) CensusBounds32768At388468736.bound11654307840_11654427576 CensusBounds32768At388468736.bound11654427576_11654430720 (by decide)
private theorem b470_472 : Nat.count Nat.Prime 11654676480≤Nat.count Nat.Prime 11654553600+5310 :=
  join_count_delta (a:=11654553600) (b:=11654617735) (c:=11654676480) (u:=2789) (v:=2521) (w:=5310) CensusBounds32768At388468736.bound11654553600_11654617735 CensusBounds32768At388468736.bound11654617735_11654676480 (by decide)
private theorem b469_472 : Nat.count Nat.Prime 11654676480≤Nat.count Nat.Prime 11654430720+10706 :=
  join_count_delta (a:=11654430720) (b:=11654553600) (c:=11654676480) (u:=5396) (v:=5310) (w:=10706) CensusBounds32768At388468736.bound11654430720_11654553600 b470_472 (by decide)
private theorem b467_472 : Nat.count Nat.Prime 11654676480≤Nat.count Nat.Prime 11654307840+15989 :=
  join_count_delta (a:=11654307840) (b:=11654430720) (c:=11654676480) (u:=5283) (v:=10706) (w:=15989) b467_469 b469_472 (by decide)
private theorem b472_474 : Nat.count Nat.Prime 11654922240≤Nat.count Nat.Prime 11654676480+10536 :=
  join_count_delta (a:=11654676480) (b:=11654799360) (c:=11654922240) (u:=5289) (v:=5247) (w:=10536) CensusBounds32768At388468736.bound11654676480_11654799360 CensusBounds32768At388468736.bound11654799360_11654922240 (by decide)
private theorem b475_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11654998072+7376 :=
  join_count_delta (a:=11654998072) (b:=11655045120) (c:=11655168000) (u:=2092) (v:=5284) (w:=7376) CensusBounds32768At388468736.bound11654998072_11655045120 CensusBounds32768At388501504.bound11655045120_11655168000 (by decide)
private theorem b474_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11654922240+10601 :=
  join_count_delta (a:=11654922240) (b:=11654998072) (c:=11655168000) (u:=3225) (v:=7376) (w:=10601) CensusBounds32768At388468736.bound11654922240_11654998072 b475_477 (by decide)
private theorem b472_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11654676480+21137 :=
  join_count_delta (a:=11654676480) (b:=11654922240) (c:=11655168000) (u:=10536) (v:=10601) (w:=21137) b472_474 b474_477 (by decide)
private theorem b467_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11654307840+37126 :=
  join_count_delta (a:=11654307840) (b:=11654676480) (c:=11655168000) (u:=15989) (v:=21137) (w:=37126) b467_472 b472_477 (by decide)
private theorem b457_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11653570560+68855 :=
  join_count_delta (a:=11653570560) (b:=11654307840) (c:=11655168000) (u:=31729) (v:=37126) (w:=68855) b457_467 b467_477 (by decide)
private theorem b437_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11651973120+137848 :=
  join_count_delta (a:=11651973120) (b:=11653570560) (c:=11655168000) (u:=68993) (v:=68855) (w:=137848) b437_457 b457_477 (by decide)
private theorem b397_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11649024000+265269 :=
  join_count_delta (a:=11649024000) (b:=11651973120) (c:=11655168000) (u:=127421) (v:=137848) (w:=265269) b397_437 b437_477 (by decide)
private theorem b318_477 : Nat.count Nat.Prime 11655168000≤Nat.count Nat.Prime 11643002880+524646 :=
  join_count_delta (a:=11643002880) (b:=11649024000) (c:=11655168000) (u:=259377) (v:=265269) (w:=524646) b318_397 b397_477 (by decide)
private theorem b477_479 : Nat.count Nat.Prime 11655290880≤Nat.count Nat.Prime 11655168000+5336 :=
  join_count_delta (a:=11655168000) (b:=11655269756) (c:=11655290880) (u:=4411) (v:=925) (w:=5336) CensusBounds32768At388501504.bound11655168000_11655269756 CensusBounds32768At388501504.bound11655269756_11655290880 (by decide)
private theorem b479_481 : Nat.count Nat.Prime 11655413760≤Nat.count Nat.Prime 11655290880+5348 :=
  join_count_delta (a:=11655290880) (b:=11655324094) (c:=11655413760) (u:=1435) (v:=3913) (w:=5348) CensusBounds32768At388501504.bound11655290880_11655324094 CensusBounds32768At388501504.bound11655324094_11655413760 (by decide)
private theorem b477_481 : Nat.count Nat.Prime 11655413760≤Nat.count Nat.Prime 11655168000+10684 :=
  join_count_delta (a:=11655168000) (b:=11655290880) (c:=11655413760) (u:=5336) (v:=5348) (w:=10684) b477_479 b479_481 (by decide)
private theorem b481_483 : Nat.count Nat.Prime 11655536640≤Nat.count Nat.Prime 11655413760+5290 :=
  join_count_delta (a:=11655413760) (b:=11655514283) (c:=11655536640) (u:=4309) (v:=981) (w:=5290) CensusBounds32768At388501504.bound11655413760_11655514283 CensusBounds32768At388501504.bound11655514283_11655536640 (by decide)
private theorem b484_486 : Nat.count Nat.Prime 11655650135≤Nat.count Nat.Prime 11655568623+3495 :=
  join_count_delta (a:=11655568623) (b:=11655595794) (c:=11655650135) (u:=1175) (v:=2320) (w:=3495) CensusBounds32768At388501504.bound11655568623_11655595794 CensusBounds32768At388501504.bound11655595794_11655650135 (by decide)
private theorem b483_486 : Nat.count Nat.Prime 11655650135≤Nat.count Nat.Prime 11655536640+4876 :=
  join_count_delta (a:=11655536640) (b:=11655568623) (c:=11655650135) (u:=1381) (v:=3495) (w:=4876) CensusBounds32768At388501504.bound11655536640_11655568623 b484_486 (by decide)
private theorem b481_486 : Nat.count Nat.Prime 11655650135≤Nat.count Nat.Prime 11655413760+10166 :=
  join_count_delta (a:=11655413760) (b:=11655536640) (c:=11655650135) (u:=5290) (v:=4876) (w:=10166) b481_483 b483_486 (by decide)
private theorem b477_486 : Nat.count Nat.Prime 11655650135≤Nat.count Nat.Prime 11655168000+20850 :=
  join_count_delta (a:=11655168000) (b:=11655413760) (c:=11655650135) (u:=10684) (v:=10166) (w:=20850) b477_481 b481_486 (by decide)
private theorem b486_488 : Nat.count Nat.Prime 11655677306≤Nat.count Nat.Prime 11655650135+1185 :=
  join_count_delta (a:=11655650135) (b:=11655659520) (c:=11655677306) (u:=409) (v:=776) (w:=1185) CensusBounds32768At388501504.bound11655650135_11655659520 CensusBounds32768At388501504.bound11655659520_11655677306 (by decide)
private theorem b489_491 : Nat.count Nat.Prime 11655976194≤Nat.count Nat.Prime 11655782400+8376 :=
  join_count_delta (a:=11655782400) (b:=11655905280) (c:=11655976194) (u:=5337) (v:=3039) (w:=8376) CensusBounds32768At388501504.bound11655782400_11655905280 CensusBounds32768At388501504.bound11655905280_11655976194 (by decide)
private theorem b488_491 : Nat.count Nat.Prime 11655976194≤Nat.count Nat.Prime 11655677306+12886 :=
  join_count_delta (a:=11655677306) (b:=11655782400) (c:=11655976194) (u:=4510) (v:=8376) (w:=12886) CensusBounds32768At388501504.bound11655677306_11655782400 b489_491 (by decide)
private theorem b486_491 : Nat.count Nat.Prime 11655976194≤Nat.count Nat.Prime 11655650135+14071 :=
  join_count_delta (a:=11655650135) (b:=11655677306) (c:=11655976194) (u:=1185) (v:=12886) (w:=14071) b486_488 b488_491 (by decide)
private theorem b491_493 : Nat.count Nat.Prime 11656151040≤Nat.count Nat.Prime 11655976194+7559 :=
  join_count_delta (a:=11655976194) (b:=11656028160) (c:=11656151040) (u:=2230) (v:=5329) (w:=7559) CensusBounds32768At388501504.bound11655976194_11656028160 CensusBounds32768At388534272.bound11656028160_11656151040 (by decide)
private theorem b494_496 : Nat.count Nat.Prime 11656396800≤Nat.count Nat.Prime 11656273920+5261 :=
  join_count_delta (a:=11656273920) (b:=11656329446) (c:=11656396800) (u:=2363) (v:=2898) (w:=5261) CensusBounds32768At388534272.bound11656273920_11656329446 CensusBounds32768At388534272.bound11656329446_11656396800 (by decide)
private theorem b493_496 : Nat.count Nat.Prime 11656396800≤Nat.count Nat.Prime 11656151040+10511 :=
  join_count_delta (a:=11656151040) (b:=11656273920) (c:=11656396800) (u:=5250) (v:=5261) (w:=10511) CensusBounds32768At388534272.bound11656151040_11656273920 b494_496 (by decide)
private theorem b491_496 : Nat.count Nat.Prime 11656396800≤Nat.count Nat.Prime 11655976194+18070 :=
  join_count_delta (a:=11655976194) (b:=11656151040) (c:=11656396800) (u:=7559) (v:=10511) (w:=18070) b491_493 b493_496 (by decide)
private theorem b486_496 : Nat.count Nat.Prime 11656396800≤Nat.count Nat.Prime 11655650135+32141 :=
  join_count_delta (a:=11655650135) (b:=11655976194) (c:=11656396800) (u:=14071) (v:=18070) (w:=32141) b486_491 b491_496 (by decide)
private theorem b477_496 : Nat.count Nat.Prime 11656396800≤Nat.count Nat.Prime 11655168000+52991 :=
  join_count_delta (a:=11655168000) (b:=11655650135) (c:=11656396800) (u:=20850) (v:=32141) (w:=52991) b477_486 b486_496 (by decide)
private theorem b496_498 : Nat.count Nat.Prime 11656519680≤Nat.count Nat.Prime 11656396800+5254 :=
  join_count_delta (a:=11656396800) (b:=11656410968) (c:=11656519680) (u:=605) (v:=4649) (w:=5254) CensusBounds32768At388534272.bound11656396800_11656410968 CensusBounds32768At388534272.bound11656410968_11656519680 (by decide)
private theorem b499_501 : Nat.count Nat.Prime 11656765440≤Nat.count Nat.Prime 11656642560+5332 :=
  join_count_delta (a:=11656642560) (b:=11656737070) (c:=11656765440) (u:=4081) (v:=1251) (w:=5332) CensusBounds32768At388534272.bound11656642560_11656737070 CensusBounds32768At388534272.bound11656737070_11656765440 (by decide)
private theorem b498_501 : Nat.count Nat.Prime 11656765440≤Nat.count Nat.Prime 11656519680+10657 :=
  join_count_delta (a:=11656519680) (b:=11656642560) (c:=11656765440) (u:=5325) (v:=5332) (w:=10657) CensusBounds32768At388534272.bound11656519680_11656642560 b499_501 (by decide)
private theorem b496_501 : Nat.count Nat.Prime 11656765440≤Nat.count Nat.Prime 11656396800+15911 :=
  join_count_delta (a:=11656396800) (b:=11656519680) (c:=11656765440) (u:=5254) (v:=10657) (w:=15911) b496_498 b498_501 (by decide)
private theorem b501_503 : Nat.count Nat.Prime 11656888320≤Nat.count Nat.Prime 11656765440+5296 :=
  join_count_delta (a:=11656765440) (b:=11656818598) (c:=11656888320) (u:=2283) (v:=3013) (w:=5296) CensusBounds32768At388534272.bound11656765440_11656818598 CensusBounds32768At388534272.bound11656818598_11656888320 (by decide)
private theorem b504_506 : Nat.count Nat.Prime 11657134080≤Nat.count Nat.Prime 11657011200+5272 :=
  join_count_delta (a:=11657011200) (b:=11657036013) (c:=11657134080) (u:=1076) (v:=4196) (w:=5272) CensusBounds32768At388567040.bound11657011200_11657036013 CensusBounds32768At388567040.bound11657036013_11657134080 (by decide)
private theorem b503_506 : Nat.count Nat.Prime 11657134080≤Nat.count Nat.Prime 11656888320+10521 :=
  join_count_delta (a:=11656888320) (b:=11657011200) (c:=11657134080) (u:=5249) (v:=5272) (w:=10521) CensusBounds32768At388534272.bound11656888320_11657011200 b504_506 (by decide)
private theorem b501_506 : Nat.count Nat.Prime 11657134080≤Nat.count Nat.Prime 11656765440+15817 :=
  join_count_delta (a:=11656765440) (b:=11656888320) (c:=11657134080) (u:=5296) (v:=10521) (w:=15817) b501_503 b503_506 (by decide)
private theorem b496_506 : Nat.count Nat.Prime 11657134080≤Nat.count Nat.Prime 11656396800+31728 :=
  join_count_delta (a:=11656396800) (b:=11656765440) (c:=11657134080) (u:=15911) (v:=15817) (w:=31728) b496_501 b501_506 (by decide)
private theorem b506_508 : Nat.count Nat.Prime 11657256960≤Nat.count Nat.Prime 11657134080+5376 :=
  join_count_delta (a:=11657134080) (b:=11657199079) (c:=11657256960) (u:=2855) (v:=2521) (w:=5376) CensusBounds32768At388567040.bound11657134080_11657199079 CensusBounds32768At388567040.bound11657199079_11657256960 (by decide)
private theorem b509_511 : Nat.count Nat.Prime 11657443686≤Nat.count Nat.Prime 11657362149+3524 :=
  join_count_delta (a:=11657362149) (b:=11657379840) (c:=11657443686) (u:=753) (v:=2771) (w:=3524) CensusBounds32768At388567040.bound11657362149_11657379840 CensusBounds32768At388567040.bound11657379840_11657443686 (by decide)
private theorem b508_511 : Nat.count Nat.Prime 11657443686≤Nat.count Nat.Prime 11657256960+7999 :=
  join_count_delta (a:=11657256960) (b:=11657362149) (c:=11657443686) (u:=4475) (v:=3524) (w:=7999) CensusBounds32768At388567040.bound11657256960_11657362149 b509_511 (by decide)
private theorem b506_511 : Nat.count Nat.Prime 11657443686≤Nat.count Nat.Prime 11657134080+13375 :=
  join_count_delta (a:=11657134080) (b:=11657256960) (c:=11657443686) (u:=5376) (v:=7999) (w:=13375) b506_508 b508_511 (by decide)
private theorem b511_513 : Nat.count Nat.Prime 11657606764≤Nat.count Nat.Prime 11657443686+7136 :=
  join_count_delta (a:=11657443686) (b:=11657502720) (c:=11657606764) (u:=2640) (v:=4496) (w:=7136) CensusBounds32768At388567040.bound11657443686_11657502720 CensusBounds32768At388567040.bound11657502720_11657606764 (by decide)
private theorem b514_516 : Nat.count Nat.Prime 11657871360≤Nat.count Nat.Prime 11657625600+10633 :=
  join_count_delta (a:=11657625600) (b:=11657748480) (c:=11657871360) (u:=5343) (v:=5290) (w:=10633) CensusBounds32768At388567040.bound11657625600_11657748480 CensusBounds32768At388567040.bound11657748480_11657871360 (by decide)
private theorem b513_516 : Nat.count Nat.Prime 11657871360≤Nat.count Nat.Prime 11657606764+11469 :=
  join_count_delta (a:=11657606764) (b:=11657625600) (c:=11657871360) (u:=836) (v:=10633) (w:=11469) CensusBounds32768At388567040.bound11657606764_11657625600 b514_516 (by decide)
private theorem b511_516 : Nat.count Nat.Prime 11657871360≤Nat.count Nat.Prime 11657443686+18605 :=
  join_count_delta (a:=11657443686) (b:=11657606764) (c:=11657871360) (u:=7136) (v:=11469) (w:=18605) b511_513 b513_516 (by decide)
private theorem b506_516 : Nat.count Nat.Prime 11657871360≤Nat.count Nat.Prime 11657134080+31980 :=
  join_count_delta (a:=11657134080) (b:=11657443686) (c:=11657871360) (u:=13375) (v:=18605) (w:=31980) b506_511 b511_516 (by decide)
private theorem b496_516 : Nat.count Nat.Prime 11657871360≤Nat.count Nat.Prime 11656396800+63708 :=
  join_count_delta (a:=11656396800) (b:=11657134080) (c:=11657871360) (u:=31728) (v:=31980) (w:=63708) b496_506 b506_516 (by decide)
private theorem b477_516 : Nat.count Nat.Prime 11657871360≤Nat.count Nat.Prime 11655168000+116699 :=
  join_count_delta (a:=11655168000) (b:=11656396800) (c:=11657871360) (u:=52991) (v:=63708) (w:=116699) b477_496 b496_516 (by decide)
private theorem b516_518 : Nat.count Nat.Prime 11658117120≤Nat.count Nat.Prime 11657871360+10679 :=
  join_count_delta (a:=11657871360) (b:=11657994240) (c:=11658117120) (u:=5367) (v:=5312) (w:=10679) CensusBounds32768At388567040.bound11657871360_11657994240 CensusBounds32768At388599808.bound11657994240_11658117120 (by decide)
private theorem b519_521 : Nat.count Nat.Prime 11658422220≤Nat.count Nat.Prime 11658240000+7928 :=
  join_count_delta (a:=11658240000) (b:=11658362880) (c:=11658422220) (u:=5341) (v:=2587) (w:=7928) CensusBounds32768At388599808.bound11658240000_11658362880 CensusBounds32768At388599808.bound11658362880_11658422220 (by decide)
private theorem b518_521 : Nat.count Nat.Prime 11658422220≤Nat.count Nat.Prime 11658117120+13311 :=
  join_count_delta (a:=11658117120) (b:=11658240000) (c:=11658422220) (u:=5383) (v:=7928) (w:=13311) CensusBounds32768At388599808.bound11658117120_11658240000 b519_521 (by decide)
private theorem b516_521 : Nat.count Nat.Prime 11658422220≤Nat.count Nat.Prime 11657871360+23990 :=
  join_count_delta (a:=11657871360) (b:=11658117120) (c:=11658422220) (u:=10679) (v:=13311) (w:=23990) b516_518 b518_521 (by decide)
private theorem b521_523 : Nat.count Nat.Prime 11658503771≤Nat.count Nat.Prime 11658422220+3463 :=
  join_count_delta (a:=11658422220) (b:=11658485760) (c:=11658503771) (u:=2687) (v:=776) (w:=3463) CensusBounds32768At388599808.bound11658422220_11658485760 CensusBounds32768At388599808.bound11658485760_11658503771 (by decide)
private theorem b524_526 : Nat.count Nat.Prime 11658608640≤Nat.count Nat.Prime 11658530956+3378 :=
  join_count_delta (a:=11658530956) (b:=11658585324) (c:=11658608640) (u:=2380) (v:=998) (w:=3378) CensusBounds32768At388599808.bound11658530956_11658585324 CensusBounds32768At388599808.bound11658585324_11658608640 (by decide)
private theorem b523_526 : Nat.count Nat.Prime 11658608640≤Nat.count Nat.Prime 11658503771+4516 :=
  join_count_delta (a:=11658503771) (b:=11658530956) (c:=11658608640) (u:=1138) (v:=3378) (w:=4516) CensusBounds32768At388599808.bound11658503771_11658530956 b524_526 (by decide)
private theorem b521_526 : Nat.count Nat.Prime 11658608640≤Nat.count Nat.Prime 11658422220+7979 :=
  join_count_delta (a:=11658422220) (b:=11658503771) (c:=11658608640) (u:=3463) (v:=4516) (w:=7979) b521_523 b523_526 (by decide)
private theorem b516_526 : Nat.count Nat.Prime 11658608640≤Nat.count Nat.Prime 11657871360+31969 :=
  join_count_delta (a:=11657871360) (b:=11658422220) (c:=11658608640) (u:=23990) (v:=7979) (w:=31969) b516_521 b521_526 (by decide)
private theorem b526_528 : Nat.count Nat.Prime 11658775619≤Nat.count Nat.Prime 11658608640+7224 :=
  join_count_delta (a:=11658608640) (b:=11658731520) (c:=11658775619) (u:=5373) (v:=1851) (w:=7224) CensusBounds32768At388599808.bound11658608640_11658731520 CensusBounds32768At388599808.bound11658731520_11658775619 (by decide)
private theorem b529_531 : Nat.count Nat.Prime 11658938734≤Nat.count Nat.Prime 11658854400+3657 :=
  join_count_delta (a:=11658854400) (b:=11658911548) (c:=11658938734) (u:=2470) (v:=1187) (w:=3657) CensusBounds32768At388599808.bound11658854400_11658911548 CensusBounds32768At388599808.bound11658911548_11658938734 (by decide)
private theorem b528_531 : Nat.count Nat.Prime 11658938734≤Nat.count Nat.Prime 11658775619+7129 :=
  join_count_delta (a:=11658775619) (b:=11658854400) (c:=11658938734) (u:=3472) (v:=3657) (w:=7129) CensusBounds32768At388599808.bound11658775619_11658854400 b529_531 (by decide)
private theorem b526_531 : Nat.count Nat.Prime 11658938734≤Nat.count Nat.Prime 11658608640+14353 :=
  join_count_delta (a:=11658608640) (b:=11658775619) (c:=11658938734) (u:=7224) (v:=7129) (w:=14353) b526_528 b528_531 (by decide)
private theorem b531_533 : Nat.count Nat.Prime 11658993107≤Nat.count Nat.Prime 11658938734+2362 :=
  join_count_delta (a:=11658938734) (b:=11658977280) (c:=11658993107) (u:=1685) (v:=677) (w:=2362) CensusBounds32768At388599808.bound11658938734_11658977280 CensusBounds32768At388632576.bound11658977280_11658993107 (by decide)
private theorem b534_536 : Nat.count Nat.Prime 11659264977≤Nat.count Nat.Prime 11659100160+7097 :=
  join_count_delta (a:=11659100160) (b:=11659223040) (c:=11659264977) (u:=5289) (v:=1808) (w:=7097) CensusBounds32768At388632576.bound11659100160_11659223040 CensusBounds32768At388632576.bound11659223040_11659264977 (by decide)
private theorem b533_536 : Nat.count Nat.Prime 11659264977≤Nat.count Nat.Prime 11658993107+11720 :=
  join_count_delta (a:=11658993107) (b:=11659100160) (c:=11659264977) (u:=4623) (v:=7097) (w:=11720) CensusBounds32768At388632576.bound11658993107_11659100160 b534_536 (by decide)
private theorem b531_536 : Nat.count Nat.Prime 11659264977≤Nat.count Nat.Prime 11658938734+14082 :=
  join_count_delta (a:=11658938734) (b:=11658993107) (c:=11659264977) (u:=2362) (v:=11720) (w:=14082) b531_533 b533_536 (by decide)
private theorem b526_536 : Nat.count Nat.Prime 11659264977≤Nat.count Nat.Prime 11658608640+28435 :=
  join_count_delta (a:=11658608640) (b:=11658938734) (c:=11659264977) (u:=14353) (v:=14082) (w:=28435) b526_531 b531_536 (by decide)
private theorem b516_536 : Nat.count Nat.Prime 11659264977≤Nat.count Nat.Prime 11657871360+60404 :=
  join_count_delta (a:=11657871360) (b:=11658608640) (c:=11659264977) (u:=31969) (v:=28435) (w:=60404) b516_526 b526_536 (by decide)
private theorem b536_538 : Nat.count Nat.Prime 11659468800≤Nat.count Nat.Prime 11659264977+8749 :=
  join_count_delta (a:=11659264977) (b:=11659345920) (c:=11659468800) (u:=3476) (v:=5273) (w:=8749) CensusBounds32768At388632576.bound11659264977_11659345920 CensusBounds32768At388632576.bound11659345920_11659468800 (by decide)
private theorem b539_541 : Nat.count Nat.Prime 11659591239≤Nat.count Nat.Prime 11659482483+4708 :=
  join_count_delta (a:=11659482483) (b:=11659509671) (c:=11659591239) (u:=1175) (v:=3533) (w:=4708) CensusBounds32768At388632576.bound11659482483_11659509671 CensusBounds32768At388632576.bound11659509671_11659591239 (by decide)
private theorem b538_541 : Nat.count Nat.Prime 11659591239≤Nat.count Nat.Prime 11659468800+5321 :=
  join_count_delta (a:=11659468800) (b:=11659482483) (c:=11659591239) (u:=613) (v:=4708) (w:=5321) CensusBounds32768At388632576.bound11659468800_11659482483 b539_541 (by decide)
private theorem b536_541 : Nat.count Nat.Prime 11659591239≤Nat.count Nat.Prime 11659264977+14070 :=
  join_count_delta (a:=11659264977) (b:=11659468800) (c:=11659591239) (u:=8749) (v:=5321) (w:=14070) b536_538 b538_541 (by decide)
private theorem b541_543 : Nat.count Nat.Prime 11659714560≤Nat.count Nat.Prime 11659591239+5301 :=
  join_count_delta (a:=11659591239) (b:=11659591680) (c:=11659714560) (u:=26) (v:=5275) (w:=5301) CensusBounds32768At388632576.bound11659591239_11659591680 CensusBounds32768At388632576.bound11659591680_11659714560 (by decide)
private theorem b544_546 : Nat.count Nat.Prime 11659960320≤Nat.count Nat.Prime 11659727186+10043 :=
  join_count_delta (a:=11659727186) (b:=11659837440) (c:=11659960320) (u:=4684) (v:=5359) (w:=10043) CensusBounds32768At388632576.bound11659727186_11659837440 CensusBounds32768At388632576.bound11659837440_11659960320 (by decide)
private theorem b543_546 : Nat.count Nat.Prime 11659960320≤Nat.count Nat.Prime 11659714560+10569 :=
  join_count_delta (a:=11659714560) (b:=11659727186) (c:=11659960320) (u:=526) (v:=10043) (w:=10569) CensusBounds32768At388632576.bound11659714560_11659727186 b544_546 (by decide)
private theorem b541_546 : Nat.count Nat.Prime 11659960320≤Nat.count Nat.Prime 11659591239+15870 :=
  join_count_delta (a:=11659591239) (b:=11659714560) (c:=11659960320) (u:=5301) (v:=10569) (w:=15870) b541_543 b543_546 (by decide)
private theorem b536_546 : Nat.count Nat.Prime 11659960320≤Nat.count Nat.Prime 11659264977+29940 :=
  join_count_delta (a:=11659264977) (b:=11659591239) (c:=11659960320) (u:=14070) (v:=15870) (w:=29940) b536_541 b541_546 (by decide)
private theorem b546_548 : Nat.count Nat.Prime 11660083200≤Nat.count Nat.Prime 11659960320+5404 :=
  join_count_delta (a:=11659960320) (b:=11660053474) (c:=11660083200) (u:=4106) (v:=1298) (w:=5404) CensusBounds32768At388665344.bound11659960320_11660053474 CensusBounds32768At388665344.bound11660053474_11660083200 (by decide)
private theorem b549_551 : Nat.count Nat.Prime 11660451840≤Nat.count Nat.Prime 11660206080+10641 :=
  join_count_delta (a:=11660206080) (b:=11660328960) (c:=11660451840) (u:=5274) (v:=5367) (w:=10641) CensusBounds32768At388665344.bound11660206080_11660328960 CensusBounds32768At388665344.bound11660328960_11660451840 (by decide)
private theorem b548_551 : Nat.count Nat.Prime 11660451840≤Nat.count Nat.Prime 11660083200+15853 :=
  join_count_delta (a:=11660083200) (b:=11660206080) (c:=11660451840) (u:=5212) (v:=10641) (w:=15853) CensusBounds32768At388665344.bound11660083200_11660206080 b549_551 (by decide)
private theorem b546_551 : Nat.count Nat.Prime 11660451840≤Nat.count Nat.Prime 11659960320+21257 :=
  join_count_delta (a:=11659960320) (b:=11660083200) (c:=11660451840) (u:=5404) (v:=15853) (w:=21257) b546_548 b548_551 (by decide)
private theorem b551_553 : Nat.count Nat.Prime 11660697600≤Nat.count Nat.Prime 11660451840+10584 :=
  join_count_delta (a:=11660451840) (b:=11660574720) (c:=11660697600) (u:=5277) (v:=5307) (w:=10584) CensusBounds32768At388665344.bound11660451840_11660574720 CensusBounds32768At388665344.bound11660574720_11660697600 (by decide)
private theorem b554_556 : Nat.count Nat.Prime 11660814882≤Nat.count Nat.Prime 11660706103+4730 :=
  join_count_delta (a:=11660706103) (b:=11660733297) (c:=11660814882) (u:=1201) (v:=3529) (w:=4730) CensusBounds32768At388665344.bound11660706103_11660733297 CensusBounds32768At388665344.bound11660733297_11660814882 (by decide)
private theorem b553_556 : Nat.count Nat.Prime 11660814882≤Nat.count Nat.Prime 11660697600+5090 :=
  join_count_delta (a:=11660697600) (b:=11660706103) (c:=11660814882) (u:=360) (v:=4730) (w:=5090) CensusBounds32768At388665344.bound11660697600_11660706103 b554_556 (by decide)
private theorem b551_556 : Nat.count Nat.Prime 11660814882≤Nat.count Nat.Prime 11660451840+15674 :=
  join_count_delta (a:=11660451840) (b:=11660697600) (c:=11660814882) (u:=10584) (v:=5090) (w:=15674) b551_553 b553_556 (by decide)
private theorem b546_556 : Nat.count Nat.Prime 11660814882≤Nat.count Nat.Prime 11659960320+36931 :=
  join_count_delta (a:=11659960320) (b:=11660451840) (c:=11660814882) (u:=21257) (v:=15674) (w:=36931) b546_551 b551_556 (by decide)
private theorem b536_556 : Nat.count Nat.Prime 11660814882≤Nat.count Nat.Prime 11659264977+66871 :=
  join_count_delta (a:=11659264977) (b:=11659960320) (c:=11660814882) (u:=29940) (v:=36931) (w:=66871) b536_546 b546_556 (by decide)
private theorem b516_556 : Nat.count Nat.Prime 11660814882≤Nat.count Nat.Prime 11657871360+127275 :=
  join_count_delta (a:=11657871360) (b:=11659264977) (c:=11660814882) (u:=60404) (v:=66871) (w:=127275) b516_536 b536_556 (by decide)
private theorem b477_556 : Nat.count Nat.Prime 11660814882≤Nat.count Nat.Prime 11655168000+243974 :=
  join_count_delta (a:=11655168000) (b:=11657871360) (c:=11660814882) (u:=116699) (v:=127275) (w:=243974) b477_516 b516_556 (by decide)
private theorem b556_558 : Nat.count Nat.Prime 11660869272≤Nat.count Nat.Prime 11660814882+2406 :=
  join_count_delta (a:=11660814882) (b:=11660820480) (c:=11660869272) (u:=236) (v:=2170) (w:=2406) CensusBounds32768At388665344.bound11660814882_11660820480 CensusBounds32768At388665344.bound11660820480_11660869272 (by decide)
private theorem b559_561 : Nat.count Nat.Prime 11661066240≤Nat.count Nat.Prime 11660896467+7377 :=
  join_count_delta (a:=11660896467) (b:=11660943360) (c:=11661066240) (u:=2038) (v:=5339) (w:=7377) CensusBounds32768At388665344.bound11660896467_11660943360 CensusBounds32768At388698112.bound11660943360_11661066240 (by decide)
private theorem b558_561 : Nat.count Nat.Prime 11661066240≤Nat.count Nat.Prime 11660869272+8562 :=
  join_count_delta (a:=11660869272) (b:=11660896467) (c:=11661066240) (u:=1185) (v:=7377) (w:=8562) CensusBounds32768At388665344.bound11660869272_11660896467 b559_561 (by decide)
private theorem b556_561 : Nat.count Nat.Prime 11661066240≤Nat.count Nat.Prime 11660814882+10968 :=
  join_count_delta (a:=11660814882) (b:=11660869272) (c:=11661066240) (u:=2406) (v:=8562) (w:=10968) b556_558 b558_561 (by decide)
private theorem b561_563 : Nat.count Nat.Prime 11661189120≤Nat.count Nat.Prime 11661066240+5302 :=
  join_count_delta (a:=11661066240) (b:=11661114033) (c:=11661189120) (u:=2058) (v:=3244) (w:=5302) CensusBounds32768At388698112.bound11661066240_11661114033 CensusBounds32768At388698112.bound11661114033_11661189120 (by decide)
private theorem b564_566 : Nat.count Nat.Prime 11661434880≤Nat.count Nat.Prime 11661277214+6786 :=
  join_count_delta (a:=11661277214) (b:=11661312000) (c:=11661434880) (u:=1487) (v:=5299) (w:=6786) CensusBounds32768At388698112.bound11661277214_11661312000 CensusBounds32768At388698112.bound11661312000_11661434880 (by decide)
private theorem b563_566 : Nat.count Nat.Prime 11661434880≤Nat.count Nat.Prime 11661189120+10591 :=
  join_count_delta (a:=11661189120) (b:=11661277214) (c:=11661434880) (u:=3805) (v:=6786) (w:=10591) CensusBounds32768At388698112.bound11661189120_11661277214 b564_566 (by decide)
private theorem b561_566 : Nat.count Nat.Prime 11661434880≤Nat.count Nat.Prime 11661066240+15893 :=
  join_count_delta (a:=11661066240) (b:=11661189120) (c:=11661434880) (u:=5302) (v:=10591) (w:=15893) b561_563 b563_566 (by decide)
private theorem b556_566 : Nat.count Nat.Prime 11661434880≤Nat.count Nat.Prime 11660814882+26861 :=
  join_count_delta (a:=11660814882) (b:=11661066240) (c:=11661434880) (u:=10968) (v:=15893) (w:=26861) b556_561 b561_566 (by decide)
private theorem b566_568 : Nat.count Nat.Prime 11661630786≤Nat.count Nat.Prime 11661434880+8511 :=
  join_count_delta (a:=11661434880) (b:=11661557760) (c:=11661630786) (u:=5362) (v:=3149) (w:=8511) CensusBounds32768At388698112.bound11661434880_11661557760 CensusBounds32768At388698112.bound11661557760_11661630786 (by decide)
private theorem b569_571 : Nat.count Nat.Prime 11661926400≤Nat.count Nat.Prime 11661680640+10627 :=
  join_count_delta (a:=11661680640) (b:=11661803520) (c:=11661926400) (u:=5317) (v:=5310) (w:=10627) CensusBounds32768At388698112.bound11661680640_11661803520 CensusBounds32768At388698112.bound11661803520_11661926400 (by decide)
private theorem b568_571 : Nat.count Nat.Prime 11661926400≤Nat.count Nat.Prime 11661630786+12774 :=
  join_count_delta (a:=11661630786) (b:=11661680640) (c:=11661926400) (u:=2147) (v:=10627) (w:=12774) CensusBounds32768At388698112.bound11661630786_11661680640 b569_571 (by decide)
private theorem b566_571 : Nat.count Nat.Prime 11661926400≤Nat.count Nat.Prime 11661434880+21285 :=
  join_count_delta (a:=11661434880) (b:=11661630786) (c:=11661926400) (u:=8511) (v:=12774) (w:=21285) b566_568 b568_571 (by decide)
private theorem b571_573 : Nat.count Nat.Prime 11662172160≤Nat.count Nat.Prime 11661926400+10678 :=
  join_count_delta (a:=11661926400) (b:=11662049280) (c:=11662172160) (u:=5326) (v:=5352) (w:=10678) CensusBounds32768At388730880.bound11661926400_11662049280 CensusBounds32768At388730880.bound11662049280_11662172160 (by decide)
private theorem b574_576 : Nat.count Nat.Prime 11662365198≤Nat.count Nat.Prime 11662201988+7061 :=
  join_count_delta (a:=11662201988) (b:=11662295040) (c:=11662365198) (u:=4018) (v:=3043) (w:=7061) CensusBounds32768At388730880.bound11662201988_11662295040 CensusBounds32768At388730880.bound11662295040_11662365198 (by decide)
private theorem b573_576 : Nat.count Nat.Prime 11662365198≤Nat.count Nat.Prime 11662172160+8330 :=
  join_count_delta (a:=11662172160) (b:=11662201988) (c:=11662365198) (u:=1269) (v:=7061) (w:=8330) CensusBounds32768At388730880.bound11662172160_11662201988 b574_576 (by decide)
private theorem b571_576 : Nat.count Nat.Prime 11662365198≤Nat.count Nat.Prime 11661926400+19008 :=
  join_count_delta (a:=11661926400) (b:=11662172160) (c:=11662365198) (u:=10678) (v:=8330) (w:=19008) b571_573 b573_576 (by decide)
private theorem b566_576 : Nat.count Nat.Prime 11662365198≤Nat.count Nat.Prime 11661434880+40293 :=
  join_count_delta (a:=11661434880) (b:=11661926400) (c:=11662365198) (u:=21285) (v:=19008) (w:=40293) b566_571 b571_576 (by decide)
private theorem b556_576 : Nat.count Nat.Prime 11662365198≤Nat.count Nat.Prime 11660814882+67154 :=
  join_count_delta (a:=11660814882) (b:=11661434880) (c:=11662365198) (u:=26861) (v:=40293) (w:=67154) b556_566 b566_576 (by decide)
private theorem b576_578 : Nat.count Nat.Prime 11662446805≤Nat.count Nat.Prime 11662365198+3450 :=
  join_count_delta (a:=11662365198) (b:=11662417920) (c:=11662446805) (u:=2253) (v:=1197) (w:=3450) CensusBounds32768At388730880.bound11662365198_11662417920 CensusBounds32768At388730880.bound11662417920_11662446805 (by decide)
private theorem b579_581 : Nat.count Nat.Prime 11662746041≤Nat.count Nat.Prime 11662540800+8961 :=
  join_count_delta (a:=11662540800) (b:=11662663680) (c:=11662746041) (u:=5355) (v:=3606) (w:=8961) CensusBounds32768At388730880.bound11662540800_11662663680 CensusBounds32768At388730880.bound11662663680_11662746041 (by decide)
private theorem b578_581 : Nat.count Nat.Prime 11662746041≤Nat.count Nat.Prime 11662446805+13043 :=
  join_count_delta (a:=11662446805) (b:=11662540800) (c:=11662746041) (u:=4082) (v:=8961) (w:=13043) CensusBounds32768At388730880.bound11662446805_11662540800 b579_581 (by decide)
private theorem b576_581 : Nat.count Nat.Prime 11662746041≤Nat.count Nat.Prime 11662365198+16493 :=
  join_count_delta (a:=11662365198) (b:=11662446805) (c:=11662746041) (u:=3450) (v:=13043) (w:=16493) b576_578 b578_581 (by decide)
private theorem b581_583 : Nat.count Nat.Prime 11662909267≤Nat.count Nat.Prime 11662746041+7145 :=
  join_count_delta (a:=11662746041) (b:=11662786560) (c:=11662909267) (u:=1820) (v:=5325) (w:=7145) CensusBounds32768At388730880.bound11662746041_11662786560 CensusBounds32768At388730880.bound11662786560_11662909267 (by decide)
private theorem b584_586 : Nat.count Nat.Prime 11663032320≤Nat.count Nat.Prime 11662909440+5261 :=
  join_count_delta (a:=11662909440) (b:=11663018086) (c:=11663032320) (u:=4657) (v:=604) (w:=5261) CensusBounds32768At388763648.bound11662909440_11663018086 CensusBounds32768At388763648.bound11663018086_11663032320 (by decide)
private theorem b583_586 : Nat.count Nat.Prime 11663032320≤Nat.count Nat.Prime 11662909267+5266 :=
  join_count_delta (a:=11662909267) (b:=11662909440) (c:=11663032320) (u:=5) (v:=5261) (w:=5266) CensusBounds32768At388730880.bound11662909267_11662909440 b584_586 (by decide)
private theorem b581_586 : Nat.count Nat.Prime 11663032320≤Nat.count Nat.Prime 11662746041+12411 :=
  join_count_delta (a:=11662746041) (b:=11662909267) (c:=11663032320) (u:=7145) (v:=5266) (w:=12411) b581_583 b583_586 (by decide)
private theorem b576_586 : Nat.count Nat.Prime 11663032320≤Nat.count Nat.Prime 11662365198+28904 :=
  join_count_delta (a:=11662365198) (b:=11662746041) (c:=11663032320) (u:=16493) (v:=12411) (w:=28904) b576_581 b581_586 (by decide)
private theorem b586_588 : Nat.count Nat.Prime 11663155200≤Nat.count Nat.Prime 11663032320+5317 :=
  join_count_delta (a:=11663032320) (b:=11663072497) (c:=11663155200) (u:=1734) (v:=3583) (w:=5317) CensusBounds32768At388763648.bound11663032320_11663072497 CensusBounds32768At388763648.bound11663072497_11663155200 (by decide)
private theorem b589_591 : Nat.count Nat.Prime 11663523840≤Nat.count Nat.Prime 11663278080+10573 :=
  join_count_delta (a:=11663278080) (b:=11663400960) (c:=11663523840) (u:=5280) (v:=5293) (w:=10573) CensusBounds32768At388763648.bound11663278080_11663400960 CensusBounds32768At388763648.bound11663400960_11663523840 (by decide)
private theorem b588_591 : Nat.count Nat.Prime 11663523840≤Nat.count Nat.Prime 11663155200+15846 :=
  join_count_delta (a:=11663155200) (b:=11663278080) (c:=11663523840) (u:=5273) (v:=10573) (w:=15846) CensusBounds32768At388763648.bound11663155200_11663278080 b589_591 (by decide)
private theorem b586_591 : Nat.count Nat.Prime 11663523840≤Nat.count Nat.Prime 11663032320+21163 :=
  join_count_delta (a:=11663032320) (b:=11663155200) (c:=11663523840) (u:=5317) (v:=15846) (w:=21163) b586_588 b588_591 (by decide)
private theorem b591_593 : Nat.count Nat.Prime 11663646720≤Nat.count Nat.Prime 11663523840+5220 :=
  join_count_delta (a:=11663523840) (b:=11663589423) (c:=11663646720) (u:=2836) (v:=2384) (w:=5220) CensusBounds32768At388763648.bound11663523840_11663589423 CensusBounds32768At388763648.bound11663589423_11663646720 (by decide)
private theorem b594_596 : Nat.count Nat.Prime 11663888718≤Nat.count Nat.Prime 11663752673+5825 :=
  join_count_delta (a:=11663752673) (b:=11663769600) (c:=11663888718) (u:=755) (v:=5070) (w:=5825) CensusBounds32768At388763648.bound11663752673_11663769600 CensusBounds32768At388763648.bound11663769600_11663888718 (by decide)
private theorem b593_596 : Nat.count Nat.Prime 11663888718≤Nat.count Nat.Prime 11663646720+10409 :=
  join_count_delta (a:=11663646720) (b:=11663752673) (c:=11663888718) (u:=4584) (v:=5825) (w:=10409) CensusBounds32768At388763648.bound11663646720_11663752673 b594_596 (by decide)
private theorem b591_596 : Nat.count Nat.Prime 11663888718≤Nat.count Nat.Prime 11663523840+15629 :=
  join_count_delta (a:=11663523840) (b:=11663646720) (c:=11663888718) (u:=5220) (v:=10409) (w:=15629) b591_593 b593_596 (by decide)
private theorem b586_596 : Nat.count Nat.Prime 11663888718≤Nat.count Nat.Prime 11663032320+36792 :=
  join_count_delta (a:=11663032320) (b:=11663523840) (c:=11663888718) (u:=21163) (v:=15629) (w:=36792) b586_591 b591_596 (by decide)
private theorem b576_596 : Nat.count Nat.Prime 11663888718≤Nat.count Nat.Prime 11662365198+65696 :=
  join_count_delta (a:=11662365198) (b:=11663032320) (c:=11663888718) (u:=28904) (v:=36792) (w:=65696) b576_586 b586_596 (by decide)
private theorem b556_596 : Nat.count Nat.Prime 11663888718≤Nat.count Nat.Prime 11660814882+132850 :=
  join_count_delta (a:=11660814882) (b:=11662365198) (c:=11663888718) (u:=67154) (v:=65696) (w:=132850) b556_576 b576_596 (by decide)
private theorem b596_598 : Nat.count Nat.Prime 11663970346≤Nat.count Nat.Prime 11663888718+3522 :=
  join_count_delta (a:=11663888718) (b:=11663892480) (c:=11663970346) (u:=163) (v:=3359) (w:=3522) CensusBounds32768At388763648.bound11663888718_11663892480 CensusBounds32768At388796416.bound11663892480_11663970346 (by decide)
private theorem b599_601 : Nat.count Nat.Prime 11664138240≤Nat.count Nat.Prime 11664015360+5348 :=
  join_count_delta (a:=11664015360) (b:=11664079186) (c:=11664138240) (u:=2811) (v:=2537) (w:=5348) CensusBounds32768At388796416.bound11664015360_11664079186 CensusBounds32768At388796416.bound11664079186_11664138240 (by decide)
private theorem b598_601 : Nat.count Nat.Prime 11664138240≤Nat.count Nat.Prime 11663970346+7293 :=
  join_count_delta (a:=11663970346) (b:=11664015360) (c:=11664138240) (u:=1945) (v:=5348) (w:=7293) CensusBounds32768At388796416.bound11663970346_11664015360 b599_601 (by decide)
private theorem b596_601 : Nat.count Nat.Prime 11664138240≤Nat.count Nat.Prime 11663888718+10815 :=
  join_count_delta (a:=11663888718) (b:=11663970346) (c:=11664138240) (u:=3522) (v:=7293) (w:=10815) b596_598 b598_601 (by decide)
private theorem b601_603 : Nat.count Nat.Prime 11664261120≤Nat.count Nat.Prime 11664138240+5275 :=
  join_count_delta (a:=11664138240) (b:=11664242449) (c:=11664261120) (u:=4513) (v:=762) (w:=5275) CensusBounds32768At388796416.bound11664138240_11664242449 CensusBounds32768At388796416.bound11664242449_11664261120 (by decide)
private theorem b604_606 : Nat.count Nat.Prime 11664506880≤Nat.count Nat.Prime 11664384000+5288 :=
  join_count_delta (a:=11664384000) (b:=11664405717) (c:=11664506880) (u:=942) (v:=4346) (w:=5288) CensusBounds32768At388796416.bound11664384000_11664405717 CensusBounds32768At388796416.bound11664405717_11664506880 (by decide)
private theorem b603_606 : Nat.count Nat.Prime 11664506880≤Nat.count Nat.Prime 11664261120+10626 :=
  join_count_delta (a:=11664261120) (b:=11664384000) (c:=11664506880) (u:=5338) (v:=5288) (w:=10626) CensusBounds32768At388796416.bound11664261120_11664384000 b604_606 (by decide)
private theorem b601_606 : Nat.count Nat.Prime 11664506880≤Nat.count Nat.Prime 11664138240+15901 :=
  join_count_delta (a:=11664138240) (b:=11664261120) (c:=11664506880) (u:=5275) (v:=10626) (w:=15901) b601_603 b603_606 (by decide)
private theorem b596_606 : Nat.count Nat.Prime 11664506880≤Nat.count Nat.Prime 11663888718+26716 :=
  join_count_delta (a:=11663888718) (b:=11664138240) (c:=11664506880) (u:=10815) (v:=15901) (w:=26716) b596_601 b601_606 (by decide)
private theorem b606_608 : Nat.count Nat.Prime 11664705053≤Nat.count Nat.Prime 11664506880+8504 :=
  join_count_delta (a:=11664506880) (b:=11664629760) (c:=11664705053) (u:=5273) (v:=3231) (w:=8504) CensusBounds32768At388796416.bound11664506880_11664629760 CensusBounds32768At388796416.bound11664629760_11664705053 (by decide)
private theorem b609_611 : Nat.count Nat.Prime 11664875520≤Nat.count Nat.Prime 11664752640+5251 :=
  join_count_delta (a:=11664752640) (b:=11664786692) (c:=11664875520) (u:=1400) (v:=3851) (w:=5251) CensusBounds32768At388796416.bound11664752640_11664786692 CensusBounds32768At388796416.bound11664786692_11664875520 (by decide)
private theorem b608_611 : Nat.count Nat.Prime 11664875520≤Nat.count Nat.Prime 11664705053+7311 :=
  join_count_delta (a:=11664705053) (b:=11664752640) (c:=11664875520) (u:=2060) (v:=5251) (w:=7311) CensusBounds32768At388796416.bound11664705053_11664752640 b609_611 (by decide)
private theorem b606_611 : Nat.count Nat.Prime 11664875520≤Nat.count Nat.Prime 11664506880+15815 :=
  join_count_delta (a:=11664506880) (b:=11664705053) (c:=11664875520) (u:=8504) (v:=7311) (w:=15815) b606_608 b608_611 (by decide)
private theorem b611_613 : Nat.count Nat.Prime 11664977190≤Nat.count Nat.Prime 11664875520+4437 :=
  join_count_delta (a:=11664875520) (b:=11664895547) (c:=11664977190) (u:=880) (v:=3557) (w:=4437) CensusBounds32768At388829184.bound11664875520_11664895547 CensusBounds32768At388829184.bound11664895547_11664977190 (by decide)
private theorem b614_616 : Nat.count Nat.Prime 11665222124≤Nat.count Nat.Prime 11664998400+9606 :=
  join_count_delta (a:=11664998400) (b:=11665121280) (c:=11665222124) (u:=5296) (v:=4310) (w:=9606) CensusBounds32768At388829184.bound11664998400_11665121280 CensusBounds32768At388829184.bound11665121280_11665222124 (by decide)
private theorem b613_616 : Nat.count Nat.Prime 11665222124≤Nat.count Nat.Prime 11664977190+10511 :=
  join_count_delta (a:=11664977190) (b:=11664998400) (c:=11665222124) (u:=905) (v:=9606) (w:=10511) CensusBounds32768At388829184.bound11664977190_11664998400 b614_616 (by decide)
private theorem b611_616 : Nat.count Nat.Prime 11665222124≤Nat.count Nat.Prime 11664875520+14948 :=
  join_count_delta (a:=11664875520) (b:=11664977190) (c:=11665222124) (u:=4437) (v:=10511) (w:=14948) b611_613 b613_616 (by decide)
private theorem b606_616 : Nat.count Nat.Prime 11665222124≤Nat.count Nat.Prime 11664506880+30763 :=
  join_count_delta (a:=11664506880) (b:=11664875520) (c:=11665222124) (u:=15815) (v:=14948) (w:=30763) b606_611 b611_616 (by decide)
private theorem b596_616 : Nat.count Nat.Prime 11665222124≤Nat.count Nat.Prime 11663888718+57479 :=
  join_count_delta (a:=11663888718) (b:=11664506880) (c:=11665222124) (u:=26716) (v:=30763) (w:=57479) b596_606 b606_616 (by decide)
private theorem b616_618 : Nat.count Nat.Prime 11665367040≤Nat.count Nat.Prime 11665222124+6299 :=
  join_count_delta (a:=11665222124) (b:=11665244160) (c:=11665367040) (u:=994) (v:=5305) (w:=6299) CensusBounds32768At388829184.bound11665222124_11665244160 CensusBounds32768At388829184.bound11665244160_11665367040 (by decide)
private theorem b619_621 : Nat.count Nat.Prime 11665612800≤Nat.count Nat.Prime 11665489920+5239 :=
  join_count_delta (a:=11665489920) (b:=11665603153) (c:=11665612800) (u:=4828) (v:=411) (w:=5239) CensusBounds32768At388829184.bound11665489920_11665603153 CensusBounds32768At388829184.bound11665603153_11665612800 (by decide)
private theorem b618_621 : Nat.count Nat.Prime 11665612800≤Nat.count Nat.Prime 11665367040+10553 :=
  join_count_delta (a:=11665367040) (b:=11665489920) (c:=11665612800) (u:=5314) (v:=5239) (w:=10553) CensusBounds32768At388829184.bound11665367040_11665489920 b619_621 (by decide)
private theorem b616_621 : Nat.count Nat.Prime 11665612800≤Nat.count Nat.Prime 11665222124+16852 :=
  join_count_delta (a:=11665222124) (b:=11665367040) (c:=11665612800) (u:=6299) (v:=10553) (w:=16852) b616_618 b618_621 (by decide)
private theorem b621_623 : Nat.count Nat.Prime 11665848113≤Nat.count Nat.Prime 11665612800+10114 :=
  join_count_delta (a:=11665612800) (b:=11665735680) (c:=11665848113) (u:=5279) (v:=4835) (w:=10114) CensusBounds32768At388829184.bound11665612800_11665735680 CensusBounds32768At388829184.bound11665735680_11665848113 (by decide)
private theorem b624_626 : Nat.count Nat.Prime 11665981440≤Nat.count Nat.Prime 11665858560+5294 :=
  join_count_delta (a:=11665858560) (b:=11665875332) (c:=11665981440) (u:=701) (v:=4593) (w:=5294) CensusBounds32768At388861952.bound11665858560_11665875332 CensusBounds32768At388861952.bound11665875332_11665981440 (by decide)
private theorem b623_626 : Nat.count Nat.Prime 11665981440≤Nat.count Nat.Prime 11665848113+5733 :=
  join_count_delta (a:=11665848113) (b:=11665858560) (c:=11665981440) (u:=439) (v:=5294) (w:=5733) CensusBounds32768At388829184.bound11665848113_11665858560 b624_626 (by decide)
private theorem b621_626 : Nat.count Nat.Prime 11665981440≤Nat.count Nat.Prime 11665612800+15847 :=
  join_count_delta (a:=11665612800) (b:=11665848113) (c:=11665981440) (u:=10114) (v:=5733) (w:=15847) b621_623 b623_626 (by decide)
private theorem b616_626 : Nat.count Nat.Prime 11665981440≤Nat.count Nat.Prime 11665222124+32699 :=
  join_count_delta (a:=11665222124) (b:=11665612800) (c:=11665981440) (u:=16852) (v:=15847) (w:=32699) b616_621 b621_626 (by decide)
private theorem b626_628 : Nat.count Nat.Prime 11666227200≤Nat.count Nat.Prime 11665981440+10555 :=
  join_count_delta (a:=11665981440) (b:=11666104320) (c:=11666227200) (u:=5287) (v:=5268) (w:=10555) CensusBounds32768At388861952.bound11665981440_11666104320 CensusBounds32768At388861952.bound11666104320_11666227200 (by decide)
private theorem b629_631 : Nat.count Nat.Prime 11666419728≤Nat.count Nat.Prime 11666338065+3604 :=
  join_count_delta (a:=11666338065) (b:=11666350080) (c:=11666419728) (u:=529) (v:=3075) (w:=3604) CensusBounds32768At388861952.bound11666338065_11666350080 CensusBounds32768At388861952.bound11666350080_11666419728 (by decide)
private theorem b628_631 : Nat.count Nat.Prime 11666419728≤Nat.count Nat.Prime 11666227200+8403 :=
  join_count_delta (a:=11666227200) (b:=11666338065) (c:=11666419728) (u:=4799) (v:=3604) (w:=8403) CensusBounds32768At388861952.bound11666227200_11666338065 b629_631 (by decide)
private theorem b626_631 : Nat.count Nat.Prime 11666419728≤Nat.count Nat.Prime 11665981440+18958 :=
  join_count_delta (a:=11665981440) (b:=11666227200) (c:=11666419728) (u:=10555) (v:=8403) (w:=18958) b626_628 b628_631 (by decide)
private theorem b631_633 : Nat.count Nat.Prime 11666595840≤Nat.count Nat.Prime 11666419728+7695 :=
  join_count_delta (a:=11666419728) (b:=11666472960) (c:=11666595840) (u:=2302) (v:=5393) (w:=7695) CensusBounds32768At388861952.bound11666419728_11666472960 CensusBounds32768At388861952.bound11666472960_11666595840 (by decide)
private theorem b634_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11666718720+5273 :=
  join_count_delta (a:=11666718720) (b:=11666746390) (c:=11666841600) (u:=1195) (v:=4078) (w:=5273) CensusBounds32768At388861952.bound11666718720_11666746390 CensusBounds32768At388861952.bound11666746390_11666841600 (by decide)
private theorem b633_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11666595840+10587 :=
  join_count_delta (a:=11666595840) (b:=11666718720) (c:=11666841600) (u:=5314) (v:=5273) (w:=10587) CensusBounds32768At388861952.bound11666595840_11666718720 b634_636 (by decide)
private theorem b631_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11666419728+18282 :=
  join_count_delta (a:=11666419728) (b:=11666595840) (c:=11666841600) (u:=7695) (v:=10587) (w:=18282) b631_633 b633_636 (by decide)
private theorem b626_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11665981440+37240 :=
  join_count_delta (a:=11665981440) (b:=11666419728) (c:=11666841600) (u:=18958) (v:=18282) (w:=37240) b626_631 b631_636 (by decide)
private theorem b616_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11665222124+69939 :=
  join_count_delta (a:=11665222124) (b:=11665981440) (c:=11666841600) (u:=32699) (v:=37240) (w:=69939) b616_626 b626_636 (by decide)
private theorem b596_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11663888718+127418 :=
  join_count_delta (a:=11663888718) (b:=11665222124) (c:=11666841600) (u:=57479) (v:=69939) (w:=127418) b596_616 b616_636 (by decide)
private theorem b556_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11660814882+260268 :=
  join_count_delta (a:=11660814882) (b:=11663888718) (c:=11666841600) (u:=132850) (v:=127418) (w:=260268) b556_596 b596_636 (by decide)
private theorem b477_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11655168000+504242 :=
  join_count_delta (a:=11655168000) (b:=11660814882) (c:=11666841600) (u:=243974) (v:=260268) (w:=504242) b477_556 b556_636 (by decide)
private theorem b318_636 : Nat.count Nat.Prime 11666841600≤Nat.count Nat.Prime 11643002880+1028888 :=
  join_count_delta (a:=11643002880) (b:=11655168000) (c:=11666841600) (u:=524646) (v:=504242) (w:=1028888) b318_477 b477_636 (by decide)
private theorem c318 : Nat.count Nat.Prime 11643002880=526164110 :=
  midpoint_count (a:=11619655680) (b:=11643002880) (c:=11666841600) (lo:=525156730) (mid:=526164110) (hi:=527192998) (u:=1007380) (v:=1028888) b0_318 b318_636 c0 c636 (by decide) (by decide)
private theorem c159 : Nat.count Nat.Prime 11631083520=525649853 :=
  midpoint_count (a:=11619655680) (b:=11631083520) (c:=11643002880) (lo:=525156730) (mid:=525649853) (hi:=526164110) (u:=493123) (v:=514257) b0_159 b159_318 c0 c318 (by decide) (by decide)
private theorem c79 : Nat.count Nat.Prime 11625185280=525395580 :=
  midpoint_count (a:=11619655680) (b:=11625185280) (c:=11631083520) (lo:=525156730) (mid:=525395580) (hi:=525649853) (u:=238850) (v:=254273) b0_79 b79_159 c0 c159 (by decide) (by decide)
private theorem c39 : Nat.count Nat.Prime 11622481920=525278636 :=
  midpoint_count (a:=11619655680) (b:=11622481920) (c:=11625185280) (lo:=525156730) (mid:=525278636) (hi:=525395580) (u:=121906) (v:=116944) b0_39 b39_79 c0 c79 (by decide) (by decide)
private theorem c19 : Nat.count Nat.Prime 11620974931=525213559 :=
  midpoint_count (a:=11619655680) (b:=11620974931) (c:=11622481920) (lo:=525156730) (mid:=525213559) (hi:=525278636) (u:=56829) (v:=65077) b0_19 b19_39 c0 c39 (by decide) (by decide)
private theorem c9 : Nat.count Nat.Prime 11620147200=525177913 :=
  midpoint_count (a:=11619655680) (b:=11620147200) (c:=11620974931) (lo:=525156730) (mid:=525177913) (hi:=525213559) (u:=21183) (v:=35646) b0_9 b9_19 c0 c19 (by decide) (by decide)
private theorem c4 : Nat.count Nat.Prime 11619894655=525167013 :=
  midpoint_count (a:=11619655680) (b:=11619894655) (c:=11620147200) (lo:=525156730) (mid:=525167013) (hi:=525177913) (u:=10283) (v:=10900) b0_4 b4_9 c0 c9 (by decide) (by decide)
private theorem c2 : Nat.count Nat.Prime 11619778560=525162054 :=
  midpoint_count (a:=11619655680) (b:=11619778560) (c:=11619894655) (lo:=525156730) (mid:=525162054) (hi:=525167013) (u:=5324) (v:=4959) b0_2 b2_4 c0 c4 (by decide) (by decide)
private theorem c1 : Nat.count Nat.Prime 11619678623=525157731 :=
  midpoint_count (a:=11619655680) (b:=11619678623) (c:=11619778560) (lo:=525156730) (mid:=525157731) (hi:=525162054) (u:=1001) (v:=4323) CensusBounds32768At387321856.bound11619655680_11619678623 CensusBounds32768At387321856.bound11619678623_11619778560 c0 c2 (by decide) (by decide)
private theorem c3 : Nat.count Nat.Prime 11619813642=525163542 :=
  midpoint_count (a:=11619778560) (b:=11619813642) (c:=11619894655) (lo:=525162054) (mid:=525163542) (hi:=525167013) (u:=1488) (v:=3471) CensusBounds32768At387321856.bound11619778560_11619813642 CensusBounds32768At387321856.bound11619813642_11619894655 c2 c4 (by decide) (by decide)
private theorem c6 : Nat.count Nat.Prime 11620024320=525172609 :=
  midpoint_count (a:=11619894655) (b:=11620024320) (c:=11620147200) (lo:=525167013) (mid:=525172609) (hi:=525177913) (u:=5596) (v:=5304) b4_6 b6_9 c4 c9 (by decide) (by decide)
private theorem c7 : Nat.count Nat.Prime 11620056683=525173982 :=
  midpoint_count (a:=11620024320) (b:=11620056683) (c:=11620147200) (lo:=525172609) (mid:=525173982) (hi:=525177913) (u:=1373) (v:=3931) CensusBounds32768At387321856.bound11620024320_11620056683 b7_9 c6 c9 (by decide) (by decide)
private theorem c8 : Nat.count Nat.Prime 11620083688=525175172 :=
  midpoint_count (a:=11620056683) (b:=11620083688) (c:=11620147200) (lo:=525173982) (mid:=525175172) (hi:=525177913) (u:=1190) (v:=2741) CensusBounds32768At387321856.bound11620056683_11620083688 CensusBounds32768At387321856.bound11620083688_11620147200 c7 c9 (by decide) (by decide)
private theorem c14 : Nat.count Nat.Prime 11620569804=525196073 :=
  midpoint_count (a:=11620147200) (b:=11620569804) (c:=11620974931) (lo:=525177913) (mid:=525196073) (hi:=525213559) (u:=18160) (v:=17486) b9_14 b14_19 c9 c19 (by decide) (by decide)
private theorem c11 : Nat.count Nat.Prime 11620270080=525183163 :=
  midpoint_count (a:=11620147200) (b:=11620270080) (c:=11620569804) (lo:=525177913) (mid:=525183163) (hi:=525196073) (u:=5250) (v:=12910) b9_11 b11_14 c9 c14 (by decide) (by decide)
private theorem c10 : Nat.count Nat.Prime 11620218716=525180953 :=
  midpoint_count (a:=11620147200) (b:=11620218716) (c:=11620270080) (lo:=525177913) (mid:=525180953) (hi:=525183163) (u:=3040) (v:=2210) CensusBounds32768At387321856.bound11620147200_11620218716 CensusBounds32768At387321856.bound11620218716_11620270080 c9 c11 (by decide) (by decide)
private theorem c16 : Nat.count Nat.Prime 11620704843=525202019 :=
  midpoint_count (a:=11620569804) (b:=11620704843) (c:=11620974931) (lo:=525196073) (mid:=525202019) (hi:=525213559) (u:=5946) (v:=11540) b14_16 b16_19 c14 c19 (by decide) (by decide)
private theorem c29 : Nat.count Nat.Prime 11621744640=525246790 :=
  midpoint_count (a:=11620974931) (b:=11621744640) (c:=11622481920) (lo:=525213559) (mid:=525246790) (hi:=525278636) (u:=33231) (v:=31846) b19_29 b29_39 c19 c39 (by decide) (by decide)
private theorem c24 : Nat.count Nat.Prime 11621253120=525225609 :=
  midpoint_count (a:=11620974931) (b:=11621253120) (c:=11621744640) (lo:=525213559) (mid:=525225609) (hi:=525246790) (u:=12050) (v:=21181) b19_24 b24_29 c19 c29 (by decide) (by decide)
private theorem c21 : Nat.count Nat.Prime 11621055959=525217119 :=
  midpoint_count (a:=11620974931) (b:=11621055959) (c:=11621253120) (lo:=525213559) (mid:=525217119) (hi:=525225609) (u:=3560) (v:=8490) b19_21 b21_24 c19 c24 (by decide) (by decide)
private theorem c22 : Nat.count Nat.Prime 11621130240=525220322 :=
  midpoint_count (a:=11621055959) (b:=11621130240) (c:=11621253120) (lo:=525217119) (mid:=525220322) (hi:=525225609) (u:=3203) (v:=5287) CensusBounds32768At387354624.bound11621055959_11621130240 b22_24 c21 c24 (by decide) (by decide)
private theorem c23 : Nat.count Nat.Prime 11621136989=525220605 :=
  midpoint_count (a:=11621130240) (b:=11621136989) (c:=11621253120) (lo:=525220322) (mid:=525220605) (hi:=525225609) (u:=283) (v:=5004) CensusBounds32768At387354624.bound11621130240_11621136989 CensusBounds32768At387354624.bound11621136989_11621253120 c22 c24 (by decide) (by decide)
private theorem c26 : Nat.count Nat.Prime 11621434109=525233414 :=
  midpoint_count (a:=11621253120) (b:=11621434109) (c:=11621744640) (lo:=525225609) (mid:=525233414) (hi:=525246790) (u:=7805) (v:=13376) b24_26 b26_29 c24 c29 (by decide) (by decide)
private theorem c34 : Nat.count Nat.Prime 11622190481=525266036 :=
  midpoint_count (a:=11621744640) (b:=11622190481) (c:=11622481920) (lo:=525246790) (mid:=525266036) (hi:=525278636) (u:=19246) (v:=12600) b29_34 b34_39 c29 c39 (by decide) (by decide)
private theorem c31 : Nat.count Nat.Prime 11621947351=525255556 :=
  midpoint_count (a:=11621744640) (b:=11621947351) (c:=11622190481) (lo:=525246790) (mid:=525255556) (hi:=525266036) (u:=8766) (v:=10480) b29_31 b31_34 c29 c34 (by decide) (by decide)
private theorem c36 : Nat.count Nat.Prime 11622271527=525269532 :=
  midpoint_count (a:=11622190481) (b:=11622271527) (c:=11622481920) (lo:=525266036) (mid:=525269532) (hi:=525278636) (u:=3496) (v:=9104) b34_36 b36_39 c34 c39 (by decide) (by decide)
private theorem c37 : Nat.count Nat.Prime 11622325558=525271829 :=
  midpoint_count (a:=11622271527) (b:=11622325558) (c:=11622481920) (lo:=525269532) (mid:=525271829) (hi:=525278636) (u:=2297) (v:=6807) CensusBounds32768At387387392.bound11622271527_11622325558 b37_39 c36 c39 (by decide) (by decide)
private theorem c59 : Nat.count Nat.Prime 11623622456=525327921 :=
  midpoint_count (a:=11622481920) (b:=11623622456) (c:=11625185280) (lo:=525278636) (mid:=525327921) (hi:=525395580) (u:=49285) (v:=67659) b39_59 b59_79 c39 c79 (by decide) (by decide)
private theorem c49 : Nat.count Nat.Prime 11623082047=525304534 :=
  midpoint_count (a:=11622481920) (b:=11623082047) (c:=11623622456) (lo:=525278636) (mid:=525304534) (hi:=525327921) (u:=25898) (v:=23387) b39_49 b49_59 c39 c59 (by decide) (by decide)
private theorem c44 : Nat.count Nat.Prime 11622730808=525289466 :=
  midpoint_count (a:=11622481920) (b:=11622730808) (c:=11623082047) (lo:=525278636) (mid:=525289466) (hi:=525304534) (u:=10830) (v:=15068) b39_44 b44_49 c39 c49 (by decide) (by decide)
private theorem c41 : Nat.count Nat.Prime 11622595721=525283602 :=
  midpoint_count (a:=11622481920) (b:=11622595721) (c:=11622730808) (lo:=525278636) (mid:=525283602) (hi:=525289466) (u:=4966) (v:=5864) b39_41 b41_44 c39 c44 (by decide) (by decide)
private theorem c40 : Nat.count Nat.Prime 11622514671=525280094 :=
  midpoint_count (a:=11622481920) (b:=11622514671) (c:=11622595721) (lo:=525278636) (mid:=525280094) (hi:=525283602) (u:=1458) (v:=3508) CensusBounds32768At387387392.bound11622481920_11622514671 CensusBounds32768At387387392.bound11622514671_11622595721 c39 c41 (by decide) (by decide)
private theorem c46 : Nat.count Nat.Prime 11622850560=525294632 :=
  midpoint_count (a:=11622730808) (b:=11622850560) (c:=11623082047) (lo:=525289466) (mid:=525294632) (hi:=525304534) (u:=5166) (v:=9902) b44_46 b46_49 c44 c49 (by decide) (by decide)
private theorem c45 : Nat.count Nat.Prime 11622757825=525290639 :=
  midpoint_count (a:=11622730808) (b:=11622757825) (c:=11622850560) (lo:=525289466) (mid:=525290639) (hi:=525294632) (u:=1173) (v:=3993) CensusBounds32768At387420160.bound11622730808_11622757825 CensusBounds32768At387420160.bound11622757825_11622850560 c44 c46 (by decide) (by decide)
private theorem c47 : Nat.count Nat.Prime 11622919934=525297585 :=
  midpoint_count (a:=11622850560) (b:=11622919934) (c:=11623082047) (lo:=525294632) (mid:=525297585) (hi:=525304534) (u:=2953) (v:=6949) CensusBounds32768At387420160.bound11622850560_11622919934 b47_49 c46 c49 (by decide) (by decide)
private theorem c54 : Nat.count Nat.Prime 11623342080=525315753 :=
  midpoint_count (a:=11623082047) (b:=11623342080) (c:=11623622456) (lo:=525304534) (mid:=525315753) (hi:=525327921) (u:=11219) (v:=12168) b49_54 b54_59 c49 c59 (by decide) (by decide)
private theorem c51 : Nat.count Nat.Prime 11623163105=525308018 :=
  midpoint_count (a:=11623082047) (b:=11623163105) (c:=11623342080) (lo:=525304534) (mid:=525308018) (hi:=525315753) (u:=3484) (v:=7735) b49_51 b51_54 c49 c54 (by decide) (by decide)
private theorem c52 : Nat.count Nat.Prime 11623219200=525310463 :=
  midpoint_count (a:=11623163105) (b:=11623219200) (c:=11623342080) (lo:=525308018) (mid:=525310463) (hi:=525315753) (u:=2445) (v:=5290) CensusBounds32768At387420160.bound11623163105_11623219200 b52_54 c51 c54 (by decide) (by decide)
private theorem c53 : Nat.count Nat.Prime 11623298204=525313903 :=
  midpoint_count (a:=11623219200) (b:=11623298204) (c:=11623342080) (lo:=525310463) (mid:=525313903) (hi:=525315753) (u:=3440) (v:=1850) CensusBounds32768At387420160.bound11623219200_11623298204 CensusBounds32768At387420160.bound11623298204_11623342080 c52 c54 (by decide) (by decide)
private theorem c56 : Nat.count Nat.Prime 11623464960=525321108 :=
  midpoint_count (a:=11623342080) (b:=11623464960) (c:=11623622456) (lo:=525315753) (mid:=525321108) (hi:=525327921) (u:=5355) (v:=6813) b54_56 b56_59 c54 c59 (by decide) (by decide)
private theorem c55 : Nat.count Nat.Prime 11623406286=525318610 :=
  midpoint_count (a:=11623342080) (b:=11623406286) (c:=11623464960) (lo:=525315753) (mid:=525318610) (hi:=525321108) (u:=2857) (v:=2498) CensusBounds32768At387420160.bound11623342080_11623406286 CensusBounds32768At387420160.bound11623406286_11623464960 c54 c56 (by decide) (by decide)
private theorem c57 : Nat.count Nat.Prime 11623541391=525324367 :=
  midpoint_count (a:=11623464960) (b:=11623541391) (c:=11623622456) (lo:=525321108) (mid:=525324367) (hi:=525327921) (u:=3259) (v:=3554) CensusBounds32768At387420160.bound11623464960_11623541391 b57_59 c56 c59 (by decide) (by decide)
private theorem c69 : Nat.count Nat.Prime 11624298038=525357235 :=
  midpoint_count (a:=11623622456) (b:=11624298038) (c:=11625185280) (lo:=525327921) (mid:=525357235) (hi:=525395580) (u:=29314) (v:=38345) b59_69 b69_79 c59 c79 (by decide) (by decide)
private theorem c64 : Nat.count Nat.Prime 11623892679=525339626 :=
  midpoint_count (a:=11623622456) (b:=11623892679) (c:=11624298038) (lo:=525327921) (mid:=525339626) (hi:=525357235) (u:=11705) (v:=17609) b59_64 b64_69 c59 c69 (by decide) (by decide)
private theorem c61 : Nat.count Nat.Prime 11623710720=525331720 :=
  midpoint_count (a:=11623622456) (b:=11623710720) (c:=11623892679) (lo:=525327921) (mid:=525331720) (hi:=525339626) (u:=3799) (v:=7906) b59_61 b61_64 c59 c64 (by decide) (by decide)
private theorem c60 : Nat.count Nat.Prime 11623703522=525331406 :=
  midpoint_count (a:=11623622456) (b:=11623703522) (c:=11623710720) (lo:=525327921) (mid:=525331406) (hi:=525331720) (u:=3485) (v:=314) CensusBounds32768At387452928.bound11623622456_11623703522 CensusBounds32768At387452928.bound11623703522_11623710720 c59 c61 (by decide) (by decide)
private theorem c62 : Nat.count Nat.Prime 11623730544=525332601 :=
  midpoint_count (a:=11623710720) (b:=11623730544) (c:=11623892679) (lo:=525331720) (mid:=525332601) (hi:=525339626) (u:=881) (v:=7025) CensusBounds32768At387452928.bound11623710720_11623730544 b62_64 c61 c64 (by decide) (by decide)
private theorem c66 : Nat.count Nat.Prime 11623973749=525343132 :=
  midpoint_count (a:=11623892679) (b:=11623973749) (c:=11624298038) (lo:=525339626) (mid:=525343132) (hi:=525357235) (u:=3506) (v:=14103) b64_66 b66_69 c64 c69 (by decide) (by decide)
private theorem c74 : Nat.count Nat.Prime 11624676399=525373551 :=
  midpoint_count (a:=11624298038) (b:=11624676399) (c:=11625185280) (lo:=525357235) (mid:=525373551) (hi:=525395580) (u:=16316) (v:=22029) b69_74 b74_79 c69 c79 (by decide) (by decide)
private theorem c71 : Nat.count Nat.Prime 11624433164=525363108 :=
  midpoint_count (a:=11624298038) (b:=11624433164) (c:=11624676399) (lo:=525357235) (mid:=525363108) (hi:=525373551) (u:=5873) (v:=10443) b69_71 b71_74 c69 c74 (by decide) (by decide)
private theorem c119 : Nat.count Nat.Prime 11628163879=525523730 :=
  midpoint_count (a:=11625185280) (b:=11628163879) (c:=11631083520) (lo:=525395580) (mid:=525523730) (hi:=525649853) (u:=128150) (v:=126123) b79_119 b119_159 c79 c159 (by decide) (by decide)
private theorem c99 : Nat.count Nat.Prime 11626865967=525467783 :=
  midpoint_count (a:=11625185280) (b:=11626865967) (c:=11628163879) (lo:=525395580) (mid:=525467783) (hi:=525523730) (u:=72203) (v:=55947) b79_99 b99_119 c79 c119 (by decide) (by decide)
private theorem c89 : Nat.count Nat.Prime 11626291200=525443126 :=
  midpoint_count (a:=11625185280) (b:=11626291200) (c:=11626865967) (lo:=525395580) (mid:=525443126) (hi:=525467783) (u:=47546) (v:=24657) b79_89 b89_99 c79 c99 (by decide) (by decide)
private theorem c84 : Nat.count Nat.Prime 11625799680=525421982 :=
  midpoint_count (a:=11625185280) (b:=11625799680) (c:=11626291200) (lo:=525395580) (mid:=525421982) (hi:=525443126) (u:=26402) (v:=21144) b79_84 b84_89 c79 c89 (by decide) (by decide)
private theorem c86 : Nat.count Nat.Prime 11625973821=525429482 :=
  midpoint_count (a:=11625799680) (b:=11625973821) (c:=11626291200) (lo:=525421982) (mid:=525429482) (hi:=525443126) (u:=7500) (v:=13644) b84_86 b86_89 c84 c89 (by decide) (by decide)
private theorem c94 : Nat.count Nat.Prime 11626536960=525453627 :=
  midpoint_count (a:=11626291200) (b:=11626536960) (c:=11626865967) (lo:=525443126) (mid:=525453627) (hi:=525467783) (u:=10501) (v:=14156) b89_94 b94_99 c89 c99 (by decide) (by decide)
private theorem c91 : Nat.count Nat.Prime 11626379325=525446890 :=
  midpoint_count (a:=11626291200) (b:=11626379325) (c:=11626536960) (lo:=525443126) (mid:=525446890) (hi:=525453627) (u:=3764) (v:=6737) b89_91 b91_94 c89 c94 (by decide) (by decide)
private theorem c90 : Nat.count Nat.Prime 11626325256=525444543 :=
  midpoint_count (a:=11626291200) (b:=11626325256) (c:=11626379325) (lo:=525443126) (mid:=525444543) (hi:=525446890) (u:=1417) (v:=2347) CensusBounds32768At387518464.bound11626291200_11626325256 CensusBounds32768At387518464.bound11626325256_11626379325 c89 c91 (by decide) (by decide)
private theorem c92 : Nat.count Nat.Prime 11626414080=525448368 :=
  midpoint_count (a:=11626379325) (b:=11626414080) (c:=11626536960) (lo:=525446890) (mid:=525448368) (hi:=525453627) (u:=1478) (v:=5259) CensusBounds32768At387518464.bound11626379325_11626414080 b92_94 c91 c94 (by decide) (by decide)
private theorem c93 : Nat.count Nat.Prime 11626460429=525450350 :=
  midpoint_count (a:=11626414080) (b:=11626460429) (c:=11626536960) (lo:=525448368) (mid:=525450350) (hi:=525453627) (u:=1982) (v:=3277) CensusBounds32768At387518464.bound11626414080_11626460429 CensusBounds32768At387518464.bound11626460429_11626536960 c92 c94 (by decide) (by decide)
private theorem c96 : Nat.count Nat.Prime 11626703749=525460822 :=
  midpoint_count (a:=11626536960) (b:=11626703749) (c:=11626865967) (lo:=525453627) (mid:=525460822) (hi:=525467783) (u:=7195) (v:=6961) b94_96 b96_99 c94 c99 (by decide) (by decide)
private theorem c97 : Nat.count Nat.Prime 11626730785=525461987 :=
  midpoint_count (a:=11626703749) (b:=11626730785) (c:=11626865967) (lo:=525460822) (mid:=525461987) (hi:=525467783) (u:=1165) (v:=5796) CensusBounds32768At387551232.bound11626703749_11626730785 b97_99 c96 c99 (by decide) (by decide)
private theorem c109 : Nat.count Nat.Prime 11627514887=525495689 :=
  midpoint_count (a:=11626865967) (b:=11627514887) (c:=11628163879) (lo:=525467783) (mid:=525495689) (hi:=525523730) (u:=27906) (v:=28041) b99_109 b109_119 c99 c119 (by decide) (by decide)
private theorem c104 : Nat.count Nat.Prime 11627109303=525478326 :=
  midpoint_count (a:=11626865967) (b:=11627109303) (c:=11627514887) (lo:=525467783) (mid:=525478326) (hi:=525495689) (u:=10543) (v:=17363) b99_104 b104_109 c99 c109 (by decide) (by decide)
private theorem c101 : Nat.count Nat.Prime 11626947078=525471323 :=
  midpoint_count (a:=11626865967) (b:=11626947078) (c:=11627109303) (lo:=525467783) (mid:=525471323) (hi:=525478326) (u:=3540) (v:=7003) b99_101 b101_104 c99 c104 (by decide) (by decide)
private theorem c102 : Nat.count Nat.Prime 11627028480=525474879 :=
  midpoint_count (a:=11626947078) (b:=11627028480) (c:=11627109303) (lo:=525471323) (mid:=525474879) (hi:=525478326) (u:=3556) (v:=3447) CensusBounds32768At387551232.bound11626947078_11627028480 b102_104 c101 c104 (by decide) (by decide)
private theorem c103 : Nat.count Nat.Prime 11627055228=525476011 :=
  midpoint_count (a:=11627028480) (b:=11627055228) (c:=11627109303) (lo:=525474879) (mid:=525476011) (hi:=525478326) (u:=1132) (v:=2315) CensusBounds32768At387551232.bound11627028480_11627055228 CensusBounds32768At387551232.bound11627055228_11627109303 c102 c104 (by decide) (by decide)
private theorem c106 : Nat.count Nat.Prime 11627217456=525482998 :=
  midpoint_count (a:=11627109303) (b:=11627217456) (c:=11627514887) (lo:=525478326) (mid:=525482998) (hi:=525495689) (u:=4672) (v:=12691) b104_106 b106_109 c104 c109 (by decide) (by decide)
private theorem c114 : Nat.count Nat.Prime 11627785291=525507380 :=
  midpoint_count (a:=11627514887) (b:=11627785291) (c:=11628163879) (lo:=525495689) (mid:=525507380) (hi:=525523730) (u:=11691) (v:=16350) b109_114 b114_119 c109 c119 (by decide) (by decide)
private theorem c111 : Nat.count Nat.Prime 11627642880=525501186 :=
  midpoint_count (a:=11627514887) (b:=11627642880) (c:=11627785291) (lo:=525495689) (mid:=525501186) (hi:=525507380) (u:=5497) (v:=6194) b109_111 b111_114 c109 c114 (by decide) (by decide)
private theorem c112 : Nat.count Nat.Prime 11627758250=525506206 :=
  midpoint_count (a:=11627642880) (b:=11627758250) (c:=11627785291) (lo:=525501186) (mid:=525506206) (hi:=525507380) (u:=5020) (v:=1174) CensusBounds32768At387584000.bound11627642880_11627758250 b112_114 c111 c114 (by decide) (by decide)
private theorem c116 : Nat.count Nat.Prime 11628011520=525517242 :=
  midpoint_count (a:=11627785291) (b:=11628011520) (c:=11628163879) (lo:=525507380) (mid:=525517242) (hi:=525523730) (u:=9862) (v:=6488) b114_116 b116_119 c114 c119 (by decide) (by decide)
private theorem c117 : Nat.count Nat.Prime 11628082751=525520284 :=
  midpoint_count (a:=11628011520) (b:=11628082751) (c:=11628163879) (lo:=525517242) (mid:=525520284) (hi:=525523730) (u:=3042) (v:=3446) CensusBounds32768At387584000.bound11628011520_11628082751 b117_119 c116 c119 (by decide) (by decide)
private theorem c139 : Nat.count Nat.Prime 11629731840=525591449 :=
  midpoint_count (a:=11628163879) (b:=11629731840) (c:=11631083520) (lo:=525523730) (mid:=525591449) (hi:=525649853) (u:=67719) (v:=58404) b119_139 b139_159 c119 c159 (by decide) (by decide)
private theorem c129 : Nat.count Nat.Prime 11628894081=525555492 :=
  midpoint_count (a:=11628163879) (b:=11628894081) (c:=11629731840) (lo:=525523730) (mid:=525555492) (hi:=525591449) (u:=31762) (v:=35957) b119_129 b129_139 c119 c139 (by decide) (by decide)
private theorem c124 : Nat.count Nat.Prime 11628625920=525543704 :=
  midpoint_count (a:=11628163879) (b:=11628625920) (c:=11628894081) (lo:=525523730) (mid:=525543704) (hi:=525555492) (u:=19974) (v:=11788) b119_124 b124_129 c119 c129 (by decide) (by decide)
private theorem c121 : Nat.count Nat.Prime 11628272051=525528436 :=
  midpoint_count (a:=11628163879) (b:=11628272051) (c:=11628625920) (lo:=525523730) (mid:=525528436) (hi:=525543704) (u:=4706) (v:=15268) b119_121 b121_124 c119 c124 (by decide) (by decide)
private theorem c126 : Nat.count Nat.Prime 11628748800=525549112 :=
  midpoint_count (a:=11628625920) (b:=11628748800) (c:=11628894081) (lo:=525543704) (mid:=525549112) (hi:=525555492) (u:=5408) (v:=6380) b124_126 b126_129 c124 c129 (by decide) (by decide)
private theorem c125 : Nat.count Nat.Prime 11628731806=525548361 :=
  midpoint_count (a:=11628625920) (b:=11628731806) (c:=11628748800) (lo:=525543704) (mid:=525548361) (hi:=525549112) (u:=4657) (v:=751) CensusBounds32768At387616768.bound11628625920_11628731806 CensusBounds32768At387616768.bound11628731806_11628748800 c124 c126 (by decide) (by decide)
private theorem c127 : Nat.count Nat.Prime 11628812943=525551862 :=
  midpoint_count (a:=11628748800) (b:=11628812943) (c:=11628894081) (lo:=525549112) (mid:=525551862) (hi:=525555492) (u:=2750) (v:=3630) CensusBounds32768At387616768.bound11628748800_11628812943 b127_129 c126 c129 (by decide) (by decide)
private theorem c134 : Nat.count Nat.Prime 11629240320=525570211 :=
  midpoint_count (a:=11628894081) (b:=11629240320) (c:=11629731840) (lo:=525555492) (mid:=525570211) (hi:=525591449) (u:=14719) (v:=21238) b129_134 b134_139 c129 c139 (by decide) (by decide)
private theorem c131 : Nat.count Nat.Prime 11629002267=525560058 :=
  midpoint_count (a:=11628894081) (b:=11629002267) (c:=11629240320) (lo:=525555492) (mid:=525560058) (hi:=525570211) (u:=4566) (v:=10153) b129_131 b131_134 c129 c134 (by decide) (by decide)
private theorem c132 : Nat.count Nat.Prime 11629083408=525563534 :=
  midpoint_count (a:=11629002267) (b:=11629083408) (c:=11629240320) (lo:=525560058) (mid:=525563534) (hi:=525570211) (u:=3476) (v:=6677) CensusBounds32768At387616768.bound11629002267_11629083408 b132_134 c131 c134 (by decide) (by decide)
private theorem c136 : Nat.count Nat.Prime 11629380934=525576299 :=
  midpoint_count (a:=11629240320) (b:=11629380934) (c:=11629731840) (lo:=525570211) (mid:=525576299) (hi:=525591449) (u:=6088) (v:=15150) b134_136 b136_139 c134 c139 (by decide) (by decide)
private theorem c149 : Nat.count Nat.Prime 11630346240=525618133 :=
  midpoint_count (a:=11629731840) (b:=11630346240) (c:=11631083520) (lo:=525591449) (mid:=525618133) (hi:=525649853) (u:=26684) (v:=31720) b139_149 b149_159 c139 c159 (by decide) (by decide)
private theorem c144 : Nat.count Nat.Prime 11629977600=525602156 :=
  midpoint_count (a:=11629731840) (b:=11629977600) (c:=11630346240) (lo:=525591449) (mid:=525602156) (hi:=525618133) (u:=10707) (v:=15977) b139_144 b144_149 c139 c149 (by decide) (by decide)
private theorem c141 : Nat.count Nat.Prime 11629854720=525596844 :=
  midpoint_count (a:=11629731840) (b:=11629854720) (c:=11629977600) (lo:=525591449) (mid:=525596844) (hi:=525602156) (u:=5395) (v:=5312) b139_141 b141_144 c139 c144 (by decide) (by decide)
private theorem c140 : Nat.count Nat.Prime 11629786675=525593908 :=
  midpoint_count (a:=11629731840) (b:=11629786675) (c:=11629854720) (lo:=525591449) (mid:=525593908) (hi:=525596844) (u:=2459) (v:=2936) CensusBounds32768At387649536.bound11629731840_11629786675 CensusBounds32768At387649536.bound11629786675_11629854720 c139 c141 (by decide) (by decide)
private theorem c142 : Nat.count Nat.Prime 11629894878=525598566 :=
  midpoint_count (a:=11629854720) (b:=11629894878) (c:=11629977600) (lo:=525596844) (mid:=525598566) (hi:=525602156) (u:=1722) (v:=3590) CensusBounds32768At387649536.bound11629854720_11629894878 b142_144 c141 c144 (by decide) (by decide)
private theorem c143 : Nat.count Nat.Prime 11629948980=525600884 :=
  midpoint_count (a:=11629894878) (b:=11629948980) (c:=11629977600) (lo:=525598566) (mid:=525600884) (hi:=525602156) (u:=2318) (v:=1272) CensusBounds32768At387649536.bound11629894878_11629948980 CensusBounds32768At387649536.bound11629948980_11629977600 c142 c144 (by decide) (by decide)
private theorem c146 : Nat.count Nat.Prime 11630100480=525607496 :=
  midpoint_count (a:=11629977600) (b:=11630100480) (c:=11630346240) (lo:=525602156) (mid:=525607496) (hi:=525618133) (u:=5340) (v:=10637) b144_146 b146_149 c144 c149 (by decide) (by decide)
private theorem c145 : Nat.count Nat.Prime 11630057185=525605609 :=
  midpoint_count (a:=11629977600) (b:=11630057185) (c:=11630100480) (lo:=525602156) (mid:=525605609) (hi:=525607496) (u:=3453) (v:=1887) CensusBounds32768At387649536.bound11629977600_11630057185 CensusBounds32768At387649536.bound11630057185_11630100480 c144 c146 (by decide) (by decide)
private theorem c147 : Nat.count Nat.Prime 11630223360=525612779 :=
  midpoint_count (a:=11630100480) (b:=11630223360) (c:=11630346240) (lo:=525607496) (mid:=525612779) (hi:=525618133) (u:=5283) (v:=5354) CensusBounds32768At387649536.bound11630100480_11630223360 b147_149 c146 c149 (by decide) (by decide)
private theorem c148 : Nat.count Nat.Prime 11630300655=525616189 :=
  midpoint_count (a:=11630223360) (b:=11630300655) (c:=11630346240) (lo:=525612779) (mid:=525616189) (hi:=525618133) (u:=3410) (v:=1944) CensusBounds32768At387649536.bound11630223360_11630300655 CensusBounds32768At387649536.bound11630300655_11630346240 c147 c149 (by decide) (by decide)
private theorem c154 : Nat.count Nat.Prime 11630714880=525634070 :=
  midpoint_count (a:=11630346240) (b:=11630714880) (c:=11631083520) (lo:=525618133) (mid:=525634070) (hi:=525649853) (u:=15937) (v:=15783) b149_154 b154_159 c149 c159 (by decide) (by decide)
private theorem c151 : Nat.count Nat.Prime 11630592000=525628738 :=
  midpoint_count (a:=11630346240) (b:=11630592000) (c:=11630714880) (lo:=525618133) (mid:=525628738) (hi:=525634070) (u:=10605) (v:=5332) b149_151 b151_154 c149 c154 (by decide) (by decide)
private theorem c152 : Nat.count Nat.Prime 11630598244=525629010 :=
  midpoint_count (a:=11630592000) (b:=11630598244) (c:=11630714880) (lo:=525628738) (mid:=525629010) (hi:=525634070) (u:=272) (v:=5060) CensusBounds32768At387682304.bound11630592000_11630598244 b152_154 c151 c154 (by decide) (by decide)
private theorem c153 : Nat.count Nat.Prime 11630625298=525630204 :=
  midpoint_count (a:=11630598244) (b:=11630625298) (c:=11630714880) (lo:=525629010) (mid:=525630204) (hi:=525634070) (u:=1194) (v:=3866) CensusBounds32768At387682304.bound11630598244_11630625298 CensusBounds32768At387682304.bound11630625298_11630714880 c152 c154 (by decide) (by decide)
private theorem c156 : Nat.count Nat.Prime 11630837760=525639383 :=
  midpoint_count (a:=11630714880) (b:=11630837760) (c:=11631083520) (lo:=525634070) (mid:=525639383) (hi:=525649853) (u:=5313) (v:=10470) b154_156 b156_159 c154 c159 (by decide) (by decide)
private theorem c155 : Nat.count Nat.Prime 11630787626=525637198 :=
  midpoint_count (a:=11630714880) (b:=11630787626) (c:=11630837760) (lo:=525634070) (mid:=525637198) (hi:=525639383) (u:=3128) (v:=2185) CensusBounds32768At387682304.bound11630714880_11630787626 CensusBounds32768At387682304.bound11630787626_11630837760 c154 c156 (by decide) (by decide)
private theorem c157 : Nat.count Nat.Prime 11630841736=525639550 :=
  midpoint_count (a:=11630837760) (b:=11630841736) (c:=11631083520) (lo:=525639383) (mid:=525639550) (hi:=525649853) (u:=167) (v:=10303) CensusBounds32768At387682304.bound11630837760_11630841736 b157_159 c156 c159 (by decide) (by decide)
private theorem c238 : Nat.count Nat.Prime 11637094870=525909301 :=
  midpoint_count (a:=11631083520) (b:=11637094870) (c:=11643002880) (lo:=525649853) (mid:=525909301) (hi:=526164110) (u:=259448) (v:=254809) b159_238 b238_318 c159 c318 (by decide) (by decide)
private theorem c198 : Nat.count Nat.Prime 11633872719=525770285 :=
  midpoint_count (a:=11631083520) (b:=11633872719) (c:=11637094870) (lo:=525649853) (mid:=525770285) (hi:=525909301) (u:=120432) (v:=139016) b159_198 b198_238 c159 c238 (by decide) (by decide)
private theorem c178 : Nat.count Nat.Prime 11632546470=525713145 :=
  midpoint_count (a:=11631083520) (b:=11632546470) (c:=11633872719) (lo:=525649853) (mid:=525713145) (hi:=525770285) (u:=63292) (v:=57140) b159_178 b178_198 c159 c198 (by decide) (by decide)
private theorem c168 : Nat.count Nat.Prime 11631943680=525687120 :=
  midpoint_count (a:=11631083520) (b:=11631943680) (c:=11632546470) (lo:=525649853) (mid:=525687120) (hi:=525713145) (u:=37267) (v:=26025) b159_168 b168_178 c159 c178 (by decide) (by decide)
private theorem c163 : Nat.count Nat.Prime 11631452160=525665836 :=
  midpoint_count (a:=11631083520) (b:=11631452160) (c:=11631943680) (lo:=525649853) (mid:=525665836) (hi:=525687120) (u:=15983) (v:=21284) b159_163 b163_168 c159 c168 (by decide) (by decide)
private theorem c161 : Nat.count Nat.Prime 11631274637=525658081 :=
  midpoint_count (a:=11631083520) (b:=11631274637) (c:=11631452160) (lo:=525649853) (mid:=525658081) (hi:=525665836) (u:=8228) (v:=7755) b159_161 b161_163 c159 c163 (by decide) (by decide)
private theorem c165 : Nat.count Nat.Prime 11631697920=525676440 :=
  midpoint_count (a:=11631452160) (b:=11631697920) (c:=11631943680) (lo:=525665836) (mid:=525676440) (hi:=525687120) (u:=10604) (v:=10680) b163_165 b165_168 c163 c168 (by decide) (by decide)
private theorem c166 : Nat.count Nat.Prime 11631820800=525681774 :=
  midpoint_count (a:=11631697920) (b:=11631820800) (c:=11631943680) (lo:=525676440) (mid:=525681774) (hi:=525687120) (u:=5334) (v:=5346) CensusBounds32768At387715072.bound11631697920_11631820800 b166_168 c165 c168 (by decide) (by decide)
private theorem c167 : Nat.count Nat.Prime 11631842868=525682724 :=
  midpoint_count (a:=11631820800) (b:=11631842868) (c:=11631943680) (lo:=525681774) (mid:=525682724) (hi:=525687120) (u:=950) (v:=4396) CensusBounds32768At387715072.bound11631820800_11631842868 CensusBounds32768At387715072.bound11631842868_11631943680 c166 c168 (by decide) (by decide)
private theorem c173 : Nat.count Nat.Prime 11632248782=525700305 :=
  midpoint_count (a:=11631943680) (b:=11632248782) (c:=11632546470) (lo:=525687120) (mid:=525700305) (hi:=525713145) (u:=13185) (v:=12840) b168_173 b173_178 c168 c178 (by decide) (by decide)
private theorem c170 : Nat.count Nat.Prime 11632066560=525692483 :=
  midpoint_count (a:=11631943680) (b:=11632066560) (c:=11632248782) (lo:=525687120) (mid:=525692483) (hi:=525700305) (u:=5363) (v:=7822) b168_170 b170_173 c168 c173 (by decide) (by decide)
private theorem c169 : Nat.count Nat.Prime 11632005230=525689836 :=
  midpoint_count (a:=11631943680) (b:=11632005230) (c:=11632066560) (lo:=525687120) (mid:=525689836) (hi:=525692483) (u:=2716) (v:=2647) CensusBounds32768At387715072.bound11631943680_11632005230 CensusBounds32768At387715072.bound11632005230_11632066560 c168 c170 (by decide) (by decide)
private theorem c171 : Nat.count Nat.Prime 11632189440=525697698 :=
  midpoint_count (a:=11632066560) (b:=11632189440) (c:=11632248782) (lo:=525692483) (mid:=525697698) (hi:=525700305) (u:=5215) (v:=2607) CensusBounds32768At387715072.bound11632066560_11632189440 b171_173 c170 c173 (by decide) (by decide)
private theorem c172 : Nat.count Nat.Prime 11632221720=525699170 :=
  midpoint_count (a:=11632189440) (b:=11632221720) (c:=11632248782) (lo:=525697698) (mid:=525699170) (hi:=525700305) (u:=1472) (v:=1135) CensusBounds32768At387715072.bound11632189440_11632221720 CensusBounds32768At387715072.bound11632221720_11632248782 c171 c173 (by decide) (by decide)
private theorem c175 : Nat.count Nat.Prime 11632384093=525706164 :=
  midpoint_count (a:=11632248782) (b:=11632384093) (c:=11632546470) (lo:=525700305) (mid:=525706164) (hi:=525713145) (u:=5859) (v:=6981) b173_175 b175_178 c173 c178 (by decide) (by decide)
private theorem c176 : Nat.count Nat.Prime 11632411155=525707341 :=
  midpoint_count (a:=11632384093) (b:=11632411155) (c:=11632546470) (lo:=525706164) (mid:=525707341) (hi:=525713145) (u:=1177) (v:=5804) CensusBounds32768At387715072.bound11632384093_11632411155 b176_178 c175 c178 (by decide) (by decide)
private theorem c188 : Nat.count Nat.Prime 11633277223=525744582 :=
  midpoint_count (a:=11632546470) (b:=11633277223) (c:=11633872719) (lo:=525713145) (mid:=525744582) (hi:=525770285) (u:=31437) (v:=25703) b178_188 b188_198 c178 c198 (by decide) (by decide)
private theorem c183 : Nat.count Nat.Prime 11632926720=525729437 :=
  midpoint_count (a:=11632546470) (b:=11632926720) (c:=11633277223) (lo:=525713145) (mid:=525729437) (hi:=525744582) (u:=16292) (v:=15145) b178_183 b183_188 c178 c188 (by decide) (by decide)
private theorem c180 : Nat.count Nat.Prime 11632680960=525718925 :=
  midpoint_count (a:=11632546470) (b:=11632680960) (c:=11632926720) (lo:=525713145) (mid:=525718925) (hi:=525729437) (u:=5780) (v:=10512) b178_180 b180_183 c178 c183 (by decide) (by decide)
private theorem c181 : Nat.count Nat.Prime 11632803840=525724153 :=
  midpoint_count (a:=11632680960) (b:=11632803840) (c:=11632926720) (lo:=525718925) (mid:=525724153) (hi:=525729437) (u:=5228) (v:=5284) CensusBounds32768At387747840.bound11632680960_11632803840 b181_183 c180 c183 (by decide) (by decide)
private theorem c182 : Nat.count Nat.Prime 11632871237=525727078 :=
  midpoint_count (a:=11632803840) (b:=11632871237) (c:=11632926720) (lo:=525724153) (mid:=525727078) (hi:=525729437) (u:=2925) (v:=2359) CensusBounds32768At387747840.bound11632803840_11632871237 CensusBounds32768At387747840.bound11632871237_11632926720 c181 c183 (by decide) (by decide)
private theorem c185 : Nat.count Nat.Prime 11633060694=525735243 :=
  midpoint_count (a:=11632926720) (b:=11633060694) (c:=11633277223) (lo:=525729437) (mid:=525735243) (hi:=525744582) (u:=5806) (v:=9339) b183_185 b185_188 c183 c188 (by decide) (by decide)
private theorem c186 : Nat.count Nat.Prime 11633172480=525740096 :=
  midpoint_count (a:=11633060694) (b:=11633172480) (c:=11633277223) (lo:=525735243) (mid:=525740096) (hi:=525744582) (u:=4853) (v:=4486) CensusBounds32768At387747840.bound11633060694_11633172480 b186_188 c185 c188 (by decide) (by decide)
private theorem c187 : Nat.count Nat.Prime 11633196023=525741146 :=
  midpoint_count (a:=11633172480) (b:=11633196023) (c:=11633277223) (lo:=525740096) (mid:=525741146) (hi:=525744582) (u:=1050) (v:=3436) CensusBounds32768At387747840.bound11633172480_11633196023 CensusBounds32768At387747840.bound11633196023_11633277223 c186 c188 (by decide) (by decide)
private theorem c193 : Nat.count Nat.Prime 11633629099=525759767 :=
  midpoint_count (a:=11633277223) (b:=11633629099) (c:=11633872719) (lo:=525744582) (mid:=525759767) (hi:=525770285) (u:=15185) (v:=10518) b188_193 b193_198 c188 c198 (by decide) (by decide)
private theorem c190 : Nat.count Nat.Prime 11633304289=525745749 :=
  midpoint_count (a:=11633277223) (b:=11633304289) (c:=11633629099) (lo:=525744582) (mid:=525745749) (hi:=525759767) (u:=1167) (v:=14018) b188_190 b190_193 c188 c193 (by decide) (by decide)
private theorem c195 : Nat.count Nat.Prime 11633764442=525765603 :=
  midpoint_count (a:=11633629099) (b:=11633764442) (c:=11633872719) (lo:=525759767) (mid:=525765603) (hi:=525770285) (u:=5836) (v:=4682) b193_195 b195_198 c193 c198 (by decide) (by decide)
private theorem c196 : Nat.count Nat.Prime 11633786880=525766553 :=
  midpoint_count (a:=11633764442) (b:=11633786880) (c:=11633872719) (lo:=525765603) (mid:=525766553) (hi:=525770285) (u:=950) (v:=3732) CensusBounds32768At387780608.bound11633764442_11633786880 b196_198 c195 c198 (by decide) (by decide)
private theorem c197 : Nat.count Nat.Prime 11633845650=525769099 :=
  midpoint_count (a:=11633786880) (b:=11633845650) (c:=11633872719) (lo:=525766553) (mid:=525769099) (hi:=525770285) (u:=2546) (v:=1186) CensusBounds32768At387780608.bound11633786880_11633845650 CensusBounds32768At387780608.bound11633845650_11633872719 c196 c198 (by decide) (by decide)
private theorem c218 : Nat.count Nat.Prime 11635507200=525840777 :=
  midpoint_count (a:=11633872719) (b:=11635507200) (c:=11637094870) (lo:=525770285) (mid:=525840777) (hi:=525909301) (u:=70492) (v:=68524) b198_218 b218_238 c198 c238 (by decide) (by decide)
private theorem c208 : Nat.count Nat.Prime 11634766078=525808834 :=
  midpoint_count (a:=11633872719) (b:=11634766078) (c:=11635507200) (lo:=525770285) (mid:=525808834) (hi:=525840777) (u:=38549) (v:=31943) b198_208 b208_218 c198 c218 (by decide) (by decide)
private theorem c203 : Nat.count Nat.Prime 11634278400=525787734 :=
  midpoint_count (a:=11633872719) (b:=11634278400) (c:=11634766078) (lo:=525770285) (mid:=525787734) (hi:=525808834) (u:=17449) (v:=21100) b198_203 b203_208 c198 c208 (by decide) (by decide)
private theorem c200 : Nat.count Nat.Prime 11633953928=525773779 :=
  midpoint_count (a:=11633872719) (b:=11633953928) (c:=11634278400) (lo:=525770285) (mid:=525773779) (hi:=525787734) (u:=3494) (v:=13955) b198_200 b200_203 c198 c203 (by decide) (by decide)
private theorem c205 : Nat.count Nat.Prime 11634495348=525797182 :=
  midpoint_count (a:=11634278400) (b:=11634495348) (c:=11634766078) (lo:=525787734) (mid:=525797182) (hi:=525808834) (u:=9448) (v:=11652) b203_205 b205_208 c203 c208 (by decide) (by decide)
private theorem c213 : Nat.count Nat.Prime 11635138560=525824932 :=
  midpoint_count (a:=11634766078) (b:=11635138560) (c:=11635507200) (lo:=525808834) (mid:=525824932) (hi:=525840777) (u:=16098) (v:=15845) b208_213 b213_218 c208 c218 (by decide) (by decide)
private theorem c210 : Nat.count Nat.Prime 11634892800=525814282 :=
  midpoint_count (a:=11634766078) (b:=11634892800) (c:=11635138560) (lo:=525808834) (mid:=525814282) (hi:=525824932) (u:=5448) (v:=10650) b208_210 b210_213 c208 c213 (by decide) (by decide)
private theorem c211 : Nat.count Nat.Prime 11634982670=525818181 :=
  midpoint_count (a:=11634892800) (b:=11634982670) (c:=11635138560) (lo:=525814282) (mid:=525818181) (hi:=525824932) (u:=3899) (v:=6751) CensusBounds32768At387813376.bound11634892800_11634982670 b211_213 c210 c213 (by decide) (by decide)
private theorem c215 : Nat.count Nat.Prime 11635261440=525830286 :=
  midpoint_count (a:=11635138560) (b:=11635261440) (c:=11635507200) (lo:=525824932) (mid:=525830286) (hi:=525840777) (u:=5354) (v:=10491) b213_215 b215_218 c213 c218 (by decide) (by decide)
private theorem c214 : Nat.count Nat.Prime 11635226346=525828745 :=
  midpoint_count (a:=11635138560) (b:=11635226346) (c:=11635261440) (lo:=525824932) (mid:=525828745) (hi:=525830286) (u:=3813) (v:=1541) CensusBounds32768At387813376.bound11635138560_11635226346 CensusBounds32768At387813376.bound11635226346_11635261440 c213 c215 (by decide) (by decide)
private theorem c216 : Nat.count Nat.Prime 11635384320=525835509 :=
  midpoint_count (a:=11635261440) (b:=11635384320) (c:=11635507200) (lo:=525830286) (mid:=525835509) (hi:=525840777) (u:=5223) (v:=5268) CensusBounds32768At387813376.bound11635261440_11635384320 b216_218 c215 c218 (by decide) (by decide)
private theorem c217 : Nat.count Nat.Prime 11635388803=525835719 :=
  midpoint_count (a:=11635384320) (b:=11635388803) (c:=11635507200) (lo:=525835509) (mid:=525835719) (hi:=525840777) (u:=210) (v:=5058) CensusBounds32768At387846144.bound11635384320_11635388803 CensusBounds32768At387846144.bound11635388803_11635507200 c216 c218 (by decide) (by decide)
private theorem c228 : Nat.count Nat.Prime 11636282394=525874374 :=
  midpoint_count (a:=11635507200) (b:=11636282394) (c:=11637094870) (lo:=525840777) (mid:=525874374) (hi:=525909301) (u:=33597) (v:=34927) b218_228 b228_238 c218 c238 (by decide) (by decide)
private theorem c223 : Nat.count Nat.Prime 11635875840=525856829 :=
  midpoint_count (a:=11635507200) (b:=11635875840) (c:=11636282394) (lo:=525840777) (mid:=525856829) (hi:=525874374) (u:=16052) (v:=17545) b218_223 b223_228 c218 c228 (by decide) (by decide)
private theorem c220 : Nat.count Nat.Prime 11635630080=525846107 :=
  midpoint_count (a:=11635507200) (b:=11635630080) (c:=11635875840) (lo:=525840777) (mid:=525846107) (hi:=525856829) (u:=5330) (v:=10722) b218_220 b220_223 c218 c223 (by decide) (by decide)
private theorem c219 : Nat.count Nat.Prime 11635578341=525843862 :=
  midpoint_count (a:=11635507200) (b:=11635578341) (c:=11635630080) (lo:=525840777) (mid:=525843862) (hi:=525846107) (u:=3085) (v:=2245) CensusBounds32768At387846144.bound11635507200_11635578341 CensusBounds32768At387846144.bound11635578341_11635630080 c218 c220 (by decide) (by decide)
private theorem c221 : Nat.count Nat.Prime 11635713729=525849718 :=
  midpoint_count (a:=11635630080) (b:=11635713729) (c:=11635875840) (lo:=525846107) (mid:=525849718) (hi:=525856829) (u:=3611) (v:=7111) CensusBounds32768At387846144.bound11635630080_11635713729 b221_223 c220 c223 (by decide) (by decide)
private theorem c225 : Nat.count Nat.Prime 11636119913=525867335 :=
  midpoint_count (a:=11635875840) (b:=11636119913) (c:=11636282394) (lo:=525856829) (mid:=525867335) (hi:=525874374) (u:=10506) (v:=7039) b223_225 b225_228 c223 c228 (by decide) (by decide)
private theorem c233 : Nat.count Nat.Prime 11636553207=525885988 :=
  midpoint_count (a:=11636282394) (b:=11636553207) (c:=11637094870) (lo:=525874374) (mid:=525885988) (hi:=525909301) (u:=11614) (v:=23313) b228_233 b233_238 c228 c238 (by decide) (by decide)
private theorem c230 : Nat.count Nat.Prime 11636390718=525879024 :=
  midpoint_count (a:=11636282394) (b:=11636390718) (c:=11636553207) (lo:=525874374) (mid:=525879024) (hi:=525885988) (u:=4650) (v:=6964) b228_230 b230_233 c228 c233 (by decide) (by decide)
private theorem c231 : Nat.count Nat.Prime 11636490240=525883287 :=
  midpoint_count (a:=11636390718) (b:=11636490240) (c:=11636553207) (lo:=525879024) (mid:=525883287) (hi:=525885988) (u:=4263) (v:=2701) CensusBounds32768At387878912.bound11636390718_11636490240 b231_233 c230 c233 (by decide) (by decide)
private theorem c232 : Nat.count Nat.Prime 11636526125=525884833 :=
  midpoint_count (a:=11636490240) (b:=11636526125) (c:=11636553207) (lo:=525883287) (mid:=525884833) (hi:=525885988) (u:=1546) (v:=1155) CensusBounds32768At387878912.bound11636490240_11636526125 CensusBounds32768At387878912.bound11636526125_11636553207 c231 c233 (by decide) (by decide)
private theorem c278 : Nat.count Nat.Prime 11640183310=526042236 :=
  midpoint_count (a:=11637094870) (b:=11640183310) (c:=11643002880) (lo:=525909301) (mid:=526042236) (hi:=526164110) (u:=132935) (v:=121874) b238_278 b278_318 c238 c318 (by decide) (by decide)
private theorem c258 : Nat.count Nat.Prime 11638456320=525967764 :=
  midpoint_count (a:=11637094870) (b:=11638456320) (c:=11640183310) (lo:=525909301) (mid:=525967764) (hi:=526042236) (u:=58463) (v:=74472) b238_258 b258_278 c238 c278 (by decide) (by decide)
private theorem c248 : Nat.count Nat.Prime 11637744931=525937159 :=
  midpoint_count (a:=11637094870) (b:=11637744931) (c:=11638456320) (lo:=525909301) (mid:=525937159) (hi:=525967764) (u:=27858) (v:=30605) b238_248 b248_258 c238 c258 (by decide) (by decide)
private theorem c243 : Nat.count Nat.Prime 11637473280=525925502 :=
  midpoint_count (a:=11637094870) (b:=11637473280) (c:=11637744931) (lo:=525909301) (mid:=525925502) (hi:=525937159) (u:=16201) (v:=11657) b238_243 b243_248 c238 c248 (by decide) (by decide)
private theorem c240 : Nat.count Nat.Prime 11637227520=525914974 :=
  midpoint_count (a:=11637094870) (b:=11637227520) (c:=11637473280) (lo:=525909301) (mid:=525914974) (hi:=525925502) (u:=5673) (v:=10528) b238_240 b240_243 c238 c243 (by decide) (by decide)
private theorem c241 : Nat.count Nat.Prime 11637350400=525920196 :=
  midpoint_count (a:=11637227520) (b:=11637350400) (c:=11637473280) (lo:=525914974) (mid:=525920196) (hi:=525925502) (u:=5222) (v:=5306) CensusBounds32768At387878912.bound11637227520_11637350400 b241_243 c240 c243 (by decide) (by decide)
private theorem c242 : Nat.count Nat.Prime 11637419891=525923219 :=
  midpoint_count (a:=11637350400) (b:=11637419891) (c:=11637473280) (lo:=525920196) (mid:=525923219) (hi:=525925502) (u:=3023) (v:=2283) CensusBounds32768At387911680.bound11637350400_11637419891 CensusBounds32768At387911680.bound11637419891_11637473280 c241 c243 (by decide) (by decide)
private theorem c245 : Nat.count Nat.Prime 11637663670=525933729 :=
  midpoint_count (a:=11637473280) (b:=11637663670) (c:=11637744931) (lo:=525925502) (mid:=525933729) (hi:=525937159) (u:=8227) (v:=3430) b243_245 b245_248 c243 c248 (by decide) (by decide)
private theorem c246 : Nat.count Nat.Prime 11637690757=525934882 :=
  midpoint_count (a:=11637663670) (b:=11637690757) (c:=11637744931) (lo:=525933729) (mid:=525934882) (hi:=525937159) (u:=1153) (v:=2277) CensusBounds32768At387911680.bound11637663670_11637690757 b246_248 c245 c248 (by decide) (by decide)
private theorem c253 : Nat.count Nat.Prime 11638069990=525951243 :=
  midpoint_count (a:=11637744931) (b:=11638069990) (c:=11638456320) (lo:=525937159) (mid:=525951243) (hi:=525967764) (u:=14084) (v:=16521) b248_253 b253_258 c248 c258 (by decide) (by decide)
private theorem c250 : Nat.count Nat.Prime 11637841920=525941341 :=
  midpoint_count (a:=11637744931) (b:=11637841920) (c:=11638069990) (lo:=525937159) (mid:=525941341) (hi:=525951243) (u:=4182) (v:=9902) b248_250 b250_253 c248 c253 (by decide) (by decide)
private theorem c249 : Nat.count Nat.Prime 11637826194=525940619 :=
  midpoint_count (a:=11637744931) (b:=11637826194) (c:=11637841920) (lo:=525937159) (mid:=525940619) (hi:=525941341) (u:=3460) (v:=722) CensusBounds32768At387911680.bound11637744931_11637826194 CensusBounds32768At387911680.bound11637826194_11637841920 c248 c250 (by decide) (by decide)
private theorem c251 : Nat.count Nat.Prime 11637934546=525945390 :=
  midpoint_count (a:=11637841920) (b:=11637934546) (c:=11638069990) (lo:=525941341) (mid:=525945390) (hi:=525951243) (u:=4049) (v:=5853) CensusBounds32768At387911680.bound11637841920_11637934546 b251_253 c250 c253 (by decide) (by decide)
private theorem c255 : Nat.count Nat.Prime 11638210560=525957282 :=
  midpoint_count (a:=11638069990) (b:=11638210560) (c:=11638456320) (lo:=525951243) (mid:=525957282) (hi:=525967764) (u:=6039) (v:=10482) b253_255 b255_258 c253 c258 (by decide) (by decide)
private theorem c256 : Nat.count Nat.Prime 11638333440=525962521 :=
  midpoint_count (a:=11638210560) (b:=11638333440) (c:=11638456320) (lo:=525957282) (mid:=525962521) (hi:=525967764) (u:=5239) (v:=5243) CensusBounds32768At387911680.bound11638210560_11638333440 b256_258 c255 c258 (by decide) (by decide)
private theorem c257 : Nat.count Nat.Prime 11638422156=525966306 :=
  midpoint_count (a:=11638333440) (b:=11638422156) (c:=11638456320) (lo:=525962521) (mid:=525966306) (hi:=525967764) (u:=3785) (v:=1458) CensusBounds32768At387944448.bound11638333440_11638422156 CensusBounds32768At387944448.bound11638422156_11638456320 c256 c258 (by decide) (by decide)
private theorem c268 : Nat.count Nat.Prime 11639316480=526004797 :=
  midpoint_count (a:=11638456320) (b:=11639316480) (c:=11640183310) (lo:=525967764) (mid:=526004797) (hi:=526042236) (u:=37033) (v:=37439) b258_268 b268_278 c258 c278 (by decide) (by decide)
private theorem c263 : Nat.count Nat.Prime 11638882714=525986178 :=
  midpoint_count (a:=11638456320) (b:=11638882714) (c:=11639316480) (lo:=525967764) (mid:=525986178) (hi:=526004797) (u:=18414) (v:=18619) b258_263 b263_268 c258 c268 (by decide) (by decide)
private theorem c260 : Nat.count Nat.Prime 11638579200=525973019 :=
  midpoint_count (a:=11638456320) (b:=11638579200) (c:=11638882714) (lo:=525967764) (mid:=525973019) (hi:=525986178) (u:=5255) (v:=13159) b258_260 b260_263 c258 c263 (by decide) (by decide)
private theorem c259 : Nat.count Nat.Prime 11638557611=525972066 :=
  midpoint_count (a:=11638456320) (b:=11638557611) (c:=11638579200) (lo:=525967764) (mid:=525972066) (hi:=525973019) (u:=4302) (v:=953) CensusBounds32768At387944448.bound11638456320_11638557611 CensusBounds32768At387944448.bound11638557611_11638579200 c258 c260 (by decide) (by decide)
private theorem c265 : Nat.count Nat.Prime 11638991086=525990888 :=
  midpoint_count (a:=11638882714) (b:=11638991086) (c:=11639316480) (lo:=525986178) (mid:=525990888) (hi:=526004797) (u:=4710) (v:=13909) b263_265 b265_268 c263 c268 (by decide) (by decide)
private theorem c273 : Nat.count Nat.Prime 11639808000=526025918 :=
  midpoint_count (a:=11639316480) (b:=11639808000) (c:=11640183310) (lo:=526004797) (mid:=526025918) (hi:=526042236) (u:=21121) (v:=16318) b268_273 b273_278 c268 c278 (by decide) (by decide)
private theorem c270 : Nat.count Nat.Prime 11639562240=526015338 :=
  midpoint_count (a:=11639316480) (b:=11639562240) (c:=11639808000) (lo:=526004797) (mid:=526015338) (hi:=526025918) (u:=10541) (v:=10580) b268_270 b270_273 c268 c273 (by decide) (by decide)
private theorem c271 : Nat.count Nat.Prime 11639685120=526020609 :=
  midpoint_count (a:=11639562240) (b:=11639685120) (c:=11639808000) (lo:=526015338) (mid:=526020609) (hi:=526025918) (u:=5271) (v:=5309) CensusBounds32768At387977216.bound11639562240_11639685120 b271_273 c270 c273 (by decide) (by decide)
private theorem c272 : Nat.count Nat.Prime 11639803940=526025744 :=
  midpoint_count (a:=11639685120) (b:=11639803940) (c:=11639808000) (lo:=526020609) (mid:=526025744) (hi:=526025918) (u:=5135) (v:=174) CensusBounds32768At387977216.bound11639685120_11639803940 CensusBounds32768At387977216.bound11639803940_11639808000 c271 c273 (by decide) (by decide)
private theorem c275 : Nat.count Nat.Prime 11639966524=526032827 :=
  midpoint_count (a:=11639808000) (b:=11639966524) (c:=11640183310) (lo:=526025918) (mid:=526032827) (hi:=526042236) (u:=6909) (v:=9409) b273_275 b275_278 c273 c278 (by decide) (by decide)
private theorem c298 : Nat.count Nat.Prime 11641528320=526100335 :=
  midpoint_count (a:=11640183310) (b:=11641528320) (c:=11643002880) (lo:=526042236) (mid:=526100335) (hi:=526164110) (u:=58099) (v:=63775) b278_298 b298_318 c278 c318 (by decide) (by decide)
private theorem c288 : Nat.count Nat.Prime 11640791040=526068257 :=
  midpoint_count (a:=11640183310) (b:=11640791040) (c:=11641528320) (lo:=526042236) (mid:=526068257) (hi:=526100335) (u:=26021) (v:=32078) b278_288 b288_298 c278 c298 (by decide) (by decide)
private theorem c283 : Nat.count Nat.Prime 11640545280=526057725 :=
  midpoint_count (a:=11640183310) (b:=11640545280) (c:=11640791040) (lo:=526042236) (mid:=526057725) (hi:=526068257) (u:=15489) (v:=10532) b278_283 b283_288 c278 c288 (by decide) (by decide)
private theorem c280 : Nat.count Nat.Prime 11640299520=526047215 :=
  midpoint_count (a:=11640183310) (b:=11640299520) (c:=11640545280) (lo:=526042236) (mid:=526047215) (hi:=526057725) (u:=4979) (v:=10510) b278_280 b280_283 c278 c283 (by decide) (by decide)
private theorem c279 : Nat.count Nat.Prime 11640210409=526043334 :=
  midpoint_count (a:=11640183310) (b:=11640210409) (c:=11640299520) (lo:=526042236) (mid:=526043334) (hi:=526047215) (u:=1098) (v:=3881) CensusBounds32768At387977216.bound11640183310_11640210409 CensusBounds32768At387977216.bound11640210409_11640299520 c278 c280 (by decide) (by decide)
private theorem c281 : Nat.count Nat.Prime 11640345905=526049242 :=
  midpoint_count (a:=11640299520) (b:=11640345905) (c:=11640545280) (lo:=526047215) (mid:=526049242) (hi:=526057725) (u:=2027) (v:=8483) CensusBounds32768At388009984.bound11640299520_11640345905 b281_283 c280 c283 (by decide) (by decide)
private theorem c285 : Nat.count Nat.Prime 11640671108=526063189 :=
  midpoint_count (a:=11640545280) (b:=11640671108) (c:=11640791040) (lo:=526057725) (mid:=526063189) (hi:=526068257) (u:=5464) (v:=5068) b283_285 b285_288 c283 c288 (by decide) (by decide)
private theorem c286 : Nat.count Nat.Prime 11640752412=526066602 :=
  midpoint_count (a:=11640671108) (b:=11640752412) (c:=11640791040) (lo:=526063189) (mid:=526066602) (hi:=526068257) (u:=3413) (v:=1655) CensusBounds32768At388009984.bound11640671108_11640752412 b286_288 c285 c288 (by decide) (by decide)
private theorem c287 : Nat.count Nat.Prime 11640779514=526067751 :=
  midpoint_count (a:=11640752412) (b:=11640779514) (c:=11640791040) (lo:=526066602) (mid:=526067751) (hi:=526068257) (u:=1149) (v:=506) CensusBounds32768At388009984.bound11640752412_11640779514 CensusBounds32768At388009984.bound11640779514_11640791040 c286 c288 (by decide) (by decide)
private theorem c293 : Nat.count Nat.Prime 11641159680=526084280 :=
  midpoint_count (a:=11640791040) (b:=11641159680) (c:=11641528320) (lo:=526068257) (mid:=526084280) (hi:=526100335) (u:=16023) (v:=16055) b288_293 b293_298 c288 c298 (by decide) (by decide)
private theorem c290 : Nat.count Nat.Prime 11640942125=526074767 :=
  midpoint_count (a:=11640791040) (b:=11640942125) (c:=11641159680) (lo:=526068257) (mid:=526074767) (hi:=526084280) (u:=6510) (v:=9513) b288_290 b290_293 c288 c293 (by decide) (by decide)
private theorem c291 : Nat.count Nat.Prime 11641023433=526078348 :=
  midpoint_count (a:=11640942125) (b:=11641023433) (c:=11641159680) (lo:=526074767) (mid:=526078348) (hi:=526084280) (u:=3581) (v:=5932) CensusBounds32768At388009984.bound11640942125_11641023433 b291_293 c290 c293 (by decide) (by decide)
private theorem c295 : Nat.count Nat.Prime 11641402883=526094871 :=
  midpoint_count (a:=11641159680) (b:=11641402883) (c:=11641528320) (lo:=526084280) (mid:=526094871) (hi:=526100335) (u:=10591) (v:=5464) b293_295 b295_298 c293 c298 (by decide) (by decide)
private theorem c296 : Nat.count Nat.Prime 11641405440=526094977 :=
  midpoint_count (a:=11641402883) (b:=11641405440) (c:=11641528320) (lo:=526094871) (mid:=526094977) (hi:=526100335) (u:=106) (v:=5358) CensusBounds32768At388042752.bound11641402883_11641405440 b296_298 c295 c298 (by decide) (by decide)
private theorem c297 : Nat.count Nat.Prime 11641484197=526098428 :=
  midpoint_count (a:=11641405440) (b:=11641484197) (c:=11641528320) (lo:=526094977) (mid:=526098428) (hi:=526100335) (u:=3451) (v:=1907) CensusBounds32768At388042752.bound11641405440_11641484197 CensusBounds32768At388042752.bound11641484197_11641528320 c296 c298 (by decide) (by decide)
private theorem c308 : Nat.count Nat.Prime 11642265600=526132213 :=
  midpoint_count (a:=11641528320) (b:=11642265600) (c:=11643002880) (lo:=526100335) (mid:=526132213) (hi:=526164110) (u:=31878) (v:=31897) b298_308 b308_318 c298 c318 (by decide) (by decide)
private theorem c303 : Nat.count Nat.Prime 11641972104=526119549 :=
  midpoint_count (a:=11641528320) (b:=11641972104) (c:=11642265600) (lo:=526100335) (mid:=526119549) (hi:=526132213) (u:=19214) (v:=12664) b298_303 b303_308 c298 c308 (by decide) (by decide)
private theorem c300 : Nat.count Nat.Prime 11641651200=526105706 :=
  midpoint_count (a:=11641528320) (b:=11641651200) (c:=11641972104) (lo:=526100335) (mid:=526105706) (hi:=526119549) (u:=5371) (v:=13843) b298_300 b300_303 c298 c303 (by decide) (by decide)
private theorem c299 : Nat.count Nat.Prime 11641592617=526103156 :=
  midpoint_count (a:=11641528320) (b:=11641592617) (c:=11641651200) (lo:=526100335) (mid:=526103156) (hi:=526105706) (u:=2821) (v:=2550) CensusBounds32768At388042752.bound11641528320_11641592617 CensusBounds32768At388042752.bound11641592617_11641651200 c298 c300 (by decide) (by decide)
private theorem c305 : Nat.count Nat.Prime 11642080533=526124229 :=
  midpoint_count (a:=11641972104) (b:=11642080533) (c:=11642265600) (lo:=526119549) (mid:=526124229) (hi:=526132213) (u:=4680) (v:=7984) b303_305 b305_308 c303 c308 (by decide) (by decide)
private theorem c306 : Nat.count Nat.Prime 11642142720=526126897 :=
  midpoint_count (a:=11642080533) (b:=11642142720) (c:=11642265600) (lo:=526124229) (mid:=526126897) (hi:=526132213) (u:=2668) (v:=5316) CensusBounds32768At388042752.bound11642080533_11642142720 b306_308 c305 c308 (by decide) (by decide)
private theorem c307 : Nat.count Nat.Prime 11642216073=526130097 :=
  midpoint_count (a:=11642142720) (b:=11642216073) (c:=11642265600) (lo:=526126897) (mid:=526130097) (hi:=526132213) (u:=3200) (v:=2116) CensusBounds32768At388042752.bound11642142720_11642216073 CensusBounds32768At388042752.bound11642216073_11642265600 c306 c308 (by decide) (by decide)
private theorem c313 : Nat.count Nat.Prime 11642634240=526148160 :=
  midpoint_count (a:=11642265600) (b:=11642634240) (c:=11643002880) (lo:=526132213) (mid:=526148160) (hi:=526164110) (u:=15947) (v:=15950) b308_313 b313_318 c308 c318 (by decide) (by decide)
private theorem c310 : Nat.count Nat.Prime 11642388480=526137481 :=
  midpoint_count (a:=11642265600) (b:=11642388480) (c:=11642634240) (lo:=526132213) (mid:=526137481) (hi:=526148160) (u:=5268) (v:=10679) b308_310 b310_313 c308 c313 (by decide) (by decide)
private theorem c309 : Nat.count Nat.Prime 11642378725=526137092 :=
  midpoint_count (a:=11642265600) (b:=11642378725) (c:=11642388480) (lo:=526132213) (mid:=526137092) (hi:=526137481) (u:=4879) (v:=389) CensusBounds32768At388075520.bound11642265600_11642378725 CensusBounds32768At388075520.bound11642378725_11642388480 c308 c310 (by decide) (by decide)
private theorem c311 : Nat.count Nat.Prime 11642511360=526142824 :=
  midpoint_count (a:=11642388480) (b:=11642511360) (c:=11642634240) (lo:=526137481) (mid:=526142824) (hi:=526148160) (u:=5343) (v:=5336) CensusBounds32768At388075520.bound11642388480_11642511360 b311_313 c310 c313 (by decide) (by decide)
private theorem c312 : Nat.count Nat.Prime 11642541381=526144103 :=
  midpoint_count (a:=11642511360) (b:=11642541381) (c:=11642634240) (lo:=526142824) (mid:=526144103) (hi:=526148160) (u:=1279) (v:=4057) CensusBounds32768At388075520.bound11642511360_11642541381 CensusBounds32768At388075520.bound11642541381_11642634240 c311 c313 (by decide) (by decide)
private theorem c315 : Nat.count Nat.Prime 11642757120=526153419 :=
  midpoint_count (a:=11642634240) (b:=11642757120) (c:=11643002880) (lo:=526148160) (mid:=526153419) (hi:=526164110) (u:=5259) (v:=10691) b313_315 b315_318 c313 c318 (by decide) (by decide)
private theorem c314 : Nat.count Nat.Prime 11642649821=526148816 :=
  midpoint_count (a:=11642634240) (b:=11642649821) (c:=11642757120) (lo:=526148160) (mid:=526148816) (hi:=526153419) (u:=656) (v:=4603) CensusBounds32768At388075520.bound11642634240_11642649821 CensusBounds32768At388075520.bound11642649821_11642757120 c313 c315 (by decide) (by decide)
private theorem c316 : Nat.count Nat.Prime 11642812485=526155823 :=
  midpoint_count (a:=11642757120) (b:=11642812485) (c:=11643002880) (lo:=526153419) (mid:=526155823) (hi:=526164110) (u:=2404) (v:=8287) CensusBounds32768At388075520.bound11642757120_11642812485 b316_318 c315 c318 (by decide) (by decide)
private theorem c477 : Nat.count Nat.Prime 11655168000=526688756 :=
  midpoint_count (a:=11643002880) (b:=11655168000) (c:=11666841600) (lo:=526164110) (mid:=526688756) (hi:=527192998) (u:=524646) (v:=504242) b318_477 b477_636 c318 c636 (by decide) (by decide)
private theorem c397 : Nat.count Nat.Prime 11649024000=526423487 :=
  midpoint_count (a:=11643002880) (b:=11649024000) (c:=11655168000) (lo:=526164110) (mid:=526423487) (hi:=526688756) (u:=259377) (v:=265269) b318_397 b397_477 c318 c477 (by decide) (by decide)
private theorem c357 : Nat.count Nat.Prime 11645706240=526280247 :=
  midpoint_count (a:=11643002880) (b:=11645706240) (c:=11649024000) (lo:=526164110) (mid:=526280247) (hi:=526423487) (u:=116137) (v:=143240) b318_357 b357_397 c318 c397 (by decide) (by decide)
private theorem c337 : Nat.count Nat.Prime 11644354560=526222280 :=
  midpoint_count (a:=11643002880) (b:=11644354560) (c:=11645706240) (lo:=526164110) (mid:=526222280) (hi:=526280247) (u:=58170) (v:=57967) b318_337 b337_357 c318 c357 (by decide) (by decide)
private theorem c327 : Nat.count Nat.Prime 11643617280=526190514 :=
  midpoint_count (a:=11643002880) (b:=11643617280) (c:=11644354560) (lo:=526164110) (mid:=526190514) (hi:=526222280) (u:=26404) (v:=31766) b318_327 b327_337 c318 c337 (by decide) (by decide)
private theorem c322 : Nat.count Nat.Prime 11643248640=526174608 :=
  midpoint_count (a:=11643002880) (b:=11643248640) (c:=11643617280) (lo:=526164110) (mid:=526174608) (hi:=526190514) (u:=10498) (v:=15906) b318_322 b322_327 c318 c327 (by decide) (by decide)
private theorem c320 : Nat.count Nat.Prime 11643110714=526168725 :=
  midpoint_count (a:=11643002880) (b:=11643110714) (c:=11643248640) (lo:=526164110) (mid:=526168725) (hi:=526174608) (u:=4615) (v:=5883) b318_320 b320_322 c318 c322 (by decide) (by decide)
private theorem c319 : Nat.count Nat.Prime 11643029377=526165221 :=
  midpoint_count (a:=11643002880) (b:=11643029377) (c:=11643110714) (lo:=526164110) (mid:=526165221) (hi:=526168725) (u:=1111) (v:=3504) CensusBounds32768At388075520.bound11643002880_11643029377 CensusBounds32768At388075520.bound11643029377_11643110714 c318 c320 (by decide) (by decide)
private theorem c324 : Nat.count Nat.Prime 11643371520=526179942 :=
  midpoint_count (a:=11643248640) (b:=11643371520) (c:=11643617280) (lo:=526174608) (mid:=526179942) (hi:=526190514) (u:=5334) (v:=10572) b322_324 b324_327 c322 c327 (by decide) (by decide)
private theorem c323 : Nat.count Nat.Prime 11643354730=526179198 :=
  midpoint_count (a:=11643248640) (b:=11643354730) (c:=11643371520) (lo:=526174608) (mid:=526179198) (hi:=526179942) (u:=4590) (v:=744) CensusBounds32768At388108288.bound11643248640_11643354730 CensusBounds32768At388108288.bound11643354730_11643371520 c322 c324 (by decide) (by decide)
private theorem c325 : Nat.count Nat.Prime 11643494400=526185220 :=
  midpoint_count (a:=11643371520) (b:=11643494400) (c:=11643617280) (lo:=526179942) (mid:=526185220) (hi:=526190514) (u:=5278) (v:=5294) CensusBounds32768At388108288.bound11643371520_11643494400 b325_327 c324 c327 (by decide) (by decide)
private theorem c326 : Nat.count Nat.Prime 11643598757=526189746 :=
  midpoint_count (a:=11643494400) (b:=11643598757) (c:=11643617280) (lo:=526185220) (mid:=526189746) (hi:=526190514) (u:=4526) (v:=768) CensusBounds32768At388108288.bound11643494400_11643598757 CensusBounds32768At388108288.bound11643598757_11643617280 c325 c327 (by decide) (by decide)
private theorem c332 : Nat.count Nat.Prime 11643924143=526203813 :=
  midpoint_count (a:=11643617280) (b:=11643924143) (c:=11644354560) (lo:=526190514) (mid:=526203813) (hi:=526222280) (u:=13299) (v:=18467) b327_332 b332_337 c327 c337 (by decide) (by decide)
private theorem c329 : Nat.count Nat.Prime 11643740160=526195852 :=
  midpoint_count (a:=11643617280) (b:=11643740160) (c:=11643924143) (lo:=526190514) (mid:=526195852) (hi:=526203813) (u:=5338) (v:=7961) b327_329 b329_332 c327 c332 (by decide) (by decide)
private theorem c328 : Nat.count Nat.Prime 11643707217=526194450 :=
  midpoint_count (a:=11643617280) (b:=11643707217) (c:=11643740160) (lo:=526190514) (mid:=526194450) (hi:=526195852) (u:=3936) (v:=1402) CensusBounds32768At388108288.bound11643617280_11643707217 CensusBounds32768At388108288.bound11643707217_11643740160 c327 c329 (by decide) (by decide)
private theorem c330 : Nat.count Nat.Prime 11643863040=526201189 :=
  midpoint_count (a:=11643740160) (b:=11643863040) (c:=11643924143) (lo:=526195852) (mid:=526201189) (hi:=526203813) (u:=5337) (v:=2624) CensusBounds32768At388108288.bound11643740160_11643863040 b330_332 c329 c332 (by decide) (by decide)
private theorem c331 : Nat.count Nat.Prime 11643869911=526201466 :=
  midpoint_count (a:=11643863040) (b:=11643869911) (c:=11643924143) (lo:=526201189) (mid:=526201466) (hi:=526203813) (u:=277) (v:=2347) CensusBounds32768At388108288.bound11643863040_11643869911 CensusBounds32768At388108288.bound11643869911_11643924143 c330 c332 (by decide) (by decide)
private theorem c334 : Nat.count Nat.Prime 11644108800=526211728 :=
  midpoint_count (a:=11643924143) (b:=11644108800) (c:=11644354560) (lo:=526203813) (mid:=526211728) (hi:=526222280) (u:=7915) (v:=10552) b332_334 b334_337 c332 c337 (by decide) (by decide)
private theorem c335 : Nat.count Nat.Prime 11644231680=526217008 :=
  midpoint_count (a:=11644108800) (b:=11644231680) (c:=11644354560) (lo:=526211728) (mid:=526217008) (hi:=526222280) (u:=5280) (v:=5272) CensusBounds32768At388108288.bound11644108800_11644231680 b335_337 c334 c337 (by decide) (by decide)
private theorem c336 : Nat.count Nat.Prime 11644330900=526221244 :=
  midpoint_count (a:=11644231680) (b:=11644330900) (c:=11644354560) (lo:=526217008) (mid:=526221244) (hi:=526222280) (u:=4236) (v:=1036) CensusBounds32768At388141056.bound11644231680_11644330900 CensusBounds32768At388141056.bound11644330900_11644354560 c335 c337 (by decide) (by decide)
private theorem c347 : Nat.count Nat.Prime 11645091840=526253875 :=
  midpoint_count (a:=11644354560) (b:=11645091840) (c:=11645706240) (lo:=526222280) (mid:=526253875) (hi:=526280247) (u:=31595) (v:=26372) b337_347 b347_357 c337 c357 (by decide) (by decide)
private theorem c342 : Nat.count Nat.Prime 11644723200=526238109 :=
  midpoint_count (a:=11644354560) (b:=11644723200) (c:=11645091840) (lo:=526222280) (mid:=526238109) (hi:=526253875) (u:=15829) (v:=15766) b337_342 b342_347 c337 c347 (by decide) (by decide)
private theorem c339 : Nat.count Nat.Prime 11644574968=526231711 :=
  midpoint_count (a:=11644354560) (b:=11644574968) (c:=11644723200) (lo:=526222280) (mid:=526231711) (hi:=526238109) (u:=9431) (v:=6398) b337_339 b339_342 c337 c342 (by decide) (by decide)
private theorem c340 : Nat.count Nat.Prime 11644600320=526232759 :=
  midpoint_count (a:=11644574968) (b:=11644600320) (c:=11644723200) (lo:=526231711) (mid:=526232759) (hi:=526238109) (u:=1048) (v:=5350) CensusBounds32768At388141056.bound11644574968_11644600320 b340_342 c339 c342 (by decide) (by decide)
private theorem c341 : Nat.count Nat.Prime 11644656326=526235200 :=
  midpoint_count (a:=11644600320) (b:=11644656326) (c:=11644723200) (lo:=526232759) (mid:=526235200) (hi:=526238109) (u:=2441) (v:=2909) CensusBounds32768At388141056.bound11644600320_11644656326 CensusBounds32768At388141056.bound11644656326_11644723200 c340 c342 (by decide) (by decide)
private theorem c344 : Nat.count Nat.Prime 11644846080=526243358 :=
  midpoint_count (a:=11644723200) (b:=11644846080) (c:=11645091840) (lo:=526238109) (mid:=526243358) (hi:=526253875) (u:=5249) (v:=10517) b342_344 b344_347 c342 c347 (by decide) (by decide)
private theorem c343 : Nat.count Nat.Prime 11644737685=526238723 :=
  midpoint_count (a:=11644723200) (b:=11644737685) (c:=11644846080) (lo:=526238109) (mid:=526238723) (hi:=526243358) (u:=614) (v:=4635) CensusBounds32768At388141056.bound11644723200_11644737685 CensusBounds32768At388141056.bound11644737685_11644846080 c342 c344 (by decide) (by decide)
private theorem c345 : Nat.count Nat.Prime 11644846166=526243362 :=
  midpoint_count (a:=11644846080) (b:=11644846166) (c:=11645091840) (lo:=526243358) (mid:=526243362) (hi:=526253875) (u:=4) (v:=10513) CensusBounds32768At388141056.bound11644846080_11644846166 b345_347 c344 c347 (by decide) (by decide)
private theorem c352 : Nat.count Nat.Prime 11645415724=526267800 :=
  midpoint_count (a:=11645091840) (b:=11645415724) (c:=11645706240) (lo:=526253875) (mid:=526267800) (hi:=526280247) (u:=13925) (v:=12447) b347_352 b352_357 c347 c357 (by decide) (by decide)
private theorem c349 : Nat.count Nat.Prime 11645334356=526264319 :=
  midpoint_count (a:=11645091840) (b:=11645334356) (c:=11645415724) (lo:=526253875) (mid:=526264319) (hi:=526267800) (u:=10444) (v:=3481) b347_349 b349_352 c347 c352 (by decide) (by decide)
private theorem c350 : Nat.count Nat.Prime 11645337600=526264465 :=
  midpoint_count (a:=11645334356) (b:=11645337600) (c:=11645415724) (lo:=526264319) (mid:=526264465) (hi:=526267800) (u:=146) (v:=3335) CensusBounds32768At388173824.bound11645334356_11645337600 b350_352 c349 c352 (by decide) (by decide)
private theorem c351 : Nat.count Nat.Prime 11645388601=526266663 :=
  midpoint_count (a:=11645337600) (b:=11645388601) (c:=11645415724) (lo:=526264465) (mid:=526266663) (hi:=526267800) (u:=2198) (v:=1137) CensusBounds32768At388173824.bound11645337600_11645388601 CensusBounds32768At388173824.bound11645388601_11645415724 c350 c352 (by decide) (by decide)
private theorem c354 : Nat.count Nat.Prime 11645497094=526271287 :=
  midpoint_count (a:=11645415724) (b:=11645497094) (c:=11645706240) (lo:=526267800) (mid:=526271287) (hi:=526280247) (u:=3487) (v:=8960) b352_354 b354_357 c352 c357 (by decide) (by decide)
private theorem c355 : Nat.count Nat.Prime 11645583360=526274985 :=
  midpoint_count (a:=11645497094) (b:=11645583360) (c:=11645706240) (lo:=526271287) (mid:=526274985) (hi:=526280247) (u:=3698) (v:=5262) CensusBounds32768At388173824.bound11645497094_11645583360 b355_357 c354 c357 (by decide) (by decide)
private theorem c356 : Nat.count Nat.Prime 11645632714=526277073 :=
  midpoint_count (a:=11645583360) (b:=11645632714) (c:=11645706240) (lo:=526274985) (mid:=526277073) (hi:=526280247) (u:=2088) (v:=3174) CensusBounds32768At388173824.bound11645583360_11645632714 CensusBounds32768At388173824.bound11645632714_11645706240 c355 c357 (by decide) (by decide)
private theorem c377 : Nat.count Nat.Prime 11647426560=526354432 :=
  midpoint_count (a:=11645706240) (b:=11647426560) (c:=11649024000) (lo:=526280247) (mid:=526354432) (hi:=526423487) (u:=74185) (v:=69055) b357_377 b377_397 c357 c397 (by decide) (by decide)
private theorem c367 : Nat.count Nat.Prime 11646566400=526317390 :=
  midpoint_count (a:=11645706240) (b:=11646566400) (c:=11647426560) (lo:=526280247) (mid:=526317390) (hi:=526354432) (u:=37143) (v:=37042) b357_367 b367_377 c357 c377 (by decide) (by decide)
private theorem c362 : Nat.count Nat.Prime 11646197760=526301532 :=
  midpoint_count (a:=11645706240) (b:=11646197760) (c:=11646566400) (lo:=526280247) (mid:=526301532) (hi:=526317390) (u:=21285) (v:=15858) b357_362 b362_367 c357 c367 (by decide) (by decide)
private theorem c359 : Nat.count Nat.Prime 11645876836=526287654 :=
  midpoint_count (a:=11645706240) (b:=11645876836) (c:=11646197760) (lo:=526280247) (mid:=526287654) (hi:=526301532) (u:=7407) (v:=13878) b357_359 b359_362 c357 c362 (by decide) (by decide)
private theorem c364 : Nat.count Nat.Prime 11646443520=526312100 :=
  midpoint_count (a:=11646197760) (b:=11646443520) (c:=11646566400) (lo:=526301532) (mid:=526312100) (hi:=526317390) (u:=10568) (v:=5290) b362_364 b364_367 c362 c367 (by decide) (by decide)
private theorem c365 : Nat.count Nat.Prime 11646446495=526312209 :=
  midpoint_count (a:=11646443520) (b:=11646446495) (c:=11646566400) (lo:=526312100) (mid:=526312209) (hi:=526317390) (u:=109) (v:=5181) CensusBounds32768At388206592.bound11646443520_11646446495 b365_367 c364 c367 (by decide) (by decide)
private theorem c366 : Nat.count Nat.Prime 11646555008=526316916 :=
  midpoint_count (a:=11646446495) (b:=11646555008) (c:=11646566400) (lo:=526312209) (mid:=526316916) (hi:=526317390) (u:=4707) (v:=474) CensusBounds32768At388206592.bound11646446495_11646555008 CensusBounds32768At388206592.bound11646555008_11646566400 c365 c367 (by decide) (by decide)
private theorem c372 : Nat.count Nat.Prime 11647057920=526338500 :=
  midpoint_count (a:=11646566400) (b:=11647057920) (c:=11647426560) (lo:=526317390) (mid:=526338500) (hi:=526354432) (u:=21110) (v:=15932) b367_372 b372_377 c367 c377 (by decide) (by decide)
private theorem c369 : Nat.count Nat.Prime 11646812160=526327880 :=
  midpoint_count (a:=11646566400) (b:=11646812160) (c:=11647057920) (lo:=526317390) (mid:=526327880) (hi:=526338500) (u:=10490) (v:=10620) b367_369 b369_372 c367 c372 (by decide) (by decide)
private theorem c370 : Nat.count Nat.Prime 11646935040=526333218 :=
  midpoint_count (a:=11646812160) (b:=11646935040) (c:=11647057920) (lo:=526327880) (mid:=526333218) (hi:=526338500) (u:=5338) (v:=5282) CensusBounds32768At388206592.bound11646812160_11646935040 b370_372 c369 c372 (by decide) (by decide)
private theorem c371 : Nat.count Nat.Prime 11647016210=526336753 :=
  midpoint_count (a:=11646935040) (b:=11647016210) (c:=11647057920) (lo:=526333218) (mid:=526336753) (hi:=526338500) (u:=3535) (v:=1747) CensusBounds32768At388206592.bound11646935040_11647016210 CensusBounds32768At388206592.bound11647016210_11647057920 c370 c372 (by decide) (by decide)
private theorem c374 : Nat.count Nat.Prime 11647180800=526343799 :=
  midpoint_count (a:=11647057920) (b:=11647180800) (c:=11647426560) (lo:=526338500) (mid:=526343799) (hi:=526354432) (u:=5299) (v:=10633) b372_374 b374_377 c372 c377 (by decide) (by decide)
private theorem c373 : Nat.count Nat.Prime 11647178996=526343722 :=
  midpoint_count (a:=11647057920) (b:=11647178996) (c:=11647180800) (lo:=526338500) (mid:=526343722) (hi:=526343799) (u:=5222) (v:=77) CensusBounds32768At388206592.bound11647057920_11647178996 CensusBounds32768At388206592.bound11647178996_11647180800 c372 c374 (by decide) (by decide)
private theorem c375 : Nat.count Nat.Prime 11647303680=526349095 :=
  midpoint_count (a:=11647180800) (b:=11647303680) (c:=11647426560) (lo:=526343799) (mid:=526349095) (hi:=526354432) (u:=5296) (v:=5337) CensusBounds32768At388239360.bound11647180800_11647303680 b375_377 c374 c377 (by decide) (by decide)
private theorem c376 : Nat.count Nat.Prime 11647368918=526351935 :=
  midpoint_count (a:=11647303680) (b:=11647368918) (c:=11647426560) (lo:=526349095) (mid:=526351935) (hi:=526354432) (u:=2840) (v:=2497) CensusBounds32768At388239360.bound11647303680_11647368918 CensusBounds32768At388239360.bound11647368918_11647426560 c375 c377 (by decide) (by decide)
private theorem c387 : Nat.count Nat.Prime 11648286720=526391714 :=
  midpoint_count (a:=11647426560) (b:=11648286720) (c:=11649024000) (lo:=526354432) (mid:=526391714) (hi:=526423487) (u:=37282) (v:=31773) b377_387 b387_397 c377 c397 (by decide) (by decide)
private theorem c382 : Nat.count Nat.Prime 11647918080=526375637 :=
  midpoint_count (a:=11647426560) (b:=11647918080) (c:=11648286720) (lo:=526354432) (mid:=526375637) (hi:=526391714) (u:=21205) (v:=16077) b377_382 b382_387 c377 c387 (by decide) (by decide)
private theorem c379 : Nat.count Nat.Prime 11647672320=526365048 :=
  midpoint_count (a:=11647426560) (b:=11647672320) (c:=11647918080) (lo:=526354432) (mid:=526365048) (hi:=526375637) (u:=10616) (v:=10589) b377_379 b379_382 c377 c382 (by decide) (by decide)
private theorem c380 : Nat.count Nat.Prime 11647795200=526370355 :=
  midpoint_count (a:=11647672320) (b:=11647795200) (c:=11647918080) (lo:=526365048) (mid:=526370355) (hi:=526375637) (u:=5307) (v:=5282) CensusBounds32768At388239360.bound11647672320_11647795200 b380_382 c379 c382 (by decide) (by decide)
private theorem c381 : Nat.count Nat.Prime 11647857319=526373048 :=
  midpoint_count (a:=11647795200) (b:=11647857319) (c:=11647918080) (lo:=526370355) (mid:=526373048) (hi:=526375637) (u:=2693) (v:=2589) CensusBounds32768At388239360.bound11647795200_11647857319 CensusBounds32768At388239360.bound11647857319_11647918080 c380 c382 (by decide) (by decide)
private theorem c384 : Nat.count Nat.Prime 11648163840=526386356 :=
  midpoint_count (a:=11647918080) (b:=11648163840) (c:=11648286720) (lo:=526375637) (mid:=526386356) (hi:=526391714) (u:=10719) (v:=5358) b382_384 b384_387 c382 c387 (by decide) (by decide)
private theorem c385 : Nat.count Nat.Prime 11648182942=526387189 :=
  midpoint_count (a:=11648163840) (b:=11648182942) (c:=11648286720) (lo:=526386356) (mid:=526387189) (hi:=526391714) (u:=833) (v:=4525) CensusBounds32768At388272128.bound11648163840_11648182942 b385_387 c384 c387 (by decide) (by decide)
private theorem c386 : Nat.count Nat.Prime 11648264351=526390747 :=
  midpoint_count (a:=11648182942) (b:=11648264351) (c:=11648286720) (lo:=526387189) (mid:=526390747) (hi:=526391714) (u:=3558) (v:=967) CensusBounds32768At388272128.bound11648182942_11648264351 CensusBounds32768At388272128.bound11648264351_11648286720 c385 c387 (by decide) (by decide)
private theorem c392 : Nat.count Nat.Prime 11648671411=526408370 :=
  midpoint_count (a:=11648286720) (b:=11648671411) (c:=11649024000) (lo:=526391714) (mid:=526408370) (hi:=526423487) (u:=16656) (v:=15117) b387_392 b392_397 c387 c397 (by decide) (by decide)
private theorem c389 : Nat.count Nat.Prime 11648508584=526401350 :=
  midpoint_count (a:=11648286720) (b:=11648508584) (c:=11648671411) (lo:=526391714) (mid:=526401350) (hi:=526408370) (u:=9636) (v:=7020) b387_389 b389_392 c387 c392 (by decide) (by decide)
private theorem c394 : Nat.count Nat.Prime 11648778240=526412906 :=
  midpoint_count (a:=11648671411) (b:=11648778240) (c:=11649024000) (lo:=526408370) (mid:=526412906) (hi:=526423487) (u:=4536) (v:=10581) b392_394 b394_397 c392 c397 (by decide) (by decide)
private theorem c393 : Nat.count Nat.Prime 11648725688=526410687 :=
  midpoint_count (a:=11648671411) (b:=11648725688) (c:=11648778240) (lo:=526408370) (mid:=526410687) (hi:=526412906) (u:=2317) (v:=2219) CensusBounds32768At388272128.bound11648671411_11648725688 CensusBounds32768At388272128.bound11648725688_11648778240 c392 c394 (by decide) (by decide)
private theorem c395 : Nat.count Nat.Prime 11648807104=526414137 :=
  midpoint_count (a:=11648778240) (b:=11648807104) (c:=11649024000) (lo:=526412906) (mid:=526414137) (hi:=526423487) (u:=1231) (v:=9350) CensusBounds32768At388272128.bound11648778240_11648807104 b395_397 c394 c397 (by decide) (by decide)
private theorem c437 : Nat.count Nat.Prime 11651973120=526550908 :=
  midpoint_count (a:=11649024000) (b:=11651973120) (c:=11655168000) (lo:=526423487) (mid:=526550908) (hi:=526688756) (u:=127421) (v:=137848) b397_437 b437_477 c397 c477 (by decide) (by decide)
private theorem c417 : Nat.count Nat.Prime 11650788584=526499878 :=
  midpoint_count (a:=11649024000) (b:=11650788584) (c:=11651973120) (lo:=526423487) (mid:=526499878) (hi:=526550908) (u:=76391) (v:=51030) b397_417 b417_437 c397 c437 (by decide) (by decide)
private theorem c407 : Nat.count Nat.Prime 11649884160=526460680 :=
  midpoint_count (a:=11649024000) (b:=11649884160) (c:=11650788584) (lo:=526423487) (mid:=526460680) (hi:=526499878) (u:=37193) (v:=39198) b397_407 b407_417 c397 c417 (by decide) (by decide)
private theorem c402 : Nat.count Nat.Prime 11649392640=526439496 :=
  midpoint_count (a:=11649024000) (b:=11649392640) (c:=11649884160) (lo:=526423487) (mid:=526439496) (hi:=526460680) (u:=16009) (v:=21184) b397_402 b402_407 c397 c407 (by decide) (by decide)
private theorem c399 : Nat.count Nat.Prime 11649146880=526428867 :=
  midpoint_count (a:=11649024000) (b:=11649146880) (c:=11649392640) (lo:=526423487) (mid:=526428867) (hi:=526439496) (u:=5380) (v:=10629) b397_399 b399_402 c397 c402 (by decide) (by decide)
private theorem c398 : Nat.count Nat.Prime 11649132781=526428290 :=
  midpoint_count (a:=11649024000) (b:=11649132781) (c:=11649146880) (lo:=526423487) (mid:=526428290) (hi:=526428867) (u:=4803) (v:=577) CensusBounds32768At388272128.bound11649024000_11649132781 CensusBounds32768At388272128.bound11649132781_11649146880 c397 c399 (by decide) (by decide)
private theorem c400 : Nat.count Nat.Prime 11649214203=526431812 :=
  midpoint_count (a:=11649146880) (b:=11649214203) (c:=11649392640) (lo:=526428867) (mid:=526431812) (hi:=526439496) (u:=2945) (v:=7684) CensusBounds32768At388304896.bound11649146880_11649214203 b400_402 c399 c402 (by decide) (by decide)
private theorem c404 : Nat.count Nat.Prime 11649621330=526449335 :=
  midpoint_count (a:=11649392640) (b:=11649621330) (c:=11649884160) (lo:=526439496) (mid:=526449335) (hi:=526460680) (u:=9839) (v:=11345) b402_404 b404_407 c402 c407 (by decide) (by decide)
private theorem c412 : Nat.count Nat.Prime 11650375680=526481932 :=
  midpoint_count (a:=11649884160) (b:=11650375680) (c:=11650788584) (lo:=526460680) (mid:=526481932) (hi:=526499878) (u:=21252) (v:=17946) b407_412 b412_417 c407 c417 (by decide) (by decide)
private theorem c409 : Nat.count Nat.Prime 11650007040=526466013 :=
  midpoint_count (a:=11649884160) (b:=11650007040) (c:=11650375680) (lo:=526460680) (mid:=526466013) (hi:=526481932) (u:=5333) (v:=15919) b407_409 b409_412 c407 c412 (by decide) (by decide)
private theorem c408 : Nat.count Nat.Prime 11649947051=526463384 :=
  midpoint_count (a:=11649884160) (b:=11649947051) (c:=11650007040) (lo:=526460680) (mid:=526463384) (hi:=526466013) (u:=2704) (v:=2629) CensusBounds32768At388304896.bound11649884160_11649947051 CensusBounds32768At388304896.bound11649947051_11650007040 c407 c409 (by decide) (by decide)
private theorem c414 : Nat.count Nat.Prime 11650621440=526492665 :=
  midpoint_count (a:=11650375680) (b:=11650621440) (c:=11650788584) (lo:=526481932) (mid:=526492665) (hi:=526499878) (u:=10733) (v:=7213) b412_414 b414_417 c412 c417 (by decide) (by decide)
private theorem c415 : Nat.count Nat.Prime 11650707140=526496358 :=
  midpoint_count (a:=11650621440) (b:=11650707140) (c:=11650788584) (lo:=526492665) (mid:=526496358) (hi:=526499878) (u:=3693) (v:=3520) CensusBounds32768At388337664.bound11650621440_11650707140 b415_417 c414 c417 (by decide) (by decide)
private theorem c427 : Nat.count Nat.Prime 11651358724=526524324 :=
  midpoint_count (a:=11650788584) (b:=11651358724) (c:=11651973120) (lo:=526499878) (mid:=526524324) (hi:=526550908) (u:=24446) (v:=26584) b417_427 b427_437 c417 c437 (by decide) (by decide)
private theorem c422 : Nat.count Nat.Prime 11651032923=526510354 :=
  midpoint_count (a:=11650788584) (b:=11651032923) (c:=11651358724) (lo:=526499878) (mid:=526510354) (hi:=526524324) (u:=10476) (v:=13970) b417_422 b422_427 c417 c427 (by decide) (by decide)
private theorem c419 : Nat.count Nat.Prime 11650867200=526503251 :=
  midpoint_count (a:=11650788584) (b:=11650867200) (c:=11651032923) (lo:=526499878) (mid:=526503251) (hi:=526510354) (u:=3373) (v:=7103) b417_419 b419_422 c417 c422 (by decide) (by decide)
private theorem c418 : Nat.count Nat.Prime 11650842881=526502240 :=
  midpoint_count (a:=11650788584) (b:=11650842881) (c:=11650867200) (lo:=526499878) (mid:=526502240) (hi:=526503251) (u:=2362) (v:=1011) CensusBounds32768At388337664.bound11650788584_11650842881 CensusBounds32768At388337664.bound11650842881_11650867200 c417 c419 (by decide) (by decide)
private theorem c420 : Nat.count Nat.Prime 11650924327=526505669 :=
  midpoint_count (a:=11650867200) (b:=11650924327) (c:=11651032923) (lo:=526503251) (mid:=526505669) (hi:=526510354) (u:=2418) (v:=4685) CensusBounds32768At388337664.bound11650867200_11650924327 b420_422 c419 c422 (by decide) (by decide)
private theorem c424 : Nat.count Nat.Prime 11651195821=526517419 :=
  midpoint_count (a:=11651032923) (b:=11651195821) (c:=11651358724) (lo:=526510354) (mid:=526517419) (hi:=526524324) (u:=7065) (v:=6905) b422_424 b424_427 c422 c427 (by decide) (by decide)
private theorem c432 : Nat.count Nat.Prime 11651727360=526540304 :=
  midpoint_count (a:=11651358724) (b:=11651727360) (c:=11651973120) (lo:=526524324) (mid:=526540304) (hi:=526550908) (u:=15980) (v:=10604) b427_432 b432_437 c427 c437 (by decide) (by decide)
private theorem c429 : Nat.count Nat.Prime 11651494479=526530180 :=
  midpoint_count (a:=11651358724) (b:=11651494479) (c:=11651727360) (lo:=526524324) (mid:=526530180) (hi:=526540304) (u:=5856) (v:=10124) b427_429 b429_432 c427 c432 (by decide) (by decide)
private theorem c430 : Nat.count Nat.Prime 11651603086=526534929 :=
  midpoint_count (a:=11651494479) (b:=11651603086) (c:=11651727360) (lo:=526530180) (mid:=526534929) (hi:=526540304) (u:=4749) (v:=5375) CensusBounds32768At388370432.bound11651494479_11651603086 b430_432 c429 c432 (by decide) (by decide)
private theorem c434 : Nat.count Nat.Prime 11651766000=526541984 :=
  midpoint_count (a:=11651727360) (b:=11651766000) (c:=11651973120) (lo:=526540304) (mid:=526541984) (hi:=526550908) (u:=1680) (v:=8924) b432_434 b434_437 c432 c437 (by decide) (by decide)
private theorem c433 : Nat.count Nat.Prime 11651738848=526540818 :=
  midpoint_count (a:=11651727360) (b:=11651738848) (c:=11651766000) (lo:=526540304) (mid:=526540818) (hi:=526541984) (u:=514) (v:=1166) CensusBounds32768At388370432.bound11651727360_11651738848 CensusBounds32768At388370432.bound11651738848_11651766000 c432 c434 (by decide) (by decide)
private theorem c435 : Nat.count Nat.Prime 11651847459=526545457 :=
  midpoint_count (a:=11651766000) (b:=11651847459) (c:=11651973120) (lo:=526541984) (mid:=526545457) (hi:=526550908) (u:=3473) (v:=5451) CensusBounds32768At388370432.bound11651766000_11651847459 b435_437 c434 c437 (by decide) (by decide)
private theorem c457 : Nat.count Nat.Prime 11653570560=526619901 :=
  midpoint_count (a:=11651973120) (b:=11653570560) (c:=11655168000) (lo:=526550908) (mid:=526619901) (hi:=526688756) (u:=68993) (v:=68855) b437_457 b457_477 c437 c477 (by decide) (by decide)
private theorem c447 : Nat.count Nat.Prime 11652825053=526587709 :=
  midpoint_count (a:=11651973120) (b:=11652825053) (c:=11653570560) (lo:=526550908) (mid:=526587709) (hi:=526619901) (u:=36801) (v:=32192) b437_447 b447_457 c437 c457 (by decide) (by decide)
private theorem c442 : Nat.count Nat.Prime 11652341760=526566795 :=
  midpoint_count (a:=11651973120) (b:=11652341760) (c:=11652825053) (lo:=526550908) (mid:=526566795) (hi:=526587709) (u:=15887) (v:=20914) b437_442 b442_447 c437 c447 (by decide) (by decide)
private theorem c439 : Nat.count Nat.Prime 11652064688=526554866 :=
  midpoint_count (a:=11651973120) (b:=11652064688) (c:=11652341760) (lo:=526550908) (mid:=526554866) (hi:=526566795) (u:=3958) (v:=11929) b437_439 b439_442 c437 c442 (by decide) (by decide)
private theorem c438 : Nat.count Nat.Prime 11651983226=526551363 :=
  midpoint_count (a:=11651973120) (b:=11651983226) (c:=11652064688) (lo:=526550908) (mid:=526551363) (hi:=526554866) (u:=455) (v:=3503) CensusBounds32768At388370432.bound11651973120_11651983226 CensusBounds32768At388370432.bound11651983226_11652064688 c437 c439 (by decide) (by decide)
private theorem c444 : Nat.count Nat.Prime 11652587520=526577449 :=
  midpoint_count (a:=11652341760) (b:=11652587520) (c:=11652825053) (lo:=526566795) (mid:=526577449) (hi:=526587709) (u:=10654) (v:=10260) b442_444 b444_447 c442 c447 (by decide) (by decide)
private theorem c445 : Nat.count Nat.Prime 11652710400=526582729 :=
  midpoint_count (a:=11652587520) (b:=11652710400) (c:=11652825053) (lo:=526577449) (mid:=526582729) (hi:=526587709) (u:=5280) (v:=4980) CensusBounds32768At388403200.bound11652587520_11652710400 b445_447 c444 c447 (by decide) (by decide)
private theorem c446 : Nat.count Nat.Prime 11652743581=526584149 :=
  midpoint_count (a:=11652710400) (b:=11652743581) (c:=11652825053) (lo:=526582729) (mid:=526584149) (hi:=526587709) (u:=1420) (v:=3560) CensusBounds32768At388403200.bound11652710400_11652743581 CensusBounds32768At388403200.bound11652743581_11652825053 c445 c447 (by decide) (by decide)
private theorem c452 : Nat.count Nat.Prime 11653201920=526603955 :=
  midpoint_count (a:=11652825053) (b:=11653201920) (c:=11653570560) (lo:=526587709) (mid:=526603955) (hi:=526619901) (u:=16246) (v:=15946) b447_452 b452_457 c447 c457 (by decide) (by decide)
private theorem c449 : Nat.count Nat.Prime 11652956160=526593329 :=
  midpoint_count (a:=11652825053) (b:=11652956160) (c:=11653201920) (lo:=526587709) (mid:=526593329) (hi:=526603955) (u:=5620) (v:=10626) b447_449 b449_452 c447 c452 (by decide) (by decide)
private theorem c450 : Nat.count Nat.Prime 11652988001=526594730 :=
  midpoint_count (a:=11652956160) (b:=11652988001) (c:=11653201920) (lo:=526593329) (mid:=526594730) (hi:=526603955) (u:=1401) (v:=9225) CensusBounds32768At388403200.bound11652956160_11652988001 b450_452 c449 c452 (by decide) (by decide)
private theorem c454 : Nat.count Nat.Prime 11653324800=526609275 :=
  midpoint_count (a:=11653201920) (b:=11653324800) (c:=11653570560) (lo:=526603955) (mid:=526609275) (hi:=526619901) (u:=5320) (v:=10626) b452_454 b454_457 c452 c457 (by decide) (by decide)
private theorem c453 : Nat.count Nat.Prime 11653286752=526607635 :=
  midpoint_count (a:=11653201920) (b:=11653286752) (c:=11653324800) (lo:=526603955) (mid:=526607635) (hi:=526609275) (u:=3680) (v:=1640) CensusBounds32768At388435968.bound11653201920_11653286752 CensusBounds32768At388435968.bound11653286752_11653324800 c452 c454 (by decide) (by decide)
private theorem c455 : Nat.count Nat.Prime 11653447680=526614551 :=
  midpoint_count (a:=11653324800) (b:=11653447680) (c:=11653570560) (lo:=526609275) (mid:=526614551) (hi:=526619901) (u:=5276) (v:=5350) CensusBounds32768At388435968.bound11653324800_11653447680 b455_457 c454 c457 (by decide) (by decide)
private theorem c456 : Nat.count Nat.Prime 11653476874=526615840 :=
  midpoint_count (a:=11653447680) (b:=11653476874) (c:=11653570560) (lo:=526614551) (mid:=526615840) (hi:=526619901) (u:=1289) (v:=4061) CensusBounds32768At388435968.bound11653447680_11653476874 CensusBounds32768At388435968.bound11653476874_11653570560 c455 c457 (by decide) (by decide)
private theorem c467 : Nat.count Nat.Prime 11654307840=526651630 :=
  midpoint_count (a:=11653570560) (b:=11654307840) (c:=11655168000) (lo:=526619901) (mid:=526651630) (hi:=526688756) (u:=31729) (v:=37126) b457_467 b467_477 c457 c477 (by decide) (by decide)
private theorem c462 : Nat.count Nat.Prime 11653884298=526633311 :=
  midpoint_count (a:=11653570560) (b:=11653884298) (c:=11654307840) (lo:=526619901) (mid:=526633311) (hi:=526651630) (u:=13410) (v:=18319) b457_462 b462_467 c457 c467 (by decide) (by decide)
private theorem c459 : Nat.count Nat.Prime 11653639840=526622846 :=
  midpoint_count (a:=11653570560) (b:=11653639840) (c:=11653884298) (lo:=526619901) (mid:=526622846) (hi:=526633311) (u:=2945) (v:=10465) b457_459 b459_462 c457 c462 (by decide) (by decide)
private theorem c458 : Nat.count Nat.Prime 11653612679=526621665 :=
  midpoint_count (a:=11653570560) (b:=11653612679) (c:=11653639840) (lo:=526619901) (mid:=526621665) (hi:=526622846) (u:=1764) (v:=1181) CensusBounds32768At388435968.bound11653570560_11653612679 CensusBounds32768At388435968.bound11653612679_11653639840 c457 c459 (by decide) (by decide)
private theorem c464 : Nat.count Nat.Prime 11654020113=526639188 :=
  midpoint_count (a:=11653884298) (b:=11654020113) (c:=11654307840) (lo:=526633311) (mid:=526639188) (hi:=526651630) (u:=5877) (v:=12442) b462_464 b464_467 c462 c467 (by decide) (by decide)
private theorem c472 : Nat.count Nat.Prime 11654676480=526667619 :=
  midpoint_count (a:=11654307840) (b:=11654676480) (c:=11655168000) (lo:=526651630) (mid:=526667619) (hi:=526688756) (u:=15989) (v:=21137) b467_472 b472_477 c467 c477 (by decide) (by decide)
private theorem c469 : Nat.count Nat.Prime 11654430720=526656913 :=
  midpoint_count (a:=11654307840) (b:=11654430720) (c:=11654676480) (lo:=526651630) (mid:=526656913) (hi:=526667619) (u:=5283) (v:=10706) b467_469 b469_472 c467 c472 (by decide) (by decide)
private theorem c468 : Nat.count Nat.Prime 11654427576=526656773 :=
  midpoint_count (a:=11654307840) (b:=11654427576) (c:=11654430720) (lo:=526651630) (mid:=526656773) (hi:=526656913) (u:=5143) (v:=140) CensusBounds32768At388468736.bound11654307840_11654427576 CensusBounds32768At388468736.bound11654427576_11654430720 c467 c469 (by decide) (by decide)
private theorem c470 : Nat.count Nat.Prime 11654553600=526662309 :=
  midpoint_count (a:=11654430720) (b:=11654553600) (c:=11654676480) (lo:=526656913) (mid:=526662309) (hi:=526667619) (u:=5396) (v:=5310) CensusBounds32768At388468736.bound11654430720_11654553600 b470_472 c469 c472 (by decide) (by decide)
private theorem c471 : Nat.count Nat.Prime 11654617735=526665098 :=
  midpoint_count (a:=11654553600) (b:=11654617735) (c:=11654676480) (lo:=526662309) (mid:=526665098) (hi:=526667619) (u:=2789) (v:=2521) CensusBounds32768At388468736.bound11654553600_11654617735 CensusBounds32768At388468736.bound11654617735_11654676480 c470 c472 (by decide) (by decide)
private theorem c474 : Nat.count Nat.Prime 11654922240=526678155 :=
  midpoint_count (a:=11654676480) (b:=11654922240) (c:=11655168000) (lo:=526667619) (mid:=526678155) (hi:=526688756) (u:=10536) (v:=10601) b472_474 b474_477 c472 c477 (by decide) (by decide)
private theorem c475 : Nat.count Nat.Prime 11654998072=526681380 :=
  midpoint_count (a:=11654922240) (b:=11654998072) (c:=11655168000) (lo:=526678155) (mid:=526681380) (hi:=526688756) (u:=3225) (v:=7376) CensusBounds32768At388468736.bound11654922240_11654998072 b475_477 c474 c477 (by decide) (by decide)
private theorem c556 : Nat.count Nat.Prime 11660814882=526932730 :=
  midpoint_count (a:=11655168000) (b:=11660814882) (c:=11666841600) (lo:=526688756) (mid:=526932730) (hi:=527192998) (u:=243974) (v:=260268) b477_556 b556_636 c477 c636 (by decide) (by decide)
private theorem c516 : Nat.count Nat.Prime 11657871360=526805455 :=
  midpoint_count (a:=11655168000) (b:=11657871360) (c:=11660814882) (lo:=526688756) (mid:=526805455) (hi:=526932730) (u:=116699) (v:=127275) b477_516 b516_556 c477 c556 (by decide) (by decide)
private theorem c496 : Nat.count Nat.Prime 11656396800=526741747 :=
  midpoint_count (a:=11655168000) (b:=11656396800) (c:=11657871360) (lo:=526688756) (mid:=526741747) (hi:=526805455) (u:=52991) (v:=63708) b477_496 b496_516 c477 c516 (by decide) (by decide)
private theorem c486 : Nat.count Nat.Prime 11655650135=526709606 :=
  midpoint_count (a:=11655168000) (b:=11655650135) (c:=11656396800) (lo:=526688756) (mid:=526709606) (hi:=526741747) (u:=20850) (v:=32141) b477_486 b486_496 c477 c496 (by decide) (by decide)
private theorem c481 : Nat.count Nat.Prime 11655413760=526699440 :=
  midpoint_count (a:=11655168000) (b:=11655413760) (c:=11655650135) (lo:=526688756) (mid:=526699440) (hi:=526709606) (u:=10684) (v:=10166) b477_481 b481_486 c477 c486 (by decide) (by decide)
private theorem c479 : Nat.count Nat.Prime 11655290880=526694092 :=
  midpoint_count (a:=11655168000) (b:=11655290880) (c:=11655413760) (lo:=526688756) (mid:=526694092) (hi:=526699440) (u:=5336) (v:=5348) b477_479 b479_481 c477 c481 (by decide) (by decide)
private theorem c478 : Nat.count Nat.Prime 11655269756=526693167 :=
  midpoint_count (a:=11655168000) (b:=11655269756) (c:=11655290880) (lo:=526688756) (mid:=526693167) (hi:=526694092) (u:=4411) (v:=925) CensusBounds32768At388501504.bound11655168000_11655269756 CensusBounds32768At388501504.bound11655269756_11655290880 c477 c479 (by decide) (by decide)
private theorem c480 : Nat.count Nat.Prime 11655324094=526695527 :=
  midpoint_count (a:=11655290880) (b:=11655324094) (c:=11655413760) (lo:=526694092) (mid:=526695527) (hi:=526699440) (u:=1435) (v:=3913) CensusBounds32768At388501504.bound11655290880_11655324094 CensusBounds32768At388501504.bound11655324094_11655413760 c479 c481 (by decide) (by decide)
private theorem c483 : Nat.count Nat.Prime 11655536640=526704730 :=
  midpoint_count (a:=11655413760) (b:=11655536640) (c:=11655650135) (lo:=526699440) (mid:=526704730) (hi:=526709606) (u:=5290) (v:=4876) b481_483 b483_486 c481 c486 (by decide) (by decide)
private theorem c482 : Nat.count Nat.Prime 11655514283=526703749 :=
  midpoint_count (a:=11655413760) (b:=11655514283) (c:=11655536640) (lo:=526699440) (mid:=526703749) (hi:=526704730) (u:=4309) (v:=981) CensusBounds32768At388501504.bound11655413760_11655514283 CensusBounds32768At388501504.bound11655514283_11655536640 c481 c483 (by decide) (by decide)
private theorem c484 : Nat.count Nat.Prime 11655568623=526706111 :=
  midpoint_count (a:=11655536640) (b:=11655568623) (c:=11655650135) (lo:=526704730) (mid:=526706111) (hi:=526709606) (u:=1381) (v:=3495) CensusBounds32768At388501504.bound11655536640_11655568623 b484_486 c483 c486 (by decide) (by decide)
private theorem c485 : Nat.count Nat.Prime 11655595794=526707286 :=
  midpoint_count (a:=11655568623) (b:=11655595794) (c:=11655650135) (lo:=526706111) (mid:=526707286) (hi:=526709606) (u:=1175) (v:=2320) CensusBounds32768At388501504.bound11655568623_11655595794 CensusBounds32768At388501504.bound11655595794_11655650135 c484 c486 (by decide) (by decide)
private theorem c491 : Nat.count Nat.Prime 11655976194=526723677 :=
  midpoint_count (a:=11655650135) (b:=11655976194) (c:=11656396800) (lo:=526709606) (mid:=526723677) (hi:=526741747) (u:=14071) (v:=18070) b486_491 b491_496 c486 c496 (by decide) (by decide)
private theorem c488 : Nat.count Nat.Prime 11655677306=526710791 :=
  midpoint_count (a:=11655650135) (b:=11655677306) (c:=11655976194) (lo:=526709606) (mid:=526710791) (hi:=526723677) (u:=1185) (v:=12886) b486_488 b488_491 c486 c491 (by decide) (by decide)
private theorem c493 : Nat.count Nat.Prime 11656151040=526731236 :=
  midpoint_count (a:=11655976194) (b:=11656151040) (c:=11656396800) (lo:=526723677) (mid:=526731236) (hi:=526741747) (u:=7559) (v:=10511) b491_493 b493_496 c491 c496 (by decide) (by decide)
private theorem c494 : Nat.count Nat.Prime 11656273920=526736486 :=
  midpoint_count (a:=11656151040) (b:=11656273920) (c:=11656396800) (lo:=526731236) (mid:=526736486) (hi:=526741747) (u:=5250) (v:=5261) CensusBounds32768At388534272.bound11656151040_11656273920 b494_496 c493 c496 (by decide) (by decide)
private theorem c495 : Nat.count Nat.Prime 11656329446=526738849 :=
  midpoint_count (a:=11656273920) (b:=11656329446) (c:=11656396800) (lo:=526736486) (mid:=526738849) (hi:=526741747) (u:=2363) (v:=2898) CensusBounds32768At388534272.bound11656273920_11656329446 CensusBounds32768At388534272.bound11656329446_11656396800 c494 c496 (by decide) (by decide)
private theorem c506 : Nat.count Nat.Prime 11657134080=526773475 :=
  midpoint_count (a:=11656396800) (b:=11657134080) (c:=11657871360) (lo:=526741747) (mid:=526773475) (hi:=526805455) (u:=31728) (v:=31980) b496_506 b506_516 c496 c516 (by decide) (by decide)
private theorem c501 : Nat.count Nat.Prime 11656765440=526757658 :=
  midpoint_count (a:=11656396800) (b:=11656765440) (c:=11657134080) (lo:=526741747) (mid:=526757658) (hi:=526773475) (u:=15911) (v:=15817) b496_501 b501_506 c496 c506 (by decide) (by decide)
private theorem c498 : Nat.count Nat.Prime 11656519680=526747001 :=
  midpoint_count (a:=11656396800) (b:=11656519680) (c:=11656765440) (lo:=526741747) (mid:=526747001) (hi:=526757658) (u:=5254) (v:=10657) b496_498 b498_501 c496 c501 (by decide) (by decide)
private theorem c497 : Nat.count Nat.Prime 11656410968=526742352 :=
  midpoint_count (a:=11656396800) (b:=11656410968) (c:=11656519680) (lo:=526741747) (mid:=526742352) (hi:=526747001) (u:=605) (v:=4649) CensusBounds32768At388534272.bound11656396800_11656410968 CensusBounds32768At388534272.bound11656410968_11656519680 c496 c498 (by decide) (by decide)
private theorem c499 : Nat.count Nat.Prime 11656642560=526752326 :=
  midpoint_count (a:=11656519680) (b:=11656642560) (c:=11656765440) (lo:=526747001) (mid:=526752326) (hi:=526757658) (u:=5325) (v:=5332) CensusBounds32768At388534272.bound11656519680_11656642560 b499_501 c498 c501 (by decide) (by decide)
private theorem c500 : Nat.count Nat.Prime 11656737070=526756407 :=
  midpoint_count (a:=11656642560) (b:=11656737070) (c:=11656765440) (lo:=526752326) (mid:=526756407) (hi:=526757658) (u:=4081) (v:=1251) CensusBounds32768At388534272.bound11656642560_11656737070 CensusBounds32768At388534272.bound11656737070_11656765440 c499 c501 (by decide) (by decide)
private theorem c503 : Nat.count Nat.Prime 11656888320=526762954 :=
  midpoint_count (a:=11656765440) (b:=11656888320) (c:=11657134080) (lo:=526757658) (mid:=526762954) (hi:=526773475) (u:=5296) (v:=10521) b501_503 b503_506 c501 c506 (by decide) (by decide)
private theorem c502 : Nat.count Nat.Prime 11656818598=526759941 :=
  midpoint_count (a:=11656765440) (b:=11656818598) (c:=11656888320) (lo:=526757658) (mid:=526759941) (hi:=526762954) (u:=2283) (v:=3013) CensusBounds32768At388534272.bound11656765440_11656818598 CensusBounds32768At388534272.bound11656818598_11656888320 c501 c503 (by decide) (by decide)
private theorem c504 : Nat.count Nat.Prime 11657011200=526768203 :=
  midpoint_count (a:=11656888320) (b:=11657011200) (c:=11657134080) (lo:=526762954) (mid:=526768203) (hi:=526773475) (u:=5249) (v:=5272) CensusBounds32768At388534272.bound11656888320_11657011200 b504_506 c503 c506 (by decide) (by decide)
private theorem c505 : Nat.count Nat.Prime 11657036013=526769279 :=
  midpoint_count (a:=11657011200) (b:=11657036013) (c:=11657134080) (lo:=526768203) (mid:=526769279) (hi:=526773475) (u:=1076) (v:=4196) CensusBounds32768At388567040.bound11657011200_11657036013 CensusBounds32768At388567040.bound11657036013_11657134080 c504 c506 (by decide) (by decide)
private theorem c511 : Nat.count Nat.Prime 11657443686=526786850 :=
  midpoint_count (a:=11657134080) (b:=11657443686) (c:=11657871360) (lo:=526773475) (mid:=526786850) (hi:=526805455) (u:=13375) (v:=18605) b506_511 b511_516 c506 c516 (by decide) (by decide)
private theorem c508 : Nat.count Nat.Prime 11657256960=526778851 :=
  midpoint_count (a:=11657134080) (b:=11657256960) (c:=11657443686) (lo:=526773475) (mid:=526778851) (hi:=526786850) (u:=5376) (v:=7999) b506_508 b508_511 c506 c511 (by decide) (by decide)
private theorem c507 : Nat.count Nat.Prime 11657199079=526776330 :=
  midpoint_count (a:=11657134080) (b:=11657199079) (c:=11657256960) (lo:=526773475) (mid:=526776330) (hi:=526778851) (u:=2855) (v:=2521) CensusBounds32768At388567040.bound11657134080_11657199079 CensusBounds32768At388567040.bound11657199079_11657256960 c506 c508 (by decide) (by decide)
private theorem c509 : Nat.count Nat.Prime 11657362149=526783326 :=
  midpoint_count (a:=11657256960) (b:=11657362149) (c:=11657443686) (lo:=526778851) (mid:=526783326) (hi:=526786850) (u:=4475) (v:=3524) CensusBounds32768At388567040.bound11657256960_11657362149 b509_511 c508 c511 (by decide) (by decide)
private theorem c513 : Nat.count Nat.Prime 11657606764=526793986 :=
  midpoint_count (a:=11657443686) (b:=11657606764) (c:=11657871360) (lo:=526786850) (mid:=526793986) (hi:=526805455) (u:=7136) (v:=11469) b511_513 b513_516 c511 c516 (by decide) (by decide)
private theorem c536 : Nat.count Nat.Prime 11659264977=526865859 :=
  midpoint_count (a:=11657871360) (b:=11659264977) (c:=11660814882) (lo:=526805455) (mid:=526865859) (hi:=526932730) (u:=60404) (v:=66871) b516_536 b536_556 c516 c556 (by decide) (by decide)
private theorem c526 : Nat.count Nat.Prime 11658608640=526837424 :=
  midpoint_count (a:=11657871360) (b:=11658608640) (c:=11659264977) (lo:=526805455) (mid:=526837424) (hi:=526865859) (u:=31969) (v:=28435) b516_526 b526_536 c516 c536 (by decide) (by decide)
private theorem c521 : Nat.count Nat.Prime 11658422220=526829445 :=
  midpoint_count (a:=11657871360) (b:=11658422220) (c:=11658608640) (lo:=526805455) (mid:=526829445) (hi:=526837424) (u:=23990) (v:=7979) b516_521 b521_526 c516 c526 (by decide) (by decide)
private theorem c523 : Nat.count Nat.Prime 11658503771=526832908 :=
  midpoint_count (a:=11658422220) (b:=11658503771) (c:=11658608640) (lo:=526829445) (mid:=526832908) (hi:=526837424) (u:=3463) (v:=4516) b521_523 b523_526 c521 c526 (by decide) (by decide)
private theorem c524 : Nat.count Nat.Prime 11658530956=526834046 :=
  midpoint_count (a:=11658503771) (b:=11658530956) (c:=11658608640) (lo:=526832908) (mid:=526834046) (hi:=526837424) (u:=1138) (v:=3378) CensusBounds32768At388599808.bound11658503771_11658530956 b524_526 c523 c526 (by decide) (by decide)
private theorem c525 : Nat.count Nat.Prime 11658585324=526836426 :=
  midpoint_count (a:=11658530956) (b:=11658585324) (c:=11658608640) (lo:=526834046) (mid:=526836426) (hi:=526837424) (u:=2380) (v:=998) CensusBounds32768At388599808.bound11658530956_11658585324 CensusBounds32768At388599808.bound11658585324_11658608640 c524 c526 (by decide) (by decide)
private theorem c531 : Nat.count Nat.Prime 11658938734=526851777 :=
  midpoint_count (a:=11658608640) (b:=11658938734) (c:=11659264977) (lo:=526837424) (mid:=526851777) (hi:=526865859) (u:=14353) (v:=14082) b526_531 b531_536 c526 c536 (by decide) (by decide)
private theorem c528 : Nat.count Nat.Prime 11658775619=526844648 :=
  midpoint_count (a:=11658608640) (b:=11658775619) (c:=11658938734) (lo:=526837424) (mid:=526844648) (hi:=526851777) (u:=7224) (v:=7129) b526_528 b528_531 c526 c531 (by decide) (by decide)
private theorem c529 : Nat.count Nat.Prime 11658854400=526848120 :=
  midpoint_count (a:=11658775619) (b:=11658854400) (c:=11658938734) (lo:=526844648) (mid:=526848120) (hi:=526851777) (u:=3472) (v:=3657) CensusBounds32768At388599808.bound11658775619_11658854400 b529_531 c528 c531 (by decide) (by decide)
private theorem c530 : Nat.count Nat.Prime 11658911548=526850590 :=
  midpoint_count (a:=11658854400) (b:=11658911548) (c:=11658938734) (lo:=526848120) (mid:=526850590) (hi:=526851777) (u:=2470) (v:=1187) CensusBounds32768At388599808.bound11658854400_11658911548 CensusBounds32768At388599808.bound11658911548_11658938734 c529 c531 (by decide) (by decide)
private theorem c533 : Nat.count Nat.Prime 11658993107=526854139 :=
  midpoint_count (a:=11658938734) (b:=11658993107) (c:=11659264977) (lo:=526851777) (mid:=526854139) (hi:=526865859) (u:=2362) (v:=11720) b531_533 b533_536 c531 c536 (by decide) (by decide)
private theorem c546 : Nat.count Nat.Prime 11659960320=526895799 :=
  midpoint_count (a:=11659264977) (b:=11659960320) (c:=11660814882) (lo:=526865859) (mid:=526895799) (hi:=526932730) (u:=29940) (v:=36931) b536_546 b546_556 c536 c556 (by decide) (by decide)
private theorem c541 : Nat.count Nat.Prime 11659591239=526879929 :=
  midpoint_count (a:=11659264977) (b:=11659591239) (c:=11659960320) (lo:=526865859) (mid:=526879929) (hi:=526895799) (u:=14070) (v:=15870) b536_541 b541_546 c536 c546 (by decide) (by decide)
private theorem c538 : Nat.count Nat.Prime 11659468800=526874608 :=
  midpoint_count (a:=11659264977) (b:=11659468800) (c:=11659591239) (lo:=526865859) (mid:=526874608) (hi:=526879929) (u:=8749) (v:=5321) b536_538 b538_541 c536 c541 (by decide) (by decide)
private theorem c539 : Nat.count Nat.Prime 11659482483=526875221 :=
  midpoint_count (a:=11659468800) (b:=11659482483) (c:=11659591239) (lo:=526874608) (mid:=526875221) (hi:=526879929) (u:=613) (v:=4708) CensusBounds32768At388632576.bound11659468800_11659482483 b539_541 c538 c541 (by decide) (by decide)
private theorem c540 : Nat.count Nat.Prime 11659509671=526876396 :=
  midpoint_count (a:=11659482483) (b:=11659509671) (c:=11659591239) (lo:=526875221) (mid:=526876396) (hi:=526879929) (u:=1175) (v:=3533) CensusBounds32768At388632576.bound11659482483_11659509671 CensusBounds32768At388632576.bound11659509671_11659591239 c539 c541 (by decide) (by decide)
private theorem c543 : Nat.count Nat.Prime 11659714560=526885230 :=
  midpoint_count (a:=11659591239) (b:=11659714560) (c:=11659960320) (lo:=526879929) (mid:=526885230) (hi:=526895799) (u:=5301) (v:=10569) b541_543 b543_546 c541 c546 (by decide) (by decide)
private theorem c544 : Nat.count Nat.Prime 11659727186=526885756 :=
  midpoint_count (a:=11659714560) (b:=11659727186) (c:=11659960320) (lo:=526885230) (mid:=526885756) (hi:=526895799) (u:=526) (v:=10043) CensusBounds32768At388632576.bound11659714560_11659727186 b544_546 c543 c546 (by decide) (by decide)
private theorem c551 : Nat.count Nat.Prime 11660451840=526917056 :=
  midpoint_count (a:=11659960320) (b:=11660451840) (c:=11660814882) (lo:=526895799) (mid:=526917056) (hi:=526932730) (u:=21257) (v:=15674) b546_551 b551_556 c546 c556 (by decide) (by decide)
private theorem c548 : Nat.count Nat.Prime 11660083200=526901203 :=
  midpoint_count (a:=11659960320) (b:=11660083200) (c:=11660451840) (lo:=526895799) (mid:=526901203) (hi:=526917056) (u:=5404) (v:=15853) b546_548 b548_551 c546 c551 (by decide) (by decide)
private theorem c547 : Nat.count Nat.Prime 11660053474=526899905 :=
  midpoint_count (a:=11659960320) (b:=11660053474) (c:=11660083200) (lo:=526895799) (mid:=526899905) (hi:=526901203) (u:=4106) (v:=1298) CensusBounds32768At388665344.bound11659960320_11660053474 CensusBounds32768At388665344.bound11660053474_11660083200 c546 c548 (by decide) (by decide)
private theorem c553 : Nat.count Nat.Prime 11660697600=526927640 :=
  midpoint_count (a:=11660451840) (b:=11660697600) (c:=11660814882) (lo:=526917056) (mid:=526927640) (hi:=526932730) (u:=10584) (v:=5090) b551_553 b553_556 c551 c556 (by decide) (by decide)
private theorem c554 : Nat.count Nat.Prime 11660706103=526928000 :=
  midpoint_count (a:=11660697600) (b:=11660706103) (c:=11660814882) (lo:=526927640) (mid:=526928000) (hi:=526932730) (u:=360) (v:=4730) CensusBounds32768At388665344.bound11660697600_11660706103 b554_556 c553 c556 (by decide) (by decide)
private theorem c555 : Nat.count Nat.Prime 11660733297=526929201 :=
  midpoint_count (a:=11660706103) (b:=11660733297) (c:=11660814882) (lo:=526928000) (mid:=526929201) (hi:=526932730) (u:=1201) (v:=3529) CensusBounds32768At388665344.bound11660706103_11660733297 CensusBounds32768At388665344.bound11660733297_11660814882 c554 c556 (by decide) (by decide)
private theorem c596 : Nat.count Nat.Prime 11663888718=527065580 :=
  midpoint_count (a:=11660814882) (b:=11663888718) (c:=11666841600) (lo:=526932730) (mid:=527065580) (hi:=527192998) (u:=132850) (v:=127418) b556_596 b596_636 c556 c636 (by decide) (by decide)
private theorem c576 : Nat.count Nat.Prime 11662365198=526999884 :=
  midpoint_count (a:=11660814882) (b:=11662365198) (c:=11663888718) (lo:=526932730) (mid:=526999884) (hi:=527065580) (u:=67154) (v:=65696) b556_576 b576_596 c556 c596 (by decide) (by decide)
private theorem c566 : Nat.count Nat.Prime 11661434880=526959591 :=
  midpoint_count (a:=11660814882) (b:=11661434880) (c:=11662365198) (lo:=526932730) (mid:=526959591) (hi:=526999884) (u:=26861) (v:=40293) b556_566 b566_576 c556 c576 (by decide) (by decide)
private theorem c561 : Nat.count Nat.Prime 11661066240=526943698 :=
  midpoint_count (a:=11660814882) (b:=11661066240) (c:=11661434880) (lo:=526932730) (mid:=526943698) (hi:=526959591) (u:=10968) (v:=15893) b556_561 b561_566 c556 c566 (by decide) (by decide)
private theorem c558 : Nat.count Nat.Prime 11660869272=526935136 :=
  midpoint_count (a:=11660814882) (b:=11660869272) (c:=11661066240) (lo:=526932730) (mid:=526935136) (hi:=526943698) (u:=2406) (v:=8562) b556_558 b558_561 c556 c561 (by decide) (by decide)
private theorem c559 : Nat.count Nat.Prime 11660896467=526936321 :=
  midpoint_count (a:=11660869272) (b:=11660896467) (c:=11661066240) (lo:=526935136) (mid:=526936321) (hi:=526943698) (u:=1185) (v:=7377) CensusBounds32768At388665344.bound11660869272_11660896467 b559_561 c558 c561 (by decide) (by decide)
private theorem c563 : Nat.count Nat.Prime 11661189120=526949000 :=
  midpoint_count (a:=11661066240) (b:=11661189120) (c:=11661434880) (lo:=526943698) (mid:=526949000) (hi:=526959591) (u:=5302) (v:=10591) b561_563 b563_566 c561 c566 (by decide) (by decide)
private theorem c562 : Nat.count Nat.Prime 11661114033=526945756 :=
  midpoint_count (a:=11661066240) (b:=11661114033) (c:=11661189120) (lo:=526943698) (mid:=526945756) (hi:=526949000) (u:=2058) (v:=3244) CensusBounds32768At388698112.bound11661066240_11661114033 CensusBounds32768At388698112.bound11661114033_11661189120 c561 c563 (by decide) (by decide)
private theorem c564 : Nat.count Nat.Prime 11661277214=526952805 :=
  midpoint_count (a:=11661189120) (b:=11661277214) (c:=11661434880) (lo:=526949000) (mid:=526952805) (hi:=526959591) (u:=3805) (v:=6786) CensusBounds32768At388698112.bound11661189120_11661277214 b564_566 c563 c566 (by decide) (by decide)
private theorem c571 : Nat.count Nat.Prime 11661926400=526980876 :=
  midpoint_count (a:=11661434880) (b:=11661926400) (c:=11662365198) (lo:=526959591) (mid:=526980876) (hi:=526999884) (u:=21285) (v:=19008) b566_571 b571_576 c566 c576 (by decide) (by decide)
private theorem c568 : Nat.count Nat.Prime 11661630786=526968102 :=
  midpoint_count (a:=11661434880) (b:=11661630786) (c:=11661926400) (lo:=526959591) (mid:=526968102) (hi:=526980876) (u:=8511) (v:=12774) b566_568 b568_571 c566 c571 (by decide) (by decide)
private theorem c573 : Nat.count Nat.Prime 11662172160=526991554 :=
  midpoint_count (a:=11661926400) (b:=11662172160) (c:=11662365198) (lo:=526980876) (mid:=526991554) (hi:=526999884) (u:=10678) (v:=8330) b571_573 b573_576 c571 c576 (by decide) (by decide)
private theorem c574 : Nat.count Nat.Prime 11662201988=526992823 :=
  midpoint_count (a:=11662172160) (b:=11662201988) (c:=11662365198) (lo:=526991554) (mid:=526992823) (hi:=526999884) (u:=1269) (v:=7061) CensusBounds32768At388730880.bound11662172160_11662201988 b574_576 c573 c576 (by decide) (by decide)
private theorem c586 : Nat.count Nat.Prime 11663032320=527028788 :=
  midpoint_count (a:=11662365198) (b:=11663032320) (c:=11663888718) (lo:=526999884) (mid:=527028788) (hi:=527065580) (u:=28904) (v:=36792) b576_586 b586_596 c576 c596 (by decide) (by decide)
private theorem c581 : Nat.count Nat.Prime 11662746041=527016377 :=
  midpoint_count (a:=11662365198) (b:=11662746041) (c:=11663032320) (lo:=526999884) (mid:=527016377) (hi:=527028788) (u:=16493) (v:=12411) b576_581 b581_586 c576 c586 (by decide) (by decide)
private theorem c578 : Nat.count Nat.Prime 11662446805=527003334 :=
  midpoint_count (a:=11662365198) (b:=11662446805) (c:=11662746041) (lo:=526999884) (mid:=527003334) (hi:=527016377) (u:=3450) (v:=13043) b576_578 b578_581 c576 c581 (by decide) (by decide)
private theorem c583 : Nat.count Nat.Prime 11662909267=527023522 :=
  midpoint_count (a:=11662746041) (b:=11662909267) (c:=11663032320) (lo:=527016377) (mid:=527023522) (hi:=527028788) (u:=7145) (v:=5266) b581_583 b583_586 c581 c586 (by decide) (by decide)
private theorem c584 : Nat.count Nat.Prime 11662909440=527023527 :=
  midpoint_count (a:=11662909267) (b:=11662909440) (c:=11663032320) (lo:=527023522) (mid:=527023527) (hi:=527028788) (u:=5) (v:=5261) CensusBounds32768At388730880.bound11662909267_11662909440 b584_586 c583 c586 (by decide) (by decide)
private theorem c585 : Nat.count Nat.Prime 11663018086=527028184 :=
  midpoint_count (a:=11662909440) (b:=11663018086) (c:=11663032320) (lo:=527023527) (mid:=527028184) (hi:=527028788) (u:=4657) (v:=604) CensusBounds32768At388763648.bound11662909440_11663018086 CensusBounds32768At388763648.bound11663018086_11663032320 c584 c586 (by decide) (by decide)
private theorem c591 : Nat.count Nat.Prime 11663523840=527049951 :=
  midpoint_count (a:=11663032320) (b:=11663523840) (c:=11663888718) (lo:=527028788) (mid:=527049951) (hi:=527065580) (u:=21163) (v:=15629) b586_591 b591_596 c586 c596 (by decide) (by decide)
private theorem c588 : Nat.count Nat.Prime 11663155200=527034105 :=
  midpoint_count (a:=11663032320) (b:=11663155200) (c:=11663523840) (lo:=527028788) (mid:=527034105) (hi:=527049951) (u:=5317) (v:=15846) b586_588 b588_591 c586 c591 (by decide) (by decide)
private theorem c587 : Nat.count Nat.Prime 11663072497=527030522 :=
  midpoint_count (a:=11663032320) (b:=11663072497) (c:=11663155200) (lo:=527028788) (mid:=527030522) (hi:=527034105) (u:=1734) (v:=3583) CensusBounds32768At388763648.bound11663032320_11663072497 CensusBounds32768At388763648.bound11663072497_11663155200 c586 c588 (by decide) (by decide)
private theorem c593 : Nat.count Nat.Prime 11663646720=527055171 :=
  midpoint_count (a:=11663523840) (b:=11663646720) (c:=11663888718) (lo:=527049951) (mid:=527055171) (hi:=527065580) (u:=5220) (v:=10409) b591_593 b593_596 c591 c596 (by decide) (by decide)
private theorem c592 : Nat.count Nat.Prime 11663589423=527052787 :=
  midpoint_count (a:=11663523840) (b:=11663589423) (c:=11663646720) (lo:=527049951) (mid:=527052787) (hi:=527055171) (u:=2836) (v:=2384) CensusBounds32768At388763648.bound11663523840_11663589423 CensusBounds32768At388763648.bound11663589423_11663646720 c591 c593 (by decide) (by decide)
private theorem c594 : Nat.count Nat.Prime 11663752673=527059755 :=
  midpoint_count (a:=11663646720) (b:=11663752673) (c:=11663888718) (lo:=527055171) (mid:=527059755) (hi:=527065580) (u:=4584) (v:=5825) CensusBounds32768At388763648.bound11663646720_11663752673 b594_596 c593 c596 (by decide) (by decide)
private theorem c616 : Nat.count Nat.Prime 11665222124=527123059 :=
  midpoint_count (a:=11663888718) (b:=11665222124) (c:=11666841600) (lo:=527065580) (mid:=527123059) (hi:=527192998) (u:=57479) (v:=69939) b596_616 b616_636 c596 c636 (by decide) (by decide)
private theorem c606 : Nat.count Nat.Prime 11664506880=527092296 :=
  midpoint_count (a:=11663888718) (b:=11664506880) (c:=11665222124) (lo:=527065580) (mid:=527092296) (hi:=527123059) (u:=26716) (v:=30763) b596_606 b606_616 c596 c616 (by decide) (by decide)
private theorem c601 : Nat.count Nat.Prime 11664138240=527076395 :=
  midpoint_count (a:=11663888718) (b:=11664138240) (c:=11664506880) (lo:=527065580) (mid:=527076395) (hi:=527092296) (u:=10815) (v:=15901) b596_601 b601_606 c596 c606 (by decide) (by decide)
private theorem c598 : Nat.count Nat.Prime 11663970346=527069102 :=
  midpoint_count (a:=11663888718) (b:=11663970346) (c:=11664138240) (lo:=527065580) (mid:=527069102) (hi:=527076395) (u:=3522) (v:=7293) b596_598 b598_601 c596 c601 (by decide) (by decide)
private theorem c599 : Nat.count Nat.Prime 11664015360=527071047 :=
  midpoint_count (a:=11663970346) (b:=11664015360) (c:=11664138240) (lo:=527069102) (mid:=527071047) (hi:=527076395) (u:=1945) (v:=5348) CensusBounds32768At388796416.bound11663970346_11664015360 b599_601 c598 c601 (by decide) (by decide)
private theorem c600 : Nat.count Nat.Prime 11664079186=527073858 :=
  midpoint_count (a:=11664015360) (b:=11664079186) (c:=11664138240) (lo:=527071047) (mid:=527073858) (hi:=527076395) (u:=2811) (v:=2537) CensusBounds32768At388796416.bound11664015360_11664079186 CensusBounds32768At388796416.bound11664079186_11664138240 c599 c601 (by decide) (by decide)
private theorem c603 : Nat.count Nat.Prime 11664261120=527081670 :=
  midpoint_count (a:=11664138240) (b:=11664261120) (c:=11664506880) (lo:=527076395) (mid:=527081670) (hi:=527092296) (u:=5275) (v:=10626) b601_603 b603_606 c601 c606 (by decide) (by decide)
private theorem c602 : Nat.count Nat.Prime 11664242449=527080908 :=
  midpoint_count (a:=11664138240) (b:=11664242449) (c:=11664261120) (lo:=527076395) (mid:=527080908) (hi:=527081670) (u:=4513) (v:=762) CensusBounds32768At388796416.bound11664138240_11664242449 CensusBounds32768At388796416.bound11664242449_11664261120 c601 c603 (by decide) (by decide)
private theorem c604 : Nat.count Nat.Prime 11664384000=527087008 :=
  midpoint_count (a:=11664261120) (b:=11664384000) (c:=11664506880) (lo:=527081670) (mid:=527087008) (hi:=527092296) (u:=5338) (v:=5288) CensusBounds32768At388796416.bound11664261120_11664384000 b604_606 c603 c606 (by decide) (by decide)
private theorem c605 : Nat.count Nat.Prime 11664405717=527087950 :=
  midpoint_count (a:=11664384000) (b:=11664405717) (c:=11664506880) (lo:=527087008) (mid:=527087950) (hi:=527092296) (u:=942) (v:=4346) CensusBounds32768At388796416.bound11664384000_11664405717 CensusBounds32768At388796416.bound11664405717_11664506880 c604 c606 (by decide) (by decide)
private theorem c611 : Nat.count Nat.Prime 11664875520=527108111 :=
  midpoint_count (a:=11664506880) (b:=11664875520) (c:=11665222124) (lo:=527092296) (mid:=527108111) (hi:=527123059) (u:=15815) (v:=14948) b606_611 b611_616 c606 c616 (by decide) (by decide)
private theorem c608 : Nat.count Nat.Prime 11664705053=527100800 :=
  midpoint_count (a:=11664506880) (b:=11664705053) (c:=11664875520) (lo:=527092296) (mid:=527100800) (hi:=527108111) (u:=8504) (v:=7311) b606_608 b608_611 c606 c611 (by decide) (by decide)
private theorem c609 : Nat.count Nat.Prime 11664752640=527102860 :=
  midpoint_count (a:=11664705053) (b:=11664752640) (c:=11664875520) (lo:=527100800) (mid:=527102860) (hi:=527108111) (u:=2060) (v:=5251) CensusBounds32768At388796416.bound11664705053_11664752640 b609_611 c608 c611 (by decide) (by decide)
private theorem c610 : Nat.count Nat.Prime 11664786692=527104260 :=
  midpoint_count (a:=11664752640) (b:=11664786692) (c:=11664875520) (lo:=527102860) (mid:=527104260) (hi:=527108111) (u:=1400) (v:=3851) CensusBounds32768At388796416.bound11664752640_11664786692 CensusBounds32768At388796416.bound11664786692_11664875520 c609 c611 (by decide) (by decide)
private theorem c613 : Nat.count Nat.Prime 11664977190=527112548 :=
  midpoint_count (a:=11664875520) (b:=11664977190) (c:=11665222124) (lo:=527108111) (mid:=527112548) (hi:=527123059) (u:=4437) (v:=10511) b611_613 b613_616 c611 c616 (by decide) (by decide)
private theorem c612 : Nat.count Nat.Prime 11664895547=527108991 :=
  midpoint_count (a:=11664875520) (b:=11664895547) (c:=11664977190) (lo:=527108111) (mid:=527108991) (hi:=527112548) (u:=880) (v:=3557) CensusBounds32768At388829184.bound11664875520_11664895547 CensusBounds32768At388829184.bound11664895547_11664977190 c611 c613 (by decide) (by decide)
private theorem c626 : Nat.count Nat.Prime 11665981440=527155758 :=
  midpoint_count (a:=11665222124) (b:=11665981440) (c:=11666841600) (lo:=527123059) (mid:=527155758) (hi:=527192998) (u:=32699) (v:=37240) b616_626 b626_636 c616 c636 (by decide) (by decide)
private theorem c621 : Nat.count Nat.Prime 11665612800=527139911 :=
  midpoint_count (a:=11665222124) (b:=11665612800) (c:=11665981440) (lo:=527123059) (mid:=527139911) (hi:=527155758) (u:=16852) (v:=15847) b616_621 b621_626 c616 c626 (by decide) (by decide)
private theorem c618 : Nat.count Nat.Prime 11665367040=527129358 :=
  midpoint_count (a:=11665222124) (b:=11665367040) (c:=11665612800) (lo:=527123059) (mid:=527129358) (hi:=527139911) (u:=6299) (v:=10553) b616_618 b618_621 c616 c621 (by decide) (by decide)
private theorem c619 : Nat.count Nat.Prime 11665489920=527134672 :=
  midpoint_count (a:=11665367040) (b:=11665489920) (c:=11665612800) (lo:=527129358) (mid:=527134672) (hi:=527139911) (u:=5314) (v:=5239) CensusBounds32768At388829184.bound11665367040_11665489920 b619_621 c618 c621 (by decide) (by decide)
private theorem c620 : Nat.count Nat.Prime 11665603153=527139500 :=
  midpoint_count (a:=11665489920) (b:=11665603153) (c:=11665612800) (lo:=527134672) (mid:=527139500) (hi:=527139911) (u:=4828) (v:=411) CensusBounds32768At388829184.bound11665489920_11665603153 CensusBounds32768At388829184.bound11665603153_11665612800 c619 c621 (by decide) (by decide)
private theorem c623 : Nat.count Nat.Prime 11665848113=527150025 :=
  midpoint_count (a:=11665612800) (b:=11665848113) (c:=11665981440) (lo:=527139911) (mid:=527150025) (hi:=527155758) (u:=10114) (v:=5733) b621_623 b623_626 c621 c626 (by decide) (by decide)
private theorem c624 : Nat.count Nat.Prime 11665858560=527150464 :=
  midpoint_count (a:=11665848113) (b:=11665858560) (c:=11665981440) (lo:=527150025) (mid:=527150464) (hi:=527155758) (u:=439) (v:=5294) CensusBounds32768At388829184.bound11665848113_11665858560 b624_626 c623 c626 (by decide) (by decide)
private theorem c625 : Nat.count Nat.Prime 11665875332=527151165 :=
  midpoint_count (a:=11665858560) (b:=11665875332) (c:=11665981440) (lo:=527150464) (mid:=527151165) (hi:=527155758) (u:=701) (v:=4593) CensusBounds32768At388861952.bound11665858560_11665875332 CensusBounds32768At388861952.bound11665875332_11665981440 c624 c626 (by decide) (by decide)
private theorem c631 : Nat.count Nat.Prime 11666419728=527174716 :=
  midpoint_count (a:=11665981440) (b:=11666419728) (c:=11666841600) (lo:=527155758) (mid:=527174716) (hi:=527192998) (u:=18958) (v:=18282) b626_631 b631_636 c626 c636 (by decide) (by decide)
private theorem c628 : Nat.count Nat.Prime 11666227200=527166313 :=
  midpoint_count (a:=11665981440) (b:=11666227200) (c:=11666419728) (lo:=527155758) (mid:=527166313) (hi:=527174716) (u:=10555) (v:=8403) b626_628 b628_631 c626 c631 (by decide) (by decide)
private theorem c629 : Nat.count Nat.Prime 11666338065=527171112 :=
  midpoint_count (a:=11666227200) (b:=11666338065) (c:=11666419728) (lo:=527166313) (mid:=527171112) (hi:=527174716) (u:=4799) (v:=3604) CensusBounds32768At388861952.bound11666227200_11666338065 b629_631 c628 c631 (by decide) (by decide)
private theorem c633 : Nat.count Nat.Prime 11666595840=527182411 :=
  midpoint_count (a:=11666419728) (b:=11666595840) (c:=11666841600) (lo:=527174716) (mid:=527182411) (hi:=527192998) (u:=7695) (v:=10587) b631_633 b633_636 c631 c636 (by decide) (by decide)
private theorem c634 : Nat.count Nat.Prime 11666718720=527187725 :=
  midpoint_count (a:=11666595840) (b:=11666718720) (c:=11666841600) (lo:=527182411) (mid:=527187725) (hi:=527192998) (u:=5314) (v:=5273) CensusBounds32768At388861952.bound11666595840_11666718720 b634_636 c633 c636 (by decide) (by decide)
private theorem c635 : Nat.count Nat.Prime 11666746390=527188920 :=
  midpoint_count (a:=11666718720) (b:=11666746390) (c:=11666841600) (lo:=527187725) (mid:=527188920) (hi:=527192998) (u:=1195) (v:=4078) CensusBounds32768At388861952.bound11666718720_11666746390 CensusBounds32768At388861952.bound11666746390_11666841600 c634 c636 (by decide) (by decide)
theorem rank860609 : (11619678622:ℕ).primeCounting=525157731 := c1
theorem rank860599 : (11619813641:ℕ).primeCounting=525163542 := c3
theorem rank860593 : (11619894654:ℕ).primeCounting=525167013 := c4
theorem rank860581 : (11620056682:ℕ).primeCounting=525173982 := c7
theorem rank860579 : (11620083687:ℕ).primeCounting=525175172 := c8
theorem rank860569 : (11620218715:ℕ).primeCounting=525180953 := c10
theorem rank860543 : (11620569803:ℕ).primeCounting=525196073 := c14
theorem rank860533 : (11620704842:ℕ).primeCounting=525202019 := c16
theorem rank860513 : (11620974930:ℕ).primeCounting=525213559 := c19
theorem rank860507 : (11621055958:ℕ).primeCounting=525217119 := c21
theorem rank860501 : (11621136988:ℕ).primeCounting=525220605 := c23
theorem rank860479 : (11621434108:ℕ).primeCounting=525233414 := c26
theorem rank860441 : (11621947350:ℕ).primeCounting=525255556 := c31
theorem rank860423 : (11622190480:ℕ).primeCounting=525266036 := c34
theorem rank860417 : (11622271526:ℕ).primeCounting=525269532 := c36
theorem rank860413 : (11622325557:ℕ).primeCounting=525271829 := c37
theorem rank860399 : (11622514670:ℕ).primeCounting=525280094 := c40
theorem rank860393 : (11622595720:ℕ).primeCounting=525283602 := c41
theorem rank860383 : (11622730807:ℕ).primeCounting=525289466 := c44
theorem rank860381 : (11622757824:ℕ).primeCounting=525290639 := c45
theorem rank860369 : (11622919933:ℕ).primeCounting=525297585 := c47
theorem rank860357 : (11623082046:ℕ).primeCounting=525304534 := c49
theorem rank860351 : (11623163104:ℕ).primeCounting=525308018 := c51
theorem rank860341 : (11623298203:ℕ).primeCounting=525313903 := c53
theorem rank860333 : (11623406285:ℕ).primeCounting=525318610 := c55
theorem rank860323 : (11623541390:ℕ).primeCounting=525324367 := c57
theorem rank860317 : (11623622455:ℕ).primeCounting=525327921 := c59
theorem rank860311 : (11623703521:ℕ).primeCounting=525331406 := c60
theorem rank860309 : (11623730543:ℕ).primeCounting=525332601 := c62
theorem rank860297 : (11623892678:ℕ).primeCounting=525339626 := c64
theorem rank860291 : (11623973748:ℕ).primeCounting=525343132 := c66
theorem rank860267 : (11624298037:ℕ).primeCounting=525357235 := c69
theorem rank860257 : (11624433163:ℕ).primeCounting=525363108 := c71
theorem rank860239 : (11624676398:ℕ).primeCounting=525373551 := c74
theorem rank860143 : (11625973820:ℕ).primeCounting=525429482 := c86
theorem rank860117 : (11626325255:ℕ).primeCounting=525444543 := c90
theorem rank860113 : (11626379324:ℕ).primeCounting=525446890 := c91
theorem rank860107 : (11626460428:ℕ).primeCounting=525450350 := c93
theorem rank860089 : (11626703748:ℕ).primeCounting=525460822 := c96
theorem rank860087 : (11626730784:ℕ).primeCounting=525461987 := c97
theorem rank860077 : (11626865966:ℕ).primeCounting=525467783 := c99
theorem rank860071 : (11626947077:ℕ).primeCounting=525471323 := c101
theorem rank860063 : (11627055227:ℕ).primeCounting=525476011 := c103
theorem rank860059 : (11627109302:ℕ).primeCounting=525478326 := c104
theorem rank860051 : (11627217455:ℕ).primeCounting=525482998 := c106
theorem rank860029 : (11627514886:ℕ).primeCounting=525495689 := c109
theorem rank860011 : (11627758249:ℕ).primeCounting=525506206 := c112
theorem rank860009 : (11627785290:ℕ).primeCounting=525507380 := c114
theorem rank859987 : (11628082750:ℕ).primeCounting=525520284 := c117
theorem rank859981 : (11628163878:ℕ).primeCounting=525523730 := c119
theorem rank859973 : (11628272050:ℕ).primeCounting=525528436 := c121
theorem rank859939 : (11628731805:ℕ).primeCounting=525548361 := c125
theorem rank859933 : (11628812942:ℕ).primeCounting=525551862 := c127
theorem rank859927 : (11628894080:ℕ).primeCounting=525555492 := c129
theorem rank859919 : (11629002266:ℕ).primeCounting=525560058 := c131
theorem rank859913 : (11629083407:ℕ).primeCounting=525563534 := c132
theorem rank859891 : (11629380933:ℕ).primeCounting=525576299 := c136
theorem rank859861 : (11629786674:ℕ).primeCounting=525593908 := c140
theorem rank859853 : (11629894877:ℕ).primeCounting=525598566 := c142
theorem rank859849 : (11629948979:ℕ).primeCounting=525600884 := c143
theorem rank859841 : (11630057184:ℕ).primeCounting=525605609 := c145
theorem rank859823 : (11630300654:ℕ).primeCounting=525616189 := c148
theorem rank859801 : (11630598243:ℕ).primeCounting=525629010 := c152
theorem rank859799 : (11630625297:ℕ).primeCounting=525630204 := c153
theorem rank859787 : (11630787625:ℕ).primeCounting=525637198 := c155
theorem rank859783 : (11630841735:ℕ).primeCounting=525639550 := c157
theorem rank859751 : (11631274636:ℕ).primeCounting=525658081 := c161
theorem rank859709 : (11631842867:ℕ).primeCounting=525682724 := c167
theorem rank859697 : (11632005229:ℕ).primeCounting=525689836 := c169
theorem rank859681 : (11632221719:ℕ).primeCounting=525699170 := c172
theorem rank859679 : (11632248781:ℕ).primeCounting=525700305 := c173
theorem rank859669 : (11632384092:ℕ).primeCounting=525706164 := c175
theorem rank859667 : (11632411154:ℕ).primeCounting=525707341 := c176
theorem rank859657 : (11632546469:ℕ).primeCounting=525713145 := c178
theorem rank859633 : (11632871236:ℕ).primeCounting=525727078 := c182
theorem rank859619 : (11633060693:ℕ).primeCounting=525735243 := c185
theorem rank859609 : (11633196022:ℕ).primeCounting=525741146 := c187
theorem rank859603 : (11633277222:ℕ).primeCounting=525744582 := c188
theorem rank859601 : (11633304288:ℕ).primeCounting=525745749 := c190
theorem rank859577 : (11633629098:ℕ).primeCounting=525759767 := c193
theorem rank859567 : (11633764441:ℕ).primeCounting=525765603 := c195
theorem rank859561 : (11633845649:ℕ).primeCounting=525769099 := c197
theorem rank859559 : (11633872718:ℕ).primeCounting=525770285 := c198
theorem rank859553 : (11633953927:ℕ).primeCounting=525773779 := c200
theorem rank859513 : (11634495347:ℕ).primeCounting=525797182 := c205
theorem rank859493 : (11634766077:ℕ).primeCounting=525808834 := c208
theorem rank859477 : (11634982669:ℕ).primeCounting=525818181 := c211
theorem rank859459 : (11635226345:ℕ).primeCounting=525828745 := c214
theorem rank859447 : (11635388802:ℕ).primeCounting=525835719 := c217
theorem rank859433 : (11635578340:ℕ).primeCounting=525843862 := c219
theorem rank859423 : (11635713728:ℕ).primeCounting=525849718 := c221
theorem rank859393 : (11636119912:ℕ).primeCounting=525867335 := c225
theorem rank859381 : (11636282393:ℕ).primeCounting=525874374 := c228
theorem rank859373 : (11636390717:ℕ).primeCounting=525879024 := c230
theorem rank859363 : (11636526124:ℕ).primeCounting=525884833 := c232
theorem rank859361 : (11636553206:ℕ).primeCounting=525885988 := c233
theorem rank859321 : (11637094869:ℕ).primeCounting=525909301 := c238
theorem rank859297 : (11637419890:ℕ).primeCounting=525923219 := c242
theorem rank859279 : (11637663669:ℕ).primeCounting=525933729 := c245
theorem rank859277 : (11637690756:ℕ).primeCounting=525934882 := c246
theorem rank859273 : (11637744930:ℕ).primeCounting=525937159 := c248
theorem rank859267 : (11637826193:ℕ).primeCounting=525940619 := c249
theorem rank859259 : (11637934545:ℕ).primeCounting=525945390 := c251
theorem rank859249 : (11638069989:ℕ).primeCounting=525951243 := c253
theorem rank859223 : (11638422155:ℕ).primeCounting=525966306 := c257
theorem rank859213 : (11638557610:ℕ).primeCounting=525972066 := c259
theorem rank859189 : (11638882713:ℕ).primeCounting=525986178 := c263
theorem rank859181 : (11638991085:ℕ).primeCounting=525990888 := c265
theorem rank859121 : (11639803939:ℕ).primeCounting=526025744 := c272
theorem rank859109 : (11639966523:ℕ).primeCounting=526032827 := c275
theorem rank859093 : (11640183309:ℕ).primeCounting=526042236 := c278
theorem rank859091 : (11640210408:ℕ).primeCounting=526043334 := c279
theorem rank859081 : (11640345904:ℕ).primeCounting=526049242 := c281
theorem rank859057 : (11640671107:ℕ).primeCounting=526063189 := c285
theorem rank859051 : (11640752411:ℕ).primeCounting=526066602 := c286
theorem rank859049 : (11640779513:ℕ).primeCounting=526067751 := c287
theorem rank859037 : (11640942124:ℕ).primeCounting=526074767 := c290
theorem rank859031 : (11641023432:ℕ).primeCounting=526078348 := c291
theorem rank859003 : (11641402882:ℕ).primeCounting=526094871 := c295
theorem rank858997 : (11641484196:ℕ).primeCounting=526098428 := c297
theorem rank858989 : (11641592616:ℕ).primeCounting=526103156 := c299
theorem rank858961 : (11641972103:ℕ).primeCounting=526119549 := c303
theorem rank858953 : (11642080532:ℕ).primeCounting=526124229 := c305
theorem rank858943 : (11642216072:ℕ).primeCounting=526130097 := c307
theorem rank858931 : (11642378724:ℕ).primeCounting=526137092 := c309
theorem rank858919 : (11642541380:ℕ).primeCounting=526144103 := c312
theorem rank858911 : (11642649820:ℕ).primeCounting=526148816 := c314
theorem rank858899 : (11642812484:ℕ).primeCounting=526155823 := c316
theorem rank858883 : (11643029376:ℕ).primeCounting=526165221 := c319
theorem rank858877 : (11643110713:ℕ).primeCounting=526168725 := c320
theorem rank858859 : (11643354729:ℕ).primeCounting=526179198 := c323
theorem rank858841 : (11643598756:ℕ).primeCounting=526189746 := c326
theorem rank858833 : (11643707216:ℕ).primeCounting=526194450 := c328
theorem rank858821 : (11643869910:ℕ).primeCounting=526201466 := c331
theorem rank858817 : (11643924142:ℕ).primeCounting=526203813 := c332
theorem rank858787 : (11644330899:ℕ).primeCounting=526221244 := c336
theorem rank858769 : (11644574967:ℕ).primeCounting=526231711 := c339
theorem rank858763 : (11644656325:ℕ).primeCounting=526235200 := c341
theorem rank858757 : (11644737684:ℕ).primeCounting=526238723 := c343
theorem rank858749 : (11644846165:ℕ).primeCounting=526243362 := c345
theorem rank858713 : (11645334355:ℕ).primeCounting=526264319 := c349
theorem rank858709 : (11645388600:ℕ).primeCounting=526266663 := c351
theorem rank858707 : (11645415723:ℕ).primeCounting=526267800 := c352
theorem rank858701 : (11645497093:ℕ).primeCounting=526271287 := c354
theorem rank858691 : (11645632713:ℕ).primeCounting=526277073 := c356
theorem rank858673 : (11645876835:ℕ).primeCounting=526287654 := c359
theorem rank858631 : (11646446494:ℕ).primeCounting=526312209 := c365
theorem rank858623 : (11646555007:ℕ).primeCounting=526316916 := c366
theorem rank858589 : (11647016209:ℕ).primeCounting=526336753 := c371
theorem rank858577 : (11647178995:ℕ).primeCounting=526343722 := c373
theorem rank858563 : (11647368917:ℕ).primeCounting=526351935 := c376
theorem rank858527 : (11647857318:ℕ).primeCounting=526373048 := c381
theorem rank858503 : (11648182941:ℕ).primeCounting=526387189 := c385
theorem rank858497 : (11648264350:ℕ).primeCounting=526390747 := c386
theorem rank858479 : (11648508583:ℕ).primeCounting=526401350 := c389
theorem rank858467 : (11648671410:ℕ).primeCounting=526408370 := c392
theorem rank858463 : (11648725687:ℕ).primeCounting=526410687 := c393
theorem rank858457 : (11648807103:ℕ).primeCounting=526414137 := c395
theorem rank858433 : (11649132780:ℕ).primeCounting=526428290 := c398
theorem rank858427 : (11649214202:ℕ).primeCounting=526431812 := c400
theorem rank858397 : (11649621329:ℕ).primeCounting=526449335 := c404
theorem rank858373 : (11649947050:ℕ).primeCounting=526463384 := c408
theorem rank858317 : (11650707139:ℕ).primeCounting=526496358 := c415
theorem rank858311 : (11650788583:ℕ).primeCounting=526499878 := c417
theorem rank858307 : (11650842880:ℕ).primeCounting=526502240 := c418
theorem rank858301 : (11650924326:ℕ).primeCounting=526505669 := c420
theorem rank858293 : (11651032922:ℕ).primeCounting=526510354 := c422
theorem rank858281 : (11651195820:ℕ).primeCounting=526517419 := c424
theorem rank858269 : (11651358723:ℕ).primeCounting=526524324 := c427
theorem rank858259 : (11651494478:ℕ).primeCounting=526530180 := c429
theorem rank858251 : (11651603085:ℕ).primeCounting=526534929 := c430
theorem rank858241 : (11651738847:ℕ).primeCounting=526540818 := c433
theorem rank858239 : (11651765999:ℕ).primeCounting=526541984 := c434
theorem rank858233 : (11651847458:ℕ).primeCounting=526545457 := c435
theorem rank858223 : (11651983225:ℕ).primeCounting=526551363 := c438
theorem rank858217 : (11652064687:ℕ).primeCounting=526554866 := c439
theorem rank858167 : (11652743580:ℕ).primeCounting=526584149 := c446
theorem rank858161 : (11652825052:ℕ).primeCounting=526587709 := c447
theorem rank858149 : (11652988000:ℕ).primeCounting=526594730 := c450
theorem rank858127 : (11653286751:ℕ).primeCounting=526607635 := c453
theorem rank858113 : (11653476873:ℕ).primeCounting=526615840 := c456
theorem rank858103 : (11653612678:ℕ).primeCounting=526621665 := c458
theorem rank858101 : (11653639839:ℕ).primeCounting=526622846 := c459
theorem rank858083 : (11653884297:ℕ).primeCounting=526633311 := c462
theorem rank858073 : (11654020112:ℕ).primeCounting=526639188 := c464
theorem rank858043 : (11654427575:ℕ).primeCounting=526656773 := c468
theorem rank858029 : (11654617734:ℕ).primeCounting=526665098 := c471
theorem rank858001 : (11654998071:ℕ).primeCounting=526681380 := c475
theorem rank857981 : (11655269755:ℕ).primeCounting=526693167 := c478
theorem rank857977 : (11655324093:ℕ).primeCounting=526695527 := c480
theorem rank857963 : (11655514282:ℕ).primeCounting=526703749 := c482
theorem rank857959 : (11655568622:ℕ).primeCounting=526706111 := c484
theorem rank857957 : (11655595793:ℕ).primeCounting=526707286 := c485
theorem rank857953 : (11655650134:ℕ).primeCounting=526709606 := c486
theorem rank857951 : (11655677305:ℕ).primeCounting=526710791 := c488
theorem rank857929 : (11655976193:ℕ).primeCounting=526723677 := c491
theorem rank857903 : (11656329445:ℕ).primeCounting=526738849 := c495
theorem rank857897 : (11656410967:ℕ).primeCounting=526742352 := c497
theorem rank857873 : (11656737069:ℕ).primeCounting=526756407 := c500
theorem rank857867 : (11656818597:ℕ).primeCounting=526759941 := c502
theorem rank857851 : (11657036012:ℕ).primeCounting=526769279 := c505
theorem rank857839 : (11657199078:ℕ).primeCounting=526776330 := c507
theorem rank857827 : (11657362148:ℕ).primeCounting=526783326 := c509
theorem rank857821 : (11657443685:ℕ).primeCounting=526786850 := c511
theorem rank857809 : (11657606763:ℕ).primeCounting=526793986 := c513
theorem rank857749 : (11658422219:ℕ).primeCounting=526829445 := c521
theorem rank857743 : (11658503770:ℕ).primeCounting=526832908 := c523
theorem rank857741 : (11658530955:ℕ).primeCounting=526834046 := c524
theorem rank857737 : (11658585323:ℕ).primeCounting=526836426 := c525
theorem rank857723 : (11658775618:ℕ).primeCounting=526844648 := c528
theorem rank857713 : (11658911547:ℕ).primeCounting=526850590 := c530
theorem rank857711 : (11658938733:ℕ).primeCounting=526851777 := c531
theorem rank857707 : (11658993106:ℕ).primeCounting=526854139 := c533
theorem rank857687 : (11659264976:ℕ).primeCounting=526865859 := c536
theorem rank857671 : (11659482482:ℕ).primeCounting=526875221 := c539
theorem rank857669 : (11659509670:ℕ).primeCounting=526876396 := c540
theorem rank857663 : (11659591238:ℕ).primeCounting=526879929 := c541
theorem rank857653 : (11659727185:ℕ).primeCounting=526885756 := c544
theorem rank857629 : (11660053473:ℕ).primeCounting=526899905 := c547
theorem rank857581 : (11660706102:ℕ).primeCounting=526928000 := c554
theorem rank857579 : (11660733296:ℕ).primeCounting=526929201 := c555
theorem rank857573 : (11660814881:ℕ).primeCounting=526932730 := c556
theorem rank857569 : (11660869271:ℕ).primeCounting=526935136 := c558
theorem rank857567 : (11660896466:ℕ).primeCounting=526936321 := c559
theorem rank857551 : (11661114032:ℕ).primeCounting=526945756 := c562
theorem rank857539 : (11661277213:ℕ).primeCounting=526952805 := c564
theorem rank857513 : (11661630785:ℕ).primeCounting=526968102 := c568
theorem rank857471 : (11662201987:ℕ).primeCounting=526992823 := c574
theorem rank857459 : (11662365197:ℕ).primeCounting=526999884 := c576
theorem rank857453 : (11662446804:ℕ).primeCounting=527003334 := c578
theorem rank857431 : (11662746040:ℕ).primeCounting=527016377 := c581
theorem rank857419 : (11662909266:ℕ).primeCounting=527023522 := c583
theorem rank857411 : (11663018085:ℕ).primeCounting=527028184 := c585
theorem rank857407 : (11663072496:ℕ).primeCounting=527030522 := c587
theorem rank857369 : (11663589422:ℕ).primeCounting=527052787 := c592
theorem rank857357 : (11663752672:ℕ).primeCounting=527059755 := c594
theorem rank857347 : (11663888717:ℕ).primeCounting=527065580 := c596
theorem rank857341 : (11663970345:ℕ).primeCounting=527069102 := c598
theorem rank857333 : (11664079185:ℕ).primeCounting=527073858 := c600
theorem rank857321 : (11664242448:ℕ).primeCounting=527080908 := c602
theorem rank857309 : (11664405716:ℕ).primeCounting=527087950 := c605
theorem rank857287 : (11664705052:ℕ).primeCounting=527100800 := c608
theorem rank857281 : (11664786691:ℕ).primeCounting=527104260 := c610
theorem rank857273 : (11664895546:ℕ).primeCounting=527108991 := c612
theorem rank857267 : (11664977189:ℕ).primeCounting=527112548 := c613
theorem rank857249 : (11665222123:ℕ).primeCounting=527123059 := c616
theorem rank857221 : (11665603152:ℕ).primeCounting=527139500 := c620
theorem rank857203 : (11665848112:ℕ).primeCounting=527150025 := c623
theorem rank857201 : (11665875331:ℕ).primeCounting=527151165 := c625
theorem rank857167 : (11666338064:ℕ).primeCounting=527171112 := c629
theorem rank857161 : (11666419727:ℕ).primeCounting=527174716 := c631
theorem rank857137 : (11666746389:ℕ).primeCounting=527188920 := c635
end ConfirmedCensus11619655680To11666841600
#print axioms ConfirmedCensus11619655680To11666841600.rank857137
