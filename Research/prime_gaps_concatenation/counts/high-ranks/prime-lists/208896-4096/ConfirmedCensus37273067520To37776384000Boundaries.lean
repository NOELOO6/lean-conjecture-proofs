module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus37273067520To37776384000Bounds0
import ConfirmedCensus37273067520To37776384000Bounds1
import ConfirmedCensus37273067520To37776384000Bounds10
import ConfirmedCensus37273067520To37776384000Bounds11
import ConfirmedCensus37273067520To37776384000Bounds12
import ConfirmedCensus37273067520To37776384000Bounds13
import ConfirmedCensus37273067520To37776384000Bounds14
import ConfirmedCensus37273067520To37776384000Bounds15
import ConfirmedCensus37273067520To37776384000Bounds16
import ConfirmedCensus37273067520To37776384000Bounds17
import ConfirmedCensus37273067520To37776384000Bounds18
import ConfirmedCensus37273067520To37776384000Bounds19
import ConfirmedCensus37273067520To37776384000Bounds2
import ConfirmedCensus37273067520To37776384000Bounds20
import ConfirmedCensus37273067520To37776384000Bounds21
import ConfirmedCensus37273067520To37776384000Bounds22
import ConfirmedCensus37273067520To37776384000Bounds23
import ConfirmedCensus37273067520To37776384000Bounds24
import ConfirmedCensus37273067520To37776384000Bounds25
import ConfirmedCensus37273067520To37776384000Bounds26
import ConfirmedCensus37273067520To37776384000Bounds27
import ConfirmedCensus37273067520To37776384000Bounds28
import ConfirmedCensus37273067520To37776384000Bounds29
import ConfirmedCensus37273067520To37776384000Bounds3
import ConfirmedCensus37273067520To37776384000Bounds30
import ConfirmedCensus37273067520To37776384000Bounds31
import ConfirmedCensus37273067520To37776384000Bounds32
import ConfirmedCensus37273067520To37776384000Bounds33
import ConfirmedCensus37273067520To37776384000Bounds34
import ConfirmedCensus37273067520To37776384000Bounds35
import ConfirmedCensus37273067520To37776384000Bounds36
import ConfirmedCensus37273067520To37776384000Bounds37
import ConfirmedCensus37273067520To37776384000Bounds38
import ConfirmedCensus37273067520To37776384000Bounds39
import ConfirmedCensus37273067520To37776384000Bounds4
import ConfirmedCensus37273067520To37776384000Bounds40
import ConfirmedCensus37273067520To37776384000Bounds41
import ConfirmedCensus37273067520To37776384000Bounds42
import ConfirmedCensus37273067520To37776384000Bounds43
import ConfirmedCensus37273067520To37776384000Bounds44
import ConfirmedCensus37273067520To37776384000Bounds45
import ConfirmedCensus37273067520To37776384000Bounds46
import ConfirmedCensus37273067520To37776384000Bounds47
import ConfirmedCensus37273067520To37776384000Bounds48
import ConfirmedCensus37273067520To37776384000Bounds49
import ConfirmedCensus37273067520To37776384000Bounds5
import ConfirmedCensus37273067520To37776384000Bounds50
import ConfirmedCensus37273067520To37776384000Bounds51
import ConfirmedCensus37273067520To37776384000Bounds52
import ConfirmedCensus37273067520To37776384000Bounds53
import ConfirmedCensus37273067520To37776384000Bounds54
import ConfirmedCensus37273067520To37776384000Bounds55
import ConfirmedCensus37273067520To37776384000Bounds56
import ConfirmedCensus37273067520To37776384000Bounds57
import ConfirmedCensus37273067520To37776384000Bounds58
import ConfirmedCensus37273067520To37776384000Bounds59
import ConfirmedCensus37273067520To37776384000Bounds6
import ConfirmedCensus37273067520To37776384000Bounds60
import ConfirmedCensus37273067520To37776384000Bounds61
import ConfirmedCensus37273067520To37776384000Bounds62
import ConfirmedCensus37273067520To37776384000Bounds63
import ConfirmedCensus37273067520To37776384000Bounds64
import ConfirmedCensus37273067520To37776384000Bounds65
import ConfirmedCensus37273067520To37776384000Bounds66
import ConfirmedCensus37273067520To37776384000Bounds67
import ConfirmedCensus37273067520To37776384000Bounds68
import ConfirmedCensus37273067520To37776384000Bounds7
import ConfirmedCensus37273067520To37776384000Bounds8
import ConfirmedCensus37273067520To37776384000Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37273067520To37776384000
theorem b0_128 : Nat.count Nat.Prime 37273067520+600453 ≤ Nat.count Nat.Prime 37287690240 :=
  join_positive_delta (a:=37273067520) (b:=37280440320) (c:=37287690240) (u:=302147) (v:=298306) (w:=600453) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 37273067520+908548 ≤ Nat.count Nat.Prime 37295185920 :=
  join_positive_delta (a:=37273067520) (b:=37287690240) (c:=37295185920) (u:=600453) (v:=308095) (w:=908548) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 37295185920+615860 ≤ Nat.count Nat.Prime 37310177280 :=
  join_positive_delta (a:=37295185920) (b:=37302804480) (c:=37310177280) (u:=313022) (v:=302838) (w:=615860) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 37273067520+1524408 ≤ Nat.count Nat.Prime 37310177280 :=
  join_positive_delta (a:=37273067520) (b:=37295185920) (c:=37310177280) (u:=908548) (v:=615860) (w:=1524408) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 37310177280+616128 ≤ Nat.count Nat.Prime 37325168640 :=
  join_positive_delta (a:=37310177280) (b:=37317795840) (c:=37325168640) (u:=313068) (v:=303060) (w:=616128) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 37325168640+590614 ≤ Nat.count Nat.Prime 37339545600 :=
  join_positive_delta (a:=37325168640) (b:=37332172800) (c:=37339545600) (u:=287770) (v:=302844) (w:=590614) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 37310177280+1206742 ≤ Nat.count Nat.Prime 37339545600 :=
  join_positive_delta (a:=37310177280) (b:=37325168640) (c:=37339545600) (u:=616128) (v:=590614) (w:=1206742) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 37273067520+2731150 ≤ Nat.count Nat.Prime 37339545600 :=
  join_positive_delta (a:=37273067520) (b:=37310177280) (c:=37339545600) (u:=1524408) (v:=1206742) (w:=2731150) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 37339545600+580510 ≤ Nat.count Nat.Prime 37353676800 :=
  join_positive_delta (a:=37339545600) (b:=37346672640) (c:=37353676800) (u:=292831) (v:=287679) (w:=580510) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 37339545600+878402 ≤ Nat.count Nat.Prime 37360926720 :=
  join_positive_delta (a:=37339545600) (b:=37353676800) (c:=37360926720) (u:=580510) (v:=297892) (w:=878402) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 37360926720+585799 ≤ Nat.count Nat.Prime 37375180800 :=
  join_positive_delta (a:=37360926720) (b:=37367930880) (c:=37375180800) (u:=287740) (v:=298059) (w:=585799) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 37339545600+1464201 ≤ Nat.count Nat.Prime 37375180800 :=
  join_positive_delta (a:=37339545600) (b:=37360926720) (c:=37375180800) (u:=878402) (v:=585799) (w:=1464201) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 37375180800+585168 ≤ Nat.count Nat.Prime 37389434880 :=
  join_positive_delta (a:=37375180800) (b:=37382184960) (c:=37389434880) (u:=287864) (v:=297304) (w:=585168) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 37389434880+587398 ≤ Nat.count Nat.Prime 37403732145 :=
  join_positive_delta (a:=37389434880) (b:=37396561920) (c:=37403732145) (u:=292980) (v:=294418) (w:=587398) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 37375180800+1172566 ≤ Nat.count Nat.Prime 37403732145 :=
  join_positive_delta (a:=37375180800) (b:=37389434880) (c:=37403732145) (u:=585168) (v:=587398) (w:=1172566) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 37339545600+2636767 ≤ Nat.count Nat.Prime 37403732145 :=
  join_positive_delta (a:=37339545600) (b:=37375180800) (c:=37403732145) (u:=1464201) (v:=1172566) (w:=2636767) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 37273067520+5367917 ≤ Nat.count Nat.Prime 37403732145 :=
  join_positive_delta (a:=37273067520) (b:=37339545600) (c:=37403732145) (u:=2731150) (v:=2636767) (w:=5367917) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 37403732145+602975 ≤ Nat.count Nat.Prime 37418434560 :=
  join_positive_delta (a:=37403732145) (b:=37411061760) (c:=37418434560) (u:=300415) (v:=302560) (w:=602975) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 37403732145+895691 ≤ Nat.count Nat.Prime 37425561600 :=
  join_positive_delta (a:=37403732145) (b:=37418434560) (c:=37425561600) (u:=602975) (v:=292716) (w:=895691) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 37425561600+605903 ≤ Nat.count Nat.Prime 37440307200 :=
  join_positive_delta (a:=37425561600) (b:=37433057280) (c:=37440307200) (u:=307854) (v:=298049) (w:=605903) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 37403732145+1501594 ≤ Nat.count Nat.Prime 37440307200 :=
  join_positive_delta (a:=37403732145) (b:=37425561600) (c:=37440307200) (u:=895691) (v:=605903) (w:=1501594) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 37440307200+620751 ≤ Nat.count Nat.Prime 37455421440 :=
  join_positive_delta (a:=37440307200) (b:=37447994099) (c:=37455421440) (u:=315519) (v:=305232) (w:=620751) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 37455421440+580413 ≤ Nat.count Nat.Prime 37469552640 :=
  join_positive_delta (a:=37455421440) (b:=37462548480) (c:=37469552640) (u:=292274) (v:=288139) (w:=580413) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 37440307200+1201164 ≤ Nat.count Nat.Prime 37469552640 :=
  join_positive_delta (a:=37440307200) (b:=37455421440) (c:=37469552640) (u:=620751) (v:=580413) (w:=1201164) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 37403732145+2702758 ≤ Nat.count Nat.Prime 37469552640 :=
  join_positive_delta (a:=37403732145) (b:=37440307200) (c:=37469552640) (u:=1501594) (v:=1201164) (w:=2702758) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 37469552640+610948 ≤ Nat.count Nat.Prime 37484421120 :=
  join_positive_delta (a:=37469552640) (b:=37476925440) (c:=37484421120) (u:=302887) (v:=308061) (w:=610948) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 37484421120+595358 ≤ Nat.count Nat.Prime 37498920960 :=
  join_positive_delta (a:=37484421120) (b:=37492039680) (c:=37498920960) (u:=312825) (v:=282533) (w:=595358) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 37469552640+1206306 ≤ Nat.count Nat.Prime 37498920960 :=
  join_positive_delta (a:=37469552640) (b:=37484421120) (c:=37498920960) (u:=610948) (v:=595358) (w:=1206306) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 37498920960+605567 ≤ Nat.count Nat.Prime 37513666560 :=
  join_positive_delta (a:=37498920960) (b:=37506170880) (c:=37513666560) (u:=297734) (v:=307833) (w:=605567) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 37513666560+615491 ≤ Nat.count Nat.Prime 37528657920 :=
  join_positive_delta (a:=37513666560) (b:=37521285120) (c:=37528657920) (u:=312938) (v:=302553) (w:=615491) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 37498920960+1221058 ≤ Nat.count Nat.Prime 37528657920 :=
  join_positive_delta (a:=37498920960) (b:=37513666560) (c:=37528657920) (u:=605567) (v:=615491) (w:=1221058) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 37469552640+2427364 ≤ Nat.count Nat.Prime 37528657920 :=
  join_positive_delta (a:=37469552640) (b:=37498920960) (c:=37528657920) (u:=1206306) (v:=1221058) (w:=2427364) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 37403732145+5130122 ≤ Nat.count Nat.Prime 37528657920 :=
  join_positive_delta (a:=37403732145) (b:=37469552640) (c:=37528657920) (u:=2702758) (v:=2427364) (w:=5130122) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 37273067520+10498039 ≤ Nat.count Nat.Prime 37528657920 :=
  join_positive_delta (a:=37273067520) (b:=37403732145) (c:=37528657920) (u:=5367917) (v:=5130122) (w:=10498039) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 37528657920+605725 ≤ Nat.count Nat.Prime 37543403520 :=
  join_positive_delta (a:=37528657920) (b:=37536030720) (c:=37543403520) (u:=302558) (v:=303167) (w:=605725) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 37528657920+913593 ≤ Nat.count Nat.Prime 37550899200 :=
  join_positive_delta (a:=37528657920) (b:=37543403520) (c:=37550899200) (u:=605725) (v:=307868) (w:=913593) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 37550899200+605333 ≤ Nat.count Nat.Prime 37565644800 :=
  join_positive_delta (a:=37550899200) (b:=37558026240) (c:=37565644800) (u:=292121) (v:=313212) (w:=605333) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 37528657920+1518926 ≤ Nat.count Nat.Prime 37565644800 :=
  join_positive_delta (a:=37528657920) (b:=37550899200) (c:=37565644800) (u:=913593) (v:=605333) (w:=1518926) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 37565644800+600642 ≤ Nat.count Nat.Prime 37580267520 :=
  join_positive_delta (a:=37565644800) (b:=37573017600) (c:=37580267520) (u:=302656) (v:=297986) (w:=600642) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 37580267520+580283 ≤ Nat.count Nat.Prime 37594398720 :=
  join_positive_delta (a:=37580267520) (b:=37587271680) (c:=37594398720) (u:=287914) (v:=292369) (w:=580283) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 37565644800+1180925 ≤ Nat.count Nat.Prime 37594398720 :=
  join_positive_delta (a:=37565644800) (b:=37580267520) (c:=37594398720) (u:=600642) (v:=580283) (w:=1180925) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 37528657920+2699851 ≤ Nat.count Nat.Prime 37594398720 :=
  join_positive_delta (a:=37528657920) (b:=37565644800) (c:=37594398720) (u:=1518926) (v:=1180925) (w:=2699851) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 37594398720+621005 ≤ Nat.count Nat.Prime 37609512960 :=
  join_positive_delta (a:=37594398720) (b:=37601894400) (c:=37609512960) (u:=308263) (v:=312742) (w:=621005) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 37609512960+595441 ≤ Nat.count Nat.Prime 37624012800 :=
  join_positive_delta (a:=37609512960) (b:=37616640000) (c:=37624012800) (u:=292808) (v:=302633) (w:=595441) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 37594398720+1216446 ≤ Nat.count Nat.Prime 37624012800 :=
  join_positive_delta (a:=37594398720) (b:=37609512960) (c:=37624012800) (u:=621005) (v:=595441) (w:=1216446) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 37624012800+595590 ≤ Nat.count Nat.Prime 37638512640 :=
  join_positive_delta (a:=37624012800) (b:=37631262720) (c:=37638512640) (u:=297827) (v:=297763) (w:=595590) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 37638512640+620685 ≤ Nat.count Nat.Prime 37653626880 :=
  join_positive_delta (a:=37638512640) (b:=37646376960) (c:=37653626880) (u:=323191) (v:=297494) (w:=620685) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 37624012800+1216275 ≤ Nat.count Nat.Prime 37653626880 :=
  join_positive_delta (a:=37624012800) (b:=37638512640) (c:=37653626880) (u:=595590) (v:=620685) (w:=1216275) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 37594398720+2432721 ≤ Nat.count Nat.Prime 37653626880 :=
  join_positive_delta (a:=37594398720) (b:=37624012800) (c:=37653626880) (u:=1216446) (v:=1216275) (w:=2432721) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 37528657920+5132572 ≤ Nat.count Nat.Prime 37653626880 :=
  join_positive_delta (a:=37528657920) (b:=37594398720) (c:=37653626880) (u:=2699851) (v:=2432721) (w:=5132572) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 37653626880+595437 ≤ Nat.count Nat.Prime 37668126720 :=
  join_positive_delta (a:=37653626880) (b:=37660753920) (c:=37668126720) (u:=292284) (v:=303153) (w:=595437) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 37653626880+898350 ≤ Nat.count Nat.Prime 37675499520 :=
  join_positive_delta (a:=37653626880) (b:=37668126720) (c:=37675499520) (u:=595437) (v:=302913) (w:=898350) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 37675499520+605426 ≤ Nat.count Nat.Prime 37690245120 :=
  join_positive_delta (a:=37675499520) (b:=37682749440) (c:=37690245120) (u:=297802) (v:=307624) (w:=605426) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 37653626880+1503776 ≤ Nat.count Nat.Prime 37690245120 :=
  join_positive_delta (a:=37653626880) (b:=37675499520) (c:=37690245120) (u:=898350) (v:=605426) (w:=1503776) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 37690245120+600715 ≤ Nat.count Nat.Prime 37704867840 :=
  join_positive_delta (a:=37690245120) (b:=37697617920) (c:=37704867840) (u:=303329) (v:=297386) (w:=600715) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 37704867840+595825 ≤ Nat.count Nat.Prime 37719367680 :=
  join_positive_delta (a:=37704867840) (b:=37712363520) (c:=37719367680) (u:=308399) (v:=287426) (w:=595825) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 37690245120+1196540 ≤ Nat.count Nat.Prime 37719367680 :=
  join_positive_delta (a:=37690245120) (b:=37704867840) (c:=37719367680) (u:=600715) (v:=595825) (w:=1196540) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 37653626880+2700316 ≤ Nat.count Nat.Prime 37719367680 :=
  join_positive_delta (a:=37653626880) (b:=37690245120) (c:=37719367680) (u:=1503776) (v:=1196540) (w:=2700316) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 37719367680+620510 ≤ Nat.count Nat.Prime 37734481920 :=
  join_positive_delta (a:=37719367680) (b:=37726863360) (c:=37734481920) (u:=307796) (v:=312714) (w:=620510) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 37734481920+595133 ≤ Nat.count Nat.Prime 37748981760 :=
  join_positive_delta (a:=37734481920) (b:=37741608960) (c:=37748981760) (u:=292352) (v:=302781) (w:=595133) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 37719367680+1215643 ≤ Nat.count Nat.Prime 37748981760 :=
  join_positive_delta (a:=37719367680) (b:=37734481920) (c:=37748981760) (u:=620510) (v:=595133) (w:=1215643) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 37748981760+599881 ≤ Nat.count Nat.Prime 37763604480 :=
  join_positive_delta (a:=37748981760) (b:=37756231680) (c:=37763604480) (u:=297620) (v:=302261) (w:=599881) b4160_4224 b4224_4288 (by decide)
theorem b4288_4403 : Nat.count Nat.Prime 37763604480+524940 ≤ Nat.count Nat.Prime 37776384000 :=
  join_positive_delta (a:=37763604480) (b:=37770608640) (c:=37776384000) (u:=288223) (v:=236717) (w:=524940) b4288_4352 b4352_4403 (by decide)
theorem b4160_4403 : Nat.count Nat.Prime 37748981760+1124821 ≤ Nat.count Nat.Prime 37776384000 :=
  join_positive_delta (a:=37748981760) (b:=37763604480) (c:=37776384000) (u:=599881) (v:=524940) (w:=1124821) b4160_4288 b4288_4403 (by decide)
theorem b3904_4403 : Nat.count Nat.Prime 37719367680+2340464 ≤ Nat.count Nat.Prime 37776384000 :=
  join_positive_delta (a:=37719367680) (b:=37748981760) (c:=37776384000) (u:=1215643) (v:=1124821) (w:=2340464) b3904_4160 b4160_4403 (by decide)
theorem b3328_4403 : Nat.count Nat.Prime 37653626880+5040780 ≤ Nat.count Nat.Prime 37776384000 :=
  join_positive_delta (a:=37653626880) (b:=37719367680) (c:=37776384000) (u:=2700316) (v:=2340464) (w:=5040780) b3328_3904 b3904_4403 (by decide)
theorem b2240_4403 : Nat.count Nat.Prime 37528657920+10173352 ≤ Nat.count Nat.Prime 37776384000 :=
  join_positive_delta (a:=37528657920) (b:=37653626880) (c:=37776384000) (u:=5132572) (v:=5040780) (w:=10173352) b2240_3328 b3328_4403 (by decide)
theorem b0_4403 : Nat.count Nat.Prime 37273067520+20671391 ≤ Nat.count Nat.Prime 37776384000 :=
  join_positive_delta (a:=37273067520) (b:=37528657920) (c:=37776384000) (u:=10498039) (v:=10173352) (w:=20671391) b0_2240 b2240_4403 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37273067520=1600093325 := h0
theorem c4403 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37776384000=1620764716 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37528657920=1610591364 :=
  positive_midpoint (a:=37273067520) (b:=37528657920) (c:=37776384000) (lo:=1600093325) (mid:=1610591364) (hi:=1620764716) (u:=10498039) (v:=10173352) b0_2240 b2240_4403 (c0 h0 h1) (c4403 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37403732145=1605461242 :=
  positive_midpoint (a:=37273067520) (b:=37403732145) (c:=37528657920) (lo:=1600093325) (mid:=1605461242) (hi:=1610591364) (u:=5367917) (v:=5130122) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37339545600=1602824475 :=
  positive_midpoint (a:=37273067520) (b:=37339545600) (c:=37403732145) (lo:=1600093325) (mid:=1602824475) (hi:=1605461242) (u:=2731150) (v:=2636767) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37310177280=1601617733 :=
  positive_midpoint (a:=37273067520) (b:=37310177280) (c:=37339545600) (lo:=1600093325) (mid:=1601617733) (hi:=1602824475) (u:=1524408) (v:=1206742) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37295185920=1601001873 :=
  positive_midpoint (a:=37273067520) (b:=37295185920) (c:=37310177280) (lo:=1600093325) (mid:=1601001873) (hi:=1601617733) (u:=908548) (v:=615860) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37287690240=1600693778 :=
  positive_midpoint (a:=37273067520) (b:=37287690240) (c:=37295185920) (lo:=1600093325) (mid:=1600693778) (hi:=1601001873) (u:=600453) (v:=308095) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37280440320=1600395472 :=
  positive_midpoint (a:=37273067520) (b:=37280440320) (c:=37287690240) (lo:=1600093325) (mid:=1600395472) (hi:=1600693778) (u:=302147) (v:=298306) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37302804480=1601314895 :=
  positive_midpoint (a:=37295185920) (b:=37302804480) (c:=37310177280) (lo:=1601001873) (mid:=1601314895) (hi:=1601617733) (u:=313022) (v:=302838) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37325168640=1602233861 :=
  positive_midpoint (a:=37310177280) (b:=37325168640) (c:=37339545600) (lo:=1601617733) (mid:=1602233861) (hi:=1602824475) (u:=616128) (v:=590614) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37317795840=1601930801 :=
  positive_midpoint (a:=37310177280) (b:=37317795840) (c:=37325168640) (lo:=1601617733) (mid:=1601930801) (hi:=1602233861) (u:=313068) (v:=303060) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37332172800=1602521631 :=
  positive_midpoint (a:=37325168640) (b:=37332172800) (c:=37339545600) (lo:=1602233861) (mid:=1602521631) (hi:=1602824475) (u:=287770) (v:=302844) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37375180800=1604288676 :=
  positive_midpoint (a:=37339545600) (b:=37375180800) (c:=37403732145) (lo:=1602824475) (mid:=1604288676) (hi:=1605461242) (u:=1464201) (v:=1172566) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37360926720=1603702877 :=
  positive_midpoint (a:=37339545600) (b:=37360926720) (c:=37375180800) (lo:=1602824475) (mid:=1603702877) (hi:=1604288676) (u:=878402) (v:=585799) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37353676800=1603404985 :=
  positive_midpoint (a:=37339545600) (b:=37353676800) (c:=37360926720) (lo:=1602824475) (mid:=1603404985) (hi:=1603702877) (u:=580510) (v:=297892) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37346672640=1603117306 :=
  positive_midpoint (a:=37339545600) (b:=37346672640) (c:=37353676800) (lo:=1602824475) (mid:=1603117306) (hi:=1603404985) (u:=292831) (v:=287679) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37367930880=1603990617 :=
  positive_midpoint (a:=37360926720) (b:=37367930880) (c:=37375180800) (lo:=1603702877) (mid:=1603990617) (hi:=1604288676) (u:=287740) (v:=298059) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37389434880=1604873844 :=
  positive_midpoint (a:=37375180800) (b:=37389434880) (c:=37403732145) (lo:=1604288676) (mid:=1604873844) (hi:=1605461242) (u:=585168) (v:=587398) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37382184960=1604576540 :=
  positive_midpoint (a:=37375180800) (b:=37382184960) (c:=37389434880) (lo:=1604288676) (mid:=1604576540) (hi:=1604873844) (u:=287864) (v:=297304) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37396561920=1605166824 :=
  positive_midpoint (a:=37389434880) (b:=37396561920) (c:=37403732145) (lo:=1604873844) (mid:=1605166824) (hi:=1605461242) (u:=292980) (v:=294418) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37469552640=1608164000 :=
  positive_midpoint (a:=37403732145) (b:=37469552640) (c:=37528657920) (lo:=1605461242) (mid:=1608164000) (hi:=1610591364) (u:=2702758) (v:=2427364) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37440307200=1606962836 :=
  positive_midpoint (a:=37403732145) (b:=37440307200) (c:=37469552640) (lo:=1605461242) (mid:=1606962836) (hi:=1608164000) (u:=1501594) (v:=1201164) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37425561600=1606356933 :=
  positive_midpoint (a:=37403732145) (b:=37425561600) (c:=37440307200) (lo:=1605461242) (mid:=1606356933) (hi:=1606962836) (u:=895691) (v:=605903) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37418434560=1606064217 :=
  positive_midpoint (a:=37403732145) (b:=37418434560) (c:=37425561600) (lo:=1605461242) (mid:=1606064217) (hi:=1606356933) (u:=602975) (v:=292716) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37411061760=1605761657 :=
  positive_midpoint (a:=37403732145) (b:=37411061760) (c:=37418434560) (lo:=1605461242) (mid:=1605761657) (hi:=1606064217) (u:=300415) (v:=302560) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37433057280=1606664787 :=
  positive_midpoint (a:=37425561600) (b:=37433057280) (c:=37440307200) (lo:=1606356933) (mid:=1606664787) (hi:=1606962836) (u:=307854) (v:=298049) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37455421440=1607583587 :=
  positive_midpoint (a:=37440307200) (b:=37455421440) (c:=37469552640) (lo:=1606962836) (mid:=1607583587) (hi:=1608164000) (u:=620751) (v:=580413) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37447994099=1607278355 :=
  positive_midpoint (a:=37440307200) (b:=37447994099) (c:=37455421440) (lo:=1606962836) (mid:=1607278355) (hi:=1607583587) (u:=315519) (v:=305232) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37462548480=1607875861 :=
  positive_midpoint (a:=37455421440) (b:=37462548480) (c:=37469552640) (lo:=1607583587) (mid:=1607875861) (hi:=1608164000) (u:=292274) (v:=288139) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37498920960=1609370306 :=
  positive_midpoint (a:=37469552640) (b:=37498920960) (c:=37528657920) (lo:=1608164000) (mid:=1609370306) (hi:=1610591364) (u:=1206306) (v:=1221058) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37484421120=1608774948 :=
  positive_midpoint (a:=37469552640) (b:=37484421120) (c:=37498920960) (lo:=1608164000) (mid:=1608774948) (hi:=1609370306) (u:=610948) (v:=595358) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37476925440=1608466887 :=
  positive_midpoint (a:=37469552640) (b:=37476925440) (c:=37484421120) (lo:=1608164000) (mid:=1608466887) (hi:=1608774948) (u:=302887) (v:=308061) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37492039680=1609087773 :=
  positive_midpoint (a:=37484421120) (b:=37492039680) (c:=37498920960) (lo:=1608774948) (mid:=1609087773) (hi:=1609370306) (u:=312825) (v:=282533) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37513666560=1609975873 :=
  positive_midpoint (a:=37498920960) (b:=37513666560) (c:=37528657920) (lo:=1609370306) (mid:=1609975873) (hi:=1610591364) (u:=605567) (v:=615491) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37506170880=1609668040 :=
  positive_midpoint (a:=37498920960) (b:=37506170880) (c:=37513666560) (lo:=1609370306) (mid:=1609668040) (hi:=1609975873) (u:=297734) (v:=307833) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37521285120=1610288811 :=
  positive_midpoint (a:=37513666560) (b:=37521285120) (c:=37528657920) (lo:=1609975873) (mid:=1610288811) (hi:=1610591364) (u:=312938) (v:=302553) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37653626880=1615723936 :=
  positive_midpoint (a:=37528657920) (b:=37653626880) (c:=37776384000) (lo:=1610591364) (mid:=1615723936) (hi:=1620764716) (u:=5132572) (v:=5040780) b2240_3328 b3328_4403 (c2240 h0 h1) (c4403 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37594398720=1613291215 :=
  positive_midpoint (a:=37528657920) (b:=37594398720) (c:=37653626880) (lo:=1610591364) (mid:=1613291215) (hi:=1615723936) (u:=2699851) (v:=2432721) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37565644800=1612110290 :=
  positive_midpoint (a:=37528657920) (b:=37565644800) (c:=37594398720) (lo:=1610591364) (mid:=1612110290) (hi:=1613291215) (u:=1518926) (v:=1180925) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37550899200=1611504957 :=
  positive_midpoint (a:=37528657920) (b:=37550899200) (c:=37565644800) (lo:=1610591364) (mid:=1611504957) (hi:=1612110290) (u:=913593) (v:=605333) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37543403520=1611197089 :=
  positive_midpoint (a:=37528657920) (b:=37543403520) (c:=37550899200) (lo:=1610591364) (mid:=1611197089) (hi:=1611504957) (u:=605725) (v:=307868) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37536030720=1610893922 :=
  positive_midpoint (a:=37528657920) (b:=37536030720) (c:=37543403520) (lo:=1610591364) (mid:=1610893922) (hi:=1611197089) (u:=302558) (v:=303167) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37558026240=1611797078 :=
  positive_midpoint (a:=37550899200) (b:=37558026240) (c:=37565644800) (lo:=1611504957) (mid:=1611797078) (hi:=1612110290) (u:=292121) (v:=313212) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37580267520=1612710932 :=
  positive_midpoint (a:=37565644800) (b:=37580267520) (c:=37594398720) (lo:=1612110290) (mid:=1612710932) (hi:=1613291215) (u:=600642) (v:=580283) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37573017600=1612412946 :=
  positive_midpoint (a:=37565644800) (b:=37573017600) (c:=37580267520) (lo:=1612110290) (mid:=1612412946) (hi:=1612710932) (u:=302656) (v:=297986) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37587271680=1612998846 :=
  positive_midpoint (a:=37580267520) (b:=37587271680) (c:=37594398720) (lo:=1612710932) (mid:=1612998846) (hi:=1613291215) (u:=287914) (v:=292369) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37624012800=1614507661 :=
  positive_midpoint (a:=37594398720) (b:=37624012800) (c:=37653626880) (lo:=1613291215) (mid:=1614507661) (hi:=1615723936) (u:=1216446) (v:=1216275) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37609512960=1613912220 :=
  positive_midpoint (a:=37594398720) (b:=37609512960) (c:=37624012800) (lo:=1613291215) (mid:=1613912220) (hi:=1614507661) (u:=621005) (v:=595441) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37601894400=1613599478 :=
  positive_midpoint (a:=37594398720) (b:=37601894400) (c:=37609512960) (lo:=1613291215) (mid:=1613599478) (hi:=1613912220) (u:=308263) (v:=312742) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37616640000=1614205028 :=
  positive_midpoint (a:=37609512960) (b:=37616640000) (c:=37624012800) (lo:=1613912220) (mid:=1614205028) (hi:=1614507661) (u:=292808) (v:=302633) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37638512640=1615103251 :=
  positive_midpoint (a:=37624012800) (b:=37638512640) (c:=37653626880) (lo:=1614507661) (mid:=1615103251) (hi:=1615723936) (u:=595590) (v:=620685) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37631262720=1614805488 :=
  positive_midpoint (a:=37624012800) (b:=37631262720) (c:=37638512640) (lo:=1614507661) (mid:=1614805488) (hi:=1615103251) (u:=297827) (v:=297763) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37646376960=1615426442 :=
  positive_midpoint (a:=37638512640) (b:=37646376960) (c:=37653626880) (lo:=1615103251) (mid:=1615426442) (hi:=1615723936) (u:=323191) (v:=297494) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37719367680=1618424252 :=
  positive_midpoint (a:=37653626880) (b:=37719367680) (c:=37776384000) (lo:=1615723936) (mid:=1618424252) (hi:=1620764716) (u:=2700316) (v:=2340464) b3328_3904 b3904_4403 (c3328 h0 h1) (c4403 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37690245120=1617227712 :=
  positive_midpoint (a:=37653626880) (b:=37690245120) (c:=37719367680) (lo:=1615723936) (mid:=1617227712) (hi:=1618424252) (u:=1503776) (v:=1196540) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37675499520=1616622286 :=
  positive_midpoint (a:=37653626880) (b:=37675499520) (c:=37690245120) (lo:=1615723936) (mid:=1616622286) (hi:=1617227712) (u:=898350) (v:=605426) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37668126720=1616319373 :=
  positive_midpoint (a:=37653626880) (b:=37668126720) (c:=37675499520) (lo:=1615723936) (mid:=1616319373) (hi:=1616622286) (u:=595437) (v:=302913) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37660753920=1616016220 :=
  positive_midpoint (a:=37653626880) (b:=37660753920) (c:=37668126720) (lo:=1615723936) (mid:=1616016220) (hi:=1616319373) (u:=292284) (v:=303153) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37682749440=1616920088 :=
  positive_midpoint (a:=37675499520) (b:=37682749440) (c:=37690245120) (lo:=1616622286) (mid:=1616920088) (hi:=1617227712) (u:=297802) (v:=307624) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37704867840=1617828427 :=
  positive_midpoint (a:=37690245120) (b:=37704867840) (c:=37719367680) (lo:=1617227712) (mid:=1617828427) (hi:=1618424252) (u:=600715) (v:=595825) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37697617920=1617531041 :=
  positive_midpoint (a:=37690245120) (b:=37697617920) (c:=37704867840) (lo:=1617227712) (mid:=1617531041) (hi:=1617828427) (u:=303329) (v:=297386) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37712363520=1618136826 :=
  positive_midpoint (a:=37704867840) (b:=37712363520) (c:=37719367680) (lo:=1617828427) (mid:=1618136826) (hi:=1618424252) (u:=308399) (v:=287426) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37748981760=1619639895 :=
  positive_midpoint (a:=37719367680) (b:=37748981760) (c:=37776384000) (lo:=1618424252) (mid:=1619639895) (hi:=1620764716) (u:=1215643) (v:=1124821) b3904_4160 b4160_4403 (c3904 h0 h1) (c4403 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37734481920=1619044762 :=
  positive_midpoint (a:=37719367680) (b:=37734481920) (c:=37748981760) (lo:=1618424252) (mid:=1619044762) (hi:=1619639895) (u:=620510) (v:=595133) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37726863360=1618732048 :=
  positive_midpoint (a:=37719367680) (b:=37726863360) (c:=37734481920) (lo:=1618424252) (mid:=1618732048) (hi:=1619044762) (u:=307796) (v:=312714) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37741608960=1619337114 :=
  positive_midpoint (a:=37734481920) (b:=37741608960) (c:=37748981760) (lo:=1619044762) (mid:=1619337114) (hi:=1619639895) (u:=292352) (v:=302781) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37763604480=1620239776 :=
  positive_midpoint (a:=37748981760) (b:=37763604480) (c:=37776384000) (lo:=1619639895) (mid:=1620239776) (hi:=1620764716) (u:=599881) (v:=524940) b4160_4288 b4288_4403 (c4160 h0 h1) (c4403 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37756231680=1619937515 :=
  positive_midpoint (a:=37748981760) (b:=37756231680) (c:=37763604480) (lo:=1619639895) (mid:=1619937515) (hi:=1620239776) (u:=297620) (v:=302261) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 37273067520=1600093325) (h1 : Nat.count Nat.Prime 37776384000=1620764716) : Nat.count Nat.Prime 37770608640=1620527999 :=
  positive_midpoint (a:=37763604480) (b:=37770608640) (c:=37776384000) (lo:=1620239776) (mid:=1620527999) (hi:=1620764716) (u:=288223) (v:=236717) b4288_4352 b4352_4403 (c4288 h0 h1) (c4403 h0 h1) (by decide) (by decide)
end ConfirmedCensus37273067520To37776384000
