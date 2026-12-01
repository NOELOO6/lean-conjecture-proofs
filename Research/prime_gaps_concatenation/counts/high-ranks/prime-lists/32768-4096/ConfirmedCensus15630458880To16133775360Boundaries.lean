module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Bounds0
import ConfirmedCensus15630458880To16133775360Bounds1
import ConfirmedCensus15630458880To16133775360Bounds10
import ConfirmedCensus15630458880To16133775360Bounds11
import ConfirmedCensus15630458880To16133775360Bounds12
import ConfirmedCensus15630458880To16133775360Bounds13
import ConfirmedCensus15630458880To16133775360Bounds14
import ConfirmedCensus15630458880To16133775360Bounds15
import ConfirmedCensus15630458880To16133775360Bounds16
import ConfirmedCensus15630458880To16133775360Bounds17
import ConfirmedCensus15630458880To16133775360Bounds18
import ConfirmedCensus15630458880To16133775360Bounds19
import ConfirmedCensus15630458880To16133775360Bounds2
import ConfirmedCensus15630458880To16133775360Bounds20
import ConfirmedCensus15630458880To16133775360Bounds21
import ConfirmedCensus15630458880To16133775360Bounds22
import ConfirmedCensus15630458880To16133775360Bounds23
import ConfirmedCensus15630458880To16133775360Bounds24
import ConfirmedCensus15630458880To16133775360Bounds25
import ConfirmedCensus15630458880To16133775360Bounds26
import ConfirmedCensus15630458880To16133775360Bounds27
import ConfirmedCensus15630458880To16133775360Bounds28
import ConfirmedCensus15630458880To16133775360Bounds29
import ConfirmedCensus15630458880To16133775360Bounds3
import ConfirmedCensus15630458880To16133775360Bounds30
import ConfirmedCensus15630458880To16133775360Bounds31
import ConfirmedCensus15630458880To16133775360Bounds32
import ConfirmedCensus15630458880To16133775360Bounds33
import ConfirmedCensus15630458880To16133775360Bounds34
import ConfirmedCensus15630458880To16133775360Bounds35
import ConfirmedCensus15630458880To16133775360Bounds36
import ConfirmedCensus15630458880To16133775360Bounds37
import ConfirmedCensus15630458880To16133775360Bounds38
import ConfirmedCensus15630458880To16133775360Bounds39
import ConfirmedCensus15630458880To16133775360Bounds4
import ConfirmedCensus15630458880To16133775360Bounds40
import ConfirmedCensus15630458880To16133775360Bounds41
import ConfirmedCensus15630458880To16133775360Bounds42
import ConfirmedCensus15630458880To16133775360Bounds43
import ConfirmedCensus15630458880To16133775360Bounds44
import ConfirmedCensus15630458880To16133775360Bounds45
import ConfirmedCensus15630458880To16133775360Bounds46
import ConfirmedCensus15630458880To16133775360Bounds47
import ConfirmedCensus15630458880To16133775360Bounds48
import ConfirmedCensus15630458880To16133775360Bounds49
import ConfirmedCensus15630458880To16133775360Bounds5
import ConfirmedCensus15630458880To16133775360Bounds50
import ConfirmedCensus15630458880To16133775360Bounds51
import ConfirmedCensus15630458880To16133775360Bounds52
import ConfirmedCensus15630458880To16133775360Bounds53
import ConfirmedCensus15630458880To16133775360Bounds54
import ConfirmedCensus15630458880To16133775360Bounds55
import ConfirmedCensus15630458880To16133775360Bounds56
import ConfirmedCensus15630458880To16133775360Bounds57
import ConfirmedCensus15630458880To16133775360Bounds58
import ConfirmedCensus15630458880To16133775360Bounds59
import ConfirmedCensus15630458880To16133775360Bounds6
import ConfirmedCensus15630458880To16133775360Bounds60
import ConfirmedCensus15630458880To16133775360Bounds61
import ConfirmedCensus15630458880To16133775360Bounds62
import ConfirmedCensus15630458880To16133775360Bounds63
import ConfirmedCensus15630458880To16133775360Bounds64
import ConfirmedCensus15630458880To16133775360Bounds65
import ConfirmedCensus15630458880To16133775360Bounds66
import ConfirmedCensus15630458880To16133775360Bounds67
import ConfirmedCensus15630458880To16133775360Bounds68
import ConfirmedCensus15630458880To16133775360Bounds69
import ConfirmedCensus15630458880To16133775360Bounds7
import ConfirmedCensus15630458880To16133775360Bounds70
import ConfirmedCensus15630458880To16133775360Bounds71
import ConfirmedCensus15630458880To16133775360Bounds72
import ConfirmedCensus15630458880To16133775360Bounds73
import ConfirmedCensus15630458880To16133775360Bounds74
import ConfirmedCensus15630458880To16133775360Bounds75
import ConfirmedCensus15630458880To16133775360Bounds76
import ConfirmedCensus15630458880To16133775360Bounds77
import ConfirmedCensus15630458880To16133775360Bounds78
import ConfirmedCensus15630458880To16133775360Bounds79
import ConfirmedCensus15630458880To16133775360Bounds8
import ConfirmedCensus15630458880To16133775360Bounds80
import ConfirmedCensus15630458880To16133775360Bounds81
import ConfirmedCensus15630458880To16133775360Bounds82
import ConfirmedCensus15630458880To16133775360Bounds83
import ConfirmedCensus15630458880To16133775360Bounds84
import ConfirmedCensus15630458880To16133775360Bounds85
import ConfirmedCensus15630458880To16133775360Bounds86
import ConfirmedCensus15630458880To16133775360Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem b0_128 : Nat.count Nat.Prime 15630458880+481560 ≤ Nat.count Nat.Prime 15641763840 :=
  join_positive_delta (a:=15630458880) (b:=15635742720) (c:=15641763840) (u:=224760) (v:=256800) (w:=481560) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 15630458880+722475 ≤ Nat.count Nat.Prime 15647419819 :=
  join_positive_delta (a:=15630458880) (b:=15641763840) (c:=15647419819) (u:=481560) (v:=240915) (w:=722475) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 15647419819+518278 ≤ Nat.count Nat.Prime 15659581440 :=
  join_positive_delta (a:=15647419819) (b:=15653396240) (c:=15659581440) (u:=255007) (v:=263271) (w:=518278) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 15647419819+779801 ≤ Nat.count Nat.Prime 15665725440 :=
  join_positive_delta (a:=15647419819) (b:=15659581440) (c:=15665725440) (u:=518278) (v:=261523) (w:=779801) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 15630458880+1502276 ≤ Nat.count Nat.Prime 15665725440 :=
  join_positive_delta (a:=15630458880) (b:=15647419819) (c:=15665725440) (u:=722475) (v:=779801) (w:=1502276) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 15665725440+524029 ≤ Nat.count Nat.Prime 15678013440 :=
  join_positive_delta (a:=15665725440) (b:=15671746560) (c:=15678013440) (u:=256910) (v:=267119) (w:=524029) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 15665725440+759868 ≤ Nat.count Nat.Prime 15683543040 :=
  join_positive_delta (a:=15665725440) (b:=15678013440) (c:=15683543040) (u:=524029) (v:=235839) (w:=759868) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 15683543040+469554 ≤ Nat.count Nat.Prime 15694571091 :=
  join_positive_delta (a:=15683543040) (b:=15689072640) (c:=15694571091) (u:=235309) (v:=234245) (w:=469554) b576_640 b640_704 (by decide)
theorem b384_704 : Nat.count Nat.Prime 15665725440+1229422 ≤ Nat.count Nat.Prime 15694571091 :=
  join_positive_delta (a:=15665725440) (b:=15683543040) (c:=15694571091) (u:=759868) (v:=469554) (w:=1229422) b384_576 b576_704 (by decide)
theorem b0_704 : Nat.count Nat.Prime 15630458880+2731698 ≤ Nat.count Nat.Prime 15694571091 :=
  join_positive_delta (a:=15630458880) (b:=15665725440) (c:=15694571091) (u:=1502276) (v:=1229422) (w:=2731698) b0_384 b384_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 15694571091+489438 ≤ Nat.count Nat.Prime 15706057984 :=
  join_positive_delta (a:=15694571091) (b:=15700500480) (c:=15706057984) (u:=252536) (v:=236902) (w:=489438) b704_768 b768_832 (by decide)
theorem b704_896 : Nat.count Nat.Prime 15694571091+744418 ≤ Nat.count Nat.Prime 15712051200 :=
  join_positive_delta (a:=15694571091) (b:=15706057984) (c:=15712051200) (u:=489438) (v:=254980) (w:=744418) b704_832 b832_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 15712051200+492178 ≤ Nat.count Nat.Prime 15723601920 :=
  join_positive_delta (a:=15712051200) (b:=15717703680) (c:=15723601920) (u:=240875) (v:=251303) (w:=492178) b896_960 b960_1024 (by decide)
theorem b896_1088 : Nat.count Nat.Prime 15712051200+722331 ≤ Nat.count Nat.Prime 15729008640 :=
  join_positive_delta (a:=15712051200) (b:=15723601920) (c:=15729008640) (u:=492178) (v:=230153) (w:=722331) b896_1024 b1024_1088 (by decide)
theorem b704_1088 : Nat.count Nat.Prime 15694571091+1466749 ≤ Nat.count Nat.Prime 15729008640 :=
  join_positive_delta (a:=15694571091) (b:=15712051200) (c:=15729008640) (u:=744418) (v:=722331) (w:=1466749) b704_896 b896_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 15729008640+481098 ≤ Nat.count Nat.Prime 15740313600 :=
  join_positive_delta (a:=15729008640) (b:=15734972708) (c:=15740313600) (u:=253958) (v:=227140) (w:=481098) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 15729008640+732127 ≤ Nat.count Nat.Prime 15746211840 :=
  join_positive_delta (a:=15729008640) (b:=15740313600) (c:=15746211840) (u:=481098) (v:=251029) (w:=732127) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 15746211840+481146 ≤ Nat.count Nat.Prime 15757516800 :=
  join_positive_delta (a:=15746211840) (b:=15751864320) (c:=15757516800) (u:=240457) (v:=240689) (w:=481146) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 15729008640+1213273 ≤ Nat.count Nat.Prime 15757516800 :=
  join_positive_delta (a:=15729008640) (b:=15746211840) (c:=15757516800) (u:=732127) (v:=481146) (w:=1213273) b1088_1280 b1280_1408 (by decide)
theorem b704_1408 : Nat.count Nat.Prime 15694571091+2680022 ≤ Nat.count Nat.Prime 15757516800 :=
  join_positive_delta (a:=15694571091) (b:=15729008640) (c:=15757516800) (u:=1466749) (v:=1213273) (w:=2680022) b704_1088 b1088_1408 (by decide)
theorem b0_1408 : Nat.count Nat.Prime 15630458880+5411720 ≤ Nat.count Nat.Prime 15757516800 :=
  join_positive_delta (a:=15630458880) (b:=15694571091) (c:=15757516800) (u:=2731698) (v:=2680022) (w:=5411720) b0_704 b704_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 15757516800+466732 ≤ Nat.count Nat.Prime 15768468425 :=
  join_positive_delta (a:=15757516800) (b:=15763169280) (c:=15768468425) (u:=240750) (v:=225982) (w:=466732) b1408_1472 b1472_1536 (by decide)
theorem b1408_1600 : Nat.count Nat.Prime 15757516800+714746 ≤ Nat.count Nat.Prime 15774288856 :=
  join_positive_delta (a:=15757516800) (b:=15768468425) (c:=15774288856) (u:=466732) (v:=248014) (w:=714746) b1408_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 15774288856+501960 ≤ Nat.count Nat.Prime 15786092138 :=
  join_positive_delta (a:=15774288856) (b:=15780003840) (c:=15786092138) (u:=242813) (v:=259147) (w:=501960) b1600_1664 b1664_1728 (by decide)
theorem b1600_1792 : Nat.count Nat.Prime 15774288856+734964 ≤ Nat.count Nat.Prime 15791554560 :=
  join_positive_delta (a:=15774288856) (b:=15786092138) (c:=15791554560) (u:=501960) (v:=233004) (w:=734964) b1600_1728 b1728_1792 (by decide)
theorem b1408_1792 : Nat.count Nat.Prime 15757516800+1449710 ≤ Nat.count Nat.Prime 15791554560 :=
  join_positive_delta (a:=15757516800) (b:=15774288856) (c:=15791554560) (u:=714746) (v:=734964) (w:=1449710) b1408_1600 b1600_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 15791554560+507232 ≤ Nat.count Nat.Prime 15803473920 :=
  join_positive_delta (a:=15791554560) (b:=15797763353) (c:=15803473920) (u:=264370) (v:=242862) (w:=507232) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 15791554560+758557 ≤ Nat.count Nat.Prime 15809372160 :=
  join_positive_delta (a:=15791554560) (b:=15803473920) (c:=15809372160) (u:=507232) (v:=251325) (w:=758557) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 15809372160+476269 ≤ Nat.count Nat.Prime 15820554240 :=
  join_positive_delta (a:=15809372160) (b:=15814778880) (c:=15820554240) (u:=230234) (v:=246035) (w:=476269) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 15791554560+1234826 ≤ Nat.count Nat.Prime 15820554240 :=
  join_positive_delta (a:=15791554560) (b:=15809372160) (c:=15820554240) (u:=758557) (v:=476269) (w:=1234826) b1792_1984 b1984_2112 (by decide)
theorem b1408_2112 : Nat.count Nat.Prime 15757516800+2684536 ≤ Nat.count Nat.Prime 15820554240 :=
  join_positive_delta (a:=15757516800) (b:=15791554560) (c:=15820554240) (u:=1449710) (v:=1234826) (w:=2684536) b1408_1792 b1792_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 15820554240+476031 ≤ Nat.count Nat.Prime 15831727733 :=
  join_positive_delta (a:=15820554240) (b:=15826115306) (c:=15831727733) (u:=236820) (v:=239211) (w:=476031) b2112_2176 b2176_2240 (by decide)
theorem b2112_2304 : Nat.count Nat.Prime 15820554240+701548 ≤ Nat.count Nat.Prime 15837020160 :=
  join_positive_delta (a:=15820554240) (b:=15831727733) (c:=15837020160) (u:=476031) (v:=225517) (w:=701548) b2112_2240 b2240_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 15837020160+502314 ≤ Nat.count Nat.Prime 15848816640 :=
  join_positive_delta (a:=15837020160) (b:=15842795520) (c:=15848816640) (u:=245767) (v:=256547) (w:=502314) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 15837020160+752979 ≤ Nat.count Nat.Prime 15854714880 :=
  join_positive_delta (a:=15837020160) (b:=15848816640) (c:=15854714880) (u:=502314) (v:=250665) (w:=752979) b2304_2432 b2432_2496 (by decide)
theorem b2112_2496 : Nat.count Nat.Prime 15820554240+1454527 ≤ Nat.count Nat.Prime 15854714880 :=
  join_positive_delta (a:=15820554240) (b:=15837020160) (c:=15854714880) (u:=701548) (v:=752979) (w:=1454527) b2112_2304 b2304_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 15854714880+502243 ≤ Nat.count Nat.Prime 15866511360 :=
  join_positive_delta (a:=15854714880) (b:=15860367360) (c:=15866511360) (u:=240796) (v:=261447) (w:=502243) b2496_2560 b2560_2624 (by decide)
theorem b2496_2688 : Nat.count Nat.Prime 15854714880+754328 ≤ Nat.count Nat.Prime 15872436404 :=
  join_positive_delta (a:=15854714880) (b:=15866511360) (c:=15872436404) (u:=502243) (v:=252085) (w:=754328) b2496_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 15872436404+464667 ≤ Nat.count Nat.Prime 15883345920 :=
  join_positive_delta (a:=15872436404) (b:=15877939200) (c:=15883345920) (u:=234163) (v:=230504) (w:=464667) b2688_2752 b2752_2816 (by decide)
theorem b2496_2816 : Nat.count Nat.Prime 15854714880+1218995 ≤ Nat.count Nat.Prime 15883345920 :=
  join_positive_delta (a:=15854714880) (b:=15872436404) (c:=15883345920) (u:=754328) (v:=464667) (w:=1218995) b2496_2688 b2688_2816 (by decide)
theorem b2112_2816 : Nat.count Nat.Prime 15820554240+2673522 ≤ Nat.count Nat.Prime 15883345920 :=
  join_positive_delta (a:=15820554240) (b:=15854714880) (c:=15883345920) (u:=1454527) (v:=1218995) (w:=2673522) b2112_2496 b2496_2816 (by decide)
theorem b1408_2816 : Nat.count Nat.Prime 15757516800+5358058 ≤ Nat.count Nat.Prime 15883345920 :=
  join_positive_delta (a:=15757516800) (b:=15820554240) (c:=15883345920) (u:=2684536) (v:=2673522) (w:=5358058) b1408_2112 b2112_2816 (by decide)
theorem b0_2816 : Nat.count Nat.Prime 15630458880+10769778 ≤ Nat.count Nat.Prime 15883345920 :=
  join_positive_delta (a:=15630458880) (b:=15757516800) (c:=15883345920) (u:=5411720) (v:=5358058) (w:=10769778) b0_1408 b1408_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 15883345920+512924 ≤ Nat.count Nat.Prime 15895395581 :=
  join_positive_delta (a:=15883345920) (b:=15889244160) (c:=15895395581) (u:=251163) (v:=261761) (w:=512924) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 15883345920+766765 ≤ Nat.count Nat.Prime 15901360680 :=
  join_positive_delta (a:=15883345920) (b:=15895395581) (c:=15901360680) (u:=512924) (v:=253841) (w:=766765) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 15901360680+504234 ≤ Nat.count Nat.Prime 15913205760 :=
  join_positive_delta (a:=15901360680) (b:=15906816000) (c:=15913205760) (u:=232048) (v:=272186) (w:=504234) b3008_3072 b3072_3136 (by decide)
theorem b3008_3200 : Nat.count Nat.Prime 15901360680+744337 ≤ Nat.count Nat.Prime 15918858240 :=
  join_positive_delta (a:=15901360680) (b:=15913205760) (c:=15918858240) (u:=504234) (v:=240103) (w:=744337) b3008_3136 b3136_3200 (by decide)
theorem b2816_3200 : Nat.count Nat.Prime 15883345920+1511102 ≤ Nat.count Nat.Prime 15918858240 :=
  join_positive_delta (a:=15883345920) (b:=15901360680) (c:=15918858240) (u:=766765) (v:=744337) (w:=1511102) b2816_3008 b3008_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 15918858240+502100 ≤ Nat.count Nat.Prime 15930654720 :=
  join_positive_delta (a:=15918858240) (b:=15924758701) (c:=15930654720) (u:=251395) (v:=250705) (w:=502100) b3200_3264 b3264_3328 (by decide)
theorem b3200_3392 : Nat.count Nat.Prime 15918858240+753293 ≤ Nat.count Nat.Prime 15936552960 :=
  join_positive_delta (a:=15918858240) (b:=15930654720) (c:=15936552960) (u:=502100) (v:=251193) (w:=753293) b3200_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 15936552960+491764 ≤ Nat.count Nat.Prime 15948103680 :=
  join_positive_delta (a:=15936552960) (b:=15942451200) (c:=15948103680) (u:=251226) (v:=240538) (w:=491764) b3392_3456 b3456_3520 (by decide)
theorem b3200_3520 : Nat.count Nat.Prime 15918858240+1245057 ≤ Nat.count Nat.Prime 15948103680 :=
  join_positive_delta (a:=15918858240) (b:=15936552960) (c:=15948103680) (u:=753293) (v:=491764) (w:=1245057) b3200_3392 b3392_3520 (by decide)
theorem b2816_3520 : Nat.count Nat.Prime 15883345920+2756159 ≤ Nat.count Nat.Prime 15948103680 :=
  join_positive_delta (a:=15883345920) (b:=15918858240) (c:=15948103680) (u:=1511102) (v:=1245057) (w:=2756159) b2816_3200 b3200_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 15948103680+476050 ≤ Nat.count Nat.Prime 15959285760 :=
  join_positive_delta (a:=15948103680) (b:=15954128690) (c:=15959285760) (u:=256575) (v:=219475) (w:=476050) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 15948103680+747978 ≤ Nat.count Nat.Prime 15965675520 :=
  join_positive_delta (a:=15948103680) (b:=15959285760) (c:=15965675520) (u:=476050) (v:=271928) (w:=747978) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 15965675520+507880 ≤ Nat.count Nat.Prime 15977594880 :=
  join_positive_delta (a:=15965675520) (b:=15971557850) (c:=15977594880) (u:=250783) (v:=257097) (w:=507880) b3712_3776 b3776_3840 (by decide)
theorem b3712_3904 : Nat.count Nat.Prime 15965675520+763813 ≤ Nat.count Nat.Prime 15983616000 :=
  join_positive_delta (a:=15965675520) (b:=15977594880) (c:=15983616000) (u:=507880) (v:=255933) (w:=763813) b3712_3840 b3840_3904 (by decide)
theorem b3520_3904 : Nat.count Nat.Prime 15948103680+1511791 ≤ Nat.count Nat.Prime 15983616000 :=
  join_positive_delta (a:=15948103680) (b:=15965675520) (c:=15983616000) (u:=747978) (v:=763813) (w:=1511791) b3520_3712 b3712_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 15983616000+499510 ≤ Nat.count Nat.Prime 15995367742 :=
  join_positive_delta (a:=15983616000) (b:=15989536448) (c:=15995367742) (u:=251629) (v:=247881) (w:=499510) b3904_3968 b3968_4032 (by decide)
theorem b3904_4096 : Nat.count Nat.Prime 15983616000+742220 ≤ Nat.count Nat.Prime 16001064960 :=
  join_positive_delta (a:=15983616000) (b:=15995367742) (c:=16001064960) (u:=499510) (v:=242710) (w:=742220) b3904_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 16001064960+496433 ≤ Nat.count Nat.Prime 16012738560 :=
  join_positive_delta (a:=16001064960) (b:=16006991855) (c:=16012738560) (u:=252204) (v:=244229) (w:=496433) b4096_4160 b4160_4224 (by decide)
theorem b3904_4224 : Nat.count Nat.Prime 15983616000+1238653 ≤ Nat.count Nat.Prime 16012738560 :=
  join_positive_delta (a:=15983616000) (b:=16001064960) (c:=16012738560) (u:=742220) (v:=496433) (w:=1238653) b3904_4096 b4096_4224 (by decide)
theorem b3520_4224 : Nat.count Nat.Prime 15948103680+2750444 ≤ Nat.count Nat.Prime 16012738560 :=
  join_positive_delta (a:=15948103680) (b:=15983616000) (c:=16012738560) (u:=1511791) (v:=1238653) (w:=2750444) b3520_3904 b3904_4224 (by decide)
theorem b2816_4224 : Nat.count Nat.Prime 15883345920+5506603 ≤ Nat.count Nat.Prime 16012738560 :=
  join_positive_delta (a:=15883345920) (b:=15948103680) (c:=16012738560) (u:=2756159) (v:=2750444) (w:=5506603) b2816_3520 b3520_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 16012738560+486612 ≤ Nat.count Nat.Prime 16024166400 :=
  join_positive_delta (a:=16012738560) (b:=16018530236) (c:=16024166400) (u:=246427) (v:=240185) (w:=486612) b4224_4288 b4288_4352 (by decide)
theorem b4224_4416 : Nat.count Nat.Prime 16012738560+716614 ≤ Nat.count Nat.Prime 16029573120 :=
  join_positive_delta (a:=16012738560) (b:=16024166400) (c:=16029573120) (u:=486612) (v:=230002) (w:=716614) b4224_4352 b4352_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 16029573120+496840 ≤ Nat.count Nat.Prime 16041246720 :=
  join_positive_delta (a:=16029573120) (b:=16035102720) (c:=16041246720) (u:=235726) (v:=261114) (w:=496840) b4416_4480 b4480_4544 (by decide)
theorem b4416_4608 : Nat.count Nat.Prime 16029573120+740307 ≤ Nat.count Nat.Prime 16046959824 :=
  join_positive_delta (a:=16029573120) (b:=16041246720) (c:=16046959824) (u:=496840) (v:=243467) (w:=740307) b4416_4544 b4544_4608 (by decide)
theorem b4224_4608 : Nat.count Nat.Prime 16012738560+1456921 ≤ Nat.count Nat.Prime 16046959824 :=
  join_positive_delta (a:=16012738560) (b:=16029573120) (c:=16046959824) (u:=716614) (v:=740307) (w:=1456921) b4224_4416 b4416_4608 (by decide)
theorem b4608_4736 : Nat.count Nat.Prime 16046959824+520788 ≤ Nat.count Nat.Prime 16059187200 :=
  join_positive_delta (a:=16046959824) (b:=16053043200) (c:=16059187200) (u:=258908) (v:=261880) (w:=520788) b4608_4672 b4672_4736 (by decide)
theorem b4608_4800 : Nat.count Nat.Prime 16046959824+755965 ≤ Nat.count Nat.Prime 16064716800 :=
  join_positive_delta (a:=16046959824) (b:=16059187200) (c:=16064716800) (u:=520788) (v:=235177) (w:=755965) b4608_4736 b4736_4800 (by decide)
theorem b4800_4928 : Nat.count Nat.Prime 16064716800+490986 ≤ Nat.count Nat.Prime 16076267520 :=
  join_positive_delta (a:=16064716800) (b:=16070788610) (c:=16076267520) (u:=258059) (v:=232927) (w:=490986) b4800_4864 b4864_4928 (by decide)
theorem b4608_4928 : Nat.count Nat.Prime 16046959824+1246951 ≤ Nat.count Nat.Prime 16076267520 :=
  join_positive_delta (a:=16046959824) (b:=16064716800) (c:=16076267520) (u:=755965) (v:=490986) (w:=1246951) b4608_4800 b4800_4928 (by decide)
theorem b4224_4928 : Nat.count Nat.Prime 16012738560+2703872 ≤ Nat.count Nat.Prime 16076267520 :=
  join_positive_delta (a:=16012738560) (b:=16046959824) (c:=16076267520) (u:=1456921) (v:=1246951) (w:=2703872) b4224_4608 b4608_4928 (by decide)
theorem b4928_5056 : Nat.count Nat.Prime 16076267520+497183 ≤ Nat.count Nat.Prime 16087956074 :=
  join_positive_delta (a:=16076267520) (b:=16082367454) (c:=16087956074) (u:=259770) (v:=237413) (w:=497183) b4928_4992 b4992_5056 (by decide)
theorem b4928_5120 : Nat.count Nat.Prime 16076267520+757310 ≤ Nat.count Nat.Prime 16094066601 :=
  join_positive_delta (a:=16076267520) (b:=16087956074) (c:=16094066601) (u:=497183) (v:=260127) (w:=757310) b4928_5056 b5056_5120 (by decide)
theorem b5120_5248 : Nat.count Nat.Prime 16094066601+497538 ≤ Nat.count Nat.Prime 16105758720 :=
  join_positive_delta (a:=16094066601) (b:=16100106240) (c:=16105758720) (u:=257097) (v:=240441) (w:=497538) b5120_5184 b5184_5248 (by decide)
theorem b4928_5248 : Nat.count Nat.Prime 16076267520+1254848 ≤ Nat.count Nat.Prime 16105758720 :=
  join_positive_delta (a:=16076267520) (b:=16094066601) (c:=16105758720) (u:=757310) (v:=497538) (w:=1254848) b4928_5120 b5120_5248 (by decide)
theorem b5248_5376 : Nat.count Nat.Prime 16105758720+492227 ≤ Nat.count Nat.Prime 16117309440 :=
  join_positive_delta (a:=16105758720) (b:=16111595355) (c:=16117309440) (u:=249030) (v:=243197) (w:=492227) b5248_5312 b5312_5376 (by decide)
theorem b5248_5440 : Nat.count Nat.Prime 16105758720+727572 ≤ Nat.count Nat.Prime 16122839040 :=
  join_positive_delta (a:=16105758720) (b:=16117309440) (c:=16122839040) (u:=492227) (v:=235345) (w:=727572) b5248_5376 b5376_5440 (by decide)
theorem b5440_5558 : Nat.count Nat.Prime 16122839040+464989 ≤ Nat.count Nat.Prime 16133775360 :=
  join_positive_delta (a:=16122839040) (b:=16128860160) (c:=16133775360) (u:=256237) (v:=208752) (w:=464989) b5440_5504 b5504_5558 (by decide)
theorem b5248_5558 : Nat.count Nat.Prime 16105758720+1192561 ≤ Nat.count Nat.Prime 16133775360 :=
  join_positive_delta (a:=16105758720) (b:=16122839040) (c:=16133775360) (u:=727572) (v:=464989) (w:=1192561) b5248_5440 b5440_5558 (by decide)
theorem b4928_5558 : Nat.count Nat.Prime 16076267520+2447409 ≤ Nat.count Nat.Prime 16133775360 :=
  join_positive_delta (a:=16076267520) (b:=16105758720) (c:=16133775360) (u:=1254848) (v:=1192561) (w:=2447409) b4928_5248 b5248_5558 (by decide)
theorem b4224_5558 : Nat.count Nat.Prime 16012738560+5151281 ≤ Nat.count Nat.Prime 16133775360 :=
  join_positive_delta (a:=16012738560) (b:=16076267520) (c:=16133775360) (u:=2703872) (v:=2447409) (w:=5151281) b4224_4928 b4928_5558 (by decide)
theorem b2816_5558 : Nat.count Nat.Prime 15883345920+10657884 ≤ Nat.count Nat.Prime 16133775360 :=
  join_positive_delta (a:=15883345920) (b:=16012738560) (c:=16133775360) (u:=5506603) (v:=5151281) (w:=10657884) b2816_4224 b4224_5558 (by decide)
theorem b0_5558 : Nat.count Nat.Prime 15630458880+21427662 ≤ Nat.count Nat.Prime 16133775360 :=
  join_positive_delta (a:=15630458880) (b:=15883345920) (c:=16133775360) (u:=10769778) (v:=10657884) (w:=21427662) b0_2816 b2816_5558 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15630458880=697065115 := h0
theorem c5558 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16133775360=718492777 := h1
theorem c2816 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15883345920=707834893 :=
  positive_midpoint (a:=15630458880) (b:=15883345920) (c:=16133775360) (lo:=697065115) (mid:=707834893) (hi:=718492777) (u:=10769778) (v:=10657884) b0_2816 b2816_5558 (c0 h0 h1) (c5558 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15757516800=702476835 :=
  positive_midpoint (a:=15630458880) (b:=15757516800) (c:=15883345920) (lo:=697065115) (mid:=702476835) (hi:=707834893) (u:=5411720) (v:=5358058) b0_1408 b1408_2816 (c0 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15694571091=699796813 :=
  positive_midpoint (a:=15630458880) (b:=15694571091) (c:=15757516800) (lo:=697065115) (mid:=699796813) (hi:=702476835) (u:=2731698) (v:=2680022) b0_704 b704_1408 (c0 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15665725440=698567391 :=
  positive_midpoint (a:=15630458880) (b:=15665725440) (c:=15694571091) (lo:=697065115) (mid:=698567391) (hi:=699796813) (u:=1502276) (v:=1229422) b0_384 b384_704 (c0 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647419819=697787590 :=
  positive_midpoint (a:=15630458880) (b:=15647419819) (c:=15665725440) (lo:=697065115) (mid:=697787590) (hi:=698567391) (u:=722475) (v:=779801) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641763840=697546675 :=
  positive_midpoint (a:=15630458880) (b:=15641763840) (c:=15647419819) (lo:=697065115) (mid:=697546675) (hi:=697787590) (u:=481560) (v:=240915) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15635742720=697289875 :=
  positive_midpoint (a:=15630458880) (b:=15635742720) (c:=15641763840) (lo:=697065115) (mid:=697289875) (hi:=697546675) (u:=224760) (v:=256800) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15659581440=698305868 :=
  positive_midpoint (a:=15647419819) (b:=15659581440) (c:=15665725440) (lo:=697787590) (mid:=698305868) (hi:=698567391) (u:=518278) (v:=261523) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653396240=698042597 :=
  positive_midpoint (a:=15647419819) (b:=15653396240) (c:=15659581440) (lo:=697787590) (mid:=698042597) (hi:=698305868) (u:=255007) (v:=263271) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15683543040=699327259 :=
  positive_midpoint (a:=15665725440) (b:=15683543040) (c:=15694571091) (lo:=698567391) (mid:=699327259) (hi:=699796813) (u:=759868) (v:=469554) b384_576 b576_704 (c384 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15678013440=699091420 :=
  positive_midpoint (a:=15665725440) (b:=15678013440) (c:=15683543040) (lo:=698567391) (mid:=699091420) (hi:=699327259) (u:=524029) (v:=235839) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15671746560=698824301 :=
  positive_midpoint (a:=15665725440) (b:=15671746560) (c:=15678013440) (lo:=698567391) (mid:=698824301) (hi:=699091420) (u:=256910) (v:=267119) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15689072640=699562568 :=
  positive_midpoint (a:=15683543040) (b:=15689072640) (c:=15694571091) (lo:=699327259) (mid:=699562568) (hi:=699796813) (u:=235309) (v:=234245) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15729008640=701263562 :=
  positive_midpoint (a:=15694571091) (b:=15729008640) (c:=15757516800) (lo:=699796813) (mid:=701263562) (hi:=702476835) (u:=1466749) (v:=1213273) b704_1088 b1088_1408 (c704 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15712051200=700541231 :=
  positive_midpoint (a:=15694571091) (b:=15712051200) (c:=15729008640) (lo:=699796813) (mid:=700541231) (hi:=701263562) (u:=744418) (v:=722331) b704_896 b896_1088 (c704 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15706057984=700286251 :=
  positive_midpoint (a:=15694571091) (b:=15706057984) (c:=15712051200) (lo:=699796813) (mid:=700286251) (hi:=700541231) (u:=489438) (v:=254980) b704_832 b832_896 (c704 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15700500480=700049349 :=
  positive_midpoint (a:=15694571091) (b:=15700500480) (c:=15706057984) (lo:=699796813) (mid:=700049349) (hi:=700286251) (u:=252536) (v:=236902) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15723601920=701033409 :=
  positive_midpoint (a:=15712051200) (b:=15723601920) (c:=15729008640) (lo:=700541231) (mid:=701033409) (hi:=701263562) (u:=492178) (v:=230153) b896_1024 b1024_1088 (c896 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15717703680=700782106 :=
  positive_midpoint (a:=15712051200) (b:=15717703680) (c:=15723601920) (lo:=700541231) (mid:=700782106) (hi:=701033409) (u:=240875) (v:=251303) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15746211840=701995689 :=
  positive_midpoint (a:=15729008640) (b:=15746211840) (c:=15757516800) (lo:=701263562) (mid:=701995689) (hi:=702476835) (u:=732127) (v:=481146) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15740313600=701744660 :=
  positive_midpoint (a:=15729008640) (b:=15740313600) (c:=15746211840) (lo:=701263562) (mid:=701744660) (hi:=701995689) (u:=481098) (v:=251029) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15734972708=701517520 :=
  positive_midpoint (a:=15729008640) (b:=15734972708) (c:=15740313600) (lo:=701263562) (mid:=701517520) (hi:=701744660) (u:=253958) (v:=227140) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15751864320=702236146 :=
  positive_midpoint (a:=15746211840) (b:=15751864320) (c:=15757516800) (lo:=701995689) (mid:=702236146) (hi:=702476835) (u:=240457) (v:=240689) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15820554240=705161371 :=
  positive_midpoint (a:=15757516800) (b:=15820554240) (c:=15883345920) (lo:=702476835) (mid:=705161371) (hi:=707834893) (u:=2684536) (v:=2673522) b1408_2112 b2112_2816 (c1408 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15791554560=703926545 :=
  positive_midpoint (a:=15757516800) (b:=15791554560) (c:=15820554240) (lo:=702476835) (mid:=703926545) (hi:=705161371) (u:=1449710) (v:=1234826) b1408_1792 b1792_2112 (c1408 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15774288856=703191581 :=
  positive_midpoint (a:=15757516800) (b:=15774288856) (c:=15791554560) (lo:=702476835) (mid:=703191581) (hi:=703926545) (u:=714746) (v:=734964) b1408_1600 b1600_1792 (c1408 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15768468425=702943567 :=
  positive_midpoint (a:=15757516800) (b:=15768468425) (c:=15774288856) (lo:=702476835) (mid:=702943567) (hi:=703191581) (u:=466732) (v:=248014) b1408_1536 b1536_1600 (c1408 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15763169280=702717585 :=
  positive_midpoint (a:=15757516800) (b:=15763169280) (c:=15768468425) (lo:=702476835) (mid:=702717585) (hi:=702943567) (u:=240750) (v:=225982) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15786092138=703693541 :=
  positive_midpoint (a:=15774288856) (b:=15786092138) (c:=15791554560) (lo:=703191581) (mid:=703693541) (hi:=703926545) (u:=501960) (v:=233004) b1600_1728 b1728_1792 (c1600 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15780003840=703434394 :=
  positive_midpoint (a:=15774288856) (b:=15780003840) (c:=15786092138) (lo:=703191581) (mid:=703434394) (hi:=703693541) (u:=242813) (v:=259147) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15809372160=704685102 :=
  positive_midpoint (a:=15791554560) (b:=15809372160) (c:=15820554240) (lo:=703926545) (mid:=704685102) (hi:=705161371) (u:=758557) (v:=476269) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15803473920=704433777 :=
  positive_midpoint (a:=15791554560) (b:=15803473920) (c:=15809372160) (lo:=703926545) (mid:=704433777) (hi:=704685102) (u:=507232) (v:=251325) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15797763353=704190915 :=
  positive_midpoint (a:=15791554560) (b:=15797763353) (c:=15803473920) (lo:=703926545) (mid:=704190915) (hi:=704433777) (u:=264370) (v:=242862) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15814778880=704915336 :=
  positive_midpoint (a:=15809372160) (b:=15814778880) (c:=15820554240) (lo:=704685102) (mid:=704915336) (hi:=705161371) (u:=230234) (v:=246035) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15854714880=706615898 :=
  positive_midpoint (a:=15820554240) (b:=15854714880) (c:=15883345920) (lo:=705161371) (mid:=706615898) (hi:=707834893) (u:=1454527) (v:=1218995) b2112_2496 b2496_2816 (c2112 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15837020160=705862919 :=
  positive_midpoint (a:=15820554240) (b:=15837020160) (c:=15854714880) (lo:=705161371) (mid:=705862919) (hi:=706615898) (u:=701548) (v:=752979) b2112_2304 b2304_2496 (c2112 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15831727733=705637402 :=
  positive_midpoint (a:=15820554240) (b:=15831727733) (c:=15837020160) (lo:=705161371) (mid:=705637402) (hi:=705862919) (u:=476031) (v:=225517) b2112_2240 b2240_2304 (c2112 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15826115306=705398191 :=
  positive_midpoint (a:=15820554240) (b:=15826115306) (c:=15831727733) (lo:=705161371) (mid:=705398191) (hi:=705637402) (u:=236820) (v:=239211) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15848816640=706365233 :=
  positive_midpoint (a:=15837020160) (b:=15848816640) (c:=15854714880) (lo:=705862919) (mid:=706365233) (hi:=706615898) (u:=502314) (v:=250665) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15842795520=706108686 :=
  positive_midpoint (a:=15837020160) (b:=15842795520) (c:=15848816640) (lo:=705862919) (mid:=706108686) (hi:=706365233) (u:=245767) (v:=256547) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15872436404=707370226 :=
  positive_midpoint (a:=15854714880) (b:=15872436404) (c:=15883345920) (lo:=706615898) (mid:=707370226) (hi:=707834893) (u:=754328) (v:=464667) b2496_2688 b2688_2816 (c2496 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15866511360=707118141 :=
  positive_midpoint (a:=15854714880) (b:=15866511360) (c:=15872436404) (lo:=706615898) (mid:=707118141) (hi:=707370226) (u:=502243) (v:=252085) b2496_2624 b2624_2688 (c2496 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15860367360=706856694 :=
  positive_midpoint (a:=15854714880) (b:=15860367360) (c:=15866511360) (lo:=706615898) (mid:=706856694) (hi:=707118141) (u:=240796) (v:=261447) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15877939200=707604389 :=
  positive_midpoint (a:=15872436404) (b:=15877939200) (c:=15883345920) (lo:=707370226) (mid:=707604389) (hi:=707834893) (u:=234163) (v:=230504) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16012738560=713341496 :=
  positive_midpoint (a:=15883345920) (b:=16012738560) (c:=16133775360) (lo:=707834893) (mid:=713341496) (hi:=718492777) (u:=5506603) (v:=5151281) b2816_4224 b4224_5558 (c2816 h0 h1) (c5558 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15948103680=710591052 :=
  positive_midpoint (a:=15883345920) (b:=15948103680) (c:=16012738560) (lo:=707834893) (mid:=710591052) (hi:=713341496) (u:=2756159) (v:=2750444) b2816_3520 b3520_4224 (c2816 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15918858240=709345995 :=
  positive_midpoint (a:=15883345920) (b:=15918858240) (c:=15948103680) (lo:=707834893) (mid:=709345995) (hi:=710591052) (u:=1511102) (v:=1245057) b2816_3200 b3200_3520 (c2816 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15901360680=708601658 :=
  positive_midpoint (a:=15883345920) (b:=15901360680) (c:=15918858240) (lo:=707834893) (mid:=708601658) (hi:=709345995) (u:=766765) (v:=744337) b2816_3008 b3008_3200 (c2816 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15895395581=708347817 :=
  positive_midpoint (a:=15883345920) (b:=15895395581) (c:=15901360680) (lo:=707834893) (mid:=708347817) (hi:=708601658) (u:=512924) (v:=253841) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15889244160=708086056 :=
  positive_midpoint (a:=15883345920) (b:=15889244160) (c:=15895395581) (lo:=707834893) (mid:=708086056) (hi:=708347817) (u:=251163) (v:=261761) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15913205760=709105892 :=
  positive_midpoint (a:=15901360680) (b:=15913205760) (c:=15918858240) (lo:=708601658) (mid:=709105892) (hi:=709345995) (u:=504234) (v:=240103) b3008_3136 b3136_3200 (c3008 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15906816000=708833706 :=
  positive_midpoint (a:=15901360680) (b:=15906816000) (c:=15913205760) (lo:=708601658) (mid:=708833706) (hi:=709105892) (u:=232048) (v:=272186) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15936552960=710099288 :=
  positive_midpoint (a:=15918858240) (b:=15936552960) (c:=15948103680) (lo:=709345995) (mid:=710099288) (hi:=710591052) (u:=753293) (v:=491764) b3200_3392 b3392_3520 (c3200 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15930654720=709848095 :=
  positive_midpoint (a:=15918858240) (b:=15930654720) (c:=15936552960) (lo:=709345995) (mid:=709848095) (hi:=710099288) (u:=502100) (v:=251193) b3200_3328 b3328_3392 (c3200 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15924758701=709597390 :=
  positive_midpoint (a:=15918858240) (b:=15924758701) (c:=15930654720) (lo:=709345995) (mid:=709597390) (hi:=709848095) (u:=251395) (v:=250705) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15942451200=710350514 :=
  positive_midpoint (a:=15936552960) (b:=15942451200) (c:=15948103680) (lo:=710099288) (mid:=710350514) (hi:=710591052) (u:=251226) (v:=240538) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15983616000=712102843 :=
  positive_midpoint (a:=15948103680) (b:=15983616000) (c:=16012738560) (lo:=710591052) (mid:=712102843) (hi:=713341496) (u:=1511791) (v:=1238653) b3520_3904 b3904_4224 (c3520 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15965675520=711339030 :=
  positive_midpoint (a:=15948103680) (b:=15965675520) (c:=15983616000) (lo:=710591052) (mid:=711339030) (hi:=712102843) (u:=747978) (v:=763813) b3520_3712 b3712_3904 (c3520 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15959285760=711067102 :=
  positive_midpoint (a:=15948103680) (b:=15959285760) (c:=15965675520) (lo:=710591052) (mid:=711067102) (hi:=711339030) (u:=476050) (v:=271928) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15954128690=710847627 :=
  positive_midpoint (a:=15948103680) (b:=15954128690) (c:=15959285760) (lo:=710591052) (mid:=710847627) (hi:=711067102) (u:=256575) (v:=219475) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15977594880=711846910 :=
  positive_midpoint (a:=15965675520) (b:=15977594880) (c:=15983616000) (lo:=711339030) (mid:=711846910) (hi:=712102843) (u:=507880) (v:=255933) b3712_3840 b3840_3904 (c3712 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15971557850=711589813 :=
  positive_midpoint (a:=15965675520) (b:=15971557850) (c:=15977594880) (lo:=711339030) (mid:=711589813) (hi:=711846910) (u:=250783) (v:=257097) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001064960=712845063 :=
  positive_midpoint (a:=15983616000) (b:=16001064960) (c:=16012738560) (lo:=712102843) (mid:=712845063) (hi:=713341496) (u:=742220) (v:=496433) b3904_4096 b4096_4224 (c3904 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15995367742=712602353 :=
  positive_midpoint (a:=15983616000) (b:=15995367742) (c:=16001064960) (lo:=712102843) (mid:=712602353) (hi:=712845063) (u:=499510) (v:=242710) b3904_4032 b4032_4096 (c3904 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15989536448=712354472 :=
  positive_midpoint (a:=15983616000) (b:=15989536448) (c:=15995367742) (lo:=712102843) (mid:=712354472) (hi:=712602353) (u:=251629) (v:=247881) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006991855=713097267 :=
  positive_midpoint (a:=16001064960) (b:=16006991855) (c:=16012738560) (lo:=712845063) (mid:=713097267) (hi:=713341496) (u:=252204) (v:=244229) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16076267520=716045368 :=
  positive_midpoint (a:=16012738560) (b:=16076267520) (c:=16133775360) (lo:=713341496) (mid:=716045368) (hi:=718492777) (u:=2703872) (v:=2447409) b4224_4928 b4928_5558 (c4224 h0 h1) (c5558 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16046959824=714798417 :=
  positive_midpoint (a:=16012738560) (b:=16046959824) (c:=16076267520) (lo:=713341496) (mid:=714798417) (hi:=716045368) (u:=1456921) (v:=1246951) b4224_4608 b4608_4928 (c4224 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16029573120=714058110 :=
  positive_midpoint (a:=16012738560) (b:=16029573120) (c:=16046959824) (lo:=713341496) (mid:=714058110) (hi:=714798417) (u:=716614) (v:=740307) b4224_4416 b4416_4608 (c4224 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16024166400=713828108 :=
  positive_midpoint (a:=16012738560) (b:=16024166400) (c:=16029573120) (lo:=713341496) (mid:=713828108) (hi:=714058110) (u:=486612) (v:=230002) b4224_4352 b4352_4416 (c4224 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16018530236=713587923 :=
  positive_midpoint (a:=16012738560) (b:=16018530236) (c:=16024166400) (lo:=713341496) (mid:=713587923) (hi:=713828108) (u:=246427) (v:=240185) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16041246720=714554950 :=
  positive_midpoint (a:=16029573120) (b:=16041246720) (c:=16046959824) (lo:=714058110) (mid:=714554950) (hi:=714798417) (u:=496840) (v:=243467) b4416_4544 b4544_4608 (c4416 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16035102720=714293836 :=
  positive_midpoint (a:=16029573120) (b:=16035102720) (c:=16041246720) (lo:=714058110) (mid:=714293836) (hi:=714554950) (u:=235726) (v:=261114) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16064716800=715554382 :=
  positive_midpoint (a:=16046959824) (b:=16064716800) (c:=16076267520) (lo:=714798417) (mid:=715554382) (hi:=716045368) (u:=755965) (v:=490986) b4608_4800 b4800_4928 (c4608 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16059187200=715319205 :=
  positive_midpoint (a:=16046959824) (b:=16059187200) (c:=16064716800) (lo:=714798417) (mid:=715319205) (hi:=715554382) (u:=520788) (v:=235177) b4608_4736 b4736_4800 (c4608 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16053043200=715057325 :=
  positive_midpoint (a:=16046959824) (b:=16053043200) (c:=16059187200) (lo:=714798417) (mid:=715057325) (hi:=715319205) (u:=258908) (v:=261880) b4608_4672 b4672_4736 (c4608 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16070788610=715812441 :=
  positive_midpoint (a:=16064716800) (b:=16070788610) (c:=16076267520) (lo:=715554382) (mid:=715812441) (hi:=716045368) (u:=258059) (v:=232927) b4800_4864 b4864_4928 (c4800 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c5248 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16105758720=717300216 :=
  positive_midpoint (a:=16076267520) (b:=16105758720) (c:=16133775360) (lo:=716045368) (mid:=717300216) (hi:=718492777) (u:=1254848) (v:=1192561) b4928_5248 b5248_5558 (c4928 h0 h1) (c5558 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16094066601=716802678 :=
  positive_midpoint (a:=16076267520) (b:=16094066601) (c:=16105758720) (lo:=716045368) (mid:=716802678) (hi:=717300216) (u:=757310) (v:=497538) b4928_5120 b5120_5248 (c4928 h0 h1) (c5248 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16087956074=716542551 :=
  positive_midpoint (a:=16076267520) (b:=16087956074) (c:=16094066601) (lo:=716045368) (mid:=716542551) (hi:=716802678) (u:=497183) (v:=260127) b4928_5056 b5056_5120 (c4928 h0 h1) (c5120 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16082367454=716305138 :=
  positive_midpoint (a:=16076267520) (b:=16082367454) (c:=16087956074) (lo:=716045368) (mid:=716305138) (hi:=716542551) (u:=259770) (v:=237413) b4928_4992 b4992_5056 (c4928 h0 h1) (c5056 h0 h1) (by decide) (by decide)
theorem c5184 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16100106240=717059775 :=
  positive_midpoint (a:=16094066601) (b:=16100106240) (c:=16105758720) (lo:=716802678) (mid:=717059775) (hi:=717300216) (u:=257097) (v:=240441) b5120_5184 b5184_5248 (c5120 h0 h1) (c5248 h0 h1) (by decide) (by decide)
theorem c5440 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16122839040=718027788 :=
  positive_midpoint (a:=16105758720) (b:=16122839040) (c:=16133775360) (lo:=717300216) (mid:=718027788) (hi:=718492777) (u:=727572) (v:=464989) b5248_5440 b5440_5558 (c5248 h0 h1) (c5558 h0 h1) (by decide) (by decide)
theorem c5376 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16117309440=717792443 :=
  positive_midpoint (a:=16105758720) (b:=16117309440) (c:=16122839040) (lo:=717300216) (mid:=717792443) (hi:=718027788) (u:=492227) (v:=235345) b5248_5376 b5376_5440 (c5248 h0 h1) (c5440 h0 h1) (by decide) (by decide)
theorem c5312 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16111595355=717549246 :=
  positive_midpoint (a:=16105758720) (b:=16111595355) (c:=16117309440) (lo:=717300216) (mid:=717549246) (hi:=717792443) (u:=249030) (v:=243197) b5248_5312 b5312_5376 (c5248 h0 h1) (c5376 h0 h1) (by decide) (by decide)
theorem c5504 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16128860160=718284025 :=
  positive_midpoint (a:=16122839040) (b:=16128860160) (c:=16133775360) (lo:=718027788) (mid:=718284025) (hi:=718492777) (u:=256237) (v:=208752) b5440_5504 b5504_5558 (c5440 h0 h1) (c5558 h0 h1) (by decide) (by decide)
end ConfirmedCensus15630458880To16133775360
