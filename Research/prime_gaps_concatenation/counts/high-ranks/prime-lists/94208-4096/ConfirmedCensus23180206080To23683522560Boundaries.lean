module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Bounds0
import ConfirmedCensus23180206080To23683522560Bounds1
import ConfirmedCensus23180206080To23683522560Bounds10
import ConfirmedCensus23180206080To23683522560Bounds11
import ConfirmedCensus23180206080To23683522560Bounds12
import ConfirmedCensus23180206080To23683522560Bounds13
import ConfirmedCensus23180206080To23683522560Bounds14
import ConfirmedCensus23180206080To23683522560Bounds15
import ConfirmedCensus23180206080To23683522560Bounds16
import ConfirmedCensus23180206080To23683522560Bounds17
import ConfirmedCensus23180206080To23683522560Bounds18
import ConfirmedCensus23180206080To23683522560Bounds19
import ConfirmedCensus23180206080To23683522560Bounds2
import ConfirmedCensus23180206080To23683522560Bounds20
import ConfirmedCensus23180206080To23683522560Bounds21
import ConfirmedCensus23180206080To23683522560Bounds22
import ConfirmedCensus23180206080To23683522560Bounds23
import ConfirmedCensus23180206080To23683522560Bounds24
import ConfirmedCensus23180206080To23683522560Bounds25
import ConfirmedCensus23180206080To23683522560Bounds26
import ConfirmedCensus23180206080To23683522560Bounds27
import ConfirmedCensus23180206080To23683522560Bounds28
import ConfirmedCensus23180206080To23683522560Bounds29
import ConfirmedCensus23180206080To23683522560Bounds3
import ConfirmedCensus23180206080To23683522560Bounds30
import ConfirmedCensus23180206080To23683522560Bounds31
import ConfirmedCensus23180206080To23683522560Bounds32
import ConfirmedCensus23180206080To23683522560Bounds33
import ConfirmedCensus23180206080To23683522560Bounds34
import ConfirmedCensus23180206080To23683522560Bounds35
import ConfirmedCensus23180206080To23683522560Bounds36
import ConfirmedCensus23180206080To23683522560Bounds37
import ConfirmedCensus23180206080To23683522560Bounds38
import ConfirmedCensus23180206080To23683522560Bounds39
import ConfirmedCensus23180206080To23683522560Bounds4
import ConfirmedCensus23180206080To23683522560Bounds40
import ConfirmedCensus23180206080To23683522560Bounds41
import ConfirmedCensus23180206080To23683522560Bounds42
import ConfirmedCensus23180206080To23683522560Bounds43
import ConfirmedCensus23180206080To23683522560Bounds44
import ConfirmedCensus23180206080To23683522560Bounds45
import ConfirmedCensus23180206080To23683522560Bounds46
import ConfirmedCensus23180206080To23683522560Bounds47
import ConfirmedCensus23180206080To23683522560Bounds48
import ConfirmedCensus23180206080To23683522560Bounds49
import ConfirmedCensus23180206080To23683522560Bounds5
import ConfirmedCensus23180206080To23683522560Bounds50
import ConfirmedCensus23180206080To23683522560Bounds51
import ConfirmedCensus23180206080To23683522560Bounds52
import ConfirmedCensus23180206080To23683522560Bounds53
import ConfirmedCensus23180206080To23683522560Bounds54
import ConfirmedCensus23180206080To23683522560Bounds55
import ConfirmedCensus23180206080To23683522560Bounds56
import ConfirmedCensus23180206080To23683522560Bounds57
import ConfirmedCensus23180206080To23683522560Bounds58
import ConfirmedCensus23180206080To23683522560Bounds59
import ConfirmedCensus23180206080To23683522560Bounds6
import ConfirmedCensus23180206080To23683522560Bounds60
import ConfirmedCensus23180206080To23683522560Bounds61
import ConfirmedCensus23180206080To23683522560Bounds62
import ConfirmedCensus23180206080To23683522560Bounds63
import ConfirmedCensus23180206080To23683522560Bounds64
import ConfirmedCensus23180206080To23683522560Bounds65
import ConfirmedCensus23180206080To23683522560Bounds66
import ConfirmedCensus23180206080To23683522560Bounds67
import ConfirmedCensus23180206080To23683522560Bounds68
import ConfirmedCensus23180206080To23683522560Bounds69
import ConfirmedCensus23180206080To23683522560Bounds7
import ConfirmedCensus23180206080To23683522560Bounds70
import ConfirmedCensus23180206080To23683522560Bounds71
import ConfirmedCensus23180206080To23683522560Bounds72
import ConfirmedCensus23180206080To23683522560Bounds73
import ConfirmedCensus23180206080To23683522560Bounds74
import ConfirmedCensus23180206080To23683522560Bounds75
import ConfirmedCensus23180206080To23683522560Bounds8
import ConfirmedCensus23180206080To23683522560Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem b0_128 : Nat.count Nat.Prime 23180206080+557024 ≤ Nat.count Nat.Prime 23193477120 :=
  join_positive_delta (a:=23180206080) (b:=23186841600) (c:=23193477120) (u:=278512) (v:=278512) (w:=557024) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 23180206080+835412 ≤ Nat.count Nat.Prime 23200112640 :=
  join_positive_delta (a:=23180206080) (b:=23193477120) (c:=23200112640) (u:=557024) (v:=278388) (w:=835412) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 23200112640+534118 ≤ Nat.count Nat.Prime 23212892160 :=
  join_positive_delta (a:=23200112640) (b:=23206748160) (c:=23212892160) (u:=277515) (v:=256603) (w:=534118) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 23180206080+1369530 ≤ Nat.count Nat.Prime 23212892160 :=
  join_positive_delta (a:=23180206080) (b:=23200112640) (c:=23212892160) (u:=835412) (v:=534118) (w:=1369530) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 23212892160+550801 ≤ Nat.count Nat.Prime 23226040320 :=
  join_positive_delta (a:=23212892160) (b:=23219159040) (c:=23226040320) (u:=262723) (v:=288078) (w:=550801) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 23212892160+834075 ≤ Nat.count Nat.Prime 23232798720 :=
  join_positive_delta (a:=23212892160) (b:=23226040320) (c:=23232798720) (u:=550801) (v:=283274) (w:=834075) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 23232798720+592201 ≤ Nat.count Nat.Prime 23246929920 :=
  join_positive_delta (a:=23232798720) (b:=23239802880) (c:=23246929920) (u:=293649) (v:=298552) (w:=592201) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 23212892160+1426276 ≤ Nat.count Nat.Prime 23246929920 :=
  join_positive_delta (a:=23212892160) (b:=23232798720) (c:=23246929920) (u:=834075) (v:=592201) (w:=1426276) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 23180206080+2795806 ≤ Nat.count Nat.Prime 23246929920 :=
  join_positive_delta (a:=23180206080) (b:=23212892160) (c:=23246929920) (u:=1369530) (v:=1426276) (w:=2795806) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 23246929920+555860 ≤ Nat.count Nat.Prime 23260200960 :=
  join_positive_delta (a:=23246929920) (b:=23253811200) (c:=23260200960) (u:=288141) (v:=267719) (w:=555860) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 23246929920+817996 ≤ Nat.count Nat.Prime 23266467840 :=
  join_positive_delta (a:=23246929920) (b:=23260200960) (c:=23266467840) (u:=555860) (v:=262136) (w:=817996) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 23266467840+551277 ≤ Nat.count Nat.Prime 23279616000 :=
  join_positive_delta (a:=23266467840) (b:=23273187659) (c:=23279616000) (u:=281912) (v:=269365) (w:=551277) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 23246929920+1369273 ≤ Nat.count Nat.Prime 23279616000 :=
  join_positive_delta (a:=23246929920) (b:=23266467840) (c:=23279616000) (u:=817996) (v:=551277) (w:=1369273) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 23279616000+535242 ≤ Nat.count Nat.Prime 23292395520 :=
  join_positive_delta (a:=23279616000) (b:=23285882880) (c:=23292395520) (u:=262443) (v:=272799) (w:=535242) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 23292395520+556162 ≤ Nat.count Nat.Prime 23305666560 :=
  join_positive_delta (a:=23292395520) (b:=23299031040) (c:=23305666560) (u:=277933) (v:=278229) (w:=556162) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 23279616000+1091404 ≤ Nat.count Nat.Prime 23305666560 :=
  join_positive_delta (a:=23279616000) (b:=23292395520) (c:=23305666560) (u:=535242) (v:=556162) (w:=1091404) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 23246929920+2460677 ≤ Nat.count Nat.Prime 23305666560 :=
  join_positive_delta (a:=23246929920) (b:=23279616000) (c:=23305666560) (u:=1369273) (v:=1091404) (w:=2460677) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 23180206080+5256483 ≤ Nat.count Nat.Prime 23305666560 :=
  join_positive_delta (a:=23180206080) (b:=23246929920) (c:=23305666560) (u:=2795806) (v:=2460677) (w:=5256483) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 23305666560+596837 ≤ Nat.count Nat.Prime 23319920640 :=
  join_positive_delta (a:=23305666560) (b:=23312793600) (c:=23319920640) (u:=298556) (v:=298281) (w:=596837) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 23305666560+881345 ≤ Nat.count Nat.Prime 23326716322 :=
  join_positive_delta (a:=23305666560) (b:=23319920640) (c:=23326716322) (u:=596837) (v:=284508) (w:=881345) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 23326716322+549070 ≤ Nat.count Nat.Prime 23339827200 :=
  join_positive_delta (a:=23326716322) (b:=23333437440) (c:=23339827200) (u:=281280) (v:=267790) (w:=549070) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 23305666560+1430415 ≤ Nat.count Nat.Prime 23339827200 :=
  join_positive_delta (a:=23305666560) (b:=23326716322) (c:=23339827200) (u:=881345) (v:=549070) (w:=1430415) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 23339827200+581630 ≤ Nat.count Nat.Prime 23353712640 :=
  join_positive_delta (a:=23339827200) (b:=23346954240) (c:=23353712640) (u:=298175) (v:=283455) (w:=581630) b1536_1600 b1600_1664 (by decide)
theorem b1536_1728 : Nat.count Nat.Prime 23339827200+859475 ≤ Nat.count Nat.Prime 23360348160 :=
  join_positive_delta (a:=23339827200) (b:=23353712640) (c:=23360348160) (u:=581630) (v:=277845) (w:=859475) b1536_1664 b1664_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 23360348160+540585 ≤ Nat.count Nat.Prime 23373250560 :=
  join_positive_delta (a:=23360348160) (b:=23366737920) (c:=23373250560) (u:=267596) (v:=272989) (w:=540585) b1728_1792 b1792_1856 (by decide)
theorem b1536_1856 : Nat.count Nat.Prime 23339827200+1400060 ≤ Nat.count Nat.Prime 23373250560 :=
  join_positive_delta (a:=23339827200) (b:=23360348160) (c:=23373250560) (u:=859475) (v:=540585) (w:=1400060) b1536_1728 b1728_1856 (by decide)
theorem b1216_1856 : Nat.count Nat.Prime 23305666560+2830475 ≤ Nat.count Nat.Prime 23373250560 :=
  join_positive_delta (a:=23305666560) (b:=23339827200) (c:=23373250560) (u:=1430415) (v:=1400060) (w:=2830475) b1216_1536 b1536_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 23373250560+581907 ≤ Nat.count Nat.Prime 23387136000 :=
  join_positive_delta (a:=23373250560) (b:=23380008960) (c:=23387136000) (u:=283473) (v:=298434) (w:=581907) b1856_1920 b1920_1984 (by decide)
theorem b1856_2048 : Nat.count Nat.Prime 23373250560+875011 ≤ Nat.count Nat.Prime 23394140160 :=
  join_positive_delta (a:=23373250560) (b:=23387136000) (c:=23394140160) (u:=581907) (v:=293104) (w:=875011) b1856_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 23394140160+529658 ≤ Nat.count Nat.Prime 23406796800 :=
  join_positive_delta (a:=23394140160) (b:=23400284160) (c:=23406796800) (u:=256848) (v:=272810) (w:=529658) b2048_2112 b2112_2176 (by decide)
theorem b1856_2176 : Nat.count Nat.Prime 23373250560+1404669 ≤ Nat.count Nat.Prime 23406796800 :=
  join_positive_delta (a:=23373250560) (b:=23394140160) (c:=23406796800) (u:=875011) (v:=529658) (w:=1404669) b1856_2048 b2048_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 23406796800+576565 ≤ Nat.count Nat.Prime 23420559360 :=
  join_positive_delta (a:=23406796800) (b:=23413923840) (c:=23420559360) (u:=298672) (v:=277893) (w:=576565) b2176_2240 b2240_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 23420559360+545871 ≤ Nat.count Nat.Prime 23433584640 :=
  join_positive_delta (a:=23420559360) (b:=23426949120) (c:=23433584640) (u:=267965) (v:=277906) (w:=545871) b2304_2368 b2368_2432 (by decide)
theorem b2176_2432 : Nat.count Nat.Prime 23406796800+1122436 ≤ Nat.count Nat.Prime 23433584640 :=
  join_positive_delta (a:=23406796800) (b:=23420559360) (c:=23433584640) (u:=576565) (v:=545871) (w:=1122436) b2176_2304 b2304_2432 (by decide)
theorem b1856_2432 : Nat.count Nat.Prime 23373250560+2527105 ≤ Nat.count Nat.Prime 23433584640 :=
  join_positive_delta (a:=23373250560) (b:=23406796800) (c:=23433584640) (u:=1404669) (v:=1122436) (w:=2527105) b1856_2176 b2176_2432 (by decide)
theorem b1216_2432 : Nat.count Nat.Prime 23305666560+5357580 ≤ Nat.count Nat.Prime 23433584640 :=
  join_positive_delta (a:=23305666560) (b:=23373250560) (c:=23433584640) (u:=2830475) (v:=2527105) (w:=5357580) b1216_1856 b1856_2432 (by decide)
theorem b0_2432 : Nat.count Nat.Prime 23180206080+10614063 ≤ Nat.count Nat.Prime 23433584640 :=
  join_positive_delta (a:=23180206080) (b:=23305666560) (c:=23433584640) (u:=5256483) (v:=5357580) (w:=10614063) b0_1216 b1216_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 23433584640+571401 ≤ Nat.count Nat.Prime 23447224320 :=
  join_positive_delta (a:=23433584640) (b:=23440220160) (c:=23447224320) (u:=277714) (v:=293687) (w:=571401) b2432_2496 b2496_2560 (by decide)
theorem b2432_2624 : Nat.count Nat.Prime 23433584640+859810 ≤ Nat.count Nat.Prime 23454105600 :=
  join_positive_delta (a:=23433584640) (b:=23447224320) (c:=23454105600) (u:=571401) (v:=288409) (w:=859810) b2432_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 23454105600+581425 ≤ Nat.count Nat.Prime 23467991040 :=
  join_positive_delta (a:=23454105600) (b:=23461109760) (c:=23467991040) (u:=293390) (v:=288035) (w:=581425) b2624_2688 b2688_2752 (by decide)
theorem b2432_2752 : Nat.count Nat.Prime 23433584640+1441235 ≤ Nat.count Nat.Prime 23467991040 :=
  join_positive_delta (a:=23433584640) (b:=23454105600) (c:=23467991040) (u:=859810) (v:=581425) (w:=1441235) b2432_2624 b2624_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 23467991040+566348 ≤ Nat.count Nat.Prime 23481507840 :=
  join_positive_delta (a:=23467991040) (b:=23474784561) (c:=23481507840) (u:=284778) (v:=281570) (w:=566348) b2752_2816 b2816_2880 (by decide)
theorem b2752_2944 : Nat.count Nat.Prime 23467991040+839151 ≤ Nat.count Nat.Prime 23488020480 :=
  join_positive_delta (a:=23467991040) (b:=23481507840) (c:=23488020480) (u:=566348) (v:=272803) (w:=839151) b2752_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 23488020480+586625 ≤ Nat.count Nat.Prime 23502028800 :=
  join_positive_delta (a:=23488020480) (b:=23495270400) (c:=23502028800) (u:=303948) (v:=282677) (w:=586625) b2944_3008 b3008_3072 (by decide)
theorem b2752_3072 : Nat.count Nat.Prime 23467991040+1425776 ≤ Nat.count Nat.Prime 23502028800 :=
  join_positive_delta (a:=23467991040) (b:=23488020480) (c:=23502028800) (u:=839151) (v:=586625) (w:=1425776) b2752_2944 b2944_3072 (by decide)
theorem b2432_3072 : Nat.count Nat.Prime 23433584640+2867011 ≤ Nat.count Nat.Prime 23502028800 :=
  join_positive_delta (a:=23433584640) (b:=23467991040) (c:=23502028800) (u:=1441235) (v:=1425776) (w:=2867011) b2432_2752 b2752_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 23502028800+550853 ≤ Nat.count Nat.Prime 23515176960 :=
  join_positive_delta (a:=23502028800) (b:=23508558291) (c:=23515176960) (u:=273198) (v:=277655) (w:=550853) b3072_3136 b3136_3200 (by decide)
theorem b3072_3264 : Nat.count Nat.Prime 23502028800+839715 ≤ Nat.count Nat.Prime 23522058240 :=
  join_positive_delta (a:=23502028800) (b:=23515176960) (c:=23522058240) (u:=550853) (v:=288862) (w:=839715) b3072_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 23522058240+564751 ≤ Nat.count Nat.Prime 23535558699 :=
  join_positive_delta (a:=23522058240) (b:=23528816640) (c:=23535558699) (u:=282415) (v:=282336) (w:=564751) b3264_3328 b3328_3392 (by decide)
theorem b3072_3392 : Nat.count Nat.Prime 23502028800+1404466 ≤ Nat.count Nat.Prime 23535558699 :=
  join_positive_delta (a:=23502028800) (b:=23522058240) (c:=23535558699) (u:=839715) (v:=564751) (w:=1404466) b3072_3264 b3264_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 23535558699+546393 ≤ Nat.count Nat.Prime 23548600320 :=
  join_positive_delta (a:=23535558699) (b:=23542087680) (c:=23548600320) (u:=273862) (v:=272531) (w:=546393) b3392_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 23548600320+571245 ≤ Nat.count Nat.Prime 23562240000 :=
  join_positive_delta (a:=23548600320) (b:=23555358720) (c:=23562240000) (u:=283160) (v:=288085) (w:=571245) b3520_3584 b3584_3648 (by decide)
theorem b3392_3648 : Nat.count Nat.Prime 23535558699+1117638 ≤ Nat.count Nat.Prime 23562240000 :=
  join_positive_delta (a:=23535558699) (b:=23548600320) (c:=23562240000) (u:=546393) (v:=571245) (w:=1117638) b3392_3520 b3520_3648 (by decide)
theorem b3072_3648 : Nat.count Nat.Prime 23502028800+2522104 ≤ Nat.count Nat.Prime 23562240000 :=
  join_positive_delta (a:=23502028800) (b:=23535558699) (c:=23562240000) (u:=1404466) (v:=1117638) (w:=2522104) b3072_3392 b3392_3648 (by decide)
theorem b2432_3648 : Nat.count Nat.Prime 23433584640+5389115 ≤ Nat.count Nat.Prime 23562240000 :=
  join_positive_delta (a:=23433584640) (b:=23502028800) (c:=23562240000) (u:=2867011) (v:=2522104) (w:=5389115) b2432_3072 b3072_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 23562240000+569325 ≤ Nat.count Nat.Prime 23575842306 :=
  join_positive_delta (a:=23562240000) (b:=23569367040) (c:=23575842306) (u:=298228) (v:=271097) (w:=569325) b3648_3712 b3712_3776 (by decide)
theorem b3648_3840 : Nat.count Nat.Prime 23562240000+843826 ≤ Nat.count Nat.Prime 23582392320 :=
  join_positive_delta (a:=23562240000) (b:=23575842306) (c:=23582392320) (u:=569325) (v:=274501) (w:=843826) b3648_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 23582392320+560692 ≤ Nat.count Nat.Prime 23595786240 :=
  join_positive_delta (a:=23582392320) (b:=23588782080) (c:=23595786240) (u:=267577) (v:=293115) (w:=560692) b3840_3904 b3904_3968 (by decide)
theorem b3648_3968 : Nat.count Nat.Prime 23562240000+1404518 ≤ Nat.count Nat.Prime 23595786240 :=
  join_positive_delta (a:=23562240000) (b:=23582392320) (c:=23595786240) (u:=843826) (v:=560692) (w:=1404518) b3648_3840 b3840_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 23595786240+566474 ≤ Nat.count Nat.Prime 23609303040 :=
  join_positive_delta (a:=23595786240) (b:=23602176000) (c:=23609303040) (u:=267809) (v:=298665) (w:=566474) b3968_4032 b4032_4096 (by decide)
theorem b3968_4160 : Nat.count Nat.Prime 23595786240+834124 ≤ Nat.count Nat.Prime 23615692800 :=
  join_positive_delta (a:=23595786240) (b:=23609303040) (c:=23615692800) (u:=566474) (v:=267650) (w:=834124) b3968_4096 b4096_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 23615692800+551202 ≤ Nat.count Nat.Prime 23628840960 :=
  join_positive_delta (a:=23615692800) (b:=23622574080) (c:=23628840960) (u:=288511) (v:=262691) (w:=551202) b4160_4224 b4224_4288 (by decide)
theorem b3968_4288 : Nat.count Nat.Prime 23595786240+1385326 ≤ Nat.count Nat.Prime 23628840960 :=
  join_positive_delta (a:=23595786240) (b:=23615692800) (c:=23628840960) (u:=834124) (v:=551202) (w:=1385326) b3968_4160 b4160_4288 (by decide)
theorem b3648_4288 : Nat.count Nat.Prime 23562240000+2789844 ≤ Nat.count Nat.Prime 23628840960 :=
  join_positive_delta (a:=23562240000) (b:=23595786240) (c:=23628840960) (u:=1404518) (v:=1385326) (w:=2789844) b3648_3968 b3968_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 23628840960+555445 ≤ Nat.count Nat.Prime 23642112000 :=
  join_positive_delta (a:=23628840960) (b:=23635476480) (c:=23642112000) (u:=277606) (v:=277839) (w:=555445) b4288_4352 b4352_4416 (by decide)
theorem b4288_4480 : Nat.count Nat.Prime 23628840960+822931 ≤ Nat.count Nat.Prime 23648501760 :=
  join_positive_delta (a:=23628840960) (b:=23642112000) (c:=23648501760) (u:=555445) (v:=267486) (w:=822931) b4288_4416 b4416_4480 (by decide)
theorem b4480_4608 : Nat.count Nat.Prime 23648501760+575934 ≤ Nat.count Nat.Prime 23662264320 :=
  join_positive_delta (a:=23648501760) (b:=23655260160) (c:=23662264320) (u:=282399) (v:=293535) (w:=575934) b4480_4544 b4544_4608 (by decide)
theorem b4288_4608 : Nat.count Nat.Prime 23628840960+1398865 ≤ Nat.count Nat.Prime 23662264320 :=
  join_positive_delta (a:=23628840960) (b:=23648501760) (c:=23662264320) (u:=822931) (v:=575934) (w:=1398865) b4288_4480 b4480_4608 (by decide)
theorem b4608_4736 : Nat.count Nat.Prime 23662264320+575947 ≤ Nat.count Nat.Prime 23676026880 :=
  join_positive_delta (a:=23662264320) (b:=23669145600) (c:=23676026880) (u:=287793) (v:=288154) (w:=575947) b4608_4672 b4672_4736 (by decide)
theorem b4736_4809 : Nat.count Nat.Prime 23676026880+313777 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23676026880) (b:=23682708545) (c:=23683522560) (u:=279888) (v:=33889) (w:=313777) b4736_4800 b4800_4809 (by decide)
theorem b4608_4809 : Nat.count Nat.Prime 23662264320+889724 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23662264320) (b:=23676026880) (c:=23683522560) (u:=575947) (v:=313777) (w:=889724) b4608_4736 b4736_4809 (by decide)
theorem b4288_4809 : Nat.count Nat.Prime 23628840960+2288589 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23628840960) (b:=23662264320) (c:=23683522560) (u:=1398865) (v:=889724) (w:=2288589) b4288_4608 b4608_4809 (by decide)
theorem b3648_4809 : Nat.count Nat.Prime 23562240000+5078433 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23562240000) (b:=23628840960) (c:=23683522560) (u:=2789844) (v:=2288589) (w:=5078433) b3648_4288 b4288_4809 (by decide)
theorem b2432_4809 : Nat.count Nat.Prime 23433584640+10467548 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23433584640) (b:=23562240000) (c:=23683522560) (u:=5389115) (v:=5078433) (w:=10467548) b2432_3648 b3648_4809 (by decide)
theorem b0_4809 : Nat.count Nat.Prime 23180206080+21081611 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23180206080) (b:=23433584640) (c:=23683522560) (u:=10614063) (v:=10467548) (w:=21081611) b0_2432 b2432_4809 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23180206080=1015860226 := h0
theorem c4809 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23683522560=1036941837 := h1
theorem c2432 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23433584640=1026474289 :=
  positive_midpoint (a:=23180206080) (b:=23433584640) (c:=23683522560) (lo:=1015860226) (mid:=1026474289) (hi:=1036941837) (u:=10614063) (v:=10467548) b0_2432 b2432_4809 (c0 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23305666560=1021116709 :=
  positive_midpoint (a:=23180206080) (b:=23305666560) (c:=23433584640) (lo:=1015860226) (mid:=1021116709) (hi:=1026474289) (u:=5256483) (v:=5357580) b0_1216 b1216_2432 (c0 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23246929920=1018656032 :=
  positive_midpoint (a:=23180206080) (b:=23246929920) (c:=23305666560) (lo:=1015860226) (mid:=1018656032) (hi:=1021116709) (u:=2795806) (v:=2460677) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212892160=1017229756 :=
  positive_midpoint (a:=23180206080) (b:=23212892160) (c:=23246929920) (lo:=1015860226) (mid:=1017229756) (hi:=1018656032) (u:=1369530) (v:=1426276) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200112640=1016695638 :=
  positive_midpoint (a:=23180206080) (b:=23200112640) (c:=23212892160) (lo:=1015860226) (mid:=1016695638) (hi:=1017229756) (u:=835412) (v:=534118) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23193477120=1016417250 :=
  positive_midpoint (a:=23180206080) (b:=23193477120) (c:=23200112640) (lo:=1015860226) (mid:=1016417250) (hi:=1016695638) (u:=557024) (v:=278388) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23186841600=1016138738 :=
  positive_midpoint (a:=23180206080) (b:=23186841600) (c:=23193477120) (lo:=1015860226) (mid:=1016138738) (hi:=1016417250) (u:=278512) (v:=278512) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206748160=1016973153 :=
  positive_midpoint (a:=23200112640) (b:=23206748160) (c:=23212892160) (lo:=1016695638) (mid:=1016973153) (hi:=1017229756) (u:=277515) (v:=256603) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23232798720=1018063831 :=
  positive_midpoint (a:=23212892160) (b:=23232798720) (c:=23246929920) (lo:=1017229756) (mid:=1018063831) (hi:=1018656032) (u:=834075) (v:=592201) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23226040320=1017780557 :=
  positive_midpoint (a:=23212892160) (b:=23226040320) (c:=23232798720) (lo:=1017229756) (mid:=1017780557) (hi:=1018063831) (u:=550801) (v:=283274) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23219159040=1017492479 :=
  positive_midpoint (a:=23212892160) (b:=23219159040) (c:=23226040320) (lo:=1017229756) (mid:=1017492479) (hi:=1017780557) (u:=262723) (v:=288078) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23239802880=1018357480 :=
  positive_midpoint (a:=23232798720) (b:=23239802880) (c:=23246929920) (lo:=1018063831) (mid:=1018357480) (hi:=1018656032) (u:=293649) (v:=298552) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23279616000=1020025305 :=
  positive_midpoint (a:=23246929920) (b:=23279616000) (c:=23305666560) (lo:=1018656032) (mid:=1020025305) (hi:=1021116709) (u:=1369273) (v:=1091404) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23266467840=1019474028 :=
  positive_midpoint (a:=23246929920) (b:=23266467840) (c:=23279616000) (lo:=1018656032) (mid:=1019474028) (hi:=1020025305) (u:=817996) (v:=551277) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23260200960=1019211892 :=
  positive_midpoint (a:=23246929920) (b:=23260200960) (c:=23266467840) (lo:=1018656032) (mid:=1019211892) (hi:=1019474028) (u:=555860) (v:=262136) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23253811200=1018944173 :=
  positive_midpoint (a:=23246929920) (b:=23253811200) (c:=23260200960) (lo:=1018656032) (mid:=1018944173) (hi:=1019211892) (u:=288141) (v:=267719) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23273187659=1019755940 :=
  positive_midpoint (a:=23266467840) (b:=23273187659) (c:=23279616000) (lo:=1019474028) (mid:=1019755940) (hi:=1020025305) (u:=281912) (v:=269365) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23292395520=1020560547 :=
  positive_midpoint (a:=23279616000) (b:=23292395520) (c:=23305666560) (lo:=1020025305) (mid:=1020560547) (hi:=1021116709) (u:=535242) (v:=556162) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23285882880=1020287748 :=
  positive_midpoint (a:=23279616000) (b:=23285882880) (c:=23292395520) (lo:=1020025305) (mid:=1020287748) (hi:=1020560547) (u:=262443) (v:=272799) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23299031040=1020838480 :=
  positive_midpoint (a:=23292395520) (b:=23299031040) (c:=23305666560) (lo:=1020560547) (mid:=1020838480) (hi:=1021116709) (u:=277933) (v:=278229) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23373250560=1023947184 :=
  positive_midpoint (a:=23305666560) (b:=23373250560) (c:=23433584640) (lo:=1021116709) (mid:=1023947184) (hi:=1026474289) (u:=2830475) (v:=2527105) b1216_1856 b1856_2432 (c1216 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23339827200=1022547124 :=
  positive_midpoint (a:=23305666560) (b:=23339827200) (c:=23373250560) (lo:=1021116709) (mid:=1022547124) (hi:=1023947184) (u:=1430415) (v:=1400060) b1216_1536 b1536_1856 (c1216 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23326716322=1021998054 :=
  positive_midpoint (a:=23305666560) (b:=23326716322) (c:=23339827200) (lo:=1021116709) (mid:=1021998054) (hi:=1022547124) (u:=881345) (v:=549070) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23319920640=1021713546 :=
  positive_midpoint (a:=23305666560) (b:=23319920640) (c:=23326716322) (lo:=1021116709) (mid:=1021713546) (hi:=1021998054) (u:=596837) (v:=284508) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23312793600=1021415265 :=
  positive_midpoint (a:=23305666560) (b:=23312793600) (c:=23319920640) (lo:=1021116709) (mid:=1021415265) (hi:=1021713546) (u:=298556) (v:=298281) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23333437440=1022279334 :=
  positive_midpoint (a:=23326716322) (b:=23333437440) (c:=23339827200) (lo:=1021998054) (mid:=1022279334) (hi:=1022547124) (u:=281280) (v:=267790) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23360348160=1023406599 :=
  positive_midpoint (a:=23339827200) (b:=23360348160) (c:=23373250560) (lo:=1022547124) (mid:=1023406599) (hi:=1023947184) (u:=859475) (v:=540585) b1536_1728 b1728_1856 (c1536 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23353712640=1023128754 :=
  positive_midpoint (a:=23339827200) (b:=23353712640) (c:=23360348160) (lo:=1022547124) (mid:=1023128754) (hi:=1023406599) (u:=581630) (v:=277845) b1536_1664 b1664_1728 (c1536 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23346954240=1022845299 :=
  positive_midpoint (a:=23339827200) (b:=23346954240) (c:=23353712640) (lo:=1022547124) (mid:=1022845299) (hi:=1023128754) (u:=298175) (v:=283455) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23366737920=1023674195 :=
  positive_midpoint (a:=23360348160) (b:=23366737920) (c:=23373250560) (lo:=1023406599) (mid:=1023674195) (hi:=1023947184) (u:=267596) (v:=272989) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23406796800=1025351853 :=
  positive_midpoint (a:=23373250560) (b:=23406796800) (c:=23433584640) (lo:=1023947184) (mid:=1025351853) (hi:=1026474289) (u:=1404669) (v:=1122436) b1856_2176 b2176_2432 (c1856 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23394140160=1024822195 :=
  positive_midpoint (a:=23373250560) (b:=23394140160) (c:=23406796800) (lo:=1023947184) (mid:=1024822195) (hi:=1025351853) (u:=875011) (v:=529658) b1856_2048 b2048_2176 (c1856 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23387136000=1024529091 :=
  positive_midpoint (a:=23373250560) (b:=23387136000) (c:=23394140160) (lo:=1023947184) (mid:=1024529091) (hi:=1024822195) (u:=581907) (v:=293104) b1856_1984 b1984_2048 (c1856 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23380008960=1024230657 :=
  positive_midpoint (a:=23373250560) (b:=23380008960) (c:=23387136000) (lo:=1023947184) (mid:=1024230657) (hi:=1024529091) (u:=283473) (v:=298434) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23400284160=1025079043 :=
  positive_midpoint (a:=23394140160) (b:=23400284160) (c:=23406796800) (lo:=1024822195) (mid:=1025079043) (hi:=1025351853) (u:=256848) (v:=272810) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23420559360=1025928418 :=
  positive_midpoint (a:=23406796800) (b:=23420559360) (c:=23433584640) (lo:=1025351853) (mid:=1025928418) (hi:=1026474289) (u:=576565) (v:=545871) b2176_2304 b2304_2432 (c2176 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23413923840=1025650525 :=
  positive_midpoint (a:=23406796800) (b:=23413923840) (c:=23420559360) (lo:=1025351853) (mid:=1025650525) (hi:=1025928418) (u:=298672) (v:=277893) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23426949120=1026196383 :=
  positive_midpoint (a:=23420559360) (b:=23426949120) (c:=23433584640) (lo:=1025928418) (mid:=1026196383) (hi:=1026474289) (u:=267965) (v:=277906) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23562240000=1031863404 :=
  positive_midpoint (a:=23433584640) (b:=23562240000) (c:=23683522560) (lo:=1026474289) (mid:=1031863404) (hi:=1036941837) (u:=5389115) (v:=5078433) b2432_3648 b3648_4809 (c2432 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23502028800=1029341300 :=
  positive_midpoint (a:=23433584640) (b:=23502028800) (c:=23562240000) (lo:=1026474289) (mid:=1029341300) (hi:=1031863404) (u:=2867011) (v:=2522104) b2432_3072 b3072_3648 (c2432 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23467991040=1027915524 :=
  positive_midpoint (a:=23433584640) (b:=23467991040) (c:=23502028800) (lo:=1026474289) (mid:=1027915524) (hi:=1029341300) (u:=1441235) (v:=1425776) b2432_2752 b2752_3072 (c2432 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23454105600=1027334099 :=
  positive_midpoint (a:=23433584640) (b:=23454105600) (c:=23467991040) (lo:=1026474289) (mid:=1027334099) (hi:=1027915524) (u:=859810) (v:=581425) b2432_2624 b2624_2752 (c2432 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23447224320=1027045690 :=
  positive_midpoint (a:=23433584640) (b:=23447224320) (c:=23454105600) (lo:=1026474289) (mid:=1027045690) (hi:=1027334099) (u:=571401) (v:=288409) b2432_2560 b2560_2624 (c2432 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23440220160=1026752003 :=
  positive_midpoint (a:=23433584640) (b:=23440220160) (c:=23447224320) (lo:=1026474289) (mid:=1026752003) (hi:=1027045690) (u:=277714) (v:=293687) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23461109760=1027627489 :=
  positive_midpoint (a:=23454105600) (b:=23461109760) (c:=23467991040) (lo:=1027334099) (mid:=1027627489) (hi:=1027915524) (u:=293390) (v:=288035) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23488020480=1028754675 :=
  positive_midpoint (a:=23467991040) (b:=23488020480) (c:=23502028800) (lo:=1027915524) (mid:=1028754675) (hi:=1029341300) (u:=839151) (v:=586625) b2752_2944 b2944_3072 (c2752 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23481507840=1028481872 :=
  positive_midpoint (a:=23467991040) (b:=23481507840) (c:=23488020480) (lo:=1027915524) (mid:=1028481872) (hi:=1028754675) (u:=566348) (v:=272803) b2752_2880 b2880_2944 (c2752 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23474784561=1028200302 :=
  positive_midpoint (a:=23467991040) (b:=23474784561) (c:=23481507840) (lo:=1027915524) (mid:=1028200302) (hi:=1028481872) (u:=284778) (v:=281570) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23495270400=1029058623 :=
  positive_midpoint (a:=23488020480) (b:=23495270400) (c:=23502028800) (lo:=1028754675) (mid:=1029058623) (hi:=1029341300) (u:=303948) (v:=282677) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23535558699=1030745766 :=
  positive_midpoint (a:=23502028800) (b:=23535558699) (c:=23562240000) (lo:=1029341300) (mid:=1030745766) (hi:=1031863404) (u:=1404466) (v:=1117638) b3072_3392 b3392_3648 (c3072 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23522058240=1030181015 :=
  positive_midpoint (a:=23502028800) (b:=23522058240) (c:=23535558699) (lo:=1029341300) (mid:=1030181015) (hi:=1030745766) (u:=839715) (v:=564751) b3072_3264 b3264_3392 (c3072 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23515176960=1029892153 :=
  positive_midpoint (a:=23502028800) (b:=23515176960) (c:=23522058240) (lo:=1029341300) (mid:=1029892153) (hi:=1030181015) (u:=550853) (v:=288862) b3072_3200 b3200_3264 (c3072 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23508558291=1029614498 :=
  positive_midpoint (a:=23502028800) (b:=23508558291) (c:=23515176960) (lo:=1029341300) (mid:=1029614498) (hi:=1029892153) (u:=273198) (v:=277655) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23528816640=1030463430 :=
  positive_midpoint (a:=23522058240) (b:=23528816640) (c:=23535558699) (lo:=1030181015) (mid:=1030463430) (hi:=1030745766) (u:=282415) (v:=282336) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23548600320=1031292159 :=
  positive_midpoint (a:=23535558699) (b:=23548600320) (c:=23562240000) (lo:=1030745766) (mid:=1031292159) (hi:=1031863404) (u:=546393) (v:=571245) b3392_3520 b3520_3648 (c3392 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23542087680=1031019628 :=
  positive_midpoint (a:=23535558699) (b:=23542087680) (c:=23548600320) (lo:=1030745766) (mid:=1031019628) (hi:=1031292159) (u:=273862) (v:=272531) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23555358720=1031575319 :=
  positive_midpoint (a:=23548600320) (b:=23555358720) (c:=23562240000) (lo:=1031292159) (mid:=1031575319) (hi:=1031863404) (u:=283160) (v:=288085) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23628840960=1034653248 :=
  positive_midpoint (a:=23562240000) (b:=23628840960) (c:=23683522560) (lo:=1031863404) (mid:=1034653248) (hi:=1036941837) (u:=2789844) (v:=2288589) b3648_4288 b4288_4809 (c3648 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23595786240=1033267922 :=
  positive_midpoint (a:=23562240000) (b:=23595786240) (c:=23628840960) (lo:=1031863404) (mid:=1033267922) (hi:=1034653248) (u:=1404518) (v:=1385326) b3648_3968 b3968_4288 (c3648 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23582392320=1032707230 :=
  positive_midpoint (a:=23562240000) (b:=23582392320) (c:=23595786240) (lo:=1031863404) (mid:=1032707230) (hi:=1033267922) (u:=843826) (v:=560692) b3648_3840 b3840_3968 (c3648 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23575842306=1032432729 :=
  positive_midpoint (a:=23562240000) (b:=23575842306) (c:=23582392320) (lo:=1031863404) (mid:=1032432729) (hi:=1032707230) (u:=569325) (v:=274501) b3648_3776 b3776_3840 (c3648 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23569367040=1032161632 :=
  positive_midpoint (a:=23562240000) (b:=23569367040) (c:=23575842306) (lo:=1031863404) (mid:=1032161632) (hi:=1032432729) (u:=298228) (v:=271097) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23588782080=1032974807 :=
  positive_midpoint (a:=23582392320) (b:=23588782080) (c:=23595786240) (lo:=1032707230) (mid:=1032974807) (hi:=1033267922) (u:=267577) (v:=293115) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23615692800=1034102046 :=
  positive_midpoint (a:=23595786240) (b:=23615692800) (c:=23628840960) (lo:=1033267922) (mid:=1034102046) (hi:=1034653248) (u:=834124) (v:=551202) b3968_4160 b4160_4288 (c3968 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23609303040=1033834396 :=
  positive_midpoint (a:=23595786240) (b:=23609303040) (c:=23615692800) (lo:=1033267922) (mid:=1033834396) (hi:=1034102046) (u:=566474) (v:=267650) b3968_4096 b4096_4160 (c3968 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23602176000=1033535731 :=
  positive_midpoint (a:=23595786240) (b:=23602176000) (c:=23609303040) (lo:=1033267922) (mid:=1033535731) (hi:=1033834396) (u:=267809) (v:=298665) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23622574080=1034390557 :=
  positive_midpoint (a:=23615692800) (b:=23622574080) (c:=23628840960) (lo:=1034102046) (mid:=1034390557) (hi:=1034653248) (u:=288511) (v:=262691) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23662264320=1036052113 :=
  positive_midpoint (a:=23628840960) (b:=23662264320) (c:=23683522560) (lo:=1034653248) (mid:=1036052113) (hi:=1036941837) (u:=1398865) (v:=889724) b4288_4608 b4608_4809 (c4288 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23648501760=1035476179 :=
  positive_midpoint (a:=23628840960) (b:=23648501760) (c:=23662264320) (lo:=1034653248) (mid:=1035476179) (hi:=1036052113) (u:=822931) (v:=575934) b4288_4480 b4480_4608 (c4288 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23642112000=1035208693 :=
  positive_midpoint (a:=23628840960) (b:=23642112000) (c:=23648501760) (lo:=1034653248) (mid:=1035208693) (hi:=1035476179) (u:=555445) (v:=267486) b4288_4416 b4416_4480 (c4288 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23635476480=1034930854 :=
  positive_midpoint (a:=23628840960) (b:=23635476480) (c:=23642112000) (lo:=1034653248) (mid:=1034930854) (hi:=1035208693) (u:=277606) (v:=277839) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23655260160=1035758578 :=
  positive_midpoint (a:=23648501760) (b:=23655260160) (c:=23662264320) (lo:=1035476179) (mid:=1035758578) (hi:=1036052113) (u:=282399) (v:=293535) b4480_4544 b4544_4608 (c4480 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23676026880=1036628060 :=
  positive_midpoint (a:=23662264320) (b:=23676026880) (c:=23683522560) (lo:=1036052113) (mid:=1036628060) (hi:=1036941837) (u:=575947) (v:=313777) b4608_4736 b4736_4809 (c4608 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23669145600=1036339906 :=
  positive_midpoint (a:=23662264320) (b:=23669145600) (c:=23676026880) (lo:=1036052113) (mid:=1036339906) (hi:=1036628060) (u:=287793) (v:=288154) b4608_4672 b4672_4736 (c4608 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23682708545=1036907948 :=
  positive_midpoint (a:=23676026880) (b:=23682708545) (c:=23683522560) (lo:=1036628060) (mid:=1036907948) (hi:=1036941837) (u:=279888) (v:=33889) b4736_4800 b4800_4809 (c4736 h0 h1) (c4809 h0 h1) (by decide) (by decide)
end ConfirmedCensus23180206080To23683522560
