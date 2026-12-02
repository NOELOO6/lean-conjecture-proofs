module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35763118080To36266434560Bounds0
import ConfirmedCensus35763118080To36266434560Bounds1
import ConfirmedCensus35763118080To36266434560Bounds10
import ConfirmedCensus35763118080To36266434560Bounds11
import ConfirmedCensus35763118080To36266434560Bounds12
import ConfirmedCensus35763118080To36266434560Bounds13
import ConfirmedCensus35763118080To36266434560Bounds14
import ConfirmedCensus35763118080To36266434560Bounds15
import ConfirmedCensus35763118080To36266434560Bounds16
import ConfirmedCensus35763118080To36266434560Bounds17
import ConfirmedCensus35763118080To36266434560Bounds18
import ConfirmedCensus35763118080To36266434560Bounds19
import ConfirmedCensus35763118080To36266434560Bounds2
import ConfirmedCensus35763118080To36266434560Bounds20
import ConfirmedCensus35763118080To36266434560Bounds21
import ConfirmedCensus35763118080To36266434560Bounds22
import ConfirmedCensus35763118080To36266434560Bounds23
import ConfirmedCensus35763118080To36266434560Bounds24
import ConfirmedCensus35763118080To36266434560Bounds25
import ConfirmedCensus35763118080To36266434560Bounds26
import ConfirmedCensus35763118080To36266434560Bounds27
import ConfirmedCensus35763118080To36266434560Bounds28
import ConfirmedCensus35763118080To36266434560Bounds29
import ConfirmedCensus35763118080To36266434560Bounds3
import ConfirmedCensus35763118080To36266434560Bounds30
import ConfirmedCensus35763118080To36266434560Bounds31
import ConfirmedCensus35763118080To36266434560Bounds32
import ConfirmedCensus35763118080To36266434560Bounds33
import ConfirmedCensus35763118080To36266434560Bounds34
import ConfirmedCensus35763118080To36266434560Bounds35
import ConfirmedCensus35763118080To36266434560Bounds36
import ConfirmedCensus35763118080To36266434560Bounds37
import ConfirmedCensus35763118080To36266434560Bounds38
import ConfirmedCensus35763118080To36266434560Bounds39
import ConfirmedCensus35763118080To36266434560Bounds4
import ConfirmedCensus35763118080To36266434560Bounds40
import ConfirmedCensus35763118080To36266434560Bounds41
import ConfirmedCensus35763118080To36266434560Bounds42
import ConfirmedCensus35763118080To36266434560Bounds43
import ConfirmedCensus35763118080To36266434560Bounds44
import ConfirmedCensus35763118080To36266434560Bounds45
import ConfirmedCensus35763118080To36266434560Bounds46
import ConfirmedCensus35763118080To36266434560Bounds47
import ConfirmedCensus35763118080To36266434560Bounds48
import ConfirmedCensus35763118080To36266434560Bounds49
import ConfirmedCensus35763118080To36266434560Bounds5
import ConfirmedCensus35763118080To36266434560Bounds50
import ConfirmedCensus35763118080To36266434560Bounds51
import ConfirmedCensus35763118080To36266434560Bounds52
import ConfirmedCensus35763118080To36266434560Bounds53
import ConfirmedCensus35763118080To36266434560Bounds54
import ConfirmedCensus35763118080To36266434560Bounds55
import ConfirmedCensus35763118080To36266434560Bounds56
import ConfirmedCensus35763118080To36266434560Bounds57
import ConfirmedCensus35763118080To36266434560Bounds58
import ConfirmedCensus35763118080To36266434560Bounds59
import ConfirmedCensus35763118080To36266434560Bounds6
import ConfirmedCensus35763118080To36266434560Bounds60
import ConfirmedCensus35763118080To36266434560Bounds61
import ConfirmedCensus35763118080To36266434560Bounds62
import ConfirmedCensus35763118080To36266434560Bounds63
import ConfirmedCensus35763118080To36266434560Bounds64
import ConfirmedCensus35763118080To36266434560Bounds65
import ConfirmedCensus35763118080To36266434560Bounds66
import ConfirmedCensus35763118080To36266434560Bounds67
import ConfirmedCensus35763118080To36266434560Bounds68
import ConfirmedCensus35763118080To36266434560Bounds7
import ConfirmedCensus35763118080To36266434560Bounds8
import ConfirmedCensus35763118080To36266434560Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35763118080To36266434560
theorem b0_128 : Nat.count Nat.Prime 35763118080+585413 ≤ Nat.count Nat.Prime 35777372160 :=
  join_positive_delta (a:=35763118080) (b:=35770245120) (c:=35777372160) (u:=292833) (v:=292580) (w:=585413) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 35763118080+894015 ≤ Nat.count Nat.Prime 35784867840 :=
  join_positive_delta (a:=35763118080) (b:=35777372160) (c:=35784867840) (u:=585413) (v:=308602) (w:=894015) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 35784867840+606969 ≤ Nat.count Nat.Prime 35799613440 :=
  join_positive_delta (a:=35784867840) (b:=35791994880) (c:=35799613440) (u:=293245) (v:=313724) (w:=606969) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 35763118080+1500984 ≤ Nat.count Nat.Prime 35799613440 :=
  join_positive_delta (a:=35763118080) (b:=35784867840) (c:=35799613440) (u:=894015) (v:=606969) (w:=1500984) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 35799613440+622068 ≤ Nat.count Nat.Prime 35814727680 :=
  join_positive_delta (a:=35799613440) (b:=35807109120) (c:=35814727680) (u:=309063) (v:=313005) (w:=622068) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 35814727680+586763 ≤ Nat.count Nat.Prime 35828981760 :=
  join_positive_delta (a:=35814727680) (b:=35821977600) (c:=35828981760) (u:=298330) (v:=288433) (w:=586763) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 35799613440+1208831 ≤ Nat.count Nat.Prime 35828981760 :=
  join_positive_delta (a:=35799613440) (b:=35814727680) (c:=35828981760) (u:=622068) (v:=586763) (w:=1208831) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 35763118080+2709815 ≤ Nat.count Nat.Prime 35828981760 :=
  join_positive_delta (a:=35763118080) (b:=35799613440) (c:=35828981760) (u:=1500984) (v:=1208831) (w:=2709815) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 35828981760+616260 ≤ Nat.count Nat.Prime 35843973120 :=
  join_positive_delta (a:=35828981760) (b:=35836600320) (c:=35843973120) (u:=312900) (v:=303360) (w:=616260) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 35828981760+929760 ≤ Nat.count Nat.Prime 35851591680 :=
  join_positive_delta (a:=35828981760) (b:=35843973120) (c:=35851591680) (u:=616260) (v:=313500) (w:=929760) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 35851591680+586895 ≤ Nat.count Nat.Prime 35865845760 :=
  join_positive_delta (a:=35851591680) (b:=35858595840) (c:=35865845760) (u:=288401) (v:=298494) (w:=586895) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 35828981760+1516655 ≤ Nat.count Nat.Prime 35865845760 :=
  join_positive_delta (a:=35828981760) (b:=35851591680) (c:=35865845760) (u:=929760) (v:=586895) (w:=1516655) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 35865845760+601383 ≤ Nat.count Nat.Prime 35880468480 :=
  join_positive_delta (a:=35865845760) (b:=35873095680) (c:=35880468480) (u:=298244) (v:=303139) (w:=601383) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 35880468480+591130 ≤ Nat.count Nat.Prime 35894845440 :=
  join_positive_delta (a:=35880468480) (b:=35887718400) (c:=35894845440) (u:=297962) (v:=293168) (w:=591130) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 35865845760+1192513 ≤ Nat.count Nat.Prime 35894845440 :=
  join_positive_delta (a:=35865845760) (b:=35880468480) (c:=35894845440) (u:=601383) (v:=591130) (w:=1192513) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 35828981760+2709168 ≤ Nat.count Nat.Prime 35894845440 :=
  join_positive_delta (a:=35828981760) (b:=35865845760) (c:=35894845440) (u:=1516655) (v:=1192513) (w:=2709168) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 35763118080+5418983 ≤ Nat.count Nat.Prime 35894845440 :=
  join_positive_delta (a:=35763118080) (b:=35828981760) (c:=35894845440) (u:=2709815) (v:=2709168) (w:=5418983) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 35894845440+586778 ≤ Nat.count Nat.Prime 35909099520 :=
  join_positive_delta (a:=35894845440) (b:=35901849600) (c:=35909099520) (u:=288187) (v:=298591) (w:=586778) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 35894845440+895370 ≤ Nat.count Nat.Prime 35916595200 :=
  join_positive_delta (a:=35894845440) (b:=35909099520) (c:=35916595200) (u:=586778) (v:=308592) (w:=895370) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 35916595200+607190 ≤ Nat.count Nat.Prime 35931340800 :=
  join_positive_delta (a:=35916595200) (b:=35924090880) (c:=35931340800) (u:=308680) (v:=298510) (w:=607190) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 35894845440+1502560 ≤ Nat.count Nat.Prime 35931340800 :=
  join_positive_delta (a:=35894845440) (b:=35916595200) (c:=35931340800) (u:=895370) (v:=607190) (w:=1502560) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 35931340800+601963 ≤ Nat.count Nat.Prime 35945963520 :=
  join_positive_delta (a:=35931340800) (b:=35938836480) (c:=35945963520) (u:=308534) (v:=293429) (w:=601963) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 35945963520+601443 ≤ Nat.count Nat.Prime 35960586240 :=
  join_positive_delta (a:=35945963520) (b:=35953213440) (c:=35960586240) (u:=298331) (v:=303112) (w:=601443) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 35931340800+1203406 ≤ Nat.count Nat.Prime 35960586240 :=
  join_positive_delta (a:=35931340800) (b:=35945963520) (c:=35960586240) (u:=601963) (v:=601443) (w:=1203406) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 35894845440+2705966 ≤ Nat.count Nat.Prime 35960586240 :=
  join_positive_delta (a:=35894845440) (b:=35931340800) (c:=35960586240) (u:=1502560) (v:=1203406) (w:=2705966) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 35960586240+606609 ≤ Nat.count Nat.Prime 35975331840 :=
  join_positive_delta (a:=35960586240) (b:=35967836160) (c:=35975331840) (u:=298104) (v:=308505) (w:=606609) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 35975331840+606895 ≤ Nat.count Nat.Prime 35990077440 :=
  join_positive_delta (a:=35975331840) (b:=35982950400) (c:=35990077440) (u:=313507) (v:=293388) (w:=606895) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 35960586240+1213504 ≤ Nat.count Nat.Prime 35990077440 :=
  join_positive_delta (a:=35960586240) (b:=35975331840) (c:=35990077440) (u:=606609) (v:=606895) (w:=1213504) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 35990077440+602348 ≤ Nat.count Nat.Prime 36004700160 :=
  join_positive_delta (a:=35990077440) (b:=35997573120) (c:=36004700160) (u:=309080) (v:=293268) (w:=602348) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 36004700160+601786 ≤ Nat.count Nat.Prime 36019322880 :=
  join_positive_delta (a:=36004700160) (b:=36012072960) (c:=36019322880) (u:=303338) (v:=298448) (w:=601786) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 35990077440+1204134 ≤ Nat.count Nat.Prime 36019322880 :=
  join_positive_delta (a:=35990077440) (b:=36004700160) (c:=36019322880) (u:=602348) (v:=601786) (w:=1204134) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 35960586240+2417638 ≤ Nat.count Nat.Prime 36019322880 :=
  join_positive_delta (a:=35960586240) (b:=35990077440) (c:=36019322880) (u:=1213504) (v:=1204134) (w:=2417638) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 35894845440+5123604 ≤ Nat.count Nat.Prime 36019322880 :=
  join_positive_delta (a:=35894845440) (b:=35960586240) (c:=36019322880) (u:=2705966) (v:=2417638) (w:=5123604) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 35763118080+10542587 ≤ Nat.count Nat.Prime 36019322880 :=
  join_positive_delta (a:=35763118080) (b:=35894845440) (c:=36019322880) (u:=5418983) (v:=5123604) (w:=10542587) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 36019322880+601887 ≤ Nat.count Nat.Prime 36033945600 :=
  join_positive_delta (a:=36019322880) (b:=36026572800) (c:=36033945600) (u:=298600) (v:=303287) (w:=601887) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 36019322880+905492 ≤ Nat.count Nat.Prime 36041318400 :=
  join_positive_delta (a:=36019322880) (b:=36033945600) (c:=36041318400) (u:=601887) (v:=303605) (w:=905492) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 36041318400+616677 ≤ Nat.count Nat.Prime 36056309760 :=
  join_positive_delta (a:=36041318400) (b:=36048691200) (c:=36056309760) (u:=303540) (v:=313137) (w:=616677) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 36019322880+1522169 ≤ Nat.count Nat.Prime 36056309760 :=
  join_positive_delta (a:=36019322880) (b:=36041318400) (c:=36056309760) (u:=905492) (v:=616677) (w:=1522169) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 36056309760+601089 ≤ Nat.count Nat.Prime 36070932480 :=
  join_positive_delta (a:=36056309760) (b:=36063682560) (c:=36070932480) (u:=302918) (v:=298171) (w:=601089) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 36070932480+601311 ≤ Nat.count Nat.Prime 36085555200 :=
  join_positive_delta (a:=36070932480) (b:=36078059520) (c:=36085555200) (u:=292969) (v:=308342) (w:=601311) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 36056309760+1202400 ≤ Nat.count Nat.Prime 36085555200 :=
  join_positive_delta (a:=36056309760) (b:=36070932480) (c:=36085555200) (u:=601089) (v:=601311) (w:=1202400) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 36019322880+2724569 ≤ Nat.count Nat.Prime 36085555200 :=
  join_positive_delta (a:=36019322880) (b:=36056309760) (c:=36085555200) (u:=1522169) (v:=1202400) (w:=2724569) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 36085555200+606789 ≤ Nat.count Nat.Prime 36100300800 :=
  join_positive_delta (a:=36085555200) (b:=36092874184) (c:=36100300800) (u:=301516) (v:=305273) (w:=606789) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 36100300800+596898 ≤ Nat.count Nat.Prime 36114800640 :=
  join_positive_delta (a:=36100300800) (b:=36107673600) (c:=36114800640) (u:=303240) (v:=293658) (w:=596898) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 36085555200+1203687 ≤ Nat.count Nat.Prime 36114800640 :=
  join_positive_delta (a:=36085555200) (b:=36100300800) (c:=36114800640) (u:=606789) (v:=596898) (w:=1203687) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 36114800640+600981 ≤ Nat.count Nat.Prime 36129423360 :=
  join_positive_delta (a:=36114800640) (b:=36122173440) (c:=36129423360) (u:=303198) (v:=297783) (w:=600981) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 36129423360+601844 ≤ Nat.count Nat.Prime 36144046080 :=
  join_positive_delta (a:=36129423360) (b:=36136673280) (c:=36144046080) (u:=298485) (v:=303359) (w:=601844) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 36114800640+1202825 ≤ Nat.count Nat.Prime 36144046080 :=
  join_positive_delta (a:=36114800640) (b:=36129423360) (c:=36144046080) (u:=600981) (v:=601844) (w:=1202825) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 36085555200+2406512 ≤ Nat.count Nat.Prime 36144046080 :=
  join_positive_delta (a:=36085555200) (b:=36114800640) (c:=36144046080) (u:=1203687) (v:=1202825) (w:=2406512) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 36019322880+5131081 ≤ Nat.count Nat.Prime 36144046080 :=
  join_positive_delta (a:=36019322880) (b:=36085555200) (c:=36144046080) (u:=2724569) (v:=2406512) (w:=5131081) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 36144046080+606449 ≤ Nat.count Nat.Prime 36158791680 :=
  join_positive_delta (a:=36144046080) (b:=36151541760) (c:=36158791680) (u:=308251) (v:=298198) (w:=606449) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 36144046080+904574 ≤ Nat.count Nat.Prime 36166041600 :=
  join_positive_delta (a:=36144046080) (b:=36158791680) (c:=36166041600) (u:=606449) (v:=298125) (w:=904574) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 36166041600+606987 ≤ Nat.count Nat.Prime 36180787200 :=
  join_positive_delta (a:=36166041600) (b:=36173291520) (c:=36180787200) (u:=298445) (v:=308542) (w:=606987) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 36144046080+1511561 ≤ Nat.count Nat.Prime 36180787200 :=
  join_positive_delta (a:=36144046080) (b:=36166041600) (c:=36180787200) (u:=904574) (v:=606987) (w:=1511561) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 36180787200+596354 ≤ Nat.count Nat.Prime 36195287040 :=
  join_positive_delta (a:=36180787200) (b:=36187791360) (c:=36195287040) (u:=287819) (v:=308535) (w:=596354) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 36195287040+591570 ≤ Nat.count Nat.Prime 36209664000 :=
  join_positive_delta (a:=36195287040) (b:=36202414080) (c:=36209664000) (u:=293612) (v:=297958) (w:=591570) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 36180787200+1187924 ≤ Nat.count Nat.Prime 36209664000 :=
  join_positive_delta (a:=36180787200) (b:=36195287040) (c:=36209664000) (u:=596354) (v:=591570) (w:=1187924) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 36144046080+2699485 ≤ Nat.count Nat.Prime 36209664000 :=
  join_positive_delta (a:=36144046080) (b:=36180787200) (c:=36209664000) (u:=1511561) (v:=1187924) (w:=2699485) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 36209664000+616802 ≤ Nat.count Nat.Prime 36224655360 :=
  join_positive_delta (a:=36209664000) (b:=36217159680) (c:=36224655360) (u:=308495) (v:=308307) (w:=616802) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 36224655360+581408 ≤ Nat.count Nat.Prime 36238786560 :=
  join_positive_delta (a:=36224655360) (b:=36231536640) (c:=36238786560) (u:=282884) (v:=298524) (w:=581408) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 36209664000+1198210 ≤ Nat.count Nat.Prime 36238786560 :=
  join_positive_delta (a:=36209664000) (b:=36224655360) (c:=36238786560) (u:=616802) (v:=581408) (w:=1198210) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 36238786560+596226 ≤ Nat.count Nat.Prime 36253294519 :=
  join_positive_delta (a:=36238786560) (b:=36245667840) (c:=36253294519) (u:=282564) (v:=313662) (w:=596226) b4160_4224 b4224_4288 (by decide)
theorem b4288_4401 : Nat.count Nat.Prime 36253294519+540845 ≤ Nat.count Nat.Prime 36266434560 :=
  join_positive_delta (a:=36253294519) (b:=36260782080) (c:=36266434560) (u:=307873) (v:=232972) (w:=540845) b4288_4352 b4352_4401 (by decide)
theorem b4160_4401 : Nat.count Nat.Prime 36238786560+1137071 ≤ Nat.count Nat.Prime 36266434560 :=
  join_positive_delta (a:=36238786560) (b:=36253294519) (c:=36266434560) (u:=596226) (v:=540845) (w:=1137071) b4160_4288 b4288_4401 (by decide)
theorem b3904_4401 : Nat.count Nat.Prime 36209664000+2335281 ≤ Nat.count Nat.Prime 36266434560 :=
  join_positive_delta (a:=36209664000) (b:=36238786560) (c:=36266434560) (u:=1198210) (v:=1137071) (w:=2335281) b3904_4160 b4160_4401 (by decide)
theorem b3328_4401 : Nat.count Nat.Prime 36144046080+5034766 ≤ Nat.count Nat.Prime 36266434560 :=
  join_positive_delta (a:=36144046080) (b:=36209664000) (c:=36266434560) (u:=2699485) (v:=2335281) (w:=5034766) b3328_3904 b3904_4401 (by decide)
theorem b2240_4401 : Nat.count Nat.Prime 36019322880+10165847 ≤ Nat.count Nat.Prime 36266434560 :=
  join_positive_delta (a:=36019322880) (b:=36144046080) (c:=36266434560) (u:=5131081) (v:=5034766) (w:=10165847) b2240_3328 b3328_4401 (by decide)
theorem b0_4401 : Nat.count Nat.Prime 35763118080+20708434 ≤ Nat.count Nat.Prime 36266434560 :=
  join_positive_delta (a:=35763118080) (b:=36019322880) (c:=36266434560) (u:=10542587) (v:=10165847) (w:=20708434) b0_2240 b2240_4401 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35763118080=1538009255 := h0
theorem c4401 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36266434560=1558717689 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36019322880=1548551842 :=
  positive_midpoint (a:=35763118080) (b:=36019322880) (c:=36266434560) (lo:=1538009255) (mid:=1548551842) (hi:=1558717689) (u:=10542587) (v:=10165847) b0_2240 b2240_4401 (c0 h0 h1) (c4401 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35894845440=1543428238 :=
  positive_midpoint (a:=35763118080) (b:=35894845440) (c:=36019322880) (lo:=1538009255) (mid:=1543428238) (hi:=1548551842) (u:=5418983) (v:=5123604) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35828981760=1540719070 :=
  positive_midpoint (a:=35763118080) (b:=35828981760) (c:=35894845440) (lo:=1538009255) (mid:=1540719070) (hi:=1543428238) (u:=2709815) (v:=2709168) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35799613440=1539510239 :=
  positive_midpoint (a:=35763118080) (b:=35799613440) (c:=35828981760) (lo:=1538009255) (mid:=1539510239) (hi:=1540719070) (u:=1500984) (v:=1208831) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35784867840=1538903270 :=
  positive_midpoint (a:=35763118080) (b:=35784867840) (c:=35799613440) (lo:=1538009255) (mid:=1538903270) (hi:=1539510239) (u:=894015) (v:=606969) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35777372160=1538594668 :=
  positive_midpoint (a:=35763118080) (b:=35777372160) (c:=35784867840) (lo:=1538009255) (mid:=1538594668) (hi:=1538903270) (u:=585413) (v:=308602) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35770245120=1538302088 :=
  positive_midpoint (a:=35763118080) (b:=35770245120) (c:=35777372160) (lo:=1538009255) (mid:=1538302088) (hi:=1538594668) (u:=292833) (v:=292580) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35791994880=1539196515 :=
  positive_midpoint (a:=35784867840) (b:=35791994880) (c:=35799613440) (lo:=1538903270) (mid:=1539196515) (hi:=1539510239) (u:=293245) (v:=313724) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35814727680=1540132307 :=
  positive_midpoint (a:=35799613440) (b:=35814727680) (c:=35828981760) (lo:=1539510239) (mid:=1540132307) (hi:=1540719070) (u:=622068) (v:=586763) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35807109120=1539819302 :=
  positive_midpoint (a:=35799613440) (b:=35807109120) (c:=35814727680) (lo:=1539510239) (mid:=1539819302) (hi:=1540132307) (u:=309063) (v:=313005) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35821977600=1540430637 :=
  positive_midpoint (a:=35814727680) (b:=35821977600) (c:=35828981760) (lo:=1540132307) (mid:=1540430637) (hi:=1540719070) (u:=298330) (v:=288433) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35865845760=1542235725 :=
  positive_midpoint (a:=35828981760) (b:=35865845760) (c:=35894845440) (lo:=1540719070) (mid:=1542235725) (hi:=1543428238) (u:=1516655) (v:=1192513) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35851591680=1541648830 :=
  positive_midpoint (a:=35828981760) (b:=35851591680) (c:=35865845760) (lo:=1540719070) (mid:=1541648830) (hi:=1542235725) (u:=929760) (v:=586895) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35843973120=1541335330 :=
  positive_midpoint (a:=35828981760) (b:=35843973120) (c:=35851591680) (lo:=1540719070) (mid:=1541335330) (hi:=1541648830) (u:=616260) (v:=313500) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35836600320=1541031970 :=
  positive_midpoint (a:=35828981760) (b:=35836600320) (c:=35843973120) (lo:=1540719070) (mid:=1541031970) (hi:=1541335330) (u:=312900) (v:=303360) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35858595840=1541937231 :=
  positive_midpoint (a:=35851591680) (b:=35858595840) (c:=35865845760) (lo:=1541648830) (mid:=1541937231) (hi:=1542235725) (u:=288401) (v:=298494) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35880468480=1542837108 :=
  positive_midpoint (a:=35865845760) (b:=35880468480) (c:=35894845440) (lo:=1542235725) (mid:=1542837108) (hi:=1543428238) (u:=601383) (v:=591130) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35873095680=1542533969 :=
  positive_midpoint (a:=35865845760) (b:=35873095680) (c:=35880468480) (lo:=1542235725) (mid:=1542533969) (hi:=1542837108) (u:=298244) (v:=303139) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35887718400=1543135070 :=
  positive_midpoint (a:=35880468480) (b:=35887718400) (c:=35894845440) (lo:=1542837108) (mid:=1543135070) (hi:=1543428238) (u:=297962) (v:=293168) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35960586240=1546134204 :=
  positive_midpoint (a:=35894845440) (b:=35960586240) (c:=36019322880) (lo:=1543428238) (mid:=1546134204) (hi:=1548551842) (u:=2705966) (v:=2417638) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35931340800=1544930798 :=
  positive_midpoint (a:=35894845440) (b:=35931340800) (c:=35960586240) (lo:=1543428238) (mid:=1544930798) (hi:=1546134204) (u:=1502560) (v:=1203406) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35916595200=1544323608 :=
  positive_midpoint (a:=35894845440) (b:=35916595200) (c:=35931340800) (lo:=1543428238) (mid:=1544323608) (hi:=1544930798) (u:=895370) (v:=607190) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35909099520=1544015016 :=
  positive_midpoint (a:=35894845440) (b:=35909099520) (c:=35916595200) (lo:=1543428238) (mid:=1544015016) (hi:=1544323608) (u:=586778) (v:=308592) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35901849600=1543716425 :=
  positive_midpoint (a:=35894845440) (b:=35901849600) (c:=35909099520) (lo:=1543428238) (mid:=1543716425) (hi:=1544015016) (u:=288187) (v:=298591) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35924090880=1544632288 :=
  positive_midpoint (a:=35916595200) (b:=35924090880) (c:=35931340800) (lo:=1544323608) (mid:=1544632288) (hi:=1544930798) (u:=308680) (v:=298510) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35945963520=1545532761 :=
  positive_midpoint (a:=35931340800) (b:=35945963520) (c:=35960586240) (lo:=1544930798) (mid:=1545532761) (hi:=1546134204) (u:=601963) (v:=601443) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35938836480=1545239332 :=
  positive_midpoint (a:=35931340800) (b:=35938836480) (c:=35945963520) (lo:=1544930798) (mid:=1545239332) (hi:=1545532761) (u:=308534) (v:=293429) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35953213440=1545831092 :=
  positive_midpoint (a:=35945963520) (b:=35953213440) (c:=35960586240) (lo:=1545532761) (mid:=1545831092) (hi:=1546134204) (u:=298331) (v:=303112) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35990077440=1547347708 :=
  positive_midpoint (a:=35960586240) (b:=35990077440) (c:=36019322880) (lo:=1546134204) (mid:=1547347708) (hi:=1548551842) (u:=1213504) (v:=1204134) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35975331840=1546740813 :=
  positive_midpoint (a:=35960586240) (b:=35975331840) (c:=35990077440) (lo:=1546134204) (mid:=1546740813) (hi:=1547347708) (u:=606609) (v:=606895) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35967836160=1546432308 :=
  positive_midpoint (a:=35960586240) (b:=35967836160) (c:=35975331840) (lo:=1546134204) (mid:=1546432308) (hi:=1546740813) (u:=298104) (v:=308505) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35982950400=1547054320 :=
  positive_midpoint (a:=35975331840) (b:=35982950400) (c:=35990077440) (lo:=1546740813) (mid:=1547054320) (hi:=1547347708) (u:=313507) (v:=293388) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36004700160=1547950056 :=
  positive_midpoint (a:=35990077440) (b:=36004700160) (c:=36019322880) (lo:=1547347708) (mid:=1547950056) (hi:=1548551842) (u:=602348) (v:=601786) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 35997573120=1547656788 :=
  positive_midpoint (a:=35990077440) (b:=35997573120) (c:=36004700160) (lo:=1547347708) (mid:=1547656788) (hi:=1547950056) (u:=309080) (v:=293268) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36012072960=1548253394 :=
  positive_midpoint (a:=36004700160) (b:=36012072960) (c:=36019322880) (lo:=1547950056) (mid:=1548253394) (hi:=1548551842) (u:=303338) (v:=298448) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36144046080=1553682923 :=
  positive_midpoint (a:=36019322880) (b:=36144046080) (c:=36266434560) (lo:=1548551842) (mid:=1553682923) (hi:=1558717689) (u:=5131081) (v:=5034766) b2240_3328 b3328_4401 (c2240 h0 h1) (c4401 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36085555200=1551276411 :=
  positive_midpoint (a:=36019322880) (b:=36085555200) (c:=36144046080) (lo:=1548551842) (mid:=1551276411) (hi:=1553682923) (u:=2724569) (v:=2406512) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36056309760=1550074011 :=
  positive_midpoint (a:=36019322880) (b:=36056309760) (c:=36085555200) (lo:=1548551842) (mid:=1550074011) (hi:=1551276411) (u:=1522169) (v:=1202400) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36041318400=1549457334 :=
  positive_midpoint (a:=36019322880) (b:=36041318400) (c:=36056309760) (lo:=1548551842) (mid:=1549457334) (hi:=1550074011) (u:=905492) (v:=616677) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36033945600=1549153729 :=
  positive_midpoint (a:=36019322880) (b:=36033945600) (c:=36041318400) (lo:=1548551842) (mid:=1549153729) (hi:=1549457334) (u:=601887) (v:=303605) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36026572800=1548850442 :=
  positive_midpoint (a:=36019322880) (b:=36026572800) (c:=36033945600) (lo:=1548551842) (mid:=1548850442) (hi:=1549153729) (u:=298600) (v:=303287) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36048691200=1549760874 :=
  positive_midpoint (a:=36041318400) (b:=36048691200) (c:=36056309760) (lo:=1549457334) (mid:=1549760874) (hi:=1550074011) (u:=303540) (v:=313137) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36070932480=1550675100 :=
  positive_midpoint (a:=36056309760) (b:=36070932480) (c:=36085555200) (lo:=1550074011) (mid:=1550675100) (hi:=1551276411) (u:=601089) (v:=601311) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36063682560=1550376929 :=
  positive_midpoint (a:=36056309760) (b:=36063682560) (c:=36070932480) (lo:=1550074011) (mid:=1550376929) (hi:=1550675100) (u:=302918) (v:=298171) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36078059520=1550968069 :=
  positive_midpoint (a:=36070932480) (b:=36078059520) (c:=36085555200) (lo:=1550675100) (mid:=1550968069) (hi:=1551276411) (u:=292969) (v:=308342) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36114800640=1552480098 :=
  positive_midpoint (a:=36085555200) (b:=36114800640) (c:=36144046080) (lo:=1551276411) (mid:=1552480098) (hi:=1553682923) (u:=1203687) (v:=1202825) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36100300800=1551883200 :=
  positive_midpoint (a:=36085555200) (b:=36100300800) (c:=36114800640) (lo:=1551276411) (mid:=1551883200) (hi:=1552480098) (u:=606789) (v:=596898) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36092874184=1551577927 :=
  positive_midpoint (a:=36085555200) (b:=36092874184) (c:=36100300800) (lo:=1551276411) (mid:=1551577927) (hi:=1551883200) (u:=301516) (v:=305273) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36107673600=1552186440 :=
  positive_midpoint (a:=36100300800) (b:=36107673600) (c:=36114800640) (lo:=1551883200) (mid:=1552186440) (hi:=1552480098) (u:=303240) (v:=293658) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36129423360=1553081079 :=
  positive_midpoint (a:=36114800640) (b:=36129423360) (c:=36144046080) (lo:=1552480098) (mid:=1553081079) (hi:=1553682923) (u:=600981) (v:=601844) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36122173440=1552783296 :=
  positive_midpoint (a:=36114800640) (b:=36122173440) (c:=36129423360) (lo:=1552480098) (mid:=1552783296) (hi:=1553081079) (u:=303198) (v:=297783) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36136673280=1553379564 :=
  positive_midpoint (a:=36129423360) (b:=36136673280) (c:=36144046080) (lo:=1553081079) (mid:=1553379564) (hi:=1553682923) (u:=298485) (v:=303359) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36209664000=1556382408 :=
  positive_midpoint (a:=36144046080) (b:=36209664000) (c:=36266434560) (lo:=1553682923) (mid:=1556382408) (hi:=1558717689) (u:=2699485) (v:=2335281) b3328_3904 b3904_4401 (c3328 h0 h1) (c4401 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36180787200=1555194484 :=
  positive_midpoint (a:=36144046080) (b:=36180787200) (c:=36209664000) (lo:=1553682923) (mid:=1555194484) (hi:=1556382408) (u:=1511561) (v:=1187924) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36166041600=1554587497 :=
  positive_midpoint (a:=36144046080) (b:=36166041600) (c:=36180787200) (lo:=1553682923) (mid:=1554587497) (hi:=1555194484) (u:=904574) (v:=606987) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36158791680=1554289372 :=
  positive_midpoint (a:=36144046080) (b:=36158791680) (c:=36166041600) (lo:=1553682923) (mid:=1554289372) (hi:=1554587497) (u:=606449) (v:=298125) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36151541760=1553991174 :=
  positive_midpoint (a:=36144046080) (b:=36151541760) (c:=36158791680) (lo:=1553682923) (mid:=1553991174) (hi:=1554289372) (u:=308251) (v:=298198) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36173291520=1554885942 :=
  positive_midpoint (a:=36166041600) (b:=36173291520) (c:=36180787200) (lo:=1554587497) (mid:=1554885942) (hi:=1555194484) (u:=298445) (v:=308542) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36195287040=1555790838 :=
  positive_midpoint (a:=36180787200) (b:=36195287040) (c:=36209664000) (lo:=1555194484) (mid:=1555790838) (hi:=1556382408) (u:=596354) (v:=591570) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36187791360=1555482303 :=
  positive_midpoint (a:=36180787200) (b:=36187791360) (c:=36195287040) (lo:=1555194484) (mid:=1555482303) (hi:=1555790838) (u:=287819) (v:=308535) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36202414080=1556084450 :=
  positive_midpoint (a:=36195287040) (b:=36202414080) (c:=36209664000) (lo:=1555790838) (mid:=1556084450) (hi:=1556382408) (u:=293612) (v:=297958) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36238786560=1557580618 :=
  positive_midpoint (a:=36209664000) (b:=36238786560) (c:=36266434560) (lo:=1556382408) (mid:=1557580618) (hi:=1558717689) (u:=1198210) (v:=1137071) b3904_4160 b4160_4401 (c3904 h0 h1) (c4401 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36224655360=1556999210 :=
  positive_midpoint (a:=36209664000) (b:=36224655360) (c:=36238786560) (lo:=1556382408) (mid:=1556999210) (hi:=1557580618) (u:=616802) (v:=581408) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36217159680=1556690903 :=
  positive_midpoint (a:=36209664000) (b:=36217159680) (c:=36224655360) (lo:=1556382408) (mid:=1556690903) (hi:=1556999210) (u:=308495) (v:=308307) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36231536640=1557282094 :=
  positive_midpoint (a:=36224655360) (b:=36231536640) (c:=36238786560) (lo:=1556999210) (mid:=1557282094) (hi:=1557580618) (u:=282884) (v:=298524) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36253294519=1558176844 :=
  positive_midpoint (a:=36238786560) (b:=36253294519) (c:=36266434560) (lo:=1557580618) (mid:=1558176844) (hi:=1558717689) (u:=596226) (v:=540845) b4160_4288 b4288_4401 (c4160 h0 h1) (c4401 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36245667840=1557863182 :=
  positive_midpoint (a:=36238786560) (b:=36245667840) (c:=36253294519) (lo:=1557580618) (mid:=1557863182) (hi:=1558176844) (u:=282564) (v:=313662) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 35763118080=1538009255) (h1 : Nat.count Nat.Prime 36266434560=1558717689) : Nat.count Nat.Prime 36260782080=1558484717 :=
  positive_midpoint (a:=36253294519) (b:=36260782080) (c:=36266434560) (lo:=1558176844) (mid:=1558484717) (hi:=1558717689) (u:=307873) (v:=232972) b4288_4352 b4352_4401 (c4288 h0 h1) (c4401 h0 h1) (by decide) (by decide)
end ConfirmedCensus35763118080To36266434560
