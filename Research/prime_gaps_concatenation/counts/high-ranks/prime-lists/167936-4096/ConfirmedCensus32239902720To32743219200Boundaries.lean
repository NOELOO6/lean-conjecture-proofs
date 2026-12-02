module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32239902720To32743219200Bounds0
import ConfirmedCensus32239902720To32743219200Bounds1
import ConfirmedCensus32239902720To32743219200Bounds10
import ConfirmedCensus32239902720To32743219200Bounds11
import ConfirmedCensus32239902720To32743219200Bounds12
import ConfirmedCensus32239902720To32743219200Bounds13
import ConfirmedCensus32239902720To32743219200Bounds14
import ConfirmedCensus32239902720To32743219200Bounds15
import ConfirmedCensus32239902720To32743219200Bounds16
import ConfirmedCensus32239902720To32743219200Bounds17
import ConfirmedCensus32239902720To32743219200Bounds18
import ConfirmedCensus32239902720To32743219200Bounds19
import ConfirmedCensus32239902720To32743219200Bounds2
import ConfirmedCensus32239902720To32743219200Bounds20
import ConfirmedCensus32239902720To32743219200Bounds21
import ConfirmedCensus32239902720To32743219200Bounds22
import ConfirmedCensus32239902720To32743219200Bounds23
import ConfirmedCensus32239902720To32743219200Bounds24
import ConfirmedCensus32239902720To32743219200Bounds25
import ConfirmedCensus32239902720To32743219200Bounds26
import ConfirmedCensus32239902720To32743219200Bounds27
import ConfirmedCensus32239902720To32743219200Bounds28
import ConfirmedCensus32239902720To32743219200Bounds29
import ConfirmedCensus32239902720To32743219200Bounds3
import ConfirmedCensus32239902720To32743219200Bounds30
import ConfirmedCensus32239902720To32743219200Bounds31
import ConfirmedCensus32239902720To32743219200Bounds32
import ConfirmedCensus32239902720To32743219200Bounds33
import ConfirmedCensus32239902720To32743219200Bounds34
import ConfirmedCensus32239902720To32743219200Bounds35
import ConfirmedCensus32239902720To32743219200Bounds36
import ConfirmedCensus32239902720To32743219200Bounds37
import ConfirmedCensus32239902720To32743219200Bounds38
import ConfirmedCensus32239902720To32743219200Bounds39
import ConfirmedCensus32239902720To32743219200Bounds4
import ConfirmedCensus32239902720To32743219200Bounds40
import ConfirmedCensus32239902720To32743219200Bounds41
import ConfirmedCensus32239902720To32743219200Bounds42
import ConfirmedCensus32239902720To32743219200Bounds43
import ConfirmedCensus32239902720To32743219200Bounds44
import ConfirmedCensus32239902720To32743219200Bounds45
import ConfirmedCensus32239902720To32743219200Bounds46
import ConfirmedCensus32239902720To32743219200Bounds47
import ConfirmedCensus32239902720To32743219200Bounds48
import ConfirmedCensus32239902720To32743219200Bounds49
import ConfirmedCensus32239902720To32743219200Bounds5
import ConfirmedCensus32239902720To32743219200Bounds50
import ConfirmedCensus32239902720To32743219200Bounds51
import ConfirmedCensus32239902720To32743219200Bounds52
import ConfirmedCensus32239902720To32743219200Bounds53
import ConfirmedCensus32239902720To32743219200Bounds54
import ConfirmedCensus32239902720To32743219200Bounds55
import ConfirmedCensus32239902720To32743219200Bounds56
import ConfirmedCensus32239902720To32743219200Bounds57
import ConfirmedCensus32239902720To32743219200Bounds58
import ConfirmedCensus32239902720To32743219200Bounds59
import ConfirmedCensus32239902720To32743219200Bounds6
import ConfirmedCensus32239902720To32743219200Bounds60
import ConfirmedCensus32239902720To32743219200Bounds61
import ConfirmedCensus32239902720To32743219200Bounds62
import ConfirmedCensus32239902720To32743219200Bounds63
import ConfirmedCensus32239902720To32743219200Bounds64
import ConfirmedCensus32239902720To32743219200Bounds65
import ConfirmedCensus32239902720To32743219200Bounds66
import ConfirmedCensus32239902720To32743219200Bounds67
import ConfirmedCensus32239902720To32743219200Bounds68
import ConfirmedCensus32239902720To32743219200Bounds69
import ConfirmedCensus32239902720To32743219200Bounds7
import ConfirmedCensus32239902720To32743219200Bounds8
import ConfirmedCensus32239902720To32743219200Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32239902720To32743219200
theorem b0_128 : Nat.count Nat.Prime 32239902720+599335 ≤ Nat.count Nat.Prime 32254402560 :=
  join_positive_delta (a:=32239902720) (b:=32247152640) (c:=32254402560) (u:=299696) (v:=299639) (w:=599335) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 32239902720+898979 ≤ Nat.count Nat.Prime 32261652480 :=
  join_positive_delta (a:=32239902720) (b:=32254402560) (c:=32261652480) (u:=599335) (v:=299644) (w:=898979) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 32261652480+610430 ≤ Nat.count Nat.Prime 32276398080 :=
  join_positive_delta (a:=32261652480) (b:=32269025280) (c:=32276398080) (u:=304996) (v:=305434) (w:=610430) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 32239902720+1509409 ≤ Nat.count Nat.Prime 32276398080 :=
  join_positive_delta (a:=32239902720) (b:=32261652480) (c:=32276398080) (u:=898979) (v:=610430) (w:=1509409) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 32276398080+599123 ≤ Nat.count Nat.Prime 32290897920 :=
  join_positive_delta (a:=32276398080) (b:=32283525120) (c:=32290897920) (u:=294668) (v:=304455) (w:=599123) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 32290897920+593752 ≤ Nat.count Nat.Prime 32305274880 :=
  join_positive_delta (a:=32290897920) (b:=32298024960) (c:=32305274880) (u:=294572) (v:=299180) (w:=593752) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 32276398080+1192875 ≤ Nat.count Nat.Prime 32305274880 :=
  join_positive_delta (a:=32276398080) (b:=32290897920) (c:=32305274880) (u:=599123) (v:=593752) (w:=1192875) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 32239902720+2702284 ≤ Nat.count Nat.Prime 32305274880 :=
  join_positive_delta (a:=32239902720) (b:=32276398080) (c:=32305274880) (u:=1509409) (v:=1192875) (w:=2702284) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 32305274880+584372 ≤ Nat.count Nat.Prime 32319406080 :=
  join_positive_delta (a:=32305274880) (b:=32312279040) (c:=32319406080) (u:=290012) (v:=294360) (w:=584372) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 32305274880+883972 ≤ Nat.count Nat.Prime 32326656000 :=
  join_positive_delta (a:=32305274880) (b:=32319406080) (c:=32326656000) (u:=584372) (v:=299600) (w:=883972) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 32326656000+588826 ≤ Nat.count Nat.Prime 32340910080 :=
  join_positive_delta (a:=32326656000) (b:=32333783040) (c:=32340910080) (u:=294603) (v:=294223) (w:=588826) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 32305274880+1472798 ≤ Nat.count Nat.Prime 32340910080 :=
  join_positive_delta (a:=32305274880) (b:=32326656000) (c:=32340910080) (u:=883972) (v:=588826) (w:=1472798) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 32340910080+589223 ≤ Nat.count Nat.Prime 32355164160 :=
  join_positive_delta (a:=32340910080) (b:=32348160000) (c:=32355164160) (u:=299790) (v:=289433) (w:=589223) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 32355164160+591454 ≤ Nat.count Nat.Prime 32369478172 :=
  join_positive_delta (a:=32355164160) (b:=32362168320) (c:=32369478172) (u:=289518) (v:=301936) (w:=591454) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 32340910080+1180677 ≤ Nat.count Nat.Prime 32369478172 :=
  join_positive_delta (a:=32340910080) (b:=32355164160) (c:=32369478172) (u:=589223) (v:=591454) (w:=1180677) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 32305274880+2653475 ≤ Nat.count Nat.Prime 32369478172 :=
  join_positive_delta (a:=32305274880) (b:=32340910080) (c:=32369478172) (u:=1472798) (v:=1180677) (w:=2653475) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 32239902720+5355759 ≤ Nat.count Nat.Prime 32369478172 :=
  join_positive_delta (a:=32239902720) (b:=32305274880) (c:=32369478172) (u:=2702284) (v:=2653475) (w:=5355759) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 32369478172+585591 ≤ Nat.count Nat.Prime 32383672320 :=
  join_positive_delta (a:=32369478172) (b:=32376668160) (c:=32383672320) (u:=296804) (v:=288787) (w:=585591) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 32369478172+900734 ≤ Nat.count Nat.Prime 32391290880 :=
  join_positive_delta (a:=32369478172) (b:=32383672320) (c:=32391290880) (u:=585591) (v:=315143) (w:=900734) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 32391290880+599188 ≤ Nat.count Nat.Prime 32405790720 :=
  join_positive_delta (a:=32391290880) (b:=32398540800) (c:=32405790720) (u:=299558) (v:=299630) (w:=599188) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 32369478172+1499922 ≤ Nat.count Nat.Prime 32405790720 :=
  join_positive_delta (a:=32369478172) (b:=32391290880) (c:=32405790720) (u:=900734) (v:=599188) (w:=1499922) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 32405790720+583327 ≤ Nat.count Nat.Prime 32419921920 :=
  join_positive_delta (a:=32405790720) (b:=32412914602) (c:=32419921920) (u:=293750) (v:=289577) (w:=583327) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 32419921920+599152 ≤ Nat.count Nat.Prime 32434421760 :=
  join_positive_delta (a:=32419921920) (b:=32427209023) (c:=32434421760) (u:=301230) (v:=297922) (w:=599152) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 32405790720+1182479 ≤ Nat.count Nat.Prime 32434421760 :=
  join_positive_delta (a:=32405790720) (b:=32419921920) (c:=32434421760) (u:=583327) (v:=599152) (w:=1182479) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 32369478172+2682401 ≤ Nat.count Nat.Prime 32434421760 :=
  join_positive_delta (a:=32369478172) (b:=32405790720) (c:=32434421760) (u:=1499922) (v:=1182479) (w:=2682401) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 32434421760+604303 ≤ Nat.count Nat.Prime 32449044480 :=
  join_positive_delta (a:=32434421760) (b:=32441425920) (c:=32449044480) (u:=289485) (v:=314818) (w:=604303) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 32449044480+589950 ≤ Nat.count Nat.Prime 32463298560 :=
  join_positive_delta (a:=32449044480) (b:=32456171520) (c:=32463298560) (u:=295013) (v:=294937) (w:=589950) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 32434421760+1194253 ≤ Nat.count Nat.Prime 32463298560 :=
  join_positive_delta (a:=32434421760) (b:=32449044480) (c:=32463298560) (u:=604303) (v:=589950) (w:=1194253) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 32463298560+614542 ≤ Nat.count Nat.Prime 32478167040 :=
  join_positive_delta (a:=32463298560) (b:=32470794240) (c:=32478167040) (u:=309723) (v:=304819) (w:=614542) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 32478167040+608589 ≤ Nat.count Nat.Prime 32492912640 :=
  join_positive_delta (a:=32478167040) (b:=32485357226) (c:=32492912640) (u:=296666) (v:=311923) (w:=608589) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 32463298560+1223131 ≤ Nat.count Nat.Prime 32492912640 :=
  join_positive_delta (a:=32463298560) (b:=32478167040) (c:=32492912640) (u:=614542) (v:=608589) (w:=1223131) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 32434421760+2417384 ≤ Nat.count Nat.Prime 32492912640 :=
  join_positive_delta (a:=32434421760) (b:=32463298560) (c:=32492912640) (u:=1194253) (v:=1223131) (w:=2417384) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 32369478172+5099785 ≤ Nat.count Nat.Prime 32492912640 :=
  join_positive_delta (a:=32369478172) (b:=32434421760) (c:=32492912640) (u:=2682401) (v:=2417384) (w:=5099785) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 32239902720+10455544 ≤ Nat.count Nat.Prime 32492912640 :=
  join_positive_delta (a:=32239902720) (b:=32369478172) (c:=32492912640) (u:=5355759) (v:=5099785) (w:=10455544) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 32492912640+589197 ≤ Nat.count Nat.Prime 32507166720 :=
  join_positive_delta (a:=32492912640) (b:=32500162560) (c:=32507166720) (u:=299655) (v:=289542) (w:=589197) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 32492912640+893575 ≤ Nat.count Nat.Prime 32514539520 :=
  join_positive_delta (a:=32492912640) (b:=32507166720) (c:=32514539520) (u:=589197) (v:=304378) (w:=893575) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 32514539520+604448 ≤ Nat.count Nat.Prime 32529162240 :=
  join_positive_delta (a:=32514539520) (b:=32521789440) (c:=32529162240) (u:=299808) (v:=304640) (w:=604448) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 32492912640+1498023 ≤ Nat.count Nat.Prime 32529162240 :=
  join_positive_delta (a:=32492912640) (b:=32514539520) (c:=32529162240) (u:=893575) (v:=604448) (w:=1498023) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 32529162240+593637 ≤ Nat.count Nat.Prime 32543539200 :=
  join_positive_delta (a:=32529162240) (b:=32536289280) (c:=32543539200) (u:=294210) (v:=299427) (w:=593637) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 32543539200+583868 ≤ Nat.count Nat.Prime 32557670400 :=
  join_positive_delta (a:=32543539200) (b:=32550543360) (c:=32557670400) (u:=289073) (v:=294795) (w:=583868) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 32529162240+1177505 ≤ Nat.count Nat.Prime 32557670400 :=
  join_positive_delta (a:=32529162240) (b:=32543539200) (c:=32557670400) (u:=593637) (v:=583868) (w:=1177505) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 32492912640+2675528 ≤ Nat.count Nat.Prime 32557670400 :=
  join_positive_delta (a:=32492912640) (b:=32529162240) (c:=32557670400) (u:=1498023) (v:=1177505) (w:=2675528) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 32557670400+593873 ≤ Nat.count Nat.Prime 32572047360 :=
  join_positive_delta (a:=32557670400) (b:=32564797440) (c:=32572047360) (u:=294500) (v:=299373) (w:=593873) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 32557670400+893463 ≤ Nat.count Nat.Prime 32579297280 :=
  join_positive_delta (a:=32557670400) (b:=32572047360) (c:=32579297280) (u:=593873) (v:=299590) (w:=893463) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 32579297280+578631 ≤ Nat.count Nat.Prime 32593305600 :=
  join_positive_delta (a:=32579297280) (b:=32586345670) (c:=32593305600) (u:=290942) (v:=287689) (w:=578631) b3008_3072 b3072_3136 (by decide)
theorem b2816_3136 : Nat.count Nat.Prime 32557670400+1472094 ≤ Nat.count Nat.Prime 32593305600 :=
  join_positive_delta (a:=32557670400) (b:=32579297280) (c:=32593305600) (u:=893463) (v:=578631) (w:=1472094) b2816_3008 b3008_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 32593305600+598882 ≤ Nat.count Nat.Prime 32607805440 :=
  join_positive_delta (a:=32593305600) (b:=32600678400) (c:=32607805440) (u:=304382) (v:=294500) (w:=598882) b3136_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 32607805440+608805 ≤ Nat.count Nat.Prime 32622551040 :=
  join_positive_delta (a:=32607805440) (b:=32615301120) (c:=32622551040) (u:=309856) (v:=298949) (w:=608805) b3264_3328 b3328_3392 (by decide)
theorem b3136_3392 : Nat.count Nat.Prime 32593305600+1207687 ≤ Nat.count Nat.Prime 32622551040 :=
  join_positive_delta (a:=32593305600) (b:=32607805440) (c:=32622551040) (u:=598882) (v:=608805) (w:=1207687) b3136_3264 b3264_3392 (by decide)
theorem b2816_3392 : Nat.count Nat.Prime 32557670400+2679781 ≤ Nat.count Nat.Prime 32622551040 :=
  join_positive_delta (a:=32557670400) (b:=32593305600) (c:=32622551040) (u:=1472094) (v:=1207687) (w:=2679781) b2816_3136 b3136_3392 (by decide)
theorem b2240_3392 : Nat.count Nat.Prime 32492912640+5355309 ≤ Nat.count Nat.Prime 32622551040 :=
  join_positive_delta (a:=32492912640) (b:=32557670400) (c:=32622551040) (u:=2675528) (v:=2679781) (w:=5355309) b2240_2816 b2816_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 32622551040+573379 ≤ Nat.count Nat.Prime 32636436480 :=
  join_positive_delta (a:=32622551040) (b:=32629432320) (c:=32636436480) (u:=284463) (v:=288916) (w:=573379) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 32622551040+867498 ≤ Nat.count Nat.Prime 32643563520 :=
  join_positive_delta (a:=32622551040) (b:=32636436480) (c:=32643563520) (u:=573379) (v:=294119) (w:=867498) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 32643563520+603910 ≤ Nat.count Nat.Prime 32658186240 :=
  join_positive_delta (a:=32643563520) (b:=32651059200) (c:=32658186240) (u:=309753) (v:=294157) (w:=603910) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 32622551040+1471408 ≤ Nat.count Nat.Prime 32658186240 :=
  join_positive_delta (a:=32622551040) (b:=32643563520) (c:=32658186240) (u:=867498) (v:=603910) (w:=1471408) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 32658186240+592917 ≤ Nat.count Nat.Prime 32672563200 :=
  join_positive_delta (a:=32658186240) (b:=32665190400) (c:=32672563200) (u:=288728) (v:=304189) (w:=592917) b3712_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 32672563200+603702 ≤ Nat.count Nat.Prime 32687185920 :=
  join_positive_delta (a:=32672563200) (b:=32679813120) (c:=32687185920) (u:=299173) (v:=304529) (w:=603702) b3840_3904 b3904_3968 (by decide)
theorem b3712_3968 : Nat.count Nat.Prime 32658186240+1196619 ≤ Nat.count Nat.Prime 32687185920 :=
  join_positive_delta (a:=32658186240) (b:=32672563200) (c:=32687185920) (u:=592917) (v:=603702) (w:=1196619) b3712_3840 b3840_3968 (by decide)
theorem b3392_3968 : Nat.count Nat.Prime 32622551040+2668027 ≤ Nat.count Nat.Prime 32687185920 :=
  join_positive_delta (a:=32622551040) (b:=32658186240) (c:=32687185920) (u:=1471408) (v:=1196619) (w:=2668027) b3392_3712 b3712_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 32687185920+599429 ≤ Nat.count Nat.Prime 32701685760 :=
  join_positive_delta (a:=32687185920) (b:=32694558720) (c:=32701685760) (u:=305100) (v:=294329) (w:=599429) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 32701685760+598974 ≤ Nat.count Nat.Prime 32716185600 :=
  join_positive_delta (a:=32701685760) (b:=32708689920) (c:=32716185600) (u:=289444) (v:=309530) (w:=598974) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 32687185920+1198403 ≤ Nat.count Nat.Prime 32716185600 :=
  join_positive_delta (a:=32687185920) (b:=32701685760) (c:=32716185600) (u:=599429) (v:=598974) (w:=1198403) b3968_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 32716185600+593876 ≤ Nat.count Nat.Prime 32730562560 :=
  join_positive_delta (a:=32716185600) (b:=32723262641) (c:=32730562560) (u:=292212) (v:=301664) (w:=593876) b4224_4288 b4288_4352 (by decide)
theorem b4352_4469 : Nat.count Nat.Prime 32730562560+522775 ≤ Nat.count Nat.Prime 32743219200 :=
  join_positive_delta (a:=32730562560) (b:=32737566720) (c:=32743219200) (u:=289578) (v:=233197) (w:=522775) b4352_4416 b4416_4469 (by decide)
theorem b4224_4469 : Nat.count Nat.Prime 32716185600+1116651 ≤ Nat.count Nat.Prime 32743219200 :=
  join_positive_delta (a:=32716185600) (b:=32730562560) (c:=32743219200) (u:=593876) (v:=522775) (w:=1116651) b4224_4352 b4352_4469 (by decide)
theorem b3968_4469 : Nat.count Nat.Prime 32687185920+2315054 ≤ Nat.count Nat.Prime 32743219200 :=
  join_positive_delta (a:=32687185920) (b:=32716185600) (c:=32743219200) (u:=1198403) (v:=1116651) (w:=2315054) b3968_4224 b4224_4469 (by decide)
theorem b3392_4469 : Nat.count Nat.Prime 32622551040+4983081 ≤ Nat.count Nat.Prime 32743219200 :=
  join_positive_delta (a:=32622551040) (b:=32687185920) (c:=32743219200) (u:=2668027) (v:=2315054) (w:=4983081) b3392_3968 b3968_4469 (by decide)
theorem b2240_4469 : Nat.count Nat.Prime 32492912640+10338390 ≤ Nat.count Nat.Prime 32743219200 :=
  join_positive_delta (a:=32492912640) (b:=32622551040) (c:=32743219200) (u:=5355309) (v:=4983081) (w:=10338390) b2240_3392 b3392_4469 (by decide)
theorem b0_4469 : Nat.count Nat.Prime 32239902720+20793934 ≤ Nat.count Nat.Prime 32743219200 :=
  join_positive_delta (a:=32239902720) (b:=32492912640) (c:=32743219200) (u:=10455544) (v:=10338390) (w:=20793934) b0_2240 b2240_4469 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32239902720=1392715326 := h0
theorem c4469 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32743219200=1413509260 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32492912640=1403170870 :=
  positive_midpoint (a:=32239902720) (b:=32492912640) (c:=32743219200) (lo:=1392715326) (mid:=1403170870) (hi:=1413509260) (u:=10455544) (v:=10338390) b0_2240 b2240_4469 (c0 h0 h1) (c4469 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32369478172=1398071085 :=
  positive_midpoint (a:=32239902720) (b:=32369478172) (c:=32492912640) (lo:=1392715326) (mid:=1398071085) (hi:=1403170870) (u:=5355759) (v:=5099785) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32305274880=1395417610 :=
  positive_midpoint (a:=32239902720) (b:=32305274880) (c:=32369478172) (lo:=1392715326) (mid:=1395417610) (hi:=1398071085) (u:=2702284) (v:=2653475) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32276398080=1394224735 :=
  positive_midpoint (a:=32239902720) (b:=32276398080) (c:=32305274880) (lo:=1392715326) (mid:=1394224735) (hi:=1395417610) (u:=1509409) (v:=1192875) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32261652480=1393614305 :=
  positive_midpoint (a:=32239902720) (b:=32261652480) (c:=32276398080) (lo:=1392715326) (mid:=1393614305) (hi:=1394224735) (u:=898979) (v:=610430) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32254402560=1393314661 :=
  positive_midpoint (a:=32239902720) (b:=32254402560) (c:=32261652480) (lo:=1392715326) (mid:=1393314661) (hi:=1393614305) (u:=599335) (v:=299644) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32247152640=1393015022 :=
  positive_midpoint (a:=32239902720) (b:=32247152640) (c:=32254402560) (lo:=1392715326) (mid:=1393015022) (hi:=1393314661) (u:=299696) (v:=299639) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32269025280=1393919301 :=
  positive_midpoint (a:=32261652480) (b:=32269025280) (c:=32276398080) (lo:=1393614305) (mid:=1393919301) (hi:=1394224735) (u:=304996) (v:=305434) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32290897920=1394823858 :=
  positive_midpoint (a:=32276398080) (b:=32290897920) (c:=32305274880) (lo:=1394224735) (mid:=1394823858) (hi:=1395417610) (u:=599123) (v:=593752) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32283525120=1394519403 :=
  positive_midpoint (a:=32276398080) (b:=32283525120) (c:=32290897920) (lo:=1394224735) (mid:=1394519403) (hi:=1394823858) (u:=294668) (v:=304455) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32298024960=1395118430 :=
  positive_midpoint (a:=32290897920) (b:=32298024960) (c:=32305274880) (lo:=1394823858) (mid:=1395118430) (hi:=1395417610) (u:=294572) (v:=299180) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32340910080=1396890408 :=
  positive_midpoint (a:=32305274880) (b:=32340910080) (c:=32369478172) (lo:=1395417610) (mid:=1396890408) (hi:=1398071085) (u:=1472798) (v:=1180677) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32326656000=1396301582 :=
  positive_midpoint (a:=32305274880) (b:=32326656000) (c:=32340910080) (lo:=1395417610) (mid:=1396301582) (hi:=1396890408) (u:=883972) (v:=588826) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32319406080=1396001982 :=
  positive_midpoint (a:=32305274880) (b:=32319406080) (c:=32326656000) (lo:=1395417610) (mid:=1396001982) (hi:=1396301582) (u:=584372) (v:=299600) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32312279040=1395707622 :=
  positive_midpoint (a:=32305274880) (b:=32312279040) (c:=32319406080) (lo:=1395417610) (mid:=1395707622) (hi:=1396001982) (u:=290012) (v:=294360) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32333783040=1396596185 :=
  positive_midpoint (a:=32326656000) (b:=32333783040) (c:=32340910080) (lo:=1396301582) (mid:=1396596185) (hi:=1396890408) (u:=294603) (v:=294223) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32355164160=1397479631 :=
  positive_midpoint (a:=32340910080) (b:=32355164160) (c:=32369478172) (lo:=1396890408) (mid:=1397479631) (hi:=1398071085) (u:=589223) (v:=591454) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32348160000=1397190198 :=
  positive_midpoint (a:=32340910080) (b:=32348160000) (c:=32355164160) (lo:=1396890408) (mid:=1397190198) (hi:=1397479631) (u:=299790) (v:=289433) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32362168320=1397769149 :=
  positive_midpoint (a:=32355164160) (b:=32362168320) (c:=32369478172) (lo:=1397479631) (mid:=1397769149) (hi:=1398071085) (u:=289518) (v:=301936) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32434421760=1400753486 :=
  positive_midpoint (a:=32369478172) (b:=32434421760) (c:=32492912640) (lo:=1398071085) (mid:=1400753486) (hi:=1403170870) (u:=2682401) (v:=2417384) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32405790720=1399571007 :=
  positive_midpoint (a:=32369478172) (b:=32405790720) (c:=32434421760) (lo:=1398071085) (mid:=1399571007) (hi:=1400753486) (u:=1499922) (v:=1182479) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32391290880=1398971819 :=
  positive_midpoint (a:=32369478172) (b:=32391290880) (c:=32405790720) (lo:=1398071085) (mid:=1398971819) (hi:=1399571007) (u:=900734) (v:=599188) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32383672320=1398656676 :=
  positive_midpoint (a:=32369478172) (b:=32383672320) (c:=32391290880) (lo:=1398071085) (mid:=1398656676) (hi:=1398971819) (u:=585591) (v:=315143) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32376668160=1398367889 :=
  positive_midpoint (a:=32369478172) (b:=32376668160) (c:=32383672320) (lo:=1398071085) (mid:=1398367889) (hi:=1398656676) (u:=296804) (v:=288787) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32398540800=1399271377 :=
  positive_midpoint (a:=32391290880) (b:=32398540800) (c:=32405790720) (lo:=1398971819) (mid:=1399271377) (hi:=1399571007) (u:=299558) (v:=299630) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32419921920=1400154334 :=
  positive_midpoint (a:=32405790720) (b:=32419921920) (c:=32434421760) (lo:=1399571007) (mid:=1400154334) (hi:=1400753486) (u:=583327) (v:=599152) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32412914602=1399864757 :=
  positive_midpoint (a:=32405790720) (b:=32412914602) (c:=32419921920) (lo:=1399571007) (mid:=1399864757) (hi:=1400154334) (u:=293750) (v:=289577) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32427209023=1400455564 :=
  positive_midpoint (a:=32419921920) (b:=32427209023) (c:=32434421760) (lo:=1400154334) (mid:=1400455564) (hi:=1400753486) (u:=301230) (v:=297922) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32463298560=1401947739 :=
  positive_midpoint (a:=32434421760) (b:=32463298560) (c:=32492912640) (lo:=1400753486) (mid:=1401947739) (hi:=1403170870) (u:=1194253) (v:=1223131) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32449044480=1401357789 :=
  positive_midpoint (a:=32434421760) (b:=32449044480) (c:=32463298560) (lo:=1400753486) (mid:=1401357789) (hi:=1401947739) (u:=604303) (v:=589950) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32441425920=1401042971 :=
  positive_midpoint (a:=32434421760) (b:=32441425920) (c:=32449044480) (lo:=1400753486) (mid:=1401042971) (hi:=1401357789) (u:=289485) (v:=314818) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32456171520=1401652802 :=
  positive_midpoint (a:=32449044480) (b:=32456171520) (c:=32463298560) (lo:=1401357789) (mid:=1401652802) (hi:=1401947739) (u:=295013) (v:=294937) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32478167040=1402562281 :=
  positive_midpoint (a:=32463298560) (b:=32478167040) (c:=32492912640) (lo:=1401947739) (mid:=1402562281) (hi:=1403170870) (u:=614542) (v:=608589) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32470794240=1402257462 :=
  positive_midpoint (a:=32463298560) (b:=32470794240) (c:=32478167040) (lo:=1401947739) (mid:=1402257462) (hi:=1402562281) (u:=309723) (v:=304819) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32485357226=1402858947 :=
  positive_midpoint (a:=32478167040) (b:=32485357226) (c:=32492912640) (lo:=1402562281) (mid:=1402858947) (hi:=1403170870) (u:=296666) (v:=311923) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32622551040=1408526179 :=
  positive_midpoint (a:=32492912640) (b:=32622551040) (c:=32743219200) (lo:=1403170870) (mid:=1408526179) (hi:=1413509260) (u:=5355309) (v:=4983081) b2240_3392 b3392_4469 (c2240 h0 h1) (c4469 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32557670400=1405846398 :=
  positive_midpoint (a:=32492912640) (b:=32557670400) (c:=32622551040) (lo:=1403170870) (mid:=1405846398) (hi:=1408526179) (u:=2675528) (v:=2679781) b2240_2816 b2816_3392 (c2240 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32529162240=1404668893 :=
  positive_midpoint (a:=32492912640) (b:=32529162240) (c:=32557670400) (lo:=1403170870) (mid:=1404668893) (hi:=1405846398) (u:=1498023) (v:=1177505) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32514539520=1404064445 :=
  positive_midpoint (a:=32492912640) (b:=32514539520) (c:=32529162240) (lo:=1403170870) (mid:=1404064445) (hi:=1404668893) (u:=893575) (v:=604448) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32507166720=1403760067 :=
  positive_midpoint (a:=32492912640) (b:=32507166720) (c:=32514539520) (lo:=1403170870) (mid:=1403760067) (hi:=1404064445) (u:=589197) (v:=304378) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32500162560=1403470525 :=
  positive_midpoint (a:=32492912640) (b:=32500162560) (c:=32507166720) (lo:=1403170870) (mid:=1403470525) (hi:=1403760067) (u:=299655) (v:=289542) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32521789440=1404364253 :=
  positive_midpoint (a:=32514539520) (b:=32521789440) (c:=32529162240) (lo:=1404064445) (mid:=1404364253) (hi:=1404668893) (u:=299808) (v:=304640) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32543539200=1405262530 :=
  positive_midpoint (a:=32529162240) (b:=32543539200) (c:=32557670400) (lo:=1404668893) (mid:=1405262530) (hi:=1405846398) (u:=593637) (v:=583868) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32536289280=1404963103 :=
  positive_midpoint (a:=32529162240) (b:=32536289280) (c:=32543539200) (lo:=1404668893) (mid:=1404963103) (hi:=1405262530) (u:=294210) (v:=299427) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32550543360=1405551603 :=
  positive_midpoint (a:=32543539200) (b:=32550543360) (c:=32557670400) (lo:=1405262530) (mid:=1405551603) (hi:=1405846398) (u:=289073) (v:=294795) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32593305600=1407318492 :=
  positive_midpoint (a:=32557670400) (b:=32593305600) (c:=32622551040) (lo:=1405846398) (mid:=1407318492) (hi:=1408526179) (u:=1472094) (v:=1207687) b2816_3136 b3136_3392 (c2816 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32579297280=1406739861 :=
  positive_midpoint (a:=32557670400) (b:=32579297280) (c:=32593305600) (lo:=1405846398) (mid:=1406739861) (hi:=1407318492) (u:=893463) (v:=578631) b2816_3008 b3008_3136 (c2816 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32572047360=1406440271 :=
  positive_midpoint (a:=32557670400) (b:=32572047360) (c:=32579297280) (lo:=1405846398) (mid:=1406440271) (hi:=1406739861) (u:=593873) (v:=299590) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32564797440=1406140898 :=
  positive_midpoint (a:=32557670400) (b:=32564797440) (c:=32572047360) (lo:=1405846398) (mid:=1406140898) (hi:=1406440271) (u:=294500) (v:=299373) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32586345670=1407030803 :=
  positive_midpoint (a:=32579297280) (b:=32586345670) (c:=32593305600) (lo:=1406739861) (mid:=1407030803) (hi:=1407318492) (u:=290942) (v:=287689) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32607805440=1407917374 :=
  positive_midpoint (a:=32593305600) (b:=32607805440) (c:=32622551040) (lo:=1407318492) (mid:=1407917374) (hi:=1408526179) (u:=598882) (v:=608805) b3136_3264 b3264_3392 (c3136 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32600678400=1407622874 :=
  positive_midpoint (a:=32593305600) (b:=32600678400) (c:=32607805440) (lo:=1407318492) (mid:=1407622874) (hi:=1407917374) (u:=304382) (v:=294500) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32615301120=1408227230 :=
  positive_midpoint (a:=32607805440) (b:=32615301120) (c:=32622551040) (lo:=1407917374) (mid:=1408227230) (hi:=1408526179) (u:=309856) (v:=298949) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32687185920=1411194206 :=
  positive_midpoint (a:=32622551040) (b:=32687185920) (c:=32743219200) (lo:=1408526179) (mid:=1411194206) (hi:=1413509260) (u:=2668027) (v:=2315054) b3392_3968 b3968_4469 (c3392 h0 h1) (c4469 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32658186240=1409997587 :=
  positive_midpoint (a:=32622551040) (b:=32658186240) (c:=32687185920) (lo:=1408526179) (mid:=1409997587) (hi:=1411194206) (u:=1471408) (v:=1196619) b3392_3712 b3712_3968 (c3392 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32643563520=1409393677 :=
  positive_midpoint (a:=32622551040) (b:=32643563520) (c:=32658186240) (lo:=1408526179) (mid:=1409393677) (hi:=1409997587) (u:=867498) (v:=603910) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32636436480=1409099558 :=
  positive_midpoint (a:=32622551040) (b:=32636436480) (c:=32643563520) (lo:=1408526179) (mid:=1409099558) (hi:=1409393677) (u:=573379) (v:=294119) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32629432320=1408810642 :=
  positive_midpoint (a:=32622551040) (b:=32629432320) (c:=32636436480) (lo:=1408526179) (mid:=1408810642) (hi:=1409099558) (u:=284463) (v:=288916) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32651059200=1409703430 :=
  positive_midpoint (a:=32643563520) (b:=32651059200) (c:=32658186240) (lo:=1409393677) (mid:=1409703430) (hi:=1409997587) (u:=309753) (v:=294157) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32672563200=1410590504 :=
  positive_midpoint (a:=32658186240) (b:=32672563200) (c:=32687185920) (lo:=1409997587) (mid:=1410590504) (hi:=1411194206) (u:=592917) (v:=603702) b3712_3840 b3840_3968 (c3712 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32665190400=1410286315 :=
  positive_midpoint (a:=32658186240) (b:=32665190400) (c:=32672563200) (lo:=1409997587) (mid:=1410286315) (hi:=1410590504) (u:=288728) (v:=304189) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32679813120=1410889677 :=
  positive_midpoint (a:=32672563200) (b:=32679813120) (c:=32687185920) (lo:=1410590504) (mid:=1410889677) (hi:=1411194206) (u:=299173) (v:=304529) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32716185600=1412392609 :=
  positive_midpoint (a:=32687185920) (b:=32716185600) (c:=32743219200) (lo:=1411194206) (mid:=1412392609) (hi:=1413509260) (u:=1198403) (v:=1116651) b3968_4224 b4224_4469 (c3968 h0 h1) (c4469 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32701685760=1411793635 :=
  positive_midpoint (a:=32687185920) (b:=32701685760) (c:=32716185600) (lo:=1411194206) (mid:=1411793635) (hi:=1412392609) (u:=599429) (v:=598974) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32694558720=1411499306 :=
  positive_midpoint (a:=32687185920) (b:=32694558720) (c:=32701685760) (lo:=1411194206) (mid:=1411499306) (hi:=1411793635) (u:=305100) (v:=294329) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32708689920=1412083079 :=
  positive_midpoint (a:=32701685760) (b:=32708689920) (c:=32716185600) (lo:=1411793635) (mid:=1412083079) (hi:=1412392609) (u:=289444) (v:=309530) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32730562560=1412986485 :=
  positive_midpoint (a:=32716185600) (b:=32730562560) (c:=32743219200) (lo:=1412392609) (mid:=1412986485) (hi:=1413509260) (u:=593876) (v:=522775) b4224_4352 b4352_4469 (c4224 h0 h1) (c4469 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32723262641=1412684821 :=
  positive_midpoint (a:=32716185600) (b:=32723262641) (c:=32730562560) (lo:=1412392609) (mid:=1412684821) (hi:=1412986485) (u:=292212) (v:=301664) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 32239902720=1392715326) (h1 : Nat.count Nat.Prime 32743219200=1413509260) : Nat.count Nat.Prime 32737566720=1413276063 :=
  positive_midpoint (a:=32730562560) (b:=32737566720) (c:=32743219200) (lo:=1412986485) (mid:=1413276063) (hi:=1413509260) (u:=289578) (v:=233197) b4352_4416 b4416_4469 (c4352 h0 h1) (c4469 h0 h1) (by decide) (by decide)
end ConfirmedCensus32239902720To32743219200
