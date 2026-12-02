module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus39789649920To40292966400Bounds0
import ConfirmedCensus39789649920To40292966400Bounds1
import ConfirmedCensus39789649920To40292966400Bounds10
import ConfirmedCensus39789649920To40292966400Bounds11
import ConfirmedCensus39789649920To40292966400Bounds12
import ConfirmedCensus39789649920To40292966400Bounds13
import ConfirmedCensus39789649920To40292966400Bounds14
import ConfirmedCensus39789649920To40292966400Bounds15
import ConfirmedCensus39789649920To40292966400Bounds16
import ConfirmedCensus39789649920To40292966400Bounds17
import ConfirmedCensus39789649920To40292966400Bounds18
import ConfirmedCensus39789649920To40292966400Bounds19
import ConfirmedCensus39789649920To40292966400Bounds2
import ConfirmedCensus39789649920To40292966400Bounds20
import ConfirmedCensus39789649920To40292966400Bounds21
import ConfirmedCensus39789649920To40292966400Bounds22
import ConfirmedCensus39789649920To40292966400Bounds23
import ConfirmedCensus39789649920To40292966400Bounds24
import ConfirmedCensus39789649920To40292966400Bounds25
import ConfirmedCensus39789649920To40292966400Bounds26
import ConfirmedCensus39789649920To40292966400Bounds27
import ConfirmedCensus39789649920To40292966400Bounds28
import ConfirmedCensus39789649920To40292966400Bounds29
import ConfirmedCensus39789649920To40292966400Bounds3
import ConfirmedCensus39789649920To40292966400Bounds30
import ConfirmedCensus39789649920To40292966400Bounds31
import ConfirmedCensus39789649920To40292966400Bounds32
import ConfirmedCensus39789649920To40292966400Bounds33
import ConfirmedCensus39789649920To40292966400Bounds34
import ConfirmedCensus39789649920To40292966400Bounds35
import ConfirmedCensus39789649920To40292966400Bounds36
import ConfirmedCensus39789649920To40292966400Bounds37
import ConfirmedCensus39789649920To40292966400Bounds38
import ConfirmedCensus39789649920To40292966400Bounds39
import ConfirmedCensus39789649920To40292966400Bounds4
import ConfirmedCensus39789649920To40292966400Bounds40
import ConfirmedCensus39789649920To40292966400Bounds41
import ConfirmedCensus39789649920To40292966400Bounds42
import ConfirmedCensus39789649920To40292966400Bounds43
import ConfirmedCensus39789649920To40292966400Bounds44
import ConfirmedCensus39789649920To40292966400Bounds45
import ConfirmedCensus39789649920To40292966400Bounds46
import ConfirmedCensus39789649920To40292966400Bounds47
import ConfirmedCensus39789649920To40292966400Bounds48
import ConfirmedCensus39789649920To40292966400Bounds49
import ConfirmedCensus39789649920To40292966400Bounds5
import ConfirmedCensus39789649920To40292966400Bounds50
import ConfirmedCensus39789649920To40292966400Bounds51
import ConfirmedCensus39789649920To40292966400Bounds52
import ConfirmedCensus39789649920To40292966400Bounds53
import ConfirmedCensus39789649920To40292966400Bounds54
import ConfirmedCensus39789649920To40292966400Bounds55
import ConfirmedCensus39789649920To40292966400Bounds56
import ConfirmedCensus39789649920To40292966400Bounds57
import ConfirmedCensus39789649920To40292966400Bounds58
import ConfirmedCensus39789649920To40292966400Bounds59
import ConfirmedCensus39789649920To40292966400Bounds6
import ConfirmedCensus39789649920To40292966400Bounds60
import ConfirmedCensus39789649920To40292966400Bounds61
import ConfirmedCensus39789649920To40292966400Bounds62
import ConfirmedCensus39789649920To40292966400Bounds63
import ConfirmedCensus39789649920To40292966400Bounds64
import ConfirmedCensus39789649920To40292966400Bounds65
import ConfirmedCensus39789649920To40292966400Bounds66
import ConfirmedCensus39789649920To40292966400Bounds67
import ConfirmedCensus39789649920To40292966400Bounds7
import ConfirmedCensus39789649920To40292966400Bounds8
import ConfirmedCensus39789649920To40292966400Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus39789649920To40292966400
theorem b0_128 : Nat.count Nat.Prime 39789649920+604424 ≤ Nat.count Nat.Prime 39804395520 :=
  join_positive_delta (a:=39789649920) (b:=39797145600) (c:=39804395520) (u:=306869) (v:=297555) (w:=604424) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 39789649920+896043 ≤ Nat.count Nat.Prime 39811522560 :=
  join_positive_delta (a:=39789649920) (b:=39804395520) (c:=39811522560) (u:=604424) (v:=291619) (w:=896043) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 39811522560+604365 ≤ Nat.count Nat.Prime 39826268160 :=
  join_positive_delta (a:=39811522560) (b:=39818649600) (c:=39826268160) (u:=292001) (v:=312364) (w:=604365) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 39789649920+1500408 ≤ Nat.count Nat.Prime 39826268160 :=
  join_positive_delta (a:=39789649920) (b:=39811522560) (c:=39826268160) (u:=896043) (v:=604365) (w:=1500408) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 39826268160+599233 ≤ Nat.count Nat.Prime 39840890880 :=
  join_positive_delta (a:=39826268160) (b:=39833272320) (c:=39840890880) (u:=286818) (v:=312415) (w:=599233) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 39840890880+604168 ≤ Nat.count Nat.Prime 39855636480 :=
  join_positive_delta (a:=39840890880) (b:=39848140800) (c:=39855636480) (u:=297125) (v:=307043) (w:=604168) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 39826268160+1203401 ≤ Nat.count Nat.Prime 39855636480 :=
  join_positive_delta (a:=39826268160) (b:=39840890880) (c:=39855636480) (u:=599233) (v:=604168) (w:=1203401) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 39789649920+2703809 ≤ Nat.count Nat.Prime 39855636480 :=
  join_positive_delta (a:=39789649920) (b:=39826268160) (c:=39855636480) (u:=1500408) (v:=1203401) (w:=2703809) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 39855636480+604232 ≤ Nat.count Nat.Prime 39870382080 :=
  join_positive_delta (a:=39855636480) (b:=39863132160) (c:=39870382080) (u:=307584) (v:=296648) (w:=604232) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 39870382080+593647 ≤ Nat.count Nat.Prime 39884881920 :=
  join_positive_delta (a:=39870382080) (b:=39877632000) (c:=39884881920) (u:=296706) (v:=296941) (w:=593647) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 39855636480+1197879 ≤ Nat.count Nat.Prime 39884881920 :=
  join_positive_delta (a:=39855636480) (b:=39870382080) (c:=39884881920) (u:=604232) (v:=593647) (w:=1197879) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 39884881920+604596 ≤ Nat.count Nat.Prime 39899627520 :=
  join_positive_delta (a:=39884881920) (b:=39892008960) (c:=39899627520) (u:=291939) (v:=312657) (w:=604596) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 39899627520+628845 ≤ Nat.count Nat.Prime 39914987520 :=
  join_positive_delta (a:=39899627520) (b:=39907246080) (c:=39914987520) (u:=311702) (v:=317143) (w:=628845) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 39884881920+1233441 ≤ Nat.count Nat.Prime 39914987520 :=
  join_positive_delta (a:=39884881920) (b:=39899627520) (c:=39914987520) (u:=604596) (v:=628845) (w:=1233441) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 39855636480+2431320 ≤ Nat.count Nat.Prime 39914987520 :=
  join_positive_delta (a:=39855636480) (b:=39884881920) (c:=39914987520) (u:=1197879) (v:=1233441) (w:=2431320) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 39789649920+5135129 ≤ Nat.count Nat.Prime 39914987520 :=
  join_positive_delta (a:=39789649920) (b:=39855636480) (c:=39914987520) (u:=2703809) (v:=2431320) (w:=5135129) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 39914987520+619076 ≤ Nat.count Nat.Prime 39930101760 :=
  join_positive_delta (a:=39914987520) (b:=39922483200) (c:=39930101760) (u:=306990) (v:=312086) (w:=619076) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 39914987520+920860 ≤ Nat.count Nat.Prime 39937474560 :=
  join_positive_delta (a:=39914987520) (b:=39930101760) (c:=39937474560) (u:=619076) (v:=301784) (w:=920860) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 39937474560+624598 ≤ Nat.count Nat.Prime 39952711680 :=
  join_positive_delta (a:=39937474560) (b:=39945195193) (c:=39952711680) (u:=316505) (v:=308093) (w:=624598) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 39914987520+1545458 ≤ Nat.count Nat.Prime 39952711680 :=
  join_positive_delta (a:=39914987520) (b:=39937474560) (c:=39952711680) (u:=920860) (v:=624598) (w:=1545458) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 39952711680+624524 ≤ Nat.count Nat.Prime 39967948800 :=
  join_positive_delta (a:=39952711680) (b:=39960084480) (c:=39967948800) (u:=302321) (v:=322203) (w:=624524) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 39967948800+614102 ≤ Nat.count Nat.Prime 39982940160 :=
  join_positive_delta (a:=39967948800) (b:=39975534973) (c:=39982940160) (u:=310714) (v:=303388) (w:=614102) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 39952711680+1238626 ≤ Nat.count Nat.Prime 39982940160 :=
  join_positive_delta (a:=39952711680) (b:=39967948800) (c:=39982940160) (u:=624524) (v:=614102) (w:=1238626) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 39914987520+2784084 ≤ Nat.count Nat.Prime 39982940160 :=
  join_positive_delta (a:=39914987520) (b:=39952711680) (c:=39982940160) (u:=1545458) (v:=1238626) (w:=2784084) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 39982940160+598923 ≤ Nat.count Nat.Prime 39997562880 :=
  join_positive_delta (a:=39982940160) (b:=39990558720) (c:=39997562880) (u:=311936) (v:=286987) (w:=598923) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 39997562880+603641 ≤ Nat.count Nat.Prime 40012308480 :=
  join_positive_delta (a:=39997562880) (b:=40004812800) (c:=40012308480) (u:=297117) (v:=306524) (w:=603641) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 39982940160+1202564 ≤ Nat.count Nat.Prime 40012308480 :=
  join_positive_delta (a:=39982940160) (b:=39997562880) (c:=40012308480) (u:=598923) (v:=603641) (w:=1202564) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 40012308480+598895 ≤ Nat.count Nat.Prime 40026931200 :=
  join_positive_delta (a:=40012308480) (b:=40019804160) (c:=40026931200) (u:=306769) (v:=292126) (w:=598895) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 40026931200+613709 ≤ Nat.count Nat.Prime 40041922560 :=
  join_positive_delta (a:=40026931200) (b:=40034426880) (c:=40041922560) (u:=306709) (v:=307000) (w:=613709) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 40012308480+1212604 ≤ Nat.count Nat.Prime 40041922560 :=
  join_positive_delta (a:=40012308480) (b:=40026931200) (c:=40041922560) (u:=598895) (v:=613709) (w:=1212604) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 39982940160+2415168 ≤ Nat.count Nat.Prime 40041922560 :=
  join_positive_delta (a:=39982940160) (b:=40012308480) (c:=40041922560) (u:=1202564) (v:=1212604) (w:=2415168) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 39914987520+5199252 ≤ Nat.count Nat.Prime 40041922560 :=
  join_positive_delta (a:=39914987520) (b:=39982940160) (c:=40041922560) (u:=2784084) (v:=2415168) (w:=5199252) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 39789649920+10334381 ≤ Nat.count Nat.Prime 40041922560 :=
  join_positive_delta (a:=39789649920) (b:=39914987520) (c:=40041922560) (u:=5135129) (v:=5199252) (w:=10334381) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 40041922560+603542 ≤ Nat.count Nat.Prime 40056668160 :=
  join_positive_delta (a:=40041922560) (b:=40049295360) (c:=40056668160) (u:=301394) (v:=302148) (w:=603542) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 40041922560+920463 ≤ Nat.count Nat.Prime 40064409600 :=
  join_positive_delta (a:=40041922560) (b:=40056668160) (c:=40064409600) (u:=603542) (v:=316921) (w:=920463) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 40064409600+598960 ≤ Nat.count Nat.Prime 40079032320 :=
  join_positive_delta (a:=40064409600) (b:=40071782400) (c:=40079032320) (u:=302123) (v:=296837) (w:=598960) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 40041922560+1519423 ≤ Nat.count Nat.Prime 40079032320 :=
  join_positive_delta (a:=40041922560) (b:=40064409600) (c:=40079032320) (u:=920463) (v:=598960) (w:=1519423) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 40079032320+589104 ≤ Nat.count Nat.Prime 40093409280 :=
  join_positive_delta (a:=40079032320) (b:=40086405120) (c:=40093409280) (u:=302297) (v:=286807) (w:=589104) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 40093409280+613845 ≤ Nat.count Nat.Prime 40108400640 :=
  join_positive_delta (a:=40093409280) (b:=40100904960) (c:=40108400640) (u:=307239) (v:=306606) (w:=613845) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 40079032320+1202949 ≤ Nat.count Nat.Prime 40108400640 :=
  join_positive_delta (a:=40079032320) (b:=40093409280) (c:=40108400640) (u:=589104) (v:=613845) (w:=1202949) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 40041922560+2722372 ≤ Nat.count Nat.Prime 40108400640 :=
  join_positive_delta (a:=40041922560) (b:=40079032320) (c:=40108400640) (u:=1519423) (v:=1202949) (w:=2722372) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 40108400640+613482 ≤ Nat.count Nat.Prime 40123392000 :=
  join_positive_delta (a:=40108400640) (b:=40115896320) (c:=40123392000) (u:=306993) (v:=306489) (w:=613482) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 40123392000+608626 ≤ Nat.count Nat.Prime 40138260480 :=
  join_positive_delta (a:=40123392000) (b:=40130641920) (c:=40138260480) (u:=296934) (v:=311692) (w:=608626) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 40108400640+1222108 ≤ Nat.count Nat.Prime 40138260480 :=
  join_positive_delta (a:=40108400640) (b:=40123392000) (c:=40138260480) (u:=613482) (v:=608626) (w:=1222108) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 40138260480+598973 ≤ Nat.count Nat.Prime 40152883200 :=
  join_positive_delta (a:=40138260480) (b:=40145387520) (c:=40152883200) (u:=291985) (v:=306988) (w:=598973) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 40152883200+619195 ≤ Nat.count Nat.Prime 40167997440 :=
  join_positive_delta (a:=40152883200) (b:=40160501760) (c:=40167997440) (u:=312173) (v:=307022) (w:=619195) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 40138260480+1218168 ≤ Nat.count Nat.Prime 40167997440 :=
  join_positive_delta (a:=40138260480) (b:=40152883200) (c:=40167997440) (u:=598973) (v:=619195) (w:=1218168) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 40108400640+2440276 ≤ Nat.count Nat.Prime 40167997440 :=
  join_positive_delta (a:=40108400640) (b:=40138260480) (c:=40167997440) (u:=1222108) (v:=1218168) (w:=2440276) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 40041922560+5162648 ≤ Nat.count Nat.Prime 40167997440 :=
  join_positive_delta (a:=40041922560) (b:=40108400640) (c:=40167997440) (u:=2722372) (v:=2440276) (w:=5162648) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 40167997440+603233 ≤ Nat.count Nat.Prime 40182743040 :=
  join_positive_delta (a:=40167997440) (b:=40175738880) (c:=40182743040) (u:=316427) (v:=286806) (w:=603233) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 40167997440+900010 ≤ Nat.count Nat.Prime 40189992960 :=
  join_positive_delta (a:=40167997440) (b:=40182743040) (c:=40189992960) (u:=603233) (v:=296777) (w:=900010) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 40189992960+604483 ≤ Nat.count Nat.Prime 40204738560 :=
  join_positive_delta (a:=40189992960) (b:=40197242880) (c:=40204738560) (u:=297234) (v:=307249) (w:=604483) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 40167997440+1504493 ≤ Nat.count Nat.Prime 40204738560 :=
  join_positive_delta (a:=40167997440) (b:=40189992960) (c:=40204738560) (u:=900010) (v:=604483) (w:=1504493) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 40204738560+603910 ≤ Nat.count Nat.Prime 40219484160 :=
  join_positive_delta (a:=40204738560) (b:=40211988480) (c:=40219484160) (u:=296916) (v:=306994) (w:=603910) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 40219484160+603904 ≤ Nat.count Nat.Prime 40234229760 :=
  join_positive_delta (a:=40219484160) (b:=40226734080) (c:=40234229760) (u:=297288) (v:=306616) (w:=603904) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 40204738560+1207814 ≤ Nat.count Nat.Prime 40234229760 :=
  join_positive_delta (a:=40204738560) (b:=40219484160) (c:=40234229760) (u:=603910) (v:=603904) (w:=1207814) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 40167997440+2712307 ≤ Nat.count Nat.Prime 40234229760 :=
  join_positive_delta (a:=40167997440) (b:=40204738560) (c:=40234229760) (u:=1504493) (v:=1207814) (w:=2712307) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 40234229760+604345 ≤ Nat.count Nat.Prime 40248975360 :=
  join_positive_delta (a:=40234229760) (b:=40241602560) (c:=40248975360) (u:=302285) (v:=302060) (w:=604345) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 40248975360+609268 ≤ Nat.count Nat.Prime 40263843840 :=
  join_positive_delta (a:=40248975360) (b:=40256471040) (c:=40263843840) (u:=307184) (v:=302084) (w:=609268) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 40234229760+1213613 ≤ Nat.count Nat.Prime 40263843840 :=
  join_positive_delta (a:=40234229760) (b:=40248975360) (c:=40263843840) (u:=604345) (v:=609268) (w:=1213613) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 40263843840+604752 ≤ Nat.count Nat.Prime 40278589440 :=
  join_positive_delta (a:=40263843840) (b:=40271216640) (c:=40278589440) (u:=302586) (v:=302166) (w:=604752) b4096_4160 b4160_4224 (by decide)
theorem b4224_4348 : Nat.count Nat.Prime 40278589440+588669 ≤ Nat.count Nat.Prime 40292966400 :=
  join_positive_delta (a:=40278589440) (b:=40285962240) (c:=40292966400) (u:=301859) (v:=286810) (w:=588669) b4224_4288 b4288_4348 (by decide)
theorem b4096_4348 : Nat.count Nat.Prime 40263843840+1193421 ≤ Nat.count Nat.Prime 40292966400 :=
  join_positive_delta (a:=40263843840) (b:=40278589440) (c:=40292966400) (u:=604752) (v:=588669) (w:=1193421) b4096_4224 b4224_4348 (by decide)
theorem b3840_4348 : Nat.count Nat.Prime 40234229760+2407034 ≤ Nat.count Nat.Prime 40292966400 :=
  join_positive_delta (a:=40234229760) (b:=40263843840) (c:=40292966400) (u:=1213613) (v:=1193421) (w:=2407034) b3840_4096 b4096_4348 (by decide)
theorem b3264_4348 : Nat.count Nat.Prime 40167997440+5119341 ≤ Nat.count Nat.Prime 40292966400 :=
  join_positive_delta (a:=40167997440) (b:=40234229760) (c:=40292966400) (u:=2712307) (v:=2407034) (w:=5119341) b3264_3840 b3840_4348 (by decide)
theorem b2176_4348 : Nat.count Nat.Prime 40041922560+10281989 ≤ Nat.count Nat.Prime 40292966400 :=
  join_positive_delta (a:=40041922560) (b:=40167997440) (c:=40292966400) (u:=5162648) (v:=5119341) (w:=10281989) b2176_3264 b3264_4348 (by decide)
theorem b0_4348 : Nat.count Nat.Prime 39789649920+20616370 ≤ Nat.count Nat.Prime 40292966400 :=
  join_positive_delta (a:=39789649920) (b:=40041922560) (c:=40292966400) (u:=10334381) (v:=10281989) (w:=20616370) b0_2176 b2176_4348 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39789649920=1703337333 := h0
theorem c4348 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40292966400=1723953703 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40041922560=1713671714 :=
  positive_midpoint (a:=39789649920) (b:=40041922560) (c:=40292966400) (lo:=1703337333) (mid:=1713671714) (hi:=1723953703) (u:=10334381) (v:=10281989) b0_2176 b2176_4348 (c0 h0 h1) (c4348 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39914987520=1708472462 :=
  positive_midpoint (a:=39789649920) (b:=39914987520) (c:=40041922560) (lo:=1703337333) (mid:=1708472462) (hi:=1713671714) (u:=5135129) (v:=5199252) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39855636480=1706041142 :=
  positive_midpoint (a:=39789649920) (b:=39855636480) (c:=39914987520) (lo:=1703337333) (mid:=1706041142) (hi:=1708472462) (u:=2703809) (v:=2431320) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39826268160=1704837741 :=
  positive_midpoint (a:=39789649920) (b:=39826268160) (c:=39855636480) (lo:=1703337333) (mid:=1704837741) (hi:=1706041142) (u:=1500408) (v:=1203401) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39811522560=1704233376 :=
  positive_midpoint (a:=39789649920) (b:=39811522560) (c:=39826268160) (lo:=1703337333) (mid:=1704233376) (hi:=1704837741) (u:=896043) (v:=604365) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39804395520=1703941757 :=
  positive_midpoint (a:=39789649920) (b:=39804395520) (c:=39811522560) (lo:=1703337333) (mid:=1703941757) (hi:=1704233376) (u:=604424) (v:=291619) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39797145600=1703644202 :=
  positive_midpoint (a:=39789649920) (b:=39797145600) (c:=39804395520) (lo:=1703337333) (mid:=1703644202) (hi:=1703941757) (u:=306869) (v:=297555) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39818649600=1704525377 :=
  positive_midpoint (a:=39811522560) (b:=39818649600) (c:=39826268160) (lo:=1704233376) (mid:=1704525377) (hi:=1704837741) (u:=292001) (v:=312364) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39840890880=1705436974 :=
  positive_midpoint (a:=39826268160) (b:=39840890880) (c:=39855636480) (lo:=1704837741) (mid:=1705436974) (hi:=1706041142) (u:=599233) (v:=604168) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39833272320=1705124559 :=
  positive_midpoint (a:=39826268160) (b:=39833272320) (c:=39840890880) (lo:=1704837741) (mid:=1705124559) (hi:=1705436974) (u:=286818) (v:=312415) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39848140800=1705734099 :=
  positive_midpoint (a:=39840890880) (b:=39848140800) (c:=39855636480) (lo:=1705436974) (mid:=1705734099) (hi:=1706041142) (u:=297125) (v:=307043) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39884881920=1707239021 :=
  positive_midpoint (a:=39855636480) (b:=39884881920) (c:=39914987520) (lo:=1706041142) (mid:=1707239021) (hi:=1708472462) (u:=1197879) (v:=1233441) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39870382080=1706645374 :=
  positive_midpoint (a:=39855636480) (b:=39870382080) (c:=39884881920) (lo:=1706041142) (mid:=1706645374) (hi:=1707239021) (u:=604232) (v:=593647) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39863132160=1706348726 :=
  positive_midpoint (a:=39855636480) (b:=39863132160) (c:=39870382080) (lo:=1706041142) (mid:=1706348726) (hi:=1706645374) (u:=307584) (v:=296648) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39877632000=1706942080 :=
  positive_midpoint (a:=39870382080) (b:=39877632000) (c:=39884881920) (lo:=1706645374) (mid:=1706942080) (hi:=1707239021) (u:=296706) (v:=296941) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39899627520=1707843617 :=
  positive_midpoint (a:=39884881920) (b:=39899627520) (c:=39914987520) (lo:=1707239021) (mid:=1707843617) (hi:=1708472462) (u:=604596) (v:=628845) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39892008960=1707530960 :=
  positive_midpoint (a:=39884881920) (b:=39892008960) (c:=39899627520) (lo:=1707239021) (mid:=1707530960) (hi:=1707843617) (u:=291939) (v:=312657) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39907246080=1708155319 :=
  positive_midpoint (a:=39899627520) (b:=39907246080) (c:=39914987520) (lo:=1707843617) (mid:=1708155319) (hi:=1708472462) (u:=311702) (v:=317143) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39982940160=1711256546 :=
  positive_midpoint (a:=39914987520) (b:=39982940160) (c:=40041922560) (lo:=1708472462) (mid:=1711256546) (hi:=1713671714) (u:=2784084) (v:=2415168) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39952711680=1710017920 :=
  positive_midpoint (a:=39914987520) (b:=39952711680) (c:=39982940160) (lo:=1708472462) (mid:=1710017920) (hi:=1711256546) (u:=1545458) (v:=1238626) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39937474560=1709393322 :=
  positive_midpoint (a:=39914987520) (b:=39937474560) (c:=39952711680) (lo:=1708472462) (mid:=1709393322) (hi:=1710017920) (u:=920860) (v:=624598) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39930101760=1709091538 :=
  positive_midpoint (a:=39914987520) (b:=39930101760) (c:=39937474560) (lo:=1708472462) (mid:=1709091538) (hi:=1709393322) (u:=619076) (v:=301784) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39922483200=1708779452 :=
  positive_midpoint (a:=39914987520) (b:=39922483200) (c:=39930101760) (lo:=1708472462) (mid:=1708779452) (hi:=1709091538) (u:=306990) (v:=312086) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39945195193=1709709827 :=
  positive_midpoint (a:=39937474560) (b:=39945195193) (c:=39952711680) (lo:=1709393322) (mid:=1709709827) (hi:=1710017920) (u:=316505) (v:=308093) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39967948800=1710642444 :=
  positive_midpoint (a:=39952711680) (b:=39967948800) (c:=39982940160) (lo:=1710017920) (mid:=1710642444) (hi:=1711256546) (u:=624524) (v:=614102) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39960084480=1710320241 :=
  positive_midpoint (a:=39952711680) (b:=39960084480) (c:=39967948800) (lo:=1710017920) (mid:=1710320241) (hi:=1710642444) (u:=302321) (v:=322203) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39975534973=1710953158 :=
  positive_midpoint (a:=39967948800) (b:=39975534973) (c:=39982940160) (lo:=1710642444) (mid:=1710953158) (hi:=1711256546) (u:=310714) (v:=303388) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40012308480=1712459110 :=
  positive_midpoint (a:=39982940160) (b:=40012308480) (c:=40041922560) (lo:=1711256546) (mid:=1712459110) (hi:=1713671714) (u:=1202564) (v:=1212604) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39997562880=1711855469 :=
  positive_midpoint (a:=39982940160) (b:=39997562880) (c:=40012308480) (lo:=1711256546) (mid:=1711855469) (hi:=1712459110) (u:=598923) (v:=603641) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39990558720=1711568482 :=
  positive_midpoint (a:=39982940160) (b:=39990558720) (c:=39997562880) (lo:=1711256546) (mid:=1711568482) (hi:=1711855469) (u:=311936) (v:=286987) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40004812800=1712152586 :=
  positive_midpoint (a:=39997562880) (b:=40004812800) (c:=40012308480) (lo:=1711855469) (mid:=1712152586) (hi:=1712459110) (u:=297117) (v:=306524) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40026931200=1713058005 :=
  positive_midpoint (a:=40012308480) (b:=40026931200) (c:=40041922560) (lo:=1712459110) (mid:=1713058005) (hi:=1713671714) (u:=598895) (v:=613709) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40019804160=1712765879 :=
  positive_midpoint (a:=40012308480) (b:=40019804160) (c:=40026931200) (lo:=1712459110) (mid:=1712765879) (hi:=1713058005) (u:=306769) (v:=292126) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40034426880=1713364714 :=
  positive_midpoint (a:=40026931200) (b:=40034426880) (c:=40041922560) (lo:=1713058005) (mid:=1713364714) (hi:=1713671714) (u:=306709) (v:=307000) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40167997440=1718834362 :=
  positive_midpoint (a:=40041922560) (b:=40167997440) (c:=40292966400) (lo:=1713671714) (mid:=1718834362) (hi:=1723953703) (u:=5162648) (v:=5119341) b2176_3264 b3264_4348 (c2176 h0 h1) (c4348 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40108400640=1716394086 :=
  positive_midpoint (a:=40041922560) (b:=40108400640) (c:=40167997440) (lo:=1713671714) (mid:=1716394086) (hi:=1718834362) (u:=2722372) (v:=2440276) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40079032320=1715191137 :=
  positive_midpoint (a:=40041922560) (b:=40079032320) (c:=40108400640) (lo:=1713671714) (mid:=1715191137) (hi:=1716394086) (u:=1519423) (v:=1202949) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40064409600=1714592177 :=
  positive_midpoint (a:=40041922560) (b:=40064409600) (c:=40079032320) (lo:=1713671714) (mid:=1714592177) (hi:=1715191137) (u:=920463) (v:=598960) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40056668160=1714275256 :=
  positive_midpoint (a:=40041922560) (b:=40056668160) (c:=40064409600) (lo:=1713671714) (mid:=1714275256) (hi:=1714592177) (u:=603542) (v:=316921) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40049295360=1713973108 :=
  positive_midpoint (a:=40041922560) (b:=40049295360) (c:=40056668160) (lo:=1713671714) (mid:=1713973108) (hi:=1714275256) (u:=301394) (v:=302148) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40071782400=1714894300 :=
  positive_midpoint (a:=40064409600) (b:=40071782400) (c:=40079032320) (lo:=1714592177) (mid:=1714894300) (hi:=1715191137) (u:=302123) (v:=296837) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40093409280=1715780241 :=
  positive_midpoint (a:=40079032320) (b:=40093409280) (c:=40108400640) (lo:=1715191137) (mid:=1715780241) (hi:=1716394086) (u:=589104) (v:=613845) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40086405120=1715493434 :=
  positive_midpoint (a:=40079032320) (b:=40086405120) (c:=40093409280) (lo:=1715191137) (mid:=1715493434) (hi:=1715780241) (u:=302297) (v:=286807) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40100904960=1716087480 :=
  positive_midpoint (a:=40093409280) (b:=40100904960) (c:=40108400640) (lo:=1715780241) (mid:=1716087480) (hi:=1716394086) (u:=307239) (v:=306606) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40138260480=1717616194 :=
  positive_midpoint (a:=40108400640) (b:=40138260480) (c:=40167997440) (lo:=1716394086) (mid:=1717616194) (hi:=1718834362) (u:=1222108) (v:=1218168) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40123392000=1717007568 :=
  positive_midpoint (a:=40108400640) (b:=40123392000) (c:=40138260480) (lo:=1716394086) (mid:=1717007568) (hi:=1717616194) (u:=613482) (v:=608626) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40115896320=1716701079 :=
  positive_midpoint (a:=40108400640) (b:=40115896320) (c:=40123392000) (lo:=1716394086) (mid:=1716701079) (hi:=1717007568) (u:=306993) (v:=306489) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40130641920=1717304502 :=
  positive_midpoint (a:=40123392000) (b:=40130641920) (c:=40138260480) (lo:=1717007568) (mid:=1717304502) (hi:=1717616194) (u:=296934) (v:=311692) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40152883200=1718215167 :=
  positive_midpoint (a:=40138260480) (b:=40152883200) (c:=40167997440) (lo:=1717616194) (mid:=1718215167) (hi:=1718834362) (u:=598973) (v:=619195) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40145387520=1717908179 :=
  positive_midpoint (a:=40138260480) (b:=40145387520) (c:=40152883200) (lo:=1717616194) (mid:=1717908179) (hi:=1718215167) (u:=291985) (v:=306988) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40160501760=1718527340 :=
  positive_midpoint (a:=40152883200) (b:=40160501760) (c:=40167997440) (lo:=1718215167) (mid:=1718527340) (hi:=1718834362) (u:=312173) (v:=307022) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40234229760=1721546669 :=
  positive_midpoint (a:=40167997440) (b:=40234229760) (c:=40292966400) (lo:=1718834362) (mid:=1721546669) (hi:=1723953703) (u:=2712307) (v:=2407034) b3264_3840 b3840_4348 (c3264 h0 h1) (c4348 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40204738560=1720338855 :=
  positive_midpoint (a:=40167997440) (b:=40204738560) (c:=40234229760) (lo:=1718834362) (mid:=1720338855) (hi:=1721546669) (u:=1504493) (v:=1207814) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40189992960=1719734372 :=
  positive_midpoint (a:=40167997440) (b:=40189992960) (c:=40204738560) (lo:=1718834362) (mid:=1719734372) (hi:=1720338855) (u:=900010) (v:=604483) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40182743040=1719437595 :=
  positive_midpoint (a:=40167997440) (b:=40182743040) (c:=40189992960) (lo:=1718834362) (mid:=1719437595) (hi:=1719734372) (u:=603233) (v:=296777) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40175738880=1719150789 :=
  positive_midpoint (a:=40167997440) (b:=40175738880) (c:=40182743040) (lo:=1718834362) (mid:=1719150789) (hi:=1719437595) (u:=316427) (v:=286806) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40197242880=1720031606 :=
  positive_midpoint (a:=40189992960) (b:=40197242880) (c:=40204738560) (lo:=1719734372) (mid:=1720031606) (hi:=1720338855) (u:=297234) (v:=307249) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40219484160=1720942765 :=
  positive_midpoint (a:=40204738560) (b:=40219484160) (c:=40234229760) (lo:=1720338855) (mid:=1720942765) (hi:=1721546669) (u:=603910) (v:=603904) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40211988480=1720635771 :=
  positive_midpoint (a:=40204738560) (b:=40211988480) (c:=40219484160) (lo:=1720338855) (mid:=1720635771) (hi:=1720942765) (u:=296916) (v:=306994) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40226734080=1721240053 :=
  positive_midpoint (a:=40219484160) (b:=40226734080) (c:=40234229760) (lo:=1720942765) (mid:=1721240053) (hi:=1721546669) (u:=297288) (v:=306616) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40263843840=1722760282 :=
  positive_midpoint (a:=40234229760) (b:=40263843840) (c:=40292966400) (lo:=1721546669) (mid:=1722760282) (hi:=1723953703) (u:=1213613) (v:=1193421) b3840_4096 b4096_4348 (c3840 h0 h1) (c4348 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40248975360=1722151014 :=
  positive_midpoint (a:=40234229760) (b:=40248975360) (c:=40263843840) (lo:=1721546669) (mid:=1722151014) (hi:=1722760282) (u:=604345) (v:=609268) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40241602560=1721848954 :=
  positive_midpoint (a:=40234229760) (b:=40241602560) (c:=40248975360) (lo:=1721546669) (mid:=1721848954) (hi:=1722151014) (u:=302285) (v:=302060) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40256471040=1722458198 :=
  positive_midpoint (a:=40248975360) (b:=40256471040) (c:=40263843840) (lo:=1722151014) (mid:=1722458198) (hi:=1722760282) (u:=307184) (v:=302084) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40278589440=1723365034 :=
  positive_midpoint (a:=40263843840) (b:=40278589440) (c:=40292966400) (lo:=1722760282) (mid:=1723365034) (hi:=1723953703) (u:=604752) (v:=588669) b4096_4224 b4224_4348 (c4096 h0 h1) (c4348 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40271216640=1723062868 :=
  positive_midpoint (a:=40263843840) (b:=40271216640) (c:=40278589440) (lo:=1722760282) (mid:=1723062868) (hi:=1723365034) (u:=302586) (v:=302166) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 40285962240=1723666893 :=
  positive_midpoint (a:=40278589440) (b:=40285962240) (c:=40292966400) (lo:=1723365034) (mid:=1723666893) (hi:=1723953703) (u:=301859) (v:=286810) b4224_4288 b4288_4348 (c4224 h0 h1) (c4348 h0 h1) (by decide) (by decide)
end ConfirmedCensus39789649920To40292966400
