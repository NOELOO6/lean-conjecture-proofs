module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Bounds0
import ConfirmedCensus19656990720To20160307200Bounds1
import ConfirmedCensus19656990720To20160307200Bounds10
import ConfirmedCensus19656990720To20160307200Bounds11
import ConfirmedCensus19656990720To20160307200Bounds12
import ConfirmedCensus19656990720To20160307200Bounds13
import ConfirmedCensus19656990720To20160307200Bounds14
import ConfirmedCensus19656990720To20160307200Bounds15
import ConfirmedCensus19656990720To20160307200Bounds16
import ConfirmedCensus19656990720To20160307200Bounds17
import ConfirmedCensus19656990720To20160307200Bounds18
import ConfirmedCensus19656990720To20160307200Bounds19
import ConfirmedCensus19656990720To20160307200Bounds2
import ConfirmedCensus19656990720To20160307200Bounds20
import ConfirmedCensus19656990720To20160307200Bounds21
import ConfirmedCensus19656990720To20160307200Bounds22
import ConfirmedCensus19656990720To20160307200Bounds23
import ConfirmedCensus19656990720To20160307200Bounds24
import ConfirmedCensus19656990720To20160307200Bounds25
import ConfirmedCensus19656990720To20160307200Bounds26
import ConfirmedCensus19656990720To20160307200Bounds27
import ConfirmedCensus19656990720To20160307200Bounds28
import ConfirmedCensus19656990720To20160307200Bounds29
import ConfirmedCensus19656990720To20160307200Bounds3
import ConfirmedCensus19656990720To20160307200Bounds30
import ConfirmedCensus19656990720To20160307200Bounds31
import ConfirmedCensus19656990720To20160307200Bounds32
import ConfirmedCensus19656990720To20160307200Bounds33
import ConfirmedCensus19656990720To20160307200Bounds34
import ConfirmedCensus19656990720To20160307200Bounds35
import ConfirmedCensus19656990720To20160307200Bounds36
import ConfirmedCensus19656990720To20160307200Bounds37
import ConfirmedCensus19656990720To20160307200Bounds38
import ConfirmedCensus19656990720To20160307200Bounds39
import ConfirmedCensus19656990720To20160307200Bounds4
import ConfirmedCensus19656990720To20160307200Bounds40
import ConfirmedCensus19656990720To20160307200Bounds41
import ConfirmedCensus19656990720To20160307200Bounds42
import ConfirmedCensus19656990720To20160307200Bounds43
import ConfirmedCensus19656990720To20160307200Bounds44
import ConfirmedCensus19656990720To20160307200Bounds45
import ConfirmedCensus19656990720To20160307200Bounds46
import ConfirmedCensus19656990720To20160307200Bounds47
import ConfirmedCensus19656990720To20160307200Bounds48
import ConfirmedCensus19656990720To20160307200Bounds49
import ConfirmedCensus19656990720To20160307200Bounds5
import ConfirmedCensus19656990720To20160307200Bounds50
import ConfirmedCensus19656990720To20160307200Bounds51
import ConfirmedCensus19656990720To20160307200Bounds52
import ConfirmedCensus19656990720To20160307200Bounds53
import ConfirmedCensus19656990720To20160307200Bounds54
import ConfirmedCensus19656990720To20160307200Bounds55
import ConfirmedCensus19656990720To20160307200Bounds56
import ConfirmedCensus19656990720To20160307200Bounds57
import ConfirmedCensus19656990720To20160307200Bounds58
import ConfirmedCensus19656990720To20160307200Bounds59
import ConfirmedCensus19656990720To20160307200Bounds6
import ConfirmedCensus19656990720To20160307200Bounds60
import ConfirmedCensus19656990720To20160307200Bounds61
import ConfirmedCensus19656990720To20160307200Bounds62
import ConfirmedCensus19656990720To20160307200Bounds63
import ConfirmedCensus19656990720To20160307200Bounds64
import ConfirmedCensus19656990720To20160307200Bounds65
import ConfirmedCensus19656990720To20160307200Bounds66
import ConfirmedCensus19656990720To20160307200Bounds67
import ConfirmedCensus19656990720To20160307200Bounds68
import ConfirmedCensus19656990720To20160307200Bounds69
import ConfirmedCensus19656990720To20160307200Bounds7
import ConfirmedCensus19656990720To20160307200Bounds70
import ConfirmedCensus19656990720To20160307200Bounds71
import ConfirmedCensus19656990720To20160307200Bounds72
import ConfirmedCensus19656990720To20160307200Bounds73
import ConfirmedCensus19656990720To20160307200Bounds74
import ConfirmedCensus19656990720To20160307200Bounds75
import ConfirmedCensus19656990720To20160307200Bounds76
import ConfirmedCensus19656990720To20160307200Bounds77
import ConfirmedCensus19656990720To20160307200Bounds78
import ConfirmedCensus19656990720To20160307200Bounds8
import ConfirmedCensus19656990720To20160307200Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem b0_128 : Nat.count Nat.Prime 19656990720+541310 ≤ Nat.count Nat.Prime 19669822362 :=
  join_positive_delta (a:=19656990720) (b:=19663401887) (c:=19669822362) (u:=270633) (v:=270677) (w:=541310) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 19656990720+803734 ≤ Nat.count Nat.Prime 19676037120 :=
  join_positive_delta (a:=19656990720) (b:=19669822362) (c:=19676037120) (u:=541310) (v:=262424) (w:=803734) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 19676037120+534087 ≤ Nat.count Nat.Prime 19688693760 :=
  join_positive_delta (a:=19676037120) (b:=19682426880) (c:=19688693760) (u:=269867) (v:=264220) (w:=534087) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 19656990720+1337821 ≤ Nat.count Nat.Prime 19688693760 :=
  join_positive_delta (a:=19656990720) (b:=19676037120) (c:=19688693760) (u:=803734) (v:=534087) (w:=1337821) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 19688693760+538927 ≤ Nat.count Nat.Prime 19701473280 :=
  join_positive_delta (a:=19688693760) (b:=19695083520) (c:=19701473280) (u:=269384) (v:=269543) (w:=538927) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 19688693760+819039 ≤ Nat.count Nat.Prime 19708108800 :=
  join_positive_delta (a:=19688693760) (b:=19701473280) (c:=19708108800) (u:=538927) (v:=280112) (w:=819039) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 19708108800+535161 ≤ Nat.count Nat.Prime 19720793013 :=
  join_positive_delta (a:=19708108800) (b:=19714498560) (c:=19720793013) (u:=269605) (v:=265556) (w:=535161) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 19688693760+1354200 ≤ Nat.count Nat.Prime 19720793013 :=
  join_positive_delta (a:=19688693760) (b:=19708108800) (c:=19720793013) (u:=819039) (v:=535161) (w:=1354200) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 19656990720+2692021 ≤ Nat.count Nat.Prime 19720793013 :=
  join_positive_delta (a:=19656990720) (b:=19688693760) (c:=19720793013) (u:=1337821) (v:=1354200) (w:=2692021) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 19720793013+538120 ≤ Nat.count Nat.Prime 19733544960 :=
  join_positive_delta (a:=19720793013) (b:=19727328861) (c:=19733544960) (u:=275527) (v:=262593) (w:=538120) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 19720793013+801878 ≤ Nat.count Nat.Prime 19739790088 :=
  join_positive_delta (a:=19720793013) (b:=19733544960) (c:=19739790088) (u:=538120) (v:=263758) (w:=801878) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 19739790088+523614 ≤ Nat.count Nat.Prime 19752222720 :=
  join_positive_delta (a:=19739790088) (b:=19745955840) (c:=19752222720) (u:=259705) (v:=263909) (w:=523614) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 19720793013+1325492 ≤ Nat.count Nat.Prime 19752222720 :=
  join_positive_delta (a:=19720793013) (b:=19739790088) (c:=19752222720) (u:=801878) (v:=523614) (w:=1325492) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 19752222720+559591 ≤ Nat.count Nat.Prime 19765493760 :=
  join_positive_delta (a:=19752222720) (b:=19758612480) (c:=19765493760) (u:=269319) (v:=290272) (w:=559591) b960_1024 b1024_1088 (by decide)
theorem b960_1152 : Nat.count Nat.Prime 19752222720+834363 ≤ Nat.count Nat.Prime 19772006400 :=
  join_positive_delta (a:=19752222720) (b:=19765493760) (c:=19772006400) (u:=559591) (v:=274772) (w:=834363) b960_1088 b1088_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 19772006400+518413 ≤ Nat.count Nat.Prime 19784294400 :=
  join_positive_delta (a:=19772006400) (b:=19778027520) (c:=19784294400) (u:=253765) (v:=264648) (w:=518413) b1152_1216 b1216_1280 (by decide)
theorem b960_1280 : Nat.count Nat.Prime 19752222720+1352776 ≤ Nat.count Nat.Prime 19784294400 :=
  join_positive_delta (a:=19752222720) (b:=19772006400) (c:=19784294400) (u:=834363) (v:=518413) (w:=1352776) b960_1152 b1152_1280 (by decide)
theorem b640_1280 : Nat.count Nat.Prime 19720793013+2678268 ≤ Nat.count Nat.Prime 19784294400 :=
  join_positive_delta (a:=19720793013) (b:=19752222720) (c:=19784294400) (u:=1325492) (v:=1352776) (w:=2678268) b640_960 b960_1280 (by decide)
theorem b0_1280 : Nat.count Nat.Prime 19656990720+5370289 ≤ Nat.count Nat.Prime 19784294400 :=
  join_positive_delta (a:=19656990720) (b:=19720793013) (c:=19784294400) (u:=2692021) (v:=2678268) (w:=5370289) b0_640 b640_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 19784294400+527870 ≤ Nat.count Nat.Prime 19796828160 :=
  join_positive_delta (a:=19784294400) (b:=19790438400) (c:=19796828160) (u:=258784) (v:=269086) (w:=527870) b1280_1344 b1344_1408 (by decide)
theorem b1280_1472 : Nat.count Nat.Prime 19784294400+773118 ≤ Nat.count Nat.Prime 19802646822 :=
  join_positive_delta (a:=19784294400) (b:=19796828160) (c:=19802646822) (u:=527870) (v:=245248) (w:=773118) b1280_1408 b1408_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 19802646822+533170 ≤ Nat.count Nat.Prime 19815281942 :=
  join_positive_delta (a:=19802646822) (b:=19808870400) (c:=19815281942) (u:=262438) (v:=270732) (w:=533170) b1472_1536 b1536_1600 (by decide)
theorem b1280_1600 : Nat.count Nat.Prime 19784294400+1306288 ≤ Nat.count Nat.Prime 19815281942 :=
  join_positive_delta (a:=19784294400) (b:=19802646822) (c:=19815281942) (u:=773118) (v:=533170) (w:=1306288) b1280_1472 b1472_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 19815281942+543525 ≤ Nat.count Nat.Prime 19828162560 :=
  join_positive_delta (a:=19815281942) (b:=19821772800) (c:=19828162560) (u:=274119) (v:=269406) (w:=543525) b1600_1664 b1664_1728 (by decide)
theorem b1600_1792 : Nat.count Nat.Prime 19815281942+812924 ≤ Nat.count Nat.Prime 19834552320 :=
  join_positive_delta (a:=19815281942) (b:=19828162560) (c:=19834552320) (u:=543525) (v:=269399) (w:=812924) b1600_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 19834552320+528488 ≤ Nat.count Nat.Prime 19847086080 :=
  join_positive_delta (a:=19834552320) (b:=19840942080) (c:=19847086080) (u:=269523) (v:=258965) (w:=528488) b1792_1856 b1856_1920 (by decide)
theorem b1600_1920 : Nat.count Nat.Prime 19815281942+1341412 ≤ Nat.count Nat.Prime 19847086080 :=
  join_positive_delta (a:=19815281942) (b:=19834552320) (c:=19847086080) (u:=812924) (v:=528488) (w:=1341412) b1600_1792 b1792_1920 (by decide)
theorem b1280_1920 : Nat.count Nat.Prime 19784294400+2647700 ≤ Nat.count Nat.Prime 19847086080 :=
  join_positive_delta (a:=19784294400) (b:=19815281942) (c:=19847086080) (u:=1306288) (v:=1341412) (w:=2647700) b1280_1600 b1600_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 19847086080+528913 ≤ Nat.count Nat.Prime 19859619840 :=
  join_positive_delta (a:=19847086080) (b:=19853352960) (c:=19859619840) (u:=264400) (v:=264513) (w:=528913) b1920_1984 b1984_2048 (by decide)
theorem b1920_2112 : Nat.count Nat.Prime 19847086080+803657 ≤ Nat.count Nat.Prime 19866132480 :=
  join_positive_delta (a:=19847086080) (b:=19859619840) (c:=19866132480) (u:=528913) (v:=274744) (w:=803657) b1920_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 19866132480+543424 ≤ Nat.count Nat.Prime 19879034880 :=
  join_positive_delta (a:=19866132480) (b:=19872300597) (c:=19879034880) (u:=260040) (v:=283384) (w:=543424) b2112_2176 b2176_2240 (by decide)
theorem b1920_2240 : Nat.count Nat.Prime 19847086080+1347081 ≤ Nat.count Nat.Prime 19879034880 :=
  join_positive_delta (a:=19847086080) (b:=19866132480) (c:=19879034880) (u:=803657) (v:=543424) (w:=1347081) b1920_2112 b2112_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 19879034880+554674 ≤ Nat.count Nat.Prime 19892183040 :=
  join_positive_delta (a:=19879034880) (b:=19885793280) (c:=19892183040) (u:=285056) (v:=269618) (w:=554674) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 19879034880+823318 ≤ Nat.count Nat.Prime 19898557156 :=
  join_positive_delta (a:=19879034880) (b:=19892183040) (c:=19898557156) (u:=554674) (v:=268644) (w:=823318) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 19898557156+554932 ≤ Nat.count Nat.Prime 19911711472 :=
  join_positive_delta (a:=19898557156) (b:=19904839680) (c:=19911711472) (u:=264720) (v:=290212) (w:=554932) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 19879034880+1378250 ≤ Nat.count Nat.Prime 19911711472 :=
  join_positive_delta (a:=19879034880) (b:=19898557156) (c:=19911711472) (u:=823318) (v:=554932) (w:=1378250) b2240_2432 b2432_2560 (by decide)
theorem b1920_2560 : Nat.count Nat.Prime 19847086080+2725331 ≤ Nat.count Nat.Prime 19911711472 :=
  join_positive_delta (a:=19847086080) (b:=19879034880) (c:=19911711472) (u:=1347081) (v:=1378250) (w:=2725331) b1920_2240 b2240_2560 (by decide)
theorem b1280_2560 : Nat.count Nat.Prime 19784294400+5373031 ≤ Nat.count Nat.Prime 19911711472 :=
  join_positive_delta (a:=19784294400) (b:=19847086080) (c:=19911711472) (u:=2647700) (v:=2725331) (w:=5373031) b1280_1920 b1920_2560 (by decide)
theorem b0_2560 : Nat.count Nat.Prime 19656990720+10743320 ≤ Nat.count Nat.Prime 19911711472 :=
  join_positive_delta (a:=19656990720) (b:=19784294400) (c:=19911711472) (u:=5370289) (v:=5373031) (w:=10743320) b0_1280 b1280_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 19911711472+544803 ≤ Nat.count Nat.Prime 19924623360 :=
  join_positive_delta (a:=19911711472) (b:=19918110720) (c:=19924623360) (u:=269752) (v:=275051) (w:=544803) b2560_2624 b2624_2688 (by decide)
theorem b2560_2752 : Nat.count Nat.Prime 19911711472+819761 ≤ Nat.count Nat.Prime 19931136000 :=
  join_positive_delta (a:=19911711472) (b:=19924623360) (c:=19931136000) (u:=544803) (v:=274958) (w:=819761) b2560_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 19931136000+548714 ≤ Nat.count Nat.Prime 19944161280 :=
  join_positive_delta (a:=19931136000) (b:=19937525760) (c:=19944161280) (u:=269332) (v:=279382) (w:=548714) b2752_2816 b2816_2880 (by decide)
theorem b2560_2880 : Nat.count Nat.Prime 19911711472+1368475 ≤ Nat.count Nat.Prime 19944161280 :=
  join_positive_delta (a:=19911711472) (b:=19931136000) (c:=19944161280) (u:=819761) (v:=548714) (w:=1368475) b2560_2752 b2752_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 19944161280+528947 ≤ Nat.count Nat.Prime 19956695040 :=
  join_positive_delta (a:=19944161280) (b:=19950801324) (c:=19956695040) (u:=279809) (v:=249138) (w:=528947) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 19944161280+792677 ≤ Nat.count Nat.Prime 19962961920 :=
  join_positive_delta (a:=19944161280) (b:=19956695040) (c:=19962961920) (u:=528947) (v:=263730) (w:=792677) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 19962961920+534092 ≤ Nat.count Nat.Prime 19975618560 :=
  join_positive_delta (a:=19962961920) (b:=19968983040) (c:=19975618560) (u:=253819) (v:=280273) (w:=534092) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 19944161280+1326769 ≤ Nat.count Nat.Prime 19975618560 :=
  join_positive_delta (a:=19944161280) (b:=19962961920) (c:=19975618560) (u:=792677) (v:=534092) (w:=1326769) b2880_3072 b3072_3200 (by decide)
theorem b2560_3200 : Nat.count Nat.Prime 19911711472+2695244 ≤ Nat.count Nat.Prime 19975618560 :=
  join_positive_delta (a:=19911711472) (b:=19944161280) (c:=19975618560) (u:=1368475) (v:=1326769) (w:=2695244) b2560_2880 b2880_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 19975618560+533393 ≤ Nat.count Nat.Prime 19988275200 :=
  join_positive_delta (a:=19975618560) (b:=19982008320) (c:=19988275200) (u:=269415) (v:=263978) (w:=533393) b3200_3264 b3264_3328 (by decide)
theorem b3200_3392 : Nat.count Nat.Prime 19975618560+792353 ≤ Nat.count Nat.Prime 19994419200 :=
  join_positive_delta (a:=19975618560) (b:=19988275200) (c:=19994419200) (u:=533393) (v:=258960) (w:=792353) b3200_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 19994419200+548854 ≤ Nat.count Nat.Prime 20007444480 :=
  join_positive_delta (a:=19994419200) (b:=20000931840) (c:=20007444480) (u:=274278) (v:=274576) (w:=548854) b3392_3456 b3456_3520 (by decide)
theorem b3200_3520 : Nat.count Nat.Prime 19975618560+1341207 ≤ Nat.count Nat.Prime 20007444480 :=
  join_positive_delta (a:=19975618560) (b:=19994419200) (c:=20007444480) (u:=792353) (v:=548854) (w:=1341207) b3200_3392 b3392_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 20007444480+517476 ≤ Nat.count Nat.Prime 20019732480 :=
  join_positive_delta (a:=20007444480) (b:=20013489092) (c:=20019732480) (u:=254577) (v:=262899) (w:=517476) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 20007444480+784517 ≤ Nat.count Nat.Prime 20026073949 :=
  join_positive_delta (a:=20007444480) (b:=20019732480) (c:=20026073949) (u:=517476) (v:=267041) (w:=784517) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 20026073949+530873 ≤ Nat.count Nat.Prime 20038656000 :=
  join_positive_delta (a:=20026073949) (b:=20032634880) (c:=20038656000) (u:=276674) (v:=254199) (w:=530873) b3712_3776 b3776_3840 (by decide)
theorem b3520_3840 : Nat.count Nat.Prime 20007444480+1315390 ≤ Nat.count Nat.Prime 20038656000 :=
  join_positive_delta (a:=20007444480) (b:=20026073949) (c:=20038656000) (u:=784517) (v:=530873) (w:=1315390) b3520_3712 b3712_3840 (by decide)
theorem b3200_3840 : Nat.count Nat.Prime 19975618560+2656597 ≤ Nat.count Nat.Prime 20038656000 :=
  join_positive_delta (a:=19975618560) (b:=20007444480) (c:=20038656000) (u:=1341207) (v:=1315390) (w:=2656597) b3200_3520 b3520_3840 (by decide)
theorem b2560_3840 : Nat.count Nat.Prime 19911711472+5351841 ≤ Nat.count Nat.Prime 20038656000 :=
  join_positive_delta (a:=19911711472) (b:=19975618560) (c:=20038656000) (u:=2695244) (v:=2656597) (w:=5351841) b2560_3200 b3200_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 20038656000+528741 ≤ Nat.count Nat.Prime 20051189760 :=
  join_positive_delta (a:=20038656000) (b:=20044922880) (c:=20051189760) (u:=264169) (v:=264572) (w:=528741) b3840_3904 b3904_3968 (by decide)
theorem b3840_4032 : Nat.count Nat.Prime 20038656000+802963 ≤ Nat.count Nat.Prime 20057702400 :=
  join_positive_delta (a:=20038656000) (b:=20051189760) (c:=20057702400) (u:=528741) (v:=274222) (w:=802963) b3840_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 20057702400+538814 ≤ Nat.count Nat.Prime 20070481920 :=
  join_positive_delta (a:=20057702400) (b:=20064084687) (c:=20070481920) (u:=269073) (v:=269741) (w:=538814) b4032_4096 b4096_4160 (by decide)
theorem b3840_4160 : Nat.count Nat.Prime 20038656000+1341777 ≤ Nat.count Nat.Prime 20070481920 :=
  join_positive_delta (a:=20038656000) (b:=20057702400) (c:=20070481920) (u:=802963) (v:=538814) (w:=1341777) b3840_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 20070481920+549391 ≤ Nat.count Nat.Prime 20083507200 :=
  join_positive_delta (a:=20070481920) (b:=20077117440) (c:=20083507200) (u:=279881) (v:=269510) (w:=549391) b4160_4224 b4224_4288 (by decide)
theorem b4160_4352 : Nat.count Nat.Prime 20070481920+823871 ≤ Nat.count Nat.Prime 20090019840 :=
  join_positive_delta (a:=20070481920) (b:=20083507200) (c:=20090019840) (u:=549391) (v:=274480) (w:=823871) b4160_4288 b4288_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 20090019840+518193 ≤ Nat.count Nat.Prime 20102307840 :=
  join_positive_delta (a:=20090019840) (b:=20096341863) (c:=20102307840) (u:=266308) (v:=251885) (w:=518193) b4352_4416 b4416_4480 (by decide)
theorem b4160_4480 : Nat.count Nat.Prime 20070481920+1342064 ≤ Nat.count Nat.Prime 20102307840 :=
  join_positive_delta (a:=20070481920) (b:=20090019840) (c:=20102307840) (u:=823871) (v:=518193) (w:=1342064) b4160_4352 b4352_4480 (by decide)
theorem b3840_4480 : Nat.count Nat.Prime 20038656000+2683841 ≤ Nat.count Nat.Prime 20102307840 :=
  join_positive_delta (a:=20038656000) (b:=20070481920) (c:=20102307840) (u:=1341777) (v:=1342064) (w:=2683841) b3840_4160 b4160_4480 (by decide)
theorem b4480_4608 : Nat.count Nat.Prime 20102307840+542128 ≤ Nat.count Nat.Prime 20115179518 :=
  join_positive_delta (a:=20102307840) (b:=20108820480) (c:=20115179518) (u:=274373) (v:=267755) (w:=542128) b4480_4544 b4544_4608 (by decide)
theorem b4480_4672 : Nat.count Nat.Prime 20102307840+807232 ≤ Nat.count Nat.Prime 20121477120 :=
  join_positive_delta (a:=20102307840) (b:=20115179518) (c:=20121477120) (u:=542128) (v:=265104) (w:=807232) b4480_4608 b4608_4672 (by decide)
theorem b4672_4800 : Nat.count Nat.Prime 20121477120+543452 ≤ Nat.count Nat.Prime 20134379520 :=
  join_positive_delta (a:=20121477120) (b:=20127866880) (c:=20134379520) (u:=268725) (v:=274727) (w:=543452) b4672_4736 b4736_4800 (by decide)
theorem b4480_4800 : Nat.count Nat.Prime 20102307840+1350684 ≤ Nat.count Nat.Prime 20134379520 :=
  join_positive_delta (a:=20102307840) (b:=20121477120) (c:=20134379520) (u:=807232) (v:=543452) (w:=1350684) b4480_4672 b4672_4800 (by decide)
theorem b4800_4928 : Nat.count Nat.Prime 20134379520+559760 ≤ Nat.count Nat.Prime 20147650560 :=
  join_positive_delta (a:=20134379520) (b:=20141270874) (c:=20147650560) (u:=290917) (v:=268843) (w:=559760) b4800_4864 b4864_4928 (by decide)
theorem b4928_5052 : Nat.count Nat.Prime 20147650560+533673 ≤ Nat.count Nat.Prime 20160307200 :=
  join_positive_delta (a:=20147650560) (b:=20153917440) (c:=20160307200) (u:=264377) (v:=269296) (w:=533673) b4928_4992 b4992_5052 (by decide)
theorem b4800_5052 : Nat.count Nat.Prime 20134379520+1093433 ≤ Nat.count Nat.Prime 20160307200 :=
  join_positive_delta (a:=20134379520) (b:=20147650560) (c:=20160307200) (u:=559760) (v:=533673) (w:=1093433) b4800_4928 b4928_5052 (by decide)
theorem b4480_5052 : Nat.count Nat.Prime 20102307840+2444117 ≤ Nat.count Nat.Prime 20160307200 :=
  join_positive_delta (a:=20102307840) (b:=20134379520) (c:=20160307200) (u:=1350684) (v:=1093433) (w:=2444117) b4480_4800 b4800_5052 (by decide)
theorem b3840_5052 : Nat.count Nat.Prime 20038656000+5127958 ≤ Nat.count Nat.Prime 20160307200 :=
  join_positive_delta (a:=20038656000) (b:=20102307840) (c:=20160307200) (u:=2683841) (v:=2444117) (w:=5127958) b3840_4480 b4480_5052 (by decide)
theorem b2560_5052 : Nat.count Nat.Prime 19911711472+10479799 ≤ Nat.count Nat.Prime 20160307200 :=
  join_positive_delta (a:=19911711472) (b:=20038656000) (c:=20160307200) (u:=5351841) (v:=5127958) (w:=10479799) b2560_3840 b3840_5052 (by decide)
theorem b0_5052 : Nat.count Nat.Prime 19656990720+21223119 ≤ Nat.count Nat.Prime 20160307200 :=
  join_positive_delta (a:=19656990720) (b:=19911711472) (c:=20160307200) (u:=10743320) (v:=10479799) (w:=21223119) b0_2560 b2560_5052 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19656990720=867740741 := h0
theorem c5052 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20160307200=888963860 := h1
theorem c2560 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19911711472=878484061 :=
  positive_midpoint (a:=19656990720) (b:=19911711472) (c:=20160307200) (lo:=867740741) (mid:=878484061) (hi:=888963860) (u:=10743320) (v:=10479799) b0_2560 b2560_5052 (c0 h0 h1) (c5052 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19784294400=873111030 :=
  positive_midpoint (a:=19656990720) (b:=19784294400) (c:=19911711472) (lo:=867740741) (mid:=873111030) (hi:=878484061) (u:=5370289) (v:=5373031) b0_1280 b1280_2560 (c0 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19720793013=870432762 :=
  positive_midpoint (a:=19656990720) (b:=19720793013) (c:=19784294400) (lo:=867740741) (mid:=870432762) (hi:=873111030) (u:=2692021) (v:=2678268) b0_640 b640_1280 (c0 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19688693760=869078562 :=
  positive_midpoint (a:=19656990720) (b:=19688693760) (c:=19720793013) (lo:=867740741) (mid:=869078562) (hi:=870432762) (u:=1337821) (v:=1354200) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676037120=868544475 :=
  positive_midpoint (a:=19656990720) (b:=19676037120) (c:=19688693760) (lo:=867740741) (mid:=868544475) (hi:=869078562) (u:=803734) (v:=534087) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19669822362=868282051 :=
  positive_midpoint (a:=19656990720) (b:=19669822362) (c:=19676037120) (lo:=867740741) (mid:=868282051) (hi:=868544475) (u:=541310) (v:=262424) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19663401887=868011374 :=
  positive_midpoint (a:=19656990720) (b:=19663401887) (c:=19669822362) (lo:=867740741) (mid:=868011374) (hi:=868282051) (u:=270633) (v:=270677) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682426880=868814342 :=
  positive_midpoint (a:=19676037120) (b:=19682426880) (c:=19688693760) (lo:=868544475) (mid:=868814342) (hi:=869078562) (u:=269867) (v:=264220) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708108800=869897601 :=
  positive_midpoint (a:=19688693760) (b:=19708108800) (c:=19720793013) (lo:=869078562) (mid:=869897601) (hi:=870432762) (u:=819039) (v:=535161) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701473280=869617489 :=
  positive_midpoint (a:=19688693760) (b:=19701473280) (c:=19708108800) (lo:=869078562) (mid:=869617489) (hi:=869897601) (u:=538927) (v:=280112) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695083520=869347946 :=
  positive_midpoint (a:=19688693760) (b:=19695083520) (c:=19701473280) (lo:=869078562) (mid:=869347946) (hi:=869617489) (u:=269384) (v:=269543) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19714498560=870167206 :=
  positive_midpoint (a:=19708108800) (b:=19714498560) (c:=19720793013) (lo:=869897601) (mid:=870167206) (hi:=870432762) (u:=269605) (v:=265556) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19752222720=871758254 :=
  positive_midpoint (a:=19720793013) (b:=19752222720) (c:=19784294400) (lo:=870432762) (mid:=871758254) (hi:=873111030) (u:=1325492) (v:=1352776) b640_960 b960_1280 (c640 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19739790088=871234640 :=
  positive_midpoint (a:=19720793013) (b:=19739790088) (c:=19752222720) (lo:=870432762) (mid:=871234640) (hi:=871758254) (u:=801878) (v:=523614) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19733544960=870970882 :=
  positive_midpoint (a:=19720793013) (b:=19733544960) (c:=19739790088) (lo:=870432762) (mid:=870970882) (hi:=871234640) (u:=538120) (v:=263758) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19727328861=870708289 :=
  positive_midpoint (a:=19720793013) (b:=19727328861) (c:=19733544960) (lo:=870432762) (mid:=870708289) (hi:=870970882) (u:=275527) (v:=262593) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19745955840=871494345 :=
  positive_midpoint (a:=19739790088) (b:=19745955840) (c:=19752222720) (lo:=871234640) (mid:=871494345) (hi:=871758254) (u:=259705) (v:=263909) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19772006400=872592617 :=
  positive_midpoint (a:=19752222720) (b:=19772006400) (c:=19784294400) (lo:=871758254) (mid:=872592617) (hi:=873111030) (u:=834363) (v:=518413) b960_1152 b1152_1280 (c960 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19765493760=872317845 :=
  positive_midpoint (a:=19752222720) (b:=19765493760) (c:=19772006400) (lo:=871758254) (mid:=872317845) (hi:=872592617) (u:=559591) (v:=274772) b960_1088 b1088_1152 (c960 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19758612480=872027573 :=
  positive_midpoint (a:=19752222720) (b:=19758612480) (c:=19765493760) (lo:=871758254) (mid:=872027573) (hi:=872317845) (u:=269319) (v:=290272) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19778027520=872846382 :=
  positive_midpoint (a:=19772006400) (b:=19778027520) (c:=19784294400) (lo:=872592617) (mid:=872846382) (hi:=873111030) (u:=253765) (v:=264648) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19847086080=875758730 :=
  positive_midpoint (a:=19784294400) (b:=19847086080) (c:=19911711472) (lo:=873111030) (mid:=875758730) (hi:=878484061) (u:=2647700) (v:=2725331) b1280_1920 b1920_2560 (c1280 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19815281942=874417318 :=
  positive_midpoint (a:=19784294400) (b:=19815281942) (c:=19847086080) (lo:=873111030) (mid:=874417318) (hi:=875758730) (u:=1306288) (v:=1341412) b1280_1600 b1600_1920 (c1280 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19802646822=873884148 :=
  positive_midpoint (a:=19784294400) (b:=19802646822) (c:=19815281942) (lo:=873111030) (mid:=873884148) (hi:=874417318) (u:=773118) (v:=533170) b1280_1472 b1472_1600 (c1280 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19796828160=873638900 :=
  positive_midpoint (a:=19784294400) (b:=19796828160) (c:=19802646822) (lo:=873111030) (mid:=873638900) (hi:=873884148) (u:=527870) (v:=245248) b1280_1408 b1408_1472 (c1280 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19790438400=873369814 :=
  positive_midpoint (a:=19784294400) (b:=19790438400) (c:=19796828160) (lo:=873111030) (mid:=873369814) (hi:=873638900) (u:=258784) (v:=269086) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19808870400=874146586 :=
  positive_midpoint (a:=19802646822) (b:=19808870400) (c:=19815281942) (lo:=873884148) (mid:=874146586) (hi:=874417318) (u:=262438) (v:=270732) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19834552320=875230242 :=
  positive_midpoint (a:=19815281942) (b:=19834552320) (c:=19847086080) (lo:=874417318) (mid:=875230242) (hi:=875758730) (u:=812924) (v:=528488) b1600_1792 b1792_1920 (c1600 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19828162560=874960843 :=
  positive_midpoint (a:=19815281942) (b:=19828162560) (c:=19834552320) (lo:=874417318) (mid:=874960843) (hi:=875230242) (u:=543525) (v:=269399) b1600_1728 b1728_1792 (c1600 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19821772800=874691437 :=
  positive_midpoint (a:=19815281942) (b:=19821772800) (c:=19828162560) (lo:=874417318) (mid:=874691437) (hi:=874960843) (u:=274119) (v:=269406) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19840942080=875499765 :=
  positive_midpoint (a:=19834552320) (b:=19840942080) (c:=19847086080) (lo:=875230242) (mid:=875499765) (hi:=875758730) (u:=269523) (v:=258965) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19879034880=877105811 :=
  positive_midpoint (a:=19847086080) (b:=19879034880) (c:=19911711472) (lo:=875758730) (mid:=877105811) (hi:=878484061) (u:=1347081) (v:=1378250) b1920_2240 b2240_2560 (c1920 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19866132480=876562387 :=
  positive_midpoint (a:=19847086080) (b:=19866132480) (c:=19879034880) (lo:=875758730) (mid:=876562387) (hi:=877105811) (u:=803657) (v:=543424) b1920_2112 b2112_2240 (c1920 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19859619840=876287643 :=
  positive_midpoint (a:=19847086080) (b:=19859619840) (c:=19866132480) (lo:=875758730) (mid:=876287643) (hi:=876562387) (u:=528913) (v:=274744) b1920_2048 b2048_2112 (c1920 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19853352960=876023130 :=
  positive_midpoint (a:=19847086080) (b:=19853352960) (c:=19859619840) (lo:=875758730) (mid:=876023130) (hi:=876287643) (u:=264400) (v:=264513) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19872300597=876822427 :=
  positive_midpoint (a:=19866132480) (b:=19872300597) (c:=19879034880) (lo:=876562387) (mid:=876822427) (hi:=877105811) (u:=260040) (v:=283384) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19898557156=877929129 :=
  positive_midpoint (a:=19879034880) (b:=19898557156) (c:=19911711472) (lo:=877105811) (mid:=877929129) (hi:=878484061) (u:=823318) (v:=554932) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892183040=877660485 :=
  positive_midpoint (a:=19879034880) (b:=19892183040) (c:=19898557156) (lo:=877105811) (mid:=877660485) (hi:=877929129) (u:=554674) (v:=268644) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19885793280=877390867 :=
  positive_midpoint (a:=19879034880) (b:=19885793280) (c:=19892183040) (lo:=877105811) (mid:=877390867) (hi:=877660485) (u:=285056) (v:=269618) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19904839680=878193849 :=
  positive_midpoint (a:=19898557156) (b:=19904839680) (c:=19911711472) (lo:=877929129) (mid:=878193849) (hi:=878484061) (u:=264720) (v:=290212) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20038656000=883835902 :=
  positive_midpoint (a:=19911711472) (b:=20038656000) (c:=20160307200) (lo:=878484061) (mid:=883835902) (hi:=888963860) (u:=5351841) (v:=5127958) b2560_3840 b3840_5052 (c2560 h0 h1) (c5052 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19975618560=881179305 :=
  positive_midpoint (a:=19911711472) (b:=19975618560) (c:=20038656000) (lo:=878484061) (mid:=881179305) (hi:=883835902) (u:=2695244) (v:=2656597) b2560_3200 b3200_3840 (c2560 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19944161280=879852536 :=
  positive_midpoint (a:=19911711472) (b:=19944161280) (c:=19975618560) (lo:=878484061) (mid:=879852536) (hi:=881179305) (u:=1368475) (v:=1326769) b2560_2880 b2880_3200 (c2560 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19931136000=879303822 :=
  positive_midpoint (a:=19911711472) (b:=19931136000) (c:=19944161280) (lo:=878484061) (mid:=879303822) (hi:=879852536) (u:=819761) (v:=548714) b2560_2752 b2752_2880 (c2560 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19924623360=879028864 :=
  positive_midpoint (a:=19911711472) (b:=19924623360) (c:=19931136000) (lo:=878484061) (mid:=879028864) (hi:=879303822) (u:=544803) (v:=274958) b2560_2688 b2688_2752 (c2560 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19918110720=878753813 :=
  positive_midpoint (a:=19911711472) (b:=19918110720) (c:=19924623360) (lo:=878484061) (mid:=878753813) (hi:=879028864) (u:=269752) (v:=275051) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19937525760=879573154 :=
  positive_midpoint (a:=19931136000) (b:=19937525760) (c:=19944161280) (lo:=879303822) (mid:=879573154) (hi:=879852536) (u:=269332) (v:=279382) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19962961920=880645213 :=
  positive_midpoint (a:=19944161280) (b:=19962961920) (c:=19975618560) (lo:=879852536) (mid:=880645213) (hi:=881179305) (u:=792677) (v:=534092) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19956695040=880381483 :=
  positive_midpoint (a:=19944161280) (b:=19956695040) (c:=19962961920) (lo:=879852536) (mid:=880381483) (hi:=880645213) (u:=528947) (v:=263730) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19950801324=880132345 :=
  positive_midpoint (a:=19944161280) (b:=19950801324) (c:=19956695040) (lo:=879852536) (mid:=880132345) (hi:=880381483) (u:=279809) (v:=249138) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19968983040=880899032 :=
  positive_midpoint (a:=19962961920) (b:=19968983040) (c:=19975618560) (lo:=880645213) (mid:=880899032) (hi:=881179305) (u:=253819) (v:=280273) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20007444480=882520512 :=
  positive_midpoint (a:=19975618560) (b:=20007444480) (c:=20038656000) (lo:=881179305) (mid:=882520512) (hi:=883835902) (u:=1341207) (v:=1315390) b3200_3520 b3520_3840 (c3200 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19994419200=881971658 :=
  positive_midpoint (a:=19975618560) (b:=19994419200) (c:=20007444480) (lo:=881179305) (mid:=881971658) (hi:=882520512) (u:=792353) (v:=548854) b3200_3392 b3392_3520 (c3200 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19988275200=881712698 :=
  positive_midpoint (a:=19975618560) (b:=19988275200) (c:=19994419200) (lo:=881179305) (mid:=881712698) (hi:=881971658) (u:=533393) (v:=258960) b3200_3328 b3328_3392 (c3200 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19982008320=881448720 :=
  positive_midpoint (a:=19975618560) (b:=19982008320) (c:=19988275200) (lo:=881179305) (mid:=881448720) (hi:=881712698) (u:=269415) (v:=263978) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20000931840=882245936 :=
  positive_midpoint (a:=19994419200) (b:=20000931840) (c:=20007444480) (lo:=881971658) (mid:=882245936) (hi:=882520512) (u:=274278) (v:=274576) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20026073949=883305029 :=
  positive_midpoint (a:=20007444480) (b:=20026073949) (c:=20038656000) (lo:=882520512) (mid:=883305029) (hi:=883835902) (u:=784517) (v:=530873) b3520_3712 b3712_3840 (c3520 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20019732480=883037988 :=
  positive_midpoint (a:=20007444480) (b:=20019732480) (c:=20026073949) (lo:=882520512) (mid:=883037988) (hi:=883305029) (u:=517476) (v:=267041) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20013489092=882775089 :=
  positive_midpoint (a:=20007444480) (b:=20013489092) (c:=20019732480) (lo:=882520512) (mid:=882775089) (hi:=883037988) (u:=254577) (v:=262899) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20032634880=883581703 :=
  positive_midpoint (a:=20026073949) (b:=20032634880) (c:=20038656000) (lo:=883305029) (mid:=883581703) (hi:=883835902) (u:=276674) (v:=254199) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20102307840=886519743 :=
  positive_midpoint (a:=20038656000) (b:=20102307840) (c:=20160307200) (lo:=883835902) (mid:=886519743) (hi:=888963860) (u:=2683841) (v:=2444117) b3840_4480 b4480_5052 (c3840 h0 h1) (c5052 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20070481920=885177679 :=
  positive_midpoint (a:=20038656000) (b:=20070481920) (c:=20102307840) (lo:=883835902) (mid:=885177679) (hi:=886519743) (u:=1341777) (v:=1342064) b3840_4160 b4160_4480 (c3840 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20057702400=884638865 :=
  positive_midpoint (a:=20038656000) (b:=20057702400) (c:=20070481920) (lo:=883835902) (mid:=884638865) (hi:=885177679) (u:=802963) (v:=538814) b3840_4032 b4032_4160 (c3840 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20051189760=884364643 :=
  positive_midpoint (a:=20038656000) (b:=20051189760) (c:=20057702400) (lo:=883835902) (mid:=884364643) (hi:=884638865) (u:=528741) (v:=274222) b3840_3968 b3968_4032 (c3840 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20044922880=884100071 :=
  positive_midpoint (a:=20038656000) (b:=20044922880) (c:=20051189760) (lo:=883835902) (mid:=884100071) (hi:=884364643) (u:=264169) (v:=264572) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20064084687=884907938 :=
  positive_midpoint (a:=20057702400) (b:=20064084687) (c:=20070481920) (lo:=884638865) (mid:=884907938) (hi:=885177679) (u:=269073) (v:=269741) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20090019840=886001550 :=
  positive_midpoint (a:=20070481920) (b:=20090019840) (c:=20102307840) (lo:=885177679) (mid:=886001550) (hi:=886519743) (u:=823871) (v:=518193) b4160_4352 b4352_4480 (c4160 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20083507200=885727070 :=
  positive_midpoint (a:=20070481920) (b:=20083507200) (c:=20090019840) (lo:=885177679) (mid:=885727070) (hi:=886001550) (u:=549391) (v:=274480) b4160_4288 b4288_4352 (c4160 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20077117440=885457560 :=
  positive_midpoint (a:=20070481920) (b:=20077117440) (c:=20083507200) (lo:=885177679) (mid:=885457560) (hi:=885727070) (u:=279881) (v:=269510) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20096341863=886267858 :=
  positive_midpoint (a:=20090019840) (b:=20096341863) (c:=20102307840) (lo:=886001550) (mid:=886267858) (hi:=886519743) (u:=266308) (v:=251885) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20134379520=887870427 :=
  positive_midpoint (a:=20102307840) (b:=20134379520) (c:=20160307200) (lo:=886519743) (mid:=887870427) (hi:=888963860) (u:=1350684) (v:=1093433) b4480_4800 b4800_5052 (c4480 h0 h1) (c5052 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20121477120=887326975 :=
  positive_midpoint (a:=20102307840) (b:=20121477120) (c:=20134379520) (lo:=886519743) (mid:=887326975) (hi:=887870427) (u:=807232) (v:=543452) b4480_4672 b4672_4800 (c4480 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20115179518=887061871 :=
  positive_midpoint (a:=20102307840) (b:=20115179518) (c:=20121477120) (lo:=886519743) (mid:=887061871) (hi:=887326975) (u:=542128) (v:=265104) b4480_4608 b4608_4672 (c4480 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20108820480=886794116 :=
  positive_midpoint (a:=20102307840) (b:=20108820480) (c:=20115179518) (lo:=886519743) (mid:=886794116) (hi:=887061871) (u:=274373) (v:=267755) b4480_4544 b4544_4608 (c4480 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20127866880=887595700 :=
  positive_midpoint (a:=20121477120) (b:=20127866880) (c:=20134379520) (lo:=887326975) (mid:=887595700) (hi:=887870427) (u:=268725) (v:=274727) b4672_4736 b4736_4800 (c4672 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20147650560=888430187 :=
  positive_midpoint (a:=20134379520) (b:=20147650560) (c:=20160307200) (lo:=887870427) (mid:=888430187) (hi:=888963860) (u:=559760) (v:=533673) b4800_4928 b4928_5052 (c4800 h0 h1) (c5052 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20141270874=888161344 :=
  positive_midpoint (a:=20134379520) (b:=20141270874) (c:=20147650560) (lo:=887870427) (mid:=888161344) (hi:=888430187) (u:=290917) (v:=268843) b4800_4864 b4864_4928 (c4800 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 20153917440=888694564 :=
  positive_midpoint (a:=20147650560) (b:=20153917440) (c:=20160307200) (lo:=888430187) (mid:=888694564) (hi:=888963860) (u:=264377) (v:=269296) b4928_4992 b4992_5052 (c4928 h0 h1) (c5052 h0 h1) (by decide) (by decide)
end ConfirmedCensus19656990720To20160307200
