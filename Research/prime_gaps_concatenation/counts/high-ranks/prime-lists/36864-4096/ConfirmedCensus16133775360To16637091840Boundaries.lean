module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Bounds0
import ConfirmedCensus16133775360To16637091840Bounds1
import ConfirmedCensus16133775360To16637091840Bounds10
import ConfirmedCensus16133775360To16637091840Bounds11
import ConfirmedCensus16133775360To16637091840Bounds12
import ConfirmedCensus16133775360To16637091840Bounds13
import ConfirmedCensus16133775360To16637091840Bounds14
import ConfirmedCensus16133775360To16637091840Bounds15
import ConfirmedCensus16133775360To16637091840Bounds16
import ConfirmedCensus16133775360To16637091840Bounds17
import ConfirmedCensus16133775360To16637091840Bounds18
import ConfirmedCensus16133775360To16637091840Bounds19
import ConfirmedCensus16133775360To16637091840Bounds2
import ConfirmedCensus16133775360To16637091840Bounds20
import ConfirmedCensus16133775360To16637091840Bounds21
import ConfirmedCensus16133775360To16637091840Bounds22
import ConfirmedCensus16133775360To16637091840Bounds23
import ConfirmedCensus16133775360To16637091840Bounds24
import ConfirmedCensus16133775360To16637091840Bounds25
import ConfirmedCensus16133775360To16637091840Bounds26
import ConfirmedCensus16133775360To16637091840Bounds27
import ConfirmedCensus16133775360To16637091840Bounds28
import ConfirmedCensus16133775360To16637091840Bounds29
import ConfirmedCensus16133775360To16637091840Bounds3
import ConfirmedCensus16133775360To16637091840Bounds30
import ConfirmedCensus16133775360To16637091840Bounds31
import ConfirmedCensus16133775360To16637091840Bounds32
import ConfirmedCensus16133775360To16637091840Bounds33
import ConfirmedCensus16133775360To16637091840Bounds34
import ConfirmedCensus16133775360To16637091840Bounds35
import ConfirmedCensus16133775360To16637091840Bounds36
import ConfirmedCensus16133775360To16637091840Bounds37
import ConfirmedCensus16133775360To16637091840Bounds38
import ConfirmedCensus16133775360To16637091840Bounds39
import ConfirmedCensus16133775360To16637091840Bounds4
import ConfirmedCensus16133775360To16637091840Bounds40
import ConfirmedCensus16133775360To16637091840Bounds41
import ConfirmedCensus16133775360To16637091840Bounds42
import ConfirmedCensus16133775360To16637091840Bounds43
import ConfirmedCensus16133775360To16637091840Bounds44
import ConfirmedCensus16133775360To16637091840Bounds45
import ConfirmedCensus16133775360To16637091840Bounds46
import ConfirmedCensus16133775360To16637091840Bounds47
import ConfirmedCensus16133775360To16637091840Bounds48
import ConfirmedCensus16133775360To16637091840Bounds49
import ConfirmedCensus16133775360To16637091840Bounds5
import ConfirmedCensus16133775360To16637091840Bounds50
import ConfirmedCensus16133775360To16637091840Bounds51
import ConfirmedCensus16133775360To16637091840Bounds52
import ConfirmedCensus16133775360To16637091840Bounds53
import ConfirmedCensus16133775360To16637091840Bounds54
import ConfirmedCensus16133775360To16637091840Bounds55
import ConfirmedCensus16133775360To16637091840Bounds56
import ConfirmedCensus16133775360To16637091840Bounds57
import ConfirmedCensus16133775360To16637091840Bounds58
import ConfirmedCensus16133775360To16637091840Bounds59
import ConfirmedCensus16133775360To16637091840Bounds6
import ConfirmedCensus16133775360To16637091840Bounds60
import ConfirmedCensus16133775360To16637091840Bounds61
import ConfirmedCensus16133775360To16637091840Bounds62
import ConfirmedCensus16133775360To16637091840Bounds63
import ConfirmedCensus16133775360To16637091840Bounds64
import ConfirmedCensus16133775360To16637091840Bounds65
import ConfirmedCensus16133775360To16637091840Bounds66
import ConfirmedCensus16133775360To16637091840Bounds67
import ConfirmedCensus16133775360To16637091840Bounds68
import ConfirmedCensus16133775360To16637091840Bounds69
import ConfirmedCensus16133775360To16637091840Bounds7
import ConfirmedCensus16133775360To16637091840Bounds70
import ConfirmedCensus16133775360To16637091840Bounds71
import ConfirmedCensus16133775360To16637091840Bounds72
import ConfirmedCensus16133775360To16637091840Bounds73
import ConfirmedCensus16133775360To16637091840Bounds74
import ConfirmedCensus16133775360To16637091840Bounds75
import ConfirmedCensus16133775360To16637091840Bounds76
import ConfirmedCensus16133775360To16637091840Bounds77
import ConfirmedCensus16133775360To16637091840Bounds78
import ConfirmedCensus16133775360To16637091840Bounds79
import ConfirmedCensus16133775360To16637091840Bounds8
import ConfirmedCensus16133775360To16637091840Bounds80
import ConfirmedCensus16133775360To16637091840Bounds81
import ConfirmedCensus16133775360To16637091840Bounds82
import ConfirmedCensus16133775360To16637091840Bounds83
import ConfirmedCensus16133775360To16637091840Bounds84
import ConfirmedCensus16133775360To16637091840Bounds85
import ConfirmedCensus16133775360To16637091840Bounds86
import ConfirmedCensus16133775360To16637091840Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem b0_128 : Nat.count Nat.Prime 16133775360+503288 ≤ Nat.count Nat.Prime 16145620582 :=
  join_positive_delta (a:=16133775360) (b:=16139366659) (c:=16145620582) (u:=237736) (v:=265552) (w:=503288) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 16133775360+751904 ≤ Nat.count Nat.Prime 16151461950 :=
  join_positive_delta (a:=16133775360) (b:=16145620582) (c:=16151461950) (u:=503288) (v:=248616) (w:=751904) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 16151461950+507658 ≤ Nat.count Nat.Prime 16163389440 :=
  join_positive_delta (a:=16151461950) (b:=16157122560) (c:=16163389440) (u:=240841) (v:=266817) (w:=507658) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 16151461950+758703 ≤ Nat.count Nat.Prime 16169287680 :=
  join_positive_delta (a:=16151461950) (b:=16163389440) (c:=16169287680) (u:=507658) (v:=251045) (w:=758703) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 16133775360+1510607 ≤ Nat.count Nat.Prime 16169287680 :=
  join_positive_delta (a:=16133775360) (b:=16151461950) (c:=16169287680) (u:=751904) (v:=758703) (w:=1510607) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 16169287680+501924 ≤ Nat.count Nat.Prime 16181084160 :=
  join_positive_delta (a:=16169287680) (b:=16174817280) (c:=16181084160) (u:=235526) (v:=266398) (w:=501924) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 16169287680+756512 ≤ Nat.count Nat.Prime 16187070740 :=
  join_positive_delta (a:=16169287680) (b:=16181084160) (c:=16187070740) (u:=501924) (v:=254588) (w:=756512) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 16187070740+482449 ≤ Nat.count Nat.Prime 16198410240 :=
  join_positive_delta (a:=16187070740) (b:=16192634880) (c:=16198410240) (u:=237048) (v:=245401) (w:=482449) b576_640 b640_704 (by decide)
theorem b384_704 : Nat.count Nat.Prime 16169287680+1238961 ≤ Nat.count Nat.Prime 16198410240 :=
  join_positive_delta (a:=16169287680) (b:=16187070740) (c:=16198410240) (u:=756512) (v:=482449) (w:=1238961) b384_576 b576_704 (by decide)
theorem b0_704 : Nat.count Nat.Prime 16133775360+2749568 ≤ Nat.count Nat.Prime 16198410240 :=
  join_positive_delta (a:=16133775360) (b:=16169287680) (c:=16198410240) (u:=1510607) (v:=1238961) (w:=2749568) b0_384 b384_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 16198410240+475540 ≤ Nat.count Nat.Prime 16209592320 :=
  join_positive_delta (a:=16198410240) (b:=16204015031) (c:=16209592320) (u:=238358) (v:=237182) (w:=475540) b704_768 b768_832 (by decide)
theorem b704_896 : Nat.count Nat.Prime 16198410240+710573 ≤ Nat.count Nat.Prime 16215121920 :=
  join_positive_delta (a:=16198410240) (b:=16209592320) (c:=16215121920) (u:=475540) (v:=235033) (w:=710573) b704_832 b832_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 16215121920+486068 ≤ Nat.count Nat.Prime 16226549760 :=
  join_positive_delta (a:=16215121920) (b:=16220897280) (c:=16226549760) (u:=245526) (v:=240542) (w:=486068) b896_960 b960_1024 (by decide)
theorem b896_1088 : Nat.count Nat.Prime 16215121920+715583 ≤ Nat.count Nat.Prime 16231948045 :=
  join_positive_delta (a:=16215121920) (b:=16226549760) (c:=16231948045) (u:=486068) (v:=229515) (w:=715583) b896_1024 b1024_1088 (by decide)
theorem b704_1088 : Nat.count Nat.Prime 16198410240+1426156 ≤ Nat.count Nat.Prime 16231948045 :=
  join_positive_delta (a:=16198410240) (b:=16215121920) (c:=16231948045) (u:=710573) (v:=715583) (w:=1426156) b704_896 b896_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 16231948045+500079 ≤ Nat.count Nat.Prime 16243707594 :=
  join_positive_delta (a:=16231948045) (b:=16238168465) (c:=16243707594) (u:=265124) (v:=234955) (w:=500079) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 16231948045+737383 ≤ Nat.count Nat.Prime 16249282560 :=
  join_positive_delta (a:=16231948045) (b:=16243707594) (c:=16249282560) (u:=500079) (v:=237304) (w:=737383) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 16249282560+506855 ≤ Nat.count Nat.Prime 16261201920 :=
  join_positive_delta (a:=16249282560) (b:=16255180800) (c:=16261201920) (u:=251109) (v:=255746) (w:=506855) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 16231948045+1244238 ≤ Nat.count Nat.Prime 16261201920 :=
  join_positive_delta (a:=16231948045) (b:=16249282560) (c:=16261201920) (u:=737383) (v:=506855) (w:=1244238) b1088_1280 b1280_1408 (by decide)
theorem b704_1408 : Nat.count Nat.Prime 16198410240+2670394 ≤ Nat.count Nat.Prime 16261201920 :=
  join_positive_delta (a:=16198410240) (b:=16231948045) (c:=16261201920) (u:=1426156) (v:=1244238) (w:=2670394) b704_1088 b1088_1408 (by decide)
theorem b0_1408 : Nat.count Nat.Prime 16133775360+5419962 ≤ Nat.count Nat.Prime 16261201920 :=
  join_positive_delta (a:=16133775360) (b:=16198410240) (c:=16261201920) (u:=2749568) (v:=2670394) (w:=5419962) b0_704 b704_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 16261201920+483507 ≤ Nat.count Nat.Prime 16272572092 :=
  join_positive_delta (a:=16261201920) (b:=16267100160) (c:=16272572092) (u:=250602) (v:=232905) (w:=483507) b1408_1472 b1472_1536 (by decide)
theorem b1408_1600 : Nat.count Nat.Prime 16261201920+751665 ≤ Nat.count Nat.Prime 16278876693 :=
  join_positive_delta (a:=16261201920) (b:=16272572092) (c:=16278876693) (u:=483507) (v:=268158) (w:=751665) b1408_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 16278876693+507721 ≤ Nat.count Nat.Prime 16290816000 :=
  join_positive_delta (a:=16278876693) (b:=16284761860) (c:=16290816000) (u:=250287) (v:=257434) (w:=507721) b1600_1664 b1664_1728 (by decide)
theorem b1600_1792 : Nat.count Nat.Prime 16278876693+753569 ≤ Nat.count Nat.Prime 16296591360 :=
  join_positive_delta (a:=16278876693) (b:=16290816000) (c:=16296591360) (u:=507721) (v:=245848) (w:=753569) b1600_1728 b1728_1792 (by decide)
theorem b1408_1792 : Nat.count Nat.Prime 16261201920+1505234 ≤ Nat.count Nat.Prime 16296591360 :=
  join_positive_delta (a:=16261201920) (b:=16278876693) (c:=16296591360) (u:=751665) (v:=753569) (w:=1505234) b1408_1600 b1600_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 16296591360+480999 ≤ Nat.count Nat.Prime 16307896320 :=
  join_positive_delta (a:=16296591360) (b:=16302017701) (c:=16307896320) (u:=231000) (v:=249999) (w:=480999) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 16296591360+732938 ≤ Nat.count Nat.Prime 16313825805 :=
  join_positive_delta (a:=16296591360) (b:=16307896320) (c:=16313825805) (u:=480999) (v:=251939) (w:=732938) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 16313825805+494751 ≤ Nat.count Nat.Prime 16325468160 :=
  join_positive_delta (a:=16313825805) (b:=16319523209) (c:=16325468160) (u:=242465) (v:=252286) (w:=494751) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 16296591360+1227689 ≤ Nat.count Nat.Prime 16325468160 :=
  join_positive_delta (a:=16296591360) (b:=16313825805) (c:=16325468160) (u:=732938) (v:=494751) (w:=1227689) b1792_1984 b1984_2112 (by decide)
theorem b1408_2112 : Nat.count Nat.Prime 16261201920+2732923 ≤ Nat.count Nat.Prime 16325468160 :=
  join_positive_delta (a:=16261201920) (b:=16296591360) (c:=16325468160) (u:=1505234) (v:=1227689) (w:=2732923) b1408_1792 b1792_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 16325468160+501835 ≤ Nat.count Nat.Prime 16337264640 :=
  join_positive_delta (a:=16325468160) (b:=16331489280) (c:=16337264640) (u:=256018) (v:=245817) (w:=501835) b2112_2176 b2176_2240 (by decide)
theorem b2112_2304 : Nat.count Nat.Prime 16325468160+726450 ≤ Nat.count Nat.Prime 16342548480 :=
  join_positive_delta (a:=16325468160) (b:=16337264640) (c:=16342548480) (u:=501835) (v:=224615) (w:=726450) b2112_2240 b2240_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 16342548480+507622 ≤ Nat.count Nat.Prime 16354486772 :=
  join_positive_delta (a:=16342548480) (b:=16348658021) (c:=16354486772) (u:=259316) (v:=248306) (w:=507622) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 16342548480+773134 ≤ Nat.count Nat.Prime 16360734720 :=
  join_positive_delta (a:=16342548480) (b:=16354486772) (c:=16360734720) (u:=507622) (v:=265512) (w:=773134) b2304_2432 b2432_2496 (by decide)
theorem b2112_2496 : Nat.count Nat.Prime 16325468160+1499584 ≤ Nat.count Nat.Prime 16360734720 :=
  join_positive_delta (a:=16325468160) (b:=16342548480) (c:=16360734720) (u:=726450) (v:=773134) (w:=1499584) b2112_2304 b2304_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 16360734720+486213 ≤ Nat.count Nat.Prime 16372162560 :=
  join_positive_delta (a:=16360734720) (b:=16366632960) (c:=16372162560) (u:=250834) (v:=235379) (w:=486213) b2496_2560 b2560_2624 (by decide)
theorem b2496_2688 : Nat.count Nat.Prime 16360734720+726072 ≤ Nat.count Nat.Prime 16377815040 :=
  join_positive_delta (a:=16360734720) (b:=16372162560) (c:=16377815040) (u:=486213) (v:=239859) (w:=726072) b2496_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 16377815040+500953 ≤ Nat.count Nat.Prime 16389611520 :=
  join_positive_delta (a:=16377815040) (b:=16383713280) (c:=16389611520) (u:=250272) (v:=250681) (w:=500953) b2688_2752 b2752_2816 (by decide)
theorem b2496_2816 : Nat.count Nat.Prime 16360734720+1227025 ≤ Nat.count Nat.Prime 16389611520 :=
  join_positive_delta (a:=16360734720) (b:=16377815040) (c:=16389611520) (u:=726072) (v:=500953) (w:=1227025) b2496_2688 b2688_2816 (by decide)
theorem b2112_2816 : Nat.count Nat.Prime 16325468160+2726609 ≤ Nat.count Nat.Prime 16389611520 :=
  join_positive_delta (a:=16325468160) (b:=16360734720) (c:=16389611520) (u:=1499584) (v:=1227025) (w:=2726609) b2112_2496 b2496_2816 (by decide)
theorem b1408_2816 : Nat.count Nat.Prime 16261201920+5459532 ≤ Nat.count Nat.Prime 16389611520 :=
  join_positive_delta (a:=16261201920) (b:=16325468160) (c:=16389611520) (u:=2732923) (v:=2726609) (w:=5459532) b1408_2112 b2112_2816 (by decide)
theorem b0_2816 : Nat.count Nat.Prime 16133775360+10879494 ≤ Nat.count Nat.Prime 16389611520 :=
  join_positive_delta (a:=16133775360) (b:=16261201920) (c:=16389611520) (u:=5419962) (v:=5459532) (w:=10879494) b0_1408 b1408_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 16389611520+527440 ≤ Nat.count Nat.Prime 16402022400 :=
  join_positive_delta (a:=16389611520) (b:=16395942333) (c:=16402022400) (u:=269228) (v:=258212) (w:=527440) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 16389611520+768047 ≤ Nat.count Nat.Prime 16407674880 :=
  join_positive_delta (a:=16389611520) (b:=16402022400) (c:=16407674880) (u:=527440) (v:=240607) (w:=768047) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 16407674880+475401 ≤ Nat.count Nat.Prime 16418856960 :=
  join_positive_delta (a:=16407674880) (b:=16413204480) (c:=16418856960) (u:=235069) (v:=240332) (w:=475401) b3008_3072 b3072_3136 (by decide)
theorem b3008_3200 : Nat.count Nat.Prime 16407674880+719551 ≤ Nat.count Nat.Prime 16424595504 :=
  join_positive_delta (a:=16407674880) (b:=16418856960) (c:=16424595504) (u:=475401) (v:=244150) (w:=719551) b3008_3136 b3136_3200 (by decide)
theorem b2816_3200 : Nat.count Nat.Prime 16389611520+1487598 ≤ Nat.count Nat.Prime 16424595504 :=
  join_positive_delta (a:=16389611520) (b:=16407674880) (c:=16424595504) (u:=768047) (v:=719551) (w:=1487598) b2816_3008 b3008_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 16424595504+502979 ≤ Nat.count Nat.Prime 16436428800 :=
  join_positive_delta (a:=16424595504) (b:=16430530560) (c:=16436428800) (u:=251908) (v:=251071) (w:=502979) b3200_3264 b3264_3328 (by decide)
theorem b3200_3392 : Nat.count Nat.Prime 16424595504+748620 ≤ Nat.count Nat.Prime 16442203190 :=
  join_positive_delta (a:=16424595504) (b:=16436428800) (c:=16442203190) (u:=502979) (v:=245641) (w:=748620) b3200_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 16442203190+496671 ≤ Nat.count Nat.Prime 16453877760 :=
  join_positive_delta (a:=16442203190) (b:=16448102400) (c:=16453877760) (u:=250926) (v:=245745) (w:=496671) b3392_3456 b3456_3520 (by decide)
theorem b3200_3520 : Nat.count Nat.Prime 16424595504+1245291 ≤ Nat.count Nat.Prime 16453877760 :=
  join_positive_delta (a:=16424595504) (b:=16442203190) (c:=16453877760) (u:=748620) (v:=496671) (w:=1245291) b3200_3392 b3392_3520 (by decide)
theorem b2816_3520 : Nat.count Nat.Prime 16389611520+2732889 ≤ Nat.count Nat.Prime 16453877760 :=
  join_positive_delta (a:=16389611520) (b:=16424595504) (c:=16453877760) (u:=1487598) (v:=1245291) (w:=2732889) b2816_3200 b3200_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 16453877760+518613 ≤ Nat.count Nat.Prime 16466082341 :=
  join_positive_delta (a:=16453877760) (b:=16460021760) (c:=16466082341) (u:=260941) (v:=257672) (w:=518613) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 16453877760+757258 ≤ Nat.count Nat.Prime 16471695360 :=
  join_positive_delta (a:=16453877760) (b:=16466082341) (c:=16471695360) (u:=518613) (v:=238645) (w:=757258) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 16471695360+485136 ≤ Nat.count Nat.Prime 16483123200 :=
  join_positive_delta (a:=16471695360) (b:=16477102080) (c:=16483123200) (u:=229732) (v:=255404) (w:=485136) b3712_3776 b3776_3840 (by decide)
theorem b3712_3904 : Nat.count Nat.Prime 16471695360+730769 ≤ Nat.count Nat.Prime 16488898560 :=
  join_positive_delta (a:=16471695360) (b:=16483123200) (c:=16488898560) (u:=485136) (v:=245633) (w:=730769) b3712_3840 b3840_3904 (by decide)
theorem b3520_3904 : Nat.count Nat.Prime 16453877760+1488027 ≤ Nat.count Nat.Prime 16488898560 :=
  join_positive_delta (a:=16453877760) (b:=16471695360) (c:=16488898560) (u:=757258) (v:=730769) (w:=1488027) b3520_3712 b3712_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 16488898560+508791 ≤ Nat.count Nat.Prime 16500860520 :=
  join_positive_delta (a:=16488898560) (b:=16495042560) (c:=16500860520) (u:=261482) (v:=247309) (w:=508791) b3904_3968 b3968_4032 (by decide)
theorem b3904_4096 : Nat.count Nat.Prime 16488898560+752291 ≤ Nat.count Nat.Prime 16506593280 :=
  join_positive_delta (a:=16488898560) (b:=16500860520) (c:=16506593280) (u:=508791) (v:=243500) (w:=752291) b3904_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 16506593280+511489 ≤ Nat.count Nat.Prime 16518635520 :=
  join_positive_delta (a:=16506593280) (b:=16512737280) (c:=16518635520) (u:=261085) (v:=250404) (w:=511489) b4096_4160 b4160_4224 (by decide)
theorem b3904_4224 : Nat.count Nat.Prime 16488898560+1263780 ≤ Nat.count Nat.Prime 16518635520 :=
  join_positive_delta (a:=16488898560) (b:=16506593280) (c:=16518635520) (u:=752291) (v:=511489) (w:=1263780) b3904_4096 b4096_4224 (by decide)
theorem b3520_4224 : Nat.count Nat.Prime 16453877760+2751807 ≤ Nat.count Nat.Prime 16518635520 :=
  join_positive_delta (a:=16453877760) (b:=16488898560) (c:=16518635520) (u:=1488027) (v:=1263780) (w:=2751807) b3520_3904 b3904_4224 (by decide)
theorem b2816_4224 : Nat.count Nat.Prime 16389611520+5484696 ≤ Nat.count Nat.Prime 16518635520 :=
  join_positive_delta (a:=16389611520) (b:=16453877760) (c:=16518635520) (u:=2732889) (v:=2751807) (w:=5484696) b2816_3520 b3520_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 16518635520+501441 ≤ Nat.count Nat.Prime 16530432000 :=
  join_positive_delta (a:=16518635520) (b:=16524410880) (c:=16530432000) (u:=245415) (v:=256026) (w:=501441) b4224_4288 b4288_4352 (by decide)
theorem b4224_4416 : Nat.count Nat.Prime 16518635520+746763 ≤ Nat.count Nat.Prime 16536207360 :=
  join_positive_delta (a:=16518635520) (b:=16530432000) (c:=16536207360) (u:=501441) (v:=245322) (w:=746763) b4224_4352 b4352_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 16536207360+491342 ≤ Nat.count Nat.Prime 16547758080 :=
  join_positive_delta (a:=16536207360) (b:=16541859840) (c:=16547758080) (u:=240519) (v:=250823) (w:=491342) b4416_4480 b4480_4544 (by decide)
theorem b4416_4608 : Nat.count Nat.Prime 16536207360+769061 ≤ Nat.count Nat.Prime 16554290624 :=
  join_positive_delta (a:=16536207360) (b:=16547758080) (c:=16554290624) (u:=491342) (v:=277719) (w:=769061) b4416_4544 b4544_4608 (by decide)
theorem b4224_4608 : Nat.count Nat.Prime 16518635520+1515824 ≤ Nat.count Nat.Prime 16554290624 :=
  join_positive_delta (a:=16518635520) (b:=16536207360) (c:=16554290624) (u:=746763) (v:=769061) (w:=1515824) b4224_4416 b4416_4608 (by decide)
theorem b4608_4736 : Nat.count Nat.Prime 16554290624+464481 ≤ Nat.count Nat.Prime 16565207040 :=
  join_positive_delta (a:=16554290624) (b:=16559554560) (c:=16565207040) (u:=223672) (v:=240809) (w:=464481) b4608_4672 b4672_4736 (by decide)
theorem b4608_4800 : Nat.count Nat.Prime 16554290624+714742 ≤ Nat.count Nat.Prime 16571105280 :=
  join_positive_delta (a:=16554290624) (b:=16565207040) (c:=16571105280) (u:=464481) (v:=250261) (w:=714742) b4608_4736 b4736_4800 (by decide)
theorem b4800_4928 : Nat.count Nat.Prime 16571105280+524677 ≤ Nat.count Nat.Prime 16583445410 :=
  join_positive_delta (a:=16571105280) (b:=16577507307) (c:=16583445410) (u:=272462) (v:=252215) (w:=524677) b4800_4864 b4864_4928 (by decide)
theorem b4608_4928 : Nat.count Nat.Prime 16554290624+1239419 ≤ Nat.count Nat.Prime 16583445410 :=
  join_positive_delta (a:=16554290624) (b:=16571105280) (c:=16583445410) (u:=714742) (v:=524677) (w:=1239419) b4608_4800 b4800_4928 (by decide)
theorem b4224_4928 : Nat.count Nat.Prime 16518635520+2755243 ≤ Nat.count Nat.Prime 16583445410 :=
  join_positive_delta (a:=16518635520) (b:=16554290624) (c:=16583445410) (u:=1515824) (v:=1239419) (w:=2755243) b4224_4608 b4608_4928 (by decide)
theorem b4928_5056 : Nat.count Nat.Prime 16583445410+488155 ≤ Nat.count Nat.Prime 16594944000 :=
  join_positive_delta (a:=16583445410) (b:=16589291520) (c:=16594944000) (u:=248060) (v:=240095) (w:=488155) b4928_4992 b4992_5056 (by decide)
theorem b4928_5120 : Nat.count Nat.Prime 16583445410+741095 ≤ Nat.count Nat.Prime 16600899437 :=
  join_positive_delta (a:=16583445410) (b:=16594944000) (c:=16600899437) (u:=488155) (v:=252940) (w:=741095) b4928_5056 b5056_5120 (by decide)
theorem b5120_5248 : Nat.count Nat.Prime 16600899437+483359 ≤ Nat.count Nat.Prime 16612270080 :=
  join_positive_delta (a:=16600899437) (b:=16606494720) (c:=16612270080) (u:=237936) (v:=245423) (w:=483359) b5120_5184 b5184_5248 (by decide)
theorem b4928_5248 : Nat.count Nat.Prime 16583445410+1224454 ≤ Nat.count Nat.Prime 16612270080 :=
  join_positive_delta (a:=16583445410) (b:=16600899437) (c:=16612270080) (u:=741095) (v:=483359) (w:=1224454) b4928_5120 b5120_5248 (by decide)
theorem b5248_5376 : Nat.count Nat.Prime 16612270080+506328 ≤ Nat.count Nat.Prime 16624189440 :=
  join_positive_delta (a:=16612270080) (b:=16617948382) (c:=16624189440) (u:=241352) (v:=264976) (w:=506328) b5248_5312 b5312_5376 (by decide)
theorem b5248_5440 : Nat.count Nat.Prime 16612270080+767736 ≤ Nat.count Nat.Prime 16630333440 :=
  join_positive_delta (a:=16612270080) (b:=16624189440) (c:=16630333440) (u:=506328) (v:=261408) (w:=767736) b5248_5376 b5376_5440 (by decide)
theorem b5440_5515 : Nat.count Nat.Prime 16630333440+286958 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16630333440) (b:=16636108800) (c:=16637091840) (u:=245175) (v:=41783) (w:=286958) b5440_5504 b5504_5515 (by decide)
theorem b5248_5515 : Nat.count Nat.Prime 16612270080+1054694 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16612270080) (b:=16630333440) (c:=16637091840) (u:=767736) (v:=286958) (w:=1054694) b5248_5440 b5440_5515 (by decide)
theorem b4928_5515 : Nat.count Nat.Prime 16583445410+2279148 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16583445410) (b:=16612270080) (c:=16637091840) (u:=1224454) (v:=1054694) (w:=2279148) b4928_5248 b5248_5515 (by decide)
theorem b4224_5515 : Nat.count Nat.Prime 16518635520+5034391 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16518635520) (b:=16583445410) (c:=16637091840) (u:=2755243) (v:=2279148) (w:=5034391) b4224_4928 b4928_5515 (by decide)
theorem b2816_5515 : Nat.count Nat.Prime 16389611520+10519087 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16389611520) (b:=16518635520) (c:=16637091840) (u:=5484696) (v:=5034391) (w:=10519087) b2816_4224 b4224_5515 (by decide)
theorem b0_5515 : Nat.count Nat.Prime 16133775360+21398581 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16133775360) (b:=16389611520) (c:=16637091840) (u:=10879494) (v:=10519087) (w:=21398581) b0_2816 b2816_5515 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16133775360=718492777 := h0
theorem c5515 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16637091840=739891358 := h1
theorem c2816 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16389611520=729372271 :=
  positive_midpoint (a:=16133775360) (b:=16389611520) (c:=16637091840) (lo:=718492777) (mid:=729372271) (hi:=739891358) (u:=10879494) (v:=10519087) b0_2816 b2816_5515 (c0 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16261201920=723912739 :=
  positive_midpoint (a:=16133775360) (b:=16261201920) (c:=16389611520) (lo:=718492777) (mid:=723912739) (hi:=729372271) (u:=5419962) (v:=5459532) b0_1408 b1408_2816 (c0 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16198410240=721242345 :=
  positive_midpoint (a:=16133775360) (b:=16198410240) (c:=16261201920) (lo:=718492777) (mid:=721242345) (hi:=723912739) (u:=2749568) (v:=2670394) b0_704 b704_1408 (c0 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16169287680=720003384 :=
  positive_midpoint (a:=16133775360) (b:=16169287680) (c:=16198410240) (lo:=718492777) (mid:=720003384) (hi:=721242345) (u:=1510607) (v:=1238961) b0_384 b384_704 (c0 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151461950=719244681 :=
  positive_midpoint (a:=16133775360) (b:=16151461950) (c:=16169287680) (lo:=718492777) (mid:=719244681) (hi:=720003384) (u:=751904) (v:=758703) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145620582=718996065 :=
  positive_midpoint (a:=16133775360) (b:=16145620582) (c:=16151461950) (lo:=718492777) (mid:=718996065) (hi:=719244681) (u:=503288) (v:=248616) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139366659=718730513 :=
  positive_midpoint (a:=16133775360) (b:=16139366659) (c:=16145620582) (lo:=718492777) (mid:=718730513) (hi:=718996065) (u:=237736) (v:=265552) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16163389440=719752339 :=
  positive_midpoint (a:=16151461950) (b:=16163389440) (c:=16169287680) (lo:=719244681) (mid:=719752339) (hi:=720003384) (u:=507658) (v:=251045) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16157122560=719485522 :=
  positive_midpoint (a:=16151461950) (b:=16157122560) (c:=16163389440) (lo:=719244681) (mid:=719485522) (hi:=719752339) (u:=240841) (v:=266817) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16187070740=720759896 :=
  positive_midpoint (a:=16169287680) (b:=16187070740) (c:=16198410240) (lo:=720003384) (mid:=720759896) (hi:=721242345) (u:=756512) (v:=482449) b384_576 b576_704 (c384 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16181084160=720505308 :=
  positive_midpoint (a:=16169287680) (b:=16181084160) (c:=16187070740) (lo:=720003384) (mid:=720505308) (hi:=720759896) (u:=501924) (v:=254588) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16174817280=720238910 :=
  positive_midpoint (a:=16169287680) (b:=16174817280) (c:=16181084160) (lo:=720003384) (mid:=720238910) (hi:=720505308) (u:=235526) (v:=266398) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16192634880=720996944 :=
  positive_midpoint (a:=16187070740) (b:=16192634880) (c:=16198410240) (lo:=720759896) (mid:=720996944) (hi:=721242345) (u:=237048) (v:=245401) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16231948045=722668501 :=
  positive_midpoint (a:=16198410240) (b:=16231948045) (c:=16261201920) (lo:=721242345) (mid:=722668501) (hi:=723912739) (u:=1426156) (v:=1244238) b704_1088 b1088_1408 (c704 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16215121920=721952918 :=
  positive_midpoint (a:=16198410240) (b:=16215121920) (c:=16231948045) (lo:=721242345) (mid:=721952918) (hi:=722668501) (u:=710573) (v:=715583) b704_896 b896_1088 (c704 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16209592320=721717885 :=
  positive_midpoint (a:=16198410240) (b:=16209592320) (c:=16215121920) (lo:=721242345) (mid:=721717885) (hi:=721952918) (u:=475540) (v:=235033) b704_832 b832_896 (c704 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16204015031=721480703 :=
  positive_midpoint (a:=16198410240) (b:=16204015031) (c:=16209592320) (lo:=721242345) (mid:=721480703) (hi:=721717885) (u:=238358) (v:=237182) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16226549760=722438986 :=
  positive_midpoint (a:=16215121920) (b:=16226549760) (c:=16231948045) (lo:=721952918) (mid:=722438986) (hi:=722668501) (u:=486068) (v:=229515) b896_1024 b1024_1088 (c896 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16220897280=722198444 :=
  positive_midpoint (a:=16215121920) (b:=16220897280) (c:=16226549760) (lo:=721952918) (mid:=722198444) (hi:=722438986) (u:=245526) (v:=240542) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16249282560=723405884 :=
  positive_midpoint (a:=16231948045) (b:=16249282560) (c:=16261201920) (lo:=722668501) (mid:=723405884) (hi:=723912739) (u:=737383) (v:=506855) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16243707594=723168580 :=
  positive_midpoint (a:=16231948045) (b:=16243707594) (c:=16249282560) (lo:=722668501) (mid:=723168580) (hi:=723405884) (u:=500079) (v:=237304) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16238168465=722933625 :=
  positive_midpoint (a:=16231948045) (b:=16238168465) (c:=16243707594) (lo:=722668501) (mid:=722933625) (hi:=723168580) (u:=265124) (v:=234955) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16255180800=723656993 :=
  positive_midpoint (a:=16249282560) (b:=16255180800) (c:=16261201920) (lo:=723405884) (mid:=723656993) (hi:=723912739) (u:=251109) (v:=255746) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16325468160=726645662 :=
  positive_midpoint (a:=16261201920) (b:=16325468160) (c:=16389611520) (lo:=723912739) (mid:=726645662) (hi:=729372271) (u:=2732923) (v:=2726609) b1408_2112 b2112_2816 (c1408 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16296591360=725417973 :=
  positive_midpoint (a:=16261201920) (b:=16296591360) (c:=16325468160) (lo:=723912739) (mid:=725417973) (hi:=726645662) (u:=1505234) (v:=1227689) b1408_1792 b1792_2112 (c1408 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16278876693=724664404 :=
  positive_midpoint (a:=16261201920) (b:=16278876693) (c:=16296591360) (lo:=723912739) (mid:=724664404) (hi:=725417973) (u:=751665) (v:=753569) b1408_1600 b1600_1792 (c1408 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16272572092=724396246 :=
  positive_midpoint (a:=16261201920) (b:=16272572092) (c:=16278876693) (lo:=723912739) (mid:=724396246) (hi:=724664404) (u:=483507) (v:=268158) b1408_1536 b1536_1600 (c1408 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16267100160=724163341 :=
  positive_midpoint (a:=16261201920) (b:=16267100160) (c:=16272572092) (lo:=723912739) (mid:=724163341) (hi:=724396246) (u:=250602) (v:=232905) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16290816000=725172125 :=
  positive_midpoint (a:=16278876693) (b:=16290816000) (c:=16296591360) (lo:=724664404) (mid:=725172125) (hi:=725417973) (u:=507721) (v:=245848) b1600_1728 b1728_1792 (c1600 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16284761860=724914691 :=
  positive_midpoint (a:=16278876693) (b:=16284761860) (c:=16290816000) (lo:=724664404) (mid:=724914691) (hi:=725172125) (u:=250287) (v:=257434) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16313825805=726150911 :=
  positive_midpoint (a:=16296591360) (b:=16313825805) (c:=16325468160) (lo:=725417973) (mid:=726150911) (hi:=726645662) (u:=732938) (v:=494751) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16307896320=725898972 :=
  positive_midpoint (a:=16296591360) (b:=16307896320) (c:=16313825805) (lo:=725417973) (mid:=725898972) (hi:=726150911) (u:=480999) (v:=251939) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16302017701=725648973 :=
  positive_midpoint (a:=16296591360) (b:=16302017701) (c:=16307896320) (lo:=725417973) (mid:=725648973) (hi:=725898972) (u:=231000) (v:=249999) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319523209=726393376 :=
  positive_midpoint (a:=16313825805) (b:=16319523209) (c:=16325468160) (lo:=726150911) (mid:=726393376) (hi:=726645662) (u:=242465) (v:=252286) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16360734720=728145246 :=
  positive_midpoint (a:=16325468160) (b:=16360734720) (c:=16389611520) (lo:=726645662) (mid:=728145246) (hi:=729372271) (u:=1499584) (v:=1227025) b2112_2496 b2496_2816 (c2112 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16342548480=727372112 :=
  positive_midpoint (a:=16325468160) (b:=16342548480) (c:=16360734720) (lo:=726645662) (mid:=727372112) (hi:=728145246) (u:=726450) (v:=773134) b2112_2304 b2304_2496 (c2112 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16337264640=727147497 :=
  positive_midpoint (a:=16325468160) (b:=16337264640) (c:=16342548480) (lo:=726645662) (mid:=727147497) (hi:=727372112) (u:=501835) (v:=224615) b2112_2240 b2240_2304 (c2112 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16331489280=726901680 :=
  positive_midpoint (a:=16325468160) (b:=16331489280) (c:=16337264640) (lo:=726645662) (mid:=726901680) (hi:=727147497) (u:=256018) (v:=245817) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16354486772=727879734 :=
  positive_midpoint (a:=16342548480) (b:=16354486772) (c:=16360734720) (lo:=727372112) (mid:=727879734) (hi:=728145246) (u:=507622) (v:=265512) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16348658021=727631428 :=
  positive_midpoint (a:=16342548480) (b:=16348658021) (c:=16354486772) (lo:=727372112) (mid:=727631428) (hi:=727879734) (u:=259316) (v:=248306) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16377815040=728871318 :=
  positive_midpoint (a:=16360734720) (b:=16377815040) (c:=16389611520) (lo:=728145246) (mid:=728871318) (hi:=729372271) (u:=726072) (v:=500953) b2496_2688 b2688_2816 (c2496 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16372162560=728631459 :=
  positive_midpoint (a:=16360734720) (b:=16372162560) (c:=16377815040) (lo:=728145246) (mid:=728631459) (hi:=728871318) (u:=486213) (v:=239859) b2496_2624 b2624_2688 (c2496 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16366632960=728396080 :=
  positive_midpoint (a:=16360734720) (b:=16366632960) (c:=16372162560) (lo:=728145246) (mid:=728396080) (hi:=728631459) (u:=250834) (v:=235379) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16383713280=729121590 :=
  positive_midpoint (a:=16377815040) (b:=16383713280) (c:=16389611520) (lo:=728871318) (mid:=729121590) (hi:=729372271) (u:=250272) (v:=250681) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16518635520=734856967 :=
  positive_midpoint (a:=16389611520) (b:=16518635520) (c:=16637091840) (lo:=729372271) (mid:=734856967) (hi:=739891358) (u:=5484696) (v:=5034391) b2816_4224 b4224_5515 (c2816 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16453877760=732105160 :=
  positive_midpoint (a:=16389611520) (b:=16453877760) (c:=16518635520) (lo:=729372271) (mid:=732105160) (hi:=734856967) (u:=2732889) (v:=2751807) b2816_3520 b3520_4224 (c2816 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16424595504=730859869 :=
  positive_midpoint (a:=16389611520) (b:=16424595504) (c:=16453877760) (lo:=729372271) (mid:=730859869) (hi:=732105160) (u:=1487598) (v:=1245291) b2816_3200 b3200_3520 (c2816 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16407674880=730140318 :=
  positive_midpoint (a:=16389611520) (b:=16407674880) (c:=16424595504) (lo:=729372271) (mid:=730140318) (hi:=730859869) (u:=768047) (v:=719551) b2816_3008 b3008_3200 (c2816 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16402022400=729899711 :=
  positive_midpoint (a:=16389611520) (b:=16402022400) (c:=16407674880) (lo:=729372271) (mid:=729899711) (hi:=730140318) (u:=527440) (v:=240607) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16395942333=729641499 :=
  positive_midpoint (a:=16389611520) (b:=16395942333) (c:=16402022400) (lo:=729372271) (mid:=729641499) (hi:=729899711) (u:=269228) (v:=258212) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16418856960=730615719 :=
  positive_midpoint (a:=16407674880) (b:=16418856960) (c:=16424595504) (lo:=730140318) (mid:=730615719) (hi:=730859869) (u:=475401) (v:=244150) b3008_3136 b3136_3200 (c3008 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16413204480=730375387 :=
  positive_midpoint (a:=16407674880) (b:=16413204480) (c:=16418856960) (lo:=730140318) (mid:=730375387) (hi:=730615719) (u:=235069) (v:=240332) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16442203190=731608489 :=
  positive_midpoint (a:=16424595504) (b:=16442203190) (c:=16453877760) (lo:=730859869) (mid:=731608489) (hi:=732105160) (u:=748620) (v:=496671) b3200_3392 b3392_3520 (c3200 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16436428800=731362848 :=
  positive_midpoint (a:=16424595504) (b:=16436428800) (c:=16442203190) (lo:=730859869) (mid:=731362848) (hi:=731608489) (u:=502979) (v:=245641) b3200_3328 b3328_3392 (c3200 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16430530560=731111777 :=
  positive_midpoint (a:=16424595504) (b:=16430530560) (c:=16436428800) (lo:=730859869) (mid:=731111777) (hi:=731362848) (u:=251908) (v:=251071) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16448102400=731859415 :=
  positive_midpoint (a:=16442203190) (b:=16448102400) (c:=16453877760) (lo:=731608489) (mid:=731859415) (hi:=732105160) (u:=250926) (v:=245745) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16488898560=733593187 :=
  positive_midpoint (a:=16453877760) (b:=16488898560) (c:=16518635520) (lo:=732105160) (mid:=733593187) (hi:=734856967) (u:=1488027) (v:=1263780) b3520_3904 b3904_4224 (c3520 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16471695360=732862418 :=
  positive_midpoint (a:=16453877760) (b:=16471695360) (c:=16488898560) (lo:=732105160) (mid:=732862418) (hi:=733593187) (u:=757258) (v:=730769) b3520_3712 b3712_3904 (c3520 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16466082341=732623773 :=
  positive_midpoint (a:=16453877760) (b:=16466082341) (c:=16471695360) (lo:=732105160) (mid:=732623773) (hi:=732862418) (u:=518613) (v:=238645) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16460021760=732366101 :=
  positive_midpoint (a:=16453877760) (b:=16460021760) (c:=16466082341) (lo:=732105160) (mid:=732366101) (hi:=732623773) (u:=260941) (v:=257672) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16483123200=733347554 :=
  positive_midpoint (a:=16471695360) (b:=16483123200) (c:=16488898560) (lo:=732862418) (mid:=733347554) (hi:=733593187) (u:=485136) (v:=245633) b3712_3840 b3840_3904 (c3712 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16477102080=733092150 :=
  positive_midpoint (a:=16471695360) (b:=16477102080) (c:=16483123200) (lo:=732862418) (mid:=733092150) (hi:=733347554) (u:=229732) (v:=255404) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16506593280=734345478 :=
  positive_midpoint (a:=16488898560) (b:=16506593280) (c:=16518635520) (lo:=733593187) (mid:=734345478) (hi:=734856967) (u:=752291) (v:=511489) b3904_4096 b4096_4224 (c3904 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16500860520=734101978 :=
  positive_midpoint (a:=16488898560) (b:=16500860520) (c:=16506593280) (lo:=733593187) (mid:=734101978) (hi:=734345478) (u:=508791) (v:=243500) b3904_4032 b4032_4096 (c3904 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16495042560=733854669 :=
  positive_midpoint (a:=16488898560) (b:=16495042560) (c:=16500860520) (lo:=733593187) (mid:=733854669) (hi:=734101978) (u:=261482) (v:=247309) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512737280=734606563 :=
  positive_midpoint (a:=16506593280) (b:=16512737280) (c:=16518635520) (lo:=734345478) (mid:=734606563) (hi:=734856967) (u:=261085) (v:=250404) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16583445410=737612210 :=
  positive_midpoint (a:=16518635520) (b:=16583445410) (c:=16637091840) (lo:=734856967) (mid:=737612210) (hi:=739891358) (u:=2755243) (v:=2279148) b4224_4928 b4928_5515 (c4224 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16554290624=736372791 :=
  positive_midpoint (a:=16518635520) (b:=16554290624) (c:=16583445410) (lo:=734856967) (mid:=736372791) (hi:=737612210) (u:=1515824) (v:=1239419) b4224_4608 b4608_4928 (c4224 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16536207360=735603730 :=
  positive_midpoint (a:=16518635520) (b:=16536207360) (c:=16554290624) (lo:=734856967) (mid:=735603730) (hi:=736372791) (u:=746763) (v:=769061) b4224_4416 b4416_4608 (c4224 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16530432000=735358408 :=
  positive_midpoint (a:=16518635520) (b:=16530432000) (c:=16536207360) (lo:=734856967) (mid:=735358408) (hi:=735603730) (u:=501441) (v:=245322) b4224_4352 b4352_4416 (c4224 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16524410880=735102382 :=
  positive_midpoint (a:=16518635520) (b:=16524410880) (c:=16530432000) (lo:=734856967) (mid:=735102382) (hi:=735358408) (u:=245415) (v:=256026) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16547758080=736095072 :=
  positive_midpoint (a:=16536207360) (b:=16547758080) (c:=16554290624) (lo:=735603730) (mid:=736095072) (hi:=736372791) (u:=491342) (v:=277719) b4416_4544 b4544_4608 (c4416 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16541859840=735844249 :=
  positive_midpoint (a:=16536207360) (b:=16541859840) (c:=16547758080) (lo:=735603730) (mid:=735844249) (hi:=736095072) (u:=240519) (v:=250823) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16571105280=737087533 :=
  positive_midpoint (a:=16554290624) (b:=16571105280) (c:=16583445410) (lo:=736372791) (mid:=737087533) (hi:=737612210) (u:=714742) (v:=524677) b4608_4800 b4800_4928 (c4608 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16565207040=736837272 :=
  positive_midpoint (a:=16554290624) (b:=16565207040) (c:=16571105280) (lo:=736372791) (mid:=736837272) (hi:=737087533) (u:=464481) (v:=250261) b4608_4736 b4736_4800 (c4608 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16559554560=736596463 :=
  positive_midpoint (a:=16554290624) (b:=16559554560) (c:=16565207040) (lo:=736372791) (mid:=736596463) (hi:=736837272) (u:=223672) (v:=240809) b4608_4672 b4672_4736 (c4608 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16577507307=737359995 :=
  positive_midpoint (a:=16571105280) (b:=16577507307) (c:=16583445410) (lo:=737087533) (mid:=737359995) (hi:=737612210) (u:=272462) (v:=252215) b4800_4864 b4864_4928 (c4800 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c5248 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16612270080=738836664 :=
  positive_midpoint (a:=16583445410) (b:=16612270080) (c:=16637091840) (lo:=737612210) (mid:=738836664) (hi:=739891358) (u:=1224454) (v:=1054694) b4928_5248 b5248_5515 (c4928 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16600899437=738353305 :=
  positive_midpoint (a:=16583445410) (b:=16600899437) (c:=16612270080) (lo:=737612210) (mid:=738353305) (hi:=738836664) (u:=741095) (v:=483359) b4928_5120 b5120_5248 (c4928 h0 h1) (c5248 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16594944000=738100365 :=
  positive_midpoint (a:=16583445410) (b:=16594944000) (c:=16600899437) (lo:=737612210) (mid:=738100365) (hi:=738353305) (u:=488155) (v:=252940) b4928_5056 b5056_5120 (c4928 h0 h1) (c5120 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16589291520=737860270 :=
  positive_midpoint (a:=16583445410) (b:=16589291520) (c:=16594944000) (lo:=737612210) (mid:=737860270) (hi:=738100365) (u:=248060) (v:=240095) b4928_4992 b4992_5056 (c4928 h0 h1) (c5056 h0 h1) (by decide) (by decide)
theorem c5184 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16606494720=738591241 :=
  positive_midpoint (a:=16600899437) (b:=16606494720) (c:=16612270080) (lo:=738353305) (mid:=738591241) (hi:=738836664) (u:=237936) (v:=245423) b5120_5184 b5184_5248 (c5120 h0 h1) (c5248 h0 h1) (by decide) (by decide)
theorem c5440 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16630333440=739604400 :=
  positive_midpoint (a:=16612270080) (b:=16630333440) (c:=16637091840) (lo:=738836664) (mid:=739604400) (hi:=739891358) (u:=767736) (v:=286958) b5248_5440 b5440_5515 (c5248 h0 h1) (c5515 h0 h1) (by decide) (by decide)
theorem c5376 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16624189440=739342992 :=
  positive_midpoint (a:=16612270080) (b:=16624189440) (c:=16630333440) (lo:=738836664) (mid:=739342992) (hi:=739604400) (u:=506328) (v:=261408) b5248_5376 b5376_5440 (c5248 h0 h1) (c5440 h0 h1) (by decide) (by decide)
theorem c5312 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16617948382=739078016 :=
  positive_midpoint (a:=16612270080) (b:=16617948382) (c:=16624189440) (lo:=738836664) (mid:=739078016) (hi:=739342992) (u:=241352) (v:=264976) b5248_5312 b5312_5376 (c5248 h0 h1) (c5376 h0 h1) (by decide) (by decide)
theorem c5504 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16636108800=739849575 :=
  positive_midpoint (a:=16630333440) (b:=16636108800) (c:=16637091840) (lo:=739604400) (mid:=739849575) (hi:=739891358) (u:=245175) (v:=41783) b5440_5504 b5504_5515 (c5440 h0 h1) (c5515 h0 h1) (by decide) (by decide)
end ConfirmedCensus16133775360To16637091840
