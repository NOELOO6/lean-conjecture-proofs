module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Bounds0
import ConfirmedCensus20160307200To20663623680Bounds1
import ConfirmedCensus20160307200To20663623680Bounds10
import ConfirmedCensus20160307200To20663623680Bounds11
import ConfirmedCensus20160307200To20663623680Bounds12
import ConfirmedCensus20160307200To20663623680Bounds13
import ConfirmedCensus20160307200To20663623680Bounds14
import ConfirmedCensus20160307200To20663623680Bounds15
import ConfirmedCensus20160307200To20663623680Bounds16
import ConfirmedCensus20160307200To20663623680Bounds17
import ConfirmedCensus20160307200To20663623680Bounds18
import ConfirmedCensus20160307200To20663623680Bounds19
import ConfirmedCensus20160307200To20663623680Bounds2
import ConfirmedCensus20160307200To20663623680Bounds20
import ConfirmedCensus20160307200To20663623680Bounds21
import ConfirmedCensus20160307200To20663623680Bounds22
import ConfirmedCensus20160307200To20663623680Bounds23
import ConfirmedCensus20160307200To20663623680Bounds24
import ConfirmedCensus20160307200To20663623680Bounds25
import ConfirmedCensus20160307200To20663623680Bounds26
import ConfirmedCensus20160307200To20663623680Bounds27
import ConfirmedCensus20160307200To20663623680Bounds28
import ConfirmedCensus20160307200To20663623680Bounds29
import ConfirmedCensus20160307200To20663623680Bounds3
import ConfirmedCensus20160307200To20663623680Bounds30
import ConfirmedCensus20160307200To20663623680Bounds31
import ConfirmedCensus20160307200To20663623680Bounds32
import ConfirmedCensus20160307200To20663623680Bounds33
import ConfirmedCensus20160307200To20663623680Bounds34
import ConfirmedCensus20160307200To20663623680Bounds35
import ConfirmedCensus20160307200To20663623680Bounds36
import ConfirmedCensus20160307200To20663623680Bounds37
import ConfirmedCensus20160307200To20663623680Bounds38
import ConfirmedCensus20160307200To20663623680Bounds39
import ConfirmedCensus20160307200To20663623680Bounds4
import ConfirmedCensus20160307200To20663623680Bounds40
import ConfirmedCensus20160307200To20663623680Bounds41
import ConfirmedCensus20160307200To20663623680Bounds42
import ConfirmedCensus20160307200To20663623680Bounds43
import ConfirmedCensus20160307200To20663623680Bounds44
import ConfirmedCensus20160307200To20663623680Bounds45
import ConfirmedCensus20160307200To20663623680Bounds46
import ConfirmedCensus20160307200To20663623680Bounds47
import ConfirmedCensus20160307200To20663623680Bounds48
import ConfirmedCensus20160307200To20663623680Bounds49
import ConfirmedCensus20160307200To20663623680Bounds5
import ConfirmedCensus20160307200To20663623680Bounds50
import ConfirmedCensus20160307200To20663623680Bounds51
import ConfirmedCensus20160307200To20663623680Bounds52
import ConfirmedCensus20160307200To20663623680Bounds53
import ConfirmedCensus20160307200To20663623680Bounds54
import ConfirmedCensus20160307200To20663623680Bounds55
import ConfirmedCensus20160307200To20663623680Bounds56
import ConfirmedCensus20160307200To20663623680Bounds57
import ConfirmedCensus20160307200To20663623680Bounds58
import ConfirmedCensus20160307200To20663623680Bounds59
import ConfirmedCensus20160307200To20663623680Bounds6
import ConfirmedCensus20160307200To20663623680Bounds60
import ConfirmedCensus20160307200To20663623680Bounds61
import ConfirmedCensus20160307200To20663623680Bounds62
import ConfirmedCensus20160307200To20663623680Bounds63
import ConfirmedCensus20160307200To20663623680Bounds64
import ConfirmedCensus20160307200To20663623680Bounds65
import ConfirmedCensus20160307200To20663623680Bounds66
import ConfirmedCensus20160307200To20663623680Bounds67
import ConfirmedCensus20160307200To20663623680Bounds68
import ConfirmedCensus20160307200To20663623680Bounds69
import ConfirmedCensus20160307200To20663623680Bounds7
import ConfirmedCensus20160307200To20663623680Bounds70
import ConfirmedCensus20160307200To20663623680Bounds71
import ConfirmedCensus20160307200To20663623680Bounds72
import ConfirmedCensus20160307200To20663623680Bounds73
import ConfirmedCensus20160307200To20663623680Bounds74
import ConfirmedCensus20160307200To20663623680Bounds75
import ConfirmedCensus20160307200To20663623680Bounds76
import ConfirmedCensus20160307200To20663623680Bounds77
import ConfirmedCensus20160307200To20663623680Bounds78
import ConfirmedCensus20160307200To20663623680Bounds8
import ConfirmedCensus20160307200To20663623680Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem b0_128 : Nat.count Nat.Prime 20160307200+528185 ≤ Nat.count Nat.Prime 20172840960 :=
  join_positive_delta (a:=20160307200) (b:=20166574080) (c:=20172840960) (u:=264150) (v:=264035) (w:=528185) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 20160307200+780767 ≤ Nat.count Nat.Prime 20178824745 :=
  join_positive_delta (a:=20160307200) (b:=20172840960) (c:=20178824745) (u:=528185) (v:=252582) (w:=780767) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 20178824745+514509 ≤ Nat.count Nat.Prime 20191047694 :=
  join_positive_delta (a:=20178824745) (b:=20185128960) (c:=20191047694) (u:=265489) (v:=249020) (w:=514509) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 20160307200+1295276 ≤ Nat.count Nat.Prime 20191047694 :=
  join_positive_delta (a:=20160307200) (b:=20178824745) (c:=20191047694) (u:=780767) (v:=514509) (w:=1295276) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 20191047694+554108 ≤ Nat.count Nat.Prime 20204175360 :=
  join_positive_delta (a:=20191047694) (b:=20197416960) (c:=20204175360) (u:=268862) (v:=285246) (w:=554108) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 20191047694+828579 ≤ Nat.count Nat.Prime 20210688000 :=
  join_positive_delta (a:=20191047694) (b:=20204175360) (c:=20210688000) (u:=554108) (v:=274471) (w:=828579) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 20210688000+507303 ≤ Nat.count Nat.Prime 20222730240 :=
  join_positive_delta (a:=20210688000) (b:=20216463360) (c:=20222730240) (u:=243071) (v:=264232) (w:=507303) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 20191047694+1335882 ≤ Nat.count Nat.Prime 20222730240 :=
  join_positive_delta (a:=20191047694) (b:=20210688000) (c:=20222730240) (u:=828579) (v:=507303) (w:=1335882) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 20160307200+2631158 ≤ Nat.count Nat.Prime 20222730240 :=
  join_positive_delta (a:=20160307200) (b:=20191047694) (c:=20222730240) (u:=1295276) (v:=1335882) (w:=2631158) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 20222730240+544027 ≤ Nat.count Nat.Prime 20235632640 :=
  join_positive_delta (a:=20222730240) (b:=20229120000) (c:=20235632640) (u:=269798) (v:=274229) (w:=544027) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 20222730240+807954 ≤ Nat.count Nat.Prime 20241899520 :=
  join_positive_delta (a:=20222730240) (b:=20235632640) (c:=20241899520) (u:=544027) (v:=263927) (w:=807954) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 20241899520+538632 ≤ Nat.count Nat.Prime 20254679040 :=
  join_positive_delta (a:=20241899520) (b:=20248289280) (c:=20254679040) (u:=269481) (v:=269151) (w:=538632) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 20222730240+1346586 ≤ Nat.count Nat.Prime 20254679040 :=
  join_positive_delta (a:=20222730240) (b:=20241899520) (c:=20254679040) (u:=807954) (v:=538632) (w:=1346586) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 20254679040+546624 ≤ Nat.count Nat.Prime 20267654648 :=
  join_positive_delta (a:=20254679040) (b:=20261068800) (c:=20267654648) (u:=269469) (v:=277155) (w:=546624) b960_1024 b1024_1088 (by decide)
theorem b960_1152 : Nat.count Nat.Prime 20254679040+817939 ≤ Nat.count Nat.Prime 20274094080 :=
  join_positive_delta (a:=20254679040) (b:=20267654648) (c:=20274094080) (u:=546624) (v:=271315) (w:=817939) b960_1088 b1088_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 20274094080+522403 ≤ Nat.count Nat.Prime 20286504960 :=
  join_positive_delta (a:=20274094080) (b:=20279869440) (c:=20286504960) (u:=242906) (v:=279497) (w:=522403) b1152_1216 b1216_1280 (by decide)
theorem b960_1280 : Nat.count Nat.Prime 20254679040+1340342 ≤ Nat.count Nat.Prime 20286504960 :=
  join_positive_delta (a:=20254679040) (b:=20274094080) (c:=20286504960) (u:=817939) (v:=522403) (w:=1340342) b960_1152 b1152_1280 (by decide)
theorem b640_1280 : Nat.count Nat.Prime 20222730240+2686928 ≤ Nat.count Nat.Prime 20286504960 :=
  join_positive_delta (a:=20222730240) (b:=20254679040) (c:=20286504960) (u:=1346586) (v:=1340342) (w:=2686928) b640_960 b960_1280 (by decide)
theorem b0_1280 : Nat.count Nat.Prime 20160307200+5318086 ≤ Nat.count Nat.Prime 20286504960 :=
  join_positive_delta (a:=20160307200) (b:=20222730240) (c:=20286504960) (u:=2631158) (v:=2686928) (w:=5318086) b0_640 b640_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 20286504960+538892 ≤ Nat.count Nat.Prime 20299284480 :=
  join_positive_delta (a:=20286504960) (b:=20293263360) (c:=20299284480) (u:=284878) (v:=254014) (w:=538892) b1280_1344 b1344_1408 (by decide)
theorem b1280_1472 : Nat.count Nat.Prime 20286504960+818354 ≤ Nat.count Nat.Prime 20305920000 :=
  join_positive_delta (a:=20286504960) (b:=20299284480) (c:=20305920000) (u:=538892) (v:=279462) (w:=818354) b1280_1408 b1408_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 20305920000+569052 ≤ Nat.count Nat.Prime 20319436800 :=
  join_positive_delta (a:=20305920000) (b:=20312432640) (c:=20319436800) (u:=274173) (v:=294879) (w:=569052) b1472_1536 b1536_1600 (by decide)
theorem b1280_1600 : Nat.count Nat.Prime 20286504960+1387406 ≤ Nat.count Nat.Prime 20319436800 :=
  join_positive_delta (a:=20286504960) (b:=20305920000) (c:=20319436800) (u:=818354) (v:=569052) (w:=1387406) b1280_1472 b1472_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 20319436800+534095 ≤ Nat.count Nat.Prime 20332104597 :=
  join_positive_delta (a:=20319436800) (b:=20325703680) (c:=20332104597) (u:=264176) (v:=269919) (w:=534095) b1600_1664 b1664_1728 (by decide)
theorem b1600_1792 : Nat.count Nat.Prime 20319436800+807729 ≤ Nat.count Nat.Prime 20338606080 :=
  join_positive_delta (a:=20319436800) (b:=20332104597) (c:=20338606080) (u:=534095) (v:=273634) (w:=807729) b1600_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 20338606080+533310 ≤ Nat.count Nat.Prime 20351262720 :=
  join_positive_delta (a:=20338606080) (b:=20344762343) (c:=20351262720) (u:=259438) (v:=273872) (w:=533310) b1792_1856 b1856_1920 (by decide)
theorem b1600_1920 : Nat.count Nat.Prime 20319436800+1341039 ≤ Nat.count Nat.Prime 20351262720 :=
  join_positive_delta (a:=20319436800) (b:=20338606080) (c:=20351262720) (u:=807729) (v:=533310) (w:=1341039) b1600_1792 b1792_1920 (by decide)
theorem b1280_1920 : Nat.count Nat.Prime 20286504960+2728445 ≤ Nat.count Nat.Prime 20351262720 :=
  join_positive_delta (a:=20286504960) (b:=20319436800) (c:=20351262720) (u:=1387406) (v:=1341039) (w:=2728445) b1280_1600 b1600_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 20351262720+538355 ≤ Nat.count Nat.Prime 20364042240 :=
  join_positive_delta (a:=20351262720) (b:=20357518745) (c:=20364042240) (u:=263679) (v:=274676) (w:=538355) b1920_1984 b1984_2048 (by decide)
theorem b1920_2112 : Nat.count Nat.Prime 20351262720+797398 ≤ Nat.count Nat.Prime 20370186240 :=
  join_positive_delta (a:=20351262720) (b:=20364042240) (c:=20370186240) (u:=538355) (v:=259043) (w:=797398) b1920_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 20370186240+564739 ≤ Nat.count Nat.Prime 20383578175 :=
  join_positive_delta (a:=20370186240) (b:=20376821760) (c:=20383578175) (u:=279425) (v:=285314) (w:=564739) b2112_2176 b2176_2240 (by decide)
theorem b1920_2240 : Nat.count Nat.Prime 20351262720+1362137 ≤ Nat.count Nat.Prime 20383578175 :=
  join_positive_delta (a:=20351262720) (b:=20370186240) (c:=20383578175) (u:=797398) (v:=564739) (w:=1362137) b1920_2112 b2112_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 20383578175+538689 ≤ Nat.count Nat.Prime 20396359680 :=
  join_positive_delta (a:=20383578175) (b:=20389355520) (c:=20396359680) (u:=243500) (v:=295189) (w:=538689) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 20383578175+797227 ≤ Nat.count Nat.Prime 20402503680 :=
  join_positive_delta (a:=20383578175) (b:=20396359680) (c:=20402503680) (u:=538689) (v:=258538) (w:=797227) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 20402503680+532011 ≤ Nat.count Nat.Prime 20415121072 :=
  join_positive_delta (a:=20402503680) (b:=20408893440) (c:=20415121072) (u:=269586) (v:=262425) (w:=532011) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 20383578175+1329238 ≤ Nat.count Nat.Prime 20415121072 :=
  join_positive_delta (a:=20383578175) (b:=20402503680) (c:=20415121072) (u:=797227) (v:=532011) (w:=1329238) b2240_2432 b2432_2560 (by decide)
theorem b1920_2560 : Nat.count Nat.Prime 20351262720+2691375 ≤ Nat.count Nat.Prime 20415121072 :=
  join_positive_delta (a:=20351262720) (b:=20383578175) (c:=20415121072) (u:=1362137) (v:=1329238) (w:=2691375) b1920_2240 b2240_2560 (by decide)
theorem b1280_2560 : Nat.count Nat.Prime 20286504960+5419820 ≤ Nat.count Nat.Prime 20415121072 :=
  join_positive_delta (a:=20286504960) (b:=20351262720) (c:=20415121072) (u:=2728445) (v:=2691375) (w:=5419820) b1280_1920 b1920_2560 (by decide)
theorem b0_2560 : Nat.count Nat.Prime 20160307200+10737906 ≤ Nat.count Nat.Prime 20415121072 :=
  join_positive_delta (a:=20160307200) (b:=20286504960) (c:=20415121072) (u:=5318086) (v:=5419820) (w:=10737906) b0_1280 b1280_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 20415121072+534309 ≤ Nat.count Nat.Prime 20427816960 :=
  join_positive_delta (a:=20415121072) (b:=20421541459) (c:=20427816960) (u:=269851) (v:=264458) (w:=534309) b2560_2624 b2624_2688 (by decide)
theorem b2560_2752 : Nat.count Nat.Prime 20415121072+808128 ≤ Nat.count Nat.Prime 20434329600 :=
  join_positive_delta (a:=20415121072) (b:=20427816960) (c:=20434329600) (u:=534309) (v:=273819) (w:=808128) b2560_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 20434329600+548676 ≤ Nat.count Nat.Prime 20447347059 :=
  join_positive_delta (a:=20434329600) (b:=20440826873) (c:=20447347059) (u:=274081) (v:=274595) (w:=548676) b2752_2816 b2816_2880 (by decide)
theorem b2560_2880 : Nat.count Nat.Prime 20415121072+1356804 ≤ Nat.count Nat.Prime 20447347059 :=
  join_positive_delta (a:=20415121072) (b:=20434329600) (c:=20447347059) (u:=808128) (v:=548676) (w:=1356804) b2560_2752 b2752_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 20447347059+543685 ≤ Nat.count Nat.Prime 20460257280 :=
  join_positive_delta (a:=20447347059) (b:=20453744640) (c:=20460257280) (u:=269565) (v:=274120) (w:=543685) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 20447347059+793105 ≤ Nat.count Nat.Prime 20466178617 :=
  join_positive_delta (a:=20447347059) (b:=20460257280) (c:=20466178617) (u:=543685) (v:=249420) (w:=793105) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 20466178617+537452 ≤ Nat.count Nat.Prime 20478935040 :=
  join_positive_delta (a:=20466178617) (b:=20473036800) (c:=20478935040) (u:=289000) (v:=248452) (w:=537452) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 20447347059+1330557 ≤ Nat.count Nat.Prime 20478935040 :=
  join_positive_delta (a:=20447347059) (b:=20466178617) (c:=20478935040) (u:=793105) (v:=537452) (w:=1330557) b2880_3072 b3072_3200 (by decide)
theorem b2560_3200 : Nat.count Nat.Prime 20415121072+2687361 ≤ Nat.count Nat.Prime 20478935040 :=
  join_positive_delta (a:=20415121072) (b:=20447347059) (c:=20478935040) (u:=1356804) (v:=1330557) (w:=2687361) b2560_2880 b2880_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 20478935040+532978 ≤ Nat.count Nat.Prime 20491591680 :=
  join_positive_delta (a:=20478935040) (b:=20485044893) (c:=20491591680) (u:=257365) (v:=275613) (w:=532978) b3200_3264 b3264_3328 (by decide)
theorem b3200_3392 : Nat.count Nat.Prime 20478935040+812347 ≤ Nat.count Nat.Prime 20498227200 :=
  join_positive_delta (a:=20478935040) (b:=20491591680) (c:=20498227200) (u:=532978) (v:=279369) (w:=812347) b3200_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 20498227200+522622 ≤ Nat.count Nat.Prime 20510638080 :=
  join_positive_delta (a:=20498227200) (b:=20504248320) (c:=20510638080) (u:=253589) (v:=269033) (w:=522622) b3392_3456 b3456_3520 (by decide)
theorem b3200_3520 : Nat.count Nat.Prime 20478935040+1334969 ≤ Nat.count Nat.Prime 20510638080 :=
  join_positive_delta (a:=20478935040) (b:=20498227200) (c:=20510638080) (u:=812347) (v:=522622) (w:=1334969) b3200_3392 b3392_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 20510638080+541073 ≤ Nat.count Nat.Prime 20523471669 :=
  join_positive_delta (a:=20510638080) (b:=20517027840) (c:=20523471669) (u:=269662) (v:=271411) (w:=541073) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 20510638080+817959 ≤ Nat.count Nat.Prime 20530053120 :=
  join_positive_delta (a:=20510638080) (b:=20523471669) (c:=20530053120) (u:=541073) (v:=276886) (w:=817959) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 20530053120+543974 ≤ Nat.count Nat.Prime 20542955520 :=
  join_positive_delta (a:=20530053120) (b:=20536284535) (c:=20542955520) (u:=262753) (v:=281221) (w:=543974) b3712_3776 b3776_3840 (by decide)
theorem b3520_3840 : Nat.count Nat.Prime 20510638080+1361933 ≤ Nat.count Nat.Prime 20542955520 :=
  join_positive_delta (a:=20510638080) (b:=20530053120) (c:=20542955520) (u:=817959) (v:=543974) (w:=1361933) b3520_3712 b3712_3840 (by decide)
theorem b3200_3840 : Nat.count Nat.Prime 20478935040+2696902 ≤ Nat.count Nat.Prime 20542955520 :=
  join_positive_delta (a:=20478935040) (b:=20510638080) (c:=20542955520) (u:=1334969) (v:=1361933) (w:=2696902) b3200_3520 b3520_3840 (by decide)
theorem b2560_3840 : Nat.count Nat.Prime 20415121072+5384263 ≤ Nat.count Nat.Prime 20542955520 :=
  join_positive_delta (a:=20415121072) (b:=20478935040) (c:=20542955520) (u:=2687361) (v:=2696902) (w:=5384263) b2560_3200 b3200_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 20542955520+522946 ≤ Nat.count Nat.Prime 20555364848 :=
  join_positive_delta (a:=20542955520) (b:=20549028956) (c:=20555364848) (u:=255965) (v:=266981) (w:=522946) b3840_3904 b3904_3968 (by decide)
theorem b3840_4032 : Nat.count Nat.Prime 20542955520+789943 ≤ Nat.count Nat.Prime 20561704648 :=
  join_positive_delta (a:=20542955520) (b:=20555364848) (c:=20561704648) (u:=522946) (v:=266997) (w:=789943) b3840_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 20561704648+534037 ≤ Nat.count Nat.Prime 20574395988 :=
  join_positive_delta (a:=20561704648) (b:=20568023040) (c:=20574395988) (u:=265647) (v:=268390) (w:=534037) b4032_4096 b4096_4160 (by decide)
theorem b3840_4160 : Nat.count Nat.Prime 20542955520+1323980 ≤ Nat.count Nat.Prime 20574395988 :=
  join_positive_delta (a:=20542955520) (b:=20561704648) (c:=20574395988) (u:=789943) (v:=534037) (w:=1323980) b3840_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 20574395988+564391 ≤ Nat.count Nat.Prime 20587806720 :=
  join_positive_delta (a:=20574395988) (b:=20580925440) (c:=20587806720) (u:=274811) (v:=289580) (w:=564391) b4160_4224 b4224_4288 (by decide)
theorem b4160_4352 : Nat.count Nat.Prime 20574395988+843612 ≤ Nat.count Nat.Prime 20594442240 :=
  join_positive_delta (a:=20574395988) (b:=20587806720) (c:=20594442240) (u:=564391) (v:=279221) (w:=843612) b4160_4288 b4288_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 20594442240+564104 ≤ Nat.count Nat.Prime 20607836160 :=
  join_positive_delta (a:=20594442240) (b:=20601077760) (c:=20607836160) (u:=279360) (v:=284744) (w:=564104) b4352_4416 b4416_4480 (by decide)
theorem b4160_4480 : Nat.count Nat.Prime 20574395988+1407716 ≤ Nat.count Nat.Prime 20607836160 :=
  join_positive_delta (a:=20574395988) (b:=20594442240) (c:=20607836160) (u:=843612) (v:=564104) (w:=1407716) b4160_4352 b4352_4480 (by decide)
theorem b3840_4480 : Nat.count Nat.Prime 20542955520+2731696 ≤ Nat.count Nat.Prime 20607836160 :=
  join_positive_delta (a:=20542955520) (b:=20574395988) (c:=20607836160) (u:=1323980) (v:=1407716) (w:=2731696) b3840_4160 b4160_4480 (by decide)
theorem b4480_4608 : Nat.count Nat.Prime 20607836160+553801 ≤ Nat.count Nat.Prime 20620984320 :=
  join_positive_delta (a:=20607836160) (b:=20614348800) (c:=20620984320) (u:=274321) (v:=279480) (w:=553801) b4480_4544 b4544_4608 (by decide)
theorem b4480_4672 : Nat.count Nat.Prime 20607836160+854080 ≤ Nat.count Nat.Prime 20628111360 :=
  join_positive_delta (a:=20607836160) (b:=20620984320) (c:=20628111360) (u:=553801) (v:=300279) (w:=854080) b4480_4608 b4608_4672 (by decide)
theorem b4672_4800 : Nat.count Nat.Prime 20628111360+558799 ≤ Nat.count Nat.Prime 20641382400 :=
  join_positive_delta (a:=20628111360) (b:=20634746880) (c:=20641382400) (u:=279403) (v:=279396) (w:=558799) b4672_4736 b4736_4800 (by decide)
theorem b4480_4800 : Nat.count Nat.Prime 20607836160+1412879 ≤ Nat.count Nat.Prime 20641382400 :=
  join_positive_delta (a:=20607836160) (b:=20628111360) (c:=20641382400) (u:=854080) (v:=558799) (w:=1412879) b4480_4672 b4672_4800 (by decide)
theorem b4800_4928 : Nat.count Nat.Prime 20641382400+542768 ≤ Nat.count Nat.Prime 20654284800 :=
  join_positive_delta (a:=20641382400) (b:=20647772160) (c:=20654284800) (u:=268845) (v:=273923) (w:=542768) b4800_4864 b4864_4928 (by decide)
theorem b4928_5020 : Nat.count Nat.Prime 20654284800+392979 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20654284800) (b:=20660551680) (c:=20663623680) (u:=263980) (v:=128999) (w:=392979) b4928_4992 b4992_5020 (by decide)
theorem b4800_5020 : Nat.count Nat.Prime 20641382400+935747 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20641382400) (b:=20654284800) (c:=20663623680) (u:=542768) (v:=392979) (w:=935747) b4800_4928 b4928_5020 (by decide)
theorem b4480_5020 : Nat.count Nat.Prime 20607836160+2348626 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20607836160) (b:=20641382400) (c:=20663623680) (u:=1412879) (v:=935747) (w:=2348626) b4480_4800 b4800_5020 (by decide)
theorem b3840_5020 : Nat.count Nat.Prime 20542955520+5080322 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20542955520) (b:=20607836160) (c:=20663623680) (u:=2731696) (v:=2348626) (w:=5080322) b3840_4480 b4480_5020 (by decide)
theorem b2560_5020 : Nat.count Nat.Prime 20415121072+10464585 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20415121072) (b:=20542955520) (c:=20663623680) (u:=5384263) (v:=5080322) (w:=10464585) b2560_3840 b3840_5020 (by decide)
theorem b0_5020 : Nat.count Nat.Prime 20160307200+21202491 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20160307200) (b:=20415121072) (c:=20663623680) (u:=10737906) (v:=10464585) (w:=21202491) b0_2560 b2560_5020 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20160307200=888963860 := h0
theorem c5020 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20663623680=910166351 := h1
theorem c2560 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20415121072=899701766 :=
  positive_midpoint (a:=20160307200) (b:=20415121072) (c:=20663623680) (lo:=888963860) (mid:=899701766) (hi:=910166351) (u:=10737906) (v:=10464585) b0_2560 b2560_5020 (c0 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20286504960=894281946 :=
  positive_midpoint (a:=20160307200) (b:=20286504960) (c:=20415121072) (lo:=888963860) (mid:=894281946) (hi:=899701766) (u:=5318086) (v:=5419820) b0_1280 b1280_2560 (c0 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20222730240=891595018 :=
  positive_midpoint (a:=20160307200) (b:=20222730240) (c:=20286504960) (lo:=888963860) (mid:=891595018) (hi:=894281946) (u:=2631158) (v:=2686928) b0_640 b640_1280 (c0 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191047694=890259136 :=
  positive_midpoint (a:=20160307200) (b:=20191047694) (c:=20222730240) (lo:=888963860) (mid:=890259136) (hi:=891595018) (u:=1295276) (v:=1335882) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178824745=889744627 :=
  positive_midpoint (a:=20160307200) (b:=20178824745) (c:=20191047694) (lo:=888963860) (mid:=889744627) (hi:=890259136) (u:=780767) (v:=514509) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172840960=889492045 :=
  positive_midpoint (a:=20160307200) (b:=20172840960) (c:=20178824745) (lo:=888963860) (mid:=889492045) (hi:=889744627) (u:=528185) (v:=252582) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20166574080=889228010 :=
  positive_midpoint (a:=20160307200) (b:=20166574080) (c:=20172840960) (lo:=888963860) (mid:=889228010) (hi:=889492045) (u:=264150) (v:=264035) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20185128960=890010116 :=
  positive_midpoint (a:=20178824745) (b:=20185128960) (c:=20191047694) (lo:=889744627) (mid:=890010116) (hi:=890259136) (u:=265489) (v:=249020) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210688000=891087715 :=
  positive_midpoint (a:=20191047694) (b:=20210688000) (c:=20222730240) (lo:=890259136) (mid:=891087715) (hi:=891595018) (u:=828579) (v:=507303) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204175360=890813244 :=
  positive_midpoint (a:=20191047694) (b:=20204175360) (c:=20210688000) (lo:=890259136) (mid:=890813244) (hi:=891087715) (u:=554108) (v:=274471) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197416960=890527998 :=
  positive_midpoint (a:=20191047694) (b:=20197416960) (c:=20204175360) (lo:=890259136) (mid:=890527998) (hi:=890813244) (u:=268862) (v:=285246) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20216463360=891330786 :=
  positive_midpoint (a:=20210688000) (b:=20216463360) (c:=20222730240) (lo:=891087715) (mid:=891330786) (hi:=891595018) (u:=243071) (v:=264232) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20254679040=892941604 :=
  positive_midpoint (a:=20222730240) (b:=20254679040) (c:=20286504960) (lo:=891595018) (mid:=892941604) (hi:=894281946) (u:=1346586) (v:=1340342) b640_960 b960_1280 (c640 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20241899520=892402972 :=
  positive_midpoint (a:=20222730240) (b:=20241899520) (c:=20254679040) (lo:=891595018) (mid:=892402972) (hi:=892941604) (u:=807954) (v:=538632) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20235632640=892139045 :=
  positive_midpoint (a:=20222730240) (b:=20235632640) (c:=20241899520) (lo:=891595018) (mid:=892139045) (hi:=892402972) (u:=544027) (v:=263927) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20229120000=891864816 :=
  positive_midpoint (a:=20222730240) (b:=20229120000) (c:=20235632640) (lo:=891595018) (mid:=891864816) (hi:=892139045) (u:=269798) (v:=274229) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20248289280=892672453 :=
  positive_midpoint (a:=20241899520) (b:=20248289280) (c:=20254679040) (lo:=892402972) (mid:=892672453) (hi:=892941604) (u:=269481) (v:=269151) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20274094080=893759543 :=
  positive_midpoint (a:=20254679040) (b:=20274094080) (c:=20286504960) (lo:=892941604) (mid:=893759543) (hi:=894281946) (u:=817939) (v:=522403) b960_1152 b1152_1280 (c960 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20267654648=893488228 :=
  positive_midpoint (a:=20254679040) (b:=20267654648) (c:=20274094080) (lo:=892941604) (mid:=893488228) (hi:=893759543) (u:=546624) (v:=271315) b960_1088 b1088_1152 (c960 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20261068800=893211073 :=
  positive_midpoint (a:=20254679040) (b:=20261068800) (c:=20267654648) (lo:=892941604) (mid:=893211073) (hi:=893488228) (u:=269469) (v:=277155) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20279869440=894002449 :=
  positive_midpoint (a:=20274094080) (b:=20279869440) (c:=20286504960) (lo:=893759543) (mid:=894002449) (hi:=894281946) (u:=242906) (v:=279497) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20351262720=897010391 :=
  positive_midpoint (a:=20286504960) (b:=20351262720) (c:=20415121072) (lo:=894281946) (mid:=897010391) (hi:=899701766) (u:=2728445) (v:=2691375) b1280_1920 b1920_2560 (c1280 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20319436800=895669352 :=
  positive_midpoint (a:=20286504960) (b:=20319436800) (c:=20351262720) (lo:=894281946) (mid:=895669352) (hi:=897010391) (u:=1387406) (v:=1341039) b1280_1600 b1600_1920 (c1280 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20305920000=895100300 :=
  positive_midpoint (a:=20286504960) (b:=20305920000) (c:=20319436800) (lo:=894281946) (mid:=895100300) (hi:=895669352) (u:=818354) (v:=569052) b1280_1472 b1472_1600 (c1280 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20299284480=894820838 :=
  positive_midpoint (a:=20286504960) (b:=20299284480) (c:=20305920000) (lo:=894281946) (mid:=894820838) (hi:=895100300) (u:=538892) (v:=279462) b1280_1408 b1408_1472 (c1280 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20293263360=894566824 :=
  positive_midpoint (a:=20286504960) (b:=20293263360) (c:=20299284480) (lo:=894281946) (mid:=894566824) (hi:=894820838) (u:=284878) (v:=254014) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20312432640=895374473 :=
  positive_midpoint (a:=20305920000) (b:=20312432640) (c:=20319436800) (lo:=895100300) (mid:=895374473) (hi:=895669352) (u:=274173) (v:=294879) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20338606080=896477081 :=
  positive_midpoint (a:=20319436800) (b:=20338606080) (c:=20351262720) (lo:=895669352) (mid:=896477081) (hi:=897010391) (u:=807729) (v:=533310) b1600_1792 b1792_1920 (c1600 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20332104597=896203447 :=
  positive_midpoint (a:=20319436800) (b:=20332104597) (c:=20338606080) (lo:=895669352) (mid:=896203447) (hi:=896477081) (u:=534095) (v:=273634) b1600_1728 b1728_1792 (c1600 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20325703680=895933528 :=
  positive_midpoint (a:=20319436800) (b:=20325703680) (c:=20332104597) (lo:=895669352) (mid:=895933528) (hi:=896203447) (u:=264176) (v:=269919) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20344762343=896736519 :=
  positive_midpoint (a:=20338606080) (b:=20344762343) (c:=20351262720) (lo:=896477081) (mid:=896736519) (hi:=897010391) (u:=259438) (v:=273872) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20383578175=898372528 :=
  positive_midpoint (a:=20351262720) (b:=20383578175) (c:=20415121072) (lo:=897010391) (mid:=898372528) (hi:=899701766) (u:=1362137) (v:=1329238) b1920_2240 b2240_2560 (c1920 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20370186240=897807789 :=
  positive_midpoint (a:=20351262720) (b:=20370186240) (c:=20383578175) (lo:=897010391) (mid:=897807789) (hi:=898372528) (u:=797398) (v:=564739) b1920_2112 b2112_2240 (c1920 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20364042240=897548746 :=
  positive_midpoint (a:=20351262720) (b:=20364042240) (c:=20370186240) (lo:=897010391) (mid:=897548746) (hi:=897807789) (u:=538355) (v:=259043) b1920_2048 b2048_2112 (c1920 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20357518745=897274070 :=
  positive_midpoint (a:=20351262720) (b:=20357518745) (c:=20364042240) (lo:=897010391) (mid:=897274070) (hi:=897548746) (u:=263679) (v:=274676) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20376821760=898087214 :=
  positive_midpoint (a:=20370186240) (b:=20376821760) (c:=20383578175) (lo:=897807789) (mid:=898087214) (hi:=898372528) (u:=279425) (v:=285314) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20402503680=899169755 :=
  positive_midpoint (a:=20383578175) (b:=20402503680) (c:=20415121072) (lo:=898372528) (mid:=899169755) (hi:=899701766) (u:=797227) (v:=532011) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20396359680=898911217 :=
  positive_midpoint (a:=20383578175) (b:=20396359680) (c:=20402503680) (lo:=898372528) (mid:=898911217) (hi:=899169755) (u:=538689) (v:=258538) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20389355520=898616028 :=
  positive_midpoint (a:=20383578175) (b:=20389355520) (c:=20396359680) (lo:=898372528) (mid:=898616028) (hi:=898911217) (u:=243500) (v:=295189) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20408893440=899439341 :=
  positive_midpoint (a:=20402503680) (b:=20408893440) (c:=20415121072) (lo:=899169755) (mid:=899439341) (hi:=899701766) (u:=269586) (v:=262425) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20542955520=905086029 :=
  positive_midpoint (a:=20415121072) (b:=20542955520) (c:=20663623680) (lo:=899701766) (mid:=905086029) (hi:=910166351) (u:=5384263) (v:=5080322) b2560_3840 b3840_5020 (c2560 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20478935040=902389127 :=
  positive_midpoint (a:=20415121072) (b:=20478935040) (c:=20542955520) (lo:=899701766) (mid:=902389127) (hi:=905086029) (u:=2687361) (v:=2696902) b2560_3200 b3200_3840 (c2560 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20447347059=901058570 :=
  positive_midpoint (a:=20415121072) (b:=20447347059) (c:=20478935040) (lo:=899701766) (mid:=901058570) (hi:=902389127) (u:=1356804) (v:=1330557) b2560_2880 b2880_3200 (c2560 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20434329600=900509894 :=
  positive_midpoint (a:=20415121072) (b:=20434329600) (c:=20447347059) (lo:=899701766) (mid:=900509894) (hi:=901058570) (u:=808128) (v:=548676) b2560_2752 b2752_2880 (c2560 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20427816960=900236075 :=
  positive_midpoint (a:=20415121072) (b:=20427816960) (c:=20434329600) (lo:=899701766) (mid:=900236075) (hi:=900509894) (u:=534309) (v:=273819) b2560_2688 b2688_2752 (c2560 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20421541459=899971617 :=
  positive_midpoint (a:=20415121072) (b:=20421541459) (c:=20427816960) (lo:=899701766) (mid:=899971617) (hi:=900236075) (u:=269851) (v:=264458) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20440826873=900783975 :=
  positive_midpoint (a:=20434329600) (b:=20440826873) (c:=20447347059) (lo:=900509894) (mid:=900783975) (hi:=901058570) (u:=274081) (v:=274595) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20466178617=901851675 :=
  positive_midpoint (a:=20447347059) (b:=20466178617) (c:=20478935040) (lo:=901058570) (mid:=901851675) (hi:=902389127) (u:=793105) (v:=537452) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20460257280=901602255 :=
  positive_midpoint (a:=20447347059) (b:=20460257280) (c:=20466178617) (lo:=901058570) (mid:=901602255) (hi:=901851675) (u:=543685) (v:=249420) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20453744640=901328135 :=
  positive_midpoint (a:=20447347059) (b:=20453744640) (c:=20460257280) (lo:=901058570) (mid:=901328135) (hi:=901602255) (u:=269565) (v:=274120) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20473036800=902140675 :=
  positive_midpoint (a:=20466178617) (b:=20473036800) (c:=20478935040) (lo:=901851675) (mid:=902140675) (hi:=902389127) (u:=289000) (v:=248452) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20510638080=903724096 :=
  positive_midpoint (a:=20478935040) (b:=20510638080) (c:=20542955520) (lo:=902389127) (mid:=903724096) (hi:=905086029) (u:=1334969) (v:=1361933) b3200_3520 b3520_3840 (c3200 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20498227200=903201474 :=
  positive_midpoint (a:=20478935040) (b:=20498227200) (c:=20510638080) (lo:=902389127) (mid:=903201474) (hi:=903724096) (u:=812347) (v:=522622) b3200_3392 b3392_3520 (c3200 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20491591680=902922105 :=
  positive_midpoint (a:=20478935040) (b:=20491591680) (c:=20498227200) (lo:=902389127) (mid:=902922105) (hi:=903201474) (u:=532978) (v:=279369) b3200_3328 b3328_3392 (c3200 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20485044893=902646492 :=
  positive_midpoint (a:=20478935040) (b:=20485044893) (c:=20491591680) (lo:=902389127) (mid:=902646492) (hi:=902922105) (u:=257365) (v:=275613) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20504248320=903455063 :=
  positive_midpoint (a:=20498227200) (b:=20504248320) (c:=20510638080) (lo:=903201474) (mid:=903455063) (hi:=903724096) (u:=253589) (v:=269033) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20530053120=904542055 :=
  positive_midpoint (a:=20510638080) (b:=20530053120) (c:=20542955520) (lo:=903724096) (mid:=904542055) (hi:=905086029) (u:=817959) (v:=543974) b3520_3712 b3712_3840 (c3520 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20523471669=904265169 :=
  positive_midpoint (a:=20510638080) (b:=20523471669) (c:=20530053120) (lo:=903724096) (mid:=904265169) (hi:=904542055) (u:=541073) (v:=276886) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20517027840=903993758 :=
  positive_midpoint (a:=20510638080) (b:=20517027840) (c:=20523471669) (lo:=903724096) (mid:=903993758) (hi:=904265169) (u:=269662) (v:=271411) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20536284535=904804808 :=
  positive_midpoint (a:=20530053120) (b:=20536284535) (c:=20542955520) (lo:=904542055) (mid:=904804808) (hi:=905086029) (u:=262753) (v:=281221) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20607836160=907817725 :=
  positive_midpoint (a:=20542955520) (b:=20607836160) (c:=20663623680) (lo:=905086029) (mid:=907817725) (hi:=910166351) (u:=2731696) (v:=2348626) b3840_4480 b4480_5020 (c3840 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20574395988=906410009 :=
  positive_midpoint (a:=20542955520) (b:=20574395988) (c:=20607836160) (lo:=905086029) (mid:=906410009) (hi:=907817725) (u:=1323980) (v:=1407716) b3840_4160 b4160_4480 (c3840 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20561704648=905875972 :=
  positive_midpoint (a:=20542955520) (b:=20561704648) (c:=20574395988) (lo:=905086029) (mid:=905875972) (hi:=906410009) (u:=789943) (v:=534037) b3840_4032 b4032_4160 (c3840 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20555364848=905608975 :=
  positive_midpoint (a:=20542955520) (b:=20555364848) (c:=20561704648) (lo:=905086029) (mid:=905608975) (hi:=905875972) (u:=522946) (v:=266997) b3840_3968 b3968_4032 (c3840 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20549028956=905341994 :=
  positive_midpoint (a:=20542955520) (b:=20549028956) (c:=20555364848) (lo:=905086029) (mid:=905341994) (hi:=905608975) (u:=255965) (v:=266981) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568023040=906141619 :=
  positive_midpoint (a:=20561704648) (b:=20568023040) (c:=20574395988) (lo:=905875972) (mid:=906141619) (hi:=906410009) (u:=265647) (v:=268390) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20594442240=907253621 :=
  positive_midpoint (a:=20574395988) (b:=20594442240) (c:=20607836160) (lo:=906410009) (mid:=907253621) (hi:=907817725) (u:=843612) (v:=564104) b4160_4352 b4352_4480 (c4160 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20587806720=906974400 :=
  positive_midpoint (a:=20574395988) (b:=20587806720) (c:=20594442240) (lo:=906410009) (mid:=906974400) (hi:=907253621) (u:=564391) (v:=279221) b4160_4288 b4288_4352 (c4160 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20580925440=906684820 :=
  positive_midpoint (a:=20574395988) (b:=20580925440) (c:=20587806720) (lo:=906410009) (mid:=906684820) (hi:=906974400) (u:=274811) (v:=289580) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20601077760=907532981 :=
  positive_midpoint (a:=20594442240) (b:=20601077760) (c:=20607836160) (lo:=907253621) (mid:=907532981) (hi:=907817725) (u:=279360) (v:=284744) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20641382400=909230604 :=
  positive_midpoint (a:=20607836160) (b:=20641382400) (c:=20663623680) (lo:=907817725) (mid:=909230604) (hi:=910166351) (u:=1412879) (v:=935747) b4480_4800 b4800_5020 (c4480 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20628111360=908671805 :=
  positive_midpoint (a:=20607836160) (b:=20628111360) (c:=20641382400) (lo:=907817725) (mid:=908671805) (hi:=909230604) (u:=854080) (v:=558799) b4480_4672 b4672_4800 (c4480 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20620984320=908371526 :=
  positive_midpoint (a:=20607836160) (b:=20620984320) (c:=20628111360) (lo:=907817725) (mid:=908371526) (hi:=908671805) (u:=553801) (v:=300279) b4480_4608 b4608_4672 (c4480 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20614348800=908092046 :=
  positive_midpoint (a:=20607836160) (b:=20614348800) (c:=20620984320) (lo:=907817725) (mid:=908092046) (hi:=908371526) (u:=274321) (v:=279480) b4480_4544 b4544_4608 (c4480 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20634746880=908951208 :=
  positive_midpoint (a:=20628111360) (b:=20634746880) (c:=20641382400) (lo:=908671805) (mid:=908951208) (hi:=909230604) (u:=279403) (v:=279396) b4672_4736 b4736_4800 (c4672 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20654284800=909773372 :=
  positive_midpoint (a:=20641382400) (b:=20654284800) (c:=20663623680) (lo:=909230604) (mid:=909773372) (hi:=910166351) (u:=542768) (v:=392979) b4800_4928 b4928_5020 (c4800 h0 h1) (c5020 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20647772160=909499449 :=
  positive_midpoint (a:=20641382400) (b:=20647772160) (c:=20654284800) (lo:=909230604) (mid:=909499449) (hi:=909773372) (u:=268845) (v:=273923) b4800_4864 b4864_4928 (c4800 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20660551680=910037352 :=
  positive_midpoint (a:=20654284800) (b:=20660551680) (c:=20663623680) (lo:=909773372) (mid:=910037352) (hi:=910166351) (u:=263980) (v:=128999) b4928_4992 b4992_5020 (c4928 h0 h1) (c5020 h0 h1) (by decide) (by decide)
end ConfirmedCensus20160307200To20663623680
