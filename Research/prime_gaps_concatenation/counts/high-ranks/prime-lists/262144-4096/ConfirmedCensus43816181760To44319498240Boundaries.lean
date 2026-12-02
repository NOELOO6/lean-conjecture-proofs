module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Bounds0
import ConfirmedCensus43816181760To44319498240Bounds1
import ConfirmedCensus43816181760To44319498240Bounds10
import ConfirmedCensus43816181760To44319498240Bounds11
import ConfirmedCensus43816181760To44319498240Bounds12
import ConfirmedCensus43816181760To44319498240Bounds13
import ConfirmedCensus43816181760To44319498240Bounds14
import ConfirmedCensus43816181760To44319498240Bounds15
import ConfirmedCensus43816181760To44319498240Bounds16
import ConfirmedCensus43816181760To44319498240Bounds17
import ConfirmedCensus43816181760To44319498240Bounds18
import ConfirmedCensus43816181760To44319498240Bounds19
import ConfirmedCensus43816181760To44319498240Bounds2
import ConfirmedCensus43816181760To44319498240Bounds20
import ConfirmedCensus43816181760To44319498240Bounds21
import ConfirmedCensus43816181760To44319498240Bounds22
import ConfirmedCensus43816181760To44319498240Bounds23
import ConfirmedCensus43816181760To44319498240Bounds24
import ConfirmedCensus43816181760To44319498240Bounds25
import ConfirmedCensus43816181760To44319498240Bounds26
import ConfirmedCensus43816181760To44319498240Bounds27
import ConfirmedCensus43816181760To44319498240Bounds28
import ConfirmedCensus43816181760To44319498240Bounds29
import ConfirmedCensus43816181760To44319498240Bounds3
import ConfirmedCensus43816181760To44319498240Bounds30
import ConfirmedCensus43816181760To44319498240Bounds31
import ConfirmedCensus43816181760To44319498240Bounds32
import ConfirmedCensus43816181760To44319498240Bounds33
import ConfirmedCensus43816181760To44319498240Bounds34
import ConfirmedCensus43816181760To44319498240Bounds35
import ConfirmedCensus43816181760To44319498240Bounds36
import ConfirmedCensus43816181760To44319498240Bounds37
import ConfirmedCensus43816181760To44319498240Bounds38
import ConfirmedCensus43816181760To44319498240Bounds39
import ConfirmedCensus43816181760To44319498240Bounds4
import ConfirmedCensus43816181760To44319498240Bounds40
import ConfirmedCensus43816181760To44319498240Bounds41
import ConfirmedCensus43816181760To44319498240Bounds42
import ConfirmedCensus43816181760To44319498240Bounds43
import ConfirmedCensus43816181760To44319498240Bounds44
import ConfirmedCensus43816181760To44319498240Bounds45
import ConfirmedCensus43816181760To44319498240Bounds46
import ConfirmedCensus43816181760To44319498240Bounds47
import ConfirmedCensus43816181760To44319498240Bounds48
import ConfirmedCensus43816181760To44319498240Bounds49
import ConfirmedCensus43816181760To44319498240Bounds5
import ConfirmedCensus43816181760To44319498240Bounds50
import ConfirmedCensus43816181760To44319498240Bounds51
import ConfirmedCensus43816181760To44319498240Bounds52
import ConfirmedCensus43816181760To44319498240Bounds53
import ConfirmedCensus43816181760To44319498240Bounds54
import ConfirmedCensus43816181760To44319498240Bounds55
import ConfirmedCensus43816181760To44319498240Bounds56
import ConfirmedCensus43816181760To44319498240Bounds57
import ConfirmedCensus43816181760To44319498240Bounds58
import ConfirmedCensus43816181760To44319498240Bounds59
import ConfirmedCensus43816181760To44319498240Bounds6
import ConfirmedCensus43816181760To44319498240Bounds60
import ConfirmedCensus43816181760To44319498240Bounds61
import ConfirmedCensus43816181760To44319498240Bounds62
import ConfirmedCensus43816181760To44319498240Bounds63
import ConfirmedCensus43816181760To44319498240Bounds64
import ConfirmedCensus43816181760To44319498240Bounds65
import ConfirmedCensus43816181760To44319498240Bounds66
import ConfirmedCensus43816181760To44319498240Bounds67
import ConfirmedCensus43816181760To44319498240Bounds7
import ConfirmedCensus43816181760To44319498240Bounds8
import ConfirmedCensus43816181760To44319498240Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem b0_128 : Nat.count Nat.Prime 43816181760+611905 ≤ Nat.count Nat.Prime 43831173120 :=
  join_positive_delta (a:=43816181760) (b:=43823431680) (c:=43831173120) (u:=295875) (v:=316030) (w:=611905) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 43816181760+912897 ≤ Nat.count Nat.Prime 43838545920 :=
  join_positive_delta (a:=43816181760) (b:=43831173120) (c:=43838545920) (u:=611905) (v:=300992) (w:=912897) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 43838545920+616256 ≤ Nat.count Nat.Prime 43853660160 :=
  join_positive_delta (a:=43838545920) (b:=43846041600) (c:=43853660160) (u:=306003) (v:=310253) (w:=616256) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 43816181760+1529153 ≤ Nat.count Nat.Prime 43853660160 :=
  join_positive_delta (a:=43816181760) (b:=43838545920) (c:=43853660160) (u:=912897) (v:=616256) (w:=1529153) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 43853660160+616914 ≤ Nat.count Nat.Prime 43868774400 :=
  join_positive_delta (a:=43853660160) (b:=43861155840) (c:=43868774400) (u:=305941) (v:=310973) (w:=616914) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 43868774400+625537 ≤ Nat.count Nat.Prime 43884093333 :=
  join_positive_delta (a:=43868774400) (b:=43876392960) (c:=43884093333) (u:=311368) (v:=314169) (w:=625537) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 43853660160+1242451 ≤ Nat.count Nat.Prime 43884093333 :=
  join_positive_delta (a:=43853660160) (b:=43868774400) (c:=43884093333) (u:=616914) (v:=625537) (w:=1242451) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 43816181760+2771604 ≤ Nat.count Nat.Prime 43884093333 :=
  join_positive_delta (a:=43816181760) (b:=43853660160) (c:=43884093333) (u:=1529153) (v:=1242451) (w:=2771604) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 43884093333+618488 ≤ Nat.count Nat.Prime 43899248640 :=
  join_positive_delta (a:=43884093333) (b:=43891630080) (c:=43899248640) (u:=307689) (v:=310799) (w:=618488) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 43899248640+621483 ≤ Nat.count Nat.Prime 43914485760 :=
  join_positive_delta (a:=43899248640) (b:=43906990080) (c:=43914485760) (u:=315449) (v:=306034) (w:=621483) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 43884093333+1239971 ≤ Nat.count Nat.Prime 43914485760 :=
  join_positive_delta (a:=43884093333) (b:=43899248640) (c:=43914485760) (u:=618488) (v:=621483) (w:=1239971) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 43914485760+606275 ≤ Nat.count Nat.Prime 43929354240 :=
  join_positive_delta (a:=43914485760) (b:=43921981440) (c:=43929354240) (u:=305659) (v:=300616) (w:=606275) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 43929354240+591380 ≤ Nat.count Nat.Prime 43943854080 :=
  join_positive_delta (a:=43929354240) (b:=43936604160) (c:=43943854080) (u:=295430) (v:=295950) (w:=591380) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 43914485760+1197655 ≤ Nat.count Nat.Prime 43943854080 :=
  join_positive_delta (a:=43914485760) (b:=43929354240) (c:=43943854080) (u:=606275) (v:=591380) (w:=1197655) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 43884093333+2437626 ≤ Nat.count Nat.Prime 43943854080 :=
  join_positive_delta (a:=43884093333) (b:=43914485760) (c:=43943854080) (u:=1239971) (v:=1197655) (w:=2437626) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 43816181760+5209230 ≤ Nat.count Nat.Prime 43943854080 :=
  join_positive_delta (a:=43816181760) (b:=43884093333) (c:=43943854080) (u:=2771604) (v:=2437626) (w:=5209230) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 43943854080+601865 ≤ Nat.count Nat.Prime 43958599680 :=
  join_positive_delta (a:=43943854080) (b:=43951226880) (c:=43958599680) (u:=301036) (v:=300829) (w:=601865) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 43943854080+898069 ≤ Nat.count Nat.Prime 43965849600 :=
  join_positive_delta (a:=43943854080) (b:=43958599680) (c:=43965849600) (u:=601865) (v:=296204) (w:=898069) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 43965849600+606799 ≤ Nat.count Nat.Prime 43980718080 :=
  join_positive_delta (a:=43965849600) (b:=43973468160) (c:=43980718080) (u:=310984) (v:=295815) (w:=606799) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 43943854080+1504868 ≤ Nat.count Nat.Prime 43980718080 :=
  join_positive_delta (a:=43943854080) (b:=43965849600) (c:=43980718080) (u:=898069) (v:=606799) (w:=1504868) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 43980718080+622096 ≤ Nat.count Nat.Prime 43995955200 :=
  join_positive_delta (a:=43980718080) (b:=43988336640) (c:=43995955200) (u:=310960) (v:=311136) (w:=622096) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 43995955200+606420 ≤ Nat.count Nat.Prime 44010823680 :=
  join_positive_delta (a:=43995955200) (b:=44003450880) (c:=44010823680) (u:=305821) (v:=300599) (w:=606420) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 43980718080+1228516 ≤ Nat.count Nat.Prime 44010823680 :=
  join_positive_delta (a:=43980718080) (b:=43995955200) (c:=44010823680) (u:=622096) (v:=606420) (w:=1228516) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 43943854080+2733384 ≤ Nat.count Nat.Prime 44010823680 :=
  join_positive_delta (a:=43943854080) (b:=43980718080) (c:=44010823680) (u:=1504868) (v:=1228516) (w:=2733384) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 44010823680+601337 ≤ Nat.count Nat.Prime 44025569280 :=
  join_positive_delta (a:=44010823680) (b:=44018319360) (c:=44025569280) (u:=305754) (v:=295583) (w:=601337) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 44025569280+611594 ≤ Nat.count Nat.Prime 44040560640 :=
  join_positive_delta (a:=44025569280) (b:=44033064960) (c:=44040560640) (u:=305680) (v:=305914) (w:=611594) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 44010823680+1212931 ≤ Nat.count Nat.Prime 44040560640 :=
  join_positive_delta (a:=44010823680) (b:=44025569280) (c:=44040560640) (u:=601337) (v:=611594) (w:=1212931) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 44040560640+621569 ≤ Nat.count Nat.Prime 44055797760 :=
  join_positive_delta (a:=44040560640) (b:=44048179200) (c:=44055797760) (u:=310656) (v:=310913) (w:=621569) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 44055797760+620898 ≤ Nat.count Nat.Prime 44071034880 :=
  join_positive_delta (a:=44055797760) (b:=44063662080) (c:=44071034880) (u:=320411) (v:=300487) (w:=620898) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 44040560640+1242467 ≤ Nat.count Nat.Prime 44071034880 :=
  join_positive_delta (a:=44040560640) (b:=44055797760) (c:=44071034880) (u:=621569) (v:=620898) (w:=1242467) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 44010823680+2455398 ≤ Nat.count Nat.Prime 44071034880 :=
  join_positive_delta (a:=44010823680) (b:=44040560640) (c:=44071034880) (u:=1212931) (v:=1242467) (w:=2455398) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 43943854080+5188782 ≤ Nat.count Nat.Prime 44071034880 :=
  join_positive_delta (a:=43943854080) (b:=44010823680) (c:=44071034880) (u:=2733384) (v:=2455398) (w:=5188782) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 43816181760+10398012 ≤ Nat.count Nat.Prime 44071034880 :=
  join_positive_delta (a:=43816181760) (b:=43943854080) (c:=44071034880) (u:=5209230) (v:=5188782) (w:=10398012) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 44071034880+622349 ≤ Nat.count Nat.Prime 44086272000 :=
  join_positive_delta (a:=44071034880) (b:=44078530560) (c:=44086272000) (u:=306192) (v:=316157) (w:=622349) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 44071034880+918620 ≤ Nat.count Nat.Prime 44093521920 :=
  join_positive_delta (a:=44071034880) (b:=44086272000) (c:=44093521920) (u:=622349) (v:=296271) (w:=918620) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 44093521920+612118 ≤ Nat.count Nat.Prime 44108513280 :=
  join_positive_delta (a:=44093521920) (b:=44100849824) (c:=44108513280) (u:=299313) (v:=312805) (w:=612118) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 44071034880+1530738 ≤ Nat.count Nat.Prime 44108513280 :=
  join_positive_delta (a:=44071034880) (b:=44093521920) (c:=44108513280) (u:=918620) (v:=612118) (w:=1530738) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 44108513280+606439 ≤ Nat.count Nat.Prime 44123381760 :=
  join_positive_delta (a:=44108513280) (b:=44116131840) (c:=44123381760) (u:=311071) (v:=295368) (w:=606439) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 44123381760+611388 ≤ Nat.count Nat.Prime 44138373120 :=
  join_positive_delta (a:=44123381760) (b:=44130631680) (c:=44138373120) (u:=295537) (v:=315851) (w:=611388) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 44108513280+1217827 ≤ Nat.count Nat.Prime 44138373120 :=
  join_positive_delta (a:=44108513280) (b:=44123381760) (c:=44138373120) (u:=606439) (v:=611388) (w:=1217827) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 44071034880+2748565 ≤ Nat.count Nat.Prime 44138373120 :=
  join_positive_delta (a:=44071034880) (b:=44108513280) (c:=44138373120) (u:=1530738) (v:=1217827) (w:=2748565) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 44138373120+611061 ≤ Nat.count Nat.Prime 44153364480 :=
  join_positive_delta (a:=44138373120) (b:=44145745920) (c:=44153364480) (u:=300656) (v:=310405) (w:=611061) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 44153364480+606855 ≤ Nat.count Nat.Prime 44168232960 :=
  join_positive_delta (a:=44153364480) (b:=44160737280) (c:=44168232960) (u:=301069) (v:=305786) (w:=606855) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 44138373120+1217916 ≤ Nat.count Nat.Prime 44168232960 :=
  join_positive_delta (a:=44138373120) (b:=44153364480) (c:=44168232960) (u:=611061) (v:=606855) (w:=1217916) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 44168232960+611963 ≤ Nat.count Nat.Prime 44183224320 :=
  join_positive_delta (a:=44168232960) (b:=44175728640) (c:=44183224320) (u:=306018) (v:=305945) (w:=611963) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 44183224320+621783 ≤ Nat.count Nat.Prime 44198461440 :=
  join_positive_delta (a:=44183224320) (b:=44190842880) (c:=44198461440) (u:=311167) (v:=310616) (w:=621783) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 44168232960+1233746 ≤ Nat.count Nat.Prime 44198461440 :=
  join_positive_delta (a:=44168232960) (b:=44183224320) (c:=44198461440) (u:=611963) (v:=621783) (w:=1233746) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 44138373120+2451662 ≤ Nat.count Nat.Prime 44198461440 :=
  join_positive_delta (a:=44138373120) (b:=44168232960) (c:=44198461440) (u:=1217916) (v:=1233746) (w:=2451662) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 44071034880+5200227 ≤ Nat.count Nat.Prime 44198461440 :=
  join_positive_delta (a:=44071034880) (b:=44138373120) (c:=44198461440) (u:=2748565) (v:=2451662) (w:=5200227) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 44198461440+606825 ≤ Nat.count Nat.Prime 44213329920 :=
  join_positive_delta (a:=44198461440) (b:=44205957120) (c:=44213329920) (u:=305732) (v:=301093) (w:=606825) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 44198461440+917926 ≤ Nat.count Nat.Prime 44220948480 :=
  join_positive_delta (a:=44198461440) (b:=44213329920) (c:=44220948480) (u:=606825) (v:=311101) (w:=917926) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 44220948480+606647 ≤ Nat.count Nat.Prime 44235816960 :=
  join_positive_delta (a:=44220948480) (b:=44228321280) (c:=44235816960) (u:=300986) (v:=305661) (w:=606647) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 44198461440+1524573 ≤ Nat.count Nat.Prime 44235816960 :=
  join_positive_delta (a:=44198461440) (b:=44220948480) (c:=44235816960) (u:=917926) (v:=606647) (w:=1524573) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 44235816960+616717 ≤ Nat.count Nat.Prime 44250931200 :=
  join_positive_delta (a:=44235816960) (b:=44243558400) (c:=44250931200) (u:=315553) (v:=301164) (w:=616717) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 44250931200+601497 ≤ Nat.count Nat.Prime 44265676800 :=
  join_positive_delta (a:=44250931200) (b:=44258304000) (c:=44265676800) (u:=300482) (v:=301015) (w:=601497) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 44235816960+1218214 ≤ Nat.count Nat.Prime 44265676800 :=
  join_positive_delta (a:=44235816960) (b:=44250931200) (c:=44265676800) (u:=616717) (v:=601497) (w:=1218214) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 44198461440+2742787 ≤ Nat.count Nat.Prime 44265676800 :=
  join_positive_delta (a:=44198461440) (b:=44235816960) (c:=44265676800) (u:=1524573) (v:=1218214) (w:=2742787) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 44265676800+621445 ≤ Nat.count Nat.Prime 44280913920 :=
  join_positive_delta (a:=44265676800) (b:=44273295360) (c:=44280913920) (u:=310397) (v:=311048) (w:=621445) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 44280913920+606317 ≤ Nat.count Nat.Prime 44295782400 :=
  join_positive_delta (a:=44280913920) (b:=44288409600) (c:=44295782400) (u:=305640) (v:=300677) (w:=606317) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 44265676800+1227762 ≤ Nat.count Nat.Prime 44295782400 :=
  join_positive_delta (a:=44265676800) (b:=44280913920) (c:=44295782400) (u:=621445) (v:=606317) (w:=1227762) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 44295782400+606759 ≤ Nat.count Nat.Prime 44310650880 :=
  join_positive_delta (a:=44295782400) (b:=44303155200) (c:=44310650880) (u:=300644) (v:=306115) (w:=606759) b4096_4160 b4160_4224 (by decide)
theorem b4224_4298 : Nat.count Nat.Prime 44310650880+361093 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44310650880) (b:=44318392320) (c:=44319498240) (u:=315772) (v:=45321) (w:=361093) b4224_4288 b4288_4298 (by decide)
theorem b4096_4298 : Nat.count Nat.Prime 44295782400+967852 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44295782400) (b:=44310650880) (c:=44319498240) (u:=606759) (v:=361093) (w:=967852) b4096_4224 b4224_4298 (by decide)
theorem b3840_4298 : Nat.count Nat.Prime 44265676800+2195614 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44265676800) (b:=44295782400) (c:=44319498240) (u:=1227762) (v:=967852) (w:=2195614) b3840_4096 b4096_4298 (by decide)
theorem b3264_4298 : Nat.count Nat.Prime 44198461440+4938401 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44198461440) (b:=44265676800) (c:=44319498240) (u:=2742787) (v:=2195614) (w:=4938401) b3264_3840 b3840_4298 (by decide)
theorem b2176_4298 : Nat.count Nat.Prime 44071034880+10138628 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44071034880) (b:=44198461440) (c:=44319498240) (u:=5200227) (v:=4938401) (w:=10138628) b2176_3264 b3264_4298 (by decide)
theorem b0_4298 : Nat.count Nat.Prime 43816181760+20536640 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=43816181760) (b:=44071034880) (c:=44319498240) (u:=10398012) (v:=10138628) (w:=20536640) b0_2176 b2176_4298 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43816181760=1867981604 := h0
theorem c4298 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44319498240=1888518244 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44071034880=1878379616 :=
  positive_midpoint (a:=43816181760) (b:=44071034880) (c:=44319498240) (lo:=1867981604) (mid:=1878379616) (hi:=1888518244) (u:=10398012) (v:=10138628) b0_2176 b2176_4298 (c0 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43943854080=1873190834 :=
  positive_midpoint (a:=43816181760) (b:=43943854080) (c:=44071034880) (lo:=1867981604) (mid:=1873190834) (hi:=1878379616) (u:=5209230) (v:=5188782) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43884093333=1870753208 :=
  positive_midpoint (a:=43816181760) (b:=43884093333) (c:=43943854080) (lo:=1867981604) (mid:=1870753208) (hi:=1873190834) (u:=2771604) (v:=2437626) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43853660160=1869510757 :=
  positive_midpoint (a:=43816181760) (b:=43853660160) (c:=43884093333) (lo:=1867981604) (mid:=1869510757) (hi:=1870753208) (u:=1529153) (v:=1242451) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838545920=1868894501 :=
  positive_midpoint (a:=43816181760) (b:=43838545920) (c:=43853660160) (lo:=1867981604) (mid:=1868894501) (hi:=1869510757) (u:=912897) (v:=616256) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831173120=1868593509 :=
  positive_midpoint (a:=43816181760) (b:=43831173120) (c:=43838545920) (lo:=1867981604) (mid:=1868593509) (hi:=1868894501) (u:=611905) (v:=300992) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43823431680=1868277479 :=
  positive_midpoint (a:=43816181760) (b:=43823431680) (c:=43831173120) (lo:=1867981604) (mid:=1868277479) (hi:=1868593509) (u:=295875) (v:=316030) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846041600=1869200504 :=
  positive_midpoint (a:=43838545920) (b:=43846041600) (c:=43853660160) (lo:=1868894501) (mid:=1869200504) (hi:=1869510757) (u:=306003) (v:=310253) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43868774400=1870127671 :=
  positive_midpoint (a:=43853660160) (b:=43868774400) (c:=43884093333) (lo:=1869510757) (mid:=1870127671) (hi:=1870753208) (u:=616914) (v:=625537) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43861155840=1869816698 :=
  positive_midpoint (a:=43853660160) (b:=43861155840) (c:=43868774400) (lo:=1869510757) (mid:=1869816698) (hi:=1870127671) (u:=305941) (v:=310973) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43876392960=1870439039 :=
  positive_midpoint (a:=43868774400) (b:=43876392960) (c:=43884093333) (lo:=1870127671) (mid:=1870439039) (hi:=1870753208) (u:=311368) (v:=314169) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43914485760=1871993179 :=
  positive_midpoint (a:=43884093333) (b:=43914485760) (c:=43943854080) (lo:=1870753208) (mid:=1871993179) (hi:=1873190834) (u:=1239971) (v:=1197655) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43899248640=1871371696 :=
  positive_midpoint (a:=43884093333) (b:=43899248640) (c:=43914485760) (lo:=1870753208) (mid:=1871371696) (hi:=1871993179) (u:=618488) (v:=621483) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43891630080=1871060897 :=
  positive_midpoint (a:=43884093333) (b:=43891630080) (c:=43899248640) (lo:=1870753208) (mid:=1871060897) (hi:=1871371696) (u:=307689) (v:=310799) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43906990080=1871687145 :=
  positive_midpoint (a:=43899248640) (b:=43906990080) (c:=43914485760) (lo:=1871371696) (mid:=1871687145) (hi:=1871993179) (u:=315449) (v:=306034) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43929354240=1872599454 :=
  positive_midpoint (a:=43914485760) (b:=43929354240) (c:=43943854080) (lo:=1871993179) (mid:=1872599454) (hi:=1873190834) (u:=606275) (v:=591380) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43921981440=1872298838 :=
  positive_midpoint (a:=43914485760) (b:=43921981440) (c:=43929354240) (lo:=1871993179) (mid:=1872298838) (hi:=1872599454) (u:=305659) (v:=300616) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43936604160=1872894884 :=
  positive_midpoint (a:=43929354240) (b:=43936604160) (c:=43943854080) (lo:=1872599454) (mid:=1872894884) (hi:=1873190834) (u:=295430) (v:=295950) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44010823680=1875924218 :=
  positive_midpoint (a:=43943854080) (b:=44010823680) (c:=44071034880) (lo:=1873190834) (mid:=1875924218) (hi:=1878379616) (u:=2733384) (v:=2455398) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43980718080=1874695702 :=
  positive_midpoint (a:=43943854080) (b:=43980718080) (c:=44010823680) (lo:=1873190834) (mid:=1874695702) (hi:=1875924218) (u:=1504868) (v:=1228516) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43965849600=1874088903 :=
  positive_midpoint (a:=43943854080) (b:=43965849600) (c:=43980718080) (lo:=1873190834) (mid:=1874088903) (hi:=1874695702) (u:=898069) (v:=606799) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43958599680=1873792699 :=
  positive_midpoint (a:=43943854080) (b:=43958599680) (c:=43965849600) (lo:=1873190834) (mid:=1873792699) (hi:=1874088903) (u:=601865) (v:=296204) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43951226880=1873491870 :=
  positive_midpoint (a:=43943854080) (b:=43951226880) (c:=43958599680) (lo:=1873190834) (mid:=1873491870) (hi:=1873792699) (u:=301036) (v:=300829) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43973468160=1874399887 :=
  positive_midpoint (a:=43965849600) (b:=43973468160) (c:=43980718080) (lo:=1874088903) (mid:=1874399887) (hi:=1874695702) (u:=310984) (v:=295815) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43995955200=1875317798 :=
  positive_midpoint (a:=43980718080) (b:=43995955200) (c:=44010823680) (lo:=1874695702) (mid:=1875317798) (hi:=1875924218) (u:=622096) (v:=606420) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43988336640=1875006662 :=
  positive_midpoint (a:=43980718080) (b:=43988336640) (c:=43995955200) (lo:=1874695702) (mid:=1875006662) (hi:=1875317798) (u:=310960) (v:=311136) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44003450880=1875623619 :=
  positive_midpoint (a:=43995955200) (b:=44003450880) (c:=44010823680) (lo:=1875317798) (mid:=1875623619) (hi:=1875924218) (u:=305821) (v:=300599) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44040560640=1877137149 :=
  positive_midpoint (a:=44010823680) (b:=44040560640) (c:=44071034880) (lo:=1875924218) (mid:=1877137149) (hi:=1878379616) (u:=1212931) (v:=1242467) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44025569280=1876525555 :=
  positive_midpoint (a:=44010823680) (b:=44025569280) (c:=44040560640) (lo:=1875924218) (mid:=1876525555) (hi:=1877137149) (u:=601337) (v:=611594) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44018319360=1876229972 :=
  positive_midpoint (a:=44010823680) (b:=44018319360) (c:=44025569280) (lo:=1875924218) (mid:=1876229972) (hi:=1876525555) (u:=305754) (v:=295583) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44033064960=1876831235 :=
  positive_midpoint (a:=44025569280) (b:=44033064960) (c:=44040560640) (lo:=1876525555) (mid:=1876831235) (hi:=1877137149) (u:=305680) (v:=305914) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44055797760=1877758718 :=
  positive_midpoint (a:=44040560640) (b:=44055797760) (c:=44071034880) (lo:=1877137149) (mid:=1877758718) (hi:=1878379616) (u:=621569) (v:=620898) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44048179200=1877447805 :=
  positive_midpoint (a:=44040560640) (b:=44048179200) (c:=44055797760) (lo:=1877137149) (mid:=1877447805) (hi:=1877758718) (u:=310656) (v:=310913) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44063662080=1878079129 :=
  positive_midpoint (a:=44055797760) (b:=44063662080) (c:=44071034880) (lo:=1877758718) (mid:=1878079129) (hi:=1878379616) (u:=320411) (v:=300487) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44198461440=1883579843 :=
  positive_midpoint (a:=44071034880) (b:=44198461440) (c:=44319498240) (lo:=1878379616) (mid:=1883579843) (hi:=1888518244) (u:=5200227) (v:=4938401) b2176_3264 b3264_4298 (c2176 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44138373120=1881128181 :=
  positive_midpoint (a:=44071034880) (b:=44138373120) (c:=44198461440) (lo:=1878379616) (mid:=1881128181) (hi:=1883579843) (u:=2748565) (v:=2451662) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44108513280=1879910354 :=
  positive_midpoint (a:=44071034880) (b:=44108513280) (c:=44138373120) (lo:=1878379616) (mid:=1879910354) (hi:=1881128181) (u:=1530738) (v:=1217827) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44093521920=1879298236 :=
  positive_midpoint (a:=44071034880) (b:=44093521920) (c:=44108513280) (lo:=1878379616) (mid:=1879298236) (hi:=1879910354) (u:=918620) (v:=612118) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44086272000=1879001965 :=
  positive_midpoint (a:=44071034880) (b:=44086272000) (c:=44093521920) (lo:=1878379616) (mid:=1879001965) (hi:=1879298236) (u:=622349) (v:=296271) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44078530560=1878685808 :=
  positive_midpoint (a:=44071034880) (b:=44078530560) (c:=44086272000) (lo:=1878379616) (mid:=1878685808) (hi:=1879001965) (u:=306192) (v:=316157) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44100849824=1879597549 :=
  positive_midpoint (a:=44093521920) (b:=44100849824) (c:=44108513280) (lo:=1879298236) (mid:=1879597549) (hi:=1879910354) (u:=299313) (v:=312805) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44123381760=1880516793 :=
  positive_midpoint (a:=44108513280) (b:=44123381760) (c:=44138373120) (lo:=1879910354) (mid:=1880516793) (hi:=1881128181) (u:=606439) (v:=611388) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44116131840=1880221425 :=
  positive_midpoint (a:=44108513280) (b:=44116131840) (c:=44123381760) (lo:=1879910354) (mid:=1880221425) (hi:=1880516793) (u:=311071) (v:=295368) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44130631680=1880812330 :=
  positive_midpoint (a:=44123381760) (b:=44130631680) (c:=44138373120) (lo:=1880516793) (mid:=1880812330) (hi:=1881128181) (u:=295537) (v:=315851) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44168232960=1882346097 :=
  positive_midpoint (a:=44138373120) (b:=44168232960) (c:=44198461440) (lo:=1881128181) (mid:=1882346097) (hi:=1883579843) (u:=1217916) (v:=1233746) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44153364480=1881739242 :=
  positive_midpoint (a:=44138373120) (b:=44153364480) (c:=44168232960) (lo:=1881128181) (mid:=1881739242) (hi:=1882346097) (u:=611061) (v:=606855) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44145745920=1881428837 :=
  positive_midpoint (a:=44138373120) (b:=44145745920) (c:=44153364480) (lo:=1881128181) (mid:=1881428837) (hi:=1881739242) (u:=300656) (v:=310405) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44160737280=1882040311 :=
  positive_midpoint (a:=44153364480) (b:=44160737280) (c:=44168232960) (lo:=1881739242) (mid:=1882040311) (hi:=1882346097) (u:=301069) (v:=305786) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44183224320=1882958060 :=
  positive_midpoint (a:=44168232960) (b:=44183224320) (c:=44198461440) (lo:=1882346097) (mid:=1882958060) (hi:=1883579843) (u:=611963) (v:=621783) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44175728640=1882652115 :=
  positive_midpoint (a:=44168232960) (b:=44175728640) (c:=44183224320) (lo:=1882346097) (mid:=1882652115) (hi:=1882958060) (u:=306018) (v:=305945) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44190842880=1883269227 :=
  positive_midpoint (a:=44183224320) (b:=44190842880) (c:=44198461440) (lo:=1882958060) (mid:=1883269227) (hi:=1883579843) (u:=311167) (v:=310616) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44265676800=1886322630 :=
  positive_midpoint (a:=44198461440) (b:=44265676800) (c:=44319498240) (lo:=1883579843) (mid:=1886322630) (hi:=1888518244) (u:=2742787) (v:=2195614) b3264_3840 b3840_4298 (c3264 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44235816960=1885104416 :=
  positive_midpoint (a:=44198461440) (b:=44235816960) (c:=44265676800) (lo:=1883579843) (mid:=1885104416) (hi:=1886322630) (u:=1524573) (v:=1218214) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44220948480=1884497769 :=
  positive_midpoint (a:=44198461440) (b:=44220948480) (c:=44235816960) (lo:=1883579843) (mid:=1884497769) (hi:=1885104416) (u:=917926) (v:=606647) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44213329920=1884186668 :=
  positive_midpoint (a:=44198461440) (b:=44213329920) (c:=44220948480) (lo:=1883579843) (mid:=1884186668) (hi:=1884497769) (u:=606825) (v:=311101) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44205957120=1883885575 :=
  positive_midpoint (a:=44198461440) (b:=44205957120) (c:=44213329920) (lo:=1883579843) (mid:=1883885575) (hi:=1884186668) (u:=305732) (v:=301093) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44228321280=1884798755 :=
  positive_midpoint (a:=44220948480) (b:=44228321280) (c:=44235816960) (lo:=1884497769) (mid:=1884798755) (hi:=1885104416) (u:=300986) (v:=305661) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44250931200=1885721133 :=
  positive_midpoint (a:=44235816960) (b:=44250931200) (c:=44265676800) (lo:=1885104416) (mid:=1885721133) (hi:=1886322630) (u:=616717) (v:=601497) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44243558400=1885419969 :=
  positive_midpoint (a:=44235816960) (b:=44243558400) (c:=44250931200) (lo:=1885104416) (mid:=1885419969) (hi:=1885721133) (u:=315553) (v:=301164) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44258304000=1886021615 :=
  positive_midpoint (a:=44250931200) (b:=44258304000) (c:=44265676800) (lo:=1885721133) (mid:=1886021615) (hi:=1886322630) (u:=300482) (v:=301015) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44295782400=1887550392 :=
  positive_midpoint (a:=44265676800) (b:=44295782400) (c:=44319498240) (lo:=1886322630) (mid:=1887550392) (hi:=1888518244) (u:=1227762) (v:=967852) b3840_4096 b4096_4298 (c3840 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44280913920=1886944075 :=
  positive_midpoint (a:=44265676800) (b:=44280913920) (c:=44295782400) (lo:=1886322630) (mid:=1886944075) (hi:=1887550392) (u:=621445) (v:=606317) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44273295360=1886633027 :=
  positive_midpoint (a:=44265676800) (b:=44273295360) (c:=44280913920) (lo:=1886322630) (mid:=1886633027) (hi:=1886944075) (u:=310397) (v:=311048) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44288409600=1887249715 :=
  positive_midpoint (a:=44280913920) (b:=44288409600) (c:=44295782400) (lo:=1886944075) (mid:=1887249715) (hi:=1887550392) (u:=305640) (v:=300677) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44310650880=1888157151 :=
  positive_midpoint (a:=44295782400) (b:=44310650880) (c:=44319498240) (lo:=1887550392) (mid:=1888157151) (hi:=1888518244) (u:=606759) (v:=361093) b4096_4224 b4224_4298 (c4096 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44303155200=1887851036 :=
  positive_midpoint (a:=44295782400) (b:=44303155200) (c:=44310650880) (lo:=1887550392) (mid:=1887851036) (hi:=1888157151) (u:=300644) (v:=306115) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44318392320=1888472923 :=
  positive_midpoint (a:=44310650880) (b:=44318392320) (c:=44319498240) (lo:=1888157151) (mid:=1888472923) (hi:=1888518244) (u:=315772) (v:=45321) b4224_4288 b4288_4298 (c4224 h0 h1) (c4298 h0 h1) (by decide) (by decide)
end ConfirmedCensus43816181760To44319498240
