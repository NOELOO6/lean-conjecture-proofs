module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus44822814720To45326131200Bounds0
import ConfirmedCensus44822814720To45326131200Bounds1
import ConfirmedCensus44822814720To45326131200Bounds10
import ConfirmedCensus44822814720To45326131200Bounds11
import ConfirmedCensus44822814720To45326131200Bounds12
import ConfirmedCensus44822814720To45326131200Bounds13
import ConfirmedCensus44822814720To45326131200Bounds14
import ConfirmedCensus44822814720To45326131200Bounds15
import ConfirmedCensus44822814720To45326131200Bounds16
import ConfirmedCensus44822814720To45326131200Bounds17
import ConfirmedCensus44822814720To45326131200Bounds18
import ConfirmedCensus44822814720To45326131200Bounds19
import ConfirmedCensus44822814720To45326131200Bounds2
import ConfirmedCensus44822814720To45326131200Bounds20
import ConfirmedCensus44822814720To45326131200Bounds21
import ConfirmedCensus44822814720To45326131200Bounds22
import ConfirmedCensus44822814720To45326131200Bounds23
import ConfirmedCensus44822814720To45326131200Bounds24
import ConfirmedCensus44822814720To45326131200Bounds25
import ConfirmedCensus44822814720To45326131200Bounds26
import ConfirmedCensus44822814720To45326131200Bounds27
import ConfirmedCensus44822814720To45326131200Bounds28
import ConfirmedCensus44822814720To45326131200Bounds29
import ConfirmedCensus44822814720To45326131200Bounds3
import ConfirmedCensus44822814720To45326131200Bounds30
import ConfirmedCensus44822814720To45326131200Bounds31
import ConfirmedCensus44822814720To45326131200Bounds32
import ConfirmedCensus44822814720To45326131200Bounds33
import ConfirmedCensus44822814720To45326131200Bounds34
import ConfirmedCensus44822814720To45326131200Bounds35
import ConfirmedCensus44822814720To45326131200Bounds36
import ConfirmedCensus44822814720To45326131200Bounds37
import ConfirmedCensus44822814720To45326131200Bounds38
import ConfirmedCensus44822814720To45326131200Bounds39
import ConfirmedCensus44822814720To45326131200Bounds4
import ConfirmedCensus44822814720To45326131200Bounds40
import ConfirmedCensus44822814720To45326131200Bounds41
import ConfirmedCensus44822814720To45326131200Bounds42
import ConfirmedCensus44822814720To45326131200Bounds43
import ConfirmedCensus44822814720To45326131200Bounds44
import ConfirmedCensus44822814720To45326131200Bounds45
import ConfirmedCensus44822814720To45326131200Bounds46
import ConfirmedCensus44822814720To45326131200Bounds47
import ConfirmedCensus44822814720To45326131200Bounds48
import ConfirmedCensus44822814720To45326131200Bounds49
import ConfirmedCensus44822814720To45326131200Bounds5
import ConfirmedCensus44822814720To45326131200Bounds50
import ConfirmedCensus44822814720To45326131200Bounds51
import ConfirmedCensus44822814720To45326131200Bounds52
import ConfirmedCensus44822814720To45326131200Bounds53
import ConfirmedCensus44822814720To45326131200Bounds54
import ConfirmedCensus44822814720To45326131200Bounds55
import ConfirmedCensus44822814720To45326131200Bounds56
import ConfirmedCensus44822814720To45326131200Bounds57
import ConfirmedCensus44822814720To45326131200Bounds58
import ConfirmedCensus44822814720To45326131200Bounds59
import ConfirmedCensus44822814720To45326131200Bounds6
import ConfirmedCensus44822814720To45326131200Bounds60
import ConfirmedCensus44822814720To45326131200Bounds61
import ConfirmedCensus44822814720To45326131200Bounds62
import ConfirmedCensus44822814720To45326131200Bounds63
import ConfirmedCensus44822814720To45326131200Bounds64
import ConfirmedCensus44822814720To45326131200Bounds65
import ConfirmedCensus44822814720To45326131200Bounds66
import ConfirmedCensus44822814720To45326131200Bounds67
import ConfirmedCensus44822814720To45326131200Bounds7
import ConfirmedCensus44822814720To45326131200Bounds8
import ConfirmedCensus44822814720To45326131200Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44822814720To45326131200
theorem b0_128 : Nat.count Nat.Prime 44822814720+605401 ≤ Nat.count Nat.Prime 44837683200 :=
  join_positive_delta (a:=44822814720) (b:=44830384242) (c:=44837683200) (u:=308648) (v:=296753) (w:=605401) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 44822814720+906320 ≤ Nat.count Nat.Prime 44845056000 :=
  join_positive_delta (a:=44822814720) (b:=44837683200) (c:=44845056000) (u:=605401) (v:=300919) (w:=906320) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 44845056000+601085 ≤ Nat.count Nat.Prime 44859801600 :=
  join_positive_delta (a:=44845056000) (b:=44852502546) (c:=44859801600) (u:=303474) (v:=297611) (w:=601085) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 44822814720+1507405 ≤ Nat.count Nat.Prime 44859801600 :=
  join_positive_delta (a:=44822814720) (b:=44845056000) (c:=44859801600) (u:=906320) (v:=601085) (w:=1507405) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 44859801600+616233 ≤ Nat.count Nat.Prime 44874915840 :=
  join_positive_delta (a:=44859801600) (b:=44867420160) (c:=44874915840) (u:=310969) (v:=305264) (w:=616233) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 44874915840+595518 ≤ Nat.count Nat.Prime 44889538560 :=
  join_positive_delta (a:=44874915840) (b:=44882411520) (c:=44889538560) (u:=305340) (v:=290178) (w:=595518) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 44859801600+1211751 ≤ Nat.count Nat.Prime 44889538560 :=
  join_positive_delta (a:=44859801600) (b:=44874915840) (c:=44889538560) (u:=616233) (v:=595518) (w:=1211751) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 44822814720+2719156 ≤ Nat.count Nat.Prime 44889538560 :=
  join_positive_delta (a:=44822814720) (b:=44859801600) (c:=44889538560) (u:=1507405) (v:=1211751) (w:=2719156) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 44889538560+626414 ≤ Nat.count Nat.Prime 44904898560 :=
  join_positive_delta (a:=44889538560) (b:=44897280000) (c:=44904898560) (u:=315622) (v:=310792) (w:=626414) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 44904898560+616031 ≤ Nat.count Nat.Prime 44920012800 :=
  join_positive_delta (a:=44904898560) (b:=44912517120) (c:=44920012800) (u:=310374) (v:=305657) (w:=616031) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 44889538560+1242445 ≤ Nat.count Nat.Prime 44920012800 :=
  join_positive_delta (a:=44889538560) (b:=44904898560) (c:=44920012800) (u:=626414) (v:=616031) (w:=1242445) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 44920012800+616424 ≤ Nat.count Nat.Prime 44935127040 :=
  join_positive_delta (a:=44920012800) (b:=44927508480) (c:=44935127040) (u:=305931) (v:=310493) (w:=616424) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 44935127040+616384 ≤ Nat.count Nat.Prime 44950241280 :=
  join_positive_delta (a:=44935127040) (b:=44942622720) (c:=44950241280) (u:=305635) (v:=310749) (w:=616384) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 44920012800+1232808 ≤ Nat.count Nat.Prime 44950241280 :=
  join_positive_delta (a:=44920012800) (b:=44935127040) (c:=44950241280) (u:=616424) (v:=616384) (w:=1232808) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 44889538560+2475253 ≤ Nat.count Nat.Prime 44950241280 :=
  join_positive_delta (a:=44889538560) (b:=44920012800) (c:=44950241280) (u:=1242445) (v:=1232808) (w:=2475253) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 44822814720+5194409 ≤ Nat.count Nat.Prime 44950241280 :=
  join_positive_delta (a:=44822814720) (b:=44889538560) (c:=44950241280) (u:=2719156) (v:=2475253) (w:=5194409) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 44950241280+621439 ≤ Nat.count Nat.Prime 44965478400 :=
  join_positive_delta (a:=44950241280) (b:=44957859840) (c:=44965478400) (u:=310721) (v:=310718) (w:=621439) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 44950241280+922583 ≤ Nat.count Nat.Prime 44972851200 :=
  join_positive_delta (a:=44950241280) (b:=44965478400) (c:=44972851200) (u:=621439) (v:=301144) (w:=922583) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 44972851200+595766 ≤ Nat.count Nat.Prime 44987473920 :=
  join_positive_delta (a:=44972851200) (b:=44980101120) (c:=44987473920) (u:=295575) (v:=300191) (w:=595766) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 44950241280+1518349 ≤ Nat.count Nat.Prime 44987473920 :=
  join_positive_delta (a:=44950241280) (b:=44972851200) (c:=44987473920) (u:=922583) (v:=595766) (w:=1518349) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 44987473920+630799 ≤ Nat.count Nat.Prime 45002956800 :=
  join_positive_delta (a:=44987473920) (b:=44995092480) (c:=45002956800) (u:=310325) (v:=320474) (w:=630799) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 45002956800+601182 ≤ Nat.count Nat.Prime 45017702400 :=
  join_positive_delta (a:=45002956800) (b:=45010452480) (c:=45017702400) (u:=305545) (v:=295637) (w:=601182) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 44987473920+1231981 ≤ Nat.count Nat.Prime 45017702400 :=
  join_positive_delta (a:=44987473920) (b:=45002956800) (c:=45017702400) (u:=630799) (v:=601182) (w:=1231981) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 44950241280+2750330 ≤ Nat.count Nat.Prime 45017702400 :=
  join_positive_delta (a:=44950241280) (b:=44987473920) (c:=45017702400) (u:=1518349) (v:=1231981) (w:=2750330) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 45017702400+611397 ≤ Nat.count Nat.Prime 45032693760 :=
  join_positive_delta (a:=45017702400) (b:=45025075200) (c:=45032693760) (u:=300794) (v:=310603) (w:=611397) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 45032693760+596298 ≤ Nat.count Nat.Prime 45047316480 :=
  join_positive_delta (a:=45032693760) (b:=45040066560) (c:=45047316480) (u:=300545) (v:=295753) (w:=596298) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 45017702400+1207695 ≤ Nat.count Nat.Prime 45047316480 :=
  join_positive_delta (a:=45017702400) (b:=45032693760) (c:=45047316480) (u:=611397) (v:=596298) (w:=1207695) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 45047316480+617095 ≤ Nat.count Nat.Prime 45062430720 :=
  join_positive_delta (a:=45047316480) (b:=45054812160) (c:=45062430720) (u:=305930) (v:=311165) (w:=617095) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 45062430720+621018 ≤ Nat.count Nat.Prime 45077667840 :=
  join_positive_delta (a:=45062430720) (b:=45070049280) (c:=45077667840) (u:=310528) (v:=310490) (w:=621018) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 45047316480+1238113 ≤ Nat.count Nat.Prime 45077667840 :=
  join_positive_delta (a:=45047316480) (b:=45062430720) (c:=45077667840) (u:=617095) (v:=621018) (w:=1238113) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 45017702400+2445808 ≤ Nat.count Nat.Prime 45077667840 :=
  join_positive_delta (a:=45017702400) (b:=45047316480) (c:=45077667840) (u:=1207695) (v:=1238113) (w:=2445808) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 44950241280+5196138 ≤ Nat.count Nat.Prime 45077667840 :=
  join_positive_delta (a:=44950241280) (b:=45017702400) (c:=45077667840) (u:=2750330) (v:=2445808) (w:=5196138) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 44822814720+10390547 ≤ Nat.count Nat.Prime 45077667840 :=
  join_positive_delta (a:=44822814720) (b:=44950241280) (c:=45077667840) (u:=5194409) (v:=5196138) (w:=10390547) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 45077667840+611253 ≤ Nat.count Nat.Prime 45092659200 :=
  join_positive_delta (a:=45077667840) (b:=45085040640) (c:=45092659200) (u:=300872) (v:=310381) (w:=611253) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 45077667840+916982 ≤ Nat.count Nat.Prime 45100154880 :=
  join_positive_delta (a:=45077667840) (b:=45092659200) (c:=45100154880) (u:=611253) (v:=305729) (w:=916982) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 45100154880+595689 ≤ Nat.count Nat.Prime 45114777600 :=
  join_positive_delta (a:=45100154880) (b:=45107404800) (c:=45114777600) (u:=295368) (v:=300321) (w:=595689) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 45077667840+1512671 ≤ Nat.count Nat.Prime 45114777600 :=
  join_positive_delta (a:=45077667840) (b:=45100154880) (c:=45114777600) (u:=916982) (v:=595689) (w:=1512671) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 45114777600+615830 ≤ Nat.count Nat.Prime 45129891840 :=
  join_positive_delta (a:=45114777600) (b:=45122273280) (c:=45129891840) (u:=305462) (v:=310368) (w:=615830) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 45129891840+611500 ≤ Nat.count Nat.Prime 45144892533 :=
  join_positive_delta (a:=45129891840) (b:=45137387520) (c:=45144892533) (u:=305439) (v:=306061) (w:=611500) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 45114777600+1227330 ≤ Nat.count Nat.Prime 45144892533 :=
  join_positive_delta (a:=45114777600) (b:=45129891840) (c:=45144892533) (u:=615830) (v:=611500) (w:=1227330) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 45077667840+2740001 ≤ Nat.count Nat.Prime 45144892533 :=
  join_positive_delta (a:=45077667840) (b:=45114777600) (c:=45144892533) (u:=1512671) (v:=1227330) (w:=2740001) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 45144892533+605851 ≤ Nat.count Nat.Prime 45159751680 :=
  join_positive_delta (a:=45144892533) (b:=45152378880) (c:=45159751680) (u:=304932) (v:=300919) (w:=605851) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 45159751680+615615 ≤ Nat.count Nat.Prime 45174865920 :=
  join_positive_delta (a:=45159751680) (b:=45167247360) (c:=45174865920) (u:=305411) (v:=310204) (w:=615615) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 45144892533+1221466 ≤ Nat.count Nat.Prime 45174865920 :=
  join_positive_delta (a:=45144892533) (b:=45159751680) (c:=45174865920) (u:=605851) (v:=615615) (w:=1221466) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 45174865920+621351 ≤ Nat.count Nat.Prime 45190103040 :=
  join_positive_delta (a:=45174865920) (b:=45182607360) (c:=45190103040) (u:=315723) (v:=305628) (w:=621351) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 45190103040+605755 ≤ Nat.count Nat.Prime 45204971520 :=
  join_positive_delta (a:=45190103040) (b:=45197598720) (c:=45204971520) (u:=305301) (v:=300454) (w:=605755) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 45174865920+1227106 ≤ Nat.count Nat.Prime 45204971520 :=
  join_positive_delta (a:=45174865920) (b:=45190103040) (c:=45204971520) (u:=621351) (v:=605755) (w:=1227106) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 45144892533+2448572 ≤ Nat.count Nat.Prime 45204971520 :=
  join_positive_delta (a:=45144892533) (b:=45174865920) (c:=45204971520) (u:=1221466) (v:=1227106) (w:=2448572) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 45077667840+5188573 ≤ Nat.count Nat.Prime 45204971520 :=
  join_positive_delta (a:=45077667840) (b:=45144892533) (c:=45204971520) (u:=2740001) (v:=2448572) (w:=5188573) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 45204971520+605866 ≤ Nat.count Nat.Prime 45219840000 :=
  join_positive_delta (a:=45204971520) (b:=45212344320) (c:=45219840000) (u:=300228) (v:=305638) (w:=605866) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 45204971520+926293 ≤ Nat.count Nat.Prime 45227704320 :=
  join_positive_delta (a:=45204971520) (b:=45219840000) (c:=45227704320) (u:=605866) (v:=320427) (w:=926293) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 45227704320+595816 ≤ Nat.count Nat.Prime 45242327040 :=
  join_positive_delta (a:=45227704320) (b:=45234745713) (c:=45242327040) (u:=286723) (v:=309093) (w:=595816) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 45204971520+1522109 ≤ Nat.count Nat.Prime 45242327040 :=
  join_positive_delta (a:=45204971520) (b:=45227704320) (c:=45242327040) (u:=926293) (v:=595816) (w:=1522109) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 45242327040+631419 ≤ Nat.count Nat.Prime 45257809920 :=
  join_positive_delta (a:=45242327040) (b:=45250068480) (c:=45257809920) (u:=315672) (v:=315747) (w:=631419) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 45257809920+595795 ≤ Nat.count Nat.Prime 45272432640 :=
  join_positive_delta (a:=45257809920) (b:=45265305600) (c:=45272432640) (u:=305047) (v:=290748) (w:=595795) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 45242327040+1227214 ≤ Nat.count Nat.Prime 45272432640 :=
  join_positive_delta (a:=45242327040) (b:=45257809920) (c:=45272432640) (u:=631419) (v:=595795) (w:=1227214) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 45204971520+2749323 ≤ Nat.count Nat.Prime 45272432640 :=
  join_positive_delta (a:=45204971520) (b:=45242327040) (c:=45272432640) (u:=1522109) (v:=1227214) (w:=2749323) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 45272432640+611033 ≤ Nat.count Nat.Prime 45287424000 :=
  join_positive_delta (a:=45272432640) (b:=45279682560) (c:=45287424000) (u:=295537) (v:=315496) (w:=611033) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 45287424000+600847 ≤ Nat.count Nat.Prime 45302169600 :=
  join_positive_delta (a:=45287424000) (b:=45294673920) (c:=45302169600) (u:=295502) (v:=305345) (w:=600847) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 45272432640+1211880 ≤ Nat.count Nat.Prime 45302169600 :=
  join_positive_delta (a:=45272432640) (b:=45287424000) (c:=45302169600) (u:=611033) (v:=600847) (w:=1211880) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 45302169600+610627 ≤ Nat.count Nat.Prime 45317152089 :=
  join_positive_delta (a:=45302169600) (b:=45309788160) (c:=45317152089) (u:=310288) (v:=300339) (w:=610627) b4096_4160 b4160_4224 (by decide)
theorem b4224_4299 : Nat.count Nat.Prime 45317152089+365643 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45317152089) (b:=45324779520) (c:=45326131200) (u:=310602) (v:=55041) (w:=365643) b4224_4288 b4288_4299 (by decide)
theorem b4096_4299 : Nat.count Nat.Prime 45302169600+976270 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45302169600) (b:=45317152089) (c:=45326131200) (u:=610627) (v:=365643) (w:=976270) b4096_4224 b4224_4299 (by decide)
theorem b3840_4299 : Nat.count Nat.Prime 45272432640+2188150 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45272432640) (b:=45302169600) (c:=45326131200) (u:=1211880) (v:=976270) (w:=2188150) b3840_4096 b4096_4299 (by decide)
theorem b3264_4299 : Nat.count Nat.Prime 45204971520+4937473 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45204971520) (b:=45272432640) (c:=45326131200) (u:=2749323) (v:=2188150) (w:=4937473) b3264_3840 b3840_4299 (by decide)
theorem b2176_4299 : Nat.count Nat.Prime 45077667840+10126046 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=45077667840) (b:=45204971520) (c:=45326131200) (u:=5188573) (v:=4937473) (w:=10126046) b2176_3264 b3264_4299 (by decide)
theorem b0_4299 : Nat.count Nat.Prime 44822814720+20516593 ≤ Nat.count Nat.Prime 45326131200 :=
  join_positive_delta (a:=44822814720) (b:=45077667840) (c:=45326131200) (u:=10390547) (v:=10126046) (w:=20516593) b0_2176 b2176_4299 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44822814720=1909045923 := h0
theorem c4299 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45326131200=1929562516 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45077667840=1919436470 :=
  positive_midpoint (a:=44822814720) (b:=45077667840) (c:=45326131200) (lo:=1909045923) (mid:=1919436470) (hi:=1929562516) (u:=10390547) (v:=10126046) b0_2176 b2176_4299 (c0 h0 h1) (c4299 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44950241280=1914240332 :=
  positive_midpoint (a:=44822814720) (b:=44950241280) (c:=45077667840) (lo:=1909045923) (mid:=1914240332) (hi:=1919436470) (u:=5194409) (v:=5196138) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44889538560=1911765079 :=
  positive_midpoint (a:=44822814720) (b:=44889538560) (c:=44950241280) (lo:=1909045923) (mid:=1911765079) (hi:=1914240332) (u:=2719156) (v:=2475253) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44859801600=1910553328 :=
  positive_midpoint (a:=44822814720) (b:=44859801600) (c:=44889538560) (lo:=1909045923) (mid:=1910553328) (hi:=1911765079) (u:=1507405) (v:=1211751) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44845056000=1909952243 :=
  positive_midpoint (a:=44822814720) (b:=44845056000) (c:=44859801600) (lo:=1909045923) (mid:=1909952243) (hi:=1910553328) (u:=906320) (v:=601085) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44837683200=1909651324 :=
  positive_midpoint (a:=44822814720) (b:=44837683200) (c:=44845056000) (lo:=1909045923) (mid:=1909651324) (hi:=1909952243) (u:=605401) (v:=300919) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44830384242=1909354571 :=
  positive_midpoint (a:=44822814720) (b:=44830384242) (c:=44837683200) (lo:=1909045923) (mid:=1909354571) (hi:=1909651324) (u:=308648) (v:=296753) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44852502546=1910255717 :=
  positive_midpoint (a:=44845056000) (b:=44852502546) (c:=44859801600) (lo:=1909952243) (mid:=1910255717) (hi:=1910553328) (u:=303474) (v:=297611) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44874915840=1911169561 :=
  positive_midpoint (a:=44859801600) (b:=44874915840) (c:=44889538560) (lo:=1910553328) (mid:=1911169561) (hi:=1911765079) (u:=616233) (v:=595518) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44867420160=1910864297 :=
  positive_midpoint (a:=44859801600) (b:=44867420160) (c:=44874915840) (lo:=1910553328) (mid:=1910864297) (hi:=1911169561) (u:=310969) (v:=305264) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44882411520=1911474901 :=
  positive_midpoint (a:=44874915840) (b:=44882411520) (c:=44889538560) (lo:=1911169561) (mid:=1911474901) (hi:=1911765079) (u:=305340) (v:=290178) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44920012800=1913007524 :=
  positive_midpoint (a:=44889538560) (b:=44920012800) (c:=44950241280) (lo:=1911765079) (mid:=1913007524) (hi:=1914240332) (u:=1242445) (v:=1232808) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44904898560=1912391493 :=
  positive_midpoint (a:=44889538560) (b:=44904898560) (c:=44920012800) (lo:=1911765079) (mid:=1912391493) (hi:=1913007524) (u:=626414) (v:=616031) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44897280000=1912080701 :=
  positive_midpoint (a:=44889538560) (b:=44897280000) (c:=44904898560) (lo:=1911765079) (mid:=1912080701) (hi:=1912391493) (u:=315622) (v:=310792) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44912517120=1912701867 :=
  positive_midpoint (a:=44904898560) (b:=44912517120) (c:=44920012800) (lo:=1912391493) (mid:=1912701867) (hi:=1913007524) (u:=310374) (v:=305657) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44935127040=1913623948 :=
  positive_midpoint (a:=44920012800) (b:=44935127040) (c:=44950241280) (lo:=1913007524) (mid:=1913623948) (hi:=1914240332) (u:=616424) (v:=616384) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44927508480=1913313455 :=
  positive_midpoint (a:=44920012800) (b:=44927508480) (c:=44935127040) (lo:=1913007524) (mid:=1913313455) (hi:=1913623948) (u:=305931) (v:=310493) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44942622720=1913929583 :=
  positive_midpoint (a:=44935127040) (b:=44942622720) (c:=44950241280) (lo:=1913623948) (mid:=1913929583) (hi:=1914240332) (u:=305635) (v:=310749) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45017702400=1916990662 :=
  positive_midpoint (a:=44950241280) (b:=45017702400) (c:=45077667840) (lo:=1914240332) (mid:=1916990662) (hi:=1919436470) (u:=2750330) (v:=2445808) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44987473920=1915758681 :=
  positive_midpoint (a:=44950241280) (b:=44987473920) (c:=45017702400) (lo:=1914240332) (mid:=1915758681) (hi:=1916990662) (u:=1518349) (v:=1231981) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44972851200=1915162915 :=
  positive_midpoint (a:=44950241280) (b:=44972851200) (c:=44987473920) (lo:=1914240332) (mid:=1915162915) (hi:=1915758681) (u:=922583) (v:=595766) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44965478400=1914861771 :=
  positive_midpoint (a:=44950241280) (b:=44965478400) (c:=44972851200) (lo:=1914240332) (mid:=1914861771) (hi:=1915162915) (u:=621439) (v:=301144) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44957859840=1914551053 :=
  positive_midpoint (a:=44950241280) (b:=44957859840) (c:=44965478400) (lo:=1914240332) (mid:=1914551053) (hi:=1914861771) (u:=310721) (v:=310718) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44980101120=1915458490 :=
  positive_midpoint (a:=44972851200) (b:=44980101120) (c:=44987473920) (lo:=1915162915) (mid:=1915458490) (hi:=1915758681) (u:=295575) (v:=300191) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45002956800=1916389480 :=
  positive_midpoint (a:=44987473920) (b:=45002956800) (c:=45017702400) (lo:=1915758681) (mid:=1916389480) (hi:=1916990662) (u:=630799) (v:=601182) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44995092480=1916069006 :=
  positive_midpoint (a:=44987473920) (b:=44995092480) (c:=45002956800) (lo:=1915758681) (mid:=1916069006) (hi:=1916389480) (u:=310325) (v:=320474) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45010452480=1916695025 :=
  positive_midpoint (a:=45002956800) (b:=45010452480) (c:=45017702400) (lo:=1916389480) (mid:=1916695025) (hi:=1916990662) (u:=305545) (v:=295637) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45047316480=1918198357 :=
  positive_midpoint (a:=45017702400) (b:=45047316480) (c:=45077667840) (lo:=1916990662) (mid:=1918198357) (hi:=1919436470) (u:=1207695) (v:=1238113) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45032693760=1917602059 :=
  positive_midpoint (a:=45017702400) (b:=45032693760) (c:=45047316480) (lo:=1916990662) (mid:=1917602059) (hi:=1918198357) (u:=611397) (v:=596298) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45025075200=1917291456 :=
  positive_midpoint (a:=45017702400) (b:=45025075200) (c:=45032693760) (lo:=1916990662) (mid:=1917291456) (hi:=1917602059) (u:=300794) (v:=310603) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45040066560=1917902604 :=
  positive_midpoint (a:=45032693760) (b:=45040066560) (c:=45047316480) (lo:=1917602059) (mid:=1917902604) (hi:=1918198357) (u:=300545) (v:=295753) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45062430720=1918815452 :=
  positive_midpoint (a:=45047316480) (b:=45062430720) (c:=45077667840) (lo:=1918198357) (mid:=1918815452) (hi:=1919436470) (u:=617095) (v:=621018) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45054812160=1918504287 :=
  positive_midpoint (a:=45047316480) (b:=45054812160) (c:=45062430720) (lo:=1918198357) (mid:=1918504287) (hi:=1918815452) (u:=305930) (v:=311165) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45070049280=1919125980 :=
  positive_midpoint (a:=45062430720) (b:=45070049280) (c:=45077667840) (lo:=1918815452) (mid:=1919125980) (hi:=1919436470) (u:=310528) (v:=310490) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45204971520=1924625043 :=
  positive_midpoint (a:=45077667840) (b:=45204971520) (c:=45326131200) (lo:=1919436470) (mid:=1924625043) (hi:=1929562516) (u:=5188573) (v:=4937473) b2176_3264 b3264_4299 (c2176 h0 h1) (c4299 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45144892533=1922176471 :=
  positive_midpoint (a:=45077667840) (b:=45144892533) (c:=45204971520) (lo:=1919436470) (mid:=1922176471) (hi:=1924625043) (u:=2740001) (v:=2448572) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45114777600=1920949141 :=
  positive_midpoint (a:=45077667840) (b:=45114777600) (c:=45144892533) (lo:=1919436470) (mid:=1920949141) (hi:=1922176471) (u:=1512671) (v:=1227330) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45100154880=1920353452 :=
  positive_midpoint (a:=45077667840) (b:=45100154880) (c:=45114777600) (lo:=1919436470) (mid:=1920353452) (hi:=1920949141) (u:=916982) (v:=595689) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45092659200=1920047723 :=
  positive_midpoint (a:=45077667840) (b:=45092659200) (c:=45100154880) (lo:=1919436470) (mid:=1920047723) (hi:=1920353452) (u:=611253) (v:=305729) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45085040640=1919737342 :=
  positive_midpoint (a:=45077667840) (b:=45085040640) (c:=45092659200) (lo:=1919436470) (mid:=1919737342) (hi:=1920047723) (u:=300872) (v:=310381) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45107404800=1920648820 :=
  positive_midpoint (a:=45100154880) (b:=45107404800) (c:=45114777600) (lo:=1920353452) (mid:=1920648820) (hi:=1920949141) (u:=295368) (v:=300321) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45129891840=1921564971 :=
  positive_midpoint (a:=45114777600) (b:=45129891840) (c:=45144892533) (lo:=1920949141) (mid:=1921564971) (hi:=1922176471) (u:=615830) (v:=611500) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45122273280=1921254603 :=
  positive_midpoint (a:=45114777600) (b:=45122273280) (c:=45129891840) (lo:=1920949141) (mid:=1921254603) (hi:=1921564971) (u:=305462) (v:=310368) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45137387520=1921870410 :=
  positive_midpoint (a:=45129891840) (b:=45137387520) (c:=45144892533) (lo:=1921564971) (mid:=1921870410) (hi:=1922176471) (u:=305439) (v:=306061) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45174865920=1923397937 :=
  positive_midpoint (a:=45144892533) (b:=45174865920) (c:=45204971520) (lo:=1922176471) (mid:=1923397937) (hi:=1924625043) (u:=1221466) (v:=1227106) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45159751680=1922782322 :=
  positive_midpoint (a:=45144892533) (b:=45159751680) (c:=45174865920) (lo:=1922176471) (mid:=1922782322) (hi:=1923397937) (u:=605851) (v:=615615) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45152378880=1922481403 :=
  positive_midpoint (a:=45144892533) (b:=45152378880) (c:=45159751680) (lo:=1922176471) (mid:=1922481403) (hi:=1922782322) (u:=304932) (v:=300919) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45167247360=1923087733 :=
  positive_midpoint (a:=45159751680) (b:=45167247360) (c:=45174865920) (lo:=1922782322) (mid:=1923087733) (hi:=1923397937) (u:=305411) (v:=310204) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45190103040=1924019288 :=
  positive_midpoint (a:=45174865920) (b:=45190103040) (c:=45204971520) (lo:=1923397937) (mid:=1924019288) (hi:=1924625043) (u:=621351) (v:=605755) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45182607360=1923713660 :=
  positive_midpoint (a:=45174865920) (b:=45182607360) (c:=45190103040) (lo:=1923397937) (mid:=1923713660) (hi:=1924019288) (u:=315723) (v:=305628) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45197598720=1924324589 :=
  positive_midpoint (a:=45190103040) (b:=45197598720) (c:=45204971520) (lo:=1924019288) (mid:=1924324589) (hi:=1924625043) (u:=305301) (v:=300454) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45272432640=1927374366 :=
  positive_midpoint (a:=45204971520) (b:=45272432640) (c:=45326131200) (lo:=1924625043) (mid:=1927374366) (hi:=1929562516) (u:=2749323) (v:=2188150) b3264_3840 b3840_4299 (c3264 h0 h1) (c4299 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45242327040=1926147152 :=
  positive_midpoint (a:=45204971520) (b:=45242327040) (c:=45272432640) (lo:=1924625043) (mid:=1926147152) (hi:=1927374366) (u:=1522109) (v:=1227214) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45227704320=1925551336 :=
  positive_midpoint (a:=45204971520) (b:=45227704320) (c:=45242327040) (lo:=1924625043) (mid:=1925551336) (hi:=1926147152) (u:=926293) (v:=595816) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45219840000=1925230909 :=
  positive_midpoint (a:=45204971520) (b:=45219840000) (c:=45227704320) (lo:=1924625043) (mid:=1925230909) (hi:=1925551336) (u:=605866) (v:=320427) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45212344320=1924925271 :=
  positive_midpoint (a:=45204971520) (b:=45212344320) (c:=45219840000) (lo:=1924625043) (mid:=1924925271) (hi:=1925230909) (u:=300228) (v:=305638) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45234745713=1925838059 :=
  positive_midpoint (a:=45227704320) (b:=45234745713) (c:=45242327040) (lo:=1925551336) (mid:=1925838059) (hi:=1926147152) (u:=286723) (v:=309093) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45257809920=1926778571 :=
  positive_midpoint (a:=45242327040) (b:=45257809920) (c:=45272432640) (lo:=1926147152) (mid:=1926778571) (hi:=1927374366) (u:=631419) (v:=595795) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45250068480=1926462824 :=
  positive_midpoint (a:=45242327040) (b:=45250068480) (c:=45257809920) (lo:=1926147152) (mid:=1926462824) (hi:=1926778571) (u:=315672) (v:=315747) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45265305600=1927083618 :=
  positive_midpoint (a:=45257809920) (b:=45265305600) (c:=45272432640) (lo:=1926778571) (mid:=1927083618) (hi:=1927374366) (u:=305047) (v:=290748) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45302169600=1928586246 :=
  positive_midpoint (a:=45272432640) (b:=45302169600) (c:=45326131200) (lo:=1927374366) (mid:=1928586246) (hi:=1929562516) (u:=1211880) (v:=976270) b3840_4096 b4096_4299 (c3840 h0 h1) (c4299 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45287424000=1927985399 :=
  positive_midpoint (a:=45272432640) (b:=45287424000) (c:=45302169600) (lo:=1927374366) (mid:=1927985399) (hi:=1928586246) (u:=611033) (v:=600847) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45279682560=1927669903 :=
  positive_midpoint (a:=45272432640) (b:=45279682560) (c:=45287424000) (lo:=1927374366) (mid:=1927669903) (hi:=1927985399) (u:=295537) (v:=315496) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45294673920=1928280901 :=
  positive_midpoint (a:=45287424000) (b:=45294673920) (c:=45302169600) (lo:=1927985399) (mid:=1928280901) (hi:=1928586246) (u:=295502) (v:=305345) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45317152089=1929196873 :=
  positive_midpoint (a:=45302169600) (b:=45317152089) (c:=45326131200) (lo:=1928586246) (mid:=1929196873) (hi:=1929562516) (u:=610627) (v:=365643) b4096_4224 b4224_4299 (c4096 h0 h1) (c4299 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45309788160=1928896534 :=
  positive_midpoint (a:=45302169600) (b:=45309788160) (c:=45317152089) (lo:=1928586246) (mid:=1928896534) (hi:=1929196873) (u:=310288) (v:=300339) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 45324779520=1929507475 :=
  positive_midpoint (a:=45317152089) (b:=45324779520) (c:=45326131200) (lo:=1929196873) (mid:=1929507475) (hi:=1929562516) (u:=310602) (v:=55041) b4224_4288 b4288_4299 (c4224 h0 h1) (c4299 h0 h1) (by decide) (by decide)
end ConfirmedCensus44822814720To45326131200
