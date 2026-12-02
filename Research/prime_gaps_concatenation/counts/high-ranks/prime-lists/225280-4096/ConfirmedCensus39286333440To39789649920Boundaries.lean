module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus39286333440To39789649920Bounds0
import ConfirmedCensus39286333440To39789649920Bounds1
import ConfirmedCensus39286333440To39789649920Bounds10
import ConfirmedCensus39286333440To39789649920Bounds11
import ConfirmedCensus39286333440To39789649920Bounds12
import ConfirmedCensus39286333440To39789649920Bounds13
import ConfirmedCensus39286333440To39789649920Bounds14
import ConfirmedCensus39286333440To39789649920Bounds15
import ConfirmedCensus39286333440To39789649920Bounds16
import ConfirmedCensus39286333440To39789649920Bounds17
import ConfirmedCensus39286333440To39789649920Bounds18
import ConfirmedCensus39286333440To39789649920Bounds19
import ConfirmedCensus39286333440To39789649920Bounds2
import ConfirmedCensus39286333440To39789649920Bounds20
import ConfirmedCensus39286333440To39789649920Bounds21
import ConfirmedCensus39286333440To39789649920Bounds22
import ConfirmedCensus39286333440To39789649920Bounds23
import ConfirmedCensus39286333440To39789649920Bounds24
import ConfirmedCensus39286333440To39789649920Bounds25
import ConfirmedCensus39286333440To39789649920Bounds26
import ConfirmedCensus39286333440To39789649920Bounds27
import ConfirmedCensus39286333440To39789649920Bounds28
import ConfirmedCensus39286333440To39789649920Bounds29
import ConfirmedCensus39286333440To39789649920Bounds3
import ConfirmedCensus39286333440To39789649920Bounds30
import ConfirmedCensus39286333440To39789649920Bounds31
import ConfirmedCensus39286333440To39789649920Bounds32
import ConfirmedCensus39286333440To39789649920Bounds33
import ConfirmedCensus39286333440To39789649920Bounds34
import ConfirmedCensus39286333440To39789649920Bounds35
import ConfirmedCensus39286333440To39789649920Bounds36
import ConfirmedCensus39286333440To39789649920Bounds37
import ConfirmedCensus39286333440To39789649920Bounds38
import ConfirmedCensus39286333440To39789649920Bounds39
import ConfirmedCensus39286333440To39789649920Bounds4
import ConfirmedCensus39286333440To39789649920Bounds40
import ConfirmedCensus39286333440To39789649920Bounds41
import ConfirmedCensus39286333440To39789649920Bounds42
import ConfirmedCensus39286333440To39789649920Bounds43
import ConfirmedCensus39286333440To39789649920Bounds44
import ConfirmedCensus39286333440To39789649920Bounds45
import ConfirmedCensus39286333440To39789649920Bounds46
import ConfirmedCensus39286333440To39789649920Bounds47
import ConfirmedCensus39286333440To39789649920Bounds48
import ConfirmedCensus39286333440To39789649920Bounds49
import ConfirmedCensus39286333440To39789649920Bounds5
import ConfirmedCensus39286333440To39789649920Bounds50
import ConfirmedCensus39286333440To39789649920Bounds51
import ConfirmedCensus39286333440To39789649920Bounds52
import ConfirmedCensus39286333440To39789649920Bounds53
import ConfirmedCensus39286333440To39789649920Bounds54
import ConfirmedCensus39286333440To39789649920Bounds55
import ConfirmedCensus39286333440To39789649920Bounds56
import ConfirmedCensus39286333440To39789649920Bounds57
import ConfirmedCensus39286333440To39789649920Bounds58
import ConfirmedCensus39286333440To39789649920Bounds59
import ConfirmedCensus39286333440To39789649920Bounds6
import ConfirmedCensus39286333440To39789649920Bounds60
import ConfirmedCensus39286333440To39789649920Bounds61
import ConfirmedCensus39286333440To39789649920Bounds62
import ConfirmedCensus39286333440To39789649920Bounds63
import ConfirmedCensus39286333440To39789649920Bounds64
import ConfirmedCensus39286333440To39789649920Bounds65
import ConfirmedCensus39286333440To39789649920Bounds66
import ConfirmedCensus39286333440To39789649920Bounds67
import ConfirmedCensus39286333440To39789649920Bounds7
import ConfirmedCensus39286333440To39789649920Bounds8
import ConfirmedCensus39286333440To39789649920Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus39286333440To39789649920
theorem b0_128 : Nat.count Nat.Prime 39286333440+614784 ≤ Nat.count Nat.Prime 39301324800 :=
  join_positive_delta (a:=39286333440) (b:=39293952000) (c:=39301324800) (u:=312528) (v:=302256) (w:=614784) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 39286333440+921736 ≤ Nat.count Nat.Prime 39308820480 :=
  join_positive_delta (a:=39286333440) (b:=39301324800) (c:=39308820480) (u:=614784) (v:=306952) (w:=921736) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 39308820480+614620 ≤ Nat.count Nat.Prime 39323811840 :=
  join_positive_delta (a:=39308820480) (b:=39316193280) (c:=39323811840) (u:=302374) (v:=312246) (w:=614620) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 39286333440+1536356 ≤ Nat.count Nat.Prime 39323811840 :=
  join_positive_delta (a:=39286333440) (b:=39308820480) (c:=39323811840) (u:=921736) (v:=614620) (w:=1536356) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 39323811840+604428 ≤ Nat.count Nat.Prime 39338557440 :=
  join_positive_delta (a:=39323811840) (b:=39331184640) (c:=39338557440) (u:=301983) (v:=302445) (w:=604428) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 39338557440+614388 ≤ Nat.count Nat.Prime 39353548800 :=
  join_positive_delta (a:=39338557440) (b:=39346053120) (c:=39353548800) (u:=307310) (v:=307078) (w:=614388) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 39323811840+1218816 ≤ Nat.count Nat.Prime 39353548800 :=
  join_positive_delta (a:=39323811840) (b:=39338557440) (c:=39353548800) (u:=604428) (v:=614388) (w:=1218816) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 39286333440+2755172 ≤ Nat.count Nat.Prime 39353548800 :=
  join_positive_delta (a:=39286333440) (b:=39323811840) (c:=39353548800) (u:=1536356) (v:=1218816) (w:=2755172) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 39353548800+604513 ≤ Nat.count Nat.Prime 39368294400 :=
  join_positive_delta (a:=39353548800) (b:=39361167360) (c:=39368294400) (u:=312278) (v:=292235) (w:=604513) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 39368294400+599739 ≤ Nat.count Nat.Prime 39382917120 :=
  join_positive_delta (a:=39368294400) (b:=39375544320) (c:=39382917120) (u:=297456) (v:=302283) (w:=599739) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 39353548800+1204252 ≤ Nat.count Nat.Prime 39382917120 :=
  join_positive_delta (a:=39353548800) (b:=39368294400) (c:=39382917120) (u:=604513) (v:=599739) (w:=1204252) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 39382917120+604480 ≤ Nat.count Nat.Prime 39397662720 :=
  join_positive_delta (a:=39382917120) (b:=39390167040) (c:=39397662720) (u:=297207) (v:=307273) (w:=604480) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 39397662720+589470 ≤ Nat.count Nat.Prime 39412039680 :=
  join_positive_delta (a:=39397662720) (b:=39404789760) (c:=39412039680) (u:=292120) (v:=297350) (w:=589470) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 39382917120+1193950 ≤ Nat.count Nat.Prime 39412039680 :=
  join_positive_delta (a:=39382917120) (b:=39397662720) (c:=39412039680) (u:=604480) (v:=589470) (w:=1193950) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 39353548800+2398202 ≤ Nat.count Nat.Prime 39412039680 :=
  join_positive_delta (a:=39353548800) (b:=39382917120) (c:=39412039680) (u:=1204252) (v:=1193950) (w:=2398202) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 39286333440+5153374 ≤ Nat.count Nat.Prime 39412039680 :=
  join_positive_delta (a:=39286333440) (b:=39353548800) (c:=39412039680) (u:=2755172) (v:=2398202) (w:=5153374) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 39412039680+604710 ≤ Nat.count Nat.Prime 39426785280 :=
  join_positive_delta (a:=39412039680) (b:=39419586016) (c:=39426785280) (u:=309039) (v:=295671) (w:=604710) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 39412039680+901790 ≤ Nat.count Nat.Prime 39434035200 :=
  join_positive_delta (a:=39412039680) (b:=39426785280) (c:=39434035200) (u:=604710) (v:=297080) (w:=901790) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 39434035200+604584 ≤ Nat.count Nat.Prime 39448780800 :=
  join_positive_delta (a:=39434035200) (b:=39441408000) (c:=39448780800) (u:=302303) (v:=302281) (w:=604584) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 39412039680+1506374 ≤ Nat.count Nat.Prime 39448780800 :=
  join_positive_delta (a:=39412039680) (b:=39434035200) (c:=39448780800) (u:=901790) (v:=604584) (w:=1506374) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 39448780800+598949 ≤ Nat.count Nat.Prime 39463403520 :=
  join_positive_delta (a:=39448780800) (b:=39456153600) (c:=39463403520) (u:=302173) (v:=296776) (w:=598949) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 39463403520+598690 ≤ Nat.count Nat.Prime 39478026240 :=
  join_positive_delta (a:=39463403520) (b:=39470653440) (c:=39478026240) (u:=296512) (v:=302178) (w:=598690) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 39448780800+1197639 ≤ Nat.count Nat.Prime 39478026240 :=
  join_positive_delta (a:=39448780800) (b:=39463403520) (c:=39478026240) (u:=598949) (v:=598690) (w:=1197639) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 39412039680+2704013 ≤ Nat.count Nat.Prime 39478026240 :=
  join_positive_delta (a:=39412039680) (b:=39448780800) (c:=39478026240) (u:=1506374) (v:=1197639) (w:=2704013) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 39478026240+623995 ≤ Nat.count Nat.Prime 39493263360 :=
  join_positive_delta (a:=39478026240) (b:=39485767680) (c:=39493263360) (u:=317369) (v:=306626) (w:=623995) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 39493263360+624138 ≤ Nat.count Nat.Prime 39508500480 :=
  join_positive_delta (a:=39493263360) (b:=39501004800) (c:=39508500480) (u:=316971) (v:=307167) (w:=624138) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 39478026240+1248133 ≤ Nat.count Nat.Prime 39508500480 :=
  join_positive_delta (a:=39478026240) (b:=39493263360) (c:=39508500480) (u:=623995) (v:=624138) (w:=1248133) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 39508500480+618904 ≤ Nat.count Nat.Prime 39523614720 :=
  join_positive_delta (a:=39508500480) (b:=39515873280) (c:=39523614720) (u:=301952) (v:=316952) (w:=618904) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 39523614720+604114 ≤ Nat.count Nat.Prime 39538360320 :=
  join_positive_delta (a:=39523614720) (b:=39530864640) (c:=39538360320) (u:=296581) (v:=307533) (w:=604114) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 39508500480+1223018 ≤ Nat.count Nat.Prime 39538360320 :=
  join_positive_delta (a:=39508500480) (b:=39523614720) (c:=39538360320) (u:=618904) (v:=604114) (w:=1223018) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 39478026240+2471151 ≤ Nat.count Nat.Prime 39538360320 :=
  join_positive_delta (a:=39478026240) (b:=39508500480) (c:=39538360320) (u:=1248133) (v:=1223018) (w:=2471151) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 39412039680+5175164 ≤ Nat.count Nat.Prime 39538360320 :=
  join_positive_delta (a:=39412039680) (b:=39478026240) (c:=39538360320) (u:=2704013) (v:=2471151) (w:=5175164) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 39286333440+10328538 ≤ Nat.count Nat.Prime 39538360320 :=
  join_positive_delta (a:=39286333440) (b:=39412039680) (c:=39538360320) (u:=5153374) (v:=5175164) (w:=10328538) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 39538360320+593817 ≤ Nat.count Nat.Prime 39552860160 :=
  join_positive_delta (a:=39538360320) (b:=39545364480) (c:=39552860160) (u:=286970) (v:=306847) (w:=593817) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 39538360320+901069 ≤ Nat.count Nat.Prime 39560355840 :=
  join_positive_delta (a:=39538360320) (b:=39552860160) (c:=39560355840) (u:=593817) (v:=307252) (w:=901069) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 39560355840+604606 ≤ Nat.count Nat.Prime 39575101440 :=
  join_positive_delta (a:=39560355840) (b:=39567761771) (c:=39575101440) (u:=303472) (v:=301134) (w:=604606) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 39538360320+1505675 ≤ Nat.count Nat.Prime 39575101440 :=
  join_positive_delta (a:=39538360320) (b:=39560355840) (c:=39575101440) (u:=901069) (v:=604606) (w:=1505675) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 39575101440+614750 ≤ Nat.count Nat.Prime 39590092800 :=
  join_positive_delta (a:=39575101440) (b:=39582720000) (c:=39590092800) (u:=312277) (v:=302473) (w:=614750) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 39590092800+619957 ≤ Nat.count Nat.Prime 39605207040 :=
  join_positive_delta (a:=39590092800) (b:=39597588480) (c:=39605207040) (u:=307347) (v:=312610) (w:=619957) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 39575101440+1234707 ≤ Nat.count Nat.Prime 39605207040 :=
  join_positive_delta (a:=39575101440) (b:=39590092800) (c:=39605207040) (u:=614750) (v:=619957) (w:=1234707) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 39538360320+2740382 ≤ Nat.count Nat.Prime 39605207040 :=
  join_positive_delta (a:=39538360320) (b:=39575101440) (c:=39605207040) (u:=1505675) (v:=1234707) (w:=2740382) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 39605207040+599848 ≤ Nat.count Nat.Prime 39619829760 :=
  join_positive_delta (a:=39605207040) (b:=39612579840) (c:=39619829760) (u:=302383) (v:=297465) (w:=599848) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 39619829760+609193 ≤ Nat.count Nat.Prime 39634698240 :=
  join_positive_delta (a:=39619829760) (b:=39627325440) (c:=39634698240) (u:=307045) (v:=302148) (w:=609193) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 39605207040+1209041 ≤ Nat.count Nat.Prime 39634698240 :=
  join_positive_delta (a:=39605207040) (b:=39619829760) (c:=39634698240) (u:=599848) (v:=609193) (w:=1209041) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 39634698240+608635 ≤ Nat.count Nat.Prime 39649566720 :=
  join_positive_delta (a:=39634698240) (b:=39642071040) (c:=39649566720) (u:=302111) (v:=306524) (w:=608635) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 39649566720+594044 ≤ Nat.count Nat.Prime 39664066560 :=
  join_positive_delta (a:=39649566720) (b:=39656816640) (c:=39664066560) (u:=296765) (v:=297279) (w:=594044) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 39634698240+1202679 ≤ Nat.count Nat.Prime 39664066560 :=
  join_positive_delta (a:=39634698240) (b:=39649566720) (c:=39664066560) (u:=608635) (v:=594044) (w:=1202679) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 39605207040+2411720 ≤ Nat.count Nat.Prime 39664066560 :=
  join_positive_delta (a:=39605207040) (b:=39634698240) (c:=39664066560) (u:=1209041) (v:=1202679) (w:=2411720) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 39538360320+5152102 ≤ Nat.count Nat.Prime 39664066560 :=
  join_positive_delta (a:=39538360320) (b:=39605207040) (c:=39664066560) (u:=2740382) (v:=2411720) (w:=5152102) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 39664066560+624292 ≤ Nat.count Nat.Prime 39679303680 :=
  join_positive_delta (a:=39664066560) (b:=39671685120) (c:=39679303680) (u:=312378) (v:=311914) (w:=624292) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 39664066560+927035 ≤ Nat.count Nat.Prime 39686676480 :=
  join_positive_delta (a:=39664066560) (b:=39679303680) (c:=39686676480) (u:=624292) (v:=302743) (w:=927035) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 39686676480+593392 ≤ Nat.count Nat.Prime 39701176320 :=
  join_positive_delta (a:=39686676480) (b:=39693926400) (c:=39701176320) (u:=296343) (v:=297049) (w:=593392) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 39664066560+1520427 ≤ Nat.count Nat.Prime 39701176320 :=
  join_positive_delta (a:=39664066560) (b:=39686676480) (c:=39701176320) (u:=927035) (v:=593392) (w:=1520427) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 39701176320+599314 ≤ Nat.count Nat.Prime 39715799040 :=
  join_positive_delta (a:=39701176320) (b:=39708549120) (c:=39715799040) (u:=302349) (v:=296965) (w:=599314) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 39715799040+624562 ≤ Nat.count Nat.Prime 39731036160 :=
  join_positive_delta (a:=39715799040) (b:=39723540480) (c:=39731036160) (u:=317578) (v:=306984) (w:=624562) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 39701176320+1223876 ≤ Nat.count Nat.Prime 39731036160 :=
  join_positive_delta (a:=39701176320) (b:=39715799040) (c:=39731036160) (u:=599314) (v:=624562) (w:=1223876) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 39664066560+2744303 ≤ Nat.count Nat.Prime 39731036160 :=
  join_positive_delta (a:=39664066560) (b:=39701176320) (c:=39731036160) (u:=1520427) (v:=1223876) (w:=2744303) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 39731036160+604871 ≤ Nat.count Nat.Prime 39745781760 :=
  join_positive_delta (a:=39731036160) (b:=39738531840) (c:=39745781760) (u:=307407) (v:=297464) (w:=604871) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 39745781760+604614 ≤ Nat.count Nat.Prime 39760527360 :=
  join_positive_delta (a:=39745781760) (b:=39753400320) (c:=39760527360) (u:=311968) (v:=292646) (w:=604614) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 39731036160+1209485 ≤ Nat.count Nat.Prime 39760527360 :=
  join_positive_delta (a:=39731036160) (b:=39745781760) (c:=39760527360) (u:=604871) (v:=604614) (w:=1209485) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 39760527360+589247 ≤ Nat.count Nat.Prime 39774904320 :=
  join_positive_delta (a:=39760527360) (b:=39767654400) (c:=39774904320) (u:=292090) (v:=297157) (w:=589247) b4096_4160 b4160_4224 (by decide)
theorem b4224_4350 : Nat.count Nat.Prime 39774904320+603791 ≤ Nat.count Nat.Prime 39789649920 :=
  join_positive_delta (a:=39774904320) (b:=39782522880) (c:=39789649920) (u:=312018) (v:=291773) (w:=603791) b4224_4288 b4288_4350 (by decide)
theorem b4096_4350 : Nat.count Nat.Prime 39760527360+1193038 ≤ Nat.count Nat.Prime 39789649920 :=
  join_positive_delta (a:=39760527360) (b:=39774904320) (c:=39789649920) (u:=589247) (v:=603791) (w:=1193038) b4096_4224 b4224_4350 (by decide)
theorem b3840_4350 : Nat.count Nat.Prime 39731036160+2402523 ≤ Nat.count Nat.Prime 39789649920 :=
  join_positive_delta (a:=39731036160) (b:=39760527360) (c:=39789649920) (u:=1209485) (v:=1193038) (w:=2402523) b3840_4096 b4096_4350 (by decide)
theorem b3264_4350 : Nat.count Nat.Prime 39664066560+5146826 ≤ Nat.count Nat.Prime 39789649920 :=
  join_positive_delta (a:=39664066560) (b:=39731036160) (c:=39789649920) (u:=2744303) (v:=2402523) (w:=5146826) b3264_3840 b3840_4350 (by decide)
theorem b2176_4350 : Nat.count Nat.Prime 39538360320+10298928 ≤ Nat.count Nat.Prime 39789649920 :=
  join_positive_delta (a:=39538360320) (b:=39664066560) (c:=39789649920) (u:=5152102) (v:=5146826) (w:=10298928) b2176_3264 b3264_4350 (by decide)
theorem b0_4350 : Nat.count Nat.Prime 39286333440+20627466 ≤ Nat.count Nat.Prime 39789649920 :=
  join_positive_delta (a:=39286333440) (b:=39538360320) (c:=39789649920) (u:=10328538) (v:=10298928) (w:=20627466) b0_2176 b2176_4350 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39286333440=1682709867 := h0
theorem c4350 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39789649920=1703337333 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39538360320=1693038405 :=
  positive_midpoint (a:=39286333440) (b:=39538360320) (c:=39789649920) (lo:=1682709867) (mid:=1693038405) (hi:=1703337333) (u:=10328538) (v:=10298928) b0_2176 b2176_4350 (c0 h0 h1) (c4350 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39412039680=1687863241 :=
  positive_midpoint (a:=39286333440) (b:=39412039680) (c:=39538360320) (lo:=1682709867) (mid:=1687863241) (hi:=1693038405) (u:=5153374) (v:=5175164) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39353548800=1685465039 :=
  positive_midpoint (a:=39286333440) (b:=39353548800) (c:=39412039680) (lo:=1682709867) (mid:=1685465039) (hi:=1687863241) (u:=2755172) (v:=2398202) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39323811840=1684246223 :=
  positive_midpoint (a:=39286333440) (b:=39323811840) (c:=39353548800) (lo:=1682709867) (mid:=1684246223) (hi:=1685465039) (u:=1536356) (v:=1218816) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39308820480=1683631603 :=
  positive_midpoint (a:=39286333440) (b:=39308820480) (c:=39323811840) (lo:=1682709867) (mid:=1683631603) (hi:=1684246223) (u:=921736) (v:=614620) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39301324800=1683324651 :=
  positive_midpoint (a:=39286333440) (b:=39301324800) (c:=39308820480) (lo:=1682709867) (mid:=1683324651) (hi:=1683631603) (u:=614784) (v:=306952) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39293952000=1683022395 :=
  positive_midpoint (a:=39286333440) (b:=39293952000) (c:=39301324800) (lo:=1682709867) (mid:=1683022395) (hi:=1683324651) (u:=312528) (v:=302256) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39316193280=1683933977 :=
  positive_midpoint (a:=39308820480) (b:=39316193280) (c:=39323811840) (lo:=1683631603) (mid:=1683933977) (hi:=1684246223) (u:=302374) (v:=312246) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39338557440=1684850651 :=
  positive_midpoint (a:=39323811840) (b:=39338557440) (c:=39353548800) (lo:=1684246223) (mid:=1684850651) (hi:=1685465039) (u:=604428) (v:=614388) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39331184640=1684548206 :=
  positive_midpoint (a:=39323811840) (b:=39331184640) (c:=39338557440) (lo:=1684246223) (mid:=1684548206) (hi:=1684850651) (u:=301983) (v:=302445) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39346053120=1685157961 :=
  positive_midpoint (a:=39338557440) (b:=39346053120) (c:=39353548800) (lo:=1684850651) (mid:=1685157961) (hi:=1685465039) (u:=307310) (v:=307078) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39382917120=1686669291 :=
  positive_midpoint (a:=39353548800) (b:=39382917120) (c:=39412039680) (lo:=1685465039) (mid:=1686669291) (hi:=1687863241) (u:=1204252) (v:=1193950) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39368294400=1686069552 :=
  positive_midpoint (a:=39353548800) (b:=39368294400) (c:=39382917120) (lo:=1685465039) (mid:=1686069552) (hi:=1686669291) (u:=604513) (v:=599739) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39361167360=1685777317 :=
  positive_midpoint (a:=39353548800) (b:=39361167360) (c:=39368294400) (lo:=1685465039) (mid:=1685777317) (hi:=1686069552) (u:=312278) (v:=292235) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39375544320=1686367008 :=
  positive_midpoint (a:=39368294400) (b:=39375544320) (c:=39382917120) (lo:=1686069552) (mid:=1686367008) (hi:=1686669291) (u:=297456) (v:=302283) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39397662720=1687273771 :=
  positive_midpoint (a:=39382917120) (b:=39397662720) (c:=39412039680) (lo:=1686669291) (mid:=1687273771) (hi:=1687863241) (u:=604480) (v:=589470) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39390167040=1686966498 :=
  positive_midpoint (a:=39382917120) (b:=39390167040) (c:=39397662720) (lo:=1686669291) (mid:=1686966498) (hi:=1687273771) (u:=297207) (v:=307273) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39404789760=1687565891 :=
  positive_midpoint (a:=39397662720) (b:=39404789760) (c:=39412039680) (lo:=1687273771) (mid:=1687565891) (hi:=1687863241) (u:=292120) (v:=297350) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39478026240=1690567254 :=
  positive_midpoint (a:=39412039680) (b:=39478026240) (c:=39538360320) (lo:=1687863241) (mid:=1690567254) (hi:=1693038405) (u:=2704013) (v:=2471151) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39448780800=1689369615 :=
  positive_midpoint (a:=39412039680) (b:=39448780800) (c:=39478026240) (lo:=1687863241) (mid:=1689369615) (hi:=1690567254) (u:=1506374) (v:=1197639) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39434035200=1688765031 :=
  positive_midpoint (a:=39412039680) (b:=39434035200) (c:=39448780800) (lo:=1687863241) (mid:=1688765031) (hi:=1689369615) (u:=901790) (v:=604584) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39426785280=1688467951 :=
  positive_midpoint (a:=39412039680) (b:=39426785280) (c:=39434035200) (lo:=1687863241) (mid:=1688467951) (hi:=1688765031) (u:=604710) (v:=297080) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39419586016=1688172280 :=
  positive_midpoint (a:=39412039680) (b:=39419586016) (c:=39426785280) (lo:=1687863241) (mid:=1688172280) (hi:=1688467951) (u:=309039) (v:=295671) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39441408000=1689067334 :=
  positive_midpoint (a:=39434035200) (b:=39441408000) (c:=39448780800) (lo:=1688765031) (mid:=1689067334) (hi:=1689369615) (u:=302303) (v:=302281) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39463403520=1689968564 :=
  positive_midpoint (a:=39448780800) (b:=39463403520) (c:=39478026240) (lo:=1689369615) (mid:=1689968564) (hi:=1690567254) (u:=598949) (v:=598690) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39456153600=1689671788 :=
  positive_midpoint (a:=39448780800) (b:=39456153600) (c:=39463403520) (lo:=1689369615) (mid:=1689671788) (hi:=1689968564) (u:=302173) (v:=296776) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39470653440=1690265076 :=
  positive_midpoint (a:=39463403520) (b:=39470653440) (c:=39478026240) (lo:=1689968564) (mid:=1690265076) (hi:=1690567254) (u:=296512) (v:=302178) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39508500480=1691815387 :=
  positive_midpoint (a:=39478026240) (b:=39508500480) (c:=39538360320) (lo:=1690567254) (mid:=1691815387) (hi:=1693038405) (u:=1248133) (v:=1223018) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39493263360=1691191249 :=
  positive_midpoint (a:=39478026240) (b:=39493263360) (c:=39508500480) (lo:=1690567254) (mid:=1691191249) (hi:=1691815387) (u:=623995) (v:=624138) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39485767680=1690884623 :=
  positive_midpoint (a:=39478026240) (b:=39485767680) (c:=39493263360) (lo:=1690567254) (mid:=1690884623) (hi:=1691191249) (u:=317369) (v:=306626) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39501004800=1691508220 :=
  positive_midpoint (a:=39493263360) (b:=39501004800) (c:=39508500480) (lo:=1691191249) (mid:=1691508220) (hi:=1691815387) (u:=316971) (v:=307167) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39523614720=1692434291 :=
  positive_midpoint (a:=39508500480) (b:=39523614720) (c:=39538360320) (lo:=1691815387) (mid:=1692434291) (hi:=1693038405) (u:=618904) (v:=604114) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39515873280=1692117339 :=
  positive_midpoint (a:=39508500480) (b:=39515873280) (c:=39523614720) (lo:=1691815387) (mid:=1692117339) (hi:=1692434291) (u:=301952) (v:=316952) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39530864640=1692730872 :=
  positive_midpoint (a:=39523614720) (b:=39530864640) (c:=39538360320) (lo:=1692434291) (mid:=1692730872) (hi:=1693038405) (u:=296581) (v:=307533) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39664066560=1698190507 :=
  positive_midpoint (a:=39538360320) (b:=39664066560) (c:=39789649920) (lo:=1693038405) (mid:=1698190507) (hi:=1703337333) (u:=5152102) (v:=5146826) b2176_3264 b3264_4350 (c2176 h0 h1) (c4350 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39605207040=1695778787 :=
  positive_midpoint (a:=39538360320) (b:=39605207040) (c:=39664066560) (lo:=1693038405) (mid:=1695778787) (hi:=1698190507) (u:=2740382) (v:=2411720) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39575101440=1694544080 :=
  positive_midpoint (a:=39538360320) (b:=39575101440) (c:=39605207040) (lo:=1693038405) (mid:=1694544080) (hi:=1695778787) (u:=1505675) (v:=1234707) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39560355840=1693939474 :=
  positive_midpoint (a:=39538360320) (b:=39560355840) (c:=39575101440) (lo:=1693038405) (mid:=1693939474) (hi:=1694544080) (u:=901069) (v:=604606) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39552860160=1693632222 :=
  positive_midpoint (a:=39538360320) (b:=39552860160) (c:=39560355840) (lo:=1693038405) (mid:=1693632222) (hi:=1693939474) (u:=593817) (v:=307252) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39545364480=1693325375 :=
  positive_midpoint (a:=39538360320) (b:=39545364480) (c:=39552860160) (lo:=1693038405) (mid:=1693325375) (hi:=1693632222) (u:=286970) (v:=306847) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39567761771=1694242946 :=
  positive_midpoint (a:=39560355840) (b:=39567761771) (c:=39575101440) (lo:=1693939474) (mid:=1694242946) (hi:=1694544080) (u:=303472) (v:=301134) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39590092800=1695158830 :=
  positive_midpoint (a:=39575101440) (b:=39590092800) (c:=39605207040) (lo:=1694544080) (mid:=1695158830) (hi:=1695778787) (u:=614750) (v:=619957) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39582720000=1694856357 :=
  positive_midpoint (a:=39575101440) (b:=39582720000) (c:=39590092800) (lo:=1694544080) (mid:=1694856357) (hi:=1695158830) (u:=312277) (v:=302473) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39597588480=1695466177 :=
  positive_midpoint (a:=39590092800) (b:=39597588480) (c:=39605207040) (lo:=1695158830) (mid:=1695466177) (hi:=1695778787) (u:=307347) (v:=312610) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39634698240=1696987828 :=
  positive_midpoint (a:=39605207040) (b:=39634698240) (c:=39664066560) (lo:=1695778787) (mid:=1696987828) (hi:=1698190507) (u:=1209041) (v:=1202679) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39619829760=1696378635 :=
  positive_midpoint (a:=39605207040) (b:=39619829760) (c:=39634698240) (lo:=1695778787) (mid:=1696378635) (hi:=1696987828) (u:=599848) (v:=609193) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39612579840=1696081170 :=
  positive_midpoint (a:=39605207040) (b:=39612579840) (c:=39619829760) (lo:=1695778787) (mid:=1696081170) (hi:=1696378635) (u:=302383) (v:=297465) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39627325440=1696685680 :=
  positive_midpoint (a:=39619829760) (b:=39627325440) (c:=39634698240) (lo:=1696378635) (mid:=1696685680) (hi:=1696987828) (u:=307045) (v:=302148) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39649566720=1697596463 :=
  positive_midpoint (a:=39634698240) (b:=39649566720) (c:=39664066560) (lo:=1696987828) (mid:=1697596463) (hi:=1698190507) (u:=608635) (v:=594044) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39642071040=1697289939 :=
  positive_midpoint (a:=39634698240) (b:=39642071040) (c:=39649566720) (lo:=1696987828) (mid:=1697289939) (hi:=1697596463) (u:=302111) (v:=306524) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39656816640=1697893228 :=
  positive_midpoint (a:=39649566720) (b:=39656816640) (c:=39664066560) (lo:=1697596463) (mid:=1697893228) (hi:=1698190507) (u:=296765) (v:=297279) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39731036160=1700934810 :=
  positive_midpoint (a:=39664066560) (b:=39731036160) (c:=39789649920) (lo:=1698190507) (mid:=1700934810) (hi:=1703337333) (u:=2744303) (v:=2402523) b3264_3840 b3840_4350 (c3264 h0 h1) (c4350 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39701176320=1699710934 :=
  positive_midpoint (a:=39664066560) (b:=39701176320) (c:=39731036160) (lo:=1698190507) (mid:=1699710934) (hi:=1700934810) (u:=1520427) (v:=1223876) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39686676480=1699117542 :=
  positive_midpoint (a:=39664066560) (b:=39686676480) (c:=39701176320) (lo:=1698190507) (mid:=1699117542) (hi:=1699710934) (u:=927035) (v:=593392) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39679303680=1698814799 :=
  positive_midpoint (a:=39664066560) (b:=39679303680) (c:=39686676480) (lo:=1698190507) (mid:=1698814799) (hi:=1699117542) (u:=624292) (v:=302743) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39671685120=1698502885 :=
  positive_midpoint (a:=39664066560) (b:=39671685120) (c:=39679303680) (lo:=1698190507) (mid:=1698502885) (hi:=1698814799) (u:=312378) (v:=311914) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39693926400=1699413885 :=
  positive_midpoint (a:=39686676480) (b:=39693926400) (c:=39701176320) (lo:=1699117542) (mid:=1699413885) (hi:=1699710934) (u:=296343) (v:=297049) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39715799040=1700310248 :=
  positive_midpoint (a:=39701176320) (b:=39715799040) (c:=39731036160) (lo:=1699710934) (mid:=1700310248) (hi:=1700934810) (u:=599314) (v:=624562) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39708549120=1700013283 :=
  positive_midpoint (a:=39701176320) (b:=39708549120) (c:=39715799040) (lo:=1699710934) (mid:=1700013283) (hi:=1700310248) (u:=302349) (v:=296965) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39723540480=1700627826 :=
  positive_midpoint (a:=39715799040) (b:=39723540480) (c:=39731036160) (lo:=1700310248) (mid:=1700627826) (hi:=1700934810) (u:=317578) (v:=306984) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39760527360=1702144295 :=
  positive_midpoint (a:=39731036160) (b:=39760527360) (c:=39789649920) (lo:=1700934810) (mid:=1702144295) (hi:=1703337333) (u:=1209485) (v:=1193038) b3840_4096 b4096_4350 (c3840 h0 h1) (c4350 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39745781760=1701539681 :=
  positive_midpoint (a:=39731036160) (b:=39745781760) (c:=39760527360) (lo:=1700934810) (mid:=1701539681) (hi:=1702144295) (u:=604871) (v:=604614) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39738531840=1701242217 :=
  positive_midpoint (a:=39731036160) (b:=39738531840) (c:=39745781760) (lo:=1700934810) (mid:=1701242217) (hi:=1701539681) (u:=307407) (v:=297464) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39753400320=1701851649 :=
  positive_midpoint (a:=39745781760) (b:=39753400320) (c:=39760527360) (lo:=1701539681) (mid:=1701851649) (hi:=1702144295) (u:=311968) (v:=292646) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39774904320=1702733542 :=
  positive_midpoint (a:=39760527360) (b:=39774904320) (c:=39789649920) (lo:=1702144295) (mid:=1702733542) (hi:=1703337333) (u:=589247) (v:=603791) b4096_4224 b4224_4350 (c4096 h0 h1) (c4350 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39767654400=1702436385 :=
  positive_midpoint (a:=39760527360) (b:=39767654400) (c:=39774904320) (lo:=1702144295) (mid:=1702436385) (hi:=1702733542) (u:=292090) (v:=297157) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39782522880=1703045560 :=
  positive_midpoint (a:=39774904320) (b:=39782522880) (c:=39789649920) (lo:=1702733542) (mid:=1703045560) (hi:=1703337333) (u:=312018) (v:=291773) b4224_4288 b4288_4350 (c4224 h0 h1) (c4350 h0 h1) (by decide) (by decide)
end ConfirmedCensus39286333440To39789649920
