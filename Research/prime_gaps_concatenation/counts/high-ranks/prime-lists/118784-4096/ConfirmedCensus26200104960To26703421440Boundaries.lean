module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Bounds0
import ConfirmedCensus26200104960To26703421440Bounds1
import ConfirmedCensus26200104960To26703421440Bounds10
import ConfirmedCensus26200104960To26703421440Bounds11
import ConfirmedCensus26200104960To26703421440Bounds12
import ConfirmedCensus26200104960To26703421440Bounds13
import ConfirmedCensus26200104960To26703421440Bounds14
import ConfirmedCensus26200104960To26703421440Bounds15
import ConfirmedCensus26200104960To26703421440Bounds16
import ConfirmedCensus26200104960To26703421440Bounds17
import ConfirmedCensus26200104960To26703421440Bounds18
import ConfirmedCensus26200104960To26703421440Bounds19
import ConfirmedCensus26200104960To26703421440Bounds2
import ConfirmedCensus26200104960To26703421440Bounds20
import ConfirmedCensus26200104960To26703421440Bounds21
import ConfirmedCensus26200104960To26703421440Bounds22
import ConfirmedCensus26200104960To26703421440Bounds23
import ConfirmedCensus26200104960To26703421440Bounds24
import ConfirmedCensus26200104960To26703421440Bounds25
import ConfirmedCensus26200104960To26703421440Bounds26
import ConfirmedCensus26200104960To26703421440Bounds27
import ConfirmedCensus26200104960To26703421440Bounds28
import ConfirmedCensus26200104960To26703421440Bounds29
import ConfirmedCensus26200104960To26703421440Bounds3
import ConfirmedCensus26200104960To26703421440Bounds30
import ConfirmedCensus26200104960To26703421440Bounds31
import ConfirmedCensus26200104960To26703421440Bounds32
import ConfirmedCensus26200104960To26703421440Bounds33
import ConfirmedCensus26200104960To26703421440Bounds34
import ConfirmedCensus26200104960To26703421440Bounds35
import ConfirmedCensus26200104960To26703421440Bounds36
import ConfirmedCensus26200104960To26703421440Bounds37
import ConfirmedCensus26200104960To26703421440Bounds38
import ConfirmedCensus26200104960To26703421440Bounds39
import ConfirmedCensus26200104960To26703421440Bounds4
import ConfirmedCensus26200104960To26703421440Bounds40
import ConfirmedCensus26200104960To26703421440Bounds41
import ConfirmedCensus26200104960To26703421440Bounds42
import ConfirmedCensus26200104960To26703421440Bounds43
import ConfirmedCensus26200104960To26703421440Bounds44
import ConfirmedCensus26200104960To26703421440Bounds45
import ConfirmedCensus26200104960To26703421440Bounds46
import ConfirmedCensus26200104960To26703421440Bounds47
import ConfirmedCensus26200104960To26703421440Bounds48
import ConfirmedCensus26200104960To26703421440Bounds49
import ConfirmedCensus26200104960To26703421440Bounds5
import ConfirmedCensus26200104960To26703421440Bounds50
import ConfirmedCensus26200104960To26703421440Bounds51
import ConfirmedCensus26200104960To26703421440Bounds52
import ConfirmedCensus26200104960To26703421440Bounds53
import ConfirmedCensus26200104960To26703421440Bounds54
import ConfirmedCensus26200104960To26703421440Bounds55
import ConfirmedCensus26200104960To26703421440Bounds56
import ConfirmedCensus26200104960To26703421440Bounds57
import ConfirmedCensus26200104960To26703421440Bounds58
import ConfirmedCensus26200104960To26703421440Bounds59
import ConfirmedCensus26200104960To26703421440Bounds6
import ConfirmedCensus26200104960To26703421440Bounds60
import ConfirmedCensus26200104960To26703421440Bounds61
import ConfirmedCensus26200104960To26703421440Bounds62
import ConfirmedCensus26200104960To26703421440Bounds63
import ConfirmedCensus26200104960To26703421440Bounds64
import ConfirmedCensus26200104960To26703421440Bounds65
import ConfirmedCensus26200104960To26703421440Bounds66
import ConfirmedCensus26200104960To26703421440Bounds67
import ConfirmedCensus26200104960To26703421440Bounds68
import ConfirmedCensus26200104960To26703421440Bounds69
import ConfirmedCensus26200104960To26703421440Bounds7
import ConfirmedCensus26200104960To26703421440Bounds70
import ConfirmedCensus26200104960To26703421440Bounds71
import ConfirmedCensus26200104960To26703421440Bounds72
import ConfirmedCensus26200104960To26703421440Bounds8
import ConfirmedCensus26200104960To26703421440Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem b0_128 : Nat.count Nat.Prime 26200104960+573480 ≤ Nat.count Nat.Prime 26213867520 :=
  join_positive_delta (a:=26200104960) (b:=26207232000) (c:=26213867520) (u:=297211) (v:=276269) (w:=573480) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 26200104960+855366 ≤ Nat.count Nat.Prime 26220625920 :=
  join_positive_delta (a:=26200104960) (b:=26213867520) (c:=26220625920) (u:=573480) (v:=281886) (w:=855366) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 26220625920+568789 ≤ Nat.count Nat.Prime 26234265600 :=
  join_positive_delta (a:=26220625920) (b:=26227261440) (c:=26234265600) (u:=276618) (v:=292171) (w:=568789) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 26200104960+1424155 ≤ Nat.count Nat.Prime 26234265600 :=
  join_positive_delta (a:=26200104960) (b:=26220625920) (c:=26234265600) (u:=855366) (v:=568789) (w:=1424155) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 26234265600+585708 ≤ Nat.count Nat.Prime 26248303704 :=
  join_positive_delta (a:=26234265600) (b:=26241515520) (c:=26248303704) (u:=302456) (v:=283252) (w:=585708) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 26234265600+870885 ≤ Nat.count Nat.Prime 26255155200 :=
  join_positive_delta (a:=26234265600) (b:=26248303704) (c:=26255155200) (u:=585708) (v:=285177) (w:=870885) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 26255155200+589164 ≤ Nat.count Nat.Prime 26269286400 :=
  join_positive_delta (a:=26255155200) (b:=26262036480) (c:=26269286400) (u:=287078) (v:=302086) (w:=589164) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 26234265600+1460049 ≤ Nat.count Nat.Prime 26269286400 :=
  join_positive_delta (a:=26234265600) (b:=26255155200) (c:=26269286400) (u:=870885) (v:=589164) (w:=1460049) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 26200104960+2884204 ≤ Nat.count Nat.Prime 26269286400 :=
  join_positive_delta (a:=26200104960) (b:=26234265600) (c:=26269286400) (u:=1424155) (v:=1460049) (w:=2884204) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 26269286400+594427 ≤ Nat.count Nat.Prime 26283540480 :=
  join_positive_delta (a:=26269286400) (b:=26276290560) (c:=26283540480) (u:=291478) (v:=302949) (w:=594427) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 26269286400+876164 ≤ Nat.count Nat.Prime 26290298880 :=
  join_positive_delta (a:=26269286400) (b:=26283540480) (c:=26290298880) (u:=594427) (v:=281737) (w:=876164) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 26290298880+558242 ≤ Nat.count Nat.Prime 26303692800 :=
  join_positive_delta (a:=26290298880) (b:=26297057280) (c:=26303692800) (u:=282120) (v:=276122) (w:=558242) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 26269286400+1434406 ≤ Nat.count Nat.Prime 26303692800 :=
  join_positive_delta (a:=26269286400) (b:=26290298880) (c:=26303692800) (u:=876164) (v:=558242) (w:=1434406) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 26303692800+589079 ≤ Nat.count Nat.Prime 26317824000 :=
  join_positive_delta (a:=26303692800) (b:=26310873495) (c:=26317824000) (u:=299446) (v:=289633) (w:=589079) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 26317824000+573643 ≤ Nat.count Nat.Prime 26331586560 :=
  join_positive_delta (a:=26317824000) (b:=26324705280) (c:=26331586560) (u:=287137) (v:=286506) (w:=573643) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 26303692800+1162722 ≤ Nat.count Nat.Prime 26331586560 :=
  join_positive_delta (a:=26303692800) (b:=26317824000) (c:=26331586560) (u:=589079) (v:=573643) (w:=1162722) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 26269286400+2597128 ≤ Nat.count Nat.Prime 26331586560 :=
  join_positive_delta (a:=26269286400) (b:=26303692800) (c:=26331586560) (u:=1434406) (v:=1162722) (w:=2597128) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 26200104960+5481332 ≤ Nat.count Nat.Prime 26331586560 :=
  join_positive_delta (a:=26200104960) (b:=26269286400) (c:=26331586560) (u:=2884204) (v:=2597128) (w:=5481332) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 26331586560+573673 ≤ Nat.count Nat.Prime 26345349120 :=
  join_positive_delta (a:=26331586560) (b:=26338344960) (c:=26345349120) (u:=281851) (v:=291822) (w:=573673) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 26331586560+860367 ≤ Nat.count Nat.Prime 26352230400 :=
  join_positive_delta (a:=26331586560) (b:=26345349120) (c:=26352230400) (u:=573673) (v:=286694) (w:=860367) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 26352230400+568421 ≤ Nat.count Nat.Prime 26365870080 :=
  join_positive_delta (a:=26352230400) (b:=26358865920) (c:=26365870080) (u:=276844) (v:=291577) (w:=568421) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 26331586560+1428788 ≤ Nat.count Nat.Prime 26365870080 :=
  join_positive_delta (a:=26331586560) (b:=26352230400) (c:=26365870080) (u:=860367) (v:=568421) (w:=1428788) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 26365870080+573811 ≤ Nat.count Nat.Prime 26379632640 :=
  join_positive_delta (a:=26365870080) (b:=26372907640) (c:=26379632640) (u:=293397) (v:=280414) (w:=573811) b1536_1600 b1600_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 26379632640+572751 ≤ Nat.count Nat.Prime 26393372097 :=
  join_positive_delta (a:=26379632640) (b:=26386636800) (c:=26393372097) (u:=292033) (v:=280718) (w:=572751) b1664_1728 b1728_1792 (by decide)
theorem b1536_1792 : Nat.count Nat.Prime 26365870080+1146562 ≤ Nat.count Nat.Prime 26393372097 :=
  join_positive_delta (a:=26365870080) (b:=26379632640) (c:=26393372097) (u:=573811) (v:=572751) (w:=1146562) b1536_1664 b1664_1792 (by decide)
theorem b1216_1792 : Nat.count Nat.Prime 26331586560+2575350 ≤ Nat.count Nat.Prime 26393372097 :=
  join_positive_delta (a:=26331586560) (b:=26365870080) (c:=26393372097) (u:=1428788) (v:=1146562) (w:=2575350) b1216_1536 b1536_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 26393372097+581412 ≤ Nat.count Nat.Prime 26407311657 :=
  join_positive_delta (a:=26393372097) (b:=26400399360) (c:=26407311657) (u:=293210) (v:=288202) (w:=581412) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 26393372097+871792 ≤ Nat.count Nat.Prime 26414284800 :=
  join_positive_delta (a:=26393372097) (b:=26407311657) (c:=26414284800) (u:=581412) (v:=290380) (w:=871792) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 26414284800+573530 ≤ Nat.count Nat.Prime 26428047360 :=
  join_positive_delta (a:=26414284800) (b:=26420920320) (c:=26428047360) (u:=276369) (v:=297161) (w:=573530) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 26393372097+1445322 ≤ Nat.count Nat.Prime 26428047360 :=
  join_positive_delta (a:=26393372097) (b:=26414284800) (c:=26428047360) (u:=871792) (v:=573530) (w:=1445322) b1792_1984 b1984_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 26428047360+582781 ≤ Nat.count Nat.Prime 26442055680 :=
  join_positive_delta (a:=26428047360) (b:=26435234997) (c:=26442055680) (u:=299204) (v:=283577) (w:=582781) b2112_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 26442055680+574125 ≤ Nat.count Nat.Prime 26455818240 :=
  join_positive_delta (a:=26442055680) (b:=26448814080) (c:=26455818240) (u:=281814) (v:=292311) (w:=574125) b2240_2304 b2304_2368 (by decide)
theorem b2112_2368 : Nat.count Nat.Prime 26428047360+1156906 ≤ Nat.count Nat.Prime 26455818240 :=
  join_positive_delta (a:=26428047360) (b:=26442055680) (c:=26455818240) (u:=582781) (v:=574125) (w:=1156906) b2112_2240 b2240_2368 (by decide)
theorem b1792_2368 : Nat.count Nat.Prime 26393372097+2602228 ≤ Nat.count Nat.Prime 26455818240 :=
  join_positive_delta (a:=26393372097) (b:=26428047360) (c:=26455818240) (u:=1445322) (v:=1156906) (w:=2602228) b1792_2112 b2112_2368 (by decide)
theorem b1216_2368 : Nat.count Nat.Prime 26331586560+5177578 ≤ Nat.count Nat.Prime 26455818240 :=
  join_positive_delta (a:=26331586560) (b:=26393372097) (c:=26455818240) (u:=2575350) (v:=2602228) (w:=5177578) b1216_1792 b1792_2368 (by decide)
theorem b0_2368 : Nat.count Nat.Prime 26200104960+10658910 ≤ Nat.count Nat.Prime 26455818240 :=
  join_positive_delta (a:=26200104960) (b:=26331586560) (c:=26455818240) (u:=5481332) (v:=5177578) (w:=10658910) b0_1216 b1216_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 26455818240+593329 ≤ Nat.count Nat.Prime 26470072320 :=
  join_positive_delta (a:=26455818240) (b:=26463191040) (c:=26470072320) (u:=306782) (v:=286547) (w:=593329) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 26455818240+880427 ≤ Nat.count Nat.Prime 26476953600 :=
  join_positive_delta (a:=26455818240) (b:=26470072320) (c:=26476953600) (u:=593329) (v:=287098) (w:=880427) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 26476953600+573065 ≤ Nat.count Nat.Prime 26490697792 :=
  join_positive_delta (a:=26476953600) (b:=26483957760) (c:=26490697792) (u:=291752) (v:=281313) (w:=573065) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 26455818240+1453492 ≤ Nat.count Nat.Prime 26490697792 :=
  join_positive_delta (a:=26455818240) (b:=26476953600) (c:=26490697792) (u:=880427) (v:=573065) (w:=1453492) b2368_2560 b2560_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 26490697792+584470 ≤ Nat.count Nat.Prime 26504724480 :=
  join_positive_delta (a:=26490697792) (b:=26497966080) (c:=26504724480) (u:=302489) (v:=281981) (w:=584470) b2688_2752 b2752_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 26504724480+578053 ≤ Nat.count Nat.Prime 26518609920 :=
  join_positive_delta (a:=26504724480) (b:=26511728640) (c:=26518609920) (u:=291315) (v:=286738) (w:=578053) b2816_2880 b2880_2944 (by decide)
theorem b2688_2944 : Nat.count Nat.Prime 26490697792+1162523 ≤ Nat.count Nat.Prime 26518609920 :=
  join_positive_delta (a:=26490697792) (b:=26504724480) (c:=26518609920) (u:=584470) (v:=578053) (w:=1162523) b2688_2816 b2816_2944 (by decide)
theorem b2368_2944 : Nat.count Nat.Prime 26455818240+2616015 ≤ Nat.count Nat.Prime 26518609920 :=
  join_positive_delta (a:=26455818240) (b:=26490697792) (c:=26518609920) (u:=1453492) (v:=1162523) (w:=2616015) b2368_2688 b2688_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 26518609920+589144 ≤ Nat.count Nat.Prime 26532741120 :=
  join_positive_delta (a:=26518609920) (b:=26525859840) (c:=26532741120) (u:=302305) (v:=286839) (w:=589144) b2944_3008 b3008_3072 (by decide)
theorem b2944_3136 : Nat.count Nat.Prime 26518609920+860746 ≤ Nat.count Nat.Prime 26539253760 :=
  join_positive_delta (a:=26518609920) (b:=26532741120) (c:=26539253760) (u:=589144) (v:=271602) (w:=860746) b2944_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 26539253760+568907 ≤ Nat.count Nat.Prime 26552893440 :=
  join_positive_delta (a:=26539253760) (b:=26546135040) (c:=26552893440) (u:=287335) (v:=281572) (w:=568907) b3136_3200 b3200_3264 (by decide)
theorem b2944_3264 : Nat.count Nat.Prime 26518609920+1429653 ≤ Nat.count Nat.Prime 26552893440 :=
  join_positive_delta (a:=26518609920) (b:=26539253760) (c:=26552893440) (u:=860746) (v:=568907) (w:=1429653) b2944_3136 b3136_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 26552893440+573148 ≤ Nat.count Nat.Prime 26566656000 :=
  join_positive_delta (a:=26552893440) (b:=26559651840) (c:=26566656000) (u:=281411) (v:=291737) (w:=573148) b3264_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 26566656000+598861 ≤ Nat.count Nat.Prime 26581032960 :=
  join_positive_delta (a:=26566656000) (b:=26574028800) (c:=26581032960) (u:=307128) (v:=291733) (w:=598861) b3392_3456 b3456_3520 (by decide)
theorem b3264_3520 : Nat.count Nat.Prime 26552893440+1172009 ≤ Nat.count Nat.Prime 26581032960 :=
  join_positive_delta (a:=26552893440) (b:=26566656000) (c:=26581032960) (u:=573148) (v:=598861) (w:=1172009) b3264_3392 b3392_3520 (by decide)
theorem b2944_3520 : Nat.count Nat.Prime 26518609920+2601662 ≤ Nat.count Nat.Prime 26581032960 :=
  join_positive_delta (a:=26518609920) (b:=26552893440) (c:=26581032960) (u:=1429653) (v:=1172009) (w:=2601662) b2944_3264 b3264_3520 (by decide)
theorem b2368_3520 : Nat.count Nat.Prime 26455818240+5217677 ≤ Nat.count Nat.Prime 26581032960 :=
  join_positive_delta (a:=26455818240) (b:=26518609920) (c:=26581032960) (u:=2616015) (v:=2601662) (w:=5217677) b2368_2944 b2944_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 26581032960+583591 ≤ Nat.count Nat.Prime 26595041280 :=
  join_positive_delta (a:=26581032960) (b:=26588037120) (c:=26595041280) (u:=291928) (v:=291663) (w:=583591) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 26581032960+860088 ≤ Nat.count Nat.Prime 26601676800 :=
  join_positive_delta (a:=26581032960) (b:=26595041280) (c:=26601676800) (u:=583591) (v:=276497) (w:=860088) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 26601676800+593455 ≤ Nat.count Nat.Prime 26615930880 :=
  join_positive_delta (a:=26601676800) (b:=26608926720) (c:=26615930880) (u:=302014) (v:=291441) (w:=593455) b3712_3776 b3776_3840 (by decide)
theorem b3520_3840 : Nat.count Nat.Prime 26581032960+1453543 ≤ Nat.count Nat.Prime 26615930880 :=
  join_positive_delta (a:=26581032960) (b:=26601676800) (c:=26615930880) (u:=860088) (v:=593455) (w:=1453543) b3520_3712 b3712_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 26615930880+565934 ≤ Nat.count Nat.Prime 26629527353 :=
  join_positive_delta (a:=26615930880) (b:=26622689280) (c:=26629527353) (u:=281287) (v:=284647) (w:=565934) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 26629527353+570792 ≤ Nat.count Nat.Prime 26643210240 :=
  join_positive_delta (a:=26629527353) (b:=26636328960) (c:=26643210240) (u:=283751) (v:=287041) (w:=570792) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 26615930880+1136726 ≤ Nat.count Nat.Prime 26643210240 :=
  join_positive_delta (a:=26615930880) (b:=26629527353) (c:=26643210240) (u:=565934) (v:=570792) (w:=1136726) b3840_3968 b3968_4096 (by decide)
theorem b3520_4096 : Nat.count Nat.Prime 26581032960+2590269 ≤ Nat.count Nat.Prime 26643210240 :=
  join_positive_delta (a:=26581032960) (b:=26615930880) (c:=26643210240) (u:=1453543) (v:=1136726) (w:=2590269) b3520_3840 b3840_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 26643210240+567988 ≤ Nat.count Nat.Prime 26656849920 :=
  join_positive_delta (a:=26643210240) (b:=26650091520) (c:=26656849920) (u:=286813) (v:=281175) (w:=567988) b4096_4160 b4160_4224 (by decide)
theorem b4096_4288 : Nat.count Nat.Prime 26643210240+839774 ≤ Nat.count Nat.Prime 26663362560 :=
  join_positive_delta (a:=26643210240) (b:=26656849920) (c:=26663362560) (u:=567988) (v:=271786) (w:=839774) b4096_4224 b4224_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 26663362560+568178 ≤ Nat.count Nat.Prime 26677002240 :=
  join_positive_delta (a:=26663362560) (b:=26670009308) (c:=26677002240) (u:=276739) (v:=291439) (w:=568178) b4288_4352 b4352_4416 (by decide)
theorem b4096_4416 : Nat.count Nat.Prime 26643210240+1407952 ≤ Nat.count Nat.Prime 26677002240 :=
  join_positive_delta (a:=26643210240) (b:=26663362560) (c:=26677002240) (u:=839774) (v:=568178) (w:=1407952) b4096_4288 b4288_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 26677002240+550721 ≤ Nat.count Nat.Prime 26690225239 :=
  join_positive_delta (a:=26677002240) (b:=26683673061) (c:=26690225239) (u:=277713) (v:=273008) (w:=550721) b4416_4480 b4480_4544 (by decide)
theorem b4544_4661 : Nat.count Nat.Prime 26690225239+549560 ≤ Nat.count Nat.Prime 26703421440 :=
  join_positive_delta (a:=26690225239) (b:=26697400320) (c:=26703421440) (u:=298960) (v:=250600) (w:=549560) b4544_4608 b4608_4661 (by decide)
theorem b4416_4661 : Nat.count Nat.Prime 26677002240+1100281 ≤ Nat.count Nat.Prime 26703421440 :=
  join_positive_delta (a:=26677002240) (b:=26690225239) (c:=26703421440) (u:=550721) (v:=549560) (w:=1100281) b4416_4544 b4544_4661 (by decide)
theorem b4096_4661 : Nat.count Nat.Prime 26643210240+2508233 ≤ Nat.count Nat.Prime 26703421440 :=
  join_positive_delta (a:=26643210240) (b:=26677002240) (c:=26703421440) (u:=1407952) (v:=1100281) (w:=2508233) b4096_4416 b4416_4661 (by decide)
theorem b3520_4661 : Nat.count Nat.Prime 26581032960+5098502 ≤ Nat.count Nat.Prime 26703421440 :=
  join_positive_delta (a:=26581032960) (b:=26643210240) (c:=26703421440) (u:=2590269) (v:=2508233) (w:=5098502) b3520_4096 b4096_4661 (by decide)
theorem b2368_4661 : Nat.count Nat.Prime 26455818240+10316179 ≤ Nat.count Nat.Prime 26703421440 :=
  join_positive_delta (a:=26455818240) (b:=26581032960) (c:=26703421440) (u:=5217677) (v:=5098502) (w:=10316179) b2368_3520 b3520_4661 (by decide)
theorem b0_4661 : Nat.count Nat.Prime 26200104960+20975089 ≤ Nat.count Nat.Prime 26703421440 :=
  join_positive_delta (a:=26200104960) (b:=26455818240) (c:=26703421440) (u:=10658910) (v:=10316179) (w:=20975089) b0_2368 b2368_4661 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26200104960=1142060462 := h0
theorem c4661 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26703421440=1163035551 := h1
theorem c2368 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26455818240=1152719372 :=
  positive_midpoint (a:=26200104960) (b:=26455818240) (c:=26703421440) (lo:=1142060462) (mid:=1152719372) (hi:=1163035551) (u:=10658910) (v:=10316179) b0_2368 b2368_4661 (c0 h0 h1) (c4661 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26331586560=1147541794 :=
  positive_midpoint (a:=26200104960) (b:=26331586560) (c:=26455818240) (lo:=1142060462) (mid:=1147541794) (hi:=1152719372) (u:=5481332) (v:=5177578) b0_1216 b1216_2368 (c0 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26269286400=1144944666 :=
  positive_midpoint (a:=26200104960) (b:=26269286400) (c:=26331586560) (lo:=1142060462) (mid:=1144944666) (hi:=1147541794) (u:=2884204) (v:=2597128) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26234265600=1143484617 :=
  positive_midpoint (a:=26200104960) (b:=26234265600) (c:=26269286400) (lo:=1142060462) (mid:=1143484617) (hi:=1144944666) (u:=1424155) (v:=1460049) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220625920=1142915828 :=
  positive_midpoint (a:=26200104960) (b:=26220625920) (c:=26234265600) (lo:=1142060462) (mid:=1142915828) (hi:=1143484617) (u:=855366) (v:=568789) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213867520=1142633942 :=
  positive_midpoint (a:=26200104960) (b:=26213867520) (c:=26220625920) (lo:=1142060462) (mid:=1142633942) (hi:=1142915828) (u:=573480) (v:=281886) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26207232000=1142357673 :=
  positive_midpoint (a:=26200104960) (b:=26207232000) (c:=26213867520) (lo:=1142060462) (mid:=1142357673) (hi:=1142633942) (u:=297211) (v:=276269) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26227261440=1143192446 :=
  positive_midpoint (a:=26220625920) (b:=26227261440) (c:=26234265600) (lo:=1142915828) (mid:=1143192446) (hi:=1143484617) (u:=276618) (v:=292171) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26255155200=1144355502 :=
  positive_midpoint (a:=26234265600) (b:=26255155200) (c:=26269286400) (lo:=1143484617) (mid:=1144355502) (hi:=1144944666) (u:=870885) (v:=589164) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26248303704=1144070325 :=
  positive_midpoint (a:=26234265600) (b:=26248303704) (c:=26255155200) (lo:=1143484617) (mid:=1144070325) (hi:=1144355502) (u:=585708) (v:=285177) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26241515520=1143787073 :=
  positive_midpoint (a:=26234265600) (b:=26241515520) (c:=26248303704) (lo:=1143484617) (mid:=1143787073) (hi:=1144070325) (u:=302456) (v:=283252) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26262036480=1144642580 :=
  positive_midpoint (a:=26255155200) (b:=26262036480) (c:=26269286400) (lo:=1144355502) (mid:=1144642580) (hi:=1144944666) (u:=287078) (v:=302086) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26303692800=1146379072 :=
  positive_midpoint (a:=26269286400) (b:=26303692800) (c:=26331586560) (lo:=1144944666) (mid:=1146379072) (hi:=1147541794) (u:=1434406) (v:=1162722) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26290298880=1145820830 :=
  positive_midpoint (a:=26269286400) (b:=26290298880) (c:=26303692800) (lo:=1144944666) (mid:=1145820830) (hi:=1146379072) (u:=876164) (v:=558242) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26283540480=1145539093 :=
  positive_midpoint (a:=26269286400) (b:=26283540480) (c:=26290298880) (lo:=1144944666) (mid:=1145539093) (hi:=1145820830) (u:=594427) (v:=281737) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26276290560=1145236144 :=
  positive_midpoint (a:=26269286400) (b:=26276290560) (c:=26283540480) (lo:=1144944666) (mid:=1145236144) (hi:=1145539093) (u:=291478) (v:=302949) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26297057280=1146102950 :=
  positive_midpoint (a:=26290298880) (b:=26297057280) (c:=26303692800) (lo:=1145820830) (mid:=1146102950) (hi:=1146379072) (u:=282120) (v:=276122) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26317824000=1146968151 :=
  positive_midpoint (a:=26303692800) (b:=26317824000) (c:=26331586560) (lo:=1146379072) (mid:=1146968151) (hi:=1147541794) (u:=589079) (v:=573643) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26310873495=1146678518 :=
  positive_midpoint (a:=26303692800) (b:=26310873495) (c:=26317824000) (lo:=1146379072) (mid:=1146678518) (hi:=1146968151) (u:=299446) (v:=289633) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26324705280=1147255288 :=
  positive_midpoint (a:=26317824000) (b:=26324705280) (c:=26331586560) (lo:=1146968151) (mid:=1147255288) (hi:=1147541794) (u:=287137) (v:=286506) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26393372097=1150117144 :=
  positive_midpoint (a:=26331586560) (b:=26393372097) (c:=26455818240) (lo:=1147541794) (mid:=1150117144) (hi:=1152719372) (u:=2575350) (v:=2602228) b1216_1792 b1792_2368 (c1216 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26365870080=1148970582 :=
  positive_midpoint (a:=26331586560) (b:=26365870080) (c:=26393372097) (lo:=1147541794) (mid:=1148970582) (hi:=1150117144) (u:=1428788) (v:=1146562) b1216_1536 b1536_1792 (c1216 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26352230400=1148402161 :=
  positive_midpoint (a:=26331586560) (b:=26352230400) (c:=26365870080) (lo:=1147541794) (mid:=1148402161) (hi:=1148970582) (u:=860367) (v:=568421) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26345349120=1148115467 :=
  positive_midpoint (a:=26331586560) (b:=26345349120) (c:=26352230400) (lo:=1147541794) (mid:=1148115467) (hi:=1148402161) (u:=573673) (v:=286694) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26338344960=1147823645 :=
  positive_midpoint (a:=26331586560) (b:=26338344960) (c:=26345349120) (lo:=1147541794) (mid:=1147823645) (hi:=1148115467) (u:=281851) (v:=291822) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26358865920=1148679005 :=
  positive_midpoint (a:=26352230400) (b:=26358865920) (c:=26365870080) (lo:=1148402161) (mid:=1148679005) (hi:=1148970582) (u:=276844) (v:=291577) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26379632640=1149544393 :=
  positive_midpoint (a:=26365870080) (b:=26379632640) (c:=26393372097) (lo:=1148970582) (mid:=1149544393) (hi:=1150117144) (u:=573811) (v:=572751) b1536_1664 b1664_1792 (c1536 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26372907640=1149263979 :=
  positive_midpoint (a:=26365870080) (b:=26372907640) (c:=26379632640) (lo:=1148970582) (mid:=1149263979) (hi:=1149544393) (u:=293397) (v:=280414) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26386636800=1149836426 :=
  positive_midpoint (a:=26379632640) (b:=26386636800) (c:=26393372097) (lo:=1149544393) (mid:=1149836426) (hi:=1150117144) (u:=292033) (v:=280718) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26428047360=1151562466 :=
  positive_midpoint (a:=26393372097) (b:=26428047360) (c:=26455818240) (lo:=1150117144) (mid:=1151562466) (hi:=1152719372) (u:=1445322) (v:=1156906) b1792_2112 b2112_2368 (c1792 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26414284800=1150988936 :=
  positive_midpoint (a:=26393372097) (b:=26414284800) (c:=26428047360) (lo:=1150117144) (mid:=1150988936) (hi:=1151562466) (u:=871792) (v:=573530) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26407311657=1150698556 :=
  positive_midpoint (a:=26393372097) (b:=26407311657) (c:=26414284800) (lo:=1150117144) (mid:=1150698556) (hi:=1150988936) (u:=581412) (v:=290380) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26400399360=1150410354 :=
  positive_midpoint (a:=26393372097) (b:=26400399360) (c:=26407311657) (lo:=1150117144) (mid:=1150410354) (hi:=1150698556) (u:=293210) (v:=288202) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26420920320=1151265305 :=
  positive_midpoint (a:=26414284800) (b:=26420920320) (c:=26428047360) (lo:=1150988936) (mid:=1151265305) (hi:=1151562466) (u:=276369) (v:=297161) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26442055680=1152145247 :=
  positive_midpoint (a:=26428047360) (b:=26442055680) (c:=26455818240) (lo:=1151562466) (mid:=1152145247) (hi:=1152719372) (u:=582781) (v:=574125) b2112_2240 b2240_2368 (c2112 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26435234997=1151861670 :=
  positive_midpoint (a:=26428047360) (b:=26435234997) (c:=26442055680) (lo:=1151562466) (mid:=1151861670) (hi:=1152145247) (u:=299204) (v:=283577) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26448814080=1152427061 :=
  positive_midpoint (a:=26442055680) (b:=26448814080) (c:=26455818240) (lo:=1152145247) (mid:=1152427061) (hi:=1152719372) (u:=281814) (v:=292311) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26581032960=1157937049 :=
  positive_midpoint (a:=26455818240) (b:=26581032960) (c:=26703421440) (lo:=1152719372) (mid:=1157937049) (hi:=1163035551) (u:=5217677) (v:=5098502) b2368_3520 b3520_4661 (c2368 h0 h1) (c4661 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26518609920=1155335387 :=
  positive_midpoint (a:=26455818240) (b:=26518609920) (c:=26581032960) (lo:=1152719372) (mid:=1155335387) (hi:=1157937049) (u:=2616015) (v:=2601662) b2368_2944 b2944_3520 (c2368 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26490697792=1154172864 :=
  positive_midpoint (a:=26455818240) (b:=26490697792) (c:=26518609920) (lo:=1152719372) (mid:=1154172864) (hi:=1155335387) (u:=1453492) (v:=1162523) b2368_2688 b2688_2944 (c2368 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26476953600=1153599799 :=
  positive_midpoint (a:=26455818240) (b:=26476953600) (c:=26490697792) (lo:=1152719372) (mid:=1153599799) (hi:=1154172864) (u:=880427) (v:=573065) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26470072320=1153312701 :=
  positive_midpoint (a:=26455818240) (b:=26470072320) (c:=26476953600) (lo:=1152719372) (mid:=1153312701) (hi:=1153599799) (u:=593329) (v:=287098) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26463191040=1153026154 :=
  positive_midpoint (a:=26455818240) (b:=26463191040) (c:=26470072320) (lo:=1152719372) (mid:=1153026154) (hi:=1153312701) (u:=306782) (v:=286547) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26483957760=1153891551 :=
  positive_midpoint (a:=26476953600) (b:=26483957760) (c:=26490697792) (lo:=1153599799) (mid:=1153891551) (hi:=1154172864) (u:=291752) (v:=281313) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26504724480=1154757334 :=
  positive_midpoint (a:=26490697792) (b:=26504724480) (c:=26518609920) (lo:=1154172864) (mid:=1154757334) (hi:=1155335387) (u:=584470) (v:=578053) b2688_2816 b2816_2944 (c2688 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26497966080=1154475353 :=
  positive_midpoint (a:=26490697792) (b:=26497966080) (c:=26504724480) (lo:=1154172864) (mid:=1154475353) (hi:=1154757334) (u:=302489) (v:=281981) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26511728640=1155048649 :=
  positive_midpoint (a:=26504724480) (b:=26511728640) (c:=26518609920) (lo:=1154757334) (mid:=1155048649) (hi:=1155335387) (u:=291315) (v:=286738) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26552893440=1156765040 :=
  positive_midpoint (a:=26518609920) (b:=26552893440) (c:=26581032960) (lo:=1155335387) (mid:=1156765040) (hi:=1157937049) (u:=1429653) (v:=1172009) b2944_3264 b3264_3520 (c2944 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26539253760=1156196133 :=
  positive_midpoint (a:=26518609920) (b:=26539253760) (c:=26552893440) (lo:=1155335387) (mid:=1156196133) (hi:=1156765040) (u:=860746) (v:=568907) b2944_3136 b3136_3264 (c2944 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26532741120=1155924531 :=
  positive_midpoint (a:=26518609920) (b:=26532741120) (c:=26539253760) (lo:=1155335387) (mid:=1155924531) (hi:=1156196133) (u:=589144) (v:=271602) b2944_3072 b3072_3136 (c2944 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26525859840=1155637692 :=
  positive_midpoint (a:=26518609920) (b:=26525859840) (c:=26532741120) (lo:=1155335387) (mid:=1155637692) (hi:=1155924531) (u:=302305) (v:=286839) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26546135040=1156483468 :=
  positive_midpoint (a:=26539253760) (b:=26546135040) (c:=26552893440) (lo:=1156196133) (mid:=1156483468) (hi:=1156765040) (u:=287335) (v:=281572) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26566656000=1157338188 :=
  positive_midpoint (a:=26552893440) (b:=26566656000) (c:=26581032960) (lo:=1156765040) (mid:=1157338188) (hi:=1157937049) (u:=573148) (v:=598861) b3264_3392 b3392_3520 (c3264 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26559651840=1157046451 :=
  positive_midpoint (a:=26552893440) (b:=26559651840) (c:=26566656000) (lo:=1156765040) (mid:=1157046451) (hi:=1157338188) (u:=281411) (v:=291737) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26574028800=1157645316 :=
  positive_midpoint (a:=26566656000) (b:=26574028800) (c:=26581032960) (lo:=1157338188) (mid:=1157645316) (hi:=1157937049) (u:=307128) (v:=291733) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26643210240=1160527318 :=
  positive_midpoint (a:=26581032960) (b:=26643210240) (c:=26703421440) (lo:=1157937049) (mid:=1160527318) (hi:=1163035551) (u:=2590269) (v:=2508233) b3520_4096 b4096_4661 (c3520 h0 h1) (c4661 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26615930880=1159390592 :=
  positive_midpoint (a:=26581032960) (b:=26615930880) (c:=26643210240) (lo:=1157937049) (mid:=1159390592) (hi:=1160527318) (u:=1453543) (v:=1136726) b3520_3840 b3840_4096 (c3520 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26601676800=1158797137 :=
  positive_midpoint (a:=26581032960) (b:=26601676800) (c:=26615930880) (lo:=1157937049) (mid:=1158797137) (hi:=1159390592) (u:=860088) (v:=593455) b3520_3712 b3712_3840 (c3520 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26595041280=1158520640 :=
  positive_midpoint (a:=26581032960) (b:=26595041280) (c:=26601676800) (lo:=1157937049) (mid:=1158520640) (hi:=1158797137) (u:=583591) (v:=276497) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26588037120=1158228977 :=
  positive_midpoint (a:=26581032960) (b:=26588037120) (c:=26595041280) (lo:=1157937049) (mid:=1158228977) (hi:=1158520640) (u:=291928) (v:=291663) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26608926720=1159099151 :=
  positive_midpoint (a:=26601676800) (b:=26608926720) (c:=26615930880) (lo:=1158797137) (mid:=1159099151) (hi:=1159390592) (u:=302014) (v:=291441) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26629527353=1159956526 :=
  positive_midpoint (a:=26615930880) (b:=26629527353) (c:=26643210240) (lo:=1159390592) (mid:=1159956526) (hi:=1160527318) (u:=565934) (v:=570792) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26622689280=1159671879 :=
  positive_midpoint (a:=26615930880) (b:=26622689280) (c:=26629527353) (lo:=1159390592) (mid:=1159671879) (hi:=1159956526) (u:=281287) (v:=284647) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26636328960=1160240277 :=
  positive_midpoint (a:=26629527353) (b:=26636328960) (c:=26643210240) (lo:=1159956526) (mid:=1160240277) (hi:=1160527318) (u:=283751) (v:=287041) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26677002240=1161935270 :=
  positive_midpoint (a:=26643210240) (b:=26677002240) (c:=26703421440) (lo:=1160527318) (mid:=1161935270) (hi:=1163035551) (u:=1407952) (v:=1100281) b4096_4416 b4416_4661 (c4096 h0 h1) (c4661 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26663362560=1161367092 :=
  positive_midpoint (a:=26643210240) (b:=26663362560) (c:=26677002240) (lo:=1160527318) (mid:=1161367092) (hi:=1161935270) (u:=839774) (v:=568178) b4096_4288 b4288_4416 (c4096 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26656849920=1161095306 :=
  positive_midpoint (a:=26643210240) (b:=26656849920) (c:=26663362560) (lo:=1160527318) (mid:=1161095306) (hi:=1161367092) (u:=567988) (v:=271786) b4096_4224 b4224_4288 (c4096 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26650091520=1160814131 :=
  positive_midpoint (a:=26643210240) (b:=26650091520) (c:=26656849920) (lo:=1160527318) (mid:=1160814131) (hi:=1161095306) (u:=286813) (v:=281175) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26670009308=1161643831 :=
  positive_midpoint (a:=26663362560) (b:=26670009308) (c:=26677002240) (lo:=1161367092) (mid:=1161643831) (hi:=1161935270) (u:=276739) (v:=291439) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26690225239=1162485991 :=
  positive_midpoint (a:=26677002240) (b:=26690225239) (c:=26703421440) (lo:=1161935270) (mid:=1162485991) (hi:=1163035551) (u:=550721) (v:=549560) b4416_4544 b4544_4661 (c4416 h0 h1) (c4661 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26683673061=1162212983 :=
  positive_midpoint (a:=26677002240) (b:=26683673061) (c:=26690225239) (lo:=1161935270) (mid:=1162212983) (hi:=1162485991) (u:=277713) (v:=273008) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26697400320=1162784951 :=
  positive_midpoint (a:=26690225239) (b:=26697400320) (c:=26703421440) (lo:=1162485991) (mid:=1162784951) (hi:=1163035551) (u:=298960) (v:=250600) b4544_4608 b4608_4661 (c4544 h0 h1) (c4661 h0 h1) (by decide) (by decide)
end ConfirmedCensus26200104960To26703421440
