module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Bounds0
import ConfirmedCensus28213370880To28716687360Bounds1
import ConfirmedCensus28213370880To28716687360Bounds10
import ConfirmedCensus28213370880To28716687360Bounds11
import ConfirmedCensus28213370880To28716687360Bounds12
import ConfirmedCensus28213370880To28716687360Bounds13
import ConfirmedCensus28213370880To28716687360Bounds14
import ConfirmedCensus28213370880To28716687360Bounds15
import ConfirmedCensus28213370880To28716687360Bounds16
import ConfirmedCensus28213370880To28716687360Bounds17
import ConfirmedCensus28213370880To28716687360Bounds18
import ConfirmedCensus28213370880To28716687360Bounds19
import ConfirmedCensus28213370880To28716687360Bounds2
import ConfirmedCensus28213370880To28716687360Bounds20
import ConfirmedCensus28213370880To28716687360Bounds21
import ConfirmedCensus28213370880To28716687360Bounds22
import ConfirmedCensus28213370880To28716687360Bounds23
import ConfirmedCensus28213370880To28716687360Bounds24
import ConfirmedCensus28213370880To28716687360Bounds25
import ConfirmedCensus28213370880To28716687360Bounds26
import ConfirmedCensus28213370880To28716687360Bounds27
import ConfirmedCensus28213370880To28716687360Bounds28
import ConfirmedCensus28213370880To28716687360Bounds29
import ConfirmedCensus28213370880To28716687360Bounds3
import ConfirmedCensus28213370880To28716687360Bounds30
import ConfirmedCensus28213370880To28716687360Bounds31
import ConfirmedCensus28213370880To28716687360Bounds32
import ConfirmedCensus28213370880To28716687360Bounds33
import ConfirmedCensus28213370880To28716687360Bounds34
import ConfirmedCensus28213370880To28716687360Bounds35
import ConfirmedCensus28213370880To28716687360Bounds36
import ConfirmedCensus28213370880To28716687360Bounds37
import ConfirmedCensus28213370880To28716687360Bounds38
import ConfirmedCensus28213370880To28716687360Bounds39
import ConfirmedCensus28213370880To28716687360Bounds4
import ConfirmedCensus28213370880To28716687360Bounds40
import ConfirmedCensus28213370880To28716687360Bounds41
import ConfirmedCensus28213370880To28716687360Bounds42
import ConfirmedCensus28213370880To28716687360Bounds43
import ConfirmedCensus28213370880To28716687360Bounds44
import ConfirmedCensus28213370880To28716687360Bounds45
import ConfirmedCensus28213370880To28716687360Bounds46
import ConfirmedCensus28213370880To28716687360Bounds47
import ConfirmedCensus28213370880To28716687360Bounds48
import ConfirmedCensus28213370880To28716687360Bounds49
import ConfirmedCensus28213370880To28716687360Bounds5
import ConfirmedCensus28213370880To28716687360Bounds50
import ConfirmedCensus28213370880To28716687360Bounds51
import ConfirmedCensus28213370880To28716687360Bounds52
import ConfirmedCensus28213370880To28716687360Bounds53
import ConfirmedCensus28213370880To28716687360Bounds54
import ConfirmedCensus28213370880To28716687360Bounds55
import ConfirmedCensus28213370880To28716687360Bounds56
import ConfirmedCensus28213370880To28716687360Bounds57
import ConfirmedCensus28213370880To28716687360Bounds58
import ConfirmedCensus28213370880To28716687360Bounds59
import ConfirmedCensus28213370880To28716687360Bounds6
import ConfirmedCensus28213370880To28716687360Bounds60
import ConfirmedCensus28213370880To28716687360Bounds61
import ConfirmedCensus28213370880To28716687360Bounds62
import ConfirmedCensus28213370880To28716687360Bounds63
import ConfirmedCensus28213370880To28716687360Bounds64
import ConfirmedCensus28213370880To28716687360Bounds65
import ConfirmedCensus28213370880To28716687360Bounds66
import ConfirmedCensus28213370880To28716687360Bounds67
import ConfirmedCensus28213370880To28716687360Bounds68
import ConfirmedCensus28213370880To28716687360Bounds69
import ConfirmedCensus28213370880To28716687360Bounds7
import ConfirmedCensus28213370880To28716687360Bounds70
import ConfirmedCensus28213370880To28716687360Bounds71
import ConfirmedCensus28213370880To28716687360Bounds8
import ConfirmedCensus28213370880To28716687360Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem b0_128 : Nat.count Nat.Prime 28213370880+566571 ≤ Nat.count Nat.Prime 28227010560 :=
  join_positive_delta (a:=28213370880) (b:=28220252160) (c:=28227010560) (u:=285794) (v:=280777) (w:=566571) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 28213370880+862306 ≤ Nat.count Nat.Prime 28234137600 :=
  join_positive_delta (a:=28213370880) (b:=28227010560) (c:=28234137600) (u:=566571) (v:=295735) (w:=862306) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 28234137600+566421 ≤ Nat.count Nat.Prime 28247777280 :=
  join_positive_delta (a:=28234137600) (b:=28241018880) (c:=28247777280) (u:=285916) (v:=280505) (w:=566421) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 28213370880+1428727 ≤ Nat.count Nat.Prime 28247777280 :=
  join_positive_delta (a:=28213370880) (b:=28234137600) (c:=28247777280) (u:=862306) (v:=566421) (w:=1428727) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 28247777280+587806 ≤ Nat.count Nat.Prime 28261908480 :=
  join_positive_delta (a:=28247777280) (b:=28254904320) (c:=28261908480) (u:=296821) (v:=290985) (w:=587806) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 28261908480+576374 ≤ Nat.count Nat.Prime 28275793920 :=
  join_positive_delta (a:=28261908480) (b:=28268789760) (c:=28275793920) (u:=285518) (v:=290856) (w:=576374) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 28247777280+1164180 ≤ Nat.count Nat.Prime 28275793920 :=
  join_positive_delta (a:=28247777280) (b:=28261908480) (c:=28275793920) (u:=587806) (v:=576374) (w:=1164180) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 28213370880+2592907 ≤ Nat.count Nat.Prime 28275793920 :=
  join_positive_delta (a:=28213370880) (b:=28247777280) (c:=28275793920) (u:=1428727) (v:=1164180) (w:=2592907) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 28275793920+581905 ≤ Nat.count Nat.Prime 28289802240 :=
  join_positive_delta (a:=28275793920) (b:=28282675200) (c:=28289802240) (u:=285503) (v:=296402) (w:=581905) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 28275793920+868070 ≤ Nat.count Nat.Prime 28296683520 :=
  join_positive_delta (a:=28275793920) (b:=28289802240) (c:=28296683520) (u:=581905) (v:=286165) (w:=868070) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 28296683520+601766 ≤ Nat.count Nat.Prime 28311183360 :=
  join_positive_delta (a:=28296683520) (b:=28303687680) (c:=28311183360) (u:=290478) (v:=311288) (w:=601766) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 28275793920+1469836 ≤ Nat.count Nat.Prime 28311183360 :=
  join_positive_delta (a:=28275793920) (b:=28296683520) (c:=28311183360) (u:=868070) (v:=601766) (w:=1469836) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 28311183360+571371 ≤ Nat.count Nat.Prime 28324945920 :=
  join_positive_delta (a:=28311183360) (b:=28318064640) (c:=28324945920) (u:=286050) (v:=285321) (w:=571371) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 28324945920+596107 ≤ Nat.count Nat.Prime 28339289308 :=
  join_positive_delta (a:=28324945920) (b:=28332318720) (c:=28339289308) (u:=306367) (v:=289740) (w:=596107) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 28311183360+1167478 ≤ Nat.count Nat.Prime 28339289308 :=
  join_positive_delta (a:=28311183360) (b:=28324945920) (c:=28339289308) (u:=571371) (v:=596107) (w:=1167478) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 28275793920+2637314 ≤ Nat.count Nat.Prime 28339289308 :=
  join_positive_delta (a:=28275793920) (b:=28311183360) (c:=28339289308) (u:=1469836) (v:=1167478) (w:=2637314) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 28213370880+5230221 ≤ Nat.count Nat.Prime 28339289308 :=
  join_positive_delta (a:=28213370880) (b:=28275793920) (c:=28339289308) (u:=2592907) (v:=2637314) (w:=5230221) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 28339289308+583583 ≤ Nat.count Nat.Prime 28353331200 :=
  join_positive_delta (a:=28339289308) (b:=28346204160) (c:=28353331200) (u:=287136) (v:=296447) (w:=583583) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 28339289308+879878 ≤ Nat.count Nat.Prime 28360458240 :=
  join_positive_delta (a:=28339289308) (b:=28353331200) (c:=28360458240) (u:=583583) (v:=296295) (w:=879878) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 28360458240+582141 ≤ Nat.count Nat.Prime 28374466560 :=
  join_positive_delta (a:=28360458240) (b:=28367585280) (c:=28374466560) (u:=295818) (v:=286323) (w:=582141) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 28339289308+1462019 ≤ Nat.count Nat.Prime 28374466560 :=
  join_positive_delta (a:=28339289308) (b:=28360458240) (c:=28374466560) (u:=879878) (v:=582141) (w:=1462019) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 28374466560+556357 ≤ Nat.count Nat.Prime 28387860480 :=
  join_positive_delta (a:=28374466560) (b:=28380951841) (c:=28387860480) (u:=269571) (v:=286786) (w:=556357) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 28387860480+591711 ≤ Nat.count Nat.Prime 28402114560 :=
  join_positive_delta (a:=28387860480) (b:=28394864640) (c:=28402114560) (u:=291220) (v:=300491) (w:=591711) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 28374466560+1148068 ≤ Nat.count Nat.Prime 28402114560 :=
  join_positive_delta (a:=28374466560) (b:=28387860480) (c:=28402114560) (u:=556357) (v:=591711) (w:=1148068) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 28339289308+2610087 ≤ Nat.count Nat.Prime 28402114560 :=
  join_positive_delta (a:=28339289308) (b:=28374466560) (c:=28402114560) (u:=1462019) (v:=1148068) (w:=2610087) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 28402114560+581148 ≤ Nat.count Nat.Prime 28416114211 :=
  join_positive_delta (a:=28402114560) (b:=28408995840) (c:=28416114211) (u:=285558) (v:=295590) (w:=581148) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 28402114560+872580 ≤ Nat.count Nat.Prime 28423127040 :=
  join_positive_delta (a:=28402114560) (b:=28416114211) (c:=28423127040) (u:=581148) (v:=291432) (w:=872580) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 28423127040+576902 ≤ Nat.count Nat.Prime 28437012480 :=
  join_positive_delta (a:=28423127040) (b:=28430008320) (c:=28437012480) (u:=285701) (v:=291201) (w:=576902) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 28402114560+1449482 ≤ Nat.count Nat.Prime 28437012480 :=
  join_positive_delta (a:=28402114560) (b:=28423127040) (c:=28437012480) (u:=872580) (v:=576902) (w:=1449482) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 28437012480+597749 ≤ Nat.count Nat.Prime 28451389440 :=
  join_positive_delta (a:=28437012480) (b:=28444385280) (c:=28451389440) (u:=306589) (v:=291160) (w:=597749) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 28451389440+577056 ≤ Nat.count Nat.Prime 28465274880 :=
  join_positive_delta (a:=28451389440) (b:=28458327049) (c:=28465274880) (u:=288296) (v:=288760) (w:=577056) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 28437012480+1174805 ≤ Nat.count Nat.Prime 28465274880 :=
  join_positive_delta (a:=28437012480) (b:=28451389440) (c:=28465274880) (u:=597749) (v:=577056) (w:=1174805) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 28402114560+2624287 ≤ Nat.count Nat.Prime 28465274880 :=
  join_positive_delta (a:=28402114560) (b:=28437012480) (c:=28465274880) (u:=1449482) (v:=1174805) (w:=2624287) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 28339289308+5234374 ≤ Nat.count Nat.Prime 28465274880 :=
  join_positive_delta (a:=28339289308) (b:=28402114560) (c:=28465274880) (u:=2610087) (v:=2624287) (w:=5234374) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 28213370880+10464595 ≤ Nat.count Nat.Prime 28465274880 :=
  join_positive_delta (a:=28213370880) (b:=28339289308) (c:=28465274880) (u:=5230221) (v:=5234374) (w:=10464595) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 28465274880+582150 ≤ Nat.count Nat.Prime 28479283200 :=
  join_positive_delta (a:=28465274880) (b:=28472033280) (c:=28479283200) (u:=280569) (v:=301581) (w:=582150) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 28465274880+869684 ≤ Nat.count Nat.Prime 28486214097 :=
  join_positive_delta (a:=28465274880) (b:=28479283200) (c:=28486214097) (u:=582150) (v:=287534) (w:=869684) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 28486214097+570188 ≤ Nat.count Nat.Prime 28499927040 :=
  join_positive_delta (a:=28486214097) (b:=28492922880) (c:=28499927040) (u:=278939) (v:=291249) (w:=570188) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 28465274880+1439872 ≤ Nat.count Nat.Prime 28499927040 :=
  join_positive_delta (a:=28465274880) (b:=28486214097) (c:=28499927040) (u:=869684) (v:=570188) (w:=1439872) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 28499927040+571417 ≤ Nat.count Nat.Prime 28513689600 :=
  join_positive_delta (a:=28499927040) (b:=28507165276) (c:=28513689600) (u:=300500) (v:=270917) (w:=571417) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 28513689600+592403 ≤ Nat.count Nat.Prime 28527943680 :=
  join_positive_delta (a:=28513689600) (b:=28520824480) (c:=28527943680) (u:=296632) (v:=295771) (w:=592403) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 28499927040+1163820 ≤ Nat.count Nat.Prime 28527943680 :=
  join_positive_delta (a:=28499927040) (b:=28513689600) (c:=28527943680) (u:=571417) (v:=592403) (w:=1163820) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 28465274880+2603692 ≤ Nat.count Nat.Prime 28527943680 :=
  join_positive_delta (a:=28465274880) (b:=28499927040) (c:=28527943680) (u:=1439872) (v:=1163820) (w:=2603692) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 28527943680+587126 ≤ Nat.count Nat.Prime 28542074880 :=
  join_positive_delta (a:=28527943680) (b:=28535193600) (c:=28542074880) (u:=301465) (v:=285661) (w:=587126) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 28527943680+893157 ≤ Nat.count Nat.Prime 28549447680 :=
  join_positive_delta (a:=28527943680) (b:=28542074880) (c:=28549447680) (u:=587126) (v:=306031) (w:=893157) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 28549447680+597093 ≤ Nat.count Nat.Prime 28563824640 :=
  join_positive_delta (a:=28549447680) (b:=28556574720) (c:=28563824640) (u:=296176) (v:=300917) (w:=597093) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 28527943680+1490250 ≤ Nat.count Nat.Prime 28563824640 :=
  join_positive_delta (a:=28527943680) (b:=28549447680) (c:=28563824640) (u:=893157) (v:=597093) (w:=1490250) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 28563824640+576594 ≤ Nat.count Nat.Prime 28577710080 :=
  join_positive_delta (a:=28563824640) (b:=28570951680) (c:=28577710080) (u:=295675) (v:=280919) (w:=576594) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 28577710080+571025 ≤ Nat.count Nat.Prime 28591472640 :=
  join_positive_delta (a:=28577710080) (b:=28584714240) (c:=28591472640) (u:=290665) (v:=280360) (w:=571025) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 28563824640+1147619 ≤ Nat.count Nat.Prime 28591472640 :=
  join_positive_delta (a:=28563824640) (b:=28577710080) (c:=28591472640) (u:=576594) (v:=571025) (w:=1147619) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 28527943680+2637869 ≤ Nat.count Nat.Prime 28591472640 :=
  join_positive_delta (a:=28527943680) (b:=28563824640) (c:=28591472640) (u:=1490250) (v:=1147619) (w:=2637869) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 28465274880+5241561 ≤ Nat.count Nat.Prime 28591472640 :=
  join_positive_delta (a:=28465274880) (b:=28527943680) (c:=28591472640) (u:=2603692) (v:=2637869) (w:=5241561) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 28591472640+597605 ≤ Nat.count Nat.Prime 28605849600 :=
  join_positive_delta (a:=28591472640) (b:=28598638133) (c:=28605849600) (u:=297770) (v:=299835) (w:=597605) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 28591472640+889555 ≤ Nat.count Nat.Prime 28612876367 :=
  join_positive_delta (a:=28591472640) (b:=28605849600) (c:=28612876367) (u:=597605) (v:=291950) (w:=889555) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 28612876367+561248 ≤ Nat.count Nat.Prime 28626370560 :=
  join_positive_delta (a:=28612876367) (b:=28619980800) (c:=28626370560) (u:=295650) (v:=265598) (w:=561248) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 28591472640+1450803 ≤ Nat.count Nat.Prime 28626370560 :=
  join_positive_delta (a:=28591472640) (b:=28612876367) (c:=28626370560) (u:=889555) (v:=561248) (w:=1450803) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 28626370560+597423 ≤ Nat.count Nat.Prime 28640747520 :=
  join_positive_delta (a:=28626370560) (b:=28633743360) (c:=28640747520) (u:=306632) (v:=290791) (w:=597423) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 28640747520+586747 ≤ Nat.count Nat.Prime 28654878720 :=
  join_positive_delta (a:=28640747520) (b:=28647751680) (c:=28654878720) (u:=290914) (v:=295833) (w:=586747) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 28626370560+1184170 ≤ Nat.count Nat.Prime 28654878720 :=
  join_positive_delta (a:=28626370560) (b:=28640747520) (c:=28654878720) (u:=597423) (v:=586747) (w:=1184170) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 28591472640+2634973 ≤ Nat.count Nat.Prime 28654878720 :=
  join_positive_delta (a:=28591472640) (b:=28626370560) (c:=28654878720) (u:=1450803) (v:=1184170) (w:=2634973) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 28654878720+586920 ≤ Nat.count Nat.Prime 28669009920 :=
  join_positive_delta (a:=28654878720) (b:=28662005760) (c:=28669009920) (u:=296042) (v:=290878) (w:=586920) b4032_4096 b4096_4160 (by decide)
theorem b4032_4224 : Nat.count Nat.Prime 28654878720+882990 ≤ Nat.count Nat.Prime 28676136960 :=
  join_positive_delta (a:=28654878720) (b:=28669009920) (c:=28676136960) (u:=586920) (v:=296070) (w:=882990) b4032_4160 b4160_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 28676136960+586202 ≤ Nat.count Nat.Prime 28690268160 :=
  join_positive_delta (a:=28676136960) (b:=28683386880) (c:=28690268160) (u:=300696) (v:=285506) (w:=586202) b4224_4288 b4288_4352 (by decide)
theorem b4032_4352 : Nat.count Nat.Prime 28654878720+1469192 ≤ Nat.count Nat.Prime 28690268160 :=
  join_positive_delta (a:=28654878720) (b:=28676136960) (c:=28690268160) (u:=882990) (v:=586202) (w:=1469192) b4032_4224 b4224_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 28690268160+570879 ≤ Nat.count Nat.Prime 28704030720 :=
  join_positive_delta (a:=28690268160) (b:=28697616090) (c:=28704030720) (u:=304881) (v:=265998) (w:=570879) b4352_4416 b4416_4480 (by decide)
theorem b4480_4594 : Nat.count Nat.Prime 28704030720+526312 ≤ Nat.count Nat.Prime 28716687360 :=
  join_positive_delta (a:=28704030720) (b:=28711403520) (c:=28716687360) (u:=306762) (v:=219550) (w:=526312) b4480_4544 b4544_4594 (by decide)
theorem b4352_4594 : Nat.count Nat.Prime 28690268160+1097191 ≤ Nat.count Nat.Prime 28716687360 :=
  join_positive_delta (a:=28690268160) (b:=28704030720) (c:=28716687360) (u:=570879) (v:=526312) (w:=1097191) b4352_4480 b4480_4594 (by decide)
theorem b4032_4594 : Nat.count Nat.Prime 28654878720+2566383 ≤ Nat.count Nat.Prime 28716687360 :=
  join_positive_delta (a:=28654878720) (b:=28690268160) (c:=28716687360) (u:=1469192) (v:=1097191) (w:=2566383) b4032_4352 b4352_4594 (by decide)
theorem b3456_4594 : Nat.count Nat.Prime 28591472640+5201356 ≤ Nat.count Nat.Prime 28716687360 :=
  join_positive_delta (a:=28591472640) (b:=28654878720) (c:=28716687360) (u:=2634973) (v:=2566383) (w:=5201356) b3456_4032 b4032_4594 (by decide)
theorem b2304_4594 : Nat.count Nat.Prime 28465274880+10442917 ≤ Nat.count Nat.Prime 28716687360 :=
  join_positive_delta (a:=28465274880) (b:=28591472640) (c:=28716687360) (u:=5241561) (v:=5201356) (w:=10442917) b2304_3456 b3456_4594 (by decide)
theorem b0_4594 : Nat.count Nat.Prime 28213370880+20907512 ≤ Nat.count Nat.Prime 28716687360 :=
  join_positive_delta (a:=28213370880) (b:=28465274880) (c:=28716687360) (u:=10464595) (v:=10442917) (w:=20907512) b0_2304 b2304_4594 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28213370880=1225856640 := h0
theorem c4594 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28716687360=1246764152 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28465274880=1236321235 :=
  positive_midpoint (a:=28213370880) (b:=28465274880) (c:=28716687360) (lo:=1225856640) (mid:=1236321235) (hi:=1246764152) (u:=10464595) (v:=10442917) b0_2304 b2304_4594 (c0 h0 h1) (c4594 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28339289308=1231086861 :=
  positive_midpoint (a:=28213370880) (b:=28339289308) (c:=28465274880) (lo:=1225856640) (mid:=1231086861) (hi:=1236321235) (u:=5230221) (v:=5234374) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28275793920=1228449547 :=
  positive_midpoint (a:=28213370880) (b:=28275793920) (c:=28339289308) (lo:=1225856640) (mid:=1228449547) (hi:=1231086861) (u:=2592907) (v:=2637314) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28247777280=1227285367 :=
  positive_midpoint (a:=28213370880) (b:=28247777280) (c:=28275793920) (lo:=1225856640) (mid:=1227285367) (hi:=1228449547) (u:=1428727) (v:=1164180) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28234137600=1226718946 :=
  positive_midpoint (a:=28213370880) (b:=28234137600) (c:=28247777280) (lo:=1225856640) (mid:=1226718946) (hi:=1227285367) (u:=862306) (v:=566421) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28227010560=1226423211 :=
  positive_midpoint (a:=28213370880) (b:=28227010560) (c:=28234137600) (lo:=1225856640) (mid:=1226423211) (hi:=1226718946) (u:=566571) (v:=295735) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28220252160=1226142434 :=
  positive_midpoint (a:=28213370880) (b:=28220252160) (c:=28227010560) (lo:=1225856640) (mid:=1226142434) (hi:=1226423211) (u:=285794) (v:=280777) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28241018880=1227004862 :=
  positive_midpoint (a:=28234137600) (b:=28241018880) (c:=28247777280) (lo:=1226718946) (mid:=1227004862) (hi:=1227285367) (u:=285916) (v:=280505) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261908480=1227873173 :=
  positive_midpoint (a:=28247777280) (b:=28261908480) (c:=28275793920) (lo:=1227285367) (mid:=1227873173) (hi:=1228449547) (u:=587806) (v:=576374) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28254904320=1227582188 :=
  positive_midpoint (a:=28247777280) (b:=28254904320) (c:=28261908480) (lo:=1227285367) (mid:=1227582188) (hi:=1227873173) (u:=296821) (v:=290985) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28268789760=1228158691 :=
  positive_midpoint (a:=28261908480) (b:=28268789760) (c:=28275793920) (lo:=1227873173) (mid:=1228158691) (hi:=1228449547) (u:=285518) (v:=290856) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28311183360=1229919383 :=
  positive_midpoint (a:=28275793920) (b:=28311183360) (c:=28339289308) (lo:=1228449547) (mid:=1229919383) (hi:=1231086861) (u:=1469836) (v:=1167478) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28296683520=1229317617 :=
  positive_midpoint (a:=28275793920) (b:=28296683520) (c:=28311183360) (lo:=1228449547) (mid:=1229317617) (hi:=1229919383) (u:=868070) (v:=601766) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28289802240=1229031452 :=
  positive_midpoint (a:=28275793920) (b:=28289802240) (c:=28296683520) (lo:=1228449547) (mid:=1229031452) (hi:=1229317617) (u:=581905) (v:=286165) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28282675200=1228735050 :=
  positive_midpoint (a:=28275793920) (b:=28282675200) (c:=28289802240) (lo:=1228449547) (mid:=1228735050) (hi:=1229031452) (u:=285503) (v:=296402) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28303687680=1229608095 :=
  positive_midpoint (a:=28296683520) (b:=28303687680) (c:=28311183360) (lo:=1229317617) (mid:=1229608095) (hi:=1229919383) (u:=290478) (v:=311288) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28324945920=1230490754 :=
  positive_midpoint (a:=28311183360) (b:=28324945920) (c:=28339289308) (lo:=1229919383) (mid:=1230490754) (hi:=1231086861) (u:=571371) (v:=596107) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28318064640=1230205433 :=
  positive_midpoint (a:=28311183360) (b:=28318064640) (c:=28324945920) (lo:=1229919383) (mid:=1230205433) (hi:=1230490754) (u:=286050) (v:=285321) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28332318720=1230797121 :=
  positive_midpoint (a:=28324945920) (b:=28332318720) (c:=28339289308) (lo:=1230490754) (mid:=1230797121) (hi:=1231086861) (u:=306367) (v:=289740) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28402114560=1233696948 :=
  positive_midpoint (a:=28339289308) (b:=28402114560) (c:=28465274880) (lo:=1231086861) (mid:=1233696948) (hi:=1236321235) (u:=2610087) (v:=2624287) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28374466560=1232548880 :=
  positive_midpoint (a:=28339289308) (b:=28374466560) (c:=28402114560) (lo:=1231086861) (mid:=1232548880) (hi:=1233696948) (u:=1462019) (v:=1148068) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28360458240=1231966739 :=
  positive_midpoint (a:=28339289308) (b:=28360458240) (c:=28374466560) (lo:=1231086861) (mid:=1231966739) (hi:=1232548880) (u:=879878) (v:=582141) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28353331200=1231670444 :=
  positive_midpoint (a:=28339289308) (b:=28353331200) (c:=28360458240) (lo:=1231086861) (mid:=1231670444) (hi:=1231966739) (u:=583583) (v:=296295) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28346204160=1231373997 :=
  positive_midpoint (a:=28339289308) (b:=28346204160) (c:=28353331200) (lo:=1231086861) (mid:=1231373997) (hi:=1231670444) (u:=287136) (v:=296447) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28367585280=1232262557 :=
  positive_midpoint (a:=28360458240) (b:=28367585280) (c:=28374466560) (lo:=1231966739) (mid:=1232262557) (hi:=1232548880) (u:=295818) (v:=286323) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28387860480=1233105237 :=
  positive_midpoint (a:=28374466560) (b:=28387860480) (c:=28402114560) (lo:=1232548880) (mid:=1233105237) (hi:=1233696948) (u:=556357) (v:=591711) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28380951841=1232818451 :=
  positive_midpoint (a:=28374466560) (b:=28380951841) (c:=28387860480) (lo:=1232548880) (mid:=1232818451) (hi:=1233105237) (u:=269571) (v:=286786) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28394864640=1233396457 :=
  positive_midpoint (a:=28387860480) (b:=28394864640) (c:=28402114560) (lo:=1233105237) (mid:=1233396457) (hi:=1233696948) (u:=291220) (v:=300491) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437012480=1235146430 :=
  positive_midpoint (a:=28402114560) (b:=28437012480) (c:=28465274880) (lo:=1233696948) (mid:=1235146430) (hi:=1236321235) (u:=1449482) (v:=1174805) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28423127040=1234569528 :=
  positive_midpoint (a:=28402114560) (b:=28423127040) (c:=28437012480) (lo:=1233696948) (mid:=1234569528) (hi:=1235146430) (u:=872580) (v:=576902) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28416114211=1234278096 :=
  positive_midpoint (a:=28402114560) (b:=28416114211) (c:=28423127040) (lo:=1233696948) (mid:=1234278096) (hi:=1234569528) (u:=581148) (v:=291432) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28408995840=1233982506 :=
  positive_midpoint (a:=28402114560) (b:=28408995840) (c:=28416114211) (lo:=1233696948) (mid:=1233982506) (hi:=1234278096) (u:=285558) (v:=295590) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28430008320=1234855229 :=
  positive_midpoint (a:=28423127040) (b:=28430008320) (c:=28437012480) (lo:=1234569528) (mid:=1234855229) (hi:=1235146430) (u:=285701) (v:=291201) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28451389440=1235744179 :=
  positive_midpoint (a:=28437012480) (b:=28451389440) (c:=28465274880) (lo:=1235146430) (mid:=1235744179) (hi:=1236321235) (u:=597749) (v:=577056) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28444385280=1235453019 :=
  positive_midpoint (a:=28437012480) (b:=28444385280) (c:=28451389440) (lo:=1235146430) (mid:=1235453019) (hi:=1235744179) (u:=306589) (v:=291160) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28458327049=1236032475 :=
  positive_midpoint (a:=28451389440) (b:=28458327049) (c:=28465274880) (lo:=1235744179) (mid:=1236032475) (hi:=1236321235) (u:=288296) (v:=288760) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28591472640=1241562796 :=
  positive_midpoint (a:=28465274880) (b:=28591472640) (c:=28716687360) (lo:=1236321235) (mid:=1241562796) (hi:=1246764152) (u:=5241561) (v:=5201356) b2304_3456 b3456_4594 (c2304 h0 h1) (c4594 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28527943680=1238924927 :=
  positive_midpoint (a:=28465274880) (b:=28527943680) (c:=28591472640) (lo:=1236321235) (mid:=1238924927) (hi:=1241562796) (u:=2603692) (v:=2637869) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28499927040=1237761107 :=
  positive_midpoint (a:=28465274880) (b:=28499927040) (c:=28527943680) (lo:=1236321235) (mid:=1237761107) (hi:=1238924927) (u:=1439872) (v:=1163820) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28486214097=1237190919 :=
  positive_midpoint (a:=28465274880) (b:=28486214097) (c:=28499927040) (lo:=1236321235) (mid:=1237190919) (hi:=1237761107) (u:=869684) (v:=570188) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28479283200=1236903385 :=
  positive_midpoint (a:=28465274880) (b:=28479283200) (c:=28486214097) (lo:=1236321235) (mid:=1236903385) (hi:=1237190919) (u:=582150) (v:=287534) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28472033280=1236601804 :=
  positive_midpoint (a:=28465274880) (b:=28472033280) (c:=28479283200) (lo:=1236321235) (mid:=1236601804) (hi:=1236903385) (u:=280569) (v:=301581) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28492922880=1237469858 :=
  positive_midpoint (a:=28486214097) (b:=28492922880) (c:=28499927040) (lo:=1237190919) (mid:=1237469858) (hi:=1237761107) (u:=278939) (v:=291249) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28513689600=1238332524 :=
  positive_midpoint (a:=28499927040) (b:=28513689600) (c:=28527943680) (lo:=1237761107) (mid:=1238332524) (hi:=1238924927) (u:=571417) (v:=592403) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28507165276=1238061607 :=
  positive_midpoint (a:=28499927040) (b:=28507165276) (c:=28513689600) (lo:=1237761107) (mid:=1238061607) (hi:=1238332524) (u:=300500) (v:=270917) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28520824480=1238629156 :=
  positive_midpoint (a:=28513689600) (b:=28520824480) (c:=28527943680) (lo:=1238332524) (mid:=1238629156) (hi:=1238924927) (u:=296632) (v:=295771) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28563824640=1240415177 :=
  positive_midpoint (a:=28527943680) (b:=28563824640) (c:=28591472640) (lo:=1238924927) (mid:=1240415177) (hi:=1241562796) (u:=1490250) (v:=1147619) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28549447680=1239818084 :=
  positive_midpoint (a:=28527943680) (b:=28549447680) (c:=28563824640) (lo:=1238924927) (mid:=1239818084) (hi:=1240415177) (u:=893157) (v:=597093) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28542074880=1239512053 :=
  positive_midpoint (a:=28527943680) (b:=28542074880) (c:=28549447680) (lo:=1238924927) (mid:=1239512053) (hi:=1239818084) (u:=587126) (v:=306031) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28535193600=1239226392 :=
  positive_midpoint (a:=28527943680) (b:=28535193600) (c:=28542074880) (lo:=1238924927) (mid:=1239226392) (hi:=1239512053) (u:=301465) (v:=285661) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28556574720=1240114260 :=
  positive_midpoint (a:=28549447680) (b:=28556574720) (c:=28563824640) (lo:=1239818084) (mid:=1240114260) (hi:=1240415177) (u:=296176) (v:=300917) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28577710080=1240991771 :=
  positive_midpoint (a:=28563824640) (b:=28577710080) (c:=28591472640) (lo:=1240415177) (mid:=1240991771) (hi:=1241562796) (u:=576594) (v:=571025) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28570951680=1240710852 :=
  positive_midpoint (a:=28563824640) (b:=28570951680) (c:=28577710080) (lo:=1240415177) (mid:=1240710852) (hi:=1240991771) (u:=295675) (v:=280919) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28584714240=1241282436 :=
  positive_midpoint (a:=28577710080) (b:=28584714240) (c:=28591472640) (lo:=1240991771) (mid:=1241282436) (hi:=1241562796) (u:=290665) (v:=280360) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28654878720=1244197769 :=
  positive_midpoint (a:=28591472640) (b:=28654878720) (c:=28716687360) (lo:=1241562796) (mid:=1244197769) (hi:=1246764152) (u:=2634973) (v:=2566383) b3456_4032 b4032_4594 (c3456 h0 h1) (c4594 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28626370560=1243013599 :=
  positive_midpoint (a:=28591472640) (b:=28626370560) (c:=28654878720) (lo:=1241562796) (mid:=1243013599) (hi:=1244197769) (u:=1450803) (v:=1184170) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28612876367=1242452351 :=
  positive_midpoint (a:=28591472640) (b:=28612876367) (c:=28626370560) (lo:=1241562796) (mid:=1242452351) (hi:=1243013599) (u:=889555) (v:=561248) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28605849600=1242160401 :=
  positive_midpoint (a:=28591472640) (b:=28605849600) (c:=28612876367) (lo:=1241562796) (mid:=1242160401) (hi:=1242452351) (u:=597605) (v:=291950) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28598638133=1241860566 :=
  positive_midpoint (a:=28591472640) (b:=28598638133) (c:=28605849600) (lo:=1241562796) (mid:=1241860566) (hi:=1242160401) (u:=297770) (v:=299835) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28619980800=1242748001 :=
  positive_midpoint (a:=28612876367) (b:=28619980800) (c:=28626370560) (lo:=1242452351) (mid:=1242748001) (hi:=1243013599) (u:=295650) (v:=265598) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28640747520=1243611022 :=
  positive_midpoint (a:=28626370560) (b:=28640747520) (c:=28654878720) (lo:=1243013599) (mid:=1243611022) (hi:=1244197769) (u:=597423) (v:=586747) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28633743360=1243320231 :=
  positive_midpoint (a:=28626370560) (b:=28633743360) (c:=28640747520) (lo:=1243013599) (mid:=1243320231) (hi:=1243611022) (u:=306632) (v:=290791) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28647751680=1243901936 :=
  positive_midpoint (a:=28640747520) (b:=28647751680) (c:=28654878720) (lo:=1243611022) (mid:=1243901936) (hi:=1244197769) (u:=290914) (v:=295833) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28690268160=1245666961 :=
  positive_midpoint (a:=28654878720) (b:=28690268160) (c:=28716687360) (lo:=1244197769) (mid:=1245666961) (hi:=1246764152) (u:=1469192) (v:=1097191) b4032_4352 b4352_4594 (c4032 h0 h1) (c4594 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28676136960=1245080759 :=
  positive_midpoint (a:=28654878720) (b:=28676136960) (c:=28690268160) (lo:=1244197769) (mid:=1245080759) (hi:=1245666961) (u:=882990) (v:=586202) b4032_4224 b4224_4352 (c4032 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28669009920=1244784689 :=
  positive_midpoint (a:=28654878720) (b:=28669009920) (c:=28676136960) (lo:=1244197769) (mid:=1244784689) (hi:=1245080759) (u:=586920) (v:=296070) b4032_4160 b4160_4224 (c4032 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28662005760=1244493811 :=
  positive_midpoint (a:=28654878720) (b:=28662005760) (c:=28669009920) (lo:=1244197769) (mid:=1244493811) (hi:=1244784689) (u:=296042) (v:=290878) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28683386880=1245381455 :=
  positive_midpoint (a:=28676136960) (b:=28683386880) (c:=28690268160) (lo:=1245080759) (mid:=1245381455) (hi:=1245666961) (u:=300696) (v:=285506) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28704030720=1246237840 :=
  positive_midpoint (a:=28690268160) (b:=28704030720) (c:=28716687360) (lo:=1245666961) (mid:=1246237840) (hi:=1246764152) (u:=570879) (v:=526312) b4352_4480 b4480_4594 (c4352 h0 h1) (c4594 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28697616090=1245971842 :=
  positive_midpoint (a:=28690268160) (b:=28697616090) (c:=28704030720) (lo:=1245666961) (mid:=1245971842) (hi:=1246237840) (u:=304881) (v:=265998) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28711403520=1246544602 :=
  positive_midpoint (a:=28704030720) (b:=28711403520) (c:=28716687360) (lo:=1246237840) (mid:=1246544602) (hi:=1246764152) (u:=306762) (v:=219550) b4480_4544 b4544_4594 (c4480 h0 h1) (c4594 h0 h1) (by decide) (by decide)
end ConfirmedCensus28213370880To28716687360
