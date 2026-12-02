module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41299599360To41802915840Bounds0
import ConfirmedCensus41299599360To41802915840Bounds1
import ConfirmedCensus41299599360To41802915840Bounds10
import ConfirmedCensus41299599360To41802915840Bounds11
import ConfirmedCensus41299599360To41802915840Bounds12
import ConfirmedCensus41299599360To41802915840Bounds13
import ConfirmedCensus41299599360To41802915840Bounds14
import ConfirmedCensus41299599360To41802915840Bounds15
import ConfirmedCensus41299599360To41802915840Bounds16
import ConfirmedCensus41299599360To41802915840Bounds17
import ConfirmedCensus41299599360To41802915840Bounds18
import ConfirmedCensus41299599360To41802915840Bounds19
import ConfirmedCensus41299599360To41802915840Bounds2
import ConfirmedCensus41299599360To41802915840Bounds20
import ConfirmedCensus41299599360To41802915840Bounds21
import ConfirmedCensus41299599360To41802915840Bounds22
import ConfirmedCensus41299599360To41802915840Bounds23
import ConfirmedCensus41299599360To41802915840Bounds24
import ConfirmedCensus41299599360To41802915840Bounds25
import ConfirmedCensus41299599360To41802915840Bounds26
import ConfirmedCensus41299599360To41802915840Bounds27
import ConfirmedCensus41299599360To41802915840Bounds28
import ConfirmedCensus41299599360To41802915840Bounds29
import ConfirmedCensus41299599360To41802915840Bounds3
import ConfirmedCensus41299599360To41802915840Bounds30
import ConfirmedCensus41299599360To41802915840Bounds31
import ConfirmedCensus41299599360To41802915840Bounds32
import ConfirmedCensus41299599360To41802915840Bounds33
import ConfirmedCensus41299599360To41802915840Bounds34
import ConfirmedCensus41299599360To41802915840Bounds35
import ConfirmedCensus41299599360To41802915840Bounds36
import ConfirmedCensus41299599360To41802915840Bounds37
import ConfirmedCensus41299599360To41802915840Bounds38
import ConfirmedCensus41299599360To41802915840Bounds39
import ConfirmedCensus41299599360To41802915840Bounds4
import ConfirmedCensus41299599360To41802915840Bounds40
import ConfirmedCensus41299599360To41802915840Bounds41
import ConfirmedCensus41299599360To41802915840Bounds42
import ConfirmedCensus41299599360To41802915840Bounds43
import ConfirmedCensus41299599360To41802915840Bounds44
import ConfirmedCensus41299599360To41802915840Bounds45
import ConfirmedCensus41299599360To41802915840Bounds46
import ConfirmedCensus41299599360To41802915840Bounds47
import ConfirmedCensus41299599360To41802915840Bounds48
import ConfirmedCensus41299599360To41802915840Bounds49
import ConfirmedCensus41299599360To41802915840Bounds5
import ConfirmedCensus41299599360To41802915840Bounds50
import ConfirmedCensus41299599360To41802915840Bounds51
import ConfirmedCensus41299599360To41802915840Bounds52
import ConfirmedCensus41299599360To41802915840Bounds53
import ConfirmedCensus41299599360To41802915840Bounds54
import ConfirmedCensus41299599360To41802915840Bounds55
import ConfirmedCensus41299599360To41802915840Bounds56
import ConfirmedCensus41299599360To41802915840Bounds57
import ConfirmedCensus41299599360To41802915840Bounds58
import ConfirmedCensus41299599360To41802915840Bounds59
import ConfirmedCensus41299599360To41802915840Bounds6
import ConfirmedCensus41299599360To41802915840Bounds60
import ConfirmedCensus41299599360To41802915840Bounds61
import ConfirmedCensus41299599360To41802915840Bounds62
import ConfirmedCensus41299599360To41802915840Bounds63
import ConfirmedCensus41299599360To41802915840Bounds64
import ConfirmedCensus41299599360To41802915840Bounds65
import ConfirmedCensus41299599360To41802915840Bounds66
import ConfirmedCensus41299599360To41802915840Bounds67
import ConfirmedCensus41299599360To41802915840Bounds7
import ConfirmedCensus41299599360To41802915840Bounds8
import ConfirmedCensus41299599360To41802915840Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41299599360To41802915840
theorem b0_128 : Nat.count Nat.Prime 41299599360+602911 ≤ Nat.count Nat.Prime 41314344960 :=
  join_positive_delta (a:=41299599360) (b:=41306972160) (c:=41314344960) (u:=301910) (v:=301001) (w:=602911) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 41299599360+919949 ≤ Nat.count Nat.Prime 41322086400 :=
  join_positive_delta (a:=41299599360) (b:=41314344960) (c:=41322086400) (u:=602911) (v:=317038) (w:=919949) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 41322086400+592924 ≤ Nat.count Nat.Prime 41336586240 :=
  join_positive_delta (a:=41322086400) (b:=41329336320) (c:=41336586240) (u:=296679) (v:=296245) (w:=592924) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 41299599360+1512873 ≤ Nat.count Nat.Prime 41336586240 :=
  join_positive_delta (a:=41299599360) (b:=41322086400) (c:=41336586240) (u:=919949) (v:=592924) (w:=1512873) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 41336586240+603671 ≤ Nat.count Nat.Prime 41351331840 :=
  join_positive_delta (a:=41336586240) (b:=41343959040) (c:=41351331840) (u:=302044) (v:=301627) (w:=603671) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 41351331840+603122 ≤ Nat.count Nat.Prime 41366077440 :=
  join_positive_delta (a:=41351331840) (b:=41358581760) (c:=41366077440) (u:=296728) (v:=306394) (w:=603122) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 41336586240+1206793 ≤ Nat.count Nat.Prime 41366077440 :=
  join_positive_delta (a:=41336586240) (b:=41351331840) (c:=41366077440) (u:=603671) (v:=603122) (w:=1206793) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 41299599360+2719666 ≤ Nat.count Nat.Prime 41366077440 :=
  join_positive_delta (a:=41299599360) (b:=41336586240) (c:=41366077440) (u:=1512873) (v:=1206793) (w:=2719666) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 41366077440+602977 ≤ Nat.count Nat.Prime 41380823040 :=
  join_positive_delta (a:=41366077440) (b:=41373573120) (c:=41380823040) (u:=306456) (v:=296521) (w:=602977) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 41380823040+608277 ≤ Nat.count Nat.Prime 41395691520 :=
  join_positive_delta (a:=41380823040) (b:=41388318720) (c:=41395691520) (u:=306680) (v:=301597) (w:=608277) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 41366077440+1211254 ≤ Nat.count Nat.Prime 41395691520 :=
  join_positive_delta (a:=41366077440) (b:=41380823040) (c:=41395691520) (u:=602977) (v:=608277) (w:=1211254) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 41395691520+598287 ≤ Nat.count Nat.Prime 41410314240 :=
  join_positive_delta (a:=41395691520) (b:=41402941440) (c:=41410314240) (u:=296738) (v:=301549) (w:=598287) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 41410314240+613237 ≤ Nat.count Nat.Prime 41425305600 :=
  join_positive_delta (a:=41410314240) (b:=41417809920) (c:=41425305600) (u:=306611) (v:=306626) (w:=613237) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 41395691520+1211524 ≤ Nat.count Nat.Prime 41425305600 :=
  join_positive_delta (a:=41395691520) (b:=41410314240) (c:=41425305600) (u:=598287) (v:=613237) (w:=1211524) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 41366077440+2422778 ≤ Nat.count Nat.Prime 41425305600 :=
  join_positive_delta (a:=41366077440) (b:=41395691520) (c:=41425305600) (u:=1211254) (v:=1211524) (w:=2422778) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 41299599360+5142444 ≤ Nat.count Nat.Prime 41425305600 :=
  join_positive_delta (a:=41299599360) (b:=41366077440) (c:=41425305600) (u:=2719666) (v:=2422778) (w:=5142444) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 41425305600+597991 ≤ Nat.count Nat.Prime 41439928320 :=
  join_positive_delta (a:=41425305600) (b:=41432678400) (c:=41439928320) (u:=301530) (v:=296461) (w:=597991) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 41425305600+899908 ≤ Nat.count Nat.Prime 41447301120 :=
  join_positive_delta (a:=41425305600) (b:=41439928320) (c:=41447301120) (u:=597991) (v:=301917) (w:=899908) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 41447301120+613058 ≤ Nat.count Nat.Prime 41462292119 :=
  join_positive_delta (a:=41447301120) (b:=41454551040) (c:=41462292119) (u:=296427) (v:=316631) (w:=613058) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 41425305600+1512966 ≤ Nat.count Nat.Prime 41462292119 :=
  join_positive_delta (a:=41425305600) (b:=41447301120) (c:=41462292119) (u:=899908) (v:=613058) (w:=1512966) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 41462292119+612761 ≤ Nat.count Nat.Prime 41477283840 :=
  join_positive_delta (a:=41462292119) (b:=41469665280) (c:=41477283840) (u:=301300) (v:=311461) (w:=612761) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 41477283840+593622 ≤ Nat.count Nat.Prime 41491783680 :=
  join_positive_delta (a:=41477283840) (b:=41484533760) (c:=41491783680) (u:=296843) (v:=296779) (w:=593622) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 41462292119+1206383 ≤ Nat.count Nat.Prime 41491783680 :=
  join_positive_delta (a:=41462292119) (b:=41477283840) (c:=41491783680) (u:=612761) (v:=593622) (w:=1206383) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 41425305600+2719349 ≤ Nat.count Nat.Prime 41491783680 :=
  join_positive_delta (a:=41425305600) (b:=41462292119) (c:=41491783680) (u:=1512966) (v:=1206383) (w:=2719349) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 41491783680+618058 ≤ Nat.count Nat.Prime 41506897920 :=
  join_positive_delta (a:=41491783680) (b:=41499458433) (c:=41506897920) (u:=313875) (v:=304183) (w:=618058) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 41506897920+598493 ≤ Nat.count Nat.Prime 41521520640 :=
  join_positive_delta (a:=41506897920) (b:=41514270720) (c:=41521520640) (u:=301730) (v:=296763) (w:=598493) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 41491783680+1216551 ≤ Nat.count Nat.Prime 41521520640 :=
  join_positive_delta (a:=41491783680) (b:=41506897920) (c:=41521520640) (u:=618058) (v:=598493) (w:=1216551) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 41521520640+618432 ≤ Nat.count Nat.Prime 41536634880 :=
  join_positive_delta (a:=41521520640) (b:=41529016320) (c:=41536634880) (u:=306524) (v:=311908) (w:=618432) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 41536634880+603624 ≤ Nat.count Nat.Prime 41551380480 :=
  join_positive_delta (a:=41536634880) (b:=41543884800) (c:=41551380480) (u:=296653) (v:=306971) (w:=603624) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 41521520640+1222056 ≤ Nat.count Nat.Prime 41551380480 :=
  join_positive_delta (a:=41521520640) (b:=41536634880) (c:=41551380480) (u:=618432) (v:=603624) (w:=1222056) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 41491783680+2438607 ≤ Nat.count Nat.Prime 41551380480 :=
  join_positive_delta (a:=41491783680) (b:=41521520640) (c:=41551380480) (u:=1216551) (v:=1222056) (w:=2438607) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 41425305600+5157956 ≤ Nat.count Nat.Prime 41551380480 :=
  join_positive_delta (a:=41425305600) (b:=41491783680) (c:=41551380480) (u:=2719349) (v:=2438607) (w:=5157956) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 41299599360+10300400 ≤ Nat.count Nat.Prime 41551380480 :=
  join_positive_delta (a:=41299599360) (b:=41425305600) (c:=41551380480) (u:=5142444) (v:=5157956) (w:=10300400) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 41551380480+602862 ≤ Nat.count Nat.Prime 41566126080 :=
  join_positive_delta (a:=41551380480) (b:=41558786983) (c:=41566126080) (u:=303100) (v:=299762) (w:=602862) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 41551380480+914774 ≤ Nat.count Nat.Prime 41573744640 :=
  join_positive_delta (a:=41551380480) (b:=41566126080) (c:=41573744640) (u:=602862) (v:=311912) (w:=914774) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 41573744640+613085 ≤ Nat.count Nat.Prime 41588736000 :=
  join_positive_delta (a:=41573744640) (b:=41581240320) (c:=41588736000) (u:=306066) (v:=307019) (w:=613085) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 41551380480+1527859 ≤ Nat.count Nat.Prime 41588736000 :=
  join_positive_delta (a:=41551380480) (b:=41573744640) (c:=41588736000) (u:=914774) (v:=613085) (w:=1527859) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 41588736000+618489 ≤ Nat.count Nat.Prime 41603850240 :=
  join_positive_delta (a:=41588736000) (b:=41596231680) (c:=41603850240) (u:=306782) (v:=311707) (w:=618489) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 41603850240+608119 ≤ Nat.count Nat.Prime 41618718720 :=
  join_positive_delta (a:=41603850240) (b:=41611223040) (c:=41618718720) (u:=301659) (v:=306460) (w:=608119) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 41588736000+1226608 ≤ Nat.count Nat.Prime 41618718720 :=
  join_positive_delta (a:=41588736000) (b:=41603850240) (c:=41618718720) (u:=618489) (v:=608119) (w:=1226608) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 41551380480+2754467 ≤ Nat.count Nat.Prime 41618718720 :=
  join_positive_delta (a:=41551380480) (b:=41588736000) (c:=41618718720) (u:=1527859) (v:=1226608) (w:=2754467) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 41618718720+607518 ≤ Nat.count Nat.Prime 41633587200 :=
  join_positive_delta (a:=41618718720) (b:=41626091520) (c:=41633587200) (u:=301178) (v:=306340) (w:=607518) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 41633587200+608114 ≤ Nat.count Nat.Prime 41648455680 :=
  join_positive_delta (a:=41633587200) (b:=41641082880) (c:=41648455680) (u:=306453) (v:=301661) (w:=608114) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 41618718720+1215632 ≤ Nat.count Nat.Prime 41648455680 :=
  join_positive_delta (a:=41618718720) (b:=41633587200) (c:=41648455680) (u:=607518) (v:=608114) (w:=1215632) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 41648455680+602603 ≤ Nat.count Nat.Prime 41663201280 :=
  join_positive_delta (a:=41648455680) (b:=41655951360) (c:=41663201280) (u:=306478) (v:=296125) (w:=602603) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 41663201280+602163 ≤ Nat.count Nat.Prime 41677946880 :=
  join_positive_delta (a:=41663201280) (b:=41670574080) (c:=41677946880) (u:=301203) (v:=300960) (w:=602163) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 41648455680+1204766 ≤ Nat.count Nat.Prime 41677946880 :=
  join_positive_delta (a:=41648455680) (b:=41663201280) (c:=41677946880) (u:=602603) (v:=602163) (w:=1204766) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 41618718720+2420398 ≤ Nat.count Nat.Prime 41677946880 :=
  join_positive_delta (a:=41618718720) (b:=41648455680) (c:=41677946880) (u:=1215632) (v:=1204766) (w:=2420398) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 41551380480+5174865 ≤ Nat.count Nat.Prime 41677946880 :=
  join_positive_delta (a:=41551380480) (b:=41618718720) (c:=41677946880) (u:=2754467) (v:=2420398) (w:=5174865) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 41677946880+607654 ≤ Nat.count Nat.Prime 41692815360 :=
  join_positive_delta (a:=41677946880) (b:=41685442560) (c:=41692815360) (u:=306169) (v:=301485) (w:=607654) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 41677946880+909991 ≤ Nat.count Nat.Prime 41700200578 :=
  join_positive_delta (a:=41677946880) (b:=41692815360) (c:=41700200578) (u:=607654) (v:=302337) (w:=909991) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 41700200578+612270 ≤ Nat.count Nat.Prime 41715179520 :=
  join_positive_delta (a:=41700200578) (b:=41707683840) (c:=41715179520) (u:=305703) (v:=306567) (w:=612270) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 41677946880+1522261 ≤ Nat.count Nat.Prime 41715179520 :=
  join_positive_delta (a:=41677946880) (b:=41700200578) (c:=41715179520) (u:=909991) (v:=612270) (w:=1522261) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 41715179520+613722 ≤ Nat.count Nat.Prime 41730170880 :=
  join_positive_delta (a:=41715179520) (b:=41722552320) (c:=41730170880) (u:=302252) (v:=311470) (w:=613722) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 41730170880+603056 ≤ Nat.count Nat.Prime 41744916480 :=
  join_positive_delta (a:=41730170880) (b:=41737543680) (c:=41744916480) (u:=301624) (v:=301432) (w:=603056) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 41715179520+1216778 ≤ Nat.count Nat.Prime 41744916480 :=
  join_positive_delta (a:=41715179520) (b:=41730170880) (c:=41744916480) (u:=613722) (v:=603056) (w:=1216778) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 41677946880+2739039 ≤ Nat.count Nat.Prime 41744916480 :=
  join_positive_delta (a:=41677946880) (b:=41715179520) (c:=41744916480) (u:=1522261) (v:=1216778) (w:=2739039) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 41744916480+608351 ≤ Nat.count Nat.Prime 41759784960 :=
  join_positive_delta (a:=41744916480) (b:=41752084473) (c:=41759784960) (u:=293661) (v:=314690) (w:=608351) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 41759784960+598657 ≤ Nat.count Nat.Prime 41774407680 :=
  join_positive_delta (a:=41759784960) (b:=41767081693) (c:=41774407680) (u:=299027) (v:=299630) (w:=598657) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 41744916480+1207008 ≤ Nat.count Nat.Prime 41774407680 :=
  join_positive_delta (a:=41744916480) (b:=41759784960) (c:=41774407680) (u:=608351) (v:=598657) (w:=1207008) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 41774407680+617633 ≤ Nat.count Nat.Prime 41789521920 :=
  join_positive_delta (a:=41774407680) (b:=41782026240) (c:=41789521920) (u:=311676) (v:=305957) (w:=617633) b4096_4160 b4160_4224 (by decide)
theorem b4224_4341 : Nat.count Nat.Prime 41789521920+548492 ≤ Nat.count Nat.Prime 41802915840 :=
  join_positive_delta (a:=41789521920) (b:=41797017600) (c:=41802915840) (u:=307100) (v:=241392) (w:=548492) b4224_4288 b4288_4341 (by decide)
theorem b4096_4341 : Nat.count Nat.Prime 41774407680+1166125 ≤ Nat.count Nat.Prime 41802915840 :=
  join_positive_delta (a:=41774407680) (b:=41789521920) (c:=41802915840) (u:=617633) (v:=548492) (w:=1166125) b4096_4224 b4224_4341 (by decide)
theorem b3840_4341 : Nat.count Nat.Prime 41744916480+2373133 ≤ Nat.count Nat.Prime 41802915840 :=
  join_positive_delta (a:=41744916480) (b:=41774407680) (c:=41802915840) (u:=1207008) (v:=1166125) (w:=2373133) b3840_4096 b4096_4341 (by decide)
theorem b3264_4341 : Nat.count Nat.Prime 41677946880+5112172 ≤ Nat.count Nat.Prime 41802915840 :=
  join_positive_delta (a:=41677946880) (b:=41744916480) (c:=41802915840) (u:=2739039) (v:=2373133) (w:=5112172) b3264_3840 b3840_4341 (by decide)
theorem b2176_4341 : Nat.count Nat.Prime 41551380480+10287037 ≤ Nat.count Nat.Prime 41802915840 :=
  join_positive_delta (a:=41551380480) (b:=41677946880) (c:=41802915840) (u:=5174865) (v:=5112172) (w:=10287037) b2176_3264 b3264_4341 (by decide)
theorem b0_4341 : Nat.count Nat.Prime 41299599360+20587437 ≤ Nat.count Nat.Prime 41802915840 :=
  join_positive_delta (a:=41299599360) (b:=41551380480) (c:=41802915840) (u:=10300400) (v:=10287037) (w:=20587437) b0_2176 b2176_4341 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41299599360=1765153476 := h0
theorem c4341 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41802915840=1785740913 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41551380480=1775453876 :=
  positive_midpoint (a:=41299599360) (b:=41551380480) (c:=41802915840) (lo:=1765153476) (mid:=1775453876) (hi:=1785740913) (u:=10300400) (v:=10287037) b0_2176 b2176_4341 (c0 h0 h1) (c4341 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41425305600=1770295920 :=
  positive_midpoint (a:=41299599360) (b:=41425305600) (c:=41551380480) (lo:=1765153476) (mid:=1770295920) (hi:=1775453876) (u:=5142444) (v:=5157956) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41366077440=1767873142 :=
  positive_midpoint (a:=41299599360) (b:=41366077440) (c:=41425305600) (lo:=1765153476) (mid:=1767873142) (hi:=1770295920) (u:=2719666) (v:=2422778) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41336586240=1766666349 :=
  positive_midpoint (a:=41299599360) (b:=41336586240) (c:=41366077440) (lo:=1765153476) (mid:=1766666349) (hi:=1767873142) (u:=1512873) (v:=1206793) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322086400=1766073425 :=
  positive_midpoint (a:=41299599360) (b:=41322086400) (c:=41336586240) (lo:=1765153476) (mid:=1766073425) (hi:=1766666349) (u:=919949) (v:=592924) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314344960=1765756387 :=
  positive_midpoint (a:=41299599360) (b:=41314344960) (c:=41322086400) (lo:=1765153476) (mid:=1765756387) (hi:=1766073425) (u:=602911) (v:=317038) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41306972160=1765455386 :=
  positive_midpoint (a:=41299599360) (b:=41306972160) (c:=41314344960) (lo:=1765153476) (mid:=1765455386) (hi:=1765756387) (u:=301910) (v:=301001) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329336320=1766370104 :=
  positive_midpoint (a:=41322086400) (b:=41329336320) (c:=41336586240) (lo:=1766073425) (mid:=1766370104) (hi:=1766666349) (u:=296679) (v:=296245) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41351331840=1767270020 :=
  positive_midpoint (a:=41336586240) (b:=41351331840) (c:=41366077440) (lo:=1766666349) (mid:=1767270020) (hi:=1767873142) (u:=603671) (v:=603122) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41343959040=1766968393 :=
  positive_midpoint (a:=41336586240) (b:=41343959040) (c:=41351331840) (lo:=1766666349) (mid:=1766968393) (hi:=1767270020) (u:=302044) (v:=301627) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41358581760=1767566748 :=
  positive_midpoint (a:=41351331840) (b:=41358581760) (c:=41366077440) (lo:=1767270020) (mid:=1767566748) (hi:=1767873142) (u:=296728) (v:=306394) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41395691520=1769084396 :=
  positive_midpoint (a:=41366077440) (b:=41395691520) (c:=41425305600) (lo:=1767873142) (mid:=1769084396) (hi:=1770295920) (u:=1211254) (v:=1211524) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41380823040=1768476119 :=
  positive_midpoint (a:=41366077440) (b:=41380823040) (c:=41395691520) (lo:=1767873142) (mid:=1768476119) (hi:=1769084396) (u:=602977) (v:=608277) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41373573120=1768179598 :=
  positive_midpoint (a:=41366077440) (b:=41373573120) (c:=41380823040) (lo:=1767873142) (mid:=1768179598) (hi:=1768476119) (u:=306456) (v:=296521) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41388318720=1768782799 :=
  positive_midpoint (a:=41380823040) (b:=41388318720) (c:=41395691520) (lo:=1768476119) (mid:=1768782799) (hi:=1769084396) (u:=306680) (v:=301597) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41410314240=1769682683 :=
  positive_midpoint (a:=41395691520) (b:=41410314240) (c:=41425305600) (lo:=1769084396) (mid:=1769682683) (hi:=1770295920) (u:=598287) (v:=613237) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41402941440=1769381134 :=
  positive_midpoint (a:=41395691520) (b:=41402941440) (c:=41410314240) (lo:=1769084396) (mid:=1769381134) (hi:=1769682683) (u:=296738) (v:=301549) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41417809920=1769989294 :=
  positive_midpoint (a:=41410314240) (b:=41417809920) (c:=41425305600) (lo:=1769682683) (mid:=1769989294) (hi:=1770295920) (u:=306611) (v:=306626) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41491783680=1773015269 :=
  positive_midpoint (a:=41425305600) (b:=41491783680) (c:=41551380480) (lo:=1770295920) (mid:=1773015269) (hi:=1775453876) (u:=2719349) (v:=2438607) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41462292119=1771808886 :=
  positive_midpoint (a:=41425305600) (b:=41462292119) (c:=41491783680) (lo:=1770295920) (mid:=1771808886) (hi:=1773015269) (u:=1512966) (v:=1206383) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41447301120=1771195828 :=
  positive_midpoint (a:=41425305600) (b:=41447301120) (c:=41462292119) (lo:=1770295920) (mid:=1771195828) (hi:=1771808886) (u:=899908) (v:=613058) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41439928320=1770893911 :=
  positive_midpoint (a:=41425305600) (b:=41439928320) (c:=41447301120) (lo:=1770295920) (mid:=1770893911) (hi:=1771195828) (u:=597991) (v:=301917) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41432678400=1770597450 :=
  positive_midpoint (a:=41425305600) (b:=41432678400) (c:=41439928320) (lo:=1770295920) (mid:=1770597450) (hi:=1770893911) (u:=301530) (v:=296461) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41454551040=1771492255 :=
  positive_midpoint (a:=41447301120) (b:=41454551040) (c:=41462292119) (lo:=1771195828) (mid:=1771492255) (hi:=1771808886) (u:=296427) (v:=316631) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41477283840=1772421647 :=
  positive_midpoint (a:=41462292119) (b:=41477283840) (c:=41491783680) (lo:=1771808886) (mid:=1772421647) (hi:=1773015269) (u:=612761) (v:=593622) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41469665280=1772110186 :=
  positive_midpoint (a:=41462292119) (b:=41469665280) (c:=41477283840) (lo:=1771808886) (mid:=1772110186) (hi:=1772421647) (u:=301300) (v:=311461) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41484533760=1772718490 :=
  positive_midpoint (a:=41477283840) (b:=41484533760) (c:=41491783680) (lo:=1772421647) (mid:=1772718490) (hi:=1773015269) (u:=296843) (v:=296779) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41521520640=1774231820 :=
  positive_midpoint (a:=41491783680) (b:=41521520640) (c:=41551380480) (lo:=1773015269) (mid:=1774231820) (hi:=1775453876) (u:=1216551) (v:=1222056) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41506897920=1773633327 :=
  positive_midpoint (a:=41491783680) (b:=41506897920) (c:=41521520640) (lo:=1773015269) (mid:=1773633327) (hi:=1774231820) (u:=618058) (v:=598493) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41499458433=1773329144 :=
  positive_midpoint (a:=41491783680) (b:=41499458433) (c:=41506897920) (lo:=1773015269) (mid:=1773329144) (hi:=1773633327) (u:=313875) (v:=304183) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41514270720=1773935057 :=
  positive_midpoint (a:=41506897920) (b:=41514270720) (c:=41521520640) (lo:=1773633327) (mid:=1773935057) (hi:=1774231820) (u:=301730) (v:=296763) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41536634880=1774850252 :=
  positive_midpoint (a:=41521520640) (b:=41536634880) (c:=41551380480) (lo:=1774231820) (mid:=1774850252) (hi:=1775453876) (u:=618432) (v:=603624) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41529016320=1774538344 :=
  positive_midpoint (a:=41521520640) (b:=41529016320) (c:=41536634880) (lo:=1774231820) (mid:=1774538344) (hi:=1774850252) (u:=306524) (v:=311908) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41543884800=1775146905 :=
  positive_midpoint (a:=41536634880) (b:=41543884800) (c:=41551380480) (lo:=1774850252) (mid:=1775146905) (hi:=1775453876) (u:=296653) (v:=306971) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41677946880=1780628741 :=
  positive_midpoint (a:=41551380480) (b:=41677946880) (c:=41802915840) (lo:=1775453876) (mid:=1780628741) (hi:=1785740913) (u:=5174865) (v:=5112172) b2176_3264 b3264_4341 (c2176 h0 h1) (c4341 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41618718720=1778208343 :=
  positive_midpoint (a:=41551380480) (b:=41618718720) (c:=41677946880) (lo:=1775453876) (mid:=1778208343) (hi:=1780628741) (u:=2754467) (v:=2420398) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41588736000=1776981735 :=
  positive_midpoint (a:=41551380480) (b:=41588736000) (c:=41618718720) (lo:=1775453876) (mid:=1776981735) (hi:=1778208343) (u:=1527859) (v:=1226608) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41573744640=1776368650 :=
  positive_midpoint (a:=41551380480) (b:=41573744640) (c:=41588736000) (lo:=1775453876) (mid:=1776368650) (hi:=1776981735) (u:=914774) (v:=613085) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41566126080=1776056738 :=
  positive_midpoint (a:=41551380480) (b:=41566126080) (c:=41573744640) (lo:=1775453876) (mid:=1776056738) (hi:=1776368650) (u:=602862) (v:=311912) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41558786983=1775756976 :=
  positive_midpoint (a:=41551380480) (b:=41558786983) (c:=41566126080) (lo:=1775453876) (mid:=1775756976) (hi:=1776056738) (u:=303100) (v:=299762) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41581240320=1776674716 :=
  positive_midpoint (a:=41573744640) (b:=41581240320) (c:=41588736000) (lo:=1776368650) (mid:=1776674716) (hi:=1776981735) (u:=306066) (v:=307019) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41603850240=1777600224 :=
  positive_midpoint (a:=41588736000) (b:=41603850240) (c:=41618718720) (lo:=1776981735) (mid:=1777600224) (hi:=1778208343) (u:=618489) (v:=608119) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41596231680=1777288517 :=
  positive_midpoint (a:=41588736000) (b:=41596231680) (c:=41603850240) (lo:=1776981735) (mid:=1777288517) (hi:=1777600224) (u:=306782) (v:=311707) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41611223040=1777901883 :=
  positive_midpoint (a:=41603850240) (b:=41611223040) (c:=41618718720) (lo:=1777600224) (mid:=1777901883) (hi:=1778208343) (u:=301659) (v:=306460) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41648455680=1779423975 :=
  positive_midpoint (a:=41618718720) (b:=41648455680) (c:=41677946880) (lo:=1778208343) (mid:=1779423975) (hi:=1780628741) (u:=1215632) (v:=1204766) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41633587200=1778815861 :=
  positive_midpoint (a:=41618718720) (b:=41633587200) (c:=41648455680) (lo:=1778208343) (mid:=1778815861) (hi:=1779423975) (u:=607518) (v:=608114) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41626091520=1778509521 :=
  positive_midpoint (a:=41618718720) (b:=41626091520) (c:=41633587200) (lo:=1778208343) (mid:=1778509521) (hi:=1778815861) (u:=301178) (v:=306340) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41641082880=1779122314 :=
  positive_midpoint (a:=41633587200) (b:=41641082880) (c:=41648455680) (lo:=1778815861) (mid:=1779122314) (hi:=1779423975) (u:=306453) (v:=301661) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41663201280=1780026578 :=
  positive_midpoint (a:=41648455680) (b:=41663201280) (c:=41677946880) (lo:=1779423975) (mid:=1780026578) (hi:=1780628741) (u:=602603) (v:=602163) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41655951360=1779730453 :=
  positive_midpoint (a:=41648455680) (b:=41655951360) (c:=41663201280) (lo:=1779423975) (mid:=1779730453) (hi:=1780026578) (u:=306478) (v:=296125) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41670574080=1780327781 :=
  positive_midpoint (a:=41663201280) (b:=41670574080) (c:=41677946880) (lo:=1780026578) (mid:=1780327781) (hi:=1780628741) (u:=301203) (v:=300960) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41744916480=1783367780 :=
  positive_midpoint (a:=41677946880) (b:=41744916480) (c:=41802915840) (lo:=1780628741) (mid:=1783367780) (hi:=1785740913) (u:=2739039) (v:=2373133) b3264_3840 b3840_4341 (c3264 h0 h1) (c4341 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41715179520=1782151002 :=
  positive_midpoint (a:=41677946880) (b:=41715179520) (c:=41744916480) (lo:=1780628741) (mid:=1782151002) (hi:=1783367780) (u:=1522261) (v:=1216778) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41700200578=1781538732 :=
  positive_midpoint (a:=41677946880) (b:=41700200578) (c:=41715179520) (lo:=1780628741) (mid:=1781538732) (hi:=1782151002) (u:=909991) (v:=612270) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41692815360=1781236395 :=
  positive_midpoint (a:=41677946880) (b:=41692815360) (c:=41700200578) (lo:=1780628741) (mid:=1781236395) (hi:=1781538732) (u:=607654) (v:=302337) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41685442560=1780934910 :=
  positive_midpoint (a:=41677946880) (b:=41685442560) (c:=41692815360) (lo:=1780628741) (mid:=1780934910) (hi:=1781236395) (u:=306169) (v:=301485) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41707683840=1781844435 :=
  positive_midpoint (a:=41700200578) (b:=41707683840) (c:=41715179520) (lo:=1781538732) (mid:=1781844435) (hi:=1782151002) (u:=305703) (v:=306567) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41730170880=1782764724 :=
  positive_midpoint (a:=41715179520) (b:=41730170880) (c:=41744916480) (lo:=1782151002) (mid:=1782764724) (hi:=1783367780) (u:=613722) (v:=603056) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41722552320=1782453254 :=
  positive_midpoint (a:=41715179520) (b:=41722552320) (c:=41730170880) (lo:=1782151002) (mid:=1782453254) (hi:=1782764724) (u:=302252) (v:=311470) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41737543680=1783066348 :=
  positive_midpoint (a:=41730170880) (b:=41737543680) (c:=41744916480) (lo:=1782764724) (mid:=1783066348) (hi:=1783367780) (u:=301624) (v:=301432) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41774407680=1784574788 :=
  positive_midpoint (a:=41744916480) (b:=41774407680) (c:=41802915840) (lo:=1783367780) (mid:=1784574788) (hi:=1785740913) (u:=1207008) (v:=1166125) b3840_4096 b4096_4341 (c3840 h0 h1) (c4341 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41759784960=1783976131 :=
  positive_midpoint (a:=41744916480) (b:=41759784960) (c:=41774407680) (lo:=1783367780) (mid:=1783976131) (hi:=1784574788) (u:=608351) (v:=598657) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41752084473=1783661441 :=
  positive_midpoint (a:=41744916480) (b:=41752084473) (c:=41759784960) (lo:=1783367780) (mid:=1783661441) (hi:=1783976131) (u:=293661) (v:=314690) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41767081693=1784275158 :=
  positive_midpoint (a:=41759784960) (b:=41767081693) (c:=41774407680) (lo:=1783976131) (mid:=1784275158) (hi:=1784574788) (u:=299027) (v:=299630) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41789521920=1785192421 :=
  positive_midpoint (a:=41774407680) (b:=41789521920) (c:=41802915840) (lo:=1784574788) (mid:=1785192421) (hi:=1785740913) (u:=617633) (v:=548492) b4096_4224 b4224_4341 (c4096 h0 h1) (c4341 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41782026240=1784886464 :=
  positive_midpoint (a:=41774407680) (b:=41782026240) (c:=41789521920) (lo:=1784574788) (mid:=1784886464) (hi:=1785192421) (u:=311676) (v:=305957) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41797017600=1785499521 :=
  positive_midpoint (a:=41789521920) (b:=41797017600) (c:=41802915840) (lo:=1785192421) (mid:=1785499521) (hi:=1785740913) (u:=307100) (v:=241392) b4224_4288 b4288_4341 (c4224 h0 h1) (c4341 h0 h1) (by decide) (by decide)
end ConfirmedCensus41299599360To41802915840
