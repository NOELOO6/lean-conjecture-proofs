module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43312865280To43816181760Bounds0
import ConfirmedCensus43312865280To43816181760Bounds1
import ConfirmedCensus43312865280To43816181760Bounds10
import ConfirmedCensus43312865280To43816181760Bounds11
import ConfirmedCensus43312865280To43816181760Bounds12
import ConfirmedCensus43312865280To43816181760Bounds13
import ConfirmedCensus43312865280To43816181760Bounds14
import ConfirmedCensus43312865280To43816181760Bounds15
import ConfirmedCensus43312865280To43816181760Bounds16
import ConfirmedCensus43312865280To43816181760Bounds17
import ConfirmedCensus43312865280To43816181760Bounds18
import ConfirmedCensus43312865280To43816181760Bounds19
import ConfirmedCensus43312865280To43816181760Bounds2
import ConfirmedCensus43312865280To43816181760Bounds20
import ConfirmedCensus43312865280To43816181760Bounds21
import ConfirmedCensus43312865280To43816181760Bounds22
import ConfirmedCensus43312865280To43816181760Bounds23
import ConfirmedCensus43312865280To43816181760Bounds24
import ConfirmedCensus43312865280To43816181760Bounds25
import ConfirmedCensus43312865280To43816181760Bounds26
import ConfirmedCensus43312865280To43816181760Bounds27
import ConfirmedCensus43312865280To43816181760Bounds28
import ConfirmedCensus43312865280To43816181760Bounds29
import ConfirmedCensus43312865280To43816181760Bounds3
import ConfirmedCensus43312865280To43816181760Bounds30
import ConfirmedCensus43312865280To43816181760Bounds31
import ConfirmedCensus43312865280To43816181760Bounds32
import ConfirmedCensus43312865280To43816181760Bounds33
import ConfirmedCensus43312865280To43816181760Bounds34
import ConfirmedCensus43312865280To43816181760Bounds35
import ConfirmedCensus43312865280To43816181760Bounds36
import ConfirmedCensus43312865280To43816181760Bounds37
import ConfirmedCensus43312865280To43816181760Bounds38
import ConfirmedCensus43312865280To43816181760Bounds39
import ConfirmedCensus43312865280To43816181760Bounds4
import ConfirmedCensus43312865280To43816181760Bounds40
import ConfirmedCensus43312865280To43816181760Bounds41
import ConfirmedCensus43312865280To43816181760Bounds42
import ConfirmedCensus43312865280To43816181760Bounds43
import ConfirmedCensus43312865280To43816181760Bounds44
import ConfirmedCensus43312865280To43816181760Bounds45
import ConfirmedCensus43312865280To43816181760Bounds46
import ConfirmedCensus43312865280To43816181760Bounds47
import ConfirmedCensus43312865280To43816181760Bounds48
import ConfirmedCensus43312865280To43816181760Bounds49
import ConfirmedCensus43312865280To43816181760Bounds5
import ConfirmedCensus43312865280To43816181760Bounds50
import ConfirmedCensus43312865280To43816181760Bounds51
import ConfirmedCensus43312865280To43816181760Bounds52
import ConfirmedCensus43312865280To43816181760Bounds53
import ConfirmedCensus43312865280To43816181760Bounds54
import ConfirmedCensus43312865280To43816181760Bounds55
import ConfirmedCensus43312865280To43816181760Bounds56
import ConfirmedCensus43312865280To43816181760Bounds57
import ConfirmedCensus43312865280To43816181760Bounds58
import ConfirmedCensus43312865280To43816181760Bounds59
import ConfirmedCensus43312865280To43816181760Bounds6
import ConfirmedCensus43312865280To43816181760Bounds60
import ConfirmedCensus43312865280To43816181760Bounds61
import ConfirmedCensus43312865280To43816181760Bounds62
import ConfirmedCensus43312865280To43816181760Bounds63
import ConfirmedCensus43312865280To43816181760Bounds64
import ConfirmedCensus43312865280To43816181760Bounds65
import ConfirmedCensus43312865280To43816181760Bounds66
import ConfirmedCensus43312865280To43816181760Bounds67
import ConfirmedCensus43312865280To43816181760Bounds7
import ConfirmedCensus43312865280To43816181760Bounds8
import ConfirmedCensus43312865280To43816181760Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43312865280To43816181760
theorem b0_128 : Nat.count Nat.Prime 43312865280+601729 ≤ Nat.count Nat.Prime 43327610880 :=
  join_positive_delta (a:=43312865280) (b:=43320238080) (c:=43327610880) (u:=301014) (v:=300715) (w:=601729) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 43312865280+898474 ≤ Nat.count Nat.Prime 43334878945 :=
  join_positive_delta (a:=43312865280) (b:=43327610880) (c:=43334878945) (u:=601729) (v:=296745) (w:=898474) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 43334878945+616107 ≤ Nat.count Nat.Prime 43349975040 :=
  join_positive_delta (a:=43334878945) (b:=43342479360) (c:=43349975040) (u:=309744) (v:=306363) (w:=616107) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 43312865280+1514581 ≤ Nat.count Nat.Prime 43349975040 :=
  join_positive_delta (a:=43312865280) (b:=43334878945) (c:=43349975040) (u:=898474) (v:=616107) (w:=1514581) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 43349975040+622250 ≤ Nat.count Nat.Prime 43365212160 :=
  join_positive_delta (a:=43349975040) (b:=43357470720) (c:=43365212160) (u:=306157) (v:=316093) (w:=622250) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 43365212160+611977 ≤ Nat.count Nat.Prime 43380203520 :=
  join_positive_delta (a:=43365212160) (b:=43372584960) (c:=43380203520) (u:=300930) (v:=311047) (w:=611977) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 43349975040+1234227 ≤ Nat.count Nat.Prime 43380203520 :=
  join_positive_delta (a:=43349975040) (b:=43365212160) (c:=43380203520) (u:=622250) (v:=611977) (w:=1234227) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 43312865280+2748808 ≤ Nat.count Nat.Prime 43380203520 :=
  join_positive_delta (a:=43312865280) (b:=43349975040) (c:=43380203520) (u:=1514581) (v:=1234227) (w:=2748808) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 43380203520+607291 ≤ Nat.count Nat.Prime 43395072000 :=
  join_positive_delta (a:=43380203520) (b:=43387822080) (c:=43395072000) (u:=311347) (v:=295944) (w:=607291) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 43395072000+612121 ≤ Nat.count Nat.Prime 43410063360 :=
  join_positive_delta (a:=43395072000) (b:=43402813440) (c:=43410063360) (u:=316393) (v:=295728) (w:=612121) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 43380203520+1219412 ≤ Nat.count Nat.Prime 43410063360 :=
  join_positive_delta (a:=43380203520) (b:=43395072000) (c:=43410063360) (u:=607291) (v:=612121) (w:=1219412) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 43410063360+597155 ≤ Nat.count Nat.Prime 43424686080 :=
  join_positive_delta (a:=43410063360) (b:=43417313280) (c:=43424686080) (u:=296075) (v:=301080) (w:=597155) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 43424686080+602140 ≤ Nat.count Nat.Prime 43439431680 :=
  join_positive_delta (a:=43424686080) (b:=43432181760) (c:=43439431680) (u:=305797) (v:=296343) (w:=602140) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 43410063360+1199295 ≤ Nat.count Nat.Prime 43439431680 :=
  join_positive_delta (a:=43410063360) (b:=43424686080) (c:=43439431680) (u:=597155) (v:=602140) (w:=1199295) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 43380203520+2418707 ≤ Nat.count Nat.Prime 43439431680 :=
  join_positive_delta (a:=43380203520) (b:=43410063360) (c:=43439431680) (u:=1219412) (v:=1199295) (w:=2418707) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 43312865280+5167515 ≤ Nat.count Nat.Prime 43439431680 :=
  join_positive_delta (a:=43312865280) (b:=43380203520) (c:=43439431680) (u:=2748808) (v:=2418707) (w:=5167515) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 43439431680+616839 ≤ Nat.count Nat.Prime 43454545920 :=
  join_positive_delta (a:=43439431680) (b:=43447050240) (c:=43454545920) (u:=311321) (v:=305518) (w:=616839) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 43439431680+912738 ≤ Nat.count Nat.Prime 43461795840 :=
  join_positive_delta (a:=43439431680) (b:=43454545920) (c:=43461795840) (u:=616839) (v:=295899) (w:=912738) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 43461795840+612153 ≤ Nat.count Nat.Prime 43476787200 :=
  join_positive_delta (a:=43461795840) (b:=43469168640) (c:=43476787200) (u:=300910) (v:=311243) (w:=612153) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 43439431680+1524891 ≤ Nat.count Nat.Prime 43476787200 :=
  join_positive_delta (a:=43439431680) (b:=43461795840) (c:=43476787200) (u:=912738) (v:=612153) (w:=1524891) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 43476787200+601332 ≤ Nat.count Nat.Prime 43491532800 :=
  join_positive_delta (a:=43476787200) (b:=43484282880) (c:=43491532800) (u:=305638) (v:=295694) (w:=601332) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 43491532800+627576 ≤ Nat.count Nat.Prime 43506892800 :=
  join_positive_delta (a:=43491532800) (b:=43499151360) (c:=43506892800) (u:=311545) (v:=316031) (w:=627576) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 43476787200+1228908 ≤ Nat.count Nat.Prime 43506892800 :=
  join_positive_delta (a:=43476787200) (b:=43491532800) (c:=43506892800) (u:=601332) (v:=627576) (w:=1228908) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 43439431680+2753799 ≤ Nat.count Nat.Prime 43506892800 :=
  join_positive_delta (a:=43439431680) (b:=43476787200) (c:=43506892800) (u:=1524891) (v:=1228908) (w:=2753799) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 43506892800+600186 ≤ Nat.count Nat.Prime 43521593239 :=
  join_positive_delta (a:=43506892800) (b:=43514142720) (c:=43521593239) (u:=296064) (v:=304122) (w:=600186) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 43521593239+583883 ≤ Nat.count Nat.Prime 43535892480 :=
  join_positive_delta (a:=43521593239) (b:=43528642560) (c:=43535892480) (u:=287769) (v:=296114) (w:=583883) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 43506892800+1184069 ≤ Nat.count Nat.Prime 43535892480 :=
  join_positive_delta (a:=43506892800) (b:=43521593239) (c:=43535892480) (u:=600186) (v:=583883) (w:=1184069) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 43535892480+611411 ≤ Nat.count Nat.Prime 43550883840 :=
  join_positive_delta (a:=43535892480) (b:=43543511040) (c:=43550883840) (u:=310832) (v:=300579) (w:=611411) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 43550883840+596924 ≤ Nat.count Nat.Prime 43565506560 :=
  join_positive_delta (a:=43550883840) (b:=43558133760) (c:=43565506560) (u:=296037) (v:=300887) (w:=596924) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 43535892480+1208335 ≤ Nat.count Nat.Prime 43565506560 :=
  join_positive_delta (a:=43535892480) (b:=43550883840) (c:=43565506560) (u:=611411) (v:=596924) (w:=1208335) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 43506892800+2392404 ≤ Nat.count Nat.Prime 43565506560 :=
  join_positive_delta (a:=43506892800) (b:=43535892480) (c:=43565506560) (u:=1184069) (v:=1208335) (w:=2392404) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 43439431680+5146203 ≤ Nat.count Nat.Prime 43565506560 :=
  join_positive_delta (a:=43439431680) (b:=43506892800) (c:=43565506560) (u:=2753799) (v:=2392404) (w:=5146203) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 43312865280+10313718 ≤ Nat.count Nat.Prime 43565506560 :=
  join_positive_delta (a:=43312865280) (b:=43439431680) (c:=43565506560) (u:=5167515) (v:=5146203) (w:=10313718) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 43565506560+611875 ≤ Nat.count Nat.Prime 43580497920 :=
  join_positive_delta (a:=43565506560) (b:=43573002240) (c:=43580497920) (u:=306331) (v:=305544) (w:=611875) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 43565506560+918399 ≤ Nat.count Nat.Prime 43587993600 :=
  join_positive_delta (a:=43565506560) (b:=43580497920) (c:=43587993600) (u:=611875) (v:=306524) (w:=918399) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 43587993600+606442 ≤ Nat.count Nat.Prime 43602862080 :=
  join_positive_delta (a:=43587993600) (b:=43595366400) (c:=43602862080) (u:=300989) (v:=305453) (w:=606442) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 43565506560+1524841 ≤ Nat.count Nat.Prime 43602862080 :=
  join_positive_delta (a:=43565506560) (b:=43587993600) (c:=43602862080) (u:=918399) (v:=606442) (w:=1524841) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 43602862080+622327 ≤ Nat.count Nat.Prime 43618099200 :=
  join_positive_delta (a:=43602862080) (b:=43610480640) (c:=43618099200) (u:=310850) (v:=311477) (w:=622327) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 43618099200+591611 ≤ Nat.count Nat.Prime 43632599040 :=
  join_positive_delta (a:=43618099200) (b:=43625349120) (c:=43632599040) (u:=296140) (v:=295471) (w:=591611) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 43602862080+1213938 ≤ Nat.count Nat.Prime 43632599040 :=
  join_positive_delta (a:=43602862080) (b:=43618099200) (c:=43632599040) (u:=622327) (v:=591611) (w:=1213938) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 43565506560+2738779 ≤ Nat.count Nat.Prime 43632599040 :=
  join_positive_delta (a:=43565506560) (b:=43602862080) (c:=43632599040) (u:=1524841) (v:=1213938) (w:=2738779) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 43632599040+602196 ≤ Nat.count Nat.Prime 43647344640 :=
  join_positive_delta (a:=43632599040) (b:=43639971840) (c:=43647344640) (u:=300957) (v:=301239) (w:=602196) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 43647344640+626920 ≤ Nat.count Nat.Prime 43662704640 :=
  join_positive_delta (a:=43647344640) (b:=43654963200) (c:=43662704640) (u:=310675) (v:=316245) (w:=626920) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 43632599040+1229116 ≤ Nat.count Nat.Prime 43662704640 :=
  join_positive_delta (a:=43632599040) (b:=43647344640) (c:=43662704640) (u:=602196) (v:=626920) (w:=1229116) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 43662704640+607345 ≤ Nat.count Nat.Prime 43677573120 :=
  join_positive_delta (a:=43662704640) (b:=43670219967) (c:=43677573120) (u:=306886) (v:=300459) (w:=607345) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 43677573120+601752 ≤ Nat.count Nat.Prime 43692318720 :=
  join_positive_delta (a:=43677573120) (b:=43685068800) (c:=43692318720) (u:=306118) (v:=295634) (w:=601752) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 43662704640+1209097 ≤ Nat.count Nat.Prime 43692318720 :=
  join_positive_delta (a:=43662704640) (b:=43677573120) (c:=43692318720) (u:=607345) (v:=601752) (w:=1209097) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 43632599040+2438213 ≤ Nat.count Nat.Prime 43692318720 :=
  join_positive_delta (a:=43632599040) (b:=43662704640) (c:=43692318720) (u:=1229116) (v:=1209097) (w:=2438213) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 43565506560+5176992 ≤ Nat.count Nat.Prime 43692318720 :=
  join_positive_delta (a:=43565506560) (b:=43632599040) (c:=43692318720) (u:=2738779) (v:=2438213) (w:=5176992) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 43692318720+602016 ≤ Nat.count Nat.Prime 43707064320 :=
  join_positive_delta (a:=43692318720) (b:=43699568640) (c:=43707064320) (u:=295700) (v:=306316) (w:=602016) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 43692318720+907929 ≤ Nat.count Nat.Prime 43714560000 :=
  join_positive_delta (a:=43692318720) (b:=43707064320) (c:=43714560000) (u:=602016) (v:=305913) (w:=907929) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 43714560000+612093 ≤ Nat.count Nat.Prime 43729551360 :=
  join_positive_delta (a:=43714560000) (b:=43721932800) (c:=43729551360) (u:=301079) (v:=311014) (w:=612093) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 43692318720+1520022 ≤ Nat.count Nat.Prime 43729551360 :=
  join_positive_delta (a:=43692318720) (b:=43714560000) (c:=43729551360) (u:=907929) (v:=612093) (w:=1520022) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 43729551360+606473 ≤ Nat.count Nat.Prime 43744419840 :=
  join_positive_delta (a:=43729551360) (b:=43737169920) (c:=43744419840) (u:=310590) (v:=295883) (w:=606473) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 43744419840+607009 ≤ Nat.count Nat.Prime 43759288320 :=
  join_positive_delta (a:=43744419840) (b:=43751792640) (c:=43759288320) (u:=301473) (v:=305536) (w:=607009) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 43729551360+1213482 ≤ Nat.count Nat.Prime 43759288320 :=
  join_positive_delta (a:=43729551360) (b:=43744419840) (c:=43759288320) (u:=606473) (v:=607009) (w:=1213482) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 43692318720+2733504 ≤ Nat.count Nat.Prime 43759288320 :=
  join_positive_delta (a:=43692318720) (b:=43729551360) (c:=43759288320) (u:=1520022) (v:=1213482) (w:=2733504) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 43759288320+597145 ≤ Nat.count Nat.Prime 43773911040 :=
  join_positive_delta (a:=43759288320) (b:=43766661120) (c:=43773911040) (u:=301483) (v:=295662) (w:=597145) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 43773911040+611735 ≤ Nat.count Nat.Prime 43788902400 :=
  join_positive_delta (a:=43773911040) (b:=43781160960) (c:=43788902400) (u:=295682) (v:=316053) (w:=611735) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 43759288320+1208880 ≤ Nat.count Nat.Prime 43788902400 :=
  join_positive_delta (a:=43759288320) (b:=43773911040) (c:=43788902400) (u:=597145) (v:=611735) (w:=1208880) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 43788902400+597231 ≤ Nat.count Nat.Prime 43803525120 :=
  join_positive_delta (a:=43788902400) (b:=43796152320) (c:=43803525120) (u:=296027) (v:=301204) (w:=597231) b4096_4160 b4160_4224 (by decide)
theorem b4224_4331 : Nat.count Nat.Prime 43803525120+516831 ≤ Nat.count Nat.Prime 43816181760 :=
  join_positive_delta (a:=43803525120) (b:=43811143680) (c:=43816181760) (u:=310969) (v:=205862) (w:=516831) b4224_4288 b4288_4331 (by decide)
theorem b4096_4331 : Nat.count Nat.Prime 43788902400+1114062 ≤ Nat.count Nat.Prime 43816181760 :=
  join_positive_delta (a:=43788902400) (b:=43803525120) (c:=43816181760) (u:=597231) (v:=516831) (w:=1114062) b4096_4224 b4224_4331 (by decide)
theorem b3840_4331 : Nat.count Nat.Prime 43759288320+2322942 ≤ Nat.count Nat.Prime 43816181760 :=
  join_positive_delta (a:=43759288320) (b:=43788902400) (c:=43816181760) (u:=1208880) (v:=1114062) (w:=2322942) b3840_4096 b4096_4331 (by decide)
theorem b3264_4331 : Nat.count Nat.Prime 43692318720+5056446 ≤ Nat.count Nat.Prime 43816181760 :=
  join_positive_delta (a:=43692318720) (b:=43759288320) (c:=43816181760) (u:=2733504) (v:=2322942) (w:=5056446) b3264_3840 b3840_4331 (by decide)
theorem b2176_4331 : Nat.count Nat.Prime 43565506560+10233438 ≤ Nat.count Nat.Prime 43816181760 :=
  join_positive_delta (a:=43565506560) (b:=43692318720) (c:=43816181760) (u:=5176992) (v:=5056446) (w:=10233438) b2176_3264 b3264_4331 (by decide)
theorem b0_4331 : Nat.count Nat.Prime 43312865280+20547156 ≤ Nat.count Nat.Prime 43816181760 :=
  join_positive_delta (a:=43312865280) (b:=43565506560) (c:=43816181760) (u:=10313718) (v:=10233438) (w:=20547156) b0_2176 b2176_4331 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43312865280=1847434448 := h0
theorem c4331 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43816181760=1867981604 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43565506560=1857748166 :=
  positive_midpoint (a:=43312865280) (b:=43565506560) (c:=43816181760) (lo:=1847434448) (mid:=1857748166) (hi:=1867981604) (u:=10313718) (v:=10233438) b0_2176 b2176_4331 (c0 h0 h1) (c4331 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43439431680=1852601963 :=
  positive_midpoint (a:=43312865280) (b:=43439431680) (c:=43565506560) (lo:=1847434448) (mid:=1852601963) (hi:=1857748166) (u:=5167515) (v:=5146203) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43380203520=1850183256 :=
  positive_midpoint (a:=43312865280) (b:=43380203520) (c:=43439431680) (lo:=1847434448) (mid:=1850183256) (hi:=1852601963) (u:=2748808) (v:=2418707) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349975040=1848949029 :=
  positive_midpoint (a:=43312865280) (b:=43349975040) (c:=43380203520) (lo:=1847434448) (mid:=1848949029) (hi:=1850183256) (u:=1514581) (v:=1234227) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334878945=1848332922 :=
  positive_midpoint (a:=43312865280) (b:=43334878945) (c:=43349975040) (lo:=1847434448) (mid:=1848332922) (hi:=1848949029) (u:=898474) (v:=616107) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327610880=1848036177 :=
  positive_midpoint (a:=43312865280) (b:=43327610880) (c:=43334878945) (lo:=1847434448) (mid:=1848036177) (hi:=1848332922) (u:=601729) (v:=296745) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43320238080=1847735462 :=
  positive_midpoint (a:=43312865280) (b:=43320238080) (c:=43327610880) (lo:=1847434448) (mid:=1847735462) (hi:=1848036177) (u:=301014) (v:=300715) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342479360=1848642666 :=
  positive_midpoint (a:=43334878945) (b:=43342479360) (c:=43349975040) (lo:=1848332922) (mid:=1848642666) (hi:=1848949029) (u:=309744) (v:=306363) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43365212160=1849571279 :=
  positive_midpoint (a:=43349975040) (b:=43365212160) (c:=43380203520) (lo:=1848949029) (mid:=1849571279) (hi:=1850183256) (u:=622250) (v:=611977) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43357470720=1849255186 :=
  positive_midpoint (a:=43349975040) (b:=43357470720) (c:=43365212160) (lo:=1848949029) (mid:=1849255186) (hi:=1849571279) (u:=306157) (v:=316093) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43372584960=1849872209 :=
  positive_midpoint (a:=43365212160) (b:=43372584960) (c:=43380203520) (lo:=1849571279) (mid:=1849872209) (hi:=1850183256) (u:=300930) (v:=311047) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43410063360=1851402668 :=
  positive_midpoint (a:=43380203520) (b:=43410063360) (c:=43439431680) (lo:=1850183256) (mid:=1851402668) (hi:=1852601963) (u:=1219412) (v:=1199295) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43395072000=1850790547 :=
  positive_midpoint (a:=43380203520) (b:=43395072000) (c:=43410063360) (lo:=1850183256) (mid:=1850790547) (hi:=1851402668) (u:=607291) (v:=612121) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43387822080=1850494603 :=
  positive_midpoint (a:=43380203520) (b:=43387822080) (c:=43395072000) (lo:=1850183256) (mid:=1850494603) (hi:=1850790547) (u:=311347) (v:=295944) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43402813440=1851106940 :=
  positive_midpoint (a:=43395072000) (b:=43402813440) (c:=43410063360) (lo:=1850790547) (mid:=1851106940) (hi:=1851402668) (u:=316393) (v:=295728) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43424686080=1851999823 :=
  positive_midpoint (a:=43410063360) (b:=43424686080) (c:=43439431680) (lo:=1851402668) (mid:=1851999823) (hi:=1852601963) (u:=597155) (v:=602140) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43417313280=1851698743 :=
  positive_midpoint (a:=43410063360) (b:=43417313280) (c:=43424686080) (lo:=1851402668) (mid:=1851698743) (hi:=1851999823) (u:=296075) (v:=301080) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43432181760=1852305620 :=
  positive_midpoint (a:=43424686080) (b:=43432181760) (c:=43439431680) (lo:=1851999823) (mid:=1852305620) (hi:=1852601963) (u:=305797) (v:=296343) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43506892800=1855355762 :=
  positive_midpoint (a:=43439431680) (b:=43506892800) (c:=43565506560) (lo:=1852601963) (mid:=1855355762) (hi:=1857748166) (u:=2753799) (v:=2392404) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43476787200=1854126854 :=
  positive_midpoint (a:=43439431680) (b:=43476787200) (c:=43506892800) (lo:=1852601963) (mid:=1854126854) (hi:=1855355762) (u:=1524891) (v:=1228908) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43461795840=1853514701 :=
  positive_midpoint (a:=43439431680) (b:=43461795840) (c:=43476787200) (lo:=1852601963) (mid:=1853514701) (hi:=1854126854) (u:=912738) (v:=612153) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43454545920=1853218802 :=
  positive_midpoint (a:=43439431680) (b:=43454545920) (c:=43461795840) (lo:=1852601963) (mid:=1853218802) (hi:=1853514701) (u:=616839) (v:=295899) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43447050240=1852913284 :=
  positive_midpoint (a:=43439431680) (b:=43447050240) (c:=43454545920) (lo:=1852601963) (mid:=1852913284) (hi:=1853218802) (u:=311321) (v:=305518) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43469168640=1853815611 :=
  positive_midpoint (a:=43461795840) (b:=43469168640) (c:=43476787200) (lo:=1853514701) (mid:=1853815611) (hi:=1854126854) (u:=300910) (v:=311243) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43491532800=1854728186 :=
  positive_midpoint (a:=43476787200) (b:=43491532800) (c:=43506892800) (lo:=1854126854) (mid:=1854728186) (hi:=1855355762) (u:=601332) (v:=627576) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43484282880=1854432492 :=
  positive_midpoint (a:=43476787200) (b:=43484282880) (c:=43491532800) (lo:=1854126854) (mid:=1854432492) (hi:=1854728186) (u:=305638) (v:=295694) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43499151360=1855039731 :=
  positive_midpoint (a:=43491532800) (b:=43499151360) (c:=43506892800) (lo:=1854728186) (mid:=1855039731) (hi:=1855355762) (u:=311545) (v:=316031) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43535892480=1856539831 :=
  positive_midpoint (a:=43506892800) (b:=43535892480) (c:=43565506560) (lo:=1855355762) (mid:=1856539831) (hi:=1857748166) (u:=1184069) (v:=1208335) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43521593239=1855955948 :=
  positive_midpoint (a:=43506892800) (b:=43521593239) (c:=43535892480) (lo:=1855355762) (mid:=1855955948) (hi:=1856539831) (u:=600186) (v:=583883) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43514142720=1855651826 :=
  positive_midpoint (a:=43506892800) (b:=43514142720) (c:=43521593239) (lo:=1855355762) (mid:=1855651826) (hi:=1855955948) (u:=296064) (v:=304122) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43528642560=1856243717 :=
  positive_midpoint (a:=43521593239) (b:=43528642560) (c:=43535892480) (lo:=1855955948) (mid:=1856243717) (hi:=1856539831) (u:=287769) (v:=296114) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43550883840=1857151242 :=
  positive_midpoint (a:=43535892480) (b:=43550883840) (c:=43565506560) (lo:=1856539831) (mid:=1857151242) (hi:=1857748166) (u:=611411) (v:=596924) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43543511040=1856850663 :=
  positive_midpoint (a:=43535892480) (b:=43543511040) (c:=43550883840) (lo:=1856539831) (mid:=1856850663) (hi:=1857151242) (u:=310832) (v:=300579) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43558133760=1857447279 :=
  positive_midpoint (a:=43550883840) (b:=43558133760) (c:=43565506560) (lo:=1857151242) (mid:=1857447279) (hi:=1857748166) (u:=296037) (v:=300887) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43692318720=1862925158 :=
  positive_midpoint (a:=43565506560) (b:=43692318720) (c:=43816181760) (lo:=1857748166) (mid:=1862925158) (hi:=1867981604) (u:=5176992) (v:=5056446) b2176_3264 b3264_4331 (c2176 h0 h1) (c4331 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43632599040=1860486945 :=
  positive_midpoint (a:=43565506560) (b:=43632599040) (c:=43692318720) (lo:=1857748166) (mid:=1860486945) (hi:=1862925158) (u:=2738779) (v:=2438213) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43602862080=1859273007 :=
  positive_midpoint (a:=43565506560) (b:=43602862080) (c:=43632599040) (lo:=1857748166) (mid:=1859273007) (hi:=1860486945) (u:=1524841) (v:=1213938) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43587993600=1858666565 :=
  positive_midpoint (a:=43565506560) (b:=43587993600) (c:=43602862080) (lo:=1857748166) (mid:=1858666565) (hi:=1859273007) (u:=918399) (v:=606442) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43580497920=1858360041 :=
  positive_midpoint (a:=43565506560) (b:=43580497920) (c:=43587993600) (lo:=1857748166) (mid:=1858360041) (hi:=1858666565) (u:=611875) (v:=306524) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43573002240=1858054497 :=
  positive_midpoint (a:=43565506560) (b:=43573002240) (c:=43580497920) (lo:=1857748166) (mid:=1858054497) (hi:=1858360041) (u:=306331) (v:=305544) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43595366400=1858967554 :=
  positive_midpoint (a:=43587993600) (b:=43595366400) (c:=43602862080) (lo:=1858666565) (mid:=1858967554) (hi:=1859273007) (u:=300989) (v:=305453) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43618099200=1859895334 :=
  positive_midpoint (a:=43602862080) (b:=43618099200) (c:=43632599040) (lo:=1859273007) (mid:=1859895334) (hi:=1860486945) (u:=622327) (v:=591611) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43610480640=1859583857 :=
  positive_midpoint (a:=43602862080) (b:=43610480640) (c:=43618099200) (lo:=1859273007) (mid:=1859583857) (hi:=1859895334) (u:=310850) (v:=311477) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43625349120=1860191474 :=
  positive_midpoint (a:=43618099200) (b:=43625349120) (c:=43632599040) (lo:=1859895334) (mid:=1860191474) (hi:=1860486945) (u:=296140) (v:=295471) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43662704640=1861716061 :=
  positive_midpoint (a:=43632599040) (b:=43662704640) (c:=43692318720) (lo:=1860486945) (mid:=1861716061) (hi:=1862925158) (u:=1229116) (v:=1209097) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43647344640=1861089141 :=
  positive_midpoint (a:=43632599040) (b:=43647344640) (c:=43662704640) (lo:=1860486945) (mid:=1861089141) (hi:=1861716061) (u:=602196) (v:=626920) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43639971840=1860787902 :=
  positive_midpoint (a:=43632599040) (b:=43639971840) (c:=43647344640) (lo:=1860486945) (mid:=1860787902) (hi:=1861089141) (u:=300957) (v:=301239) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43654963200=1861399816 :=
  positive_midpoint (a:=43647344640) (b:=43654963200) (c:=43662704640) (lo:=1861089141) (mid:=1861399816) (hi:=1861716061) (u:=310675) (v:=316245) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43677573120=1862323406 :=
  positive_midpoint (a:=43662704640) (b:=43677573120) (c:=43692318720) (lo:=1861716061) (mid:=1862323406) (hi:=1862925158) (u:=607345) (v:=601752) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43670219967=1862022947 :=
  positive_midpoint (a:=43662704640) (b:=43670219967) (c:=43677573120) (lo:=1861716061) (mid:=1862022947) (hi:=1862323406) (u:=306886) (v:=300459) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43685068800=1862629524 :=
  positive_midpoint (a:=43677573120) (b:=43685068800) (c:=43692318720) (lo:=1862323406) (mid:=1862629524) (hi:=1862925158) (u:=306118) (v:=295634) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43759288320=1865658662 :=
  positive_midpoint (a:=43692318720) (b:=43759288320) (c:=43816181760) (lo:=1862925158) (mid:=1865658662) (hi:=1867981604) (u:=2733504) (v:=2322942) b3264_3840 b3840_4331 (c3264 h0 h1) (c4331 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43729551360=1864445180 :=
  positive_midpoint (a:=43692318720) (b:=43729551360) (c:=43759288320) (lo:=1862925158) (mid:=1864445180) (hi:=1865658662) (u:=1520022) (v:=1213482) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43714560000=1863833087 :=
  positive_midpoint (a:=43692318720) (b:=43714560000) (c:=43729551360) (lo:=1862925158) (mid:=1863833087) (hi:=1864445180) (u:=907929) (v:=612093) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43707064320=1863527174 :=
  positive_midpoint (a:=43692318720) (b:=43707064320) (c:=43714560000) (lo:=1862925158) (mid:=1863527174) (hi:=1863833087) (u:=602016) (v:=305913) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43699568640=1863220858 :=
  positive_midpoint (a:=43692318720) (b:=43699568640) (c:=43707064320) (lo:=1862925158) (mid:=1863220858) (hi:=1863527174) (u:=295700) (v:=306316) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43721932800=1864134166 :=
  positive_midpoint (a:=43714560000) (b:=43721932800) (c:=43729551360) (lo:=1863833087) (mid:=1864134166) (hi:=1864445180) (u:=301079) (v:=311014) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43744419840=1865051653 :=
  positive_midpoint (a:=43729551360) (b:=43744419840) (c:=43759288320) (lo:=1864445180) (mid:=1865051653) (hi:=1865658662) (u:=606473) (v:=607009) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43737169920=1864755770 :=
  positive_midpoint (a:=43729551360) (b:=43737169920) (c:=43744419840) (lo:=1864445180) (mid:=1864755770) (hi:=1865051653) (u:=310590) (v:=295883) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43751792640=1865353126 :=
  positive_midpoint (a:=43744419840) (b:=43751792640) (c:=43759288320) (lo:=1865051653) (mid:=1865353126) (hi:=1865658662) (u:=301473) (v:=305536) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43788902400=1866867542 :=
  positive_midpoint (a:=43759288320) (b:=43788902400) (c:=43816181760) (lo:=1865658662) (mid:=1866867542) (hi:=1867981604) (u:=1208880) (v:=1114062) b3840_4096 b4096_4331 (c3840 h0 h1) (c4331 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43773911040=1866255807 :=
  positive_midpoint (a:=43759288320) (b:=43773911040) (c:=43788902400) (lo:=1865658662) (mid:=1866255807) (hi:=1866867542) (u:=597145) (v:=611735) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43766661120=1865960145 :=
  positive_midpoint (a:=43759288320) (b:=43766661120) (c:=43773911040) (lo:=1865658662) (mid:=1865960145) (hi:=1866255807) (u:=301483) (v:=295662) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43781160960=1866551489 :=
  positive_midpoint (a:=43773911040) (b:=43781160960) (c:=43788902400) (lo:=1866255807) (mid:=1866551489) (hi:=1866867542) (u:=295682) (v:=316053) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43803525120=1867464773 :=
  positive_midpoint (a:=43788902400) (b:=43803525120) (c:=43816181760) (lo:=1866867542) (mid:=1867464773) (hi:=1867981604) (u:=597231) (v:=516831) b4096_4224 b4224_4331 (c4096 h0 h1) (c4331 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43796152320=1867163569 :=
  positive_midpoint (a:=43788902400) (b:=43796152320) (c:=43803525120) (lo:=1866867542) (mid:=1867163569) (hi:=1867464773) (u:=296027) (v:=301204) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43811143680=1867775742 :=
  positive_midpoint (a:=43803525120) (b:=43811143680) (c:=43816181760) (lo:=1867464773) (mid:=1867775742) (hi:=1867981604) (u:=310969) (v:=205862) b4224_4288 b4288_4331 (c4224 h0 h1) (c4331 h0 h1) (by decide) (by decide)
end ConfirmedCensus43312865280To43816181760
