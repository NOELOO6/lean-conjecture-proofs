module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Bounds0
import ConfirmedCensus18650357760To19153674240Bounds1
import ConfirmedCensus18650357760To19153674240Bounds10
import ConfirmedCensus18650357760To19153674240Bounds11
import ConfirmedCensus18650357760To19153674240Bounds12
import ConfirmedCensus18650357760To19153674240Bounds13
import ConfirmedCensus18650357760To19153674240Bounds14
import ConfirmedCensus18650357760To19153674240Bounds15
import ConfirmedCensus18650357760To19153674240Bounds16
import ConfirmedCensus18650357760To19153674240Bounds17
import ConfirmedCensus18650357760To19153674240Bounds18
import ConfirmedCensus18650357760To19153674240Bounds19
import ConfirmedCensus18650357760To19153674240Bounds2
import ConfirmedCensus18650357760To19153674240Bounds20
import ConfirmedCensus18650357760To19153674240Bounds21
import ConfirmedCensus18650357760To19153674240Bounds22
import ConfirmedCensus18650357760To19153674240Bounds23
import ConfirmedCensus18650357760To19153674240Bounds24
import ConfirmedCensus18650357760To19153674240Bounds25
import ConfirmedCensus18650357760To19153674240Bounds26
import ConfirmedCensus18650357760To19153674240Bounds27
import ConfirmedCensus18650357760To19153674240Bounds28
import ConfirmedCensus18650357760To19153674240Bounds29
import ConfirmedCensus18650357760To19153674240Bounds3
import ConfirmedCensus18650357760To19153674240Bounds30
import ConfirmedCensus18650357760To19153674240Bounds31
import ConfirmedCensus18650357760To19153674240Bounds32
import ConfirmedCensus18650357760To19153674240Bounds33
import ConfirmedCensus18650357760To19153674240Bounds34
import ConfirmedCensus18650357760To19153674240Bounds35
import ConfirmedCensus18650357760To19153674240Bounds36
import ConfirmedCensus18650357760To19153674240Bounds37
import ConfirmedCensus18650357760To19153674240Bounds38
import ConfirmedCensus18650357760To19153674240Bounds39
import ConfirmedCensus18650357760To19153674240Bounds4
import ConfirmedCensus18650357760To19153674240Bounds40
import ConfirmedCensus18650357760To19153674240Bounds41
import ConfirmedCensus18650357760To19153674240Bounds42
import ConfirmedCensus18650357760To19153674240Bounds43
import ConfirmedCensus18650357760To19153674240Bounds44
import ConfirmedCensus18650357760To19153674240Bounds45
import ConfirmedCensus18650357760To19153674240Bounds46
import ConfirmedCensus18650357760To19153674240Bounds47
import ConfirmedCensus18650357760To19153674240Bounds48
import ConfirmedCensus18650357760To19153674240Bounds49
import ConfirmedCensus18650357760To19153674240Bounds5
import ConfirmedCensus18650357760To19153674240Bounds50
import ConfirmedCensus18650357760To19153674240Bounds51
import ConfirmedCensus18650357760To19153674240Bounds52
import ConfirmedCensus18650357760To19153674240Bounds53
import ConfirmedCensus18650357760To19153674240Bounds54
import ConfirmedCensus18650357760To19153674240Bounds55
import ConfirmedCensus18650357760To19153674240Bounds56
import ConfirmedCensus18650357760To19153674240Bounds57
import ConfirmedCensus18650357760To19153674240Bounds58
import ConfirmedCensus18650357760To19153674240Bounds59
import ConfirmedCensus18650357760To19153674240Bounds6
import ConfirmedCensus18650357760To19153674240Bounds60
import ConfirmedCensus18650357760To19153674240Bounds61
import ConfirmedCensus18650357760To19153674240Bounds62
import ConfirmedCensus18650357760To19153674240Bounds63
import ConfirmedCensus18650357760To19153674240Bounds64
import ConfirmedCensus18650357760To19153674240Bounds65
import ConfirmedCensus18650357760To19153674240Bounds66
import ConfirmedCensus18650357760To19153674240Bounds67
import ConfirmedCensus18650357760To19153674240Bounds68
import ConfirmedCensus18650357760To19153674240Bounds69
import ConfirmedCensus18650357760To19153674240Bounds7
import ConfirmedCensus18650357760To19153674240Bounds70
import ConfirmedCensus18650357760To19153674240Bounds71
import ConfirmedCensus18650357760To19153674240Bounds72
import ConfirmedCensus18650357760To19153674240Bounds73
import ConfirmedCensus18650357760To19153674240Bounds74
import ConfirmedCensus18650357760To19153674240Bounds75
import ConfirmedCensus18650357760To19153674240Bounds76
import ConfirmedCensus18650357760To19153674240Bounds77
import ConfirmedCensus18650357760To19153674240Bounds78
import ConfirmedCensus18650357760To19153674240Bounds79
import ConfirmedCensus18650357760To19153674240Bounds8
import ConfirmedCensus18650357760To19153674240Bounds80
import ConfirmedCensus18650357760To19153674240Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem b0_128 : Nat.count Nat.Prime 18650357760+529790 ≤ Nat.count Nat.Prime 18662891520 :=
  join_positive_delta (a:=18650357760) (b:=18656624640) (c:=18662891520) (u:=264712) (v:=265078) (w:=529790) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 18650357760+789357 ≤ Nat.count Nat.Prime 18669035520 :=
  join_positive_delta (a:=18650357760) (b:=18662891520) (c:=18669035520) (u:=529790) (v:=259567) (w:=789357) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 18669035520+540131 ≤ Nat.count Nat.Prime 18681815040 :=
  join_positive_delta (a:=18669035520) (b:=18675056640) (c:=18681815040) (u:=254331) (v:=285800) (w:=540131) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 18669035520+801490 ≤ Nat.count Nat.Prime 18687990911 :=
  join_positive_delta (a:=18669035520) (b:=18681815040) (c:=18687990911) (u:=540131) (v:=261359) (w:=801490) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 18650357760+1590847 ≤ Nat.count Nat.Prime 18687990911 :=
  join_positive_delta (a:=18650357760) (b:=18669035520) (c:=18687990911) (u:=789357) (v:=801490) (w:=1590847) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 18687990911+549426 ≤ Nat.count Nat.Prime 18700984320 :=
  join_positive_delta (a:=18687990911) (b:=18694471680) (c:=18700984320) (u:=274260) (v:=275166) (w:=549426) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 18687990911+799193 ≤ Nat.count Nat.Prime 18706882560 :=
  join_positive_delta (a:=18687990911) (b:=18700984320) (c:=18706882560) (u:=549426) (v:=249767) (w:=799193) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 18706882560+539986 ≤ Nat.count Nat.Prime 18719662080 :=
  join_positive_delta (a:=18706882560) (b:=18713590371) (c:=18719662080) (u:=283771) (v:=256215) (w:=539986) b576_640 b640_704 (by decide)
theorem b384_704 : Nat.count Nat.Prime 18687990911+1339179 ≤ Nat.count Nat.Prime 18719662080 :=
  join_positive_delta (a:=18687990911) (b:=18706882560) (c:=18719662080) (u:=799193) (v:=539986) (w:=1339179) b384_576 b576_704 (by decide)
theorem b0_704 : Nat.count Nat.Prime 18650357760+2930026 ≤ Nat.count Nat.Prime 18719662080 :=
  join_positive_delta (a:=18650357760) (b:=18687990911) (c:=18719662080) (u:=1590847) (v:=1339179) (w:=2930026) b0_384 b384_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 18719662080+509140 ≤ Nat.count Nat.Prime 18731704320 :=
  join_positive_delta (a:=18719662080) (b:=18725925483) (c:=18731704320) (u:=264858) (v:=244282) (w:=509140) b704_768 b768_832 (by decide)
theorem b704_896 : Nat.count Nat.Prime 18719662080+773992 ≤ Nat.count Nat.Prime 18737971200 :=
  join_positive_delta (a:=18719662080) (b:=18731704320) (c:=18737971200) (u:=509140) (v:=264852) (w:=773992) b704_832 b832_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 18737971200+554523 ≤ Nat.count Nat.Prime 18751066467 :=
  join_positive_delta (a:=18737971200) (b:=18744729600) (c:=18751066467) (u:=286446) (v:=268077) (w:=554523) b896_960 b960_1024 (by decide)
theorem b704_1024 : Nat.count Nat.Prime 18719662080+1328515 ≤ Nat.count Nat.Prime 18751066467 :=
  join_positive_delta (a:=18719662080) (b:=18737971200) (c:=18751066467) (u:=773992) (v:=554523) (w:=1328515) b704_896 b896_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 18751066467+515330 ≤ Nat.count Nat.Prime 18763284480 :=
  join_positive_delta (a:=18751066467) (b:=18757140480) (c:=18763284480) (u:=256162) (v:=259168) (w:=515330) b1024_1088 b1088_1152 (by decide)
theorem b1024_1216 : Nat.count Nat.Prime 18751066467+779961 ≤ Nat.count Nat.Prime 18769551360 :=
  join_positive_delta (a:=18751066467) (b:=18763284480) (c:=18769551360) (u:=515330) (v:=264631) (w:=779961) b1024_1152 b1152_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 18769551360+514375 ≤ Nat.count Nat.Prime 18781716480 :=
  join_positive_delta (a:=18769551360) (b:=18775572480) (c:=18781716480) (u:=254424) (v:=259951) (w:=514375) b1216_1280 b1280_1344 (by decide)
theorem b1024_1344 : Nat.count Nat.Prime 18751066467+1294336 ≤ Nat.count Nat.Prime 18781716480 :=
  join_positive_delta (a:=18751066467) (b:=18769551360) (c:=18781716480) (u:=779961) (v:=514375) (w:=1294336) b1024_1216 b1216_1344 (by decide)
theorem b704_1344 : Nat.count Nat.Prime 18719662080+2622851 ≤ Nat.count Nat.Prime 18781716480 :=
  join_positive_delta (a:=18719662080) (b:=18751066467) (c:=18781716480) (u:=1328515) (v:=1294336) (w:=2622851) b704_1024 b1024_1344 (by decide)
theorem b0_1344 : Nat.count Nat.Prime 18650357760+5552877 ≤ Nat.count Nat.Prime 18781716480 :=
  join_positive_delta (a:=18650357760) (b:=18719662080) (c:=18781716480) (u:=2930026) (v:=2622851) (w:=5552877) b0_704 b704_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 18781716480+519899 ≤ Nat.count Nat.Prime 18794004480 :=
  join_positive_delta (a:=18781716480) (b:=18787737600) (c:=18794004480) (u:=254889) (v:=265010) (w:=519899) b1344_1408 b1408_1472 (by decide)
theorem b1344_1536 : Nat.count Nat.Prime 18781716480+789818 ≤ Nat.count Nat.Prime 18800394240 :=
  join_positive_delta (a:=18781716480) (b:=18794004480) (c:=18800394240) (u:=519899) (v:=269919) (w:=789818) b1344_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 18800394240+523868 ≤ Nat.count Nat.Prime 18812805120 :=
  join_positive_delta (a:=18800394240) (b:=18806538240) (c:=18812805120) (u:=259277) (v:=264591) (w:=523868) b1536_1600 b1600_1664 (by decide)
theorem b1344_1664 : Nat.count Nat.Prime 18781716480+1313686 ≤ Nat.count Nat.Prime 18812805120 :=
  join_positive_delta (a:=18781716480) (b:=18800394240) (c:=18812805120) (u:=789818) (v:=523868) (w:=1313686) b1344_1536 b1536_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 18812805120+550055 ≤ Nat.count Nat.Prime 18825830400 :=
  join_positive_delta (a:=18812805120) (b:=18819686400) (c:=18825830400) (u:=290752) (v:=259303) (w:=550055) b1664_1728 b1728_1792 (by decide)
theorem b1664_1856 : Nat.count Nat.Prime 18812805120+814637 ≤ Nat.count Nat.Prime 18832097280 :=
  join_positive_delta (a:=18812805120) (b:=18825830400) (c:=18832097280) (u:=550055) (v:=264582) (w:=814637) b1664_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 18832097280+524245 ≤ Nat.count Nat.Prime 18844493357 :=
  join_positive_delta (a:=18832097280) (b:=18838316382) (c:=18844493357) (u:=263048) (v:=261197) (w:=524245) b1856_1920 b1920_1984 (by decide)
theorem b1664_1984 : Nat.count Nat.Prime 18812805120+1338882 ≤ Nat.count Nat.Prime 18844493357 :=
  join_positive_delta (a:=18812805120) (b:=18832097280) (c:=18844493357) (u:=814637) (v:=524245) (w:=1338882) b1664_1856 b1856_1984 (by decide)
theorem b1344_1984 : Nat.count Nat.Prime 18781716480+2652568 ≤ Nat.count Nat.Prime 18844493357 :=
  join_positive_delta (a:=18781716480) (b:=18812805120) (c:=18844493357) (u:=1313686) (v:=1338882) (w:=2652568) b1344_1664 b1664_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 18844493357+525749 ≤ Nat.count Nat.Prime 18856919040 :=
  join_positive_delta (a:=18844493357) (b:=18850406400) (c:=18856919040) (u:=249935) (v:=275814) (w:=525749) b1984_2048 b2048_2112 (by decide)
theorem b1984_2176 : Nat.count Nat.Prime 18844493357+775652 ≤ Nat.count Nat.Prime 18862835122 :=
  join_positive_delta (a:=18844493357) (b:=18856919040) (c:=18862835122) (u:=525749) (v:=249903) (w:=775652) b1984_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 18862835122+523963 ≤ Nat.count Nat.Prime 18875228160 :=
  join_positive_delta (a:=18862835122) (b:=18868885774) (c:=18875228160) (u:=255983) (v:=267980) (w:=523963) b2176_2240 b2240_2304 (by decide)
theorem b1984_2304 : Nat.count Nat.Prime 18844493357+1299615 ≤ Nat.count Nat.Prime 18875228160 :=
  join_positive_delta (a:=18844493357) (b:=18862835122) (c:=18875228160) (u:=775652) (v:=523963) (w:=1299615) b1984_2176 b2176_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 18875228160+539985 ≤ Nat.count Nat.Prime 18888007680 :=
  join_positive_delta (a:=18875228160) (b:=18881495040) (c:=18888007680) (u:=264278) (v:=275707) (w:=539985) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 18875228160+799288 ≤ Nat.count Nat.Prime 18894151680 :=
  join_positive_delta (a:=18875228160) (b:=18888007680) (c:=18894151680) (u:=539985) (v:=259303) (w:=799288) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 18894151680+513895 ≤ Nat.count Nat.Prime 18906316800 :=
  join_positive_delta (a:=18894151680) (b:=18900172800) (c:=18906316800) (u:=254313) (v:=259582) (w:=513895) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 18875228160+1313183 ≤ Nat.count Nat.Prime 18906316800 :=
  join_positive_delta (a:=18875228160) (b:=18894151680) (c:=18906316800) (u:=799288) (v:=513895) (w:=1313183) b2304_2496 b2496_2624 (by decide)
theorem b1984_2624 : Nat.count Nat.Prime 18844493357+2612798 ≤ Nat.count Nat.Prime 18906316800 :=
  join_positive_delta (a:=18844493357) (b:=18875228160) (c:=18906316800) (u:=1299615) (v:=1313183) (w:=2612798) b1984_2304 b2304_2624 (by decide)
theorem b1344_2624 : Nat.count Nat.Prime 18781716480+5265366 ≤ Nat.count Nat.Prime 18906316800 :=
  join_positive_delta (a:=18781716480) (b:=18844493357) (c:=18906316800) (u:=2652568) (v:=2612798) (w:=5265366) b1344_1984 b1984_2624 (by decide)
theorem b0_2624 : Nat.count Nat.Prime 18650357760+10818243 ≤ Nat.count Nat.Prime 18906316800 :=
  join_positive_delta (a:=18650357760) (b:=18781716480) (c:=18906316800) (u:=5552877) (v:=5265366) (w:=10818243) b0_1344 b1344_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 18906316800+535120 ≤ Nat.count Nat.Prime 18918973440 :=
  join_positive_delta (a:=18906316800) (b:=18912583680) (c:=18918973440) (u:=264972) (v:=270148) (w:=535120) b2624_2688 b2688_2752 (by decide)
theorem b2624_2816 : Nat.count Nat.Prime 18906316800+805315 ≤ Nat.count Nat.Prime 18925363200 :=
  join_positive_delta (a:=18906316800) (b:=18918973440) (c:=18925363200) (u:=535120) (v:=270195) (w:=805315) b2624_2752 b2752_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 18925363200+534463 ≤ Nat.count Nat.Prime 18938019840 :=
  join_positive_delta (a:=18925363200) (b:=18931752960) (c:=18938019840) (u:=269479) (v:=264984) (w:=534463) b2816_2880 b2880_2944 (by decide)
theorem b2624_2944 : Nat.count Nat.Prime 18906316800+1339778 ≤ Nat.count Nat.Prime 18938019840 :=
  join_positive_delta (a:=18906316800) (b:=18925363200) (c:=18938019840) (u:=805315) (v:=534463) (w:=1339778) b2624_2816 b2816_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 18938019840+535498 ≤ Nat.count Nat.Prime 18950676480 :=
  join_positive_delta (a:=18938019840) (b:=18944286720) (c:=18950676480) (u:=264903) (v:=270595) (w:=535498) b2944_3008 b3008_3072 (by decide)
theorem b2944_3136 : Nat.count Nat.Prime 18938019840+807143 ≤ Nat.count Nat.Prime 18957094409 :=
  join_positive_delta (a:=18938019840) (b:=18950676480) (c:=18957094409) (u:=535498) (v:=271645) (w:=807143) b2944_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 18957094409+528656 ≤ Nat.count Nat.Prime 18969600000 :=
  join_positive_delta (a:=18957094409) (b:=18963333120) (c:=18969600000) (u:=263509) (v:=265147) (w:=528656) b3136_3200 b3200_3264 (by decide)
theorem b2944_3264 : Nat.count Nat.Prime 18938019840+1335799 ≤ Nat.count Nat.Prime 18969600000 :=
  join_positive_delta (a:=18938019840) (b:=18957094409) (c:=18969600000) (u:=807143) (v:=528656) (w:=1335799) b2944_3136 b3136_3264 (by decide)
theorem b2624_3264 : Nat.count Nat.Prime 18906316800+2675577 ≤ Nat.count Nat.Prime 18969600000 :=
  join_positive_delta (a:=18906316800) (b:=18938019840) (c:=18969600000) (u:=1339778) (v:=1335799) (w:=2675577) b2624_2944 b2944_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 18969600000+523950 ≤ Nat.count Nat.Prime 18982010880 :=
  join_positive_delta (a:=18969600000) (b:=18975866880) (c:=18982010880) (u:=264521) (v:=259429) (w:=523950) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 18969600000+775829 ≤ Nat.count Nat.Prime 18987978711 :=
  join_positive_delta (a:=18969600000) (b:=18982010880) (c:=18987978711) (u:=523950) (v:=251879) (w:=775829) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 18987978711+526828 ≤ Nat.count Nat.Prime 19000442880 :=
  join_positive_delta (a:=18987978711) (b:=18994053120) (c:=19000442880) (u:=256725) (v:=270103) (w:=526828) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 18969600000+1302657 ≤ Nat.count Nat.Prime 19000442880 :=
  join_positive_delta (a:=18969600000) (b:=18987978711) (c:=19000442880) (u:=775829) (v:=526828) (w:=1302657) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 19000442880+519200 ≤ Nat.count Nat.Prime 19012730880 :=
  join_positive_delta (a:=19000442880) (b:=19006464000) (c:=19012730880) (u:=254309) (v:=264891) (w:=519200) b3584_3648 b3648_3712 (by decide)
theorem b3584_3776 : Nat.count Nat.Prime 19000442880+778509 ≤ Nat.count Nat.Prime 19018874880 :=
  join_positive_delta (a:=19000442880) (b:=19012730880) (c:=19018874880) (u:=519200) (v:=259309) (w:=778509) b3584_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 19018874880+518727 ≤ Nat.count Nat.Prime 19031162880 :=
  join_positive_delta (a:=19018874880) (b:=19025018880) (c:=19031162880) (u:=259236) (v:=259491) (w:=518727) b3776_3840 b3840_3904 (by decide)
theorem b3584_3904 : Nat.count Nat.Prime 19000442880+1297236 ≤ Nat.count Nat.Prime 19031162880 :=
  join_positive_delta (a:=19000442880) (b:=19018874880) (c:=19031162880) (u:=778509) (v:=518727) (w:=1297236) b3584_3776 b3776_3904 (by decide)
theorem b3264_3904 : Nat.count Nat.Prime 18969600000+2599893 ≤ Nat.count Nat.Prime 19031162880 :=
  join_positive_delta (a:=18969600000) (b:=19000442880) (c:=19031162880) (u:=1302657) (v:=1297236) (w:=2599893) b3264_3584 b3584_3904 (by decide)
theorem b2624_3904 : Nat.count Nat.Prime 18906316800+5275470 ≤ Nat.count Nat.Prime 19031162880 :=
  join_positive_delta (a:=18906316800) (b:=18969600000) (c:=19031162880) (u:=2675577) (v:=2599893) (w:=5275470) b2624_3264 b3264_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 19031162880+514569 ≤ Nat.count Nat.Prime 19043328000 :=
  join_positive_delta (a:=19031162880) (b:=19037306880) (c:=19043328000) (u:=259828) (v:=254741) (w:=514569) b3904_3968 b3968_4032 (by decide)
theorem b3904_4096 : Nat.count Nat.Prime 19031162880+774491 ≤ Nat.count Nat.Prime 19049472000 :=
  join_positive_delta (a:=19031162880) (b:=19043328000) (c:=19049472000) (u:=514569) (v:=259922) (w:=774491) b3904_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 19049472000+536964 ≤ Nat.count Nat.Prime 19062178922 :=
  join_positive_delta (a:=19049472000) (b:=19055370240) (c:=19062178922) (u:=248969) (v:=287995) (w:=536964) b4096_4160 b4160_4224 (by decide)
theorem b3904_4224 : Nat.count Nat.Prime 19031162880+1311455 ≤ Nat.count Nat.Prime 19062178922 :=
  join_positive_delta (a:=19031162880) (b:=19049472000) (c:=19062178922) (u:=774491) (v:=536964) (w:=1311455) b3904_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 19062178922+542259 ≤ Nat.count Nat.Prime 19075031040 :=
  join_positive_delta (a:=19062178922) (b:=19068887040) (c:=19075031040) (u:=282864) (v:=259395) (w:=542259) b4224_4288 b4288_4352 (by decide)
theorem b4224_4416 : Nat.count Nat.Prime 19062178922+795355 ≤ Nat.count Nat.Prime 19081019919 :=
  join_positive_delta (a:=19062178922) (b:=19075031040) (c:=19081019919) (u:=542259) (v:=253096) (w:=795355) b4224_4352 b4352_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 19081019919+536232 ≤ Nat.count Nat.Prime 19093708800 :=
  join_positive_delta (a:=19081019919) (b:=19087357108) (c:=19093708800) (u:=268023) (v:=268209) (w:=536232) b4416_4480 b4480_4544 (by decide)
theorem b4224_4544 : Nat.count Nat.Prime 19062178922+1331587 ≤ Nat.count Nat.Prime 19093708800 :=
  join_positive_delta (a:=19062178922) (b:=19081019919) (c:=19093708800) (u:=795355) (v:=536232) (w:=1331587) b4224_4416 b4416_4544 (by decide)
theorem b3904_4544 : Nat.count Nat.Prime 19031162880+2643042 ≤ Nat.count Nat.Prime 19093708800 :=
  join_positive_delta (a:=19031162880) (b:=19062178922) (c:=19093708800) (u:=1311455) (v:=1331587) (w:=2643042) b3904_4224 b4224_4544 (by decide)
theorem b4544_4672 : Nat.count Nat.Prime 19093708800+513902 ≤ Nat.count Nat.Prime 19105873920 :=
  join_positive_delta (a:=19093708800) (b:=19099729920) (c:=19105873920) (u:=254210) (v:=259692) (w:=513902) b4544_4608 b4608_4672 (by decide)
theorem b4544_4736 : Nat.count Nat.Prime 19093708800+799550 ≤ Nat.count Nat.Prime 19112632320 :=
  join_positive_delta (a:=19093708800) (b:=19105873920) (c:=19112632320) (u:=513902) (v:=285648) (w:=799550) b4544_4672 b4672_4736 (by decide)
theorem b4736_4864 : Nat.count Nat.Prime 19112632320+550542 ≤ Nat.count Nat.Prime 19125657600 :=
  join_positive_delta (a:=19112632320) (b:=19119325624) (c:=19125657600) (u:=282855) (v:=267687) (w:=550542) b4736_4800 b4800_4864 (by decide)
theorem b4544_4864 : Nat.count Nat.Prime 19093708800+1350092 ≤ Nat.count Nat.Prime 19125657600 :=
  join_positive_delta (a:=19093708800) (b:=19112632320) (c:=19125657600) (u:=799550) (v:=550542) (w:=1350092) b4544_4736 b4736_4864 (by decide)
theorem b4864_4992 : Nat.count Nat.Prime 19125657600+518793 ≤ Nat.count Nat.Prime 19137945600 :=
  join_positive_delta (a:=19125657600) (b:=19131678720) (c:=19137945600) (u:=254720) (v:=264073) (w:=518793) b4864_4928 b4928_4992 (by decide)
theorem b4864_5056 : Nat.count Nat.Prime 19125657600+783961 ≤ Nat.count Nat.Prime 19144212480 :=
  join_positive_delta (a:=19125657600) (b:=19137945600) (c:=19144212480) (u:=518793) (v:=265168) (w:=783961) b4864_4992 b4992_5056 (by decide)
theorem b5056_5153 : Nat.count Nat.Prime 19144212480+399925 ≤ Nat.count Nat.Prime 19153674240 :=
  join_positive_delta (a:=19144212480) (b:=19150233600) (c:=19153674240) (u:=254631) (v:=145294) (w:=399925) b5056_5120 b5120_5153 (by decide)
theorem b4864_5153 : Nat.count Nat.Prime 19125657600+1183886 ≤ Nat.count Nat.Prime 19153674240 :=
  join_positive_delta (a:=19125657600) (b:=19144212480) (c:=19153674240) (u:=783961) (v:=399925) (w:=1183886) b4864_5056 b5056_5153 (by decide)
theorem b4544_5153 : Nat.count Nat.Prime 19093708800+2533978 ≤ Nat.count Nat.Prime 19153674240 :=
  join_positive_delta (a:=19093708800) (b:=19125657600) (c:=19153674240) (u:=1350092) (v:=1183886) (w:=2533978) b4544_4864 b4864_5153 (by decide)
theorem b3904_5153 : Nat.count Nat.Prime 19031162880+5177020 ≤ Nat.count Nat.Prime 19153674240 :=
  join_positive_delta (a:=19031162880) (b:=19093708800) (c:=19153674240) (u:=2643042) (v:=2533978) (w:=5177020) b3904_4544 b4544_5153 (by decide)
theorem b2624_5153 : Nat.count Nat.Prime 18906316800+10452490 ≤ Nat.count Nat.Prime 19153674240 :=
  join_positive_delta (a:=18906316800) (b:=19031162880) (c:=19153674240) (u:=5275470) (v:=5177020) (w:=10452490) b2624_3904 b3904_5153 (by decide)
theorem b0_5153 : Nat.count Nat.Prime 18650357760+21270733 ≤ Nat.count Nat.Prime 19153674240 :=
  join_positive_delta (a:=18650357760) (b:=18906316800) (c:=19153674240) (u:=10818243) (v:=10452490) (w:=21270733) b0_2624 b2624_5153 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18650357760=825222430 := h0
theorem c5153 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19153674240=846493163 := h1
theorem c2624 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18906316800=836040673 :=
  positive_midpoint (a:=18650357760) (b:=18906316800) (c:=19153674240) (lo:=825222430) (mid:=836040673) (hi:=846493163) (u:=10818243) (v:=10452490) b0_2624 b2624_5153 (c0 h0 h1) (c5153 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18781716480=830775307 :=
  positive_midpoint (a:=18650357760) (b:=18781716480) (c:=18906316800) (lo:=825222430) (mid:=830775307) (hi:=836040673) (u:=5552877) (v:=5265366) b0_1344 b1344_2624 (c0 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18719662080=828152456 :=
  positive_midpoint (a:=18650357760) (b:=18719662080) (c:=18781716480) (lo:=825222430) (mid:=828152456) (hi:=830775307) (u:=2930026) (v:=2622851) b0_704 b704_1344 (c0 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18687990911=826813277 :=
  positive_midpoint (a:=18650357760) (b:=18687990911) (c:=18719662080) (lo:=825222430) (mid:=826813277) (hi:=828152456) (u:=1590847) (v:=1339179) b0_384 b384_704 (c0 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669035520=826011787 :=
  positive_midpoint (a:=18650357760) (b:=18669035520) (c:=18687990911) (lo:=825222430) (mid:=826011787) (hi:=826813277) (u:=789357) (v:=801490) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662891520=825752220 :=
  positive_midpoint (a:=18650357760) (b:=18662891520) (c:=18669035520) (lo:=825222430) (mid:=825752220) (hi:=826011787) (u:=529790) (v:=259567) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656624640=825487142 :=
  positive_midpoint (a:=18650357760) (b:=18656624640) (c:=18662891520) (lo:=825222430) (mid:=825487142) (hi:=825752220) (u:=264712) (v:=265078) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681815040=826551918 :=
  positive_midpoint (a:=18669035520) (b:=18681815040) (c:=18687990911) (lo:=826011787) (mid:=826551918) (hi:=826813277) (u:=540131) (v:=261359) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675056640=826266118 :=
  positive_midpoint (a:=18669035520) (b:=18675056640) (c:=18681815040) (lo:=826011787) (mid:=826266118) (hi:=826551918) (u:=254331) (v:=285800) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18706882560=827612470 :=
  positive_midpoint (a:=18687990911) (b:=18706882560) (c:=18719662080) (lo:=826813277) (mid:=827612470) (hi:=828152456) (u:=799193) (v:=539986) b384_576 b576_704 (c384 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18700984320=827362703 :=
  positive_midpoint (a:=18687990911) (b:=18700984320) (c:=18706882560) (lo:=826813277) (mid:=827362703) (hi:=827612470) (u:=549426) (v:=249767) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18694471680=827087537 :=
  positive_midpoint (a:=18687990911) (b:=18694471680) (c:=18700984320) (lo:=826813277) (mid:=827087537) (hi:=827362703) (u:=274260) (v:=275166) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18713590371=827896241 :=
  positive_midpoint (a:=18706882560) (b:=18713590371) (c:=18719662080) (lo:=827612470) (mid:=827896241) (hi:=828152456) (u:=283771) (v:=256215) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18751066467=829480971 :=
  positive_midpoint (a:=18719662080) (b:=18751066467) (c:=18781716480) (lo:=828152456) (mid:=829480971) (hi:=830775307) (u:=1328515) (v:=1294336) b704_1024 b1024_1344 (c704 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18737971200=828926448 :=
  positive_midpoint (a:=18719662080) (b:=18737971200) (c:=18751066467) (lo:=828152456) (mid:=828926448) (hi:=829480971) (u:=773992) (v:=554523) b704_896 b896_1024 (c704 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18731704320=828661596 :=
  positive_midpoint (a:=18719662080) (b:=18731704320) (c:=18737971200) (lo:=828152456) (mid:=828661596) (hi:=828926448) (u:=509140) (v:=264852) b704_832 b832_896 (c704 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18725925483=828417314 :=
  positive_midpoint (a:=18719662080) (b:=18725925483) (c:=18731704320) (lo:=828152456) (mid:=828417314) (hi:=828661596) (u:=264858) (v:=244282) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18744729600=829212894 :=
  positive_midpoint (a:=18737971200) (b:=18744729600) (c:=18751066467) (lo:=828926448) (mid:=829212894) (hi:=829480971) (u:=286446) (v:=268077) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18769551360=830260932 :=
  positive_midpoint (a:=18751066467) (b:=18769551360) (c:=18781716480) (lo:=829480971) (mid:=830260932) (hi:=830775307) (u:=779961) (v:=514375) b1024_1216 b1216_1344 (c1024 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18763284480=829996301 :=
  positive_midpoint (a:=18751066467) (b:=18763284480) (c:=18769551360) (lo:=829480971) (mid:=829996301) (hi:=830260932) (u:=515330) (v:=264631) b1024_1152 b1152_1216 (c1024 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18757140480=829737133 :=
  positive_midpoint (a:=18751066467) (b:=18757140480) (c:=18763284480) (lo:=829480971) (mid:=829737133) (hi:=829996301) (u:=256162) (v:=259168) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18775572480=830515356 :=
  positive_midpoint (a:=18769551360) (b:=18775572480) (c:=18781716480) (lo:=830260932) (mid:=830515356) (hi:=830775307) (u:=254424) (v:=259951) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18844493357=833427875 :=
  positive_midpoint (a:=18781716480) (b:=18844493357) (c:=18906316800) (lo:=830775307) (mid:=833427875) (hi:=836040673) (u:=2652568) (v:=2612798) b1344_1984 b1984_2624 (c1344 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18812805120=832088993 :=
  positive_midpoint (a:=18781716480) (b:=18812805120) (c:=18844493357) (lo:=830775307) (mid:=832088993) (hi:=833427875) (u:=1313686) (v:=1338882) b1344_1664 b1664_1984 (c1344 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18800394240=831565125 :=
  positive_midpoint (a:=18781716480) (b:=18800394240) (c:=18812805120) (lo:=830775307) (mid:=831565125) (hi:=832088993) (u:=789818) (v:=523868) b1344_1536 b1536_1664 (c1344 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18794004480=831295206 :=
  positive_midpoint (a:=18781716480) (b:=18794004480) (c:=18800394240) (lo:=830775307) (mid:=831295206) (hi:=831565125) (u:=519899) (v:=269919) b1344_1472 b1472_1536 (c1344 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18787737600=831030196 :=
  positive_midpoint (a:=18781716480) (b:=18787737600) (c:=18794004480) (lo:=830775307) (mid:=831030196) (hi:=831295206) (u:=254889) (v:=265010) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18806538240=831824402 :=
  positive_midpoint (a:=18800394240) (b:=18806538240) (c:=18812805120) (lo:=831565125) (mid:=831824402) (hi:=832088993) (u:=259277) (v:=264591) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18832097280=832903630 :=
  positive_midpoint (a:=18812805120) (b:=18832097280) (c:=18844493357) (lo:=832088993) (mid:=832903630) (hi:=833427875) (u:=814637) (v:=524245) b1664_1856 b1856_1984 (c1664 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18825830400=832639048 :=
  positive_midpoint (a:=18812805120) (b:=18825830400) (c:=18832097280) (lo:=832088993) (mid:=832639048) (hi:=832903630) (u:=550055) (v:=264582) b1664_1792 b1792_1856 (c1664 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18819686400=832379745 :=
  positive_midpoint (a:=18812805120) (b:=18819686400) (c:=18825830400) (lo:=832088993) (mid:=832379745) (hi:=832639048) (u:=290752) (v:=259303) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18838316382=833166678 :=
  positive_midpoint (a:=18832097280) (b:=18838316382) (c:=18844493357) (lo:=832903630) (mid:=833166678) (hi:=833427875) (u:=263048) (v:=261197) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18875228160=834727490 :=
  positive_midpoint (a:=18844493357) (b:=18875228160) (c:=18906316800) (lo:=833427875) (mid:=834727490) (hi:=836040673) (u:=1299615) (v:=1313183) b1984_2304 b2304_2624 (c1984 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18862835122=834203527 :=
  positive_midpoint (a:=18844493357) (b:=18862835122) (c:=18875228160) (lo:=833427875) (mid:=834203527) (hi:=834727490) (u:=775652) (v:=523963) b1984_2176 b2176_2304 (c1984 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856919040=833953624 :=
  positive_midpoint (a:=18844493357) (b:=18856919040) (c:=18862835122) (lo:=833427875) (mid:=833953624) (hi:=834203527) (u:=525749) (v:=249903) b1984_2112 b2112_2176 (c1984 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850406400=833677810 :=
  positive_midpoint (a:=18844493357) (b:=18850406400) (c:=18856919040) (lo:=833427875) (mid:=833677810) (hi:=833953624) (u:=249935) (v:=275814) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18868885774=834459510 :=
  positive_midpoint (a:=18862835122) (b:=18868885774) (c:=18875228160) (lo:=834203527) (mid:=834459510) (hi:=834727490) (u:=255983) (v:=267980) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18894151680=835526778 :=
  positive_midpoint (a:=18875228160) (b:=18894151680) (c:=18906316800) (lo:=834727490) (mid:=835526778) (hi:=836040673) (u:=799288) (v:=513895) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18888007680=835267475 :=
  positive_midpoint (a:=18875228160) (b:=18888007680) (c:=18894151680) (lo:=834727490) (mid:=835267475) (hi:=835526778) (u:=539985) (v:=259303) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18881495040=834991768 :=
  positive_midpoint (a:=18875228160) (b:=18881495040) (c:=18888007680) (lo:=834727490) (mid:=834991768) (hi:=835267475) (u:=264278) (v:=275707) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18900172800=835781091 :=
  positive_midpoint (a:=18894151680) (b:=18900172800) (c:=18906316800) (lo:=835526778) (mid:=835781091) (hi:=836040673) (u:=254313) (v:=259582) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19031162880=841316143 :=
  positive_midpoint (a:=18906316800) (b:=19031162880) (c:=19153674240) (lo:=836040673) (mid:=841316143) (hi:=846493163) (u:=5275470) (v:=5177020) b2624_3904 b3904_5153 (c2624 h0 h1) (c5153 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18969600000=838716250 :=
  positive_midpoint (a:=18906316800) (b:=18969600000) (c:=19031162880) (lo:=836040673) (mid:=838716250) (hi:=841316143) (u:=2675577) (v:=2599893) b2624_3264 b3264_3904 (c2624 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18938019840=837380451 :=
  positive_midpoint (a:=18906316800) (b:=18938019840) (c:=18969600000) (lo:=836040673) (mid:=837380451) (hi:=838716250) (u:=1339778) (v:=1335799) b2624_2944 b2944_3264 (c2624 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18925363200=836845988 :=
  positive_midpoint (a:=18906316800) (b:=18925363200) (c:=18938019840) (lo:=836040673) (mid:=836845988) (hi:=837380451) (u:=805315) (v:=534463) b2624_2816 b2816_2944 (c2624 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18918973440=836575793 :=
  positive_midpoint (a:=18906316800) (b:=18918973440) (c:=18925363200) (lo:=836040673) (mid:=836575793) (hi:=836845988) (u:=535120) (v:=270195) b2624_2752 b2752_2816 (c2624 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18912583680=836305645 :=
  positive_midpoint (a:=18906316800) (b:=18912583680) (c:=18918973440) (lo:=836040673) (mid:=836305645) (hi:=836575793) (u:=264972) (v:=270148) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18931752960=837115467 :=
  positive_midpoint (a:=18925363200) (b:=18931752960) (c:=18938019840) (lo:=836845988) (mid:=837115467) (hi:=837380451) (u:=269479) (v:=264984) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18957094409=838187594 :=
  positive_midpoint (a:=18938019840) (b:=18957094409) (c:=18969600000) (lo:=837380451) (mid:=838187594) (hi:=838716250) (u:=807143) (v:=528656) b2944_3136 b3136_3264 (c2944 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18950676480=837915949 :=
  positive_midpoint (a:=18938019840) (b:=18950676480) (c:=18957094409) (lo:=837380451) (mid:=837915949) (hi:=838187594) (u:=535498) (v:=271645) b2944_3072 b3072_3136 (c2944 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18944286720=837645354 :=
  positive_midpoint (a:=18938019840) (b:=18944286720) (c:=18950676480) (lo:=837380451) (mid:=837645354) (hi:=837915949) (u:=264903) (v:=270595) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18963333120=838451103 :=
  positive_midpoint (a:=18957094409) (b:=18963333120) (c:=18969600000) (lo:=838187594) (mid:=838451103) (hi:=838716250) (u:=263509) (v:=265147) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19000442880=840018907 :=
  positive_midpoint (a:=18969600000) (b:=19000442880) (c:=19031162880) (lo:=838716250) (mid:=840018907) (hi:=841316143) (u:=1302657) (v:=1297236) b3264_3584 b3584_3904 (c3264 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18987978711=839492079 :=
  positive_midpoint (a:=18969600000) (b:=18987978711) (c:=19000442880) (lo:=838716250) (mid:=839492079) (hi:=840018907) (u:=775829) (v:=526828) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18982010880=839240200 :=
  positive_midpoint (a:=18969600000) (b:=18982010880) (c:=18987978711) (lo:=838716250) (mid:=839240200) (hi:=839492079) (u:=523950) (v:=251879) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18975866880=838980771 :=
  positive_midpoint (a:=18969600000) (b:=18975866880) (c:=18982010880) (lo:=838716250) (mid:=838980771) (hi:=839240200) (u:=264521) (v:=259429) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18994053120=839748804 :=
  positive_midpoint (a:=18987978711) (b:=18994053120) (c:=19000442880) (lo:=839492079) (mid:=839748804) (hi:=840018907) (u:=256725) (v:=270103) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19018874880=840797416 :=
  positive_midpoint (a:=19000442880) (b:=19018874880) (c:=19031162880) (lo:=840018907) (mid:=840797416) (hi:=841316143) (u:=778509) (v:=518727) b3584_3776 b3776_3904 (c3584 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19012730880=840538107 :=
  positive_midpoint (a:=19000442880) (b:=19012730880) (c:=19018874880) (lo:=840018907) (mid:=840538107) (hi:=840797416) (u:=519200) (v:=259309) b3584_3712 b3712_3776 (c3584 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19006464000=840273216 :=
  positive_midpoint (a:=19000442880) (b:=19006464000) (c:=19012730880) (lo:=840018907) (mid:=840273216) (hi:=840538107) (u:=254309) (v:=264891) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19025018880=841056652 :=
  positive_midpoint (a:=19018874880) (b:=19025018880) (c:=19031162880) (lo:=840797416) (mid:=841056652) (hi:=841316143) (u:=259236) (v:=259491) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19093708800=843959185 :=
  positive_midpoint (a:=19031162880) (b:=19093708800) (c:=19153674240) (lo:=841316143) (mid:=843959185) (hi:=846493163) (u:=2643042) (v:=2533978) b3904_4544 b4544_5153 (c3904 h0 h1) (c5153 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19062178922=842627598 :=
  positive_midpoint (a:=19031162880) (b:=19062178922) (c:=19093708800) (lo:=841316143) (mid:=842627598) (hi:=843959185) (u:=1311455) (v:=1331587) b3904_4224 b4224_4544 (c3904 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19049472000=842090634 :=
  positive_midpoint (a:=19031162880) (b:=19049472000) (c:=19062178922) (lo:=841316143) (mid:=842090634) (hi:=842627598) (u:=774491) (v:=536964) b3904_4096 b4096_4224 (c3904 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19043328000=841830712 :=
  positive_midpoint (a:=19031162880) (b:=19043328000) (c:=19049472000) (lo:=841316143) (mid:=841830712) (hi:=842090634) (u:=514569) (v:=259922) b3904_4032 b4032_4096 (c3904 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19037306880=841575971 :=
  positive_midpoint (a:=19031162880) (b:=19037306880) (c:=19043328000) (lo:=841316143) (mid:=841575971) (hi:=841830712) (u:=259828) (v:=254741) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19055370240=842339603 :=
  positive_midpoint (a:=19049472000) (b:=19055370240) (c:=19062178922) (lo:=842090634) (mid:=842339603) (hi:=842627598) (u:=248969) (v:=287995) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19081019919=843422953 :=
  positive_midpoint (a:=19062178922) (b:=19081019919) (c:=19093708800) (lo:=842627598) (mid:=843422953) (hi:=843959185) (u:=795355) (v:=536232) b4224_4416 b4416_4544 (c4224 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19075031040=843169857 :=
  positive_midpoint (a:=19062178922) (b:=19075031040) (c:=19081019919) (lo:=842627598) (mid:=843169857) (hi:=843422953) (u:=542259) (v:=253096) b4224_4352 b4352_4416 (c4224 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19068887040=842910462 :=
  positive_midpoint (a:=19062178922) (b:=19068887040) (c:=19075031040) (lo:=842627598) (mid:=842910462) (hi:=843169857) (u:=282864) (v:=259395) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19087357108=843690976 :=
  positive_midpoint (a:=19081019919) (b:=19087357108) (c:=19093708800) (lo:=843422953) (mid:=843690976) (hi:=843959185) (u:=268023) (v:=268209) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19125657600=845309277 :=
  positive_midpoint (a:=19093708800) (b:=19125657600) (c:=19153674240) (lo:=843959185) (mid:=845309277) (hi:=846493163) (u:=1350092) (v:=1183886) b4544_4864 b4864_5153 (c4544 h0 h1) (c5153 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19112632320=844758735 :=
  positive_midpoint (a:=19093708800) (b:=19112632320) (c:=19125657600) (lo:=843959185) (mid:=844758735) (hi:=845309277) (u:=799550) (v:=550542) b4544_4736 b4736_4864 (c4544 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19105873920=844473087 :=
  positive_midpoint (a:=19093708800) (b:=19105873920) (c:=19112632320) (lo:=843959185) (mid:=844473087) (hi:=844758735) (u:=513902) (v:=285648) b4544_4672 b4672_4736 (c4544 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19099729920=844213395 :=
  positive_midpoint (a:=19093708800) (b:=19099729920) (c:=19105873920) (lo:=843959185) (mid:=844213395) (hi:=844473087) (u:=254210) (v:=259692) b4544_4608 b4608_4672 (c4544 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19119325624=845041590 :=
  positive_midpoint (a:=19112632320) (b:=19119325624) (c:=19125657600) (lo:=844758735) (mid:=845041590) (hi:=845309277) (u:=282855) (v:=267687) b4736_4800 b4800_4864 (c4736 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19144212480=846093238 :=
  positive_midpoint (a:=19125657600) (b:=19144212480) (c:=19153674240) (lo:=845309277) (mid:=846093238) (hi:=846493163) (u:=783961) (v:=399925) b4864_5056 b5056_5153 (c4864 h0 h1) (c5153 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19137945600=845828070 :=
  positive_midpoint (a:=19125657600) (b:=19137945600) (c:=19144212480) (lo:=845309277) (mid:=845828070) (hi:=846093238) (u:=518793) (v:=265168) b4864_4992 b4992_5056 (c4864 h0 h1) (c5056 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19131678720=845563997 :=
  positive_midpoint (a:=19125657600) (b:=19131678720) (c:=19137945600) (lo:=845309277) (mid:=845563997) (hi:=845828070) (u:=254720) (v:=264073) b4864_4928 b4928_4992 (c4864 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 19150233600=846347869 :=
  positive_midpoint (a:=19144212480) (b:=19150233600) (c:=19153674240) (lo:=846093238) (mid:=846347869) (hi:=846493163) (u:=254631) (v:=145294) b5056_5120 b5120_5153 (c5056 h0 h1) (c5153 h0 h1) (by decide) (by decide)
end ConfirmedCensus18650357760To19153674240
