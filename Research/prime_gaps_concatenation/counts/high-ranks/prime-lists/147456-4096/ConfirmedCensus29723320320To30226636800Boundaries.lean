module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29723320320To30226636800Bounds0
import ConfirmedCensus29723320320To30226636800Bounds1
import ConfirmedCensus29723320320To30226636800Bounds10
import ConfirmedCensus29723320320To30226636800Bounds11
import ConfirmedCensus29723320320To30226636800Bounds12
import ConfirmedCensus29723320320To30226636800Bounds13
import ConfirmedCensus29723320320To30226636800Bounds14
import ConfirmedCensus29723320320To30226636800Bounds15
import ConfirmedCensus29723320320To30226636800Bounds16
import ConfirmedCensus29723320320To30226636800Bounds17
import ConfirmedCensus29723320320To30226636800Bounds18
import ConfirmedCensus29723320320To30226636800Bounds19
import ConfirmedCensus29723320320To30226636800Bounds2
import ConfirmedCensus29723320320To30226636800Bounds20
import ConfirmedCensus29723320320To30226636800Bounds21
import ConfirmedCensus29723320320To30226636800Bounds22
import ConfirmedCensus29723320320To30226636800Bounds23
import ConfirmedCensus29723320320To30226636800Bounds24
import ConfirmedCensus29723320320To30226636800Bounds25
import ConfirmedCensus29723320320To30226636800Bounds26
import ConfirmedCensus29723320320To30226636800Bounds27
import ConfirmedCensus29723320320To30226636800Bounds28
import ConfirmedCensus29723320320To30226636800Bounds29
import ConfirmedCensus29723320320To30226636800Bounds3
import ConfirmedCensus29723320320To30226636800Bounds30
import ConfirmedCensus29723320320To30226636800Bounds31
import ConfirmedCensus29723320320To30226636800Bounds32
import ConfirmedCensus29723320320To30226636800Bounds33
import ConfirmedCensus29723320320To30226636800Bounds34
import ConfirmedCensus29723320320To30226636800Bounds35
import ConfirmedCensus29723320320To30226636800Bounds36
import ConfirmedCensus29723320320To30226636800Bounds37
import ConfirmedCensus29723320320To30226636800Bounds38
import ConfirmedCensus29723320320To30226636800Bounds39
import ConfirmedCensus29723320320To30226636800Bounds4
import ConfirmedCensus29723320320To30226636800Bounds40
import ConfirmedCensus29723320320To30226636800Bounds41
import ConfirmedCensus29723320320To30226636800Bounds42
import ConfirmedCensus29723320320To30226636800Bounds43
import ConfirmedCensus29723320320To30226636800Bounds44
import ConfirmedCensus29723320320To30226636800Bounds45
import ConfirmedCensus29723320320To30226636800Bounds46
import ConfirmedCensus29723320320To30226636800Bounds47
import ConfirmedCensus29723320320To30226636800Bounds48
import ConfirmedCensus29723320320To30226636800Bounds49
import ConfirmedCensus29723320320To30226636800Bounds5
import ConfirmedCensus29723320320To30226636800Bounds50
import ConfirmedCensus29723320320To30226636800Bounds51
import ConfirmedCensus29723320320To30226636800Bounds52
import ConfirmedCensus29723320320To30226636800Bounds53
import ConfirmedCensus29723320320To30226636800Bounds54
import ConfirmedCensus29723320320To30226636800Bounds55
import ConfirmedCensus29723320320To30226636800Bounds56
import ConfirmedCensus29723320320To30226636800Bounds57
import ConfirmedCensus29723320320To30226636800Bounds58
import ConfirmedCensus29723320320To30226636800Bounds59
import ConfirmedCensus29723320320To30226636800Bounds6
import ConfirmedCensus29723320320To30226636800Bounds60
import ConfirmedCensus29723320320To30226636800Bounds61
import ConfirmedCensus29723320320To30226636800Bounds62
import ConfirmedCensus29723320320To30226636800Bounds63
import ConfirmedCensus29723320320To30226636800Bounds64
import ConfirmedCensus29723320320To30226636800Bounds65
import ConfirmedCensus29723320320To30226636800Bounds66
import ConfirmedCensus29723320320To30226636800Bounds67
import ConfirmedCensus29723320320To30226636800Bounds68
import ConfirmedCensus29723320320To30226636800Bounds69
import ConfirmedCensus29723320320To30226636800Bounds7
import ConfirmedCensus29723320320To30226636800Bounds70
import ConfirmedCensus29723320320To30226636800Bounds8
import ConfirmedCensus29723320320To30226636800Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29723320320To30226636800
theorem b0_128 : Nat.count Nat.Prime 29723320320+611895 ≤ Nat.count Nat.Prime 29738065920 :=
  join_positive_delta (a:=29723320320) (b:=29730570240) (c:=29738065920) (u:=300977) (v:=310918) (w:=611895) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 29723320320+887376 ≤ Nat.count Nat.Prime 29744701440 :=
  join_positive_delta (a:=29723320320) (b:=29738065920) (c:=29744701440) (u:=611895) (v:=275481) (w:=887376) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 29744701440+586025 ≤ Nat.count Nat.Prime 29758832640 :=
  join_positive_delta (a:=29744701440) (b:=29751828480) (c:=29758832640) (u:=296246) (v:=289779) (w:=586025) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 29723320320+1473401 ≤ Nat.count Nat.Prime 29758832640 :=
  join_positive_delta (a:=29723320320) (b:=29744701440) (c:=29758832640) (u:=887376) (v:=586025) (w:=1473401) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 29758832640+601370 ≤ Nat.count Nat.Prime 29773332480 :=
  join_positive_delta (a:=29758832640) (b:=29766082560) (c:=29773332480) (u:=300901) (v:=300469) (w:=601370) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 29773332480+591174 ≤ Nat.count Nat.Prime 29787586560 :=
  join_positive_delta (a:=29773332480) (b:=29780336640) (c:=29787586560) (u:=290524) (v:=300650) (w:=591174) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 29758832640+1192544 ≤ Nat.count Nat.Prime 29787586560 :=
  join_positive_delta (a:=29758832640) (b:=29773332480) (c:=29787586560) (u:=601370) (v:=591174) (w:=1192544) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 29723320320+2665945 ≤ Nat.count Nat.Prime 29787586560 :=
  join_positive_delta (a:=29723320320) (b:=29758832640) (c:=29787586560) (u:=1473401) (v:=1192544) (w:=2665945) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 29787586560+586547 ≤ Nat.count Nat.Prime 29801717760 :=
  join_positive_delta (a:=29787586560) (b:=29794467840) (c:=29801717760) (u:=285194) (v:=301353) (w:=586547) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 29787586560+881773 ≤ Nat.count Nat.Prime 29808844800 :=
  join_positive_delta (a:=29787586560) (b:=29801717760) (c:=29808844800) (u:=586547) (v:=295226) (w:=881773) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 29808844800+596423 ≤ Nat.count Nat.Prime 29823221760 :=
  join_positive_delta (a:=29808844800) (b:=29815971840) (c:=29823221760) (u:=295705) (v:=300718) (w:=596423) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 29787586560+1478196 ≤ Nat.count Nat.Prime 29823221760 :=
  join_positive_delta (a:=29787586560) (b:=29808844800) (c:=29823221760) (u:=881773) (v:=596423) (w:=1478196) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 29823221760+590428 ≤ Nat.count Nat.Prime 29837475840 :=
  join_positive_delta (a:=29823221760) (b:=29830471680) (c:=29837475840) (u:=299927) (v:=290501) (w:=590428) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 29837475840+576176 ≤ Nat.count Nat.Prime 29851361280 :=
  join_positive_delta (a:=29837475840) (b:=29844357120) (c:=29851361280) (u:=285879) (v:=290297) (w:=576176) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 29823221760+1166604 ≤ Nat.count Nat.Prime 29851361280 :=
  join_positive_delta (a:=29823221760) (b:=29837475840) (c:=29851361280) (u:=590428) (v:=576176) (w:=1166604) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 29787586560+2644800 ≤ Nat.count Nat.Prime 29851361280 :=
  join_positive_delta (a:=29787586560) (b:=29823221760) (c:=29851361280) (u:=1478196) (v:=1166604) (w:=2644800) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 29723320320+5310745 ≤ Nat.count Nat.Prime 29851361280 :=
  join_positive_delta (a:=29723320320) (b:=29787586560) (c:=29851361280) (u:=2665945) (v:=2644800) (w:=5310745) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 29851361280+590662 ≤ Nat.count Nat.Prime 29865615360 :=
  join_positive_delta (a:=29851361280) (b:=29858488320) (c:=29865615360) (u:=295329) (v:=295333) (w:=590662) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 29851361280+886605 ≤ Nat.count Nat.Prime 29872742400 :=
  join_positive_delta (a:=29851361280) (b:=29865615360) (c:=29872742400) (u:=590662) (v:=295943) (w:=886605) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 29872742400+575369 ≤ Nat.count Nat.Prime 29886627840 :=
  join_positive_delta (a:=29872742400) (b:=29879623680) (c:=29886627840) (u:=285089) (v:=290280) (w:=575369) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 29851361280+1461974 ≤ Nat.count Nat.Prime 29886627840 :=
  join_positive_delta (a:=29851361280) (b:=29872742400) (c:=29886627840) (u:=886605) (v:=575369) (w:=1461974) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 29886627840+600960 ≤ Nat.count Nat.Prime 29901127680 :=
  join_positive_delta (a:=29886627840) (b:=29894000640) (c:=29901127680) (u:=305668) (v:=295292) (w:=600960) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 29901127680+575977 ≤ Nat.count Nat.Prime 29915013120 :=
  join_positive_delta (a:=29901127680) (b:=29907886080) (c:=29915013120) (u:=280192) (v:=295785) (w:=575977) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 29886627840+1176937 ≤ Nat.count Nat.Prime 29915013120 :=
  join_positive_delta (a:=29886627840) (b:=29901127680) (c:=29915013120) (u:=600960) (v:=575977) (w:=1176937) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 29851361280+2638911 ≤ Nat.count Nat.Prime 29915013120 :=
  join_positive_delta (a:=29851361280) (b:=29886627840) (c:=29915013120) (u:=1461974) (v:=1176937) (w:=2638911) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 29915013120+595787 ≤ Nat.count Nat.Prime 29929390080 :=
  join_positive_delta (a:=29915013120) (b:=29922385920) (c:=29929390080) (u:=305647) (v:=290140) (w:=595787) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 29915013120+890709 ≤ Nat.count Nat.Prime 29936517120 :=
  join_positive_delta (a:=29915013120) (b:=29929390080) (c:=29936517120) (u:=595787) (v:=294922) (w:=890709) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 29936517120+601290 ≤ Nat.count Nat.Prime 29951016960 :=
  join_positive_delta (a:=29936517120) (b:=29943767040) (c:=29951016960) (u:=300811) (v:=300479) (w:=601290) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 29915013120+1491999 ≤ Nat.count Nat.Prime 29951016960 :=
  join_positive_delta (a:=29915013120) (b:=29936517120) (c:=29951016960) (u:=890709) (v:=601290) (w:=1491999) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 29951016960+590734 ≤ Nat.count Nat.Prime 29965271040 :=
  join_positive_delta (a:=29951016960) (b:=29958389760) (c:=29965271040) (u:=305556) (v:=285178) (w:=590734) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 29965271040+585341 ≤ Nat.count Nat.Prime 29979402240 :=
  join_positive_delta (a:=29965271040) (b:=29972152320) (c:=29979402240) (u:=285358) (v:=299983) (w:=585341) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 29951016960+1176075 ≤ Nat.count Nat.Prime 29979402240 :=
  join_positive_delta (a:=29951016960) (b:=29965271040) (c:=29979402240) (u:=590734) (v:=585341) (w:=1176075) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 29915013120+2668074 ≤ Nat.count Nat.Prime 29979402240 :=
  join_positive_delta (a:=29915013120) (b:=29951016960) (c:=29979402240) (u:=1491999) (v:=1176075) (w:=2668074) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 29851361280+5306985 ≤ Nat.count Nat.Prime 29979402240 :=
  join_positive_delta (a:=29851361280) (b:=29915013120) (c:=29979402240) (u:=2638911) (v:=2668074) (w:=5306985) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 29723320320+10617730 ≤ Nat.count Nat.Prime 29979402240 :=
  join_positive_delta (a:=29723320320) (b:=29851361280) (c:=29979402240) (u:=5310745) (v:=5306985) (w:=10617730) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 29979402240+575924 ≤ Nat.count Nat.Prime 29993287680 :=
  join_positive_delta (a:=29979402240) (b:=29986406400) (c:=29993287680) (u:=290536) (v:=285388) (w:=575924) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 29979402240+865489 ≤ Nat.count Nat.Prime 30000291840 :=
  join_positive_delta (a:=29979402240) (b:=29993287680) (c:=30000291840) (u:=575924) (v:=289565) (w:=865489) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 30000291840+592112 ≤ Nat.count Nat.Prime 30014545920 :=
  join_positive_delta (a:=30000291840) (b:=30007296000) (c:=30014545920) (u:=290709) (v:=301403) (w:=592112) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 29979402240+1457601 ≤ Nat.count Nat.Prime 30014545920 :=
  join_positive_delta (a:=29979402240) (b:=30000291840) (c:=30014545920) (u:=865489) (v:=592112) (w:=1457601) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 30014545920+580177 ≤ Nat.count Nat.Prime 30028554240 :=
  join_positive_delta (a:=30014545920) (b:=30021550080) (c:=30028554240) (u:=289972) (v:=290205) (w:=580177) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 30028554240+595821 ≤ Nat.count Nat.Prime 30042931200 :=
  join_positive_delta (a:=30028554240) (b:=30035804160) (c:=30042931200) (u:=300225) (v:=295596) (w:=595821) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 30014545920+1175998 ≤ Nat.count Nat.Prime 30042931200 :=
  join_positive_delta (a:=30014545920) (b:=30028554240) (c:=30042931200) (u:=580177) (v:=595821) (w:=1175998) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 29979402240+2633599 ≤ Nat.count Nat.Prime 30042931200 :=
  join_positive_delta (a:=29979402240) (b:=30014545920) (c:=30042931200) (u:=1457601) (v:=1175998) (w:=2633599) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 30042931200+595453 ≤ Nat.count Nat.Prime 30057308160 :=
  join_positive_delta (a:=30042931200) (b:=30050181120) (c:=30057308160) (u:=300266) (v:=295187) (w:=595453) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 30042931200+900985 ≤ Nat.count Nat.Prime 30064680960 :=
  join_positive_delta (a:=30042931200) (b:=30057308160) (c:=30064680960) (u:=595453) (v:=305532) (w:=900985) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 30064680960+585866 ≤ Nat.count Nat.Prime 30078812160 :=
  join_positive_delta (a:=30064680960) (b:=30071930880) (c:=30078812160) (u:=300621) (v:=285245) (w:=585866) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 30042931200+1486851 ≤ Nat.count Nat.Prime 30078812160 :=
  join_positive_delta (a:=30042931200) (b:=30064680960) (c:=30078812160) (u:=900985) (v:=585866) (w:=1486851) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 30078812160+605610 ≤ Nat.count Nat.Prime 30093434880 :=
  join_positive_delta (a:=30078812160) (b:=30085939200) (c:=30093434880) (u:=295204) (v:=310406) (w:=605610) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 30093434880+575357 ≤ Nat.count Nat.Prime 30107320320 :=
  join_positive_delta (a:=30093434880) (b:=30100626395) (c:=30107320320) (u:=298029) (v:=277328) (w:=575357) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 30078812160+1180967 ≤ Nat.count Nat.Prime 30107320320 :=
  join_positive_delta (a:=30078812160) (b:=30093434880) (c:=30107320320) (u:=605610) (v:=575357) (w:=1180967) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 30042931200+2667818 ≤ Nat.count Nat.Prime 30107320320 :=
  join_positive_delta (a:=30042931200) (b:=30078812160) (c:=30107320320) (u:=1486851) (v:=1180967) (w:=2667818) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 29979402240+5301417 ≤ Nat.count Nat.Prime 30107320320 :=
  join_positive_delta (a:=29979402240) (b:=30042931200) (c:=30107320320) (u:=2633599) (v:=2667818) (w:=5301417) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 30107320320+596420 ≤ Nat.count Nat.Prime 30121697280 :=
  join_positive_delta (a:=30107320320) (b:=30114570240) (c:=30121697280) (u:=300862) (v:=295558) (w:=596420) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 30107320320+888332 ≤ Nat.count Nat.Prime 30128740107 :=
  join_positive_delta (a:=30107320320) (b:=30121697280) (c:=30128740107) (u:=596420) (v:=291912) (w:=888332) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 30128740107+586893 ≤ Nat.count Nat.Prime 30142907525 :=
  join_positive_delta (a:=30128740107) (b:=30135705600) (c:=30142907525) (u:=288631) (v:=298262) (w:=586893) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 30107320320+1475225 ≤ Nat.count Nat.Prime 30142907525 :=
  join_positive_delta (a:=30107320320) (b:=30128740107) (c:=30142907525) (u:=888332) (v:=586893) (w:=1475225) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 30142907525+597724 ≤ Nat.count Nat.Prime 30157332480 :=
  join_positive_delta (a:=30142907525) (b:=30150082560) (c:=30157332480) (u:=297805) (v:=299919) (w:=597724) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 30157332480+575971 ≤ Nat.count Nat.Prime 30171217920 :=
  join_positive_delta (a:=30157332480) (b:=30164090880) (c:=30171217920) (u:=280378) (v:=295593) (w:=575971) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 30142907525+1173695 ≤ Nat.count Nat.Prime 30171217920 :=
  join_positive_delta (a:=30142907525) (b:=30157332480) (c:=30171217920) (u:=597724) (v:=575971) (w:=1173695) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 30107320320+2648920 ≤ Nat.count Nat.Prime 30171217920 :=
  join_positive_delta (a:=30107320320) (b:=30142907525) (c:=30171217920) (u:=1475225) (v:=1173695) (w:=2648920) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 30171217920+591352 ≤ Nat.count Nat.Prime 30185472000 :=
  join_positive_delta (a:=30171217920) (b:=30178467840) (c:=30185472000) (u:=300907) (v:=290445) (w:=591352) b4032_4096 b4096_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 30185472000+576001 ≤ Nat.count Nat.Prime 30199357440 :=
  join_positive_delta (a:=30185472000) (b:=30192353280) (c:=30199357440) (u:=284936) (v:=291065) (w:=576001) b4160_4224 b4224_4288 (by decide)
theorem b4032_4288 : Nat.count Nat.Prime 30171217920+1167353 ≤ Nat.count Nat.Prime 30199357440 :=
  join_positive_delta (a:=30171217920) (b:=30185472000) (c:=30199357440) (u:=591352) (v:=576001) (w:=1167353) b4032_4160 b4160_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 30199357440+601083 ≤ Nat.count Nat.Prime 30213857280 :=
  join_positive_delta (a:=30199357440) (b:=30206730240) (c:=30213857280) (u:=305850) (v:=295233) (w:=601083) b4288_4352 b4352_4416 (by decide)
theorem b4416_4530 : Nat.count Nat.Prime 30213857280+529182 ≤ Nat.count Nat.Prime 30226636800 :=
  join_positive_delta (a:=30213857280) (b:=30221230080) (c:=30226636800) (u:=305045) (v:=224137) (w:=529182) b4416_4480 b4480_4530 (by decide)
theorem b4288_4530 : Nat.count Nat.Prime 30199357440+1130265 ≤ Nat.count Nat.Prime 30226636800 :=
  join_positive_delta (a:=30199357440) (b:=30213857280) (c:=30226636800) (u:=601083) (v:=529182) (w:=1130265) b4288_4416 b4416_4530 (by decide)
theorem b4032_4530 : Nat.count Nat.Prime 30171217920+2297618 ≤ Nat.count Nat.Prime 30226636800 :=
  join_positive_delta (a:=30171217920) (b:=30199357440) (c:=30226636800) (u:=1167353) (v:=1130265) (w:=2297618) b4032_4288 b4288_4530 (by decide)
theorem b3456_4530 : Nat.count Nat.Prime 30107320320+4946538 ≤ Nat.count Nat.Prime 30226636800 :=
  join_positive_delta (a:=30107320320) (b:=30171217920) (c:=30226636800) (u:=2648920) (v:=2297618) (w:=4946538) b3456_4032 b4032_4530 (by decide)
theorem b2304_4530 : Nat.count Nat.Prime 29979402240+10247955 ≤ Nat.count Nat.Prime 30226636800 :=
  join_positive_delta (a:=29979402240) (b:=30107320320) (c:=30226636800) (u:=5301417) (v:=4946538) (w:=10247955) b2304_3456 b3456_4530 (by decide)
theorem b0_4530 : Nat.count Nat.Prime 29723320320+20865685 ≤ Nat.count Nat.Prime 30226636800 :=
  join_positive_delta (a:=29723320320) (b:=29979402240) (c:=30226636800) (u:=10617730) (v:=10247955) (w:=20865685) b0_2304 b2304_4530 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29723320320=1288534671 := h0
theorem c4530 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30226636800=1309400356 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29979402240=1299152401 :=
  positive_midpoint (a:=29723320320) (b:=29979402240) (c:=30226636800) (lo:=1288534671) (mid:=1299152401) (hi:=1309400356) (u:=10617730) (v:=10247955) b0_2304 b2304_4530 (c0 h0 h1) (c4530 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29851361280=1293845416 :=
  positive_midpoint (a:=29723320320) (b:=29851361280) (c:=29979402240) (lo:=1288534671) (mid:=1293845416) (hi:=1299152401) (u:=5310745) (v:=5306985) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29787586560=1291200616 :=
  positive_midpoint (a:=29723320320) (b:=29787586560) (c:=29851361280) (lo:=1288534671) (mid:=1291200616) (hi:=1293845416) (u:=2665945) (v:=2644800) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29758832640=1290008072 :=
  positive_midpoint (a:=29723320320) (b:=29758832640) (c:=29787586560) (lo:=1288534671) (mid:=1290008072) (hi:=1291200616) (u:=1473401) (v:=1192544) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29744701440=1289422047 :=
  positive_midpoint (a:=29723320320) (b:=29744701440) (c:=29758832640) (lo:=1288534671) (mid:=1289422047) (hi:=1290008072) (u:=887376) (v:=586025) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29738065920=1289146566 :=
  positive_midpoint (a:=29723320320) (b:=29738065920) (c:=29744701440) (lo:=1288534671) (mid:=1289146566) (hi:=1289422047) (u:=611895) (v:=275481) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29730570240=1288835648 :=
  positive_midpoint (a:=29723320320) (b:=29730570240) (c:=29738065920) (lo:=1288534671) (mid:=1288835648) (hi:=1289146566) (u:=300977) (v:=310918) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29751828480=1289718293 :=
  positive_midpoint (a:=29744701440) (b:=29751828480) (c:=29758832640) (lo:=1289422047) (mid:=1289718293) (hi:=1290008072) (u:=296246) (v:=289779) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29773332480=1290609442 :=
  positive_midpoint (a:=29758832640) (b:=29773332480) (c:=29787586560) (lo:=1290008072) (mid:=1290609442) (hi:=1291200616) (u:=601370) (v:=591174) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29766082560=1290308973 :=
  positive_midpoint (a:=29758832640) (b:=29766082560) (c:=29773332480) (lo:=1290008072) (mid:=1290308973) (hi:=1290609442) (u:=300901) (v:=300469) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29780336640=1290899966 :=
  positive_midpoint (a:=29773332480) (b:=29780336640) (c:=29787586560) (lo:=1290609442) (mid:=1290899966) (hi:=1291200616) (u:=290524) (v:=300650) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29823221760=1292678812 :=
  positive_midpoint (a:=29787586560) (b:=29823221760) (c:=29851361280) (lo:=1291200616) (mid:=1292678812) (hi:=1293845416) (u:=1478196) (v:=1166604) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29808844800=1292082389 :=
  positive_midpoint (a:=29787586560) (b:=29808844800) (c:=29823221760) (lo:=1291200616) (mid:=1292082389) (hi:=1292678812) (u:=881773) (v:=596423) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29801717760=1291787163 :=
  positive_midpoint (a:=29787586560) (b:=29801717760) (c:=29808844800) (lo:=1291200616) (mid:=1291787163) (hi:=1292082389) (u:=586547) (v:=295226) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29794467840=1291485810 :=
  positive_midpoint (a:=29787586560) (b:=29794467840) (c:=29801717760) (lo:=1291200616) (mid:=1291485810) (hi:=1291787163) (u:=285194) (v:=301353) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29815971840=1292378094 :=
  positive_midpoint (a:=29808844800) (b:=29815971840) (c:=29823221760) (lo:=1292082389) (mid:=1292378094) (hi:=1292678812) (u:=295705) (v:=300718) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29837475840=1293269240 :=
  positive_midpoint (a:=29823221760) (b:=29837475840) (c:=29851361280) (lo:=1292678812) (mid:=1293269240) (hi:=1293845416) (u:=590428) (v:=576176) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29830471680=1292978739 :=
  positive_midpoint (a:=29823221760) (b:=29830471680) (c:=29837475840) (lo:=1292678812) (mid:=1292978739) (hi:=1293269240) (u:=299927) (v:=290501) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29844357120=1293555119 :=
  positive_midpoint (a:=29837475840) (b:=29844357120) (c:=29851361280) (lo:=1293269240) (mid:=1293555119) (hi:=1293845416) (u:=285879) (v:=290297) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29915013120=1296484327 :=
  positive_midpoint (a:=29851361280) (b:=29915013120) (c:=29979402240) (lo:=1293845416) (mid:=1296484327) (hi:=1299152401) (u:=2638911) (v:=2668074) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29886627840=1295307390 :=
  positive_midpoint (a:=29851361280) (b:=29886627840) (c:=29915013120) (lo:=1293845416) (mid:=1295307390) (hi:=1296484327) (u:=1461974) (v:=1176937) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29872742400=1294732021 :=
  positive_midpoint (a:=29851361280) (b:=29872742400) (c:=29886627840) (lo:=1293845416) (mid:=1294732021) (hi:=1295307390) (u:=886605) (v:=575369) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29865615360=1294436078 :=
  positive_midpoint (a:=29851361280) (b:=29865615360) (c:=29872742400) (lo:=1293845416) (mid:=1294436078) (hi:=1294732021) (u:=590662) (v:=295943) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29858488320=1294140745 :=
  positive_midpoint (a:=29851361280) (b:=29858488320) (c:=29865615360) (lo:=1293845416) (mid:=1294140745) (hi:=1294436078) (u:=295329) (v:=295333) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29879623680=1295017110 :=
  positive_midpoint (a:=29872742400) (b:=29879623680) (c:=29886627840) (lo:=1294732021) (mid:=1295017110) (hi:=1295307390) (u:=285089) (v:=290280) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29901127680=1295908350 :=
  positive_midpoint (a:=29886627840) (b:=29901127680) (c:=29915013120) (lo:=1295307390) (mid:=1295908350) (hi:=1296484327) (u:=600960) (v:=575977) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29894000640=1295613058 :=
  positive_midpoint (a:=29886627840) (b:=29894000640) (c:=29901127680) (lo:=1295307390) (mid:=1295613058) (hi:=1295908350) (u:=305668) (v:=295292) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29907886080=1296188542 :=
  positive_midpoint (a:=29901127680) (b:=29907886080) (c:=29915013120) (lo:=1295908350) (mid:=1296188542) (hi:=1296484327) (u:=280192) (v:=295785) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29951016960=1297976326 :=
  positive_midpoint (a:=29915013120) (b:=29951016960) (c:=29979402240) (lo:=1296484327) (mid:=1297976326) (hi:=1299152401) (u:=1491999) (v:=1176075) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29936517120=1297375036 :=
  positive_midpoint (a:=29915013120) (b:=29936517120) (c:=29951016960) (lo:=1296484327) (mid:=1297375036) (hi:=1297976326) (u:=890709) (v:=601290) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29929390080=1297080114 :=
  positive_midpoint (a:=29915013120) (b:=29929390080) (c:=29936517120) (lo:=1296484327) (mid:=1297080114) (hi:=1297375036) (u:=595787) (v:=294922) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29922385920=1296789974 :=
  positive_midpoint (a:=29915013120) (b:=29922385920) (c:=29929390080) (lo:=1296484327) (mid:=1296789974) (hi:=1297080114) (u:=305647) (v:=290140) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29943767040=1297675847 :=
  positive_midpoint (a:=29936517120) (b:=29943767040) (c:=29951016960) (lo:=1297375036) (mid:=1297675847) (hi:=1297976326) (u:=300811) (v:=300479) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29965271040=1298567060 :=
  positive_midpoint (a:=29951016960) (b:=29965271040) (c:=29979402240) (lo:=1297976326) (mid:=1298567060) (hi:=1299152401) (u:=590734) (v:=585341) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29958389760=1298281882 :=
  positive_midpoint (a:=29951016960) (b:=29958389760) (c:=29965271040) (lo:=1297976326) (mid:=1298281882) (hi:=1298567060) (u:=305556) (v:=285178) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29972152320=1298852418 :=
  positive_midpoint (a:=29965271040) (b:=29972152320) (c:=29979402240) (lo:=1298567060) (mid:=1298852418) (hi:=1299152401) (u:=285358) (v:=299983) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30107320320=1304453818 :=
  positive_midpoint (a:=29979402240) (b:=30107320320) (c:=30226636800) (lo:=1299152401) (mid:=1304453818) (hi:=1309400356) (u:=5301417) (v:=4946538) b2304_3456 b3456_4530 (c2304 h0 h1) (c4530 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30042931200=1301786000 :=
  positive_midpoint (a:=29979402240) (b:=30042931200) (c:=30107320320) (lo:=1299152401) (mid:=1301786000) (hi:=1304453818) (u:=2633599) (v:=2667818) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30014545920=1300610002 :=
  positive_midpoint (a:=29979402240) (b:=30014545920) (c:=30042931200) (lo:=1299152401) (mid:=1300610002) (hi:=1301786000) (u:=1457601) (v:=1175998) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30000291840=1300017890 :=
  positive_midpoint (a:=29979402240) (b:=30000291840) (c:=30014545920) (lo:=1299152401) (mid:=1300017890) (hi:=1300610002) (u:=865489) (v:=592112) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29993287680=1299728325 :=
  positive_midpoint (a:=29979402240) (b:=29993287680) (c:=30000291840) (lo:=1299152401) (mid:=1299728325) (hi:=1300017890) (u:=575924) (v:=289565) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 29986406400=1299442937 :=
  positive_midpoint (a:=29979402240) (b:=29986406400) (c:=29993287680) (lo:=1299152401) (mid:=1299442937) (hi:=1299728325) (u:=290536) (v:=285388) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30007296000=1300308599 :=
  positive_midpoint (a:=30000291840) (b:=30007296000) (c:=30014545920) (lo:=1300017890) (mid:=1300308599) (hi:=1300610002) (u:=290709) (v:=301403) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30028554240=1301190179 :=
  positive_midpoint (a:=30014545920) (b:=30028554240) (c:=30042931200) (lo:=1300610002) (mid:=1301190179) (hi:=1301786000) (u:=580177) (v:=595821) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30021550080=1300899974 :=
  positive_midpoint (a:=30014545920) (b:=30021550080) (c:=30028554240) (lo:=1300610002) (mid:=1300899974) (hi:=1301190179) (u:=289972) (v:=290205) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30035804160=1301490404 :=
  positive_midpoint (a:=30028554240) (b:=30035804160) (c:=30042931200) (lo:=1301190179) (mid:=1301490404) (hi:=1301786000) (u:=300225) (v:=295596) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30078812160=1303272851 :=
  positive_midpoint (a:=30042931200) (b:=30078812160) (c:=30107320320) (lo:=1301786000) (mid:=1303272851) (hi:=1304453818) (u:=1486851) (v:=1180967) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30064680960=1302686985 :=
  positive_midpoint (a:=30042931200) (b:=30064680960) (c:=30078812160) (lo:=1301786000) (mid:=1302686985) (hi:=1303272851) (u:=900985) (v:=585866) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30057308160=1302381453 :=
  positive_midpoint (a:=30042931200) (b:=30057308160) (c:=30064680960) (lo:=1301786000) (mid:=1302381453) (hi:=1302686985) (u:=595453) (v:=305532) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30050181120=1302086266 :=
  positive_midpoint (a:=30042931200) (b:=30050181120) (c:=30057308160) (lo:=1301786000) (mid:=1302086266) (hi:=1302381453) (u:=300266) (v:=295187) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30071930880=1302987606 :=
  positive_midpoint (a:=30064680960) (b:=30071930880) (c:=30078812160) (lo:=1302686985) (mid:=1302987606) (hi:=1303272851) (u:=300621) (v:=285245) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30093434880=1303878461 :=
  positive_midpoint (a:=30078812160) (b:=30093434880) (c:=30107320320) (lo:=1303272851) (mid:=1303878461) (hi:=1304453818) (u:=605610) (v:=575357) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30085939200=1303568055 :=
  positive_midpoint (a:=30078812160) (b:=30085939200) (c:=30093434880) (lo:=1303272851) (mid:=1303568055) (hi:=1303878461) (u:=295204) (v:=310406) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30100626395=1304176490 :=
  positive_midpoint (a:=30093434880) (b:=30100626395) (c:=30107320320) (lo:=1303878461) (mid:=1304176490) (hi:=1304453818) (u:=298029) (v:=277328) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30171217920=1307102738 :=
  positive_midpoint (a:=30107320320) (b:=30171217920) (c:=30226636800) (lo:=1304453818) (mid:=1307102738) (hi:=1309400356) (u:=2648920) (v:=2297618) b3456_4032 b4032_4530 (c3456 h0 h1) (c4530 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30142907525=1305929043 :=
  positive_midpoint (a:=30107320320) (b:=30142907525) (c:=30171217920) (lo:=1304453818) (mid:=1305929043) (hi:=1307102738) (u:=1475225) (v:=1173695) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30128740107=1305342150 :=
  positive_midpoint (a:=30107320320) (b:=30128740107) (c:=30142907525) (lo:=1304453818) (mid:=1305342150) (hi:=1305929043) (u:=888332) (v:=586893) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30121697280=1305050238 :=
  positive_midpoint (a:=30107320320) (b:=30121697280) (c:=30128740107) (lo:=1304453818) (mid:=1305050238) (hi:=1305342150) (u:=596420) (v:=291912) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30114570240=1304754680 :=
  positive_midpoint (a:=30107320320) (b:=30114570240) (c:=30121697280) (lo:=1304453818) (mid:=1304754680) (hi:=1305050238) (u:=300862) (v:=295558) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30135705600=1305630781 :=
  positive_midpoint (a:=30128740107) (b:=30135705600) (c:=30142907525) (lo:=1305342150) (mid:=1305630781) (hi:=1305929043) (u:=288631) (v:=298262) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30157332480=1306526767 :=
  positive_midpoint (a:=30142907525) (b:=30157332480) (c:=30171217920) (lo:=1305929043) (mid:=1306526767) (hi:=1307102738) (u:=597724) (v:=575971) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30150082560=1306226848 :=
  positive_midpoint (a:=30142907525) (b:=30150082560) (c:=30157332480) (lo:=1305929043) (mid:=1306226848) (hi:=1306526767) (u:=297805) (v:=299919) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30164090880=1306807145 :=
  positive_midpoint (a:=30157332480) (b:=30164090880) (c:=30171217920) (lo:=1306526767) (mid:=1306807145) (hi:=1307102738) (u:=280378) (v:=295593) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30199357440=1308270091 :=
  positive_midpoint (a:=30171217920) (b:=30199357440) (c:=30226636800) (lo:=1307102738) (mid:=1308270091) (hi:=1309400356) (u:=1167353) (v:=1130265) b4032_4288 b4288_4530 (c4032 h0 h1) (c4530 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30185472000=1307694090 :=
  positive_midpoint (a:=30171217920) (b:=30185472000) (c:=30199357440) (lo:=1307102738) (mid:=1307694090) (hi:=1308270091) (u:=591352) (v:=576001) b4032_4160 b4160_4288 (c4032 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30178467840=1307403645 :=
  positive_midpoint (a:=30171217920) (b:=30178467840) (c:=30185472000) (lo:=1307102738) (mid:=1307403645) (hi:=1307694090) (u:=300907) (v:=290445) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30192353280=1307979026 :=
  positive_midpoint (a:=30185472000) (b:=30192353280) (c:=30199357440) (lo:=1307694090) (mid:=1307979026) (hi:=1308270091) (u:=284936) (v:=291065) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30213857280=1308871174 :=
  positive_midpoint (a:=30199357440) (b:=30213857280) (c:=30226636800) (lo:=1308270091) (mid:=1308871174) (hi:=1309400356) (u:=601083) (v:=529182) b4288_4416 b4416_4530 (c4288 h0 h1) (c4530 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30206730240=1308575941 :=
  positive_midpoint (a:=30199357440) (b:=30206730240) (c:=30213857280) (lo:=1308270091) (mid:=1308575941) (hi:=1308871174) (u:=305850) (v:=295233) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 29723320320=1288534671) (h1 : Nat.count Nat.Prime 30226636800=1309400356) : Nat.count Nat.Prime 30221230080=1309176219 :=
  positive_midpoint (a:=30213857280) (b:=30221230080) (c:=30226636800) (lo:=1308871174) (mid:=1309176219) (hi:=1309400356) (u:=305045) (v:=224137) b4416_4480 b4480_4530 (c4416 h0 h1) (c4530 h0 h1) (by decide) (by decide)
end ConfirmedCensus29723320320To30226636800
