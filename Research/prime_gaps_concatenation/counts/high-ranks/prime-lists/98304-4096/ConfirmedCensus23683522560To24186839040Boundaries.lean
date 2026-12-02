module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23683522560To24186839040Bounds0
import ConfirmedCensus23683522560To24186839040Bounds1
import ConfirmedCensus23683522560To24186839040Bounds10
import ConfirmedCensus23683522560To24186839040Bounds11
import ConfirmedCensus23683522560To24186839040Bounds12
import ConfirmedCensus23683522560To24186839040Bounds13
import ConfirmedCensus23683522560To24186839040Bounds14
import ConfirmedCensus23683522560To24186839040Bounds15
import ConfirmedCensus23683522560To24186839040Bounds16
import ConfirmedCensus23683522560To24186839040Bounds17
import ConfirmedCensus23683522560To24186839040Bounds18
import ConfirmedCensus23683522560To24186839040Bounds19
import ConfirmedCensus23683522560To24186839040Bounds2
import ConfirmedCensus23683522560To24186839040Bounds20
import ConfirmedCensus23683522560To24186839040Bounds21
import ConfirmedCensus23683522560To24186839040Bounds22
import ConfirmedCensus23683522560To24186839040Bounds23
import ConfirmedCensus23683522560To24186839040Bounds24
import ConfirmedCensus23683522560To24186839040Bounds25
import ConfirmedCensus23683522560To24186839040Bounds26
import ConfirmedCensus23683522560To24186839040Bounds27
import ConfirmedCensus23683522560To24186839040Bounds28
import ConfirmedCensus23683522560To24186839040Bounds29
import ConfirmedCensus23683522560To24186839040Bounds3
import ConfirmedCensus23683522560To24186839040Bounds30
import ConfirmedCensus23683522560To24186839040Bounds31
import ConfirmedCensus23683522560To24186839040Bounds32
import ConfirmedCensus23683522560To24186839040Bounds33
import ConfirmedCensus23683522560To24186839040Bounds34
import ConfirmedCensus23683522560To24186839040Bounds35
import ConfirmedCensus23683522560To24186839040Bounds36
import ConfirmedCensus23683522560To24186839040Bounds37
import ConfirmedCensus23683522560To24186839040Bounds38
import ConfirmedCensus23683522560To24186839040Bounds39
import ConfirmedCensus23683522560To24186839040Bounds4
import ConfirmedCensus23683522560To24186839040Bounds40
import ConfirmedCensus23683522560To24186839040Bounds41
import ConfirmedCensus23683522560To24186839040Bounds42
import ConfirmedCensus23683522560To24186839040Bounds43
import ConfirmedCensus23683522560To24186839040Bounds44
import ConfirmedCensus23683522560To24186839040Bounds45
import ConfirmedCensus23683522560To24186839040Bounds46
import ConfirmedCensus23683522560To24186839040Bounds47
import ConfirmedCensus23683522560To24186839040Bounds48
import ConfirmedCensus23683522560To24186839040Bounds49
import ConfirmedCensus23683522560To24186839040Bounds5
import ConfirmedCensus23683522560To24186839040Bounds50
import ConfirmedCensus23683522560To24186839040Bounds51
import ConfirmedCensus23683522560To24186839040Bounds52
import ConfirmedCensus23683522560To24186839040Bounds53
import ConfirmedCensus23683522560To24186839040Bounds54
import ConfirmedCensus23683522560To24186839040Bounds55
import ConfirmedCensus23683522560To24186839040Bounds56
import ConfirmedCensus23683522560To24186839040Bounds57
import ConfirmedCensus23683522560To24186839040Bounds58
import ConfirmedCensus23683522560To24186839040Bounds59
import ConfirmedCensus23683522560To24186839040Bounds6
import ConfirmedCensus23683522560To24186839040Bounds60
import ConfirmedCensus23683522560To24186839040Bounds61
import ConfirmedCensus23683522560To24186839040Bounds62
import ConfirmedCensus23683522560To24186839040Bounds63
import ConfirmedCensus23683522560To24186839040Bounds64
import ConfirmedCensus23683522560To24186839040Bounds65
import ConfirmedCensus23683522560To24186839040Bounds66
import ConfirmedCensus23683522560To24186839040Bounds67
import ConfirmedCensus23683522560To24186839040Bounds68
import ConfirmedCensus23683522560To24186839040Bounds69
import ConfirmedCensus23683522560To24186839040Bounds7
import ConfirmedCensus23683522560To24186839040Bounds70
import ConfirmedCensus23683522560To24186839040Bounds71
import ConfirmedCensus23683522560To24186839040Bounds72
import ConfirmedCensus23683522560To24186839040Bounds73
import ConfirmedCensus23683522560To24186839040Bounds74
import ConfirmedCensus23683522560To24186839040Bounds8
import ConfirmedCensus23683522560To24186839040Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23683522560To24186839040
theorem b0_128 : Nat.count Nat.Prime 23683522560+555433 ≤ Nat.count Nat.Prime 23696793600 :=
  join_positive_delta (a:=23683522560) (b:=23690403840) (c:=23696793600) (u:=288041) (v:=267392) (w:=555433) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 23683522560+848317 ≤ Nat.count Nat.Prime 23703797760 :=
  join_positive_delta (a:=23683522560) (b:=23696793600) (c:=23703797760) (u:=555433) (v:=292884) (w:=848317) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 23703797760+561167 ≤ Nat.count Nat.Prime 23717191680 :=
  join_positive_delta (a:=23703797760) (b:=23711047680) (c:=23717191680) (u:=303705) (v:=257462) (w:=561167) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 23683522560+1409484 ≤ Nat.count Nat.Prime 23717191680 :=
  join_positive_delta (a:=23683522560) (b:=23703797760) (c:=23717191680) (u:=848317) (v:=561167) (w:=1409484) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 23717191680+565824 ≤ Nat.count Nat.Prime 23730708480 :=
  join_positive_delta (a:=23717191680) (b:=23724318720) (c:=23730708480) (u:=298238) (v:=267586) (w:=565824) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 23717191680+852910 ≤ Nat.count Nat.Prime 23737576346 :=
  join_positive_delta (a:=23717191680) (b:=23730708480) (c:=23737576346) (u:=565824) (v:=287086) (w:=852910) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 23737576346+565844 ≤ Nat.count Nat.Prime 23751106560 :=
  join_positive_delta (a:=23737576346) (b:=23744471040) (c:=23751106560) (u:=288402) (v:=277442) (w:=565844) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 23717191680+1418754 ≤ Nat.count Nat.Prime 23751106560 :=
  join_positive_delta (a:=23717191680) (b:=23737576346) (c:=23751106560) (u:=852910) (v:=565844) (w:=1418754) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 23683522560+2828238 ≤ Nat.count Nat.Prime 23751106560 :=
  join_positive_delta (a:=23683522560) (b:=23717191680) (c:=23751106560) (u:=1409484) (v:=1418754) (w:=2828238) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 23751106560+565931 ≤ Nat.count Nat.Prime 23764623360 :=
  join_positive_delta (a:=23751106560) (b:=23757864960) (c:=23764623360) (u:=283049) (v:=282882) (w:=565931) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 23751106560+843189 ≤ Nat.count Nat.Prime 23771258880 :=
  join_positive_delta (a:=23751106560) (b:=23764623360) (c:=23771258880) (u:=565931) (v:=277258) (w:=843189) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 23771258880+576077 ≤ Nat.count Nat.Prime 23785021440 :=
  join_positive_delta (a:=23771258880) (b:=23778263040) (c:=23785021440) (u:=292696) (v:=283381) (w:=576077) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 23751106560+1419266 ≤ Nat.count Nat.Prime 23785021440 :=
  join_positive_delta (a:=23751106560) (b:=23771258880) (c:=23785021440) (u:=843189) (v:=576077) (w:=1419266) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 23785021440+544628 ≤ Nat.count Nat.Prime 23798046720 :=
  join_positive_delta (a:=23785021440) (b:=23791453635) (c:=23798046720) (u:=268931) (v:=275697) (w:=544628) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 23798046720+586202 ≤ Nat.count Nat.Prime 23812055040 :=
  join_positive_delta (a:=23798046720) (b:=23805173760) (c:=23812055040) (u:=298195) (v:=288007) (w:=586202) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 23785021440+1130830 ≤ Nat.count Nat.Prime 23812055040 :=
  join_positive_delta (a:=23785021440) (b:=23798046720) (c:=23812055040) (u:=544628) (v:=586202) (w:=1130830) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 23751106560+2550096 ≤ Nat.count Nat.Prime 23812055040 :=
  join_positive_delta (a:=23751106560) (b:=23785021440) (c:=23812055040) (u:=1419266) (v:=1130830) (w:=2550096) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 23683522560+5378334 ≤ Nat.count Nat.Prime 23812055040 :=
  join_positive_delta (a:=23683522560) (b:=23751106560) (c:=23812055040) (u:=2828238) (v:=2550096) (w:=5378334) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 23812055040+570998 ≤ Nat.count Nat.Prime 23825694720 :=
  join_positive_delta (a:=23812055040) (b:=23819059200) (c:=23825694720) (u:=293334) (v:=277664) (w:=570998) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 23812055040+851388 ≤ Nat.count Nat.Prime 23832391557 :=
  join_positive_delta (a:=23812055040) (b:=23825694720) (c:=23832391557) (u:=570998) (v:=280390) (w:=851388) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 23832391557+543019 ≤ Nat.count Nat.Prime 23845355520 :=
  join_positive_delta (a:=23832391557) (b:=23838868322) (c:=23845355520) (u:=271120) (v:=271899) (w:=543019) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 23812055040+1394407 ≤ Nat.count Nat.Prime 23845355520 :=
  join_positive_delta (a:=23812055040) (b:=23832391557) (c:=23845355520) (u:=851388) (v:=543019) (w:=1394407) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 23845355520+565708 ≤ Nat.count Nat.Prime 23858872320 :=
  join_positive_delta (a:=23845355520) (b:=23852173768) (c:=23858872320) (u:=285659) (v:=280049) (w:=565708) b1536_1600 b1600_1664 (by decide)
theorem b1536_1728 : Nat.count Nat.Prime 23845355520+864311 ≤ Nat.count Nat.Prime 23865999360 :=
  join_positive_delta (a:=23845355520) (b:=23858872320) (c:=23865999360) (u:=565708) (v:=298603) (w:=864311) b1536_1664 b1664_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 23865999360+531855 ≤ Nat.count Nat.Prime 23878715230 :=
  join_positive_delta (a:=23865999360) (b:=23872634880) (c:=23878715230) (u:=277312) (v:=254543) (w:=531855) b1728_1792 b1792_1856 (by decide)
theorem b1536_1856 : Nat.count Nat.Prime 23845355520+1396166 ≤ Nat.count Nat.Prime 23878715230 :=
  join_positive_delta (a:=23845355520) (b:=23865999360) (c:=23878715230) (u:=864311) (v:=531855) (w:=1396166) b1536_1728 b1728_1856 (by decide)
theorem b1216_1856 : Nat.count Nat.Prime 23812055040+2790573 ≤ Nat.count Nat.Prime 23878715230 :=
  join_positive_delta (a:=23812055040) (b:=23845355520) (c:=23878715230) (u:=1394407) (v:=1396166) (w:=2790573) b1216_1536 b1536_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 23878715230+568410 ≤ Nat.count Nat.Prime 23892295680 :=
  join_positive_delta (a:=23878715230) (b:=23885537280) (c:=23892295680) (u:=285173) (v:=283237) (w:=568410) b1856_1920 b1920_1984 (by decide)
theorem b1856_2048 : Nat.count Nat.Prime 23878715230+861527 ≤ Nat.count Nat.Prime 23899299840 :=
  join_positive_delta (a:=23878715230) (b:=23892295680) (c:=23899299840) (u:=568410) (v:=293117) (w:=861527) b1856_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 23899299840+558118 ≤ Nat.count Nat.Prime 23912632805 :=
  join_positive_delta (a:=23899299840) (b:=23905812480) (c:=23912632805) (u:=272534) (v:=285584) (w:=558118) b2048_2112 b2112_2176 (by decide)
theorem b1856_2176 : Nat.count Nat.Prime 23878715230+1419645 ≤ Nat.count Nat.Prime 23912632805 :=
  join_positive_delta (a:=23878715230) (b:=23899299840) (c:=23912632805) (u:=861527) (v:=558118) (w:=1419645) b1856_2048 b2048_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 23912632805+552382 ≤ Nat.count Nat.Prime 23925841920 :=
  join_positive_delta (a:=23912632805) (b:=23919329280) (c:=23925841920) (u:=279472) (v:=272910) (w:=552382) b2176_2240 b2240_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 23925841920+554568 ≤ Nat.count Nat.Prime 23939112960 :=
  join_positive_delta (a:=23925841920) (b:=23932600320) (c:=23939112960) (u:=282378) (v:=272190) (w:=554568) b2304_2368 b2368_2432 (by decide)
theorem b2176_2432 : Nat.count Nat.Prime 23912632805+1106950 ≤ Nat.count Nat.Prime 23939112960 :=
  join_positive_delta (a:=23912632805) (b:=23925841920) (c:=23939112960) (u:=552382) (v:=554568) (w:=1106950) b2176_2304 b2304_2432 (by decide)
theorem b1856_2432 : Nat.count Nat.Prime 23878715230+2526595 ≤ Nat.count Nat.Prime 23939112960 :=
  join_positive_delta (a:=23878715230) (b:=23912632805) (c:=23939112960) (u:=1419645) (v:=1106950) (w:=2526595) b1856_2176 b2176_2432 (by decide)
theorem b1216_2432 : Nat.count Nat.Prime 23812055040+5317168 ≤ Nat.count Nat.Prime 23939112960 :=
  join_positive_delta (a:=23812055040) (b:=23878715230) (c:=23939112960) (u:=2790573) (v:=2526595) (w:=5317168) b1216_1856 b1856_2432 (by decide)
theorem b0_2432 : Nat.count Nat.Prime 23683522560+10695502 ≤ Nat.count Nat.Prime 23939112960 :=
  join_positive_delta (a:=23683522560) (b:=23812055040) (c:=23939112960) (u:=5378334) (v:=5317168) (w:=10695502) b0_1216 b1216_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 23939112960+560975 ≤ Nat.count Nat.Prime 23952506880 :=
  join_positive_delta (a:=23939112960) (b:=23945871360) (c:=23952506880) (u:=283150) (v:=277825) (w:=560975) b2432_2496 b2496_2560 (by decide)
theorem b2432_2624 : Nat.count Nat.Prime 23939112960+844138 ≤ Nat.count Nat.Prime 23959265280 :=
  join_positive_delta (a:=23939112960) (b:=23952506880) (c:=23959265280) (u:=560975) (v:=283163) (w:=844138) b2432_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 23959265280+560020 ≤ Nat.count Nat.Prime 23972659200 :=
  join_positive_delta (a:=23959265280) (b:=23966146560) (c:=23972659200) (u:=287396) (v:=272624) (w:=560020) b2624_2688 b2688_2752 (by decide)
theorem b2432_2752 : Nat.count Nat.Prime 23939112960+1404158 ≤ Nat.count Nat.Prime 23972659200 :=
  join_positive_delta (a:=23939112960) (b:=23959265280) (c:=23972659200) (u:=844138) (v:=560020) (w:=1404158) b2432_2624 b2624_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 23972659200+581550 ≤ Nat.count Nat.Prime 23986544640 :=
  join_positive_delta (a:=23972659200) (b:=23979540480) (c:=23986544640) (u:=287965) (v:=293585) (w:=581550) b2752_2816 b2816_2880 (by decide)
theorem b2752_2944 : Nat.count Nat.Prime 23972659200+864257 ≤ Nat.count Nat.Prime 23993303040 :=
  join_positive_delta (a:=23972659200) (b:=23986544640) (c:=23993303040) (u:=581550) (v:=282707) (w:=864257) b2752_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 23993303040+596964 ≤ Nat.count Nat.Prime 24007557120 :=
  join_positive_delta (a:=23993303040) (b:=24000552960) (c:=24007557120) (u:=303681) (v:=293283) (w:=596964) b2944_3008 b3008_3072 (by decide)
theorem b2752_3072 : Nat.count Nat.Prime 23972659200+1461221 ≤ Nat.count Nat.Prime 24007557120 :=
  join_positive_delta (a:=23972659200) (b:=23993303040) (c:=24007557120) (u:=864257) (v:=596964) (w:=1461221) b2752_2944 b2944_3072 (by decide)
theorem b2432_3072 : Nat.count Nat.Prime 23939112960+2865379 ≤ Nat.count Nat.Prime 24007557120 :=
  join_positive_delta (a:=23939112960) (b:=23972659200) (c:=24007557120) (u:=1404158) (v:=1461221) (w:=2865379) b2432_2752 b2752_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 24007557120+545024 ≤ Nat.count Nat.Prime 24020582400 :=
  join_positive_delta (a:=24007557120) (b:=24014069760) (c:=24020582400) (u:=272656) (v:=272368) (w:=545024) b3072_3136 b3136_3200 (by decide)
theorem b3072_3264 : Nat.count Nat.Prime 24007557120+827821 ≤ Nat.count Nat.Prime 24027340800 :=
  join_positive_delta (a:=24007557120) (b:=24020582400) (c:=24027340800) (u:=545024) (v:=282797) (w:=827821) b3072_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 24027340800+570801 ≤ Nat.count Nat.Prime 24040980480 :=
  join_positive_delta (a:=24027340800) (b:=24034222080) (c:=24040980480) (u:=288055) (v:=282746) (w:=570801) b3264_3328 b3328_3392 (by decide)
theorem b3072_3392 : Nat.count Nat.Prime 24007557120+1398622 ≤ Nat.count Nat.Prime 24040980480 :=
  join_positive_delta (a:=24007557120) (b:=24027340800) (c:=24040980480) (u:=827821) (v:=570801) (w:=1398622) b3072_3264 b3264_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 24040980480+570810 ≤ Nat.count Nat.Prime 24054620160 :=
  join_positive_delta (a:=24040980480) (b:=24047861760) (c:=24054620160) (u:=288238) (v:=282572) (w:=570810) b3392_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 24054620160+544305 ≤ Nat.count Nat.Prime 24067645440 :=
  join_positive_delta (a:=24054620160) (b:=24061076637) (c:=24067645440) (u:=269991) (v:=274314) (w:=544305) b3520_3584 b3584_3648 (by decide)
theorem b3392_3648 : Nat.count Nat.Prime 24040980480+1115115 ≤ Nat.count Nat.Prime 24067645440 :=
  join_positive_delta (a:=24040980480) (b:=24054620160) (c:=24067645440) (u:=570810) (v:=544305) (w:=1115115) b3392_3520 b3520_3648 (by decide)
theorem b3072_3648 : Nat.count Nat.Prime 24007557120+2513737 ≤ Nat.count Nat.Prime 24067645440 :=
  join_positive_delta (a:=24007557120) (b:=24040980480) (c:=24067645440) (u:=1398622) (v:=1115115) (w:=2513737) b3072_3392 b3392_3648 (by decide)
theorem b2432_3648 : Nat.count Nat.Prime 23939112960+5379116 ≤ Nat.count Nat.Prime 24067645440 :=
  join_positive_delta (a:=23939112960) (b:=24007557120) (c:=24067645440) (u:=2865379) (v:=2513737) (w:=5379116) b2432_3072 b3072_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 24067645440+588537 ≤ Nat.count Nat.Prime 24081704407 :=
  join_positive_delta (a:=24067645440) (b:=24074403840) (c:=24081704407) (u:=283219) (v:=305318) (w:=588537) b3648_3712 b3712_3776 (by decide)
theorem b3648_3840 : Nat.count Nat.Prime 24067645440+864373 ≤ Nat.count Nat.Prime 24088289280 :=
  join_positive_delta (a:=24067645440) (b:=24081704407) (c:=24088289280) (u:=588537) (v:=275836) (w:=864373) b3648_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 24088289280+559893 ≤ Nat.count Nat.Prime 24101683200 :=
  join_positive_delta (a:=24088289280) (b:=24094924800) (c:=24101683200) (u:=277292) (v:=282601) (w:=559893) b3840_3904 b3904_3968 (by decide)
theorem b3648_3968 : Nat.count Nat.Prime 24067645440+1424266 ≤ Nat.count Nat.Prime 24101683200 :=
  join_positive_delta (a:=24067645440) (b:=24088289280) (c:=24101683200) (u:=864373) (v:=559893) (w:=1424266) b3648_3840 b3840_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 24101683200+544802 ≤ Nat.count Nat.Prime 24114708480 :=
  join_positive_delta (a:=24101683200) (b:=24108441600) (c:=24114708480) (u:=282911) (v:=261891) (w:=544802) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 24114708480+554926 ≤ Nat.count Nat.Prime 24127979520 :=
  join_positive_delta (a:=24114708480) (b:=24121320595) (c:=24127979520) (u:=276393) (v:=278533) (w:=554926) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 24101683200+1099728 ≤ Nat.count Nat.Prime 24127979520 :=
  join_positive_delta (a:=24101683200) (b:=24114708480) (c:=24127979520) (u:=544802) (v:=554926) (w:=1099728) b3968_4096 b4096_4224 (by decide)
theorem b3648_4224 : Nat.count Nat.Prime 24067645440+2523994 ≤ Nat.count Nat.Prime 24127979520 :=
  join_positive_delta (a:=24067645440) (b:=24101683200) (c:=24127979520) (u:=1424266) (v:=1099728) (w:=2523994) b3648_3968 b3968_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 24127979520+560998 ≤ Nat.count Nat.Prime 24141373440 :=
  join_positive_delta (a:=24127979520) (b:=24134615040) (c:=24141373440) (u:=277901) (v:=283097) (w:=560998) b4224_4288 b4288_4352 (by decide)
theorem b4224_4416 : Nat.count Nat.Prime 24127979520+848204 ≤ Nat.count Nat.Prime 24148231505 :=
  join_positive_delta (a:=24127979520) (b:=24141373440) (c:=24148231505) (u:=560998) (v:=287206) (w:=848204) b4224_4352 b4352_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 24148231505+561014 ≤ Nat.count Nat.Prime 24161651111 :=
  join_positive_delta (a:=24148231505) (b:=24154521600) (c:=24161651111) (u:=262977) (v:=298037) (w:=561014) b4416_4480 b4480_4544 (by decide)
theorem b4224_4544 : Nat.count Nat.Prime 24127979520+1409218 ≤ Nat.count Nat.Prime 24161651111 :=
  join_positive_delta (a:=24127979520) (b:=24148231505) (c:=24161651111) (u:=848204) (v:=561014) (w:=1409218) b4224_4416 b4416_4544 (by decide)
theorem b4544_4672 : Nat.count Nat.Prime 24161651111+565534 ≤ Nat.count Nat.Prime 24175165440 :=
  join_positive_delta (a:=24161651111) (b:=24168529920) (c:=24175165440) (u:=288261) (v:=277273) (w:=565534) b4544_4608 b4608_4672 (by decide)
theorem b4672_4779 : Nat.count Nat.Prime 24175165440+487280 ≤ Nat.count Nat.Prime 24186839040 :=
  join_positive_delta (a:=24175165440) (b:=24182046720) (c:=24186839040) (u:=287430) (v:=199850) (w:=487280) b4672_4736 b4736_4779 (by decide)
theorem b4544_4779 : Nat.count Nat.Prime 24161651111+1052814 ≤ Nat.count Nat.Prime 24186839040 :=
  join_positive_delta (a:=24161651111) (b:=24175165440) (c:=24186839040) (u:=565534) (v:=487280) (w:=1052814) b4544_4672 b4672_4779 (by decide)
theorem b4224_4779 : Nat.count Nat.Prime 24127979520+2462032 ≤ Nat.count Nat.Prime 24186839040 :=
  join_positive_delta (a:=24127979520) (b:=24161651111) (c:=24186839040) (u:=1409218) (v:=1052814) (w:=2462032) b4224_4544 b4544_4779 (by decide)
theorem b3648_4779 : Nat.count Nat.Prime 24067645440+4986026 ≤ Nat.count Nat.Prime 24186839040 :=
  join_positive_delta (a:=24067645440) (b:=24127979520) (c:=24186839040) (u:=2523994) (v:=2462032) (w:=4986026) b3648_4224 b4224_4779 (by decide)
theorem b2432_4779 : Nat.count Nat.Prime 23939112960+10365142 ≤ Nat.count Nat.Prime 24186839040 :=
  join_positive_delta (a:=23939112960) (b:=24067645440) (c:=24186839040) (u:=5379116) (v:=4986026) (w:=10365142) b2432_3648 b3648_4779 (by decide)
theorem b0_4779 : Nat.count Nat.Prime 23683522560+21060644 ≤ Nat.count Nat.Prime 24186839040 :=
  join_positive_delta (a:=23683522560) (b:=23939112960) (c:=24186839040) (u:=10695502) (v:=10365142) (w:=21060644) b0_2432 b2432_4779 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23683522560=1036941837 := h0
theorem c4779 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24186839040=1058002481 := h1
theorem c2432 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23939112960=1047637339 :=
  positive_midpoint (a:=23683522560) (b:=23939112960) (c:=24186839040) (lo:=1036941837) (mid:=1047637339) (hi:=1058002481) (u:=10695502) (v:=10365142) b0_2432 b2432_4779 (c0 h0 h1) (c4779 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23812055040=1042320171 :=
  positive_midpoint (a:=23683522560) (b:=23812055040) (c:=23939112960) (lo:=1036941837) (mid:=1042320171) (hi:=1047637339) (u:=5378334) (v:=5317168) b0_1216 b1216_2432 (c0 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23751106560=1039770075 :=
  positive_midpoint (a:=23683522560) (b:=23751106560) (c:=23812055040) (lo:=1036941837) (mid:=1039770075) (hi:=1042320171) (u:=2828238) (v:=2550096) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23717191680=1038351321 :=
  positive_midpoint (a:=23683522560) (b:=23717191680) (c:=23751106560) (lo:=1036941837) (mid:=1038351321) (hi:=1039770075) (u:=1409484) (v:=1418754) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23703797760=1037790154 :=
  positive_midpoint (a:=23683522560) (b:=23703797760) (c:=23717191680) (lo:=1036941837) (mid:=1037790154) (hi:=1038351321) (u:=848317) (v:=561167) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696793600=1037497270 :=
  positive_midpoint (a:=23683522560) (b:=23696793600) (c:=23703797760) (lo:=1036941837) (mid:=1037497270) (hi:=1037790154) (u:=555433) (v:=292884) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23690403840=1037229878 :=
  positive_midpoint (a:=23683522560) (b:=23690403840) (c:=23696793600) (lo:=1036941837) (mid:=1037229878) (hi:=1037497270) (u:=288041) (v:=267392) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23711047680=1038093859 :=
  positive_midpoint (a:=23703797760) (b:=23711047680) (c:=23717191680) (lo:=1037790154) (mid:=1038093859) (hi:=1038351321) (u:=303705) (v:=257462) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23737576346=1039204231 :=
  positive_midpoint (a:=23717191680) (b:=23737576346) (c:=23751106560) (lo:=1038351321) (mid:=1039204231) (hi:=1039770075) (u:=852910) (v:=565844) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23730708480=1038917145 :=
  positive_midpoint (a:=23717191680) (b:=23730708480) (c:=23737576346) (lo:=1038351321) (mid:=1038917145) (hi:=1039204231) (u:=565824) (v:=287086) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23724318720=1038649559 :=
  positive_midpoint (a:=23717191680) (b:=23724318720) (c:=23730708480) (lo:=1038351321) (mid:=1038649559) (hi:=1038917145) (u:=298238) (v:=267586) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23744471040=1039492633 :=
  positive_midpoint (a:=23737576346) (b:=23744471040) (c:=23751106560) (lo:=1039204231) (mid:=1039492633) (hi:=1039770075) (u:=288402) (v:=277442) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23785021440=1041189341 :=
  positive_midpoint (a:=23751106560) (b:=23785021440) (c:=23812055040) (lo:=1039770075) (mid:=1041189341) (hi:=1042320171) (u:=1419266) (v:=1130830) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23771258880=1040613264 :=
  positive_midpoint (a:=23751106560) (b:=23771258880) (c:=23785021440) (lo:=1039770075) (mid:=1040613264) (hi:=1041189341) (u:=843189) (v:=576077) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23764623360=1040336006 :=
  positive_midpoint (a:=23751106560) (b:=23764623360) (c:=23771258880) (lo:=1039770075) (mid:=1040336006) (hi:=1040613264) (u:=565931) (v:=277258) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23757864960=1040053124 :=
  positive_midpoint (a:=23751106560) (b:=23757864960) (c:=23764623360) (lo:=1039770075) (mid:=1040053124) (hi:=1040336006) (u:=283049) (v:=282882) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23778263040=1040905960 :=
  positive_midpoint (a:=23771258880) (b:=23778263040) (c:=23785021440) (lo:=1040613264) (mid:=1040905960) (hi:=1041189341) (u:=292696) (v:=283381) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23798046720=1041733969 :=
  positive_midpoint (a:=23785021440) (b:=23798046720) (c:=23812055040) (lo:=1041189341) (mid:=1041733969) (hi:=1042320171) (u:=544628) (v:=586202) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23791453635=1041458272 :=
  positive_midpoint (a:=23785021440) (b:=23791453635) (c:=23798046720) (lo:=1041189341) (mid:=1041458272) (hi:=1041733969) (u:=268931) (v:=275697) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23805173760=1042032164 :=
  positive_midpoint (a:=23798046720) (b:=23805173760) (c:=23812055040) (lo:=1041733969) (mid:=1042032164) (hi:=1042320171) (u:=298195) (v:=288007) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23878715230=1045110744 :=
  positive_midpoint (a:=23812055040) (b:=23878715230) (c:=23939112960) (lo:=1042320171) (mid:=1045110744) (hi:=1047637339) (u:=2790573) (v:=2526595) b1216_1856 b1856_2432 (c1216 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23845355520=1043714578 :=
  positive_midpoint (a:=23812055040) (b:=23845355520) (c:=23878715230) (lo:=1042320171) (mid:=1043714578) (hi:=1045110744) (u:=1394407) (v:=1396166) b1216_1536 b1536_1856 (c1216 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23832391557=1043171559 :=
  positive_midpoint (a:=23812055040) (b:=23832391557) (c:=23845355520) (lo:=1042320171) (mid:=1043171559) (hi:=1043714578) (u:=851388) (v:=543019) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23825694720=1042891169 :=
  positive_midpoint (a:=23812055040) (b:=23825694720) (c:=23832391557) (lo:=1042320171) (mid:=1042891169) (hi:=1043171559) (u:=570998) (v:=280390) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23819059200=1042613505 :=
  positive_midpoint (a:=23812055040) (b:=23819059200) (c:=23825694720) (lo:=1042320171) (mid:=1042613505) (hi:=1042891169) (u:=293334) (v:=277664) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23838868322=1043442679 :=
  positive_midpoint (a:=23832391557) (b:=23838868322) (c:=23845355520) (lo:=1043171559) (mid:=1043442679) (hi:=1043714578) (u:=271120) (v:=271899) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23865999360=1044578889 :=
  positive_midpoint (a:=23845355520) (b:=23865999360) (c:=23878715230) (lo:=1043714578) (mid:=1044578889) (hi:=1045110744) (u:=864311) (v:=531855) b1536_1728 b1728_1856 (c1536 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23858872320=1044280286 :=
  positive_midpoint (a:=23845355520) (b:=23858872320) (c:=23865999360) (lo:=1043714578) (mid:=1044280286) (hi:=1044578889) (u:=565708) (v:=298603) b1536_1664 b1664_1728 (c1536 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23852173768=1044000237 :=
  positive_midpoint (a:=23845355520) (b:=23852173768) (c:=23858872320) (lo:=1043714578) (mid:=1044000237) (hi:=1044280286) (u:=285659) (v:=280049) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23872634880=1044856201 :=
  positive_midpoint (a:=23865999360) (b:=23872634880) (c:=23878715230) (lo:=1044578889) (mid:=1044856201) (hi:=1045110744) (u:=277312) (v:=254543) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23912632805=1046530389 :=
  positive_midpoint (a:=23878715230) (b:=23912632805) (c:=23939112960) (lo:=1045110744) (mid:=1046530389) (hi:=1047637339) (u:=1419645) (v:=1106950) b1856_2176 b2176_2432 (c1856 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23899299840=1045972271 :=
  positive_midpoint (a:=23878715230) (b:=23899299840) (c:=23912632805) (lo:=1045110744) (mid:=1045972271) (hi:=1046530389) (u:=861527) (v:=558118) b1856_2048 b2048_2176 (c1856 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23892295680=1045679154 :=
  positive_midpoint (a:=23878715230) (b:=23892295680) (c:=23899299840) (lo:=1045110744) (mid:=1045679154) (hi:=1045972271) (u:=568410) (v:=293117) b1856_1984 b1984_2048 (c1856 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23885537280=1045395917 :=
  positive_midpoint (a:=23878715230) (b:=23885537280) (c:=23892295680) (lo:=1045110744) (mid:=1045395917) (hi:=1045679154) (u:=285173) (v:=283237) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23905812480=1046244805 :=
  positive_midpoint (a:=23899299840) (b:=23905812480) (c:=23912632805) (lo:=1045972271) (mid:=1046244805) (hi:=1046530389) (u:=272534) (v:=285584) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23925841920=1047082771 :=
  positive_midpoint (a:=23912632805) (b:=23925841920) (c:=23939112960) (lo:=1046530389) (mid:=1047082771) (hi:=1047637339) (u:=552382) (v:=554568) b2176_2304 b2304_2432 (c2176 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23919329280=1046809861 :=
  positive_midpoint (a:=23912632805) (b:=23919329280) (c:=23925841920) (lo:=1046530389) (mid:=1046809861) (hi:=1047082771) (u:=279472) (v:=272910) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23932600320=1047365149 :=
  positive_midpoint (a:=23925841920) (b:=23932600320) (c:=23939112960) (lo:=1047082771) (mid:=1047365149) (hi:=1047637339) (u:=282378) (v:=272190) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24067645440=1053016455 :=
  positive_midpoint (a:=23939112960) (b:=24067645440) (c:=24186839040) (lo:=1047637339) (mid:=1053016455) (hi:=1058002481) (u:=5379116) (v:=4986026) b2432_3648 b3648_4779 (c2432 h0 h1) (c4779 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24007557120=1050502718 :=
  positive_midpoint (a:=23939112960) (b:=24007557120) (c:=24067645440) (lo:=1047637339) (mid:=1050502718) (hi:=1053016455) (u:=2865379) (v:=2513737) b2432_3072 b3072_3648 (c2432 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23972659200=1049041497 :=
  positive_midpoint (a:=23939112960) (b:=23972659200) (c:=24007557120) (lo:=1047637339) (mid:=1049041497) (hi:=1050502718) (u:=1404158) (v:=1461221) b2432_2752 b2752_3072 (c2432 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23959265280=1048481477 :=
  positive_midpoint (a:=23939112960) (b:=23959265280) (c:=23972659200) (lo:=1047637339) (mid:=1048481477) (hi:=1049041497) (u:=844138) (v:=560020) b2432_2624 b2624_2752 (c2432 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23952506880=1048198314 :=
  positive_midpoint (a:=23939112960) (b:=23952506880) (c:=23959265280) (lo:=1047637339) (mid:=1048198314) (hi:=1048481477) (u:=560975) (v:=283163) b2432_2560 b2560_2624 (c2432 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23945871360=1047920489 :=
  positive_midpoint (a:=23939112960) (b:=23945871360) (c:=23952506880) (lo:=1047637339) (mid:=1047920489) (hi:=1048198314) (u:=283150) (v:=277825) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23966146560=1048768873 :=
  positive_midpoint (a:=23959265280) (b:=23966146560) (c:=23972659200) (lo:=1048481477) (mid:=1048768873) (hi:=1049041497) (u:=287396) (v:=272624) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23993303040=1049905754 :=
  positive_midpoint (a:=23972659200) (b:=23993303040) (c:=24007557120) (lo:=1049041497) (mid:=1049905754) (hi:=1050502718) (u:=864257) (v:=596964) b2752_2944 b2944_3072 (c2752 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23986544640=1049623047 :=
  positive_midpoint (a:=23972659200) (b:=23986544640) (c:=23993303040) (lo:=1049041497) (mid:=1049623047) (hi:=1049905754) (u:=581550) (v:=282707) b2752_2880 b2880_2944 (c2752 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23979540480=1049329462 :=
  positive_midpoint (a:=23972659200) (b:=23979540480) (c:=23986544640) (lo:=1049041497) (mid:=1049329462) (hi:=1049623047) (u:=287965) (v:=293585) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24000552960=1050209435 :=
  positive_midpoint (a:=23993303040) (b:=24000552960) (c:=24007557120) (lo:=1049905754) (mid:=1050209435) (hi:=1050502718) (u:=303681) (v:=293283) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24040980480=1051901340 :=
  positive_midpoint (a:=24007557120) (b:=24040980480) (c:=24067645440) (lo:=1050502718) (mid:=1051901340) (hi:=1053016455) (u:=1398622) (v:=1115115) b3072_3392 b3392_3648 (c3072 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24027340800=1051330539 :=
  positive_midpoint (a:=24007557120) (b:=24027340800) (c:=24040980480) (lo:=1050502718) (mid:=1051330539) (hi:=1051901340) (u:=827821) (v:=570801) b3072_3264 b3264_3392 (c3072 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24020582400=1051047742 :=
  positive_midpoint (a:=24007557120) (b:=24020582400) (c:=24027340800) (lo:=1050502718) (mid:=1051047742) (hi:=1051330539) (u:=545024) (v:=282797) b3072_3200 b3200_3264 (c3072 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24014069760=1050775374 :=
  positive_midpoint (a:=24007557120) (b:=24014069760) (c:=24020582400) (lo:=1050502718) (mid:=1050775374) (hi:=1051047742) (u:=272656) (v:=272368) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24034222080=1051618594 :=
  positive_midpoint (a:=24027340800) (b:=24034222080) (c:=24040980480) (lo:=1051330539) (mid:=1051618594) (hi:=1051901340) (u:=288055) (v:=282746) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24054620160=1052472150 :=
  positive_midpoint (a:=24040980480) (b:=24054620160) (c:=24067645440) (lo:=1051901340) (mid:=1052472150) (hi:=1053016455) (u:=570810) (v:=544305) b3392_3520 b3520_3648 (c3392 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24047861760=1052189578 :=
  positive_midpoint (a:=24040980480) (b:=24047861760) (c:=24054620160) (lo:=1051901340) (mid:=1052189578) (hi:=1052472150) (u:=288238) (v:=282572) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24061076637=1052742141 :=
  positive_midpoint (a:=24054620160) (b:=24061076637) (c:=24067645440) (lo:=1052472150) (mid:=1052742141) (hi:=1053016455) (u:=269991) (v:=274314) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24127979520=1055540449 :=
  positive_midpoint (a:=24067645440) (b:=24127979520) (c:=24186839040) (lo:=1053016455) (mid:=1055540449) (hi:=1058002481) (u:=2523994) (v:=2462032) b3648_4224 b4224_4779 (c3648 h0 h1) (c4779 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24101683200=1054440721 :=
  positive_midpoint (a:=24067645440) (b:=24101683200) (c:=24127979520) (lo:=1053016455) (mid:=1054440721) (hi:=1055540449) (u:=1424266) (v:=1099728) b3648_3968 b3968_4224 (c3648 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24088289280=1053880828 :=
  positive_midpoint (a:=24067645440) (b:=24088289280) (c:=24101683200) (lo:=1053016455) (mid:=1053880828) (hi:=1054440721) (u:=864373) (v:=559893) b3648_3840 b3840_3968 (c3648 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24081704407=1053604992 :=
  positive_midpoint (a:=24067645440) (b:=24081704407) (c:=24088289280) (lo:=1053016455) (mid:=1053604992) (hi:=1053880828) (u:=588537) (v:=275836) b3648_3776 b3776_3840 (c3648 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24074403840=1053299674 :=
  positive_midpoint (a:=24067645440) (b:=24074403840) (c:=24081704407) (lo:=1053016455) (mid:=1053299674) (hi:=1053604992) (u:=283219) (v:=305318) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24094924800=1054158120 :=
  positive_midpoint (a:=24088289280) (b:=24094924800) (c:=24101683200) (lo:=1053880828) (mid:=1054158120) (hi:=1054440721) (u:=277292) (v:=282601) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24114708480=1054985523 :=
  positive_midpoint (a:=24101683200) (b:=24114708480) (c:=24127979520) (lo:=1054440721) (mid:=1054985523) (hi:=1055540449) (u:=544802) (v:=554926) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24108441600=1054723632 :=
  positive_midpoint (a:=24101683200) (b:=24108441600) (c:=24114708480) (lo:=1054440721) (mid:=1054723632) (hi:=1054985523) (u:=282911) (v:=261891) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24121320595=1055261916 :=
  positive_midpoint (a:=24114708480) (b:=24121320595) (c:=24127979520) (lo:=1054985523) (mid:=1055261916) (hi:=1055540449) (u:=276393) (v:=278533) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24161651111=1056949667 :=
  positive_midpoint (a:=24127979520) (b:=24161651111) (c:=24186839040) (lo:=1055540449) (mid:=1056949667) (hi:=1058002481) (u:=1409218) (v:=1052814) b4224_4544 b4544_4779 (c4224 h0 h1) (c4779 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24148231505=1056388653 :=
  positive_midpoint (a:=24127979520) (b:=24148231505) (c:=24161651111) (lo:=1055540449) (mid:=1056388653) (hi:=1056949667) (u:=848204) (v:=561014) b4224_4416 b4416_4544 (c4224 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24141373440=1056101447 :=
  positive_midpoint (a:=24127979520) (b:=24141373440) (c:=24148231505) (lo:=1055540449) (mid:=1056101447) (hi:=1056388653) (u:=560998) (v:=287206) b4224_4352 b4352_4416 (c4224 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24134615040=1055818350 :=
  positive_midpoint (a:=24127979520) (b:=24134615040) (c:=24141373440) (lo:=1055540449) (mid:=1055818350) (hi:=1056101447) (u:=277901) (v:=283097) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24154521600=1056651630 :=
  positive_midpoint (a:=24148231505) (b:=24154521600) (c:=24161651111) (lo:=1056388653) (mid:=1056651630) (hi:=1056949667) (u:=262977) (v:=298037) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24175165440=1057515201 :=
  positive_midpoint (a:=24161651111) (b:=24175165440) (c:=24186839040) (lo:=1056949667) (mid:=1057515201) (hi:=1058002481) (u:=565534) (v:=487280) b4544_4672 b4672_4779 (c4544 h0 h1) (c4779 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24168529920=1057237928 :=
  positive_midpoint (a:=24161651111) (b:=24168529920) (c:=24175165440) (lo:=1056949667) (mid:=1057237928) (hi:=1057515201) (u:=288261) (v:=277273) b4544_4608 b4608_4672 (c4544 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 24182046720=1057802631 :=
  positive_midpoint (a:=24175165440) (b:=24182046720) (c:=24186839040) (lo:=1057515201) (mid:=1057802631) (hi:=1058002481) (u:=287430) (v:=199850) b4672_4736 b4736_4779 (c4672 h0 h1) (c4779 h0 h1) (by decide) (by decide)
end ConfirmedCensus23683522560To24186839040
