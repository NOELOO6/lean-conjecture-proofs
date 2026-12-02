module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Bounds0
import ConfirmedCensus35259801600To35763118080Bounds1
import ConfirmedCensus35259801600To35763118080Bounds10
import ConfirmedCensus35259801600To35763118080Bounds11
import ConfirmedCensus35259801600To35763118080Bounds12
import ConfirmedCensus35259801600To35763118080Bounds13
import ConfirmedCensus35259801600To35763118080Bounds14
import ConfirmedCensus35259801600To35763118080Bounds15
import ConfirmedCensus35259801600To35763118080Bounds16
import ConfirmedCensus35259801600To35763118080Bounds17
import ConfirmedCensus35259801600To35763118080Bounds18
import ConfirmedCensus35259801600To35763118080Bounds19
import ConfirmedCensus35259801600To35763118080Bounds2
import ConfirmedCensus35259801600To35763118080Bounds20
import ConfirmedCensus35259801600To35763118080Bounds21
import ConfirmedCensus35259801600To35763118080Bounds22
import ConfirmedCensus35259801600To35763118080Bounds23
import ConfirmedCensus35259801600To35763118080Bounds24
import ConfirmedCensus35259801600To35763118080Bounds25
import ConfirmedCensus35259801600To35763118080Bounds26
import ConfirmedCensus35259801600To35763118080Bounds27
import ConfirmedCensus35259801600To35763118080Bounds28
import ConfirmedCensus35259801600To35763118080Bounds29
import ConfirmedCensus35259801600To35763118080Bounds3
import ConfirmedCensus35259801600To35763118080Bounds30
import ConfirmedCensus35259801600To35763118080Bounds31
import ConfirmedCensus35259801600To35763118080Bounds32
import ConfirmedCensus35259801600To35763118080Bounds33
import ConfirmedCensus35259801600To35763118080Bounds34
import ConfirmedCensus35259801600To35763118080Bounds35
import ConfirmedCensus35259801600To35763118080Bounds36
import ConfirmedCensus35259801600To35763118080Bounds37
import ConfirmedCensus35259801600To35763118080Bounds38
import ConfirmedCensus35259801600To35763118080Bounds39
import ConfirmedCensus35259801600To35763118080Bounds4
import ConfirmedCensus35259801600To35763118080Bounds40
import ConfirmedCensus35259801600To35763118080Bounds41
import ConfirmedCensus35259801600To35763118080Bounds42
import ConfirmedCensus35259801600To35763118080Bounds43
import ConfirmedCensus35259801600To35763118080Bounds44
import ConfirmedCensus35259801600To35763118080Bounds45
import ConfirmedCensus35259801600To35763118080Bounds46
import ConfirmedCensus35259801600To35763118080Bounds47
import ConfirmedCensus35259801600To35763118080Bounds48
import ConfirmedCensus35259801600To35763118080Bounds49
import ConfirmedCensus35259801600To35763118080Bounds5
import ConfirmedCensus35259801600To35763118080Bounds50
import ConfirmedCensus35259801600To35763118080Bounds51
import ConfirmedCensus35259801600To35763118080Bounds52
import ConfirmedCensus35259801600To35763118080Bounds53
import ConfirmedCensus35259801600To35763118080Bounds54
import ConfirmedCensus35259801600To35763118080Bounds55
import ConfirmedCensus35259801600To35763118080Bounds56
import ConfirmedCensus35259801600To35763118080Bounds57
import ConfirmedCensus35259801600To35763118080Bounds58
import ConfirmedCensus35259801600To35763118080Bounds59
import ConfirmedCensus35259801600To35763118080Bounds6
import ConfirmedCensus35259801600To35763118080Bounds60
import ConfirmedCensus35259801600To35763118080Bounds61
import ConfirmedCensus35259801600To35763118080Bounds62
import ConfirmedCensus35259801600To35763118080Bounds63
import ConfirmedCensus35259801600To35763118080Bounds64
import ConfirmedCensus35259801600To35763118080Bounds65
import ConfirmedCensus35259801600To35763118080Bounds66
import ConfirmedCensus35259801600To35763118080Bounds67
import ConfirmedCensus35259801600To35763118080Bounds68
import ConfirmedCensus35259801600To35763118080Bounds69
import ConfirmedCensus35259801600To35763118080Bounds7
import ConfirmedCensus35259801600To35763118080Bounds8
import ConfirmedCensus35259801600To35763118080Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem b0_128 : Nat.count Nat.Prime 35259801600+587365 ≤ Nat.count Nat.Prime 35274055680 :=
  join_positive_delta (a:=35259801600) (b:=35266775524) (c:=35274055680) (u:=287636) (v:=299729) (w:=587365) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 35259801600+890528 ≤ Nat.count Nat.Prime 35281428480 :=
  join_positive_delta (a:=35259801600) (b:=35274055680) (c:=35281428480) (u:=587365) (v:=303163) (w:=890528) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 35281428480+627118 ≤ Nat.count Nat.Prime 35296665600 :=
  join_positive_delta (a:=35281428480) (b:=35288924160) (c:=35296665600) (u:=308576) (v:=318542) (w:=627118) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 35259801600+1517646 ≤ Nat.count Nat.Prime 35296665600 :=
  join_positive_delta (a:=35259801600) (b:=35281428480) (c:=35296665600) (u:=890528) (v:=627118) (w:=1517646) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 35296665600+615569 ≤ Nat.count Nat.Prime 35311607279 :=
  join_positive_delta (a:=35296665600) (b:=35304038400) (c:=35311607279) (u:=303492) (v:=312077) (w:=615569) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 35311607279+583992 ≤ Nat.count Nat.Prime 35325788160 :=
  join_positive_delta (a:=35311607279) (b:=35318784000) (c:=35325788160) (u:=295788) (v:=288204) (w:=583992) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 35296665600+1199561 ≤ Nat.count Nat.Prime 35325788160 :=
  join_positive_delta (a:=35296665600) (b:=35311607279) (c:=35325788160) (u:=615569) (v:=583992) (w:=1199561) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 35259801600+2717207 ≤ Nat.count Nat.Prime 35325788160 :=
  join_positive_delta (a:=35259801600) (b:=35296665600) (c:=35325788160) (u:=1517646) (v:=1199561) (w:=2717207) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 35325788160+601968 ≤ Nat.count Nat.Prime 35340410880 :=
  join_positive_delta (a:=35325788160) (b:=35333283840) (c:=35340410880) (u:=308925) (v:=293043) (w:=601968) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 35325788160+900634 ≤ Nat.count Nat.Prime 35347660800 :=
  join_positive_delta (a:=35325788160) (b:=35340410880) (c:=35347660800) (u:=601968) (v:=298666) (w:=900634) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 35347660800+602279 ≤ Nat.count Nat.Prime 35362283520 :=
  join_positive_delta (a:=35347660800) (b:=35354910720) (c:=35362283520) (u:=298561) (v:=303718) (w:=602279) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 35325788160+1502913 ≤ Nat.count Nat.Prime 35362283520 :=
  join_positive_delta (a:=35325788160) (b:=35347660800) (c:=35362283520) (u:=900634) (v:=602279) (w:=1502913) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 35362283520+591362 ≤ Nat.count Nat.Prime 35376660480 :=
  join_positive_delta (a:=35362283520) (b:=35369779200) (c:=35376660480) (u:=308058) (v:=283304) (w:=591362) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 35376660480+602706 ≤ Nat.count Nat.Prime 35391283200 :=
  join_positive_delta (a:=35376660480) (b:=35384156160) (c:=35391283200) (u:=308651) (v:=294055) (w:=602706) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 35362283520+1194068 ≤ Nat.count Nat.Prime 35391283200 :=
  join_positive_delta (a:=35362283520) (b:=35376660480) (c:=35391283200) (u:=591362) (v:=602706) (w:=1194068) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 35325788160+2696981 ≤ Nat.count Nat.Prime 35391283200 :=
  join_positive_delta (a:=35325788160) (b:=35362283520) (c:=35391283200) (u:=1502913) (v:=1194068) (w:=2696981) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 35259801600+5414188 ≤ Nat.count Nat.Prime 35391283200 :=
  join_positive_delta (a:=35259801600) (b:=35325788160) (c:=35391283200) (u:=2717207) (v:=2696981) (w:=5414188) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 35391283200+622543 ≤ Nat.count Nat.Prime 35406397440 :=
  join_positive_delta (a:=35391283200) (b:=35399107235) (c:=35406397440) (u:=322384) (v:=300159) (w:=622543) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 35391283200+910726 ≤ Nat.count Nat.Prime 35413401600 :=
  join_positive_delta (a:=35391283200) (b:=35406397440) (c:=35413401600) (u:=622543) (v:=288183) (w:=910726) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 35413401600+607050 ≤ Nat.count Nat.Prime 35428147200 :=
  join_positive_delta (a:=35413401600) (b:=35421020160) (c:=35428147200) (u:=313515) (v:=293535) (w:=607050) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 35391283200+1517776 ≤ Nat.count Nat.Prime 35428147200 :=
  join_positive_delta (a:=35391283200) (b:=35413401600) (c:=35428147200) (u:=910726) (v:=607050) (w:=1517776) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 35428147200+612250 ≤ Nat.count Nat.Prime 35443015680 :=
  join_positive_delta (a:=35428147200) (b:=35435397120) (c:=35443015680) (u:=298482) (v:=313768) (w:=612250) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 35443015680+596727 ≤ Nat.count Nat.Prime 35457515520 :=
  join_positive_delta (a:=35443015680) (b:=35450019840) (c:=35457515520) (u:=288600) (v:=308127) (w:=596727) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 35428147200+1208977 ≤ Nat.count Nat.Prime 35457515520 :=
  join_positive_delta (a:=35428147200) (b:=35443015680) (c:=35457515520) (u:=612250) (v:=596727) (w:=1208977) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 35391283200+2726753 ≤ Nat.count Nat.Prime 35457515520 :=
  join_positive_delta (a:=35391283200) (b:=35428147200) (c:=35457515520) (u:=1517776) (v:=1208977) (w:=2726753) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 35457515520+586110 ≤ Nat.count Nat.Prime 35471769600 :=
  join_positive_delta (a:=35457515520) (b:=35464642560) (c:=35471769600) (u:=293290) (v:=292820) (w:=586110) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 35471769600+597541 ≤ Nat.count Nat.Prime 35486269440 :=
  join_positive_delta (a:=35471769600) (b:=35479142400) (c:=35486269440) (u:=304029) (v:=293512) (w:=597541) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 35457515520+1183651 ≤ Nat.count Nat.Prime 35486269440 :=
  join_positive_delta (a:=35457515520) (b:=35471769600) (c:=35486269440) (u:=586110) (v:=597541) (w:=1183651) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 35486269440+597452 ≤ Nat.count Nat.Prime 35500769280 :=
  join_positive_delta (a:=35486269440) (b:=35493273600) (c:=35500769280) (u:=288502) (v:=308950) (w:=597452) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 35500769280+581707 ≤ Nat.count Nat.Prime 35514900480 :=
  join_positive_delta (a:=35500769280) (b:=35507773440) (c:=35514900480) (u:=288935) (v:=292772) (w:=581707) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 35486269440+1179159 ≤ Nat.count Nat.Prime 35514900480 :=
  join_positive_delta (a:=35486269440) (b:=35500769280) (c:=35514900480) (u:=597452) (v:=581707) (w:=1179159) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 35457515520+2362810 ≤ Nat.count Nat.Prime 35514900480 :=
  join_positive_delta (a:=35457515520) (b:=35486269440) (c:=35514900480) (u:=1183651) (v:=1179159) (w:=2362810) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 35391283200+5089563 ≤ Nat.count Nat.Prime 35514900480 :=
  join_positive_delta (a:=35391283200) (b:=35457515520) (c:=35514900480) (u:=2726753) (v:=2362810) (w:=5089563) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 35259801600+10503751 ≤ Nat.count Nat.Prime 35514900480 :=
  join_positive_delta (a:=35259801600) (b:=35391283200) (c:=35514900480) (u:=5414188) (v:=5089563) (w:=10503751) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 35514900480+606934 ≤ Nat.count Nat.Prime 35529646080 :=
  join_positive_delta (a:=35514900480) (b:=35521904640) (c:=35529646080) (u:=288186) (v:=318748) (w:=606934) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 35514900480+910451 ≤ Nat.count Nat.Prime 35537018880 :=
  join_positive_delta (a:=35514900480) (b:=35529646080) (c:=35537018880) (u:=606934) (v:=303517) (w:=910451) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 35537018880+596587 ≤ Nat.count Nat.Prime 35551518720 :=
  join_positive_delta (a:=35537018880) (b:=35544307757) (c:=35551518720) (u:=300351) (v:=296236) (w:=596587) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 35514900480+1507038 ≤ Nat.count Nat.Prime 35551518720 :=
  join_positive_delta (a:=35514900480) (b:=35537018880) (c:=35551518720) (u:=910451) (v:=596587) (w:=1507038) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 35551518720+596405 ≤ Nat.count Nat.Prime 35566018560 :=
  join_positive_delta (a:=35551518720) (b:=35558522880) (c:=35566018560) (u:=288512) (v:=307893) (w:=596405) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 35566018560+602083 ≤ Nat.count Nat.Prime 35580641280 :=
  join_positive_delta (a:=35566018560) (b:=35573268480) (c:=35580641280) (u:=298561) (v:=303522) (w:=602083) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 35551518720+1198488 ≤ Nat.count Nat.Prime 35580641280 :=
  join_positive_delta (a:=35551518720) (b:=35566018560) (c:=35580641280) (u:=596405) (v:=602083) (w:=1198488) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 35514900480+2705526 ≤ Nat.count Nat.Prime 35580641280 :=
  join_positive_delta (a:=35514900480) (b:=35551518720) (c:=35580641280) (u:=1507038) (v:=1198488) (w:=2705526) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 35580641280+602200 ≤ Nat.count Nat.Prime 35595264000 :=
  join_positive_delta (a:=35580641280) (b:=35588136960) (c:=35595264000) (u:=308460) (v:=293740) (w:=602200) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 35580641280+890015 ≤ Nat.count Nat.Prime 35602268160 :=
  join_positive_delta (a:=35580641280) (b:=35595264000) (c:=35602268160) (u:=602200) (v:=287815) (w:=890015) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 35602268160+602461 ≤ Nat.count Nat.Prime 35616890880 :=
  join_positive_delta (a:=35602268160) (b:=35609518080) (c:=35616890880) (u:=298535) (v:=303926) (w:=602461) b3008_3072 b3072_3136 (by decide)
theorem b2816_3136 : Nat.count Nat.Prime 35580641280+1492476 ≤ Nat.count Nat.Prime 35616890880 :=
  join_positive_delta (a:=35580641280) (b:=35602268160) (c:=35616890880) (u:=890015) (v:=602461) (w:=1492476) b2816_3008 b3008_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 35616890880+597162 ≤ Nat.count Nat.Prime 35631390720 :=
  join_positive_delta (a:=35616890880) (b:=35624140800) (c:=35631390720) (u:=298707) (v:=298455) (w:=597162) b3136_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 35631390720+581349 ≤ Nat.count Nat.Prime 35645521920 :=
  join_positive_delta (a:=35631390720) (b:=35638517760) (c:=35645521920) (u:=293254) (v:=288095) (w:=581349) b3264_3328 b3328_3392 (by decide)
theorem b3136_3392 : Nat.count Nat.Prime 35616890880+1178511 ≤ Nat.count Nat.Prime 35645521920 :=
  join_positive_delta (a:=35616890880) (b:=35631390720) (c:=35645521920) (u:=597162) (v:=581349) (w:=1178511) b3136_3264 b3264_3392 (by decide)
theorem b2816_3392 : Nat.count Nat.Prime 35580641280+2670987 ≤ Nat.count Nat.Prime 35645521920 :=
  join_positive_delta (a:=35580641280) (b:=35616890880) (c:=35645521920) (u:=1492476) (v:=1178511) (w:=2670987) b2816_3136 b3136_3392 (by decide)
theorem b2240_3392 : Nat.count Nat.Prime 35514900480+5376513 ≤ Nat.count Nat.Prime 35645521920 :=
  join_positive_delta (a:=35514900480) (b:=35580641280) (c:=35645521920) (u:=2705526) (v:=2670987) (w:=5376513) b2240_2816 b2816_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 35645521920+611563 ≤ Nat.count Nat.Prime 35660390400 :=
  join_positive_delta (a:=35645521920) (b:=35652771840) (c:=35660390400) (u:=298367) (v:=313196) (w:=611563) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 35645521920+919783 ≤ Nat.count Nat.Prime 35667886080 :=
  join_positive_delta (a:=35645521920) (b:=35660390400) (c:=35667886080) (u:=611563) (v:=308220) (w:=919783) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 35667886080+602034 ≤ Nat.count Nat.Prime 35682508800 :=
  join_positive_delta (a:=35667886080) (b:=35675136000) (c:=35682508800) (u:=298399) (v:=303635) (w:=602034) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 35645521920+1521817 ≤ Nat.count Nat.Prime 35682508800 :=
  join_positive_delta (a:=35645521920) (b:=35667886080) (c:=35682508800) (u:=919783) (v:=602034) (w:=1521817) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 35682508800+596614 ≤ Nat.count Nat.Prime 35697008640 :=
  join_positive_delta (a:=35682508800) (b:=35689512960) (c:=35697008640) (u:=287880) (v:=308734) (w:=596614) b3712_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 35697008640+602211 ≤ Nat.count Nat.Prime 35711631360 :=
  join_positive_delta (a:=35697008640) (b:=35704258560) (c:=35711631360) (u:=298551) (v:=303660) (w:=602211) b3840_3904 b3904_3968 (by decide)
theorem b3712_3968 : Nat.count Nat.Prime 35682508800+1198825 ≤ Nat.count Nat.Prime 35711631360 :=
  join_positive_delta (a:=35682508800) (b:=35697008640) (c:=35711631360) (u:=596614) (v:=602211) (w:=1198825) b3712_3840 b3840_3968 (by decide)
theorem b3392_3968 : Nat.count Nat.Prime 35645521920+2720642 ≤ Nat.count Nat.Prime 35711631360 :=
  join_positive_delta (a:=35645521920) (b:=35682508800) (c:=35711631360) (u:=1521817) (v:=1198825) (w:=2720642) b3392_3712 b3712_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 35711631360+597496 ≤ Nat.count Nat.Prime 35726131200 :=
  join_positive_delta (a:=35711631360) (b:=35718758400) (c:=35726131200) (u:=293428) (v:=304068) (w:=597496) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 35726131200+617030 ≤ Nat.count Nat.Prime 35741122560 :=
  join_positive_delta (a:=35726131200) (b:=35733626880) (c:=35741122560) (u:=308453) (v:=308577) (w:=617030) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 35711631360+1214526 ≤ Nat.count Nat.Prime 35741122560 :=
  join_positive_delta (a:=35711631360) (b:=35726131200) (c:=35741122560) (u:=597496) (v:=617030) (w:=1214526) b3968_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 35741122560+602301 ≤ Nat.count Nat.Prime 35755745280 :=
  join_positive_delta (a:=35741122560) (b:=35748495360) (c:=35755745280) (u:=303537) (v:=298764) (w:=602301) b4224_4288 b4288_4352 (by decide)
theorem b4352_4417 : Nat.count Nat.Prime 35755745280+303450 ≤ Nat.count Nat.Prime 35763118080 :=
  join_positive_delta (a:=35755745280) (b:=35762995200) (c:=35763118080) (u:=298435) (v:=5015) (w:=303450) b4352_4416 delta4416 (by decide)
theorem b4224_4417 : Nat.count Nat.Prime 35741122560+905751 ≤ Nat.count Nat.Prime 35763118080 :=
  join_positive_delta (a:=35741122560) (b:=35755745280) (c:=35763118080) (u:=602301) (v:=303450) (w:=905751) b4224_4352 b4352_4417 (by decide)
theorem b3968_4417 : Nat.count Nat.Prime 35711631360+2120277 ≤ Nat.count Nat.Prime 35763118080 :=
  join_positive_delta (a:=35711631360) (b:=35741122560) (c:=35763118080) (u:=1214526) (v:=905751) (w:=2120277) b3968_4224 b4224_4417 (by decide)
theorem b3392_4417 : Nat.count Nat.Prime 35645521920+4840919 ≤ Nat.count Nat.Prime 35763118080 :=
  join_positive_delta (a:=35645521920) (b:=35711631360) (c:=35763118080) (u:=2720642) (v:=2120277) (w:=4840919) b3392_3968 b3968_4417 (by decide)
theorem b2240_4417 : Nat.count Nat.Prime 35514900480+10217432 ≤ Nat.count Nat.Prime 35763118080 :=
  join_positive_delta (a:=35514900480) (b:=35645521920) (c:=35763118080) (u:=5376513) (v:=4840919) (w:=10217432) b2240_3392 b3392_4417 (by decide)
theorem b0_4417 : Nat.count Nat.Prime 35259801600+20721183 ≤ Nat.count Nat.Prime 35763118080 :=
  join_positive_delta (a:=35259801600) (b:=35514900480) (c:=35763118080) (u:=10503751) (v:=10217432) (w:=20721183) b0_2240 b2240_4417 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35259801600=1517288072 := h0
theorem c4417 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35763118080=1538009255 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35514900480=1527791823 :=
  positive_midpoint (a:=35259801600) (b:=35514900480) (c:=35763118080) (lo:=1517288072) (mid:=1527791823) (hi:=1538009255) (u:=10503751) (v:=10217432) b0_2240 b2240_4417 (c0 h0 h1) (c4417 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35391283200=1522702260 :=
  positive_midpoint (a:=35259801600) (b:=35391283200) (c:=35514900480) (lo:=1517288072) (mid:=1522702260) (hi:=1527791823) (u:=5414188) (v:=5089563) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35325788160=1520005279 :=
  positive_midpoint (a:=35259801600) (b:=35325788160) (c:=35391283200) (lo:=1517288072) (mid:=1520005279) (hi:=1522702260) (u:=2717207) (v:=2696981) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296665600=1518805718 :=
  positive_midpoint (a:=35259801600) (b:=35296665600) (c:=35325788160) (lo:=1517288072) (mid:=1518805718) (hi:=1520005279) (u:=1517646) (v:=1199561) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35281428480=1518178600 :=
  positive_midpoint (a:=35259801600) (b:=35281428480) (c:=35296665600) (lo:=1517288072) (mid:=1518178600) (hi:=1518805718) (u:=890528) (v:=627118) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35274055680=1517875437 :=
  positive_midpoint (a:=35259801600) (b:=35274055680) (c:=35281428480) (lo:=1517288072) (mid:=1517875437) (hi:=1518178600) (u:=587365) (v:=303163) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35266775524=1517575708 :=
  positive_midpoint (a:=35259801600) (b:=35266775524) (c:=35274055680) (lo:=1517288072) (mid:=1517575708) (hi:=1517875437) (u:=287636) (v:=299729) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35288924160=1518487176 :=
  positive_midpoint (a:=35281428480) (b:=35288924160) (c:=35296665600) (lo:=1518178600) (mid:=1518487176) (hi:=1518805718) (u:=308576) (v:=318542) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35311607279=1519421287 :=
  positive_midpoint (a:=35296665600) (b:=35311607279) (c:=35325788160) (lo:=1518805718) (mid:=1519421287) (hi:=1520005279) (u:=615569) (v:=583992) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35304038400=1519109210 :=
  positive_midpoint (a:=35296665600) (b:=35304038400) (c:=35311607279) (lo:=1518805718) (mid:=1519109210) (hi:=1519421287) (u:=303492) (v:=312077) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35318784000=1519717075 :=
  positive_midpoint (a:=35311607279) (b:=35318784000) (c:=35325788160) (lo:=1519421287) (mid:=1519717075) (hi:=1520005279) (u:=295788) (v:=288204) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35362283520=1521508192 :=
  positive_midpoint (a:=35325788160) (b:=35362283520) (c:=35391283200) (lo:=1520005279) (mid:=1521508192) (hi:=1522702260) (u:=1502913) (v:=1194068) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35347660800=1520905913 :=
  positive_midpoint (a:=35325788160) (b:=35347660800) (c:=35362283520) (lo:=1520005279) (mid:=1520905913) (hi:=1521508192) (u:=900634) (v:=602279) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35340410880=1520607247 :=
  positive_midpoint (a:=35325788160) (b:=35340410880) (c:=35347660800) (lo:=1520005279) (mid:=1520607247) (hi:=1520905913) (u:=601968) (v:=298666) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35333283840=1520314204 :=
  positive_midpoint (a:=35325788160) (b:=35333283840) (c:=35340410880) (lo:=1520005279) (mid:=1520314204) (hi:=1520607247) (u:=308925) (v:=293043) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35354910720=1521204474 :=
  positive_midpoint (a:=35347660800) (b:=35354910720) (c:=35362283520) (lo:=1520905913) (mid:=1521204474) (hi:=1521508192) (u:=298561) (v:=303718) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35376660480=1522099554 :=
  positive_midpoint (a:=35362283520) (b:=35376660480) (c:=35391283200) (lo:=1521508192) (mid:=1522099554) (hi:=1522702260) (u:=591362) (v:=602706) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35369779200=1521816250 :=
  positive_midpoint (a:=35362283520) (b:=35369779200) (c:=35376660480) (lo:=1521508192) (mid:=1521816250) (hi:=1522099554) (u:=308058) (v:=283304) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35384156160=1522408205 :=
  positive_midpoint (a:=35376660480) (b:=35384156160) (c:=35391283200) (lo:=1522099554) (mid:=1522408205) (hi:=1522702260) (u:=308651) (v:=294055) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35457515520=1525429013 :=
  positive_midpoint (a:=35391283200) (b:=35457515520) (c:=35514900480) (lo:=1522702260) (mid:=1525429013) (hi:=1527791823) (u:=2726753) (v:=2362810) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35428147200=1524220036 :=
  positive_midpoint (a:=35391283200) (b:=35428147200) (c:=35457515520) (lo:=1522702260) (mid:=1524220036) (hi:=1525429013) (u:=1517776) (v:=1208977) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35413401600=1523612986 :=
  positive_midpoint (a:=35391283200) (b:=35413401600) (c:=35428147200) (lo:=1522702260) (mid:=1523612986) (hi:=1524220036) (u:=910726) (v:=607050) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35406397440=1523324803 :=
  positive_midpoint (a:=35391283200) (b:=35406397440) (c:=35413401600) (lo:=1522702260) (mid:=1523324803) (hi:=1523612986) (u:=622543) (v:=288183) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35399107235=1523024644 :=
  positive_midpoint (a:=35391283200) (b:=35399107235) (c:=35406397440) (lo:=1522702260) (mid:=1523024644) (hi:=1523324803) (u:=322384) (v:=300159) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35421020160=1523926501 :=
  positive_midpoint (a:=35413401600) (b:=35421020160) (c:=35428147200) (lo:=1523612986) (mid:=1523926501) (hi:=1524220036) (u:=313515) (v:=293535) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35443015680=1524832286 :=
  positive_midpoint (a:=35428147200) (b:=35443015680) (c:=35457515520) (lo:=1524220036) (mid:=1524832286) (hi:=1525429013) (u:=612250) (v:=596727) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35435397120=1524518518 :=
  positive_midpoint (a:=35428147200) (b:=35435397120) (c:=35443015680) (lo:=1524220036) (mid:=1524518518) (hi:=1524832286) (u:=298482) (v:=313768) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35450019840=1525120886 :=
  positive_midpoint (a:=35443015680) (b:=35450019840) (c:=35457515520) (lo:=1524832286) (mid:=1525120886) (hi:=1525429013) (u:=288600) (v:=308127) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35486269440=1526612664 :=
  positive_midpoint (a:=35457515520) (b:=35486269440) (c:=35514900480) (lo:=1525429013) (mid:=1526612664) (hi:=1527791823) (u:=1183651) (v:=1179159) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35471769600=1526015123 :=
  positive_midpoint (a:=35457515520) (b:=35471769600) (c:=35486269440) (lo:=1525429013) (mid:=1526015123) (hi:=1526612664) (u:=586110) (v:=597541) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35464642560=1525722303 :=
  positive_midpoint (a:=35457515520) (b:=35464642560) (c:=35471769600) (lo:=1525429013) (mid:=1525722303) (hi:=1526015123) (u:=293290) (v:=292820) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35479142400=1526319152 :=
  positive_midpoint (a:=35471769600) (b:=35479142400) (c:=35486269440) (lo:=1526015123) (mid:=1526319152) (hi:=1526612664) (u:=304029) (v:=293512) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35500769280=1527210116 :=
  positive_midpoint (a:=35486269440) (b:=35500769280) (c:=35514900480) (lo:=1526612664) (mid:=1527210116) (hi:=1527791823) (u:=597452) (v:=581707) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35493273600=1526901166 :=
  positive_midpoint (a:=35486269440) (b:=35493273600) (c:=35500769280) (lo:=1526612664) (mid:=1526901166) (hi:=1527210116) (u:=288502) (v:=308950) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35507773440=1527499051 :=
  positive_midpoint (a:=35500769280) (b:=35507773440) (c:=35514900480) (lo:=1527210116) (mid:=1527499051) (hi:=1527791823) (u:=288935) (v:=292772) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35645521920=1533168336 :=
  positive_midpoint (a:=35514900480) (b:=35645521920) (c:=35763118080) (lo:=1527791823) (mid:=1533168336) (hi:=1538009255) (u:=5376513) (v:=4840919) b2240_3392 b3392_4417 (c2240 h0 h1) (c4417 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35580641280=1530497349 :=
  positive_midpoint (a:=35514900480) (b:=35580641280) (c:=35645521920) (lo:=1527791823) (mid:=1530497349) (hi:=1533168336) (u:=2705526) (v:=2670987) b2240_2816 b2816_3392 (c2240 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35551518720=1529298861 :=
  positive_midpoint (a:=35514900480) (b:=35551518720) (c:=35580641280) (lo:=1527791823) (mid:=1529298861) (hi:=1530497349) (u:=1507038) (v:=1198488) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35537018880=1528702274 :=
  positive_midpoint (a:=35514900480) (b:=35537018880) (c:=35551518720) (lo:=1527791823) (mid:=1528702274) (hi:=1529298861) (u:=910451) (v:=596587) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35529646080=1528398757 :=
  positive_midpoint (a:=35514900480) (b:=35529646080) (c:=35537018880) (lo:=1527791823) (mid:=1528398757) (hi:=1528702274) (u:=606934) (v:=303517) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35521904640=1528080009 :=
  positive_midpoint (a:=35514900480) (b:=35521904640) (c:=35529646080) (lo:=1527791823) (mid:=1528080009) (hi:=1528398757) (u:=288186) (v:=318748) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35544307757=1529002625 :=
  positive_midpoint (a:=35537018880) (b:=35544307757) (c:=35551518720) (lo:=1528702274) (mid:=1529002625) (hi:=1529298861) (u:=300351) (v:=296236) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35566018560=1529895266 :=
  positive_midpoint (a:=35551518720) (b:=35566018560) (c:=35580641280) (lo:=1529298861) (mid:=1529895266) (hi:=1530497349) (u:=596405) (v:=602083) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35558522880=1529587373 :=
  positive_midpoint (a:=35551518720) (b:=35558522880) (c:=35566018560) (lo:=1529298861) (mid:=1529587373) (hi:=1529895266) (u:=288512) (v:=307893) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35573268480=1530193827 :=
  positive_midpoint (a:=35566018560) (b:=35573268480) (c:=35580641280) (lo:=1529895266) (mid:=1530193827) (hi:=1530497349) (u:=298561) (v:=303522) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35616890880=1531989825 :=
  positive_midpoint (a:=35580641280) (b:=35616890880) (c:=35645521920) (lo:=1530497349) (mid:=1531989825) (hi:=1533168336) (u:=1492476) (v:=1178511) b2816_3136 b3136_3392 (c2816 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35602268160=1531387364 :=
  positive_midpoint (a:=35580641280) (b:=35602268160) (c:=35616890880) (lo:=1530497349) (mid:=1531387364) (hi:=1531989825) (u:=890015) (v:=602461) b2816_3008 b3008_3136 (c2816 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35595264000=1531099549 :=
  positive_midpoint (a:=35580641280) (b:=35595264000) (c:=35602268160) (lo:=1530497349) (mid:=1531099549) (hi:=1531387364) (u:=602200) (v:=287815) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35588136960=1530805809 :=
  positive_midpoint (a:=35580641280) (b:=35588136960) (c:=35595264000) (lo:=1530497349) (mid:=1530805809) (hi:=1531099549) (u:=308460) (v:=293740) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35609518080=1531685899 :=
  positive_midpoint (a:=35602268160) (b:=35609518080) (c:=35616890880) (lo:=1531387364) (mid:=1531685899) (hi:=1531989825) (u:=298535) (v:=303926) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35631390720=1532586987 :=
  positive_midpoint (a:=35616890880) (b:=35631390720) (c:=35645521920) (lo:=1531989825) (mid:=1532586987) (hi:=1533168336) (u:=597162) (v:=581349) b3136_3264 b3264_3392 (c3136 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35624140800=1532288532 :=
  positive_midpoint (a:=35616890880) (b:=35624140800) (c:=35631390720) (lo:=1531989825) (mid:=1532288532) (hi:=1532586987) (u:=298707) (v:=298455) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35638517760=1532880241 :=
  positive_midpoint (a:=35631390720) (b:=35638517760) (c:=35645521920) (lo:=1532586987) (mid:=1532880241) (hi:=1533168336) (u:=293254) (v:=288095) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35711631360=1535888978 :=
  positive_midpoint (a:=35645521920) (b:=35711631360) (c:=35763118080) (lo:=1533168336) (mid:=1535888978) (hi:=1538009255) (u:=2720642) (v:=2120277) b3392_3968 b3968_4417 (c3392 h0 h1) (c4417 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35682508800=1534690153 :=
  positive_midpoint (a:=35645521920) (b:=35682508800) (c:=35711631360) (lo:=1533168336) (mid:=1534690153) (hi:=1535888978) (u:=1521817) (v:=1198825) b3392_3712 b3712_3968 (c3392 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35667886080=1534088119 :=
  positive_midpoint (a:=35645521920) (b:=35667886080) (c:=35682508800) (lo:=1533168336) (mid:=1534088119) (hi:=1534690153) (u:=919783) (v:=602034) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35660390400=1533779899 :=
  positive_midpoint (a:=35645521920) (b:=35660390400) (c:=35667886080) (lo:=1533168336) (mid:=1533779899) (hi:=1534088119) (u:=611563) (v:=308220) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35652771840=1533466703 :=
  positive_midpoint (a:=35645521920) (b:=35652771840) (c:=35660390400) (lo:=1533168336) (mid:=1533466703) (hi:=1533779899) (u:=298367) (v:=313196) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35675136000=1534386518 :=
  positive_midpoint (a:=35667886080) (b:=35675136000) (c:=35682508800) (lo:=1534088119) (mid:=1534386518) (hi:=1534690153) (u:=298399) (v:=303635) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35697008640=1535286767 :=
  positive_midpoint (a:=35682508800) (b:=35697008640) (c:=35711631360) (lo:=1534690153) (mid:=1535286767) (hi:=1535888978) (u:=596614) (v:=602211) b3712_3840 b3840_3968 (c3712 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35689512960=1534978033 :=
  positive_midpoint (a:=35682508800) (b:=35689512960) (c:=35697008640) (lo:=1534690153) (mid:=1534978033) (hi:=1535286767) (u:=287880) (v:=308734) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35704258560=1535585318 :=
  positive_midpoint (a:=35697008640) (b:=35704258560) (c:=35711631360) (lo:=1535286767) (mid:=1535585318) (hi:=1535888978) (u:=298551) (v:=303660) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35741122560=1537103504 :=
  positive_midpoint (a:=35711631360) (b:=35741122560) (c:=35763118080) (lo:=1535888978) (mid:=1537103504) (hi:=1538009255) (u:=1214526) (v:=905751) b3968_4224 b4224_4417 (c3968 h0 h1) (c4417 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35726131200=1536486474 :=
  positive_midpoint (a:=35711631360) (b:=35726131200) (c:=35741122560) (lo:=1535888978) (mid:=1536486474) (hi:=1537103504) (u:=597496) (v:=617030) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35718758400=1536182406 :=
  positive_midpoint (a:=35711631360) (b:=35718758400) (c:=35726131200) (lo:=1535888978) (mid:=1536182406) (hi:=1536486474) (u:=293428) (v:=304068) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35733626880=1536794927 :=
  positive_midpoint (a:=35726131200) (b:=35733626880) (c:=35741122560) (lo:=1536486474) (mid:=1536794927) (hi:=1537103504) (u:=308453) (v:=308577) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35755745280=1537705805 :=
  positive_midpoint (a:=35741122560) (b:=35755745280) (c:=35763118080) (lo:=1537103504) (mid:=1537705805) (hi:=1538009255) (u:=602301) (v:=303450) b4224_4352 b4352_4417 (c4224 h0 h1) (c4417 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35748495360=1537407041 :=
  positive_midpoint (a:=35741122560) (b:=35748495360) (c:=35755745280) (lo:=1537103504) (mid:=1537407041) (hi:=1537705805) (u:=303537) (v:=298764) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35762995200=1538004240 :=
  positive_midpoint (a:=35755745280) (b:=35762995200) (c:=35763118080) (lo:=1537705805) (mid:=1538004240) (hi:=1538009255) (u:=298435) (v:=5015) b4352_4416 delta4416 (c4352 h0 h1) (c4417 h0 h1) (by decide) (by decide)
end ConfirmedCensus35259801600To35763118080
