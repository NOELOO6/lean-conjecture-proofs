module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24186839040To24690155520Bounds0
import ConfirmedCensus24186839040To24690155520Bounds1
import ConfirmedCensus24186839040To24690155520Bounds10
import ConfirmedCensus24186839040To24690155520Bounds11
import ConfirmedCensus24186839040To24690155520Bounds12
import ConfirmedCensus24186839040To24690155520Bounds13
import ConfirmedCensus24186839040To24690155520Bounds14
import ConfirmedCensus24186839040To24690155520Bounds15
import ConfirmedCensus24186839040To24690155520Bounds16
import ConfirmedCensus24186839040To24690155520Bounds17
import ConfirmedCensus24186839040To24690155520Bounds18
import ConfirmedCensus24186839040To24690155520Bounds19
import ConfirmedCensus24186839040To24690155520Bounds2
import ConfirmedCensus24186839040To24690155520Bounds20
import ConfirmedCensus24186839040To24690155520Bounds21
import ConfirmedCensus24186839040To24690155520Bounds22
import ConfirmedCensus24186839040To24690155520Bounds23
import ConfirmedCensus24186839040To24690155520Bounds24
import ConfirmedCensus24186839040To24690155520Bounds25
import ConfirmedCensus24186839040To24690155520Bounds26
import ConfirmedCensus24186839040To24690155520Bounds27
import ConfirmedCensus24186839040To24690155520Bounds28
import ConfirmedCensus24186839040To24690155520Bounds29
import ConfirmedCensus24186839040To24690155520Bounds3
import ConfirmedCensus24186839040To24690155520Bounds30
import ConfirmedCensus24186839040To24690155520Bounds31
import ConfirmedCensus24186839040To24690155520Bounds32
import ConfirmedCensus24186839040To24690155520Bounds33
import ConfirmedCensus24186839040To24690155520Bounds34
import ConfirmedCensus24186839040To24690155520Bounds35
import ConfirmedCensus24186839040To24690155520Bounds36
import ConfirmedCensus24186839040To24690155520Bounds37
import ConfirmedCensus24186839040To24690155520Bounds38
import ConfirmedCensus24186839040To24690155520Bounds39
import ConfirmedCensus24186839040To24690155520Bounds4
import ConfirmedCensus24186839040To24690155520Bounds40
import ConfirmedCensus24186839040To24690155520Bounds41
import ConfirmedCensus24186839040To24690155520Bounds42
import ConfirmedCensus24186839040To24690155520Bounds43
import ConfirmedCensus24186839040To24690155520Bounds44
import ConfirmedCensus24186839040To24690155520Bounds45
import ConfirmedCensus24186839040To24690155520Bounds46
import ConfirmedCensus24186839040To24690155520Bounds47
import ConfirmedCensus24186839040To24690155520Bounds48
import ConfirmedCensus24186839040To24690155520Bounds49
import ConfirmedCensus24186839040To24690155520Bounds5
import ConfirmedCensus24186839040To24690155520Bounds50
import ConfirmedCensus24186839040To24690155520Bounds51
import ConfirmedCensus24186839040To24690155520Bounds52
import ConfirmedCensus24186839040To24690155520Bounds53
import ConfirmedCensus24186839040To24690155520Bounds54
import ConfirmedCensus24186839040To24690155520Bounds55
import ConfirmedCensus24186839040To24690155520Bounds56
import ConfirmedCensus24186839040To24690155520Bounds57
import ConfirmedCensus24186839040To24690155520Bounds58
import ConfirmedCensus24186839040To24690155520Bounds59
import ConfirmedCensus24186839040To24690155520Bounds6
import ConfirmedCensus24186839040To24690155520Bounds60
import ConfirmedCensus24186839040To24690155520Bounds61
import ConfirmedCensus24186839040To24690155520Bounds62
import ConfirmedCensus24186839040To24690155520Bounds63
import ConfirmedCensus24186839040To24690155520Bounds64
import ConfirmedCensus24186839040To24690155520Bounds65
import ConfirmedCensus24186839040To24690155520Bounds66
import ConfirmedCensus24186839040To24690155520Bounds67
import ConfirmedCensus24186839040To24690155520Bounds68
import ConfirmedCensus24186839040To24690155520Bounds69
import ConfirmedCensus24186839040To24690155520Bounds7
import ConfirmedCensus24186839040To24690155520Bounds70
import ConfirmedCensus24186839040To24690155520Bounds71
import ConfirmedCensus24186839040To24690155520Bounds72
import ConfirmedCensus24186839040To24690155520Bounds73
import ConfirmedCensus24186839040To24690155520Bounds74
import ConfirmedCensus24186839040To24690155520Bounds8
import ConfirmedCensus24186839040To24690155520Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24186839040To24690155520
theorem b0_128 : Nat.count Nat.Prime 24186839040+590412 ≤ Nat.count Nat.Prime 24200970240 :=
  join_positive_delta (a:=24186839040) (b:=24194088960) (c:=24200970240) (u:=303609) (v:=286803) (w:=590412) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 24186839040+868109 ≤ Nat.count Nat.Prime 24207605760 :=
  join_positive_delta (a:=24186839040) (b:=24200970240) (c:=24207605760) (u:=590412) (v:=277697) (w:=868109) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 24207605760+565598 ≤ Nat.count Nat.Prime 24221122560 :=
  join_positive_delta (a:=24207605760) (b:=24214118400) (c:=24221122560) (u:=272705) (v:=292893) (w:=565598) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 24186839040+1433707 ≤ Nat.count Nat.Prime 24221122560 :=
  join_positive_delta (a:=24186839040) (b:=24207605760) (c:=24221122560) (u:=868109) (v:=565598) (w:=1433707) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 24221122560+586293 ≤ Nat.count Nat.Prime 24235130880 :=
  join_positive_delta (a:=24221122560) (b:=24228249600) (c:=24235130880) (u:=298138) (v:=288155) (w:=586293) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 24221122560+868872 ≤ Nat.count Nat.Prime 24241889280 :=
  join_positive_delta (a:=24221122560) (b:=24235130880) (c:=24241889280) (u:=586293) (v:=282579) (w:=868872) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 24241889280+580952 ≤ Nat.count Nat.Prime 24255774720 :=
  join_positive_delta (a:=24241889280) (b:=24248893440) (c:=24255774720) (u:=292728) (v:=288224) (w:=580952) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 24221122560+1449824 ≤ Nat.count Nat.Prime 24255774720 :=
  join_positive_delta (a:=24221122560) (b:=24241889280) (c:=24255774720) (u:=868872) (v:=580952) (w:=1449824) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 24186839040+2883531 ≤ Nat.count Nat.Prime 24255774720 :=
  join_positive_delta (a:=24186839040) (b:=24221122560) (c:=24255774720) (u:=1433707) (v:=1449824) (w:=2883531) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 24255774720+548882 ≤ Nat.count Nat.Prime 24268922880 :=
  join_positive_delta (a:=24255774720) (b:=24262410240) (c:=24268922880) (u:=277089) (v:=271793) (w:=548882) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 24255774720+821429 ≤ Nat.count Nat.Prime 24275435520 :=
  join_positive_delta (a:=24255774720) (b:=24268922880) (c:=24275435520) (u:=548882) (v:=272547) (w:=821429) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 24275435520+567316 ≤ Nat.count Nat.Prime 24289000241 :=
  join_positive_delta (a:=24275435520) (b:=24282394536) (c:=24289000241) (u:=290999) (v:=276317) (w:=567316) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 24255774720+1388745 ≤ Nat.count Nat.Prime 24289000241 :=
  join_positive_delta (a:=24255774720) (b:=24275435520) (c:=24289000241) (u:=821429) (v:=567316) (w:=1388745) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 24289000241+552722 ≤ Nat.count Nat.Prime 24302223360 :=
  join_positive_delta (a:=24289000241) (b:=24295587840) (c:=24302223360) (u:=275107) (v:=277615) (w:=552722) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 24302223360+575774 ≤ Nat.count Nat.Prime 24315985920 :=
  join_positive_delta (a:=24302223360) (b:=24308981760) (c:=24315985920) (u:=282883) (v:=292891) (w:=575774) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 24289000241+1128496 ≤ Nat.count Nat.Prime 24315985920 :=
  join_positive_delta (a:=24289000241) (b:=24302223360) (c:=24315985920) (u:=552722) (v:=575774) (w:=1128496) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 24255774720+2517241 ≤ Nat.count Nat.Prime 24315985920 :=
  join_positive_delta (a:=24255774720) (b:=24289000241) (c:=24315985920) (u:=1388745) (v:=1128496) (w:=2517241) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 24186839040+5400772 ≤ Nat.count Nat.Prime 24315985920 :=
  join_positive_delta (a:=24186839040) (b:=24255774720) (c:=24315985920) (u:=2883531) (v:=2517241) (w:=5400772) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 24315985920+560257 ≤ Nat.count Nat.Prime 24329379840 :=
  join_positive_delta (a:=24315985920) (b:=24322744320) (c:=24329379840) (u:=282665) (v:=277592) (w:=560257) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 24315985920+847712 ≤ Nat.count Nat.Prime 24336261120 :=
  join_positive_delta (a:=24315985920) (b:=24329379840) (c:=24336261120) (u:=560257) (v:=287455) (w:=847712) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 24336261120+570718 ≤ Nat.count Nat.Prime 24349900800 :=
  join_positive_delta (a:=24336261120) (b:=24343265280) (c:=24349900800) (u:=292713) (v:=278005) (w:=570718) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 24315985920+1418430 ≤ Nat.count Nat.Prime 24349900800 :=
  join_positive_delta (a:=24315985920) (b:=24336261120) (c:=24349900800) (u:=847712) (v:=570718) (w:=1418430) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 24349900800+560447 ≤ Nat.count Nat.Prime 24363325400 :=
  join_positive_delta (a:=24349900800) (b:=24356782080) (c:=24363325400) (u:=286828) (v:=273619) (w:=560447) b1536_1600 b1600_1664 (by decide)
theorem b1536_1728 : Nat.count Nat.Prime 24349900800+842001 ≤ Nat.count Nat.Prime 24370053120 :=
  join_positive_delta (a:=24349900800) (b:=24363325400) (c:=24370053120) (u:=560447) (v:=281554) (w:=842001) b1536_1664 b1664_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 24370053120+560560 ≤ Nat.count Nat.Prime 24383447040 :=
  join_positive_delta (a:=24370053120) (b:=24376565760) (c:=24383447040) (u:=272362) (v:=288198) (w:=560560) b1728_1792 b1792_1856 (by decide)
theorem b1536_1856 : Nat.count Nat.Prime 24349900800+1402561 ≤ Nat.count Nat.Prime 24383447040 :=
  join_positive_delta (a:=24349900800) (b:=24370053120) (c:=24383447040) (u:=842001) (v:=560560) (w:=1402561) b1536_1728 b1728_1856 (by decide)
theorem b1216_1856 : Nat.count Nat.Prime 24315985920+2820991 ≤ Nat.count Nat.Prime 24383447040 :=
  join_positive_delta (a:=24315985920) (b:=24349900800) (c:=24383447040) (u:=1418430) (v:=1402561) (w:=2820991) b1216_1536 b1536_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 24383447040+565035 ≤ Nat.count Nat.Prime 24396963840 :=
  join_positive_delta (a:=24383447040) (b:=24390574080) (c:=24396963840) (u:=297905) (v:=267130) (w:=565035) b1856_1920 b1920_1984 (by decide)
theorem b1856_2048 : Nat.count Nat.Prime 24383447040+842170 ≤ Nat.count Nat.Prime 24403599360 :=
  join_positive_delta (a:=24383447040) (b:=24396963840) (c:=24403599360) (u:=565035) (v:=277135) (w:=842170) b1856_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 24403599360+574674 ≤ Nat.count Nat.Prime 24417361920 :=
  join_positive_delta (a:=24403599360) (b:=24410357760) (c:=24417361920) (u:=281743) (v:=292931) (w:=574674) b2048_2112 b2112_2176 (by decide)
theorem b1856_2176 : Nat.count Nat.Prime 24383447040+1416844 ≤ Nat.count Nat.Prime 24417361920 :=
  join_positive_delta (a:=24383447040) (b:=24403599360) (c:=24417361920) (u:=842170) (v:=574674) (w:=1416844) b1856_2048 b2048_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 24417361920+549799 ≤ Nat.count Nat.Prime 24430510080 :=
  join_positive_delta (a:=24417361920) (b:=24423997440) (c:=24430510080) (u:=277615) (v:=272184) (w:=549799) b2176_2240 b2240_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 24430510080+585298 ≤ Nat.count Nat.Prime 24444518400 :=
  join_positive_delta (a:=24430510080) (b:=24437391360) (c:=24444518400) (u:=287422) (v:=297876) (w:=585298) b2304_2368 b2368_2432 (by decide)
theorem b2176_2432 : Nat.count Nat.Prime 24417361920+1135097 ≤ Nat.count Nat.Prime 24444518400 :=
  join_positive_delta (a:=24417361920) (b:=24430510080) (c:=24444518400) (u:=549799) (v:=585298) (w:=1135097) b2176_2304 b2304_2432 (by decide)
theorem b1856_2432 : Nat.count Nat.Prime 24383447040+2551941 ≤ Nat.count Nat.Prime 24444518400 :=
  join_positive_delta (a:=24383447040) (b:=24417361920) (c:=24444518400) (u:=1416844) (v:=1135097) (w:=2551941) b1856_2176 b2176_2432 (by decide)
theorem b1216_2432 : Nat.count Nat.Prime 24315985920+5372932 ≤ Nat.count Nat.Prime 24444518400 :=
  join_positive_delta (a:=24315985920) (b:=24383447040) (c:=24444518400) (u:=2820991) (v:=2551941) (w:=5372932) b1216_1856 b1856_2432 (by decide)
theorem b0_2432 : Nat.count Nat.Prime 24186839040+10773704 ≤ Nat.count Nat.Prime 24444518400 :=
  join_positive_delta (a:=24186839040) (b:=24315985920) (c:=24444518400) (u:=5400772) (v:=5372932) (w:=10773704) b0_1216 b1216_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 24444518400+565106 ≤ Nat.count Nat.Prime 24458035200 :=
  join_positive_delta (a:=24444518400) (b:=24451153920) (c:=24458035200) (u:=277152) (v:=287954) (w:=565106) b2432_2496 b2496_2560 (by decide)
theorem b2432_2624 : Nat.count Nat.Prime 24444518400+847443 ≤ Nat.count Nat.Prime 24464793600 :=
  join_positive_delta (a:=24444518400) (b:=24458035200) (c:=24464793600) (u:=565106) (v:=282337) (w:=847443) b2432_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 24464793600+564507 ≤ Nat.count Nat.Prime 24478310400 :=
  join_positive_delta (a:=24464793600) (b:=24471429120) (c:=24478310400) (u:=277026) (v:=287481) (w:=564507) b2624_2688 b2688_2752 (by decide)
theorem b2432_2752 : Nat.count Nat.Prime 24444518400+1411950 ≤ Nat.count Nat.Prime 24478310400 :=
  join_positive_delta (a:=24444518400) (b:=24464793600) (c:=24478310400) (u:=847443) (v:=564507) (w:=1411950) b2432_2624 b2624_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 24478310400+565045 ≤ Nat.count Nat.Prime 24491827200 :=
  join_positive_delta (a:=24478310400) (b:=24485018842) (c:=24491827200) (u:=280090) (v:=284955) (w:=565045) b2752_2816 b2816_2880 (by decide)
theorem b2752_2944 : Nat.count Nat.Prime 24478310400+832086 ≤ Nat.count Nat.Prime 24498216960 :=
  join_positive_delta (a:=24478310400) (b:=24491827200) (c:=24498216960) (u:=565045) (v:=267041) (w:=832086) b2752_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 24498216960+576039 ≤ Nat.count Nat.Prime 24511979520 :=
  join_positive_delta (a:=24498216960) (b:=24505221120) (c:=24511979520) (u:=292957) (v:=283082) (w:=576039) b2944_3008 b3008_3072 (by decide)
theorem b2752_3072 : Nat.count Nat.Prime 24478310400+1408125 ≤ Nat.count Nat.Prime 24511979520 :=
  join_positive_delta (a:=24478310400) (b:=24498216960) (c:=24511979520) (u:=832086) (v:=576039) (w:=1408125) b2752_2944 b2944_3072 (by decide)
theorem b2432_3072 : Nat.count Nat.Prime 24444518400+2820075 ≤ Nat.count Nat.Prime 24511979520 :=
  join_positive_delta (a:=24444518400) (b:=24478310400) (c:=24511979520) (u:=1411950) (v:=1408125) (w:=2820075) b2432_2752 b2752_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 24511979520+560261 ≤ Nat.count Nat.Prime 24525373440 :=
  join_positive_delta (a:=24511979520) (b:=24518737920) (c:=24525373440) (u:=282951) (v:=277310) (w:=560261) b3072_3136 b3136_3200 (by decide)
theorem b3072_3264 : Nat.count Nat.Prime 24511979520+837870 ≤ Nat.count Nat.Prime 24532008960 :=
  join_positive_delta (a:=24511979520) (b:=24525373440) (c:=24532008960) (u:=560261) (v:=277609) (w:=837870) b3072_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 24532008960+577679 ≤ Nat.count Nat.Prime 24545840585 :=
  join_positive_delta (a:=24532008960) (b:=24538890240) (c:=24545840585) (u:=287512) (v:=290167) (w:=577679) b3264_3328 b3328_3392 (by decide)
theorem b3072_3392 : Nat.count Nat.Prime 24511979520+1415549 ≤ Nat.count Nat.Prime 24545840585 :=
  join_positive_delta (a:=24511979520) (b:=24532008960) (c:=24545840585) (u:=837870) (v:=577679) (w:=1415549) b3072_3264 b3264_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 24545840585+541242 ≤ Nat.count Nat.Prime 24558796800 :=
  join_positive_delta (a:=24545840585) (b:=24552407040) (c:=24558796800) (u:=274413) (v:=266829) (w:=541242) b3392_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 24558796800+591283 ≤ Nat.count Nat.Prime 24572928000 :=
  join_positive_delta (a:=24558796800) (b:=24565800960) (c:=24572928000) (u:=292975) (v:=298308) (w:=591283) b3520_3584 b3584_3648 (by decide)
theorem b3392_3648 : Nat.count Nat.Prime 24545840585+1132525 ≤ Nat.count Nat.Prime 24572928000 :=
  join_positive_delta (a:=24545840585) (b:=24558796800) (c:=24572928000) (u:=541242) (v:=591283) (w:=1132525) b3392_3520 b3520_3648 (by decide)
theorem b3072_3648 : Nat.count Nat.Prime 24511979520+2548074 ≤ Nat.count Nat.Prime 24572928000 :=
  join_positive_delta (a:=24511979520) (b:=24545840585) (c:=24572928000) (u:=1415549) (v:=1132525) (w:=2548074) b3072_3392 b3392_3648 (by decide)
theorem b2432_3648 : Nat.count Nat.Prime 24444518400+5368149 ≤ Nat.count Nat.Prime 24572928000 :=
  join_positive_delta (a:=24444518400) (b:=24511979520) (c:=24572928000) (u:=2820075) (v:=2548074) (w:=5368149) b2432_3072 b3072_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 24572928000+592480 ≤ Nat.count Nat.Prime 24587120775 :=
  join_positive_delta (a:=24572928000) (b:=24580055040) (c:=24587120775) (u:=297640) (v:=294840) (w:=592480) b3648_3712 b3712_3776 (by decide)
theorem b3648_3840 : Nat.count Nat.Prime 24572928000+882507 ≤ Nat.count Nat.Prime 24594063360 :=
  join_positive_delta (a:=24572928000) (b:=24587120775) (c:=24594063360) (u:=592480) (v:=290027) (w:=882507) b3648_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 24594063360+559285 ≤ Nat.count Nat.Prime 24607449660 :=
  join_positive_delta (a:=24594063360) (b:=24600306520) (c:=24607449660) (u:=260922) (v:=298363) (w:=559285) b3840_3904 b3904_3968 (by decide)
theorem b3648_3968 : Nat.count Nat.Prime 24572928000+1441792 ≤ Nat.count Nat.Prime 24607449660 :=
  join_positive_delta (a:=24572928000) (b:=24594063360) (c:=24607449660) (u:=882507) (v:=559285) (w:=1441792) b3648_3840 b3840_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 24607449660+570267 ≤ Nat.count Nat.Prime 24621096960 :=
  join_positive_delta (a:=24607449660) (b:=24614215680) (c:=24621096960) (u:=282847) (v:=287420) (w:=570267) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 24621096960+580169 ≤ Nat.count Nat.Prime 24634982400 :=
  join_positive_delta (a:=24621096960) (b:=24628297422) (c:=24634982400) (u:=300786) (v:=279383) (w:=580169) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 24607449660+1150436 ≤ Nat.count Nat.Prime 24634982400 :=
  join_positive_delta (a:=24607449660) (b:=24621096960) (c:=24634982400) (u:=570267) (v:=580169) (w:=1150436) b3968_4096 b4096_4224 (by decide)
theorem b3648_4224 : Nat.count Nat.Prime 24572928000+2592228 ≤ Nat.count Nat.Prime 24634982400 :=
  join_positive_delta (a:=24572928000) (b:=24607449660) (c:=24634982400) (u:=1441792) (v:=1150436) (w:=2592228) b3648_3968 b3968_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 24634982400+564888 ≤ Nat.count Nat.Prime 24648499200 :=
  join_positive_delta (a:=24634982400) (b:=24641648823) (c:=24648499200) (u:=278603) (v:=286285) (w:=564888) b4224_4288 b4288_4352 (by decide)
theorem b4224_4416 : Nat.count Nat.Prime 24634982400+832555 ≤ Nat.count Nat.Prime 24654893134 :=
  join_positive_delta (a:=24634982400) (b:=24648499200) (c:=24654893134) (u:=564888) (v:=267667) (w:=832555) b4224_4352 b4352_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 24654893134+574606 ≤ Nat.count Nat.Prime 24668638514 :=
  join_positive_delta (a:=24654893134) (b:=24661647360) (c:=24668638514) (u:=282600) (v:=292006) (w:=574606) b4416_4480 b4480_4544 (by decide)
theorem b4224_4544 : Nat.count Nat.Prime 24634982400+1407161 ≤ Nat.count Nat.Prime 24668638514 :=
  join_positive_delta (a:=24634982400) (b:=24654893134) (c:=24668638514) (u:=832555) (v:=574606) (w:=1407161) b4224_4416 b4416_4544 (by decide)
theorem b4544_4672 : Nat.count Nat.Prime 24668638514+560177 ≤ Nat.count Nat.Prime 24682045440 :=
  join_positive_delta (a:=24668638514) (b:=24675409920) (c:=24682045440) (u:=282957) (v:=277220) (w:=560177) b4544_4608 b4608_4672 (by decide)
theorem b4672_4747 : Nat.count Nat.Prime 24682045440+338818 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24682045440) (b:=24689049600) (c:=24690155520) (u:=292445) (v:=46373) (w:=338818) b4672_4736 b4736_4747 (by decide)
theorem b4544_4747 : Nat.count Nat.Prime 24668638514+898995 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24668638514) (b:=24682045440) (c:=24690155520) (u:=560177) (v:=338818) (w:=898995) b4544_4672 b4672_4747 (by decide)
theorem b4224_4747 : Nat.count Nat.Prime 24634982400+2306156 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24634982400) (b:=24668638514) (c:=24690155520) (u:=1407161) (v:=898995) (w:=2306156) b4224_4544 b4544_4747 (by decide)
theorem b3648_4747 : Nat.count Nat.Prime 24572928000+4898384 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24572928000) (b:=24634982400) (c:=24690155520) (u:=2592228) (v:=2306156) (w:=4898384) b3648_4224 b4224_4747 (by decide)
theorem b2432_4747 : Nat.count Nat.Prime 24444518400+10266533 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24444518400) (b:=24572928000) (c:=24690155520) (u:=5368149) (v:=4898384) (w:=10266533) b2432_3648 b3648_4747 (by decide)
theorem b0_4747 : Nat.count Nat.Prime 24186839040+21040237 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24186839040) (b:=24444518400) (c:=24690155520) (u:=10773704) (v:=10266533) (w:=21040237) b0_2432 b2432_4747 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24186839040=1058002481 := h0
theorem c4747 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24690155520=1079042718 := h1
theorem c2432 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24444518400=1068776185 :=
  positive_midpoint (a:=24186839040) (b:=24444518400) (c:=24690155520) (lo:=1058002481) (mid:=1068776185) (hi:=1079042718) (u:=10773704) (v:=10266533) b0_2432 b2432_4747 (c0 h0 h1) (c4747 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24315985920=1063403253 :=
  positive_midpoint (a:=24186839040) (b:=24315985920) (c:=24444518400) (lo:=1058002481) (mid:=1063403253) (hi:=1068776185) (u:=5400772) (v:=5372932) b0_1216 b1216_2432 (c0 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24255774720=1060886012 :=
  positive_midpoint (a:=24186839040) (b:=24255774720) (c:=24315985920) (lo:=1058002481) (mid:=1060886012) (hi:=1063403253) (u:=2883531) (v:=2517241) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24221122560=1059436188 :=
  positive_midpoint (a:=24186839040) (b:=24221122560) (c:=24255774720) (lo:=1058002481) (mid:=1059436188) (hi:=1060886012) (u:=1433707) (v:=1449824) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207605760=1058870590 :=
  positive_midpoint (a:=24186839040) (b:=24207605760) (c:=24221122560) (lo:=1058002481) (mid:=1058870590) (hi:=1059436188) (u:=868109) (v:=565598) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24200970240=1058592893 :=
  positive_midpoint (a:=24186839040) (b:=24200970240) (c:=24207605760) (lo:=1058002481) (mid:=1058592893) (hi:=1058870590) (u:=590412) (v:=277697) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24194088960=1058306090 :=
  positive_midpoint (a:=24186839040) (b:=24194088960) (c:=24200970240) (lo:=1058002481) (mid:=1058306090) (hi:=1058592893) (u:=303609) (v:=286803) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24214118400=1059143295 :=
  positive_midpoint (a:=24207605760) (b:=24214118400) (c:=24221122560) (lo:=1058870590) (mid:=1059143295) (hi:=1059436188) (u:=272705) (v:=292893) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24241889280=1060305060 :=
  positive_midpoint (a:=24221122560) (b:=24241889280) (c:=24255774720) (lo:=1059436188) (mid:=1060305060) (hi:=1060886012) (u:=868872) (v:=580952) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235130880=1060022481 :=
  positive_midpoint (a:=24221122560) (b:=24235130880) (c:=24241889280) (lo:=1059436188) (mid:=1060022481) (hi:=1060305060) (u:=586293) (v:=282579) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228249600=1059734326 :=
  positive_midpoint (a:=24221122560) (b:=24228249600) (c:=24235130880) (lo:=1059436188) (mid:=1059734326) (hi:=1060022481) (u:=298138) (v:=288155) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24248893440=1060597788 :=
  positive_midpoint (a:=24241889280) (b:=24248893440) (c:=24255774720) (lo:=1060305060) (mid:=1060597788) (hi:=1060886012) (u:=292728) (v:=288224) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24289000241=1062274757 :=
  positive_midpoint (a:=24255774720) (b:=24289000241) (c:=24315985920) (lo:=1060886012) (mid:=1062274757) (hi:=1063403253) (u:=1388745) (v:=1128496) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24275435520=1061707441 :=
  positive_midpoint (a:=24255774720) (b:=24275435520) (c:=24289000241) (lo:=1060886012) (mid:=1061707441) (hi:=1062274757) (u:=821429) (v:=567316) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24268922880=1061434894 :=
  positive_midpoint (a:=24255774720) (b:=24268922880) (c:=24275435520) (lo:=1060886012) (mid:=1061434894) (hi:=1061707441) (u:=548882) (v:=272547) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24262410240=1061163101 :=
  positive_midpoint (a:=24255774720) (b:=24262410240) (c:=24268922880) (lo:=1060886012) (mid:=1061163101) (hi:=1061434894) (u:=277089) (v:=271793) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24282394536=1061998440 :=
  positive_midpoint (a:=24275435520) (b:=24282394536) (c:=24289000241) (lo:=1061707441) (mid:=1061998440) (hi:=1062274757) (u:=290999) (v:=276317) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24302223360=1062827479 :=
  positive_midpoint (a:=24289000241) (b:=24302223360) (c:=24315985920) (lo:=1062274757) (mid:=1062827479) (hi:=1063403253) (u:=552722) (v:=575774) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24295587840=1062549864 :=
  positive_midpoint (a:=24289000241) (b:=24295587840) (c:=24302223360) (lo:=1062274757) (mid:=1062549864) (hi:=1062827479) (u:=275107) (v:=277615) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24308981760=1063110362 :=
  positive_midpoint (a:=24302223360) (b:=24308981760) (c:=24315985920) (lo:=1062827479) (mid:=1063110362) (hi:=1063403253) (u:=282883) (v:=292891) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24383447040=1066224244 :=
  positive_midpoint (a:=24315985920) (b:=24383447040) (c:=24444518400) (lo:=1063403253) (mid:=1066224244) (hi:=1068776185) (u:=2820991) (v:=2551941) b1216_1856 b1856_2432 (c1216 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24349900800=1064821683 :=
  positive_midpoint (a:=24315985920) (b:=24349900800) (c:=24383447040) (lo:=1063403253) (mid:=1064821683) (hi:=1066224244) (u:=1418430) (v:=1402561) b1216_1536 b1536_1856 (c1216 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24336261120=1064250965 :=
  positive_midpoint (a:=24315985920) (b:=24336261120) (c:=24349900800) (lo:=1063403253) (mid:=1064250965) (hi:=1064821683) (u:=847712) (v:=570718) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24329379840=1063963510 :=
  positive_midpoint (a:=24315985920) (b:=24329379840) (c:=24336261120) (lo:=1063403253) (mid:=1063963510) (hi:=1064250965) (u:=560257) (v:=287455) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24322744320=1063685918 :=
  positive_midpoint (a:=24315985920) (b:=24322744320) (c:=24329379840) (lo:=1063403253) (mid:=1063685918) (hi:=1063963510) (u:=282665) (v:=277592) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24343265280=1064543678 :=
  positive_midpoint (a:=24336261120) (b:=24343265280) (c:=24349900800) (lo:=1064250965) (mid:=1064543678) (hi:=1064821683) (u:=292713) (v:=278005) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24370053120=1065663684 :=
  positive_midpoint (a:=24349900800) (b:=24370053120) (c:=24383447040) (lo:=1064821683) (mid:=1065663684) (hi:=1066224244) (u:=842001) (v:=560560) b1536_1728 b1728_1856 (c1536 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24363325400=1065382130 :=
  positive_midpoint (a:=24349900800) (b:=24363325400) (c:=24370053120) (lo:=1064821683) (mid:=1065382130) (hi:=1065663684) (u:=560447) (v:=281554) b1536_1664 b1664_1728 (c1536 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24356782080=1065108511 :=
  positive_midpoint (a:=24349900800) (b:=24356782080) (c:=24363325400) (lo:=1064821683) (mid:=1065108511) (hi:=1065382130) (u:=286828) (v:=273619) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24376565760=1065936046 :=
  positive_midpoint (a:=24370053120) (b:=24376565760) (c:=24383447040) (lo:=1065663684) (mid:=1065936046) (hi:=1066224244) (u:=272362) (v:=288198) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24417361920=1067641088 :=
  positive_midpoint (a:=24383447040) (b:=24417361920) (c:=24444518400) (lo:=1066224244) (mid:=1067641088) (hi:=1068776185) (u:=1416844) (v:=1135097) b1856_2176 b2176_2432 (c1856 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24403599360=1067066414 :=
  positive_midpoint (a:=24383447040) (b:=24403599360) (c:=24417361920) (lo:=1066224244) (mid:=1067066414) (hi:=1067641088) (u:=842170) (v:=574674) b1856_2048 b2048_2176 (c1856 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24396963840=1066789279 :=
  positive_midpoint (a:=24383447040) (b:=24396963840) (c:=24403599360) (lo:=1066224244) (mid:=1066789279) (hi:=1067066414) (u:=565035) (v:=277135) b1856_1984 b1984_2048 (c1856 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24390574080=1066522149 :=
  positive_midpoint (a:=24383447040) (b:=24390574080) (c:=24396963840) (lo:=1066224244) (mid:=1066522149) (hi:=1066789279) (u:=297905) (v:=267130) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24410357760=1067348157 :=
  positive_midpoint (a:=24403599360) (b:=24410357760) (c:=24417361920) (lo:=1067066414) (mid:=1067348157) (hi:=1067641088) (u:=281743) (v:=292931) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24430510080=1068190887 :=
  positive_midpoint (a:=24417361920) (b:=24430510080) (c:=24444518400) (lo:=1067641088) (mid:=1068190887) (hi:=1068776185) (u:=549799) (v:=585298) b2176_2304 b2304_2432 (c2176 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24423997440=1067918703 :=
  positive_midpoint (a:=24417361920) (b:=24423997440) (c:=24430510080) (lo:=1067641088) (mid:=1067918703) (hi:=1068190887) (u:=277615) (v:=272184) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24437391360=1068478309 :=
  positive_midpoint (a:=24430510080) (b:=24437391360) (c:=24444518400) (lo:=1068190887) (mid:=1068478309) (hi:=1068776185) (u:=287422) (v:=297876) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24572928000=1074144334 :=
  positive_midpoint (a:=24444518400) (b:=24572928000) (c:=24690155520) (lo:=1068776185) (mid:=1074144334) (hi:=1079042718) (u:=5368149) (v:=4898384) b2432_3648 b3648_4747 (c2432 h0 h1) (c4747 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24511979520=1071596260 :=
  positive_midpoint (a:=24444518400) (b:=24511979520) (c:=24572928000) (lo:=1068776185) (mid:=1071596260) (hi:=1074144334) (u:=2820075) (v:=2548074) b2432_3072 b3072_3648 (c2432 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24478310400=1070188135 :=
  positive_midpoint (a:=24444518400) (b:=24478310400) (c:=24511979520) (lo:=1068776185) (mid:=1070188135) (hi:=1071596260) (u:=1411950) (v:=1408125) b2432_2752 b2752_3072 (c2432 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24464793600=1069623628 :=
  positive_midpoint (a:=24444518400) (b:=24464793600) (c:=24478310400) (lo:=1068776185) (mid:=1069623628) (hi:=1070188135) (u:=847443) (v:=564507) b2432_2624 b2624_2752 (c2432 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24458035200=1069341291 :=
  positive_midpoint (a:=24444518400) (b:=24458035200) (c:=24464793600) (lo:=1068776185) (mid:=1069341291) (hi:=1069623628) (u:=565106) (v:=282337) b2432_2560 b2560_2624 (c2432 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24451153920=1069053337 :=
  positive_midpoint (a:=24444518400) (b:=24451153920) (c:=24458035200) (lo:=1068776185) (mid:=1069053337) (hi:=1069341291) (u:=277152) (v:=287954) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24471429120=1069900654 :=
  positive_midpoint (a:=24464793600) (b:=24471429120) (c:=24478310400) (lo:=1069623628) (mid:=1069900654) (hi:=1070188135) (u:=277026) (v:=287481) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24498216960=1071020221 :=
  positive_midpoint (a:=24478310400) (b:=24498216960) (c:=24511979520) (lo:=1070188135) (mid:=1071020221) (hi:=1071596260) (u:=832086) (v:=576039) b2752_2944 b2944_3072 (c2752 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24491827200=1070753180 :=
  positive_midpoint (a:=24478310400) (b:=24491827200) (c:=24498216960) (lo:=1070188135) (mid:=1070753180) (hi:=1071020221) (u:=565045) (v:=267041) b2752_2880 b2880_2944 (c2752 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24485018842=1070468225 :=
  positive_midpoint (a:=24478310400) (b:=24485018842) (c:=24491827200) (lo:=1070188135) (mid:=1070468225) (hi:=1070753180) (u:=280090) (v:=284955) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24505221120=1071313178 :=
  positive_midpoint (a:=24498216960) (b:=24505221120) (c:=24511979520) (lo:=1071020221) (mid:=1071313178) (hi:=1071596260) (u:=292957) (v:=283082) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24545840585=1073011809 :=
  positive_midpoint (a:=24511979520) (b:=24545840585) (c:=24572928000) (lo:=1071596260) (mid:=1073011809) (hi:=1074144334) (u:=1415549) (v:=1132525) b3072_3392 b3392_3648 (c3072 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24532008960=1072434130 :=
  positive_midpoint (a:=24511979520) (b:=24532008960) (c:=24545840585) (lo:=1071596260) (mid:=1072434130) (hi:=1073011809) (u:=837870) (v:=577679) b3072_3264 b3264_3392 (c3072 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24525373440=1072156521 :=
  positive_midpoint (a:=24511979520) (b:=24525373440) (c:=24532008960) (lo:=1071596260) (mid:=1072156521) (hi:=1072434130) (u:=560261) (v:=277609) b3072_3200 b3200_3264 (c3072 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24518737920=1071879211 :=
  positive_midpoint (a:=24511979520) (b:=24518737920) (c:=24525373440) (lo:=1071596260) (mid:=1071879211) (hi:=1072156521) (u:=282951) (v:=277310) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24538890240=1072721642 :=
  positive_midpoint (a:=24532008960) (b:=24538890240) (c:=24545840585) (lo:=1072434130) (mid:=1072721642) (hi:=1073011809) (u:=287512) (v:=290167) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24558796800=1073553051 :=
  positive_midpoint (a:=24545840585) (b:=24558796800) (c:=24572928000) (lo:=1073011809) (mid:=1073553051) (hi:=1074144334) (u:=541242) (v:=591283) b3392_3520 b3520_3648 (c3392 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24552407040=1073286222 :=
  positive_midpoint (a:=24545840585) (b:=24552407040) (c:=24558796800) (lo:=1073011809) (mid:=1073286222) (hi:=1073553051) (u:=274413) (v:=266829) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24565800960=1073846026 :=
  positive_midpoint (a:=24558796800) (b:=24565800960) (c:=24572928000) (lo:=1073553051) (mid:=1073846026) (hi:=1074144334) (u:=292975) (v:=298308) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24634982400=1076736562 :=
  positive_midpoint (a:=24572928000) (b:=24634982400) (c:=24690155520) (lo:=1074144334) (mid:=1076736562) (hi:=1079042718) (u:=2592228) (v:=2306156) b3648_4224 b4224_4747 (c3648 h0 h1) (c4747 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24607449660=1075586126 :=
  positive_midpoint (a:=24572928000) (b:=24607449660) (c:=24634982400) (lo:=1074144334) (mid:=1075586126) (hi:=1076736562) (u:=1441792) (v:=1150436) b3648_3968 b3968_4224 (c3648 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24594063360=1075026841 :=
  positive_midpoint (a:=24572928000) (b:=24594063360) (c:=24607449660) (lo:=1074144334) (mid:=1075026841) (hi:=1075586126) (u:=882507) (v:=559285) b3648_3840 b3840_3968 (c3648 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24587120775=1074736814 :=
  positive_midpoint (a:=24572928000) (b:=24587120775) (c:=24594063360) (lo:=1074144334) (mid:=1074736814) (hi:=1075026841) (u:=592480) (v:=290027) b3648_3776 b3776_3840 (c3648 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24580055040=1074441974 :=
  positive_midpoint (a:=24572928000) (b:=24580055040) (c:=24587120775) (lo:=1074144334) (mid:=1074441974) (hi:=1074736814) (u:=297640) (v:=294840) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24600306520=1075287763 :=
  positive_midpoint (a:=24594063360) (b:=24600306520) (c:=24607449660) (lo:=1075026841) (mid:=1075287763) (hi:=1075586126) (u:=260922) (v:=298363) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24621096960=1076156393 :=
  positive_midpoint (a:=24607449660) (b:=24621096960) (c:=24634982400) (lo:=1075586126) (mid:=1076156393) (hi:=1076736562) (u:=570267) (v:=580169) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24614215680=1075868973 :=
  positive_midpoint (a:=24607449660) (b:=24614215680) (c:=24621096960) (lo:=1075586126) (mid:=1075868973) (hi:=1076156393) (u:=282847) (v:=287420) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24628297422=1076457179 :=
  positive_midpoint (a:=24621096960) (b:=24628297422) (c:=24634982400) (lo:=1076156393) (mid:=1076457179) (hi:=1076736562) (u:=300786) (v:=279383) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24668638514=1078143723 :=
  positive_midpoint (a:=24634982400) (b:=24668638514) (c:=24690155520) (lo:=1076736562) (mid:=1078143723) (hi:=1079042718) (u:=1407161) (v:=898995) b4224_4544 b4544_4747 (c4224 h0 h1) (c4747 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24654893134=1077569117 :=
  positive_midpoint (a:=24634982400) (b:=24654893134) (c:=24668638514) (lo:=1076736562) (mid:=1077569117) (hi:=1078143723) (u:=832555) (v:=574606) b4224_4416 b4416_4544 (c4224 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24648499200=1077301450 :=
  positive_midpoint (a:=24634982400) (b:=24648499200) (c:=24654893134) (lo:=1076736562) (mid:=1077301450) (hi:=1077569117) (u:=564888) (v:=267667) b4224_4352 b4352_4416 (c4224 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24641648823=1077015165 :=
  positive_midpoint (a:=24634982400) (b:=24641648823) (c:=24648499200) (lo:=1076736562) (mid:=1077015165) (hi:=1077301450) (u:=278603) (v:=286285) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24661647360=1077851717 :=
  positive_midpoint (a:=24654893134) (b:=24661647360) (c:=24668638514) (lo:=1077569117) (mid:=1077851717) (hi:=1078143723) (u:=282600) (v:=292006) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24682045440=1078703900 :=
  positive_midpoint (a:=24668638514) (b:=24682045440) (c:=24690155520) (lo:=1078143723) (mid:=1078703900) (hi:=1079042718) (u:=560177) (v:=338818) b4544_4672 b4672_4747 (c4544 h0 h1) (c4747 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24675409920=1078426680 :=
  positive_midpoint (a:=24668638514) (b:=24675409920) (c:=24682045440) (lo:=1078143723) (mid:=1078426680) (hi:=1078703900) (u:=282957) (v:=277220) b4544_4608 b4608_4672 (c4544 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24689049600=1078996345 :=
  positive_midpoint (a:=24682045440) (b:=24689049600) (c:=24690155520) (lo:=1078703900) (mid:=1078996345) (hi:=1079042718) (u:=292445) (v:=46373) b4672_4736 b4736_4747 (c4672 h0 h1) (c4747 h0 h1) (by decide) (by decide)
end ConfirmedCensus24186839040To24690155520
