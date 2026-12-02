module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Bounds0
import ConfirmedCensus21166940160To21670256640Bounds1
import ConfirmedCensus21166940160To21670256640Bounds10
import ConfirmedCensus21166940160To21670256640Bounds11
import ConfirmedCensus21166940160To21670256640Bounds12
import ConfirmedCensus21166940160To21670256640Bounds13
import ConfirmedCensus21166940160To21670256640Bounds14
import ConfirmedCensus21166940160To21670256640Bounds15
import ConfirmedCensus21166940160To21670256640Bounds16
import ConfirmedCensus21166940160To21670256640Bounds17
import ConfirmedCensus21166940160To21670256640Bounds18
import ConfirmedCensus21166940160To21670256640Bounds19
import ConfirmedCensus21166940160To21670256640Bounds2
import ConfirmedCensus21166940160To21670256640Bounds20
import ConfirmedCensus21166940160To21670256640Bounds21
import ConfirmedCensus21166940160To21670256640Bounds22
import ConfirmedCensus21166940160To21670256640Bounds23
import ConfirmedCensus21166940160To21670256640Bounds24
import ConfirmedCensus21166940160To21670256640Bounds25
import ConfirmedCensus21166940160To21670256640Bounds26
import ConfirmedCensus21166940160To21670256640Bounds27
import ConfirmedCensus21166940160To21670256640Bounds28
import ConfirmedCensus21166940160To21670256640Bounds29
import ConfirmedCensus21166940160To21670256640Bounds3
import ConfirmedCensus21166940160To21670256640Bounds30
import ConfirmedCensus21166940160To21670256640Bounds31
import ConfirmedCensus21166940160To21670256640Bounds32
import ConfirmedCensus21166940160To21670256640Bounds33
import ConfirmedCensus21166940160To21670256640Bounds34
import ConfirmedCensus21166940160To21670256640Bounds35
import ConfirmedCensus21166940160To21670256640Bounds36
import ConfirmedCensus21166940160To21670256640Bounds37
import ConfirmedCensus21166940160To21670256640Bounds38
import ConfirmedCensus21166940160To21670256640Bounds39
import ConfirmedCensus21166940160To21670256640Bounds4
import ConfirmedCensus21166940160To21670256640Bounds40
import ConfirmedCensus21166940160To21670256640Bounds41
import ConfirmedCensus21166940160To21670256640Bounds42
import ConfirmedCensus21166940160To21670256640Bounds43
import ConfirmedCensus21166940160To21670256640Bounds44
import ConfirmedCensus21166940160To21670256640Bounds45
import ConfirmedCensus21166940160To21670256640Bounds46
import ConfirmedCensus21166940160To21670256640Bounds47
import ConfirmedCensus21166940160To21670256640Bounds48
import ConfirmedCensus21166940160To21670256640Bounds49
import ConfirmedCensus21166940160To21670256640Bounds5
import ConfirmedCensus21166940160To21670256640Bounds50
import ConfirmedCensus21166940160To21670256640Bounds51
import ConfirmedCensus21166940160To21670256640Bounds52
import ConfirmedCensus21166940160To21670256640Bounds53
import ConfirmedCensus21166940160To21670256640Bounds54
import ConfirmedCensus21166940160To21670256640Bounds55
import ConfirmedCensus21166940160To21670256640Bounds56
import ConfirmedCensus21166940160To21670256640Bounds57
import ConfirmedCensus21166940160To21670256640Bounds58
import ConfirmedCensus21166940160To21670256640Bounds59
import ConfirmedCensus21166940160To21670256640Bounds6
import ConfirmedCensus21166940160To21670256640Bounds60
import ConfirmedCensus21166940160To21670256640Bounds61
import ConfirmedCensus21166940160To21670256640Bounds62
import ConfirmedCensus21166940160To21670256640Bounds63
import ConfirmedCensus21166940160To21670256640Bounds64
import ConfirmedCensus21166940160To21670256640Bounds65
import ConfirmedCensus21166940160To21670256640Bounds66
import ConfirmedCensus21166940160To21670256640Bounds67
import ConfirmedCensus21166940160To21670256640Bounds68
import ConfirmedCensus21166940160To21670256640Bounds69
import ConfirmedCensus21166940160To21670256640Bounds7
import ConfirmedCensus21166940160To21670256640Bounds70
import ConfirmedCensus21166940160To21670256640Bounds71
import ConfirmedCensus21166940160To21670256640Bounds72
import ConfirmedCensus21166940160To21670256640Bounds73
import ConfirmedCensus21166940160To21670256640Bounds74
import ConfirmedCensus21166940160To21670256640Bounds75
import ConfirmedCensus21166940160To21670256640Bounds76
import ConfirmedCensus21166940160To21670256640Bounds77
import ConfirmedCensus21166940160To21670256640Bounds8
import ConfirmedCensus21166940160To21670256640Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem b0_128 : Nat.count Nat.Prime 21166940160+542921 ≤ Nat.count Nat.Prime 21179842560 :=
  join_positive_delta (a:=21166940160) (b:=21173329920) (c:=21179842560) (u:=269259) (v:=273662) (w:=542921) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 21166940160+811278 ≤ Nat.count Nat.Prime 21186232320 :=
  join_positive_delta (a:=21166940160) (b:=21179842560) (c:=21186232320) (u:=542921) (v:=268357) (w:=811278) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 21186232320+547301 ≤ Nat.count Nat.Prime 21199257600 :=
  join_positive_delta (a:=21186232320) (b:=21192744960) (c:=21199257600) (u:=273929) (v:=273372) (w:=547301) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 21166940160+1358579 ≤ Nat.count Nat.Prime 21199257600 :=
  join_positive_delta (a:=21166940160) (b:=21186232320) (c:=21199257600) (u:=811278) (v:=547301) (w:=1358579) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 21199257600+527167 ≤ Nat.count Nat.Prime 21211791360 :=
  join_positive_delta (a:=21199257600) (b:=21205401600) (c:=21211791360) (u:=258683) (v:=268484) (w:=527167) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 21199257600+816519 ≤ Nat.count Nat.Prime 21218672640 :=
  join_positive_delta (a:=21199257600) (b:=21211791360) (c:=21218672640) (u:=527167) (v:=289352) (w:=816519) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 21218672640+543033 ≤ Nat.count Nat.Prime 21231575040 :=
  join_positive_delta (a:=21218672640) (b:=21224939520) (c:=21231575040) (u:=263767) (v:=279266) (w:=543033) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 21199257600+1359552 ≤ Nat.count Nat.Prime 21231575040 :=
  join_positive_delta (a:=21199257600) (b:=21218672640) (c:=21231575040) (u:=816519) (v:=543033) (w:=1359552) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 21166940160+2718131 ≤ Nat.count Nat.Prime 21231575040 :=
  join_positive_delta (a:=21166940160) (b:=21199257600) (c:=21231575040) (u:=1358579) (v:=1359552) (w:=2718131) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 21231575040+542624 ≤ Nat.count Nat.Prime 21244477440 :=
  join_positive_delta (a:=21231575040) (b:=21237841920) (c:=21244477440) (u:=263422) (v:=279202) (w:=542624) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 21231575040+806230 ≤ Nat.count Nat.Prime 21250744320 :=
  join_positive_delta (a:=21231575040) (b:=21244477440) (c:=21250744320) (u:=542624) (v:=263606) (w:=806230) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 21250744320+526818 ≤ Nat.count Nat.Prime 21263278080 :=
  join_positive_delta (a:=21250744320) (b:=21257011200) (c:=21263278080) (u:=263601) (v:=263217) (w:=526818) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 21231575040+1333048 ≤ Nat.count Nat.Prime 21263278080 :=
  join_positive_delta (a:=21231575040) (b:=21250744320) (c:=21263278080) (u:=806230) (v:=526818) (w:=1333048) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 21263278080+538059 ≤ Nat.count Nat.Prime 21276057600 :=
  join_positive_delta (a:=21263278080) (b:=21269544960) (c:=21276057600) (u:=263573) (v:=274486) (w:=538059) b960_1024 b1024_1088 (by decide)
theorem b960_1152 : Nat.count Nat.Prime 21263278080+817403 ≤ Nat.count Nat.Prime 21282693120 :=
  join_positive_delta (a:=21263278080) (b:=21276057600) (c:=21282693120) (u:=538059) (v:=279344) (w:=817403) b960_1088 b1088_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 21282693120+542317 ≤ Nat.count Nat.Prime 21295595520 :=
  join_positive_delta (a:=21282693120) (b:=21289142751) (c:=21295595520) (u:=271040) (v:=271277) (w:=542317) b1152_1216 b1216_1280 (by decide)
theorem b960_1280 : Nat.count Nat.Prime 21263278080+1359720 ≤ Nat.count Nat.Prime 21295595520 :=
  join_positive_delta (a:=21263278080) (b:=21282693120) (c:=21295595520) (u:=817403) (v:=542317) (w:=1359720) b960_1152 b1152_1280 (by decide)
theorem b640_1280 : Nat.count Nat.Prime 21231575040+2692768 ≤ Nat.count Nat.Prime 21295595520 :=
  join_positive_delta (a:=21231575040) (b:=21263278080) (c:=21295595520) (u:=1333048) (v:=1359720) (w:=2692768) b640_960 b960_1280 (by decide)
theorem b0_1280 : Nat.count Nat.Prime 21166940160+5410899 ≤ Nat.count Nat.Prime 21295595520 :=
  join_positive_delta (a:=21166940160) (b:=21231575040) (c:=21295595520) (u:=2718131) (v:=2692768) (w:=5410899) b0_640 b640_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 21295595520+562608 ≤ Nat.count Nat.Prime 21308989440 :=
  join_positive_delta (a:=21295595520) (b:=21302475987) (c:=21308989440) (u:=288889) (v:=273719) (w:=562608) b1280_1344 b1344_1408 (by decide)
theorem b1280_1472 : Nat.count Nat.Prime 21295595520+831392 ≤ Nat.count Nat.Prime 21315379200 :=
  join_positive_delta (a:=21295595520) (b:=21308989440) (c:=21315379200) (u:=562608) (v:=268784) (w:=831392) b1280_1408 b1408_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 21315379200+557713 ≤ Nat.count Nat.Prime 21328650240 :=
  join_positive_delta (a:=21315379200) (b:=21322260480) (c:=21328650240) (u:=289119) (v:=268594) (w:=557713) b1472_1536 b1536_1600 (by decide)
theorem b1280_1600 : Nat.count Nat.Prime 21295595520+1389105 ≤ Nat.count Nat.Prime 21328650240 :=
  join_positive_delta (a:=21295595520) (b:=21315379200) (c:=21328650240) (u:=831392) (v:=557713) (w:=1389105) b1280_1472 b1472_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 21328650240+522254 ≤ Nat.count Nat.Prime 21341061120 :=
  join_positive_delta (a:=21328650240) (b:=21335162880) (c:=21341061120) (u:=273674) (v:=248580) (w:=522254) b1600_1664 b1664_1728 (by decide)
theorem b1600_1792 : Nat.count Nat.Prime 21328650240+792515 ≤ Nat.count Nat.Prime 21347496686 :=
  join_positive_delta (a:=21328650240) (b:=21341061120) (c:=21347496686) (u:=522254) (v:=270261) (w:=792515) b1600_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 21347496686+561338 ≤ Nat.count Nat.Prime 21360844800 :=
  join_positive_delta (a:=21347496686) (b:=21354334610) (c:=21360844800) (u:=287882) (v:=273456) (w:=561338) b1792_1856 b1856_1920 (by decide)
theorem b1600_1920 : Nat.count Nat.Prime 21328650240+1353853 ≤ Nat.count Nat.Prime 21360844800 :=
  join_positive_delta (a:=21328650240) (b:=21347496686) (c:=21360844800) (u:=792515) (v:=561338) (w:=1353853) b1600_1792 b1792_1920 (by decide)
theorem b1280_1920 : Nat.count Nat.Prime 21295595520+2742958 ≤ Nat.count Nat.Prime 21360844800 :=
  join_positive_delta (a:=21295595520) (b:=21328650240) (c:=21360844800) (u:=1389105) (v:=1353853) (w:=2742958) b1280_1600 b1600_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 21360844800+526615 ≤ Nat.count Nat.Prime 21373378560 :=
  join_positive_delta (a:=21360844800) (b:=21367019152) (c:=21373378560) (u:=259367) (v:=267248) (w:=526615) b1920_1984 b1984_2048 (by decide)
theorem b1920_2112 : Nat.count Nat.Prime 21360844800+800580 ≤ Nat.count Nat.Prime 21379901610 :=
  join_positive_delta (a:=21360844800) (b:=21373378560) (c:=21379901610) (u:=526615) (v:=273965) (w:=800580) b1920_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 21379901610+511141 ≤ Nat.count Nat.Prime 21392056320 :=
  join_positive_delta (a:=21379901610) (b:=21386035200) (c:=21392056320) (u:=257731) (v:=253410) (w:=511141) b2112_2176 b2176_2240 (by decide)
theorem b1920_2240 : Nat.count Nat.Prime 21360844800+1311721 ≤ Nat.count Nat.Prime 21392056320 :=
  join_positive_delta (a:=21360844800) (b:=21379901610) (c:=21392056320) (u:=800580) (v:=511141) (w:=1311721) b1920_2112 b2112_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 21392056320+562234 ≤ Nat.count Nat.Prime 21405438266 :=
  join_positive_delta (a:=21392056320) (b:=21398750741) (c:=21405438266) (u:=281348) (v:=280886) (w:=562234) b2240_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 21405438266+558410 ≤ Nat.count Nat.Prime 21418721280 :=
  join_positive_delta (a:=21405438266) (b:=21412208640) (c:=21418721280) (u:=284924) (v:=273486) (w:=558410) b2368_2432 b2432_2496 (by decide)
theorem b2240_2496 : Nat.count Nat.Prime 21392056320+1120644 ≤ Nat.count Nat.Prime 21418721280 :=
  join_positive_delta (a:=21392056320) (b:=21405438266) (c:=21418721280) (u:=562234) (v:=558410) (w:=1120644) b2240_2368 b2368_2496 (by decide)
theorem b1920_2496 : Nat.count Nat.Prime 21360844800+2432365 ≤ Nat.count Nat.Prime 21418721280 :=
  join_positive_delta (a:=21360844800) (b:=21392056320) (c:=21418721280) (u:=1311721) (v:=1120644) (w:=2432365) b1920_2240 b2240_2496 (by decide)
theorem b1280_2496 : Nat.count Nat.Prime 21295595520+5175323 ≤ Nat.count Nat.Prime 21418721280 :=
  join_positive_delta (a:=21295595520) (b:=21360844800) (c:=21418721280) (u:=2742958) (v:=2432365) (w:=5175323) b1280_1920 b1920_2496 (by decide)
theorem b0_2496 : Nat.count Nat.Prime 21166940160+10586222 ≤ Nat.count Nat.Prime 21418721280 :=
  join_positive_delta (a:=21166940160) (b:=21295595520) (c:=21418721280) (u:=5410899) (v:=5175323) (w:=10586222) b0_1280 b1280_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 21418721280+567971 ≤ Nat.count Nat.Prime 21432238080 :=
  join_positive_delta (a:=21418721280) (b:=21425525944) (c:=21432238080) (u:=285744) (v:=282227) (w:=567971) b2496_2560 b2560_2624 (by decide)
theorem b2496_2688 : Nat.count Nat.Prime 21418721280+847113 ≤ Nat.count Nat.Prime 21438873600 :=
  join_positive_delta (a:=21418721280) (b:=21432238080) (c:=21438873600) (u:=567971) (v:=279142) (w:=847113) b2496_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 21438873600+558266 ≤ Nat.count Nat.Prime 21452144640 :=
  join_positive_delta (a:=21438873600) (b:=21445509120) (c:=21452144640) (u:=279127) (v:=279139) (w:=558266) b2688_2752 b2752_2816 (by decide)
theorem b2496_2816 : Nat.count Nat.Prime 21418721280+1405379 ≤ Nat.count Nat.Prime 21452144640 :=
  join_positive_delta (a:=21418721280) (b:=21438873600) (c:=21452144640) (u:=847113) (v:=558266) (w:=1405379) b2496_2688 b2688_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 21452144640+541952 ≤ Nat.count Nat.Prime 21465047040 :=
  join_positive_delta (a:=21452144640) (b:=21458411520) (c:=21465047040) (u:=263123) (v:=278829) (w:=541952) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 21452144640+821251 ≤ Nat.count Nat.Prime 21471682560 :=
  join_positive_delta (a:=21452144640) (b:=21465047040) (c:=21471682560) (u:=541952) (v:=279299) (w:=821251) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 21471682560+575169 ≤ Nat.count Nat.Prime 21485369538 :=
  join_positive_delta (a:=21471682560) (b:=21478440960) (c:=21485369538) (u:=283904) (v:=291265) (w:=575169) b3008_3072 b3072_3136 (by decide)
theorem b2816_3136 : Nat.count Nat.Prime 21452144640+1396420 ≤ Nat.count Nat.Prime 21485369538 :=
  join_positive_delta (a:=21452144640) (b:=21471682560) (c:=21485369538) (u:=821251) (v:=575169) (w:=1396420) b2816_3008 b3008_3136 (by decide)
theorem b2496_3136 : Nat.count Nat.Prime 21418721280+2801799 ≤ Nat.count Nat.Prime 21485369538 :=
  join_positive_delta (a:=21418721280) (b:=21452144640) (c:=21485369538) (u:=1405379) (v:=1396420) (w:=2801799) b2496_2816 b2816_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 21485369538+540890 ≤ Nat.count Nat.Prime 21498224640 :=
  join_positive_delta (a:=21485369538) (b:=21491834880) (c:=21498224640) (u:=272157) (v:=268733) (w:=540890) b3136_3200 b3200_3264 (by decide)
theorem b3136_3328 : Nat.count Nat.Prime 21485369538+809536 ≤ Nat.count Nat.Prime 21504614400 :=
  join_positive_delta (a:=21485369538) (b:=21498224640) (c:=21504614400) (u:=540890) (v:=268646) (w:=809536) b3136_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 21504614400+512290 ≤ Nat.count Nat.Prime 21516805702 :=
  join_positive_delta (a:=21504614400) (b:=21510512640) (c:=21516805702) (u:=247930) (v:=264360) (w:=512290) b3328_3392 b3392_3456 (by decide)
theorem b3136_3456 : Nat.count Nat.Prime 21485369538+1321826 ≤ Nat.count Nat.Prime 21516805702 :=
  join_positive_delta (a:=21485369538) (b:=21504614400) (c:=21516805702) (u:=809536) (v:=512290) (w:=1321826) b3136_3328 b3328_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 21516805702+556323 ≤ Nat.count Nat.Prime 21530050560 :=
  join_positive_delta (a:=21516805702) (b:=21523537920) (c:=21530050560) (u:=282661) (v:=273662) (w:=556323) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 21516805702+830022 ≤ Nat.count Nat.Prime 21536563200 :=
  join_positive_delta (a:=21516805702) (b:=21530050560) (c:=21536563200) (u:=556323) (v:=273699) (w:=830022) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 21536563200+542387 ≤ Nat.count Nat.Prime 21549465600 :=
  join_positive_delta (a:=21536563200) (b:=21542952960) (c:=21549465600) (u:=268440) (v:=273947) (w:=542387) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 21516805702+1372409 ≤ Nat.count Nat.Prime 21549465600 :=
  join_positive_delta (a:=21516805702) (b:=21536563200) (c:=21549465600) (u:=830022) (v:=542387) (w:=1372409) b3456_3648 b3648_3776 (by decide)
theorem b3136_3776 : Nat.count Nat.Prime 21485369538+2694235 ≤ Nat.count Nat.Prime 21549465600 :=
  join_positive_delta (a:=21485369538) (b:=21516805702) (c:=21549465600) (u:=1321826) (v:=1372409) (w:=2694235) b3136_3456 b3456_3776 (by decide)
theorem b2496_3776 : Nat.count Nat.Prime 21418721280+5496034 ≤ Nat.count Nat.Prime 21549465600 :=
  join_positive_delta (a:=21418721280) (b:=21485369538) (c:=21549465600) (u:=2801799) (v:=2694235) (w:=5496034) b2496_3136 b3136_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 21549465600+532261 ≤ Nat.count Nat.Prime 21562122240 :=
  join_positive_delta (a:=21549465600) (b:=21555855360) (c:=21562122240) (u:=268714) (v:=263547) (w:=532261) b3776_3840 b3840_3904 (by decide)
theorem b3776_3968 : Nat.count Nat.Prime 21549465600+806505 ≤ Nat.count Nat.Prime 21568634880 :=
  join_positive_delta (a:=21549465600) (b:=21562122240) (c:=21568634880) (u:=532261) (v:=274244) (w:=806505) b3776_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 21568634880+552201 ≤ Nat.count Nat.Prime 21581783040 :=
  join_positive_delta (a:=21568634880) (b:=21575147520) (c:=21581783040) (u:=273981) (v:=278220) (w:=552201) b3968_4032 b4032_4096 (by decide)
theorem b3776_4096 : Nat.count Nat.Prime 21549465600+1358706 ≤ Nat.count Nat.Prime 21581783040 :=
  join_positive_delta (a:=21549465600) (b:=21568634880) (c:=21581783040) (u:=806505) (v:=552201) (w:=1358706) b3776_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 21581783040+547915 ≤ Nat.count Nat.Prime 21594808320 :=
  join_positive_delta (a:=21581783040) (b:=21587927040) (c:=21594808320) (u:=258428) (v:=289487) (w:=547915) b4096_4160 b4160_4224 (by decide)
theorem b4096_4288 : Nat.count Nat.Prime 21581783040+842460 ≤ Nat.count Nat.Prime 21601812480 :=
  join_positive_delta (a:=21581783040) (b:=21594808320) (c:=21601812480) (u:=547915) (v:=294545) (w:=842460) b4096_4224 b4224_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 21601812480+547563 ≤ Nat.count Nat.Prime 21614837760 :=
  join_positive_delta (a:=21601812480) (b:=21608448000) (c:=21614837760) (u:=278325) (v:=269238) (w:=547563) b4288_4352 b4352_4416 (by decide)
theorem b4096_4416 : Nat.count Nat.Prime 21581783040+1390023 ≤ Nat.count Nat.Prime 21614837760 :=
  join_positive_delta (a:=21581783040) (b:=21601812480) (c:=21614837760) (u:=842460) (v:=547563) (w:=1390023) b4096_4288 b4288_4416 (by decide)
theorem b3776_4416 : Nat.count Nat.Prime 21549465600+2748729 ≤ Nat.count Nat.Prime 21614837760 :=
  join_positive_delta (a:=21549465600) (b:=21581783040) (c:=21614837760) (u:=1358706) (v:=1390023) (w:=2748729) b3776_4096 b4096_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 21614837760+534980 ≤ Nat.count Nat.Prime 21627560433 :=
  join_positive_delta (a:=21614837760) (b:=21621227520) (c:=21627560433) (u:=268469) (v:=266511) (w:=534980) b4416_4480 b4480_4544 (by decide)
theorem b4416_4608 : Nat.count Nat.Prime 21614837760+821052 ≤ Nat.count Nat.Prime 21634375680 :=
  join_positive_delta (a:=21614837760) (b:=21627560433) (c:=21634375680) (u:=534980) (v:=286072) (w:=821052) b4416_4544 b4544_4608 (by decide)
theorem b4608_4736 : Nat.count Nat.Prime 21634375680+562950 ≤ Nat.count Nat.Prime 21647769600 :=
  join_positive_delta (a:=21634375680) (b:=21641011200) (c:=21647769600) (u:=278761) (v:=284189) (w:=562950) b4608_4672 b4672_4736 (by decide)
theorem b4416_4736 : Nat.count Nat.Prime 21614837760+1384002 ≤ Nat.count Nat.Prime 21647769600 :=
  join_positive_delta (a:=21614837760) (b:=21634375680) (c:=21647769600) (u:=821052) (v:=562950) (w:=1384002) b4416_4608 b4608_4736 (by decide)
theorem b4736_4864 : Nat.count Nat.Prime 21647769600+573008 ≤ Nat.count Nat.Prime 21661409280 :=
  join_positive_delta (a:=21647769600) (b:=21654405120) (c:=21661409280) (u:=278516) (v:=294492) (w:=573008) b4736_4800 b4800_4864 (by decide)
theorem b4864_4948 : Nat.count Nat.Prime 21661409280+372130 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21661409280) (b:=21668143712) (c:=21670256640) (u:=283250) (v:=88880) (w:=372130) b4864_4928 b4928_4948 (by decide)
theorem b4736_4948 : Nat.count Nat.Prime 21647769600+945138 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21647769600) (b:=21661409280) (c:=21670256640) (u:=573008) (v:=372130) (w:=945138) b4736_4864 b4864_4948 (by decide)
theorem b4416_4948 : Nat.count Nat.Prime 21614837760+2329140 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21614837760) (b:=21647769600) (c:=21670256640) (u:=1384002) (v:=945138) (w:=2329140) b4416_4736 b4736_4948 (by decide)
theorem b3776_4948 : Nat.count Nat.Prime 21549465600+5077869 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21549465600) (b:=21614837760) (c:=21670256640) (u:=2748729) (v:=2329140) (w:=5077869) b3776_4416 b4416_4948 (by decide)
theorem b2496_4948 : Nat.count Nat.Prime 21418721280+10573903 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21418721280) (b:=21549465600) (c:=21670256640) (u:=5496034) (v:=5077869) (w:=10573903) b2496_3776 b3776_4948 (by decide)
theorem b0_4948 : Nat.count Nat.Prime 21166940160+21160125 ≤ Nat.count Nat.Prime 21670256640 :=
  join_positive_delta (a:=21166940160) (b:=21418721280) (c:=21670256640) (u:=10586222) (v:=10573903) (w:=21160125) b0_2496 b2496_4948 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21166940160=931348210 := h0
theorem c4948 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21670256640=952508335 := h1
theorem c2496 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21418721280=941934432 :=
  positive_midpoint (a:=21166940160) (b:=21418721280) (c:=21670256640) (lo:=931348210) (mid:=941934432) (hi:=952508335) (u:=10586222) (v:=10573903) b0_2496 b2496_4948 (c0 h0 h1) (c4948 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21295595520=936759109 :=
  positive_midpoint (a:=21166940160) (b:=21295595520) (c:=21418721280) (lo:=931348210) (mid:=936759109) (hi:=941934432) (u:=5410899) (v:=5175323) b0_1280 b1280_2496 (c0 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21231575040=934066341 :=
  positive_midpoint (a:=21166940160) (b:=21231575040) (c:=21295595520) (lo:=931348210) (mid:=934066341) (hi:=936759109) (u:=2718131) (v:=2692768) b0_640 b640_1280 (c0 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21199257600=932706789 :=
  positive_midpoint (a:=21166940160) (b:=21199257600) (c:=21231575040) (lo:=931348210) (mid:=932706789) (hi:=934066341) (u:=1358579) (v:=1359552) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186232320=932159488 :=
  positive_midpoint (a:=21166940160) (b:=21186232320) (c:=21199257600) (lo:=931348210) (mid:=932159488) (hi:=932706789) (u:=811278) (v:=547301) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21179842560=931891131 :=
  positive_midpoint (a:=21166940160) (b:=21179842560) (c:=21186232320) (lo:=931348210) (mid:=931891131) (hi:=932159488) (u:=542921) (v:=268357) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21173329920=931617469 :=
  positive_midpoint (a:=21166940160) (b:=21173329920) (c:=21179842560) (lo:=931348210) (mid:=931617469) (hi:=931891131) (u:=269259) (v:=273662) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192744960=932433417 :=
  positive_midpoint (a:=21186232320) (b:=21192744960) (c:=21199257600) (lo:=932159488) (mid:=932433417) (hi:=932706789) (u:=273929) (v:=273372) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21218672640=933523308 :=
  positive_midpoint (a:=21199257600) (b:=21218672640) (c:=21231575040) (lo:=932706789) (mid:=933523308) (hi:=934066341) (u:=816519) (v:=543033) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211791360=933233956 :=
  positive_midpoint (a:=21199257600) (b:=21211791360) (c:=21218672640) (lo:=932706789) (mid:=933233956) (hi:=933523308) (u:=527167) (v:=289352) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21205401600=932965472 :=
  positive_midpoint (a:=21199257600) (b:=21205401600) (c:=21211791360) (lo:=932706789) (mid:=932965472) (hi:=933233956) (u:=258683) (v:=268484) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21224939520=933787075 :=
  positive_midpoint (a:=21218672640) (b:=21224939520) (c:=21231575040) (lo:=933523308) (mid:=933787075) (hi:=934066341) (u:=263767) (v:=279266) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21263278080=935399389 :=
  positive_midpoint (a:=21231575040) (b:=21263278080) (c:=21295595520) (lo:=934066341) (mid:=935399389) (hi:=936759109) (u:=1333048) (v:=1359720) b640_960 b960_1280 (c640 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21250744320=934872571 :=
  positive_midpoint (a:=21231575040) (b:=21250744320) (c:=21263278080) (lo:=934066341) (mid:=934872571) (hi:=935399389) (u:=806230) (v:=526818) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21244477440=934608965 :=
  positive_midpoint (a:=21231575040) (b:=21244477440) (c:=21250744320) (lo:=934066341) (mid:=934608965) (hi:=934872571) (u:=542624) (v:=263606) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21237841920=934329763 :=
  positive_midpoint (a:=21231575040) (b:=21237841920) (c:=21244477440) (lo:=934066341) (mid:=934329763) (hi:=934608965) (u:=263422) (v:=279202) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21257011200=935136172 :=
  positive_midpoint (a:=21250744320) (b:=21257011200) (c:=21263278080) (lo:=934872571) (mid:=935136172) (hi:=935399389) (u:=263601) (v:=263217) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21282693120=936216792 :=
  positive_midpoint (a:=21263278080) (b:=21282693120) (c:=21295595520) (lo:=935399389) (mid:=936216792) (hi:=936759109) (u:=817403) (v:=542317) b960_1152 b1152_1280 (c960 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21276057600=935937448 :=
  positive_midpoint (a:=21263278080) (b:=21276057600) (c:=21282693120) (lo:=935399389) (mid:=935937448) (hi:=936216792) (u:=538059) (v:=279344) b960_1088 b1088_1152 (c960 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21269544960=935662962 :=
  positive_midpoint (a:=21263278080) (b:=21269544960) (c:=21276057600) (lo:=935399389) (mid:=935662962) (hi:=935937448) (u:=263573) (v:=274486) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21289142751=936487832 :=
  positive_midpoint (a:=21282693120) (b:=21289142751) (c:=21295595520) (lo:=936216792) (mid:=936487832) (hi:=936759109) (u:=271040) (v:=271277) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21360844800=939502067 :=
  positive_midpoint (a:=21295595520) (b:=21360844800) (c:=21418721280) (lo:=936759109) (mid:=939502067) (hi:=941934432) (u:=2742958) (v:=2432365) b1280_1920 b1920_2496 (c1280 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21328650240=938148214 :=
  positive_midpoint (a:=21295595520) (b:=21328650240) (c:=21360844800) (lo:=936759109) (mid:=938148214) (hi:=939502067) (u:=1389105) (v:=1353853) b1280_1600 b1600_1920 (c1280 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21315379200=937590501 :=
  positive_midpoint (a:=21295595520) (b:=21315379200) (c:=21328650240) (lo:=936759109) (mid:=937590501) (hi:=938148214) (u:=831392) (v:=557713) b1280_1472 b1472_1600 (c1280 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21308989440=937321717 :=
  positive_midpoint (a:=21295595520) (b:=21308989440) (c:=21315379200) (lo:=936759109) (mid:=937321717) (hi:=937590501) (u:=562608) (v:=268784) b1280_1408 b1408_1472 (c1280 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21302475987=937047998 :=
  positive_midpoint (a:=21295595520) (b:=21302475987) (c:=21308989440) (lo:=936759109) (mid:=937047998) (hi:=937321717) (u:=288889) (v:=273719) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21322260480=937879620 :=
  positive_midpoint (a:=21315379200) (b:=21322260480) (c:=21328650240) (lo:=937590501) (mid:=937879620) (hi:=938148214) (u:=289119) (v:=268594) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21347496686=938940729 :=
  positive_midpoint (a:=21328650240) (b:=21347496686) (c:=21360844800) (lo:=938148214) (mid:=938940729) (hi:=939502067) (u:=792515) (v:=561338) b1600_1792 b1792_1920 (c1600 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21341061120=938670468 :=
  positive_midpoint (a:=21328650240) (b:=21341061120) (c:=21347496686) (lo:=938148214) (mid:=938670468) (hi:=938940729) (u:=522254) (v:=270261) b1600_1728 b1728_1792 (c1600 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21335162880=938421888 :=
  positive_midpoint (a:=21328650240) (b:=21335162880) (c:=21341061120) (lo:=938148214) (mid:=938421888) (hi:=938670468) (u:=273674) (v:=248580) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21354334610=939228611 :=
  positive_midpoint (a:=21347496686) (b:=21354334610) (c:=21360844800) (lo:=938940729) (mid:=939228611) (hi:=939502067) (u:=287882) (v:=273456) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21392056320=940813788 :=
  positive_midpoint (a:=21360844800) (b:=21392056320) (c:=21418721280) (lo:=939502067) (mid:=940813788) (hi:=941934432) (u:=1311721) (v:=1120644) b1920_2240 b2240_2496 (c1920 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21379901610=940302647 :=
  positive_midpoint (a:=21360844800) (b:=21379901610) (c:=21392056320) (lo:=939502067) (mid:=940302647) (hi:=940813788) (u:=800580) (v:=511141) b1920_2112 b2112_2240 (c1920 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21373378560=940028682 :=
  positive_midpoint (a:=21360844800) (b:=21373378560) (c:=21379901610) (lo:=939502067) (mid:=940028682) (hi:=940302647) (u:=526615) (v:=273965) b1920_2048 b2048_2112 (c1920 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21367019152=939761434 :=
  positive_midpoint (a:=21360844800) (b:=21367019152) (c:=21373378560) (lo:=939502067) (mid:=939761434) (hi:=940028682) (u:=259367) (v:=267248) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21386035200=940560378 :=
  positive_midpoint (a:=21379901610) (b:=21386035200) (c:=21392056320) (lo:=940302647) (mid:=940560378) (hi:=940813788) (u:=257731) (v:=253410) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21405438266=941376022 :=
  positive_midpoint (a:=21392056320) (b:=21405438266) (c:=21418721280) (lo:=940813788) (mid:=941376022) (hi:=941934432) (u:=562234) (v:=558410) b2240_2368 b2368_2496 (c2240 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21398750741=941095136 :=
  positive_midpoint (a:=21392056320) (b:=21398750741) (c:=21405438266) (lo:=940813788) (mid:=941095136) (hi:=941376022) (u:=281348) (v:=280886) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21412208640=941660946 :=
  positive_midpoint (a:=21405438266) (b:=21412208640) (c:=21418721280) (lo:=941376022) (mid:=941660946) (hi:=941934432) (u:=284924) (v:=273486) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21549465600=947430466 :=
  positive_midpoint (a:=21418721280) (b:=21549465600) (c:=21670256640) (lo:=941934432) (mid:=947430466) (hi:=952508335) (u:=5496034) (v:=5077869) b2496_3776 b3776_4948 (c2496 h0 h1) (c4948 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21485369538=944736231 :=
  positive_midpoint (a:=21418721280) (b:=21485369538) (c:=21549465600) (lo:=941934432) (mid:=944736231) (hi:=947430466) (u:=2801799) (v:=2694235) b2496_3136 b3136_3776 (c2496 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21452144640=943339811 :=
  positive_midpoint (a:=21418721280) (b:=21452144640) (c:=21485369538) (lo:=941934432) (mid:=943339811) (hi:=944736231) (u:=1405379) (v:=1396420) b2496_2816 b2816_3136 (c2496 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21438873600=942781545 :=
  positive_midpoint (a:=21418721280) (b:=21438873600) (c:=21452144640) (lo:=941934432) (mid:=942781545) (hi:=943339811) (u:=847113) (v:=558266) b2496_2688 b2688_2816 (c2496 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21432238080=942502403 :=
  positive_midpoint (a:=21418721280) (b:=21432238080) (c:=21438873600) (lo:=941934432) (mid:=942502403) (hi:=942781545) (u:=567971) (v:=279142) b2496_2624 b2624_2688 (c2496 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21425525944=942220176 :=
  positive_midpoint (a:=21418721280) (b:=21425525944) (c:=21432238080) (lo:=941934432) (mid:=942220176) (hi:=942502403) (u:=285744) (v:=282227) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21445509120=943060672 :=
  positive_midpoint (a:=21438873600) (b:=21445509120) (c:=21452144640) (lo:=942781545) (mid:=943060672) (hi:=943339811) (u:=279127) (v:=279139) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21471682560=944161062 :=
  positive_midpoint (a:=21452144640) (b:=21471682560) (c:=21485369538) (lo:=943339811) (mid:=944161062) (hi:=944736231) (u:=821251) (v:=575169) b2816_3008 b3008_3136 (c2816 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21465047040=943881763 :=
  positive_midpoint (a:=21452144640) (b:=21465047040) (c:=21471682560) (lo:=943339811) (mid:=943881763) (hi:=944161062) (u:=541952) (v:=279299) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21458411520=943602934 :=
  positive_midpoint (a:=21452144640) (b:=21458411520) (c:=21465047040) (lo:=943339811) (mid:=943602934) (hi:=943881763) (u:=263123) (v:=278829) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21478440960=944444966 :=
  positive_midpoint (a:=21471682560) (b:=21478440960) (c:=21485369538) (lo:=944161062) (mid:=944444966) (hi:=944736231) (u:=283904) (v:=291265) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21516805702=946058057 :=
  positive_midpoint (a:=21485369538) (b:=21516805702) (c:=21549465600) (lo:=944736231) (mid:=946058057) (hi:=947430466) (u:=1321826) (v:=1372409) b3136_3456 b3456_3776 (c3136 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21504614400=945545767 :=
  positive_midpoint (a:=21485369538) (b:=21504614400) (c:=21516805702) (lo:=944736231) (mid:=945545767) (hi:=946058057) (u:=809536) (v:=512290) b3136_3328 b3328_3456 (c3136 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21498224640=945277121 :=
  positive_midpoint (a:=21485369538) (b:=21498224640) (c:=21504614400) (lo:=944736231) (mid:=945277121) (hi:=945545767) (u:=540890) (v:=268646) b3136_3264 b3264_3328 (c3136 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21491834880=945008388 :=
  positive_midpoint (a:=21485369538) (b:=21491834880) (c:=21498224640) (lo:=944736231) (mid:=945008388) (hi:=945277121) (u:=272157) (v:=268733) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21510512640=945793697 :=
  positive_midpoint (a:=21504614400) (b:=21510512640) (c:=21516805702) (lo:=945545767) (mid:=945793697) (hi:=946058057) (u:=247930) (v:=264360) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21536563200=946888079 :=
  positive_midpoint (a:=21516805702) (b:=21536563200) (c:=21549465600) (lo:=946058057) (mid:=946888079) (hi:=947430466) (u:=830022) (v:=542387) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21530050560=946614380 :=
  positive_midpoint (a:=21516805702) (b:=21530050560) (c:=21536563200) (lo:=946058057) (mid:=946614380) (hi:=946888079) (u:=556323) (v:=273699) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21523537920=946340718 :=
  positive_midpoint (a:=21516805702) (b:=21523537920) (c:=21530050560) (lo:=946058057) (mid:=946340718) (hi:=946614380) (u:=282661) (v:=273662) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21542952960=947156519 :=
  positive_midpoint (a:=21536563200) (b:=21542952960) (c:=21549465600) (lo:=946888079) (mid:=947156519) (hi:=947430466) (u:=268440) (v:=273947) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21614837760=950179195 :=
  positive_midpoint (a:=21549465600) (b:=21614837760) (c:=21670256640) (lo:=947430466) (mid:=950179195) (hi:=952508335) (u:=2748729) (v:=2329140) b3776_4416 b4416_4948 (c3776 h0 h1) (c4948 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581783040=948789172 :=
  positive_midpoint (a:=21549465600) (b:=21581783040) (c:=21614837760) (lo:=947430466) (mid:=948789172) (hi:=950179195) (u:=1358706) (v:=1390023) b3776_4096 b4096_4416 (c3776 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21568634880=948236971 :=
  positive_midpoint (a:=21549465600) (b:=21568634880) (c:=21581783040) (lo:=947430466) (mid:=948236971) (hi:=948789172) (u:=806505) (v:=552201) b3776_3968 b3968_4096 (c3776 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21562122240=947962727 :=
  positive_midpoint (a:=21549465600) (b:=21562122240) (c:=21568634880) (lo:=947430466) (mid:=947962727) (hi:=948236971) (u:=532261) (v:=274244) b3776_3904 b3904_3968 (c3776 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21555855360=947699180 :=
  positive_midpoint (a:=21549465600) (b:=21555855360) (c:=21562122240) (lo:=947430466) (mid:=947699180) (hi:=947962727) (u:=268714) (v:=263547) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21575147520=948510952 :=
  positive_midpoint (a:=21568634880) (b:=21575147520) (c:=21581783040) (lo:=948236971) (mid:=948510952) (hi:=948789172) (u:=273981) (v:=278220) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21601812480=949631632 :=
  positive_midpoint (a:=21581783040) (b:=21601812480) (c:=21614837760) (lo:=948789172) (mid:=949631632) (hi:=950179195) (u:=842460) (v:=547563) b4096_4288 b4288_4416 (c4096 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21594808320=949337087 :=
  positive_midpoint (a:=21581783040) (b:=21594808320) (c:=21601812480) (lo:=948789172) (mid:=949337087) (hi:=949631632) (u:=547915) (v:=294545) b4096_4224 b4224_4288 (c4096 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587927040=949047600 :=
  positive_midpoint (a:=21581783040) (b:=21587927040) (c:=21594808320) (lo:=948789172) (mid:=949047600) (hi:=949337087) (u:=258428) (v:=289487) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21608448000=949909957 :=
  positive_midpoint (a:=21601812480) (b:=21608448000) (c:=21614837760) (lo:=949631632) (mid:=949909957) (hi:=950179195) (u:=278325) (v:=269238) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21647769600=951563197 :=
  positive_midpoint (a:=21614837760) (b:=21647769600) (c:=21670256640) (lo:=950179195) (mid:=951563197) (hi:=952508335) (u:=1384002) (v:=945138) b4416_4736 b4736_4948 (c4416 h0 h1) (c4948 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21634375680=951000247 :=
  positive_midpoint (a:=21614837760) (b:=21634375680) (c:=21647769600) (lo:=950179195) (mid:=951000247) (hi:=951563197) (u:=821052) (v:=562950) b4416_4608 b4608_4736 (c4416 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21627560433=950714175 :=
  positive_midpoint (a:=21614837760) (b:=21627560433) (c:=21634375680) (lo:=950179195) (mid:=950714175) (hi:=951000247) (u:=534980) (v:=286072) b4416_4544 b4544_4608 (c4416 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21621227520=950447664 :=
  positive_midpoint (a:=21614837760) (b:=21621227520) (c:=21627560433) (lo:=950179195) (mid:=950447664) (hi:=950714175) (u:=268469) (v:=266511) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21641011200=951279008 :=
  positive_midpoint (a:=21634375680) (b:=21641011200) (c:=21647769600) (lo:=951000247) (mid:=951279008) (hi:=951563197) (u:=278761) (v:=284189) b4608_4672 b4672_4736 (c4608 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21661409280=952136205 :=
  positive_midpoint (a:=21647769600) (b:=21661409280) (c:=21670256640) (lo:=951563197) (mid:=952136205) (hi:=952508335) (u:=573008) (v:=372130) b4736_4864 b4864_4948 (c4736 h0 h1) (c4948 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21654405120=951841713 :=
  positive_midpoint (a:=21647769600) (b:=21654405120) (c:=21661409280) (lo:=951563197) (mid:=951841713) (hi:=952136205) (u:=278516) (v:=294492) b4736_4800 b4800_4864 (c4736 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21668143712=952419455 :=
  positive_midpoint (a:=21661409280) (b:=21668143712) (c:=21670256640) (lo:=952136205) (mid:=952419455) (hi:=952508335) (u:=283250) (v:=88880) b4864_4928 b4928_4948 (c4864 h0 h1) (c4948 h0 h1) (by decide) (by decide)
end ConfirmedCensus21166940160To21670256640
