module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Bounds0
import ConfirmedCensus15127142400To15630458880Bounds1
import ConfirmedCensus15127142400To15630458880Bounds10
import ConfirmedCensus15127142400To15630458880Bounds11
import ConfirmedCensus15127142400To15630458880Bounds12
import ConfirmedCensus15127142400To15630458880Bounds13
import ConfirmedCensus15127142400To15630458880Bounds14
import ConfirmedCensus15127142400To15630458880Bounds15
import ConfirmedCensus15127142400To15630458880Bounds16
import ConfirmedCensus15127142400To15630458880Bounds17
import ConfirmedCensus15127142400To15630458880Bounds18
import ConfirmedCensus15127142400To15630458880Bounds19
import ConfirmedCensus15127142400To15630458880Bounds2
import ConfirmedCensus15127142400To15630458880Bounds20
import ConfirmedCensus15127142400To15630458880Bounds21
import ConfirmedCensus15127142400To15630458880Bounds22
import ConfirmedCensus15127142400To15630458880Bounds23
import ConfirmedCensus15127142400To15630458880Bounds24
import ConfirmedCensus15127142400To15630458880Bounds25
import ConfirmedCensus15127142400To15630458880Bounds26
import ConfirmedCensus15127142400To15630458880Bounds27
import ConfirmedCensus15127142400To15630458880Bounds28
import ConfirmedCensus15127142400To15630458880Bounds29
import ConfirmedCensus15127142400To15630458880Bounds3
import ConfirmedCensus15127142400To15630458880Bounds30
import ConfirmedCensus15127142400To15630458880Bounds31
import ConfirmedCensus15127142400To15630458880Bounds32
import ConfirmedCensus15127142400To15630458880Bounds33
import ConfirmedCensus15127142400To15630458880Bounds34
import ConfirmedCensus15127142400To15630458880Bounds35
import ConfirmedCensus15127142400To15630458880Bounds36
import ConfirmedCensus15127142400To15630458880Bounds37
import ConfirmedCensus15127142400To15630458880Bounds38
import ConfirmedCensus15127142400To15630458880Bounds39
import ConfirmedCensus15127142400To15630458880Bounds4
import ConfirmedCensus15127142400To15630458880Bounds40
import ConfirmedCensus15127142400To15630458880Bounds41
import ConfirmedCensus15127142400To15630458880Bounds42
import ConfirmedCensus15127142400To15630458880Bounds43
import ConfirmedCensus15127142400To15630458880Bounds44
import ConfirmedCensus15127142400To15630458880Bounds45
import ConfirmedCensus15127142400To15630458880Bounds46
import ConfirmedCensus15127142400To15630458880Bounds47
import ConfirmedCensus15127142400To15630458880Bounds48
import ConfirmedCensus15127142400To15630458880Bounds49
import ConfirmedCensus15127142400To15630458880Bounds5
import ConfirmedCensus15127142400To15630458880Bounds50
import ConfirmedCensus15127142400To15630458880Bounds51
import ConfirmedCensus15127142400To15630458880Bounds52
import ConfirmedCensus15127142400To15630458880Bounds53
import ConfirmedCensus15127142400To15630458880Bounds54
import ConfirmedCensus15127142400To15630458880Bounds55
import ConfirmedCensus15127142400To15630458880Bounds56
import ConfirmedCensus15127142400To15630458880Bounds57
import ConfirmedCensus15127142400To15630458880Bounds58
import ConfirmedCensus15127142400To15630458880Bounds59
import ConfirmedCensus15127142400To15630458880Bounds6
import ConfirmedCensus15127142400To15630458880Bounds60
import ConfirmedCensus15127142400To15630458880Bounds61
import ConfirmedCensus15127142400To15630458880Bounds62
import ConfirmedCensus15127142400To15630458880Bounds63
import ConfirmedCensus15127142400To15630458880Bounds64
import ConfirmedCensus15127142400To15630458880Bounds65
import ConfirmedCensus15127142400To15630458880Bounds66
import ConfirmedCensus15127142400To15630458880Bounds67
import ConfirmedCensus15127142400To15630458880Bounds68
import ConfirmedCensus15127142400To15630458880Bounds69
import ConfirmedCensus15127142400To15630458880Bounds7
import ConfirmedCensus15127142400To15630458880Bounds70
import ConfirmedCensus15127142400To15630458880Bounds71
import ConfirmedCensus15127142400To15630458880Bounds72
import ConfirmedCensus15127142400To15630458880Bounds73
import ConfirmedCensus15127142400To15630458880Bounds74
import ConfirmedCensus15127142400To15630458880Bounds75
import ConfirmedCensus15127142400To15630458880Bounds76
import ConfirmedCensus15127142400To15630458880Bounds77
import ConfirmedCensus15127142400To15630458880Bounds78
import ConfirmedCensus15127142400To15630458880Bounds79
import ConfirmedCensus15127142400To15630458880Bounds8
import ConfirmedCensus15127142400To15630458880Bounds80
import ConfirmedCensus15127142400To15630458880Bounds81
import ConfirmedCensus15127142400To15630458880Bounds82
import ConfirmedCensus15127142400To15630458880Bounds83
import ConfirmedCensus15127142400To15630458880Bounds84
import ConfirmedCensus15127142400To15630458880Bounds85
import ConfirmedCensus15127142400To15630458880Bounds86
import ConfirmedCensus15127142400To15630458880Bounds87
import ConfirmedCensus15127142400To15630458880Bounds88
import ConfirmedCensus15127142400To15630458880Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem b0_128 : Nat.count Nat.Prime 15127142400+461553 ≤ Nat.count Nat.Prime 15137955840 :=
  join_positive_delta (a:=15127142400) (b:=15132782601) (c:=15137955840) (u:=240387) (v:=221166) (w:=461553) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 15127142400+700420 ≤ Nat.count Nat.Prime 15143553314 :=
  join_positive_delta (a:=15127142400) (b:=15137955840) (c:=15143553314) (u:=461553) (v:=238867) (w:=700420) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 15143553314+464668 ≤ Nat.count Nat.Prime 15154431232 :=
  join_positive_delta (a:=15143553314) (b:=15149137920) (c:=15154431232) (u:=238732) (v:=225936) (w:=464668) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 15143553314+703858 ≤ Nat.count Nat.Prime 15160036930 :=
  join_positive_delta (a:=15143553314) (b:=15154431232) (c:=15160036930) (u:=464668) (v:=239190) (w:=703858) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 15127142400+1404278 ≤ Nat.count Nat.Prime 15160036930 :=
  join_positive_delta (a:=15127142400) (b:=15143553314) (c:=15160036930) (u:=700420) (v:=703858) (w:=1404278) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 15160036930+482342 ≤ Nat.count Nat.Prime 15171352845 :=
  join_positive_delta (a:=15160036930) (b:=15165480960) (c:=15171352845) (u:=231899) (v:=250443) (w:=482342) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 15160036930+718274 ≤ Nat.count Nat.Prime 15176878936 :=
  join_positive_delta (a:=15160036930) (b:=15171352845) (c:=15176878936) (u:=482342) (v:=235932) (w:=718274) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 15176878936+486005 ≤ Nat.count Nat.Prime 15188266154 :=
  join_positive_delta (a:=15176878936) (b:=15182731769) (c:=15188266154) (u:=249788) (v:=236217) (w:=486005) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 15176878936+715810 ≤ Nat.count Nat.Prime 15193666065 :=
  join_positive_delta (a:=15176878936) (b:=15188266154) (c:=15193666065) (u:=486005) (v:=229805) (w:=715810) b576_704 b704_768 (by decide)
theorem b384_768 : Nat.count Nat.Prime 15160036930+1434084 ≤ Nat.count Nat.Prime 15193666065 :=
  join_positive_delta (a:=15160036930) (b:=15176878936) (c:=15193666065) (u:=718274) (v:=715810) (w:=1434084) b384_576 b576_768 (by decide)
theorem b0_768 : Nat.count Nat.Prime 15127142400+2838362 ≤ Nat.count Nat.Prime 15193666065 :=
  join_positive_delta (a:=15127142400) (b:=15160036930) (c:=15193666065) (u:=1404278) (v:=1434084) (w:=2838362) b0_384 b384_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 15193666065+501355 ≤ Nat.count Nat.Prime 15205416960 :=
  join_positive_delta (a:=15193666065) (b:=15199208426) (c:=15205416960) (u:=236237) (v:=265118) (w:=501355) b768_832 b832_896 (by decide)
theorem b768_960 : Nat.count Nat.Prime 15193666065+727670 ≤ Nat.count Nat.Prime 15210721734 :=
  join_positive_delta (a:=15193666065) (b:=15205416960) (c:=15210721734) (u:=501355) (v:=226315) (w:=727670) b768_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 15210721734+486058 ≤ Nat.count Nat.Prime 15222113469 :=
  join_positive_delta (a:=15210721734) (b:=15216476160) (c:=15222113469) (u:=245514) (v:=240544) (w:=486058) b960_1024 b1024_1088 (by decide)
theorem b960_1152 : Nat.count Nat.Prime 15210721734+732876 ≤ Nat.count Nat.Prime 15227904000 :=
  join_positive_delta (a:=15210721734) (b:=15222113469) (c:=15227904000) (u:=486058) (v:=246818) (w:=732876) b960_1088 b1088_1152 (by decide)
theorem b768_1152 : Nat.count Nat.Prime 15193666065+1460546 ≤ Nat.count Nat.Prime 15227904000 :=
  join_positive_delta (a:=15193666065) (b:=15210721734) (c:=15227904000) (u:=727670) (v:=732876) (w:=1460546) b768_960 b960_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 15227904000+471320 ≤ Nat.count Nat.Prime 15238963200 :=
  join_positive_delta (a:=15227904000) (b:=15233556480) (c:=15238963200) (u:=240921) (v:=230399) (w:=471320) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 15227904000+738462 ≤ Nat.count Nat.Prime 15245227101 :=
  join_positive_delta (a:=15227904000) (b:=15238963200) (c:=15245227101) (u:=471320) (v:=267142) (w:=738462) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 15245227101+485960 ≤ Nat.count Nat.Prime 15256624045 :=
  join_positive_delta (a:=15245227101) (b:=15251179298) (c:=15256624045) (u:=253915) (v:=232045) (w:=485960) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 15227904000+1224422 ≤ Nat.count Nat.Prime 15256624045 :=
  join_positive_delta (a:=15227904000) (b:=15245227101) (c:=15256624045) (u:=738462) (v:=485960) (w:=1224422) b1152_1344 b1344_1472 (by decide)
theorem b768_1472 : Nat.count Nat.Prime 15193666065+2684968 ≤ Nat.count Nat.Prime 15256624045 :=
  join_positive_delta (a:=15193666065) (b:=15227904000) (c:=15256624045) (u:=1460546) (v:=1224422) (w:=2684968) b768_1152 b1152_1472 (by decide)
theorem b0_1472 : Nat.count Nat.Prime 15127142400+5523330 ≤ Nat.count Nat.Prime 15256624045 :=
  join_positive_delta (a:=15127142400) (b:=15193666065) (c:=15256624045) (u:=2838362) (v:=2684968) (w:=5523330) b0_768 b768_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 15256624045+478524 ≤ Nat.count Nat.Prime 15267840000 :=
  join_positive_delta (a:=15256624045) (b:=15262064640) (c:=15267840000) (u:=232353) (v:=246171) (w:=478524) b1472_1536 b1536_1600 (by decide)
theorem b1472_1664 : Nat.count Nat.Prime 15256624045+709360 ≤ Nat.count Nat.Prime 15273261560 :=
  join_positive_delta (a:=15256624045) (b:=15267840000) (c:=15273261560) (u:=478524) (v:=230836) (w:=709360) b1472_1600 b1600_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 15273261560+492144 ≤ Nat.count Nat.Prime 15284797440 :=
  join_positive_delta (a:=15273261560) (b:=15278776320) (c:=15284797440) (u:=235128) (v:=257016) (w:=492144) b1664_1728 b1728_1792 (by decide)
theorem b1664_1856 : Nat.count Nat.Prime 15273261560+717493 ≤ Nat.count Nat.Prime 15290081280 :=
  join_positive_delta (a:=15273261560) (b:=15284797440) (c:=15290081280) (u:=492144) (v:=225349) (w:=717493) b1664_1792 b1792_1856 (by decide)
theorem b1472_1856 : Nat.count Nat.Prime 15256624045+1426853 ≤ Nat.count Nat.Prime 15290081280 :=
  join_positive_delta (a:=15256624045) (b:=15273261560) (c:=15290081280) (u:=709360) (v:=717493) (w:=1426853) b1472_1664 b1664_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 15290081280+460924 ≤ Nat.count Nat.Prime 15300894720 :=
  join_positive_delta (a:=15290081280) (b:=15295488000) (c:=15300894720) (u:=230377) (v:=230547) (w:=460924) b1856_1920 b1920_1984 (by decide)
theorem b1856_2048 : Nat.count Nat.Prime 15290081280+716876 ≤ Nat.count Nat.Prime 15306915840 :=
  join_positive_delta (a:=15290081280) (b:=15300894720) (c:=15306915840) (u:=460924) (v:=255952) (w:=716876) b1856_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 15306915840+488299 ≤ Nat.count Nat.Prime 15318369329 :=
  join_positive_delta (a:=15306915840) (b:=15312936960) (c:=15318369329) (u:=256852) (v:=231447) (w:=488299) b2048_2112 b2112_2176 (by decide)
theorem b1856_2176 : Nat.count Nat.Prime 15290081280+1205175 ≤ Nat.count Nat.Prime 15318369329 :=
  join_positive_delta (a:=15290081280) (b:=15306915840) (c:=15318369329) (u:=716876) (v:=488299) (w:=1205175) b1856_2048 b2048_2176 (by decide)
theorem b1472_2176 : Nat.count Nat.Prime 15256624045+2632028 ≤ Nat.count Nat.Prime 15318369329 :=
  join_positive_delta (a:=15256624045) (b:=15290081280) (c:=15318369329) (u:=1426853) (v:=1205175) (w:=2632028) b1472_1856 b1856_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 15318369329+460000 ≤ Nat.count Nat.Prime 15329157120 :=
  join_positive_delta (a:=15318369329) (b:=15323862165) (c:=15329157120) (u:=234472) (v:=225528) (w:=460000) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 15318369329+695774 ≤ Nat.count Nat.Prime 15334686720 :=
  join_positive_delta (a:=15318369329) (b:=15329157120) (c:=15334686720) (u:=460000) (v:=235774) (w:=695774) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 15334686720+477230 ≤ Nat.count Nat.Prime 15345872958 :=
  join_positive_delta (a:=15334686720) (b:=15340646731) (c:=15345872958) (u:=254198) (v:=223032) (w:=477230) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 15334686720+744361 ≤ Nat.count Nat.Prime 15352135680 :=
  join_positive_delta (a:=15334686720) (b:=15345872958) (c:=15352135680) (u:=477230) (v:=267131) (w:=744361) b2368_2496 b2496_2560 (by decide)
theorem b2176_2560 : Nat.count Nat.Prime 15318369329+1440135 ≤ Nat.count Nat.Prime 15352135680 :=
  join_positive_delta (a:=15318369329) (b:=15334686720) (c:=15352135680) (u:=695774) (v:=744361) (w:=1440135) b2176_2368 b2368_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 15352135680+471287 ≤ Nat.count Nat.Prime 15363194880 :=
  join_positive_delta (a:=15352135680) (b:=15357609619) (c:=15363194880) (u:=233303) (v:=237984) (w:=471287) b2560_2624 b2624_2688 (by decide)
theorem b2560_2752 : Nat.count Nat.Prime 15352135680+732975 ≤ Nat.count Nat.Prime 15369338880 :=
  join_positive_delta (a:=15352135680) (b:=15363194880) (c:=15369338880) (u:=471287) (v:=261688) (w:=732975) b2560_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 15369338880+497836 ≤ Nat.count Nat.Prime 15381012480 :=
  join_positive_delta (a:=15369338880) (b:=15375114240) (c:=15381012480) (u:=245796) (v:=252040) (w:=497836) b2752_2816 b2816_2880 (by decide)
theorem b2560_2880 : Nat.count Nat.Prime 15352135680+1230811 ≤ Nat.count Nat.Prime 15381012480 :=
  join_positive_delta (a:=15352135680) (b:=15369338880) (c:=15381012480) (u:=732975) (v:=497836) (w:=1230811) b2560_2752 b2752_2880 (by decide)
theorem b2176_2880 : Nat.count Nat.Prime 15318369329+2670946 ≤ Nat.count Nat.Prime 15381012480 :=
  join_positive_delta (a:=15318369329) (b:=15352135680) (c:=15381012480) (u:=1440135) (v:=1230811) (w:=2670946) b2176_2560 b2560_2880 (by decide)
theorem b1472_2880 : Nat.count Nat.Prime 15256624045+5302974 ≤ Nat.count Nat.Prime 15381012480 :=
  join_positive_delta (a:=15256624045) (b:=15318369329) (c:=15381012480) (u:=2632028) (v:=2670946) (w:=5302974) b1472_2176 b2176_2880 (by decide)
theorem b0_2880 : Nat.count Nat.Prime 15127142400+10826304 ≤ Nat.count Nat.Prime 15381012480 :=
  join_positive_delta (a:=15127142400) (b:=15256624045) (c:=15381012480) (u:=5523330) (v:=5302974) (w:=10826304) b0_1472 b1472_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 15381012480+487950 ≤ Nat.count Nat.Prime 15392440320 :=
  join_positive_delta (a:=15381012480) (b:=15387156480) (c:=15392440320) (u:=262250) (v:=225700) (w:=487950) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 15381012480+702595 ≤ Nat.count Nat.Prime 15397478202 :=
  join_positive_delta (a:=15381012480) (b:=15392440320) (c:=15397478202) (u:=487950) (v:=214645) (w:=702595) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 15397478202+491432 ≤ Nat.count Nat.Prime 15409009032 :=
  join_positive_delta (a:=15397478202) (b:=15403253760) (c:=15409009032) (u:=246056) (v:=245376) (w:=491432) b3072_3136 b3136_3200 (by decide)
theorem b3072_3264 : Nat.count Nat.Prime 15397478202+738358 ≤ Nat.count Nat.Prime 15414804480 :=
  join_positive_delta (a:=15397478202) (b:=15409009032) (c:=15414804480) (u:=491432) (v:=246926) (w:=738358) b3072_3200 b3200_3264 (by decide)
theorem b2880_3264 : Nat.count Nat.Prime 15381012480+1440953 ≤ Nat.count Nat.Prime 15414804480 :=
  join_positive_delta (a:=15381012480) (b:=15397478202) (c:=15414804480) (u:=702595) (v:=738358) (w:=1440953) b2880_3072 b3072_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 15414804480+494530 ≤ Nat.count Nat.Prime 15426409087 :=
  join_positive_delta (a:=15414804480) (b:=15420825600) (c:=15426409087) (u:=256619) (v:=237911) (w:=494530) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 15414804480+722597 ≤ Nat.count Nat.Prime 15431761920 :=
  join_positive_delta (a:=15414804480) (b:=15426409087) (c:=15431761920) (u:=494530) (v:=228067) (w:=722597) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 15431761920+471577 ≤ Nat.count Nat.Prime 15442821120 :=
  join_positive_delta (a:=15431761920) (b:=15437537280) (c:=15442821120) (u:=246059) (v:=225518) (w:=471577) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 15414804480+1194174 ≤ Nat.count Nat.Prime 15442821120 :=
  join_positive_delta (a:=15414804480) (b:=15431761920) (c:=15442821120) (u:=722597) (v:=471577) (w:=1194174) b3264_3456 b3456_3584 (by decide)
theorem b2880_3584 : Nat.count Nat.Prime 15381012480+2635127 ≤ Nat.count Nat.Prime 15442821120 :=
  join_positive_delta (a:=15381012480) (b:=15414804480) (c:=15442821120) (u:=1440953) (v:=1194174) (w:=2635127) b2880_3264 b3264_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 15442821120+481683 ≤ Nat.count Nat.Prime 15454126080 :=
  join_positive_delta (a:=15442821120) (b:=15448286090) (c:=15454126080) (u:=232700) (v:=248983) (w:=481683) b3584_3648 b3648_3712 (by decide)
theorem b3584_3776 : Nat.count Nat.Prime 15442821120+706645 ≤ Nat.count Nat.Prime 15459409920 :=
  join_positive_delta (a:=15442821120) (b:=15454126080) (c:=15459409920) (u:=481683) (v:=224962) (w:=706645) b3584_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 15459409920+508372 ≤ Nat.count Nat.Prime 15471329280 :=
  join_positive_delta (a:=15459409920) (b:=15465431040) (c:=15471329280) (u:=257278) (v:=251094) (w:=508372) b3776_3840 b3840_3904 (by decide)
theorem b3776_3968 : Nat.count Nat.Prime 15459409920+738510 ≤ Nat.count Nat.Prime 15476736000 :=
  join_positive_delta (a:=15459409920) (b:=15471329280) (c:=15476736000) (u:=508372) (v:=230138) (w:=738510) b3776_3904 b3904_3968 (by decide)
theorem b3584_3968 : Nat.count Nat.Prime 15442821120+1445155 ≤ Nat.count Nat.Prime 15476736000 :=
  join_positive_delta (a:=15442821120) (b:=15459409920) (c:=15476736000) (u:=706645) (v:=738510) (w:=1445155) b3584_3776 b3776_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 15476736000+492695 ≤ Nat.count Nat.Prime 15488291626 :=
  join_positive_delta (a:=15476736000) (b:=15482634240) (c:=15488291626) (u:=251354) (v:=241341) (w:=492695) b3968_4032 b4032_4096 (by decide)
theorem b3968_4160 : Nat.count Nat.Prime 15476736000+717466 ≤ Nat.count Nat.Prime 15493570560 :=
  join_positive_delta (a:=15476736000) (b:=15488291626) (c:=15493570560) (u:=492695) (v:=224771) (w:=717466) b3968_4096 b4096_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 15493570560+507519 ≤ Nat.count Nat.Prime 15505486617 :=
  join_positive_delta (a:=15493570560) (b:=15499837440) (c:=15505486617) (u:=266752) (v:=240767) (w:=507519) b4160_4224 b4224_4288 (by decide)
theorem b3968_4288 : Nat.count Nat.Prime 15476736000+1224985 ≤ Nat.count Nat.Prime 15505486617 :=
  join_positive_delta (a:=15476736000) (b:=15493570560) (c:=15505486617) (u:=717466) (v:=507519) (w:=1224985) b3968_4160 b4160_4288 (by decide)
theorem b3584_4288 : Nat.count Nat.Prime 15442821120+2670140 ≤ Nat.count Nat.Prime 15505486617 :=
  join_positive_delta (a:=15442821120) (b:=15476736000) (c:=15505486617) (u:=1445155) (v:=1224985) (w:=2670140) b3584_3968 b3968_4288 (by decide)
theorem b2880_4288 : Nat.count Nat.Prime 15381012480+5305267 ≤ Nat.count Nat.Prime 15505486617 :=
  join_positive_delta (a:=15381012480) (b:=15442821120) (c:=15505486617) (u:=2635127) (v:=2670140) (w:=5305267) b2880_3584 b3584_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 15505486617+453473 ≤ Nat.count Nat.Prime 15516120474 :=
  join_positive_delta (a:=15505486617) (b:=15510681431) (c:=15516120474) (u:=222061) (v:=231412) (w:=453473) b4288_4352 b4352_4416 (by decide)
theorem b4288_4480 : Nat.count Nat.Prime 15505486617+693547 ≤ Nat.count Nat.Prime 15521756070 :=
  join_positive_delta (a:=15505486617) (b:=15516120474) (c:=15521756070) (u:=453473) (v:=240074) (w:=693547) b4288_4416 b4416_4480 (by decide)
theorem b4480_4608 : Nat.count Nat.Prime 15521756070+474970 ≤ Nat.count Nat.Prime 15532892160 :=
  join_positive_delta (a:=15521756070) (b:=15526993920) (c:=15532892160) (u:=223306) (v:=251664) (w:=474970) b4480_4544 b4544_4608 (by decide)
theorem b4480_4672 : Nat.count Nat.Prime 15521756070+716417 ≤ Nat.count Nat.Prime 15538544640 :=
  join_positive_delta (a:=15521756070) (b:=15532892160) (c:=15538544640) (u:=474970) (v:=241447) (w:=716417) b4480_4608 b4608_4672 (by decide)
theorem b4288_4672 : Nat.count Nat.Prime 15505486617+1409964 ≤ Nat.count Nat.Prime 15538544640 :=
  join_positive_delta (a:=15505486617) (b:=15521756070) (c:=15538544640) (u:=693547) (v:=716417) (w:=1409964) b4288_4480 b4480_4672 (by decide)
theorem b4672_4800 : Nat.count Nat.Prime 15538544640+507820 ≤ Nat.count Nat.Prime 15550464000 :=
  join_positive_delta (a:=15538544640) (b:=15544565760) (c:=15550464000) (u:=256596) (v:=251224) (w:=507820) b4672_4736 b4736_4800 (by decide)
theorem b4672_4864 : Nat.count Nat.Prime 15538544640+732969 ≤ Nat.count Nat.Prime 15555747840 :=
  join_positive_delta (a:=15538544640) (b:=15550464000) (c:=15555747840) (u:=507820) (v:=225149) (w:=732969) b4672_4800 b4800_4864 (by decide)
theorem b4864_4992 : Nat.count Nat.Prime 15555747840+508404 ≤ Nat.count Nat.Prime 15567667200 :=
  join_positive_delta (a:=15555747840) (b:=15561891840) (c:=15567667200) (u:=262058) (v:=246346) (w:=508404) b4864_4928 b4928_4992 (by decide)
theorem b4672_4992 : Nat.count Nat.Prime 15538544640+1241373 ≤ Nat.count Nat.Prime 15567667200 :=
  join_positive_delta (a:=15538544640) (b:=15555747840) (c:=15567667200) (u:=732969) (v:=508404) (w:=1241373) b4672_4864 b4864_4992 (by decide)
theorem b4288_4992 : Nat.count Nat.Prime 15505486617+2651337 ≤ Nat.count Nat.Prime 15567667200 :=
  join_positive_delta (a:=15505486617) (b:=15538544640) (c:=15567667200) (u:=1409964) (v:=1241373) (w:=2651337) b4288_4672 b4672_4992 (by decide)
theorem b4992_5120 : Nat.count Nat.Prime 15567667200+500674 ≤ Nat.count Nat.Prime 15579405895 :=
  join_positive_delta (a:=15567667200) (b:=15573565440) (c:=15579405895) (u:=251660) (v:=249014) (w:=500674) b4992_5056 b5056_5120 (by decide)
theorem b4992_5184 : Nat.count Nat.Prime 15567667200+742633 ≤ Nat.count Nat.Prime 15585087565 :=
  join_positive_delta (a:=15567667200) (b:=15579405895) (c:=15585087565) (u:=500674) (v:=241959) (w:=742633) b4992_5120 b5120_5184 (by decide)
theorem b5184_5312 : Nat.count Nat.Prime 15585087565+493222 ≤ Nat.count Nat.Prime 15596666880 :=
  join_positive_delta (a:=15585087565) (b:=15590627539) (c:=15596666880) (u:=236059) (v:=257163) (w:=493222) b5184_5248 b5248_5312 (by decide)
theorem b5184_5376 : Nat.count Nat.Prime 15585087565+733664 ≤ Nat.count Nat.Prime 15602319360 :=
  join_positive_delta (a:=15585087565) (b:=15596666880) (c:=15602319360) (u:=493222) (v:=240442) (w:=733664) b5184_5312 b5312_5376 (by decide)
theorem b4992_5376 : Nat.count Nat.Prime 15567667200+1476297 ≤ Nat.count Nat.Prime 15602319360 :=
  join_positive_delta (a:=15567667200) (b:=15585087565) (c:=15602319360) (u:=742633) (v:=733664) (w:=1476297) b4992_5184 b5184_5376 (by decide)
theorem b5376_5504 : Nat.count Nat.Prime 15602319360+492416 ≤ Nat.count Nat.Prime 15613870080 :=
  join_positive_delta (a:=15602319360) (b:=15608217600) (c:=15613870080) (u:=251512) (v:=240904) (w:=492416) b5376_5440 b5440_5504 (by decide)
theorem b5376_5568 : Nat.count Nat.Prime 15602319360+738355 ≤ Nat.count Nat.Prime 15619655150 :=
  join_positive_delta (a:=15602319360) (b:=15613870080) (c:=15619655150) (u:=492416) (v:=245939) (w:=738355) b5376_5504 b5504_5568 (by decide)
theorem b5568_5687 : Nat.count Nat.Prime 15619655150+460922 ≤ Nat.count Nat.Prime 15630458880 :=
  join_positive_delta (a:=15619655150) (b:=15625175040) (c:=15630458880) (u:=235177) (v:=225745) (w:=460922) b5568_5632 b5632_5687 (by decide)
theorem b5376_5687 : Nat.count Nat.Prime 15602319360+1199277 ≤ Nat.count Nat.Prime 15630458880 :=
  join_positive_delta (a:=15602319360) (b:=15619655150) (c:=15630458880) (u:=738355) (v:=460922) (w:=1199277) b5376_5568 b5568_5687 (by decide)
theorem b4992_5687 : Nat.count Nat.Prime 15567667200+2675574 ≤ Nat.count Nat.Prime 15630458880 :=
  join_positive_delta (a:=15567667200) (b:=15602319360) (c:=15630458880) (u:=1476297) (v:=1199277) (w:=2675574) b4992_5376 b5376_5687 (by decide)
theorem b4288_5687 : Nat.count Nat.Prime 15505486617+5326911 ≤ Nat.count Nat.Prime 15630458880 :=
  join_positive_delta (a:=15505486617) (b:=15567667200) (c:=15630458880) (u:=2651337) (v:=2675574) (w:=5326911) b4288_4992 b4992_5687 (by decide)
theorem b2880_5687 : Nat.count Nat.Prime 15381012480+10632178 ≤ Nat.count Nat.Prime 15630458880 :=
  join_positive_delta (a:=15381012480) (b:=15505486617) (c:=15630458880) (u:=5305267) (v:=5326911) (w:=10632178) b2880_4288 b4288_5687 (by decide)
theorem b0_5687 : Nat.count Nat.Prime 15127142400+21458482 ≤ Nat.count Nat.Prime 15630458880 :=
  join_positive_delta (a:=15127142400) (b:=15381012480) (c:=15630458880) (u:=10826304) (v:=10632178) (w:=21458482) b0_2880 b2880_5687 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15127142400=675606633 := h0
theorem c5687 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15630458880=697065115 := h1
theorem c2880 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15381012480=686432937 :=
  positive_midpoint (a:=15127142400) (b:=15381012480) (c:=15630458880) (lo:=675606633) (mid:=686432937) (hi:=697065115) (u:=10826304) (v:=10632178) b0_2880 b2880_5687 (c0 h0 h1) (c5687 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15256624045=681129963 :=
  positive_midpoint (a:=15127142400) (b:=15256624045) (c:=15381012480) (lo:=675606633) (mid:=681129963) (hi:=686432937) (u:=5523330) (v:=5302974) b0_1472 b1472_2880 (c0 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15193666065=678444995 :=
  positive_midpoint (a:=15127142400) (b:=15193666065) (c:=15256624045) (lo:=675606633) (mid:=678444995) (hi:=681129963) (u:=2838362) (v:=2684968) b0_768 b768_1472 (c0 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15160036930=677010911 :=
  positive_midpoint (a:=15127142400) (b:=15160036930) (c:=15193666065) (lo:=675606633) (mid:=677010911) (hi:=678444995) (u:=1404278) (v:=1434084) b0_384 b384_768 (c0 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143553314=676307053 :=
  positive_midpoint (a:=15127142400) (b:=15143553314) (c:=15160036930) (lo:=675606633) (mid:=676307053) (hi:=677010911) (u:=700420) (v:=703858) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137955840=676068186 :=
  positive_midpoint (a:=15127142400) (b:=15137955840) (c:=15143553314) (lo:=675606633) (mid:=676068186) (hi:=676307053) (u:=461553) (v:=238867) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132782601=675847020 :=
  positive_midpoint (a:=15127142400) (b:=15132782601) (c:=15137955840) (lo:=675606633) (mid:=675847020) (hi:=676068186) (u:=240387) (v:=221166) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15154431232=676771721 :=
  positive_midpoint (a:=15143553314) (b:=15154431232) (c:=15160036930) (lo:=676307053) (mid:=676771721) (hi:=677010911) (u:=464668) (v:=239190) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15149137920=676545785 :=
  positive_midpoint (a:=15143553314) (b:=15149137920) (c:=15154431232) (lo:=676307053) (mid:=676545785) (hi:=676771721) (u:=238732) (v:=225936) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176878936=677729185 :=
  positive_midpoint (a:=15160036930) (b:=15176878936) (c:=15193666065) (lo:=677010911) (mid:=677729185) (hi:=678444995) (u:=718274) (v:=715810) b384_576 b576_768 (c384 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171352845=677493253 :=
  positive_midpoint (a:=15160036930) (b:=15171352845) (c:=15176878936) (lo:=677010911) (mid:=677493253) (hi:=677729185) (u:=482342) (v:=235932) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15165480960=677242810 :=
  positive_midpoint (a:=15160036930) (b:=15165480960) (c:=15171352845) (lo:=677010911) (mid:=677242810) (hi:=677493253) (u:=231899) (v:=250443) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15188266154=678215190 :=
  positive_midpoint (a:=15176878936) (b:=15188266154) (c:=15193666065) (lo:=677729185) (mid:=678215190) (hi:=678444995) (u:=486005) (v:=229805) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15182731769=677978973 :=
  positive_midpoint (a:=15176878936) (b:=15182731769) (c:=15188266154) (lo:=677729185) (mid:=677978973) (hi:=678215190) (u:=249788) (v:=236217) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15227904000=679905541 :=
  positive_midpoint (a:=15193666065) (b:=15227904000) (c:=15256624045) (lo:=678444995) (mid:=679905541) (hi:=681129963) (u:=1460546) (v:=1224422) b768_1152 b1152_1472 (c768 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15210721734=679172665 :=
  positive_midpoint (a:=15193666065) (b:=15210721734) (c:=15227904000) (lo:=678444995) (mid:=679172665) (hi:=679905541) (u:=727670) (v:=732876) b768_960 b960_1152 (c768 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15205416960=678946350 :=
  positive_midpoint (a:=15193666065) (b:=15205416960) (c:=15210721734) (lo:=678444995) (mid:=678946350) (hi:=679172665) (u:=501355) (v:=226315) b768_896 b896_960 (c768 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15199208426=678681232 :=
  positive_midpoint (a:=15193666065) (b:=15199208426) (c:=15205416960) (lo:=678444995) (mid:=678681232) (hi:=678946350) (u:=236237) (v:=265118) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15222113469=679658723 :=
  positive_midpoint (a:=15210721734) (b:=15222113469) (c:=15227904000) (lo:=679172665) (mid:=679658723) (hi:=679905541) (u:=486058) (v:=246818) b960_1088 b1088_1152 (c960 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15216476160=679418179 :=
  positive_midpoint (a:=15210721734) (b:=15216476160) (c:=15222113469) (lo:=679172665) (mid:=679418179) (hi:=679658723) (u:=245514) (v:=240544) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15245227101=680644003 :=
  positive_midpoint (a:=15227904000) (b:=15245227101) (c:=15256624045) (lo:=679905541) (mid:=680644003) (hi:=681129963) (u:=738462) (v:=485960) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15238963200=680376861 :=
  positive_midpoint (a:=15227904000) (b:=15238963200) (c:=15245227101) (lo:=679905541) (mid:=680376861) (hi:=680644003) (u:=471320) (v:=267142) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15233556480=680146462 :=
  positive_midpoint (a:=15227904000) (b:=15233556480) (c:=15238963200) (lo:=679905541) (mid:=680146462) (hi:=680376861) (u:=240921) (v:=230399) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15251179298=680897918 :=
  positive_midpoint (a:=15245227101) (b:=15251179298) (c:=15256624045) (lo:=680644003) (mid:=680897918) (hi:=681129963) (u:=253915) (v:=232045) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15318369329=683761991 :=
  positive_midpoint (a:=15256624045) (b:=15318369329) (c:=15381012480) (lo:=681129963) (mid:=683761991) (hi:=686432937) (u:=2632028) (v:=2670946) b1472_2176 b2176_2880 (c1472 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15290081280=682556816 :=
  positive_midpoint (a:=15256624045) (b:=15290081280) (c:=15318369329) (lo:=681129963) (mid:=682556816) (hi:=683761991) (u:=1426853) (v:=1205175) b1472_1856 b1856_2176 (c1472 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15273261560=681839323 :=
  positive_midpoint (a:=15256624045) (b:=15273261560) (c:=15290081280) (lo:=681129963) (mid:=681839323) (hi:=682556816) (u:=709360) (v:=717493) b1472_1664 b1664_1856 (c1472 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15267840000=681608487 :=
  positive_midpoint (a:=15256624045) (b:=15267840000) (c:=15273261560) (lo:=681129963) (mid:=681608487) (hi:=681839323) (u:=478524) (v:=230836) b1472_1600 b1600_1664 (c1472 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15262064640=681362316 :=
  positive_midpoint (a:=15256624045) (b:=15262064640) (c:=15267840000) (lo:=681129963) (mid:=681362316) (hi:=681608487) (u:=232353) (v:=246171) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15284797440=682331467 :=
  positive_midpoint (a:=15273261560) (b:=15284797440) (c:=15290081280) (lo:=681839323) (mid:=682331467) (hi:=682556816) (u:=492144) (v:=225349) b1664_1792 b1792_1856 (c1664 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15278776320=682074451 :=
  positive_midpoint (a:=15273261560) (b:=15278776320) (c:=15284797440) (lo:=681839323) (mid:=682074451) (hi:=682331467) (u:=235128) (v:=257016) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15306915840=683273692 :=
  positive_midpoint (a:=15290081280) (b:=15306915840) (c:=15318369329) (lo:=682556816) (mid:=683273692) (hi:=683761991) (u:=716876) (v:=488299) b1856_2048 b2048_2176 (c1856 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15300894720=683017740 :=
  positive_midpoint (a:=15290081280) (b:=15300894720) (c:=15306915840) (lo:=682556816) (mid:=683017740) (hi:=683273692) (u:=460924) (v:=255952) b1856_1984 b1984_2048 (c1856 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15295488000=682787193 :=
  positive_midpoint (a:=15290081280) (b:=15295488000) (c:=15300894720) (lo:=682556816) (mid:=682787193) (hi:=683017740) (u:=230377) (v:=230547) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15312936960=683530544 :=
  positive_midpoint (a:=15306915840) (b:=15312936960) (c:=15318369329) (lo:=683273692) (mid:=683530544) (hi:=683761991) (u:=256852) (v:=231447) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15352135680=685202126 :=
  positive_midpoint (a:=15318369329) (b:=15352135680) (c:=15381012480) (lo:=683761991) (mid:=685202126) (hi:=686432937) (u:=1440135) (v:=1230811) b2176_2560 b2560_2880 (c2176 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15334686720=684457765 :=
  positive_midpoint (a:=15318369329) (b:=15334686720) (c:=15352135680) (lo:=683761991) (mid:=684457765) (hi:=685202126) (u:=695774) (v:=744361) b2176_2368 b2368_2560 (c2176 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15329157120=684221991 :=
  positive_midpoint (a:=15318369329) (b:=15329157120) (c:=15334686720) (lo:=683761991) (mid:=684221991) (hi:=684457765) (u:=460000) (v:=235774) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15323862165=683996463 :=
  positive_midpoint (a:=15318369329) (b:=15323862165) (c:=15329157120) (lo:=683761991) (mid:=683996463) (hi:=684221991) (u:=234472) (v:=225528) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15345872958=684934995 :=
  positive_midpoint (a:=15334686720) (b:=15345872958) (c:=15352135680) (lo:=684457765) (mid:=684934995) (hi:=685202126) (u:=477230) (v:=267131) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15340646731=684711963 :=
  positive_midpoint (a:=15334686720) (b:=15340646731) (c:=15345872958) (lo:=684457765) (mid:=684711963) (hi:=684934995) (u:=254198) (v:=223032) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15369338880=685935101 :=
  positive_midpoint (a:=15352135680) (b:=15369338880) (c:=15381012480) (lo:=685202126) (mid:=685935101) (hi:=686432937) (u:=732975) (v:=497836) b2560_2752 b2752_2880 (c2560 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15363194880=685673413 :=
  positive_midpoint (a:=15352135680) (b:=15363194880) (c:=15369338880) (lo:=685202126) (mid:=685673413) (hi:=685935101) (u:=471287) (v:=261688) b2560_2688 b2688_2752 (c2560 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15357609619=685435429 :=
  positive_midpoint (a:=15352135680) (b:=15357609619) (c:=15363194880) (lo:=685202126) (mid:=685435429) (hi:=685673413) (u:=233303) (v:=237984) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15375114240=686180897 :=
  positive_midpoint (a:=15369338880) (b:=15375114240) (c:=15381012480) (lo:=685935101) (mid:=686180897) (hi:=686432937) (u:=245796) (v:=252040) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15505486617=691738204 :=
  positive_midpoint (a:=15381012480) (b:=15505486617) (c:=15630458880) (lo:=686432937) (mid:=691738204) (hi:=697065115) (u:=5305267) (v:=5326911) b2880_4288 b4288_5687 (c2880 h0 h1) (c5687 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15442821120=689068064 :=
  positive_midpoint (a:=15381012480) (b:=15442821120) (c:=15505486617) (lo:=686432937) (mid:=689068064) (hi:=691738204) (u:=2635127) (v:=2670140) b2880_3584 b3584_4288 (c2880 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15414804480=687873890 :=
  positive_midpoint (a:=15381012480) (b:=15414804480) (c:=15442821120) (lo:=686432937) (mid:=687873890) (hi:=689068064) (u:=1440953) (v:=1194174) b2880_3264 b3264_3584 (c2880 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15397478202=687135532 :=
  positive_midpoint (a:=15381012480) (b:=15397478202) (c:=15414804480) (lo:=686432937) (mid:=687135532) (hi:=687873890) (u:=702595) (v:=738358) b2880_3072 b3072_3264 (c2880 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15392440320=686920887 :=
  positive_midpoint (a:=15381012480) (b:=15392440320) (c:=15397478202) (lo:=686432937) (mid:=686920887) (hi:=687135532) (u:=487950) (v:=214645) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15387156480=686695187 :=
  positive_midpoint (a:=15381012480) (b:=15387156480) (c:=15392440320) (lo:=686432937) (mid:=686695187) (hi:=686920887) (u:=262250) (v:=225700) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15409009032=687626964 :=
  positive_midpoint (a:=15397478202) (b:=15409009032) (c:=15414804480) (lo:=687135532) (mid:=687626964) (hi:=687873890) (u:=491432) (v:=246926) b3072_3200 b3200_3264 (c3072 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15403253760=687381588 :=
  positive_midpoint (a:=15397478202) (b:=15403253760) (c:=15409009032) (lo:=687135532) (mid:=687381588) (hi:=687626964) (u:=246056) (v:=245376) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15431761920=688596487 :=
  positive_midpoint (a:=15414804480) (b:=15431761920) (c:=15442821120) (lo:=687873890) (mid:=688596487) (hi:=689068064) (u:=722597) (v:=471577) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15426409087=688368420 :=
  positive_midpoint (a:=15414804480) (b:=15426409087) (c:=15431761920) (lo:=687873890) (mid:=688368420) (hi:=688596487) (u:=494530) (v:=228067) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15420825600=688130509 :=
  positive_midpoint (a:=15414804480) (b:=15420825600) (c:=15426409087) (lo:=687873890) (mid:=688130509) (hi:=688368420) (u:=256619) (v:=237911) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15437537280=688842546 :=
  positive_midpoint (a:=15431761920) (b:=15437537280) (c:=15442821120) (lo:=688596487) (mid:=688842546) (hi:=689068064) (u:=246059) (v:=225518) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15476736000=690513219 :=
  positive_midpoint (a:=15442821120) (b:=15476736000) (c:=15505486617) (lo:=689068064) (mid:=690513219) (hi:=691738204) (u:=1445155) (v:=1224985) b3584_3968 b3968_4288 (c3584 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15459409920=689774709 :=
  positive_midpoint (a:=15442821120) (b:=15459409920) (c:=15476736000) (lo:=689068064) (mid:=689774709) (hi:=690513219) (u:=706645) (v:=738510) b3584_3776 b3776_3968 (c3584 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15454126080=689549747 :=
  positive_midpoint (a:=15442821120) (b:=15454126080) (c:=15459409920) (lo:=689068064) (mid:=689549747) (hi:=689774709) (u:=481683) (v:=224962) b3584_3712 b3712_3776 (c3584 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15448286090=689300764 :=
  positive_midpoint (a:=15442821120) (b:=15448286090) (c:=15454126080) (lo:=689068064) (mid:=689300764) (hi:=689549747) (u:=232700) (v:=248983) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15471329280=690283081 :=
  positive_midpoint (a:=15459409920) (b:=15471329280) (c:=15476736000) (lo:=689774709) (mid:=690283081) (hi:=690513219) (u:=508372) (v:=230138) b3776_3904 b3904_3968 (c3776 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15465431040=690031987 :=
  positive_midpoint (a:=15459409920) (b:=15465431040) (c:=15471329280) (lo:=689774709) (mid:=690031987) (hi:=690283081) (u:=257278) (v:=251094) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493570560=691230685 :=
  positive_midpoint (a:=15476736000) (b:=15493570560) (c:=15505486617) (lo:=690513219) (mid:=691230685) (hi:=691738204) (u:=717466) (v:=507519) b3968_4160 b4160_4288 (c3968 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488291626=691005914 :=
  positive_midpoint (a:=15476736000) (b:=15488291626) (c:=15493570560) (lo:=690513219) (mid:=691005914) (hi:=691230685) (u:=492695) (v:=224771) b3968_4096 b4096_4160 (c3968 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15482634240=690764573 :=
  positive_midpoint (a:=15476736000) (b:=15482634240) (c:=15488291626) (lo:=690513219) (mid:=690764573) (hi:=691005914) (u:=251354) (v:=241341) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15499837440=691497437 :=
  positive_midpoint (a:=15493570560) (b:=15499837440) (c:=15505486617) (lo:=691230685) (mid:=691497437) (hi:=691738204) (u:=266752) (v:=240767) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15567667200=694389541 :=
  positive_midpoint (a:=15505486617) (b:=15567667200) (c:=15630458880) (lo:=691738204) (mid:=694389541) (hi:=697065115) (u:=2651337) (v:=2675574) b4288_4992 b4992_5687 (c4288 h0 h1) (c5687 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15538544640=693148168 :=
  positive_midpoint (a:=15505486617) (b:=15538544640) (c:=15567667200) (lo:=691738204) (mid:=693148168) (hi:=694389541) (u:=1409964) (v:=1241373) b4288_4672 b4672_4992 (c4288 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15521756070=692431751 :=
  positive_midpoint (a:=15505486617) (b:=15521756070) (c:=15538544640) (lo:=691738204) (mid:=692431751) (hi:=693148168) (u:=693547) (v:=716417) b4288_4480 b4480_4672 (c4288 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15516120474=692191677 :=
  positive_midpoint (a:=15505486617) (b:=15516120474) (c:=15521756070) (lo:=691738204) (mid:=692191677) (hi:=692431751) (u:=453473) (v:=240074) b4288_4416 b4416_4480 (c4288 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15510681431=691960265 :=
  positive_midpoint (a:=15505486617) (b:=15510681431) (c:=15516120474) (lo:=691738204) (mid:=691960265) (hi:=692191677) (u:=222061) (v:=231412) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15532892160=692906721 :=
  positive_midpoint (a:=15521756070) (b:=15532892160) (c:=15538544640) (lo:=692431751) (mid:=692906721) (hi:=693148168) (u:=474970) (v:=241447) b4480_4608 b4608_4672 (c4480 h0 h1) (c4672 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15526993920=692655057 :=
  positive_midpoint (a:=15521756070) (b:=15526993920) (c:=15532892160) (lo:=692431751) (mid:=692655057) (hi:=692906721) (u:=223306) (v:=251664) b4480_4544 b4544_4608 (c4480 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15555747840=693881137 :=
  positive_midpoint (a:=15538544640) (b:=15555747840) (c:=15567667200) (lo:=693148168) (mid:=693881137) (hi:=694389541) (u:=732969) (v:=508404) b4672_4864 b4864_4992 (c4672 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15550464000=693655988 :=
  positive_midpoint (a:=15538544640) (b:=15550464000) (c:=15555747840) (lo:=693148168) (mid:=693655988) (hi:=693881137) (u:=507820) (v:=225149) b4672_4800 b4800_4864 (c4672 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15544565760=693404764 :=
  positive_midpoint (a:=15538544640) (b:=15544565760) (c:=15550464000) (lo:=693148168) (mid:=693404764) (hi:=693655988) (u:=256596) (v:=251224) b4672_4736 b4736_4800 (c4672 h0 h1) (c4800 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15561891840=694143195 :=
  positive_midpoint (a:=15555747840) (b:=15561891840) (c:=15567667200) (lo:=693881137) (mid:=694143195) (hi:=694389541) (u:=262058) (v:=246346) b4864_4928 b4928_4992 (c4864 h0 h1) (c4992 h0 h1) (by decide) (by decide)
theorem c5376 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15602319360=695865838 :=
  positive_midpoint (a:=15567667200) (b:=15602319360) (c:=15630458880) (lo:=694389541) (mid:=695865838) (hi:=697065115) (u:=1476297) (v:=1199277) b4992_5376 b5376_5687 (c4992 h0 h1) (c5687 h0 h1) (by decide) (by decide)
theorem c5184 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15585087565=695132174 :=
  positive_midpoint (a:=15567667200) (b:=15585087565) (c:=15602319360) (lo:=694389541) (mid:=695132174) (hi:=695865838) (u:=742633) (v:=733664) b4992_5184 b5184_5376 (c4992 h0 h1) (c5376 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15579405895=694890215 :=
  positive_midpoint (a:=15567667200) (b:=15579405895) (c:=15585087565) (lo:=694389541) (mid:=694890215) (hi:=695132174) (u:=500674) (v:=241959) b4992_5120 b5120_5184 (c4992 h0 h1) (c5184 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15573565440=694641201 :=
  positive_midpoint (a:=15567667200) (b:=15573565440) (c:=15579405895) (lo:=694389541) (mid:=694641201) (hi:=694890215) (u:=251660) (v:=249014) b4992_5056 b5056_5120 (c4992 h0 h1) (c5120 h0 h1) (by decide) (by decide)
theorem c5312 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15596666880=695625396 :=
  positive_midpoint (a:=15585087565) (b:=15596666880) (c:=15602319360) (lo:=695132174) (mid:=695625396) (hi:=695865838) (u:=493222) (v:=240442) b5184_5312 b5312_5376 (c5184 h0 h1) (c5376 h0 h1) (by decide) (by decide)
theorem c5248 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15590627539=695368233 :=
  positive_midpoint (a:=15585087565) (b:=15590627539) (c:=15596666880) (lo:=695132174) (mid:=695368233) (hi:=695625396) (u:=236059) (v:=257163) b5184_5248 b5248_5312 (c5184 h0 h1) (c5312 h0 h1) (by decide) (by decide)
theorem c5568 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15619655150=696604193 :=
  positive_midpoint (a:=15602319360) (b:=15619655150) (c:=15630458880) (lo:=695865838) (mid:=696604193) (hi:=697065115) (u:=738355) (v:=460922) b5376_5568 b5568_5687 (c5376 h0 h1) (c5687 h0 h1) (by decide) (by decide)
theorem c5504 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15613870080=696358254 :=
  positive_midpoint (a:=15602319360) (b:=15613870080) (c:=15619655150) (lo:=695865838) (mid:=696358254) (hi:=696604193) (u:=492416) (v:=245939) b5376_5504 b5504_5568 (c5376 h0 h1) (c5568 h0 h1) (by decide) (by decide)
theorem c5440 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15608217600=696117350 :=
  positive_midpoint (a:=15602319360) (b:=15608217600) (c:=15613870080) (lo:=695865838) (mid:=696117350) (hi:=696358254) (u:=251512) (v:=240904) b5376_5440 b5440_5504 (c5376 h0 h1) (c5504 h0 h1) (by decide) (by decide)
theorem c5632 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15625175040=696839370 :=
  positive_midpoint (a:=15619655150) (b:=15625175040) (c:=15630458880) (lo:=696604193) (mid:=696839370) (hi:=697065115) (u:=235177) (v:=225745) b5568_5632 b5632_5687 (c5568 h0 h1) (c5687 h0 h1) (by decide) (by decide)
end ConfirmedCensus15127142400To15630458880
