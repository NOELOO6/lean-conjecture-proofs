module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32743219200To33246535680Bounds0
import ConfirmedCensus32743219200To33246535680Bounds1
import ConfirmedCensus32743219200To33246535680Bounds10
import ConfirmedCensus32743219200To33246535680Bounds11
import ConfirmedCensus32743219200To33246535680Bounds12
import ConfirmedCensus32743219200To33246535680Bounds13
import ConfirmedCensus32743219200To33246535680Bounds14
import ConfirmedCensus32743219200To33246535680Bounds15
import ConfirmedCensus32743219200To33246535680Bounds16
import ConfirmedCensus32743219200To33246535680Bounds17
import ConfirmedCensus32743219200To33246535680Bounds18
import ConfirmedCensus32743219200To33246535680Bounds19
import ConfirmedCensus32743219200To33246535680Bounds2
import ConfirmedCensus32743219200To33246535680Bounds20
import ConfirmedCensus32743219200To33246535680Bounds21
import ConfirmedCensus32743219200To33246535680Bounds22
import ConfirmedCensus32743219200To33246535680Bounds23
import ConfirmedCensus32743219200To33246535680Bounds24
import ConfirmedCensus32743219200To33246535680Bounds25
import ConfirmedCensus32743219200To33246535680Bounds26
import ConfirmedCensus32743219200To33246535680Bounds27
import ConfirmedCensus32743219200To33246535680Bounds28
import ConfirmedCensus32743219200To33246535680Bounds29
import ConfirmedCensus32743219200To33246535680Bounds3
import ConfirmedCensus32743219200To33246535680Bounds30
import ConfirmedCensus32743219200To33246535680Bounds31
import ConfirmedCensus32743219200To33246535680Bounds32
import ConfirmedCensus32743219200To33246535680Bounds33
import ConfirmedCensus32743219200To33246535680Bounds34
import ConfirmedCensus32743219200To33246535680Bounds35
import ConfirmedCensus32743219200To33246535680Bounds36
import ConfirmedCensus32743219200To33246535680Bounds37
import ConfirmedCensus32743219200To33246535680Bounds38
import ConfirmedCensus32743219200To33246535680Bounds39
import ConfirmedCensus32743219200To33246535680Bounds4
import ConfirmedCensus32743219200To33246535680Bounds40
import ConfirmedCensus32743219200To33246535680Bounds41
import ConfirmedCensus32743219200To33246535680Bounds42
import ConfirmedCensus32743219200To33246535680Bounds43
import ConfirmedCensus32743219200To33246535680Bounds44
import ConfirmedCensus32743219200To33246535680Bounds45
import ConfirmedCensus32743219200To33246535680Bounds46
import ConfirmedCensus32743219200To33246535680Bounds47
import ConfirmedCensus32743219200To33246535680Bounds48
import ConfirmedCensus32743219200To33246535680Bounds49
import ConfirmedCensus32743219200To33246535680Bounds5
import ConfirmedCensus32743219200To33246535680Bounds50
import ConfirmedCensus32743219200To33246535680Bounds51
import ConfirmedCensus32743219200To33246535680Bounds52
import ConfirmedCensus32743219200To33246535680Bounds53
import ConfirmedCensus32743219200To33246535680Bounds54
import ConfirmedCensus32743219200To33246535680Bounds55
import ConfirmedCensus32743219200To33246535680Bounds56
import ConfirmedCensus32743219200To33246535680Bounds57
import ConfirmedCensus32743219200To33246535680Bounds58
import ConfirmedCensus32743219200To33246535680Bounds59
import ConfirmedCensus32743219200To33246535680Bounds6
import ConfirmedCensus32743219200To33246535680Bounds60
import ConfirmedCensus32743219200To33246535680Bounds61
import ConfirmedCensus32743219200To33246535680Bounds62
import ConfirmedCensus32743219200To33246535680Bounds63
import ConfirmedCensus32743219200To33246535680Bounds64
import ConfirmedCensus32743219200To33246535680Bounds65
import ConfirmedCensus32743219200To33246535680Bounds66
import ConfirmedCensus32743219200To33246535680Bounds67
import ConfirmedCensus32743219200To33246535680Bounds68
import ConfirmedCensus32743219200To33246535680Bounds69
import ConfirmedCensus32743219200To33246535680Bounds7
import ConfirmedCensus32743219200To33246535680Bounds8
import ConfirmedCensus32743219200To33246535680Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32743219200To33246535680
theorem b0_128 : Nat.count Nat.Prime 32743219200+599774 ≤ Nat.count Nat.Prime 32757719040 :=
  join_positive_delta (a:=32743219200) (b:=32750346240) (c:=32757719040) (u:=294453) (v:=305321) (w:=599774) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 32743219200+894223 ≤ Nat.count Nat.Prime 32764846080 :=
  join_positive_delta (a:=32743219200) (b:=32757719040) (c:=32764846080) (u:=599774) (v:=294449) (w:=894223) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 32764846080+603902 ≤ Nat.count Nat.Prime 32779469563 :=
  join_positive_delta (a:=32764846080) (b:=32772464640) (c:=32779469563) (u:=314168) (v:=289734) (w:=603902) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 32743219200+1498125 ≤ Nat.count Nat.Prime 32779469563 :=
  join_positive_delta (a:=32743219200) (b:=32764846080) (c:=32779469563) (u:=894223) (v:=603902) (w:=1498125) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 32779469563+589191 ≤ Nat.count Nat.Prime 32793722880 :=
  join_positive_delta (a:=32779469563) (b:=32786595840) (c:=32793722880) (u:=294807) (v:=294384) (w:=589191) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 32793722880+583332 ≤ Nat.count Nat.Prime 32807854080 :=
  join_positive_delta (a:=32793722880) (b:=32800727040) (c:=32807854080) (u:=289057) (v:=294275) (w:=583332) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 32779469563+1172523 ≤ Nat.count Nat.Prime 32807854080 :=
  join_positive_delta (a:=32779469563) (b:=32793722880) (c:=32807854080) (u:=589191) (v:=583332) (w:=1172523) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 32743219200+2670648 ≤ Nat.count Nat.Prime 32807854080 :=
  join_positive_delta (a:=32743219200) (b:=32779469563) (c:=32807854080) (u:=1498125) (v:=1172523) (w:=2670648) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 32807854080+594146 ≤ Nat.count Nat.Prime 32822231040 :=
  join_positive_delta (a:=32807854080) (b:=32814966250) (c:=32822231040) (u:=293937) (v:=300209) (w:=594146) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 32807854080+893302 ≤ Nat.count Nat.Prime 32829480960 :=
  join_positive_delta (a:=32807854080) (b:=32822231040) (c:=32829480960) (u:=594146) (v:=299156) (w:=893302) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 32829480960+583204 ≤ Nat.count Nat.Prime 32843612160 :=
  join_positive_delta (a:=32829480960) (b:=32836730880) (c:=32843612160) (u:=299293) (v:=283911) (w:=583204) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 32807854080+1476506 ≤ Nat.count Nat.Prime 32843612160 :=
  join_positive_delta (a:=32807854080) (b:=32829480960) (c:=32843612160) (u:=893302) (v:=583204) (w:=1476506) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 32843612160+583679 ≤ Nat.count Nat.Prime 32857743360 :=
  join_positive_delta (a:=32843612160) (b:=32850616320) (c:=32857743360) (u:=289385) (v:=294294) (w:=583679) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 32857743360+604657 ≤ Nat.count Nat.Prime 32872366080 :=
  join_positive_delta (a:=32857743360) (b:=32865116160) (c:=32872366080) (u:=304431) (v:=300226) (w:=604657) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 32843612160+1188336 ≤ Nat.count Nat.Prime 32872366080 :=
  join_positive_delta (a:=32843612160) (b:=32857743360) (c:=32872366080) (u:=583679) (v:=604657) (w:=1188336) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 32807854080+2664842 ≤ Nat.count Nat.Prime 32872366080 :=
  join_positive_delta (a:=32807854080) (b:=32843612160) (c:=32872366080) (u:=1476506) (v:=1188336) (w:=2664842) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 32743219200+5335490 ≤ Nat.count Nat.Prime 32872366080 :=
  join_positive_delta (a:=32743219200) (b:=32807854080) (c:=32872366080) (u:=2670648) (v:=2664842) (w:=5335490) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 32872366080+603601 ≤ Nat.count Nat.Prime 32886988800 :=
  join_positive_delta (a:=32872366080) (b:=32879616000) (c:=32886988800) (u:=299394) (v:=304207) (w:=603601) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 32872366080+883160 ≤ Nat.count Nat.Prime 32893763014 :=
  join_positive_delta (a:=32872366080) (b:=32886988800) (c:=32893763014) (u:=603601) (v:=279559) (w:=883160) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 32893763014+608636 ≤ Nat.count Nat.Prime 32908492800 :=
  join_positive_delta (a:=32893763014) (b:=32901242880) (c:=32908492800) (u:=309141) (v:=299495) (w:=608636) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 32872366080+1491796 ≤ Nat.count Nat.Prime 32908492800 :=
  join_positive_delta (a:=32872366080) (b:=32893763014) (c:=32908492800) (u:=883160) (v:=608636) (w:=1491796) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 32908492800+603023 ≤ Nat.count Nat.Prime 32923115520 :=
  join_positive_delta (a:=32908492800) (b:=32915742720) (c:=32923115520) (u:=298954) (v:=304069) (w:=603023) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 32923115520+578136 ≤ Nat.count Nat.Prime 32937123840 :=
  join_positive_delta (a:=32923115520) (b:=32929996800) (c:=32937123840) (u:=283925) (v:=294211) (w:=578136) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 32908492800+1181159 ≤ Nat.count Nat.Prime 32937123840 :=
  join_positive_delta (a:=32908492800) (b:=32923115520) (c:=32937123840) (u:=603023) (v:=578136) (w:=1181159) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 32872366080+2672955 ≤ Nat.count Nat.Prime 32937123840 :=
  join_positive_delta (a:=32872366080) (b:=32908492800) (c:=32937123840) (u:=1491796) (v:=1181159) (w:=2672955) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 32937123840+589252 ≤ Nat.count Nat.Prime 32951377920 :=
  join_positive_delta (a:=32937123840) (b:=32944128000) (c:=32951377920) (u:=289726) (v:=299526) (w:=589252) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 32951377920+589639 ≤ Nat.count Nat.Prime 32965632000 :=
  join_positive_delta (a:=32951377920) (b:=32958627840) (c:=32965632000) (u:=299753) (v:=289886) (w:=589639) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 32937123840+1178891 ≤ Nat.count Nat.Prime 32965632000 :=
  join_positive_delta (a:=32937123840) (b:=32951377920) (c:=32965632000) (u:=589252) (v:=589639) (w:=1178891) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 32965632000+588251 ≤ Nat.count Nat.Prime 32979886080 :=
  join_positive_delta (a:=32965632000) (b:=32972504229) (c:=32979886080) (u:=283658) (v:=304593) (w:=588251) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 32979886080+604039 ≤ Nat.count Nat.Prime 32994508800 :=
  join_positive_delta (a:=32979886080) (b:=32987381760) (c:=32994508800) (u:=309504) (v:=294535) (w:=604039) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 32965632000+1192290 ≤ Nat.count Nat.Prime 32994508800 :=
  join_positive_delta (a:=32965632000) (b:=32979886080) (c:=32994508800) (u:=588251) (v:=604039) (w:=1192290) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 32937123840+2371181 ≤ Nat.count Nat.Prime 32994508800 :=
  join_positive_delta (a:=32937123840) (b:=32965632000) (c:=32994508800) (u:=1178891) (v:=1192290) (w:=2371181) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 32872366080+5044136 ≤ Nat.count Nat.Prime 32994508800 :=
  join_positive_delta (a:=32872366080) (b:=32937123840) (c:=32994508800) (u:=2672955) (v:=2371181) (w:=5044136) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 32743219200+10379626 ≤ Nat.count Nat.Prime 32994508800 :=
  join_positive_delta (a:=32743219200) (b:=32872366080) (c:=32994508800) (u:=5335490) (v:=5044136) (w:=10379626) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 32994508800+573172 ≤ Nat.count Nat.Prime 33008394240 :=
  join_positive_delta (a:=32994508800) (b:=33001758720) (c:=33008394240) (u:=298982) (v:=274190) (w:=573172) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 32994508800+868100 ≤ Nat.count Nat.Prime 33015521280 :=
  join_positive_delta (a:=32994508800) (b:=33008394240) (c:=33015521280) (u:=573172) (v:=294928) (w:=868100) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 33015521280+588152 ≤ Nat.count Nat.Prime 33029775360 :=
  join_positive_delta (a:=33015521280) (b:=33022525440) (c:=33029775360) (u:=288901) (v:=299251) (w:=588152) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 32994508800+1456252 ≤ Nat.count Nat.Prime 33029775360 :=
  join_positive_delta (a:=32994508800) (b:=33015521280) (c:=33029775360) (u:=868100) (v:=588152) (w:=1456252) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 33029775360+613558 ≤ Nat.count Nat.Prime 33044643840 :=
  join_positive_delta (a:=33029775360) (b:=33037271040) (c:=33044643840) (u:=309322) (v:=304236) (w:=613558) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 33044643840+588158 ≤ Nat.count Nat.Prime 33058897920 :=
  join_positive_delta (a:=33044643840) (b:=33051402240) (c:=33058897920) (u:=278933) (v:=309225) (w:=588158) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 33029775360+1201716 ≤ Nat.count Nat.Prime 33058897920 :=
  join_positive_delta (a:=33029775360) (b:=33044643840) (c:=33058897920) (u:=613558) (v:=588158) (w:=1201716) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 32994508800+2657968 ≤ Nat.count Nat.Prime 33058897920 :=
  join_positive_delta (a:=32994508800) (b:=33029775360) (c:=33058897920) (u:=1456252) (v:=1201716) (w:=2657968) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 33058897920+614074 ≤ Nat.count Nat.Prime 33073766400 :=
  join_positive_delta (a:=33058897920) (b:=33066270720) (c:=33073766400) (u:=304414) (v:=309660) (w:=614074) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 33058897920+918673 ≤ Nat.count Nat.Prime 33081139200 :=
  join_positive_delta (a:=33058897920) (b:=33073766400) (c:=33081139200) (u:=614074) (v:=304599) (w:=918673) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 33081139200+588638 ≤ Nat.count Nat.Prime 33095393280 :=
  join_positive_delta (a:=33081139200) (b:=33088369108) (c:=33095393280) (u:=298632) (v:=290006) (w:=588638) b3008_3072 b3072_3136 (by decide)
theorem b2816_3136 : Nat.count Nat.Prime 33058897920+1507311 ≤ Nat.count Nat.Prime 33095393280 :=
  join_positive_delta (a:=33058897920) (b:=33081139200) (c:=33095393280) (u:=918673) (v:=588638) (w:=1507311) b2816_3008 b3008_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 33095393280+628837 ≤ Nat.count Nat.Prime 33110630400 :=
  join_positive_delta (a:=33095393280) (b:=33102888960) (c:=33110630400) (u:=309096) (v:=319741) (w:=628837) b3136_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 33110630400+578113 ≤ Nat.count Nat.Prime 33124638720 :=
  join_positive_delta (a:=33110630400) (b:=33117757440) (c:=33124638720) (u:=294214) (v:=283899) (w:=578113) b3264_3328 b3328_3392 (by decide)
theorem b3136_3392 : Nat.count Nat.Prime 33095393280+1206950 ≤ Nat.count Nat.Prime 33124638720 :=
  join_positive_delta (a:=33095393280) (b:=33110630400) (c:=33124638720) (u:=628837) (v:=578113) (w:=1206950) b3136_3264 b3264_3392 (by decide)
theorem b2816_3392 : Nat.count Nat.Prime 33058897920+2714261 ≤ Nat.count Nat.Prime 33124638720 :=
  join_positive_delta (a:=33058897920) (b:=33095393280) (c:=33124638720) (u:=1507311) (v:=1206950) (w:=2714261) b2816_3136 b3136_3392 (by decide)
theorem b2240_3392 : Nat.count Nat.Prime 32994508800+5372229 ≤ Nat.count Nat.Prime 33124638720 :=
  join_positive_delta (a:=32994508800) (b:=33058897920) (c:=33124638720) (u:=2657968) (v:=2714261) (w:=5372229) b2240_2816 b2816_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 33124638720+603731 ≤ Nat.count Nat.Prime 33139261440 :=
  join_positive_delta (a:=33124638720) (b:=33131888640) (c:=33139261440) (u:=299891) (v:=303840) (w:=603731) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 33124638720+903165 ≤ Nat.count Nat.Prime 33146511360 :=
  join_positive_delta (a:=33124638720) (b:=33139261440) (c:=33146511360) (u:=603731) (v:=299434) (w:=903165) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 33146511360+582775 ≤ Nat.count Nat.Prime 33160642560 :=
  join_positive_delta (a:=33146511360) (b:=33153530686) (c:=33160642560) (u:=289505) (v:=293270) (w:=582775) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 33124638720+1485940 ≤ Nat.count Nat.Prime 33160642560 :=
  join_positive_delta (a:=33124638720) (b:=33146511360) (c:=33160642560) (u:=903165) (v:=582775) (w:=1485940) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 33160642560+604004 ≤ Nat.count Nat.Prime 33175265280 :=
  join_positive_delta (a:=33160642560) (b:=33168261120) (c:=33175265280) (u:=314579) (v:=289425) (w:=604004) b3712_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 33175265280+588275 ≤ Nat.count Nat.Prime 33189519360 :=
  join_positive_delta (a:=33175265280) (b:=33182515200) (c:=33189519360) (u:=298913) (v:=289362) (w:=588275) b3840_3904 b3904_3968 (by decide)
theorem b3712_3968 : Nat.count Nat.Prime 33160642560+1192279 ≤ Nat.count Nat.Prime 33189519360 :=
  join_positive_delta (a:=33160642560) (b:=33175265280) (c:=33189519360) (u:=604004) (v:=588275) (w:=1192279) b3712_3840 b3840_3968 (by decide)
theorem b3392_3968 : Nat.count Nat.Prime 33124638720+2678219 ≤ Nat.count Nat.Prime 33189519360 :=
  join_positive_delta (a:=33124638720) (b:=33160642560) (c:=33189519360) (u:=1485940) (v:=1192279) (w:=2678219) b3392_3712 b3712_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 33189519360+598523 ≤ Nat.count Nat.Prime 33204019200 :=
  join_positive_delta (a:=33189519360) (b:=33196769280) (c:=33204019200) (u:=299239) (v:=299284) (w:=598523) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 33204019200+599178 ≤ Nat.count Nat.Prime 33218519040 :=
  join_positive_delta (a:=33204019200) (b:=33211269120) (c:=33218519040) (u:=299933) (v:=299245) (w:=599178) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 33189519360+1197701 ≤ Nat.count Nat.Prime 33218519040 :=
  join_positive_delta (a:=33189519360) (b:=33204019200) (c:=33218519040) (u:=598523) (v:=599178) (w:=1197701) b3968_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 33218519040+598265 ≤ Nat.count Nat.Prime 33233018880 :=
  join_positive_delta (a:=33218519040) (b:=33225768960) (c:=33233018880) (u:=298871) (v:=299394) (w:=598265) b4224_4288 b4288_4352 (by decide)
theorem b4352_4473 : Nat.count Nat.Prime 33233018880+557590 ≤ Nat.count Nat.Prime 33246535680 :=
  join_positive_delta (a:=33233018880) (b:=33240145920) (c:=33246535680) (u:=294180) (v:=263410) (w:=557590) b4352_4416 b4416_4473 (by decide)
theorem b4224_4473 : Nat.count Nat.Prime 33218519040+1155855 ≤ Nat.count Nat.Prime 33246535680 :=
  join_positive_delta (a:=33218519040) (b:=33233018880) (c:=33246535680) (u:=598265) (v:=557590) (w:=1155855) b4224_4352 b4352_4473 (by decide)
theorem b3968_4473 : Nat.count Nat.Prime 33189519360+2353556 ≤ Nat.count Nat.Prime 33246535680 :=
  join_positive_delta (a:=33189519360) (b:=33218519040) (c:=33246535680) (u:=1197701) (v:=1155855) (w:=2353556) b3968_4224 b4224_4473 (by decide)
theorem b3392_4473 : Nat.count Nat.Prime 33124638720+5031775 ≤ Nat.count Nat.Prime 33246535680 :=
  join_positive_delta (a:=33124638720) (b:=33189519360) (c:=33246535680) (u:=2678219) (v:=2353556) (w:=5031775) b3392_3968 b3968_4473 (by decide)
theorem b2240_4473 : Nat.count Nat.Prime 32994508800+10404004 ≤ Nat.count Nat.Prime 33246535680 :=
  join_positive_delta (a:=32994508800) (b:=33124638720) (c:=33246535680) (u:=5372229) (v:=5031775) (w:=10404004) b2240_3392 b3392_4473 (by decide)
theorem b0_4473 : Nat.count Nat.Prime 32743219200+20783630 ≤ Nat.count Nat.Prime 33246535680 :=
  join_positive_delta (a:=32743219200) (b:=32994508800) (c:=33246535680) (u:=10379626) (v:=10404004) (w:=20783630) b0_2240 b2240_4473 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32743219200=1413509260 := h0
theorem c4473 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33246535680=1434292890 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32994508800=1423888886 :=
  positive_midpoint (a:=32743219200) (b:=32994508800) (c:=33246535680) (lo:=1413509260) (mid:=1423888886) (hi:=1434292890) (u:=10379626) (v:=10404004) b0_2240 b2240_4473 (c0 h0 h1) (c4473 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32872366080=1418844750 :=
  positive_midpoint (a:=32743219200) (b:=32872366080) (c:=32994508800) (lo:=1413509260) (mid:=1418844750) (hi:=1423888886) (u:=5335490) (v:=5044136) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32807854080=1416179908 :=
  positive_midpoint (a:=32743219200) (b:=32807854080) (c:=32872366080) (lo:=1413509260) (mid:=1416179908) (hi:=1418844750) (u:=2670648) (v:=2664842) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32779469563=1415007385 :=
  positive_midpoint (a:=32743219200) (b:=32779469563) (c:=32807854080) (lo:=1413509260) (mid:=1415007385) (hi:=1416179908) (u:=1498125) (v:=1172523) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764846080=1414403483 :=
  positive_midpoint (a:=32743219200) (b:=32764846080) (c:=32779469563) (lo:=1413509260) (mid:=1414403483) (hi:=1415007385) (u:=894223) (v:=603902) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32757719040=1414109034 :=
  positive_midpoint (a:=32743219200) (b:=32757719040) (c:=32764846080) (lo:=1413509260) (mid:=1414109034) (hi:=1414403483) (u:=599774) (v:=294449) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32750346240=1413803713 :=
  positive_midpoint (a:=32743219200) (b:=32750346240) (c:=32757719040) (lo:=1413509260) (mid:=1413803713) (hi:=1414109034) (u:=294453) (v:=305321) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32772464640=1414717651 :=
  positive_midpoint (a:=32764846080) (b:=32772464640) (c:=32779469563) (lo:=1414403483) (mid:=1414717651) (hi:=1415007385) (u:=314168) (v:=289734) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32793722880=1415596576 :=
  positive_midpoint (a:=32779469563) (b:=32793722880) (c:=32807854080) (lo:=1415007385) (mid:=1415596576) (hi:=1416179908) (u:=589191) (v:=583332) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32786595840=1415302192 :=
  positive_midpoint (a:=32779469563) (b:=32786595840) (c:=32793722880) (lo:=1415007385) (mid:=1415302192) (hi:=1415596576) (u:=294807) (v:=294384) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32800727040=1415885633 :=
  positive_midpoint (a:=32793722880) (b:=32800727040) (c:=32807854080) (lo:=1415596576) (mid:=1415885633) (hi:=1416179908) (u:=289057) (v:=294275) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32843612160=1417656414 :=
  positive_midpoint (a:=32807854080) (b:=32843612160) (c:=32872366080) (lo:=1416179908) (mid:=1417656414) (hi:=1418844750) (u:=1476506) (v:=1188336) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32829480960=1417073210 :=
  positive_midpoint (a:=32807854080) (b:=32829480960) (c:=32843612160) (lo:=1416179908) (mid:=1417073210) (hi:=1417656414) (u:=893302) (v:=583204) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32822231040=1416774054 :=
  positive_midpoint (a:=32807854080) (b:=32822231040) (c:=32829480960) (lo:=1416179908) (mid:=1416774054) (hi:=1417073210) (u:=594146) (v:=299156) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32814966250=1416473845 :=
  positive_midpoint (a:=32807854080) (b:=32814966250) (c:=32822231040) (lo:=1416179908) (mid:=1416473845) (hi:=1416774054) (u:=293937) (v:=300209) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32836730880=1417372503 :=
  positive_midpoint (a:=32829480960) (b:=32836730880) (c:=32843612160) (lo:=1417073210) (mid:=1417372503) (hi:=1417656414) (u:=299293) (v:=283911) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32857743360=1418240093 :=
  positive_midpoint (a:=32843612160) (b:=32857743360) (c:=32872366080) (lo:=1417656414) (mid:=1418240093) (hi:=1418844750) (u:=583679) (v:=604657) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32850616320=1417945799 :=
  positive_midpoint (a:=32843612160) (b:=32850616320) (c:=32857743360) (lo:=1417656414) (mid:=1417945799) (hi:=1418240093) (u:=289385) (v:=294294) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32865116160=1418544524 :=
  positive_midpoint (a:=32857743360) (b:=32865116160) (c:=32872366080) (lo:=1418240093) (mid:=1418544524) (hi:=1418844750) (u:=304431) (v:=300226) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32937123840=1421517705 :=
  positive_midpoint (a:=32872366080) (b:=32937123840) (c:=32994508800) (lo:=1418844750) (mid:=1421517705) (hi:=1423888886) (u:=2672955) (v:=2371181) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32908492800=1420336546 :=
  positive_midpoint (a:=32872366080) (b:=32908492800) (c:=32937123840) (lo:=1418844750) (mid:=1420336546) (hi:=1421517705) (u:=1491796) (v:=1181159) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32893763014=1419727910 :=
  positive_midpoint (a:=32872366080) (b:=32893763014) (c:=32908492800) (lo:=1418844750) (mid:=1419727910) (hi:=1420336546) (u:=883160) (v:=608636) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32886988800=1419448351 :=
  positive_midpoint (a:=32872366080) (b:=32886988800) (c:=32893763014) (lo:=1418844750) (mid:=1419448351) (hi:=1419727910) (u:=603601) (v:=279559) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32879616000=1419144144 :=
  positive_midpoint (a:=32872366080) (b:=32879616000) (c:=32886988800) (lo:=1418844750) (mid:=1419144144) (hi:=1419448351) (u:=299394) (v:=304207) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32901242880=1420037051 :=
  positive_midpoint (a:=32893763014) (b:=32901242880) (c:=32908492800) (lo:=1419727910) (mid:=1420037051) (hi:=1420336546) (u:=309141) (v:=299495) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32923115520=1420939569 :=
  positive_midpoint (a:=32908492800) (b:=32923115520) (c:=32937123840) (lo:=1420336546) (mid:=1420939569) (hi:=1421517705) (u:=603023) (v:=578136) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32915742720=1420635500 :=
  positive_midpoint (a:=32908492800) (b:=32915742720) (c:=32923115520) (lo:=1420336546) (mid:=1420635500) (hi:=1420939569) (u:=298954) (v:=304069) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32929996800=1421223494 :=
  positive_midpoint (a:=32923115520) (b:=32929996800) (c:=32937123840) (lo:=1420939569) (mid:=1421223494) (hi:=1421517705) (u:=283925) (v:=294211) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32965632000=1422696596 :=
  positive_midpoint (a:=32937123840) (b:=32965632000) (c:=32994508800) (lo:=1421517705) (mid:=1422696596) (hi:=1423888886) (u:=1178891) (v:=1192290) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32951377920=1422106957 :=
  positive_midpoint (a:=32937123840) (b:=32951377920) (c:=32965632000) (lo:=1421517705) (mid:=1422106957) (hi:=1422696596) (u:=589252) (v:=589639) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32944128000=1421807431 :=
  positive_midpoint (a:=32937123840) (b:=32944128000) (c:=32951377920) (lo:=1421517705) (mid:=1421807431) (hi:=1422106957) (u:=289726) (v:=299526) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32958627840=1422406710 :=
  positive_midpoint (a:=32951377920) (b:=32958627840) (c:=32965632000) (lo:=1422106957) (mid:=1422406710) (hi:=1422696596) (u:=299753) (v:=289886) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32979886080=1423284847 :=
  positive_midpoint (a:=32965632000) (b:=32979886080) (c:=32994508800) (lo:=1422696596) (mid:=1423284847) (hi:=1423888886) (u:=588251) (v:=604039) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32972504229=1422980254 :=
  positive_midpoint (a:=32965632000) (b:=32972504229) (c:=32979886080) (lo:=1422696596) (mid:=1422980254) (hi:=1423284847) (u:=283658) (v:=304593) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32987381760=1423594351 :=
  positive_midpoint (a:=32979886080) (b:=32987381760) (c:=32994508800) (lo:=1423284847) (mid:=1423594351) (hi:=1423888886) (u:=309504) (v:=294535) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33124638720=1429261115 :=
  positive_midpoint (a:=32994508800) (b:=33124638720) (c:=33246535680) (lo:=1423888886) (mid:=1429261115) (hi:=1434292890) (u:=5372229) (v:=5031775) b2240_3392 b3392_4473 (c2240 h0 h1) (c4473 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33058897920=1426546854 :=
  positive_midpoint (a:=32994508800) (b:=33058897920) (c:=33124638720) (lo:=1423888886) (mid:=1426546854) (hi:=1429261115) (u:=2657968) (v:=2714261) b2240_2816 b2816_3392 (c2240 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33029775360=1425345138 :=
  positive_midpoint (a:=32994508800) (b:=33029775360) (c:=33058897920) (lo:=1423888886) (mid:=1425345138) (hi:=1426546854) (u:=1456252) (v:=1201716) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33015521280=1424756986 :=
  positive_midpoint (a:=32994508800) (b:=33015521280) (c:=33029775360) (lo:=1423888886) (mid:=1424756986) (hi:=1425345138) (u:=868100) (v:=588152) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33008394240=1424462058 :=
  positive_midpoint (a:=32994508800) (b:=33008394240) (c:=33015521280) (lo:=1423888886) (mid:=1424462058) (hi:=1424756986) (u:=573172) (v:=294928) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33001758720=1424187868 :=
  positive_midpoint (a:=32994508800) (b:=33001758720) (c:=33008394240) (lo:=1423888886) (mid:=1424187868) (hi:=1424462058) (u:=298982) (v:=274190) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33022525440=1425045887 :=
  positive_midpoint (a:=33015521280) (b:=33022525440) (c:=33029775360) (lo:=1424756986) (mid:=1425045887) (hi:=1425345138) (u:=288901) (v:=299251) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33044643840=1425958696 :=
  positive_midpoint (a:=33029775360) (b:=33044643840) (c:=33058897920) (lo:=1425345138) (mid:=1425958696) (hi:=1426546854) (u:=613558) (v:=588158) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33037271040=1425654460 :=
  positive_midpoint (a:=33029775360) (b:=33037271040) (c:=33044643840) (lo:=1425345138) (mid:=1425654460) (hi:=1425958696) (u:=309322) (v:=304236) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33051402240=1426237629 :=
  positive_midpoint (a:=33044643840) (b:=33051402240) (c:=33058897920) (lo:=1425958696) (mid:=1426237629) (hi:=1426546854) (u:=278933) (v:=309225) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33095393280=1428054165 :=
  positive_midpoint (a:=33058897920) (b:=33095393280) (c:=33124638720) (lo:=1426546854) (mid:=1428054165) (hi:=1429261115) (u:=1507311) (v:=1206950) b2816_3136 b3136_3392 (c2816 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33081139200=1427465527 :=
  positive_midpoint (a:=33058897920) (b:=33081139200) (c:=33095393280) (lo:=1426546854) (mid:=1427465527) (hi:=1428054165) (u:=918673) (v:=588638) b2816_3008 b3008_3136 (c2816 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33073766400=1427160928 :=
  positive_midpoint (a:=33058897920) (b:=33073766400) (c:=33081139200) (lo:=1426546854) (mid:=1427160928) (hi:=1427465527) (u:=614074) (v:=304599) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33066270720=1426851268 :=
  positive_midpoint (a:=33058897920) (b:=33066270720) (c:=33073766400) (lo:=1426546854) (mid:=1426851268) (hi:=1427160928) (u:=304414) (v:=309660) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33088369108=1427764159 :=
  positive_midpoint (a:=33081139200) (b:=33088369108) (c:=33095393280) (lo:=1427465527) (mid:=1427764159) (hi:=1428054165) (u:=298632) (v:=290006) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33110630400=1428683002 :=
  positive_midpoint (a:=33095393280) (b:=33110630400) (c:=33124638720) (lo:=1428054165) (mid:=1428683002) (hi:=1429261115) (u:=628837) (v:=578113) b3136_3264 b3264_3392 (c3136 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33102888960=1428363261 :=
  positive_midpoint (a:=33095393280) (b:=33102888960) (c:=33110630400) (lo:=1428054165) (mid:=1428363261) (hi:=1428683002) (u:=309096) (v:=319741) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33117757440=1428977216 :=
  positive_midpoint (a:=33110630400) (b:=33117757440) (c:=33124638720) (lo:=1428683002) (mid:=1428977216) (hi:=1429261115) (u:=294214) (v:=283899) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33189519360=1431939334 :=
  positive_midpoint (a:=33124638720) (b:=33189519360) (c:=33246535680) (lo:=1429261115) (mid:=1431939334) (hi:=1434292890) (u:=2678219) (v:=2353556) b3392_3968 b3968_4473 (c3392 h0 h1) (c4473 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33160642560=1430747055 :=
  positive_midpoint (a:=33124638720) (b:=33160642560) (c:=33189519360) (lo:=1429261115) (mid:=1430747055) (hi:=1431939334) (u:=1485940) (v:=1192279) b3392_3712 b3712_3968 (c3392 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33146511360=1430164280 :=
  positive_midpoint (a:=33124638720) (b:=33146511360) (c:=33160642560) (lo:=1429261115) (mid:=1430164280) (hi:=1430747055) (u:=903165) (v:=582775) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33139261440=1429864846 :=
  positive_midpoint (a:=33124638720) (b:=33139261440) (c:=33146511360) (lo:=1429261115) (mid:=1429864846) (hi:=1430164280) (u:=603731) (v:=299434) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33131888640=1429561006 :=
  positive_midpoint (a:=33124638720) (b:=33131888640) (c:=33139261440) (lo:=1429261115) (mid:=1429561006) (hi:=1429864846) (u:=299891) (v:=303840) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33153530686=1430453785 :=
  positive_midpoint (a:=33146511360) (b:=33153530686) (c:=33160642560) (lo:=1430164280) (mid:=1430453785) (hi:=1430747055) (u:=289505) (v:=293270) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33175265280=1431351059 :=
  positive_midpoint (a:=33160642560) (b:=33175265280) (c:=33189519360) (lo:=1430747055) (mid:=1431351059) (hi:=1431939334) (u:=604004) (v:=588275) b3712_3840 b3840_3968 (c3712 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33168261120=1431061634 :=
  positive_midpoint (a:=33160642560) (b:=33168261120) (c:=33175265280) (lo:=1430747055) (mid:=1431061634) (hi:=1431351059) (u:=314579) (v:=289425) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33182515200=1431649972 :=
  positive_midpoint (a:=33175265280) (b:=33182515200) (c:=33189519360) (lo:=1431351059) (mid:=1431649972) (hi:=1431939334) (u:=298913) (v:=289362) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33218519040=1433137035 :=
  positive_midpoint (a:=33189519360) (b:=33218519040) (c:=33246535680) (lo:=1431939334) (mid:=1433137035) (hi:=1434292890) (u:=1197701) (v:=1155855) b3968_4224 b4224_4473 (c3968 h0 h1) (c4473 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33204019200=1432537857 :=
  positive_midpoint (a:=33189519360) (b:=33204019200) (c:=33218519040) (lo:=1431939334) (mid:=1432537857) (hi:=1433137035) (u:=598523) (v:=599178) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33196769280=1432238573 :=
  positive_midpoint (a:=33189519360) (b:=33196769280) (c:=33204019200) (lo:=1431939334) (mid:=1432238573) (hi:=1432537857) (u:=299239) (v:=299284) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33211269120=1432837790 :=
  positive_midpoint (a:=33204019200) (b:=33211269120) (c:=33218519040) (lo:=1432537857) (mid:=1432837790) (hi:=1433137035) (u:=299933) (v:=299245) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33233018880=1433735300 :=
  positive_midpoint (a:=33218519040) (b:=33233018880) (c:=33246535680) (lo:=1433137035) (mid:=1433735300) (hi:=1434292890) (u:=598265) (v:=557590) b4224_4352 b4352_4473 (c4224 h0 h1) (c4473 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33225768960=1433435906 :=
  positive_midpoint (a:=33218519040) (b:=33225768960) (c:=33233018880) (lo:=1433137035) (mid:=1433435906) (hi:=1433735300) (u:=298871) (v:=299394) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 33240145920=1434029480 :=
  positive_midpoint (a:=33233018880) (b:=33240145920) (c:=33246535680) (lo:=1433735300) (mid:=1434029480) (hi:=1434292890) (u:=294180) (v:=263410) b4352_4416 b4416_4473 (c4352 h0 h1) (c4473 h0 h1) (by decide) (by decide)
end ConfirmedCensus32743219200To33246535680
