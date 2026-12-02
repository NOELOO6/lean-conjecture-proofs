module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38279700480To38783016960Bounds0
import ConfirmedCensus38279700480To38783016960Bounds1
import ConfirmedCensus38279700480To38783016960Bounds10
import ConfirmedCensus38279700480To38783016960Bounds11
import ConfirmedCensus38279700480To38783016960Bounds12
import ConfirmedCensus38279700480To38783016960Bounds13
import ConfirmedCensus38279700480To38783016960Bounds14
import ConfirmedCensus38279700480To38783016960Bounds15
import ConfirmedCensus38279700480To38783016960Bounds16
import ConfirmedCensus38279700480To38783016960Bounds17
import ConfirmedCensus38279700480To38783016960Bounds18
import ConfirmedCensus38279700480To38783016960Bounds19
import ConfirmedCensus38279700480To38783016960Bounds2
import ConfirmedCensus38279700480To38783016960Bounds20
import ConfirmedCensus38279700480To38783016960Bounds21
import ConfirmedCensus38279700480To38783016960Bounds22
import ConfirmedCensus38279700480To38783016960Bounds23
import ConfirmedCensus38279700480To38783016960Bounds24
import ConfirmedCensus38279700480To38783016960Bounds25
import ConfirmedCensus38279700480To38783016960Bounds26
import ConfirmedCensus38279700480To38783016960Bounds27
import ConfirmedCensus38279700480To38783016960Bounds28
import ConfirmedCensus38279700480To38783016960Bounds29
import ConfirmedCensus38279700480To38783016960Bounds3
import ConfirmedCensus38279700480To38783016960Bounds30
import ConfirmedCensus38279700480To38783016960Bounds31
import ConfirmedCensus38279700480To38783016960Bounds32
import ConfirmedCensus38279700480To38783016960Bounds33
import ConfirmedCensus38279700480To38783016960Bounds34
import ConfirmedCensus38279700480To38783016960Bounds35
import ConfirmedCensus38279700480To38783016960Bounds36
import ConfirmedCensus38279700480To38783016960Bounds37
import ConfirmedCensus38279700480To38783016960Bounds38
import ConfirmedCensus38279700480To38783016960Bounds39
import ConfirmedCensus38279700480To38783016960Bounds4
import ConfirmedCensus38279700480To38783016960Bounds40
import ConfirmedCensus38279700480To38783016960Bounds41
import ConfirmedCensus38279700480To38783016960Bounds42
import ConfirmedCensus38279700480To38783016960Bounds43
import ConfirmedCensus38279700480To38783016960Bounds44
import ConfirmedCensus38279700480To38783016960Bounds45
import ConfirmedCensus38279700480To38783016960Bounds46
import ConfirmedCensus38279700480To38783016960Bounds47
import ConfirmedCensus38279700480To38783016960Bounds48
import ConfirmedCensus38279700480To38783016960Bounds49
import ConfirmedCensus38279700480To38783016960Bounds5
import ConfirmedCensus38279700480To38783016960Bounds50
import ConfirmedCensus38279700480To38783016960Bounds51
import ConfirmedCensus38279700480To38783016960Bounds52
import ConfirmedCensus38279700480To38783016960Bounds53
import ConfirmedCensus38279700480To38783016960Bounds54
import ConfirmedCensus38279700480To38783016960Bounds55
import ConfirmedCensus38279700480To38783016960Bounds56
import ConfirmedCensus38279700480To38783016960Bounds57
import ConfirmedCensus38279700480To38783016960Bounds58
import ConfirmedCensus38279700480To38783016960Bounds59
import ConfirmedCensus38279700480To38783016960Bounds6
import ConfirmedCensus38279700480To38783016960Bounds60
import ConfirmedCensus38279700480To38783016960Bounds61
import ConfirmedCensus38279700480To38783016960Bounds62
import ConfirmedCensus38279700480To38783016960Bounds63
import ConfirmedCensus38279700480To38783016960Bounds64
import ConfirmedCensus38279700480To38783016960Bounds65
import ConfirmedCensus38279700480To38783016960Bounds66
import ConfirmedCensus38279700480To38783016960Bounds67
import ConfirmedCensus38279700480To38783016960Bounds68
import ConfirmedCensus38279700480To38783016960Bounds7
import ConfirmedCensus38279700480To38783016960Bounds8
import ConfirmedCensus38279700480To38783016960Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38279700480To38783016960
theorem b0_128 : Nat.count Nat.Prime 38279700480+624771 ≤ Nat.count Nat.Prime 38294937600 :=
  join_positive_delta (a:=38279700480) (b:=38287319040) (c:=38294937600) (u:=311966) (v:=312805) (w:=624771) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 38279700480+931668 ≤ Nat.count Nat.Prime 38302433280 :=
  join_positive_delta (a:=38279700480) (b:=38294937600) (c:=38302433280) (u:=624771) (v:=306897) (w:=931668) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 38302433280+584992 ≤ Nat.count Nat.Prime 38316687360 :=
  join_positive_delta (a:=38302433280) (b:=38309626060) (c:=38316687360) (u:=295338) (v:=289654) (w:=584992) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 38279700480+1516660 ≤ Nat.count Nat.Prime 38316687360 :=
  join_positive_delta (a:=38279700480) (b:=38302433280) (c:=38316687360) (u:=931668) (v:=584992) (w:=1516660) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 38316687360+615348 ≤ Nat.count Nat.Prime 38331678720 :=
  join_positive_delta (a:=38316687360) (b:=38324060160) (c:=38331678720) (u:=302478) (v:=312870) (w:=615348) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 38331678720+599749 ≤ Nat.count Nat.Prime 38346301440 :=
  join_positive_delta (a:=38331678720) (b:=38338805760) (c:=38346301440) (u:=292039) (v:=307710) (w:=599749) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 38316687360+1215097 ≤ Nat.count Nat.Prime 38346301440 :=
  join_positive_delta (a:=38316687360) (b:=38331678720) (c:=38346301440) (u:=615348) (v:=599749) (w:=1215097) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 38279700480+2731757 ≤ Nat.count Nat.Prime 38346301440 :=
  join_positive_delta (a:=38279700480) (b:=38316687360) (c:=38346301440) (u:=1516660) (v:=1215097) (w:=2731757) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 38346301440+610077 ≤ Nat.count Nat.Prime 38361169920 :=
  join_positive_delta (a:=38346301440) (b:=38353674240) (c:=38361169920) (u:=302525) (v:=307552) (w:=610077) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 38346301440+912585 ≤ Nat.count Nat.Prime 38368542720 :=
  join_positive_delta (a:=38346301440) (b:=38361169920) (c:=38368542720) (u:=610077) (v:=302508) (w:=912585) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 38368542720+594891 ≤ Nat.count Nat.Prime 38383042560 :=
  join_positive_delta (a:=38368542720) (b:=38375915520) (c:=38383042560) (u:=302363) (v:=292528) (w:=594891) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 38346301440+1507476 ≤ Nat.count Nat.Prime 38383042560 :=
  join_positive_delta (a:=38346301440) (b:=38368542720) (c:=38383042560) (u:=912585) (v:=594891) (w:=1507476) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 38383042560+609724 ≤ Nat.count Nat.Prime 38397911040 :=
  join_positive_delta (a:=38383042560) (b:=38390538240) (c:=38397911040) (u:=307377) (v:=302347) (w:=609724) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 38397911040+605745 ≤ Nat.count Nat.Prime 38412656640 :=
  join_positive_delta (a:=38397911040) (b:=38405038080) (c:=38412656640) (u:=292646) (v:=313099) (w:=605745) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 38383042560+1215469 ≤ Nat.count Nat.Prime 38412656640 :=
  join_positive_delta (a:=38383042560) (b:=38397911040) (c:=38412656640) (u:=609724) (v:=605745) (w:=1215469) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 38346301440+2722945 ≤ Nat.count Nat.Prime 38412656640 :=
  join_positive_delta (a:=38346301440) (b:=38383042560) (c:=38412656640) (u:=1507476) (v:=1215469) (w:=2722945) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 38279700480+5454702 ≤ Nat.count Nat.Prime 38412656640 :=
  join_positive_delta (a:=38279700480) (b:=38346301440) (c:=38412656640) (u:=2731757) (v:=2722945) (w:=5454702) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 38412656640+620144 ≤ Nat.count Nat.Prime 38427770880 :=
  join_positive_delta (a:=38412656640) (b:=38420275200) (c:=38427770880) (u:=312647) (v:=307497) (w:=620144) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 38412656640+912313 ≤ Nat.count Nat.Prime 38434897920 :=
  join_positive_delta (a:=38412656640) (b:=38427770880) (c:=38434897920) (u:=620144) (v:=292169) (w:=912313) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 38434897920+614853 ≤ Nat.count Nat.Prime 38449889280 :=
  join_positive_delta (a:=38434897920) (b:=38442393600) (c:=38449889280) (u:=307479) (v:=307374) (w:=614853) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 38412656640+1527166 ≤ Nat.count Nat.Prime 38449889280 :=
  join_positive_delta (a:=38412656640) (b:=38434897920) (c:=38449889280) (u:=912313) (v:=614853) (w:=1527166) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 38449889280+604432 ≤ Nat.count Nat.Prime 38464634880 :=
  join_positive_delta (a:=38449889280) (b:=38457630720) (c:=38464634880) (u:=317448) (v:=286984) (w:=604432) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 38464634880+615363 ≤ Nat.count Nat.Prime 38479626240 :=
  join_positive_delta (a:=38464634880) (b:=38471884800) (c:=38479626240) (u:=297872) (v:=317491) (w:=615363) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 38449889280+1219795 ≤ Nat.count Nat.Prime 38479626240 :=
  join_positive_delta (a:=38449889280) (b:=38464634880) (c:=38479626240) (u:=604432) (v:=615363) (w:=1219795) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 38412656640+2746961 ≤ Nat.count Nat.Prime 38479626240 :=
  join_positive_delta (a:=38412656640) (b:=38449889280) (c:=38479626240) (u:=1527166) (v:=1219795) (w:=2746961) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 38479626240+600129 ≤ Nat.count Nat.Prime 38494248960 :=
  join_positive_delta (a:=38479626240) (b:=38486999040) (c:=38494248960) (u:=302513) (v:=297616) (w:=600129) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 38494248960+604670 ≤ Nat.count Nat.Prime 38508994560 :=
  join_positive_delta (a:=38494248960) (b:=38501744640) (c:=38508994560) (u:=307990) (v:=296680) (w:=604670) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 38479626240+1204799 ≤ Nat.count Nat.Prime 38508994560 :=
  join_positive_delta (a:=38479626240) (b:=38494248960) (c:=38508994560) (u:=600129) (v:=604670) (w:=1204799) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 38508994560+595657 ≤ Nat.count Nat.Prime 38523494400 :=
  join_positive_delta (a:=38508994560) (b:=38516244480) (c:=38523494400) (u:=298254) (v:=297403) (w:=595657) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 38523494400+609784 ≤ Nat.count Nat.Prime 38538362880 :=
  join_positive_delta (a:=38523494400) (b:=38530990080) (c:=38538362880) (u:=307508) (v:=302276) (w:=609784) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 38508994560+1205441 ≤ Nat.count Nat.Prime 38538362880 :=
  join_positive_delta (a:=38508994560) (b:=38523494400) (c:=38538362880) (u:=595657) (v:=609784) (w:=1205441) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 38479626240+2410240 ≤ Nat.count Nat.Prime 38538362880 :=
  join_positive_delta (a:=38479626240) (b:=38508994560) (c:=38538362880) (u:=1204799) (v:=1205441) (w:=2410240) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 38412656640+5157201 ≤ Nat.count Nat.Prime 38538362880 :=
  join_positive_delta (a:=38412656640) (b:=38479626240) (c:=38538362880) (u:=2746961) (v:=2410240) (w:=5157201) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 38279700480+10611903 ≤ Nat.count Nat.Prime 38538362880 :=
  join_positive_delta (a:=38279700480) (b:=38412656640) (c:=38538362880) (u:=5454702) (v:=5157201) (w:=10611903) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 38538362880+605156 ≤ Nat.count Nat.Prime 38553108480 :=
  join_positive_delta (a:=38538362880) (b:=38545858560) (c:=38553108480) (u:=307728) (v:=297428) (w:=605156) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 38538362880+912921 ≤ Nat.count Nat.Prime 38560604160 :=
  join_positive_delta (a:=38538362880) (b:=38553108480) (c:=38560604160) (u:=605156) (v:=307765) (w:=912921) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 38560604160+624502 ≤ Nat.count Nat.Prime 38575841280 :=
  join_positive_delta (a:=38560604160) (b:=38568222720) (c:=38575841280) (u:=312001) (v:=312501) (w:=624502) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 38538362880+1537423 ≤ Nat.count Nat.Prime 38575841280 :=
  join_positive_delta (a:=38538362880) (b:=38560604160) (c:=38575841280) (u:=912921) (v:=624502) (w:=1537423) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 38575841280+585255 ≤ Nat.count Nat.Prime 38590095360 :=
  join_positive_delta (a:=38575841280) (b:=38582968320) (c:=38590095360) (u:=292421) (v:=292834) (w:=585255) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 38590095360+625391 ≤ Nat.count Nat.Prime 38605332480 :=
  join_positive_delta (a:=38590095360) (b:=38597591040) (c:=38605332480) (u:=307512) (v:=317879) (w:=625391) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 38575841280+1210646 ≤ Nat.count Nat.Prime 38605332480 :=
  join_positive_delta (a:=38575841280) (b:=38590095360) (c:=38605332480) (u:=585255) (v:=625391) (w:=1210646) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 38538362880+2748069 ≤ Nat.count Nat.Prime 38605332480 :=
  join_positive_delta (a:=38538362880) (b:=38575841280) (c:=38605332480) (u:=1537423) (v:=1210646) (w:=2748069) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 38605332480+594458 ≤ Nat.count Nat.Prime 38619832320 :=
  join_positive_delta (a:=38605332480) (b:=38612582400) (c:=38619832320) (u:=297112) (v:=297346) (w:=594458) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 38619832320+619464 ≤ Nat.count Nat.Prime 38634946560 :=
  join_positive_delta (a:=38619832320) (b:=38627328000) (c:=38634946560) (u:=306676) (v:=312788) (w:=619464) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 38605332480+1213922 ≤ Nat.count Nat.Prime 38634946560 :=
  join_positive_delta (a:=38605332480) (b:=38619832320) (c:=38634946560) (u:=594458) (v:=619464) (w:=1213922) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 38634946560+604288 ≤ Nat.count Nat.Prime 38649692160 :=
  join_positive_delta (a:=38634946560) (b:=38642319360) (c:=38649692160) (u:=302746) (v:=301542) (w:=604288) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 38649692160+595767 ≤ Nat.count Nat.Prime 38664228243 :=
  join_positive_delta (a:=38649692160) (b:=38656819200) (c:=38664228243) (u:=292259) (v:=303508) (w:=595767) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 38634946560+1200055 ≤ Nat.count Nat.Prime 38664228243 :=
  join_positive_delta (a:=38634946560) (b:=38649692160) (c:=38664228243) (u:=604288) (v:=595767) (w:=1200055) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 38605332480+2413977 ≤ Nat.count Nat.Prime 38664228243 :=
  join_positive_delta (a:=38605332480) (b:=38634946560) (c:=38664228243) (u:=1213922) (v:=1200055) (w:=2413977) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 38538362880+5162046 ≤ Nat.count Nat.Prime 38664228243 :=
  join_positive_delta (a:=38538362880) (b:=38605332480) (c:=38664228243) (u:=2748069) (v:=2413977) (w:=5162046) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 38664228243+593574 ≤ Nat.count Nat.Prime 38678691840 :=
  join_positive_delta (a:=38664228243) (b:=38671319040) (c:=38678691840) (u:=291263) (v:=302311) (w:=593574) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 38664228243+896533 ≤ Nat.count Nat.Prime 38686064640 :=
  join_positive_delta (a:=38664228243) (b:=38678691840) (c:=38686064640) (u:=593574) (v:=302959) (w:=896533) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 38686064640+594954 ≤ Nat.count Nat.Prime 38700564480 :=
  join_positive_delta (a:=38686064640) (b:=38693314560) (c:=38700564480) (u:=297394) (v:=297560) (w:=594954) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 38664228243+1491487 ≤ Nat.count Nat.Prime 38700564480 :=
  join_positive_delta (a:=38664228243) (b:=38686064640) (c:=38700564480) (u:=896533) (v:=594954) (w:=1491487) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 38700564480+599183 ≤ Nat.count Nat.Prime 38715187200 :=
  join_positive_delta (a:=38700564480) (b:=38708060160) (c:=38715187200) (u:=307276) (v:=291907) (w:=599183) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 38715187200+612212 ≤ Nat.count Nat.Prime 38730116927 :=
  join_positive_delta (a:=38715187200) (b:=38722682880) (c:=38730116927) (u:=307654) (v:=304558) (w:=612212) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 38700564480+1211395 ≤ Nat.count Nat.Prime 38730116927 :=
  join_positive_delta (a:=38700564480) (b:=38715187200) (c:=38730116927) (u:=599183) (v:=612212) (w:=1211395) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 38664228243+2702882 ≤ Nat.count Nat.Prime 38730116927 :=
  join_positive_delta (a:=38664228243) (b:=38700564480) (c:=38730116927) (u:=1491487) (v:=1211395) (w:=2702882) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 38730116927+591465 ≤ Nat.count Nat.Prime 38744522494 :=
  join_positive_delta (a:=38730116927) (b:=38737551360) (c:=38744522494) (u:=305324) (v:=286141) (w:=591465) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 38744522494+615641 ≤ Nat.count Nat.Prime 38759546880 :=
  join_positive_delta (a:=38744522494) (b:=38752051200) (c:=38759546880) (u:=308650) (v:=306991) (w:=615641) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 38730116927+1207106 ≤ Nat.count Nat.Prime 38759546880 :=
  join_positive_delta (a:=38730116927) (b:=38744522494) (c:=38759546880) (u:=591465) (v:=615641) (w:=1207106) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 38759546880+605243 ≤ Nat.count Nat.Prime 38774292480 :=
  join_positive_delta (a:=38759546880) (b:=38766796800) (c:=38774292480) (u:=297767) (v:=307476) (w:=605243) b4160_4224 b4224_4288 (by decide)
theorem b4288_4366 : Nat.count Nat.Prime 38774292480+357611 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38774292480) (b:=38781296640) (c:=38783016960) (u:=286925) (v:=70686) (w:=357611) b4288_4352 b4352_4366 (by decide)
theorem b4160_4366 : Nat.count Nat.Prime 38759546880+962854 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38759546880) (b:=38774292480) (c:=38783016960) (u:=605243) (v:=357611) (w:=962854) b4160_4288 b4288_4366 (by decide)
theorem b3904_4366 : Nat.count Nat.Prime 38730116927+2169960 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38730116927) (b:=38759546880) (c:=38783016960) (u:=1207106) (v:=962854) (w:=2169960) b3904_4160 b4160_4366 (by decide)
theorem b3328_4366 : Nat.count Nat.Prime 38664228243+4872842 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38664228243) (b:=38730116927) (c:=38783016960) (u:=2702882) (v:=2169960) (w:=4872842) b3328_3904 b3904_4366 (by decide)
theorem b2240_4366 : Nat.count Nat.Prime 38538362880+10034888 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38538362880) (b:=38664228243) (c:=38783016960) (u:=5162046) (v:=4872842) (w:=10034888) b2240_3328 b3328_4366 (by decide)
theorem b0_4366 : Nat.count Nat.Prime 38279700480+20646791 ≤ Nat.count Nat.Prime 38783016960 :=
  join_positive_delta (a:=38279700480) (b:=38538362880) (c:=38783016960) (u:=10611903) (v:=10034888) (w:=20646791) b0_2240 b2240_4366 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38279700480=1641426989 := h0
theorem c4366 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38783016960=1662073780 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38538362880=1652038892 :=
  positive_midpoint (a:=38279700480) (b:=38538362880) (c:=38783016960) (lo:=1641426989) (mid:=1652038892) (hi:=1662073780) (u:=10611903) (v:=10034888) b0_2240 b2240_4366 (c0 h0 h1) (c4366 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38412656640=1646881691 :=
  positive_midpoint (a:=38279700480) (b:=38412656640) (c:=38538362880) (lo:=1641426989) (mid:=1646881691) (hi:=1652038892) (u:=5454702) (v:=5157201) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38346301440=1644158746 :=
  positive_midpoint (a:=38279700480) (b:=38346301440) (c:=38412656640) (lo:=1641426989) (mid:=1644158746) (hi:=1646881691) (u:=2731757) (v:=2722945) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38316687360=1642943649 :=
  positive_midpoint (a:=38279700480) (b:=38316687360) (c:=38346301440) (lo:=1641426989) (mid:=1642943649) (hi:=1644158746) (u:=1516660) (v:=1215097) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38302433280=1642358657 :=
  positive_midpoint (a:=38279700480) (b:=38302433280) (c:=38316687360) (lo:=1641426989) (mid:=1642358657) (hi:=1642943649) (u:=931668) (v:=584992) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38294937600=1642051760 :=
  positive_midpoint (a:=38279700480) (b:=38294937600) (c:=38302433280) (lo:=1641426989) (mid:=1642051760) (hi:=1642358657) (u:=624771) (v:=306897) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38287319040=1641738955 :=
  positive_midpoint (a:=38279700480) (b:=38287319040) (c:=38294937600) (lo:=1641426989) (mid:=1641738955) (hi:=1642051760) (u:=311966) (v:=312805) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38309626060=1642653995 :=
  positive_midpoint (a:=38302433280) (b:=38309626060) (c:=38316687360) (lo:=1642358657) (mid:=1642653995) (hi:=1642943649) (u:=295338) (v:=289654) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38331678720=1643558997 :=
  positive_midpoint (a:=38316687360) (b:=38331678720) (c:=38346301440) (lo:=1642943649) (mid:=1643558997) (hi:=1644158746) (u:=615348) (v:=599749) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38324060160=1643246127 :=
  positive_midpoint (a:=38316687360) (b:=38324060160) (c:=38331678720) (lo:=1642943649) (mid:=1643246127) (hi:=1643558997) (u:=302478) (v:=312870) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38338805760=1643851036 :=
  positive_midpoint (a:=38331678720) (b:=38338805760) (c:=38346301440) (lo:=1643558997) (mid:=1643851036) (hi:=1644158746) (u:=292039) (v:=307710) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38383042560=1645666222 :=
  positive_midpoint (a:=38346301440) (b:=38383042560) (c:=38412656640) (lo:=1644158746) (mid:=1645666222) (hi:=1646881691) (u:=1507476) (v:=1215469) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38368542720=1645071331 :=
  positive_midpoint (a:=38346301440) (b:=38368542720) (c:=38383042560) (lo:=1644158746) (mid:=1645071331) (hi:=1645666222) (u:=912585) (v:=594891) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38361169920=1644768823 :=
  positive_midpoint (a:=38346301440) (b:=38361169920) (c:=38368542720) (lo:=1644158746) (mid:=1644768823) (hi:=1645071331) (u:=610077) (v:=302508) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38353674240=1644461271 :=
  positive_midpoint (a:=38346301440) (b:=38353674240) (c:=38361169920) (lo:=1644158746) (mid:=1644461271) (hi:=1644768823) (u:=302525) (v:=307552) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38375915520=1645373694 :=
  positive_midpoint (a:=38368542720) (b:=38375915520) (c:=38383042560) (lo:=1645071331) (mid:=1645373694) (hi:=1645666222) (u:=302363) (v:=292528) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38397911040=1646275946 :=
  positive_midpoint (a:=38383042560) (b:=38397911040) (c:=38412656640) (lo:=1645666222) (mid:=1646275946) (hi:=1646881691) (u:=609724) (v:=605745) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38390538240=1645973599 :=
  positive_midpoint (a:=38383042560) (b:=38390538240) (c:=38397911040) (lo:=1645666222) (mid:=1645973599) (hi:=1646275946) (u:=307377) (v:=302347) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38405038080=1646568592 :=
  positive_midpoint (a:=38397911040) (b:=38405038080) (c:=38412656640) (lo:=1646275946) (mid:=1646568592) (hi:=1646881691) (u:=292646) (v:=313099) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38479626240=1649628652 :=
  positive_midpoint (a:=38412656640) (b:=38479626240) (c:=38538362880) (lo:=1646881691) (mid:=1649628652) (hi:=1652038892) (u:=2746961) (v:=2410240) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38449889280=1648408857 :=
  positive_midpoint (a:=38412656640) (b:=38449889280) (c:=38479626240) (lo:=1646881691) (mid:=1648408857) (hi:=1649628652) (u:=1527166) (v:=1219795) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38434897920=1647794004 :=
  positive_midpoint (a:=38412656640) (b:=38434897920) (c:=38449889280) (lo:=1646881691) (mid:=1647794004) (hi:=1648408857) (u:=912313) (v:=614853) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38427770880=1647501835 :=
  positive_midpoint (a:=38412656640) (b:=38427770880) (c:=38434897920) (lo:=1646881691) (mid:=1647501835) (hi:=1647794004) (u:=620144) (v:=292169) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38420275200=1647194338 :=
  positive_midpoint (a:=38412656640) (b:=38420275200) (c:=38427770880) (lo:=1646881691) (mid:=1647194338) (hi:=1647501835) (u:=312647) (v:=307497) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38442393600=1648101483 :=
  positive_midpoint (a:=38434897920) (b:=38442393600) (c:=38449889280) (lo:=1647794004) (mid:=1648101483) (hi:=1648408857) (u:=307479) (v:=307374) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38464634880=1649013289 :=
  positive_midpoint (a:=38449889280) (b:=38464634880) (c:=38479626240) (lo:=1648408857) (mid:=1649013289) (hi:=1649628652) (u:=604432) (v:=615363) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38457630720=1648726305 :=
  positive_midpoint (a:=38449889280) (b:=38457630720) (c:=38464634880) (lo:=1648408857) (mid:=1648726305) (hi:=1649013289) (u:=317448) (v:=286984) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38471884800=1649311161 :=
  positive_midpoint (a:=38464634880) (b:=38471884800) (c:=38479626240) (lo:=1649013289) (mid:=1649311161) (hi:=1649628652) (u:=297872) (v:=317491) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38508994560=1650833451 :=
  positive_midpoint (a:=38479626240) (b:=38508994560) (c:=38538362880) (lo:=1649628652) (mid:=1650833451) (hi:=1652038892) (u:=1204799) (v:=1205441) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38494248960=1650228781 :=
  positive_midpoint (a:=38479626240) (b:=38494248960) (c:=38508994560) (lo:=1649628652) (mid:=1650228781) (hi:=1650833451) (u:=600129) (v:=604670) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38486999040=1649931165 :=
  positive_midpoint (a:=38479626240) (b:=38486999040) (c:=38494248960) (lo:=1649628652) (mid:=1649931165) (hi:=1650228781) (u:=302513) (v:=297616) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38501744640=1650536771 :=
  positive_midpoint (a:=38494248960) (b:=38501744640) (c:=38508994560) (lo:=1650228781) (mid:=1650536771) (hi:=1650833451) (u:=307990) (v:=296680) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38523494400=1651429108 :=
  positive_midpoint (a:=38508994560) (b:=38523494400) (c:=38538362880) (lo:=1650833451) (mid:=1651429108) (hi:=1652038892) (u:=595657) (v:=609784) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38516244480=1651131705 :=
  positive_midpoint (a:=38508994560) (b:=38516244480) (c:=38523494400) (lo:=1650833451) (mid:=1651131705) (hi:=1651429108) (u:=298254) (v:=297403) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38530990080=1651736616 :=
  positive_midpoint (a:=38523494400) (b:=38530990080) (c:=38538362880) (lo:=1651429108) (mid:=1651736616) (hi:=1652038892) (u:=307508) (v:=302276) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38664228243=1657200938 :=
  positive_midpoint (a:=38538362880) (b:=38664228243) (c:=38783016960) (lo:=1652038892) (mid:=1657200938) (hi:=1662073780) (u:=5162046) (v:=4872842) b2240_3328 b3328_4366 (c2240 h0 h1) (c4366 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38605332480=1654786961 :=
  positive_midpoint (a:=38538362880) (b:=38605332480) (c:=38664228243) (lo:=1652038892) (mid:=1654786961) (hi:=1657200938) (u:=2748069) (v:=2413977) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38575841280=1653576315 :=
  positive_midpoint (a:=38538362880) (b:=38575841280) (c:=38605332480) (lo:=1652038892) (mid:=1653576315) (hi:=1654786961) (u:=1537423) (v:=1210646) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38560604160=1652951813 :=
  positive_midpoint (a:=38538362880) (b:=38560604160) (c:=38575841280) (lo:=1652038892) (mid:=1652951813) (hi:=1653576315) (u:=912921) (v:=624502) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38553108480=1652644048 :=
  positive_midpoint (a:=38538362880) (b:=38553108480) (c:=38560604160) (lo:=1652038892) (mid:=1652644048) (hi:=1652951813) (u:=605156) (v:=307765) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38545858560=1652346620 :=
  positive_midpoint (a:=38538362880) (b:=38545858560) (c:=38553108480) (lo:=1652038892) (mid:=1652346620) (hi:=1652644048) (u:=307728) (v:=297428) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38568222720=1653263814 :=
  positive_midpoint (a:=38560604160) (b:=38568222720) (c:=38575841280) (lo:=1652951813) (mid:=1653263814) (hi:=1653576315) (u:=312001) (v:=312501) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38590095360=1654161570 :=
  positive_midpoint (a:=38575841280) (b:=38590095360) (c:=38605332480) (lo:=1653576315) (mid:=1654161570) (hi:=1654786961) (u:=585255) (v:=625391) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38582968320=1653868736 :=
  positive_midpoint (a:=38575841280) (b:=38582968320) (c:=38590095360) (lo:=1653576315) (mid:=1653868736) (hi:=1654161570) (u:=292421) (v:=292834) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38597591040=1654469082 :=
  positive_midpoint (a:=38590095360) (b:=38597591040) (c:=38605332480) (lo:=1654161570) (mid:=1654469082) (hi:=1654786961) (u:=307512) (v:=317879) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38634946560=1656000883 :=
  positive_midpoint (a:=38605332480) (b:=38634946560) (c:=38664228243) (lo:=1654786961) (mid:=1656000883) (hi:=1657200938) (u:=1213922) (v:=1200055) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38619832320=1655381419 :=
  positive_midpoint (a:=38605332480) (b:=38619832320) (c:=38634946560) (lo:=1654786961) (mid:=1655381419) (hi:=1656000883) (u:=594458) (v:=619464) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38612582400=1655084073 :=
  positive_midpoint (a:=38605332480) (b:=38612582400) (c:=38619832320) (lo:=1654786961) (mid:=1655084073) (hi:=1655381419) (u:=297112) (v:=297346) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38627328000=1655688095 :=
  positive_midpoint (a:=38619832320) (b:=38627328000) (c:=38634946560) (lo:=1655381419) (mid:=1655688095) (hi:=1656000883) (u:=306676) (v:=312788) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38649692160=1656605171 :=
  positive_midpoint (a:=38634946560) (b:=38649692160) (c:=38664228243) (lo:=1656000883) (mid:=1656605171) (hi:=1657200938) (u:=604288) (v:=595767) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38642319360=1656303629 :=
  positive_midpoint (a:=38634946560) (b:=38642319360) (c:=38649692160) (lo:=1656000883) (mid:=1656303629) (hi:=1656605171) (u:=302746) (v:=301542) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38656819200=1656897430 :=
  positive_midpoint (a:=38649692160) (b:=38656819200) (c:=38664228243) (lo:=1656605171) (mid:=1656897430) (hi:=1657200938) (u:=292259) (v:=303508) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38730116927=1659903820 :=
  positive_midpoint (a:=38664228243) (b:=38730116927) (c:=38783016960) (lo:=1657200938) (mid:=1659903820) (hi:=1662073780) (u:=2702882) (v:=2169960) b3328_3904 b3904_4366 (c3328 h0 h1) (c4366 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38700564480=1658692425 :=
  positive_midpoint (a:=38664228243) (b:=38700564480) (c:=38730116927) (lo:=1657200938) (mid:=1658692425) (hi:=1659903820) (u:=1491487) (v:=1211395) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38686064640=1658097471 :=
  positive_midpoint (a:=38664228243) (b:=38686064640) (c:=38700564480) (lo:=1657200938) (mid:=1658097471) (hi:=1658692425) (u:=896533) (v:=594954) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38678691840=1657794512 :=
  positive_midpoint (a:=38664228243) (b:=38678691840) (c:=38686064640) (lo:=1657200938) (mid:=1657794512) (hi:=1658097471) (u:=593574) (v:=302959) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38671319040=1657492201 :=
  positive_midpoint (a:=38664228243) (b:=38671319040) (c:=38678691840) (lo:=1657200938) (mid:=1657492201) (hi:=1657794512) (u:=291263) (v:=302311) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38693314560=1658394865 :=
  positive_midpoint (a:=38686064640) (b:=38693314560) (c:=38700564480) (lo:=1658097471) (mid:=1658394865) (hi:=1658692425) (u:=297394) (v:=297560) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38715187200=1659291608 :=
  positive_midpoint (a:=38700564480) (b:=38715187200) (c:=38730116927) (lo:=1658692425) (mid:=1659291608) (hi:=1659903820) (u:=599183) (v:=612212) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38708060160=1658999701 :=
  positive_midpoint (a:=38700564480) (b:=38708060160) (c:=38715187200) (lo:=1658692425) (mid:=1658999701) (hi:=1659291608) (u:=307276) (v:=291907) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38722682880=1659599262 :=
  positive_midpoint (a:=38715187200) (b:=38722682880) (c:=38730116927) (lo:=1659291608) (mid:=1659599262) (hi:=1659903820) (u:=307654) (v:=304558) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38759546880=1661110926 :=
  positive_midpoint (a:=38730116927) (b:=38759546880) (c:=38783016960) (lo:=1659903820) (mid:=1661110926) (hi:=1662073780) (u:=1207106) (v:=962854) b3904_4160 b4160_4366 (c3904 h0 h1) (c4366 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38744522494=1660495285 :=
  positive_midpoint (a:=38730116927) (b:=38744522494) (c:=38759546880) (lo:=1659903820) (mid:=1660495285) (hi:=1661110926) (u:=591465) (v:=615641) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38737551360=1660209144 :=
  positive_midpoint (a:=38730116927) (b:=38737551360) (c:=38744522494) (lo:=1659903820) (mid:=1660209144) (hi:=1660495285) (u:=305324) (v:=286141) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38752051200=1660803935 :=
  positive_midpoint (a:=38744522494) (b:=38752051200) (c:=38759546880) (lo:=1660495285) (mid:=1660803935) (hi:=1661110926) (u:=308650) (v:=306991) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38774292480=1661716169 :=
  positive_midpoint (a:=38759546880) (b:=38774292480) (c:=38783016960) (lo:=1661110926) (mid:=1661716169) (hi:=1662073780) (u:=605243) (v:=357611) b4160_4288 b4288_4366 (c4160 h0 h1) (c4366 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38766796800=1661408693 :=
  positive_midpoint (a:=38759546880) (b:=38766796800) (c:=38774292480) (lo:=1661110926) (mid:=1661408693) (hi:=1661716169) (u:=297767) (v:=307476) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 38279700480=1641426989) (h1 : Nat.count Nat.Prime 38783016960=1662073780) : Nat.count Nat.Prime 38781296640=1662003094 :=
  positive_midpoint (a:=38774292480) (b:=38781296640) (c:=38783016960) (lo:=1661716169) (mid:=1662003094) (hi:=1662073780) (u:=286925) (v:=70686) b4288_4352 b4352_4366 (c4288 h0 h1) (c4366 h0 h1) (by decide) (by decide)
end ConfirmedCensus38279700480To38783016960
