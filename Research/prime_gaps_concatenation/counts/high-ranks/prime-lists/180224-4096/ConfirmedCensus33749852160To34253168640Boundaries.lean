module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33749852160To34253168640Bounds0
import ConfirmedCensus33749852160To34253168640Bounds1
import ConfirmedCensus33749852160To34253168640Bounds10
import ConfirmedCensus33749852160To34253168640Bounds11
import ConfirmedCensus33749852160To34253168640Bounds12
import ConfirmedCensus33749852160To34253168640Bounds13
import ConfirmedCensus33749852160To34253168640Bounds14
import ConfirmedCensus33749852160To34253168640Bounds15
import ConfirmedCensus33749852160To34253168640Bounds16
import ConfirmedCensus33749852160To34253168640Bounds17
import ConfirmedCensus33749852160To34253168640Bounds18
import ConfirmedCensus33749852160To34253168640Bounds19
import ConfirmedCensus33749852160To34253168640Bounds2
import ConfirmedCensus33749852160To34253168640Bounds20
import ConfirmedCensus33749852160To34253168640Bounds21
import ConfirmedCensus33749852160To34253168640Bounds22
import ConfirmedCensus33749852160To34253168640Bounds23
import ConfirmedCensus33749852160To34253168640Bounds24
import ConfirmedCensus33749852160To34253168640Bounds25
import ConfirmedCensus33749852160To34253168640Bounds26
import ConfirmedCensus33749852160To34253168640Bounds27
import ConfirmedCensus33749852160To34253168640Bounds28
import ConfirmedCensus33749852160To34253168640Bounds29
import ConfirmedCensus33749852160To34253168640Bounds3
import ConfirmedCensus33749852160To34253168640Bounds30
import ConfirmedCensus33749852160To34253168640Bounds31
import ConfirmedCensus33749852160To34253168640Bounds32
import ConfirmedCensus33749852160To34253168640Bounds33
import ConfirmedCensus33749852160To34253168640Bounds34
import ConfirmedCensus33749852160To34253168640Bounds35
import ConfirmedCensus33749852160To34253168640Bounds36
import ConfirmedCensus33749852160To34253168640Bounds37
import ConfirmedCensus33749852160To34253168640Bounds38
import ConfirmedCensus33749852160To34253168640Bounds39
import ConfirmedCensus33749852160To34253168640Bounds4
import ConfirmedCensus33749852160To34253168640Bounds40
import ConfirmedCensus33749852160To34253168640Bounds41
import ConfirmedCensus33749852160To34253168640Bounds42
import ConfirmedCensus33749852160To34253168640Bounds43
import ConfirmedCensus33749852160To34253168640Bounds44
import ConfirmedCensus33749852160To34253168640Bounds45
import ConfirmedCensus33749852160To34253168640Bounds46
import ConfirmedCensus33749852160To34253168640Bounds47
import ConfirmedCensus33749852160To34253168640Bounds48
import ConfirmedCensus33749852160To34253168640Bounds49
import ConfirmedCensus33749852160To34253168640Bounds5
import ConfirmedCensus33749852160To34253168640Bounds50
import ConfirmedCensus33749852160To34253168640Bounds51
import ConfirmedCensus33749852160To34253168640Bounds52
import ConfirmedCensus33749852160To34253168640Bounds53
import ConfirmedCensus33749852160To34253168640Bounds54
import ConfirmedCensus33749852160To34253168640Bounds55
import ConfirmedCensus33749852160To34253168640Bounds56
import ConfirmedCensus33749852160To34253168640Bounds57
import ConfirmedCensus33749852160To34253168640Bounds58
import ConfirmedCensus33749852160To34253168640Bounds59
import ConfirmedCensus33749852160To34253168640Bounds6
import ConfirmedCensus33749852160To34253168640Bounds60
import ConfirmedCensus33749852160To34253168640Bounds61
import ConfirmedCensus33749852160To34253168640Bounds62
import ConfirmedCensus33749852160To34253168640Bounds63
import ConfirmedCensus33749852160To34253168640Bounds64
import ConfirmedCensus33749852160To34253168640Bounds65
import ConfirmedCensus33749852160To34253168640Bounds66
import ConfirmedCensus33749852160To34253168640Bounds67
import ConfirmedCensus33749852160To34253168640Bounds68
import ConfirmedCensus33749852160To34253168640Bounds69
import ConfirmedCensus33749852160To34253168640Bounds7
import ConfirmedCensus33749852160To34253168640Bounds8
import ConfirmedCensus33749852160To34253168640Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33749852160To34253168640
theorem b0_128 : Nat.count Nat.Prime 33749852160+587976 ≤ Nat.count Nat.Prime 33764106240 :=
  join_positive_delta (a:=33749852160) (b:=33756755571) (c:=33764106240) (u:=284635) (v:=303341) (w:=587976) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 33749852160+891907 ≤ Nat.count Nat.Prime 33771479040 :=
  join_positive_delta (a:=33749852160) (b:=33764106240) (c:=33771479040) (u:=587976) (v:=303931) (w:=891907) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 33771479040+602379 ≤ Nat.count Nat.Prime 33786101760 :=
  join_positive_delta (a:=33771479040) (b:=33778851840) (c:=33786101760) (u:=303525) (v:=298854) (w:=602379) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 33749852160+1494286 ≤ Nat.count Nat.Prime 33786101760 :=
  join_positive_delta (a:=33749852160) (b:=33771479040) (c:=33786101760) (u:=891907) (v:=602379) (w:=1494286) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 33786101760+577711 ≤ Nat.count Nat.Prime 33800110080 :=
  join_positive_delta (a:=33786101760) (b:=33793228800) (c:=33800110080) (u:=294083) (v:=283628) (w:=577711) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 33800110080+593385 ≤ Nat.count Nat.Prime 33814487040 :=
  join_positive_delta (a:=33800110080) (b:=33807237120) (c:=33814487040) (u:=294280) (v:=299105) (w:=593385) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 33786101760+1171096 ≤ Nat.count Nat.Prime 33814487040 :=
  join_positive_delta (a:=33786101760) (b:=33800110080) (c:=33814487040) (u:=577711) (v:=593385) (w:=1171096) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 33749852160+2665382 ≤ Nat.count Nat.Prime 33814487040 :=
  join_positive_delta (a:=33749852160) (b:=33786101760) (c:=33814487040) (u:=1494286) (v:=1171096) (w:=2665382) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 33814487040+618848 ≤ Nat.count Nat.Prime 33829478400 :=
  join_positive_delta (a:=33814487040) (b:=33821859840) (c:=33829478400) (u:=304470) (v:=314378) (w:=618848) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 33814487040+917760 ≤ Nat.count Nat.Prime 33836728320 :=
  join_positive_delta (a:=33814487040) (b:=33829478400) (c:=33836728320) (u:=618848) (v:=298912) (w:=917760) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 33836728320+603433 ≤ Nat.count Nat.Prime 33851351040 :=
  join_positive_delta (a:=33836728320) (b:=33844346880) (c:=33851351040) (u:=314590) (v:=288843) (w:=603433) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 33814487040+1521193 ≤ Nat.count Nat.Prime 33851351040 :=
  join_positive_delta (a:=33814487040) (b:=33836728320) (c:=33851351040) (u:=917760) (v:=603433) (w:=1521193) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 33851351040+607706 ≤ Nat.count Nat.Prime 33866096640 :=
  join_positive_delta (a:=33851351040) (b:=33858846720) (c:=33866096640) (u:=308817) (v:=298889) (w:=607706) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 33866096640+602667 ≤ Nat.count Nat.Prime 33880719360 :=
  join_positive_delta (a:=33866096640) (b:=33873223680) (c:=33880719360) (u:=293607) (v:=309060) (w:=602667) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 33851351040+1210373 ≤ Nat.count Nat.Prime 33880719360 :=
  join_positive_delta (a:=33851351040) (b:=33866096640) (c:=33880719360) (u:=607706) (v:=602667) (w:=1210373) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 33814487040+2731566 ≤ Nat.count Nat.Prime 33880719360 :=
  join_positive_delta (a:=33814487040) (b:=33851351040) (c:=33880719360) (u:=1521193) (v:=1210373) (w:=2731566) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 33749852160+5396948 ≤ Nat.count Nat.Prime 33880719360 :=
  join_positive_delta (a:=33749852160) (b:=33814487040) (c:=33880719360) (u:=2665382) (v:=2731566) (w:=5396948) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 33880719360+593332 ≤ Nat.count Nat.Prime 33895096320 :=
  join_positive_delta (a:=33880719360) (b:=33888092160) (c:=33895096320) (u:=304476) (v:=288856) (w:=593332) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 33880719360+892340 ≤ Nat.count Nat.Prime 33902346240 :=
  join_positive_delta (a:=33880719360) (b:=33895096320) (c:=33902346240) (u:=593332) (v:=299008) (w:=892340) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 33902346240+598679 ≤ Nat.count Nat.Prime 33916846080 :=
  join_positive_delta (a:=33902346240) (b:=33909473280) (c:=33916846080) (u:=294049) (v:=304630) (w:=598679) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 33880719360+1491019 ≤ Nat.count Nat.Prime 33916846080 :=
  join_positive_delta (a:=33880719360) (b:=33902346240) (c:=33916846080) (u:=892340) (v:=598679) (w:=1491019) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 33916846080+583021 ≤ Nat.count Nat.Prime 33930977280 :=
  join_positive_delta (a:=33916846080) (b:=33923727360) (c:=33930977280) (u:=283693) (v:=299328) (w:=583021) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 33930977280+612858 ≤ Nat.count Nat.Prime 33945845760 :=
  join_positive_delta (a:=33930977280) (b:=33938472960) (c:=33945845760) (u:=309079) (v:=303779) (w:=612858) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 33916846080+1195879 ≤ Nat.count Nat.Prime 33945845760 :=
  join_positive_delta (a:=33916846080) (b:=33930977280) (c:=33945845760) (u:=583021) (v:=612858) (w:=1195879) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 33880719360+2686898 ≤ Nat.count Nat.Prime 33945845760 :=
  join_positive_delta (a:=33880719360) (b:=33916846080) (c:=33945845760) (u:=1491019) (v:=1195879) (w:=2686898) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 33945845760+603317 ≤ Nat.count Nat.Prime 33960468480 :=
  join_positive_delta (a:=33945845760) (b:=33953218560) (c:=33960468480) (u:=304241) (v:=299076) (w:=603317) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 33960468480+597788 ≤ Nat.count Nat.Prime 33974968320 :=
  join_positive_delta (a:=33960468480) (b:=33967841280) (c:=33974968320) (u:=304184) (v:=293604) (w:=597788) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 33945845760+1201105 ≤ Nat.count Nat.Prime 33974968320 :=
  join_positive_delta (a:=33945845760) (b:=33960468480) (c:=33974968320) (u:=603317) (v:=597788) (w:=1201105) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 33974968320+582809 ≤ Nat.count Nat.Prime 33989099520 :=
  join_positive_delta (a:=33974968320) (b:=33981972480) (c:=33989099520) (u:=288803) (v:=294006) (w:=582809) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 33989099520+592458 ≤ Nat.count Nat.Prime 34003476480 :=
  join_positive_delta (a:=33989099520) (b:=33996103680) (c:=34003476480) (u:=288618) (v:=303840) (w:=592458) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 33974968320+1175267 ≤ Nat.count Nat.Prime 34003476480 :=
  join_positive_delta (a:=33974968320) (b:=33989099520) (c:=34003476480) (u:=582809) (v:=592458) (w:=1175267) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 33945845760+2376372 ≤ Nat.count Nat.Prime 34003476480 :=
  join_positive_delta (a:=33945845760) (b:=33974968320) (c:=34003476480) (u:=1201105) (v:=1175267) (w:=2376372) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 33880719360+5063270 ≤ Nat.count Nat.Prime 34003476480 :=
  join_positive_delta (a:=33880719360) (b:=33945845760) (c:=34003476480) (u:=2686898) (v:=2376372) (w:=5063270) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 33749852160+10460218 ≤ Nat.count Nat.Prime 34003476480 :=
  join_positive_delta (a:=33749852160) (b:=33880719360) (c:=34003476480) (u:=5396948) (v:=5063270) (w:=10460218) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 34003476480+592352 ≤ Nat.count Nat.Prime 34017853440 :=
  join_positive_delta (a:=34003476480) (b:=34010726400) (c:=34017853440) (u:=298728) (v:=293624) (w:=592352) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 34003476480+902155 ≤ Nat.count Nat.Prime 34025349120 :=
  join_positive_delta (a:=34003476480) (b:=34017853440) (c:=34025349120) (u:=592352) (v:=309803) (w:=902155) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 34025349120+607597 ≤ Nat.count Nat.Prime 34040094720 :=
  join_positive_delta (a:=34025349120) (b:=34032844800) (c:=34040094720) (u:=308860) (v:=298737) (w:=607597) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 34003476480+1509752 ≤ Nat.count Nat.Prime 34040094720 :=
  join_positive_delta (a:=34003476480) (b:=34025349120) (c:=34040094720) (u:=902155) (v:=607597) (w:=1509752) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 34040094720+597243 ≤ Nat.count Nat.Prime 34054594560 :=
  join_positive_delta (a:=34040094720) (b:=34047344640) (c:=34054594560) (u:=298502) (v:=298741) (w:=597243) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 34054594560+613502 ≤ Nat.count Nat.Prime 34069463040 :=
  join_positive_delta (a:=34054594560) (b:=34061721600) (c:=34069463040) (u:=294055) (v:=319447) (w:=613502) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 34040094720+1210745 ≤ Nat.count Nat.Prime 34069463040 :=
  join_positive_delta (a:=34040094720) (b:=34054594560) (c:=34069463040) (u:=597243) (v:=613502) (w:=1210745) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 34003476480+2720497 ≤ Nat.count Nat.Prime 34069463040 :=
  join_positive_delta (a:=34003476480) (b:=34040094720) (c:=34069463040) (u:=1509752) (v:=1210745) (w:=2720497) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 34069463040+597773 ≤ Nat.count Nat.Prime 34083962880 :=
  join_positive_delta (a:=34069463040) (b:=34076712960) (c:=34083962880) (u:=298842) (v:=298931) (w:=597773) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 34069463040+905322 ≤ Nat.count Nat.Prime 34091412715 :=
  join_positive_delta (a:=34069463040) (b:=34083962880) (c:=34091412715) (u:=597773) (v:=307549) (w:=905322) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 34091412715+604538 ≤ Nat.count Nat.Prime 34106081280 :=
  join_positive_delta (a:=34091412715) (b:=34098954240) (c:=34106081280) (u:=310724) (v:=293814) (w:=604538) b3008_3072 b3072_3136 (by decide)
theorem b2816_3136 : Nat.count Nat.Prime 34069463040+1509860 ≤ Nat.count Nat.Prime 34106081280 :=
  join_positive_delta (a:=34069463040) (b:=34091412715) (c:=34106081280) (u:=905322) (v:=604538) (w:=1509860) b2816_3008 b3008_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 34106081280+584542 ≤ Nat.count Nat.Prime 34120260270 :=
  join_positive_delta (a:=34106081280) (b:=34113208320) (c:=34120260270) (u:=293979) (v:=290563) (w:=584542) b3136_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 34120260270+616166 ≤ Nat.count Nat.Prime 34135203840 :=
  join_positive_delta (a:=34120260270) (b:=34127831040) (c:=34135203840) (u:=312250) (v:=303916) (w:=616166) b3264_3328 b3328_3392 (by decide)
theorem b3136_3392 : Nat.count Nat.Prime 34106081280+1200708 ≤ Nat.count Nat.Prime 34135203840 :=
  join_positive_delta (a:=34106081280) (b:=34120260270) (c:=34135203840) (u:=584542) (v:=616166) (w:=1200708) b3136_3264 b3264_3392 (by decide)
theorem b2816_3392 : Nat.count Nat.Prime 34069463040+2710568 ≤ Nat.count Nat.Prime 34135203840 :=
  join_positive_delta (a:=34069463040) (b:=34106081280) (c:=34135203840) (u:=1509860) (v:=1200708) (w:=2710568) b2816_3136 b3136_3392 (by decide)
theorem b2240_3392 : Nat.count Nat.Prime 34003476480+5431065 ≤ Nat.count Nat.Prime 34135203840 :=
  join_positive_delta (a:=34003476480) (b:=34069463040) (c:=34135203840) (u:=2720497) (v:=2710568) (w:=5431065) b2240_2816 b2816_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 34135203840+608426 ≤ Nat.count Nat.Prime 34149949440 :=
  join_positive_delta (a:=34135203840) (b:=34142699520) (c:=34149949440) (u:=309421) (v:=299005) (w:=608426) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 34135203840+907412 ≤ Nat.count Nat.Prime 34157199360 :=
  join_positive_delta (a:=34135203840) (b:=34149949440) (c:=34157199360) (u:=608426) (v:=298986) (w:=907412) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 34157199360+588198 ≤ Nat.count Nat.Prime 34171453440 :=
  join_positive_delta (a:=34157199360) (b:=34164323564) (c:=34171453440) (u:=294111) (v:=294087) (w:=588198) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 34135203840+1495610 ≤ Nat.count Nat.Prime 34171453440 :=
  join_positive_delta (a:=34135203840) (b:=34157199360) (c:=34171453440) (u:=907412) (v:=588198) (w:=1495610) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 34171453440+601004 ≤ Nat.count Nat.Prime 34186047307 :=
  join_positive_delta (a:=34171453440) (b:=34178949120) (c:=34186047307) (u:=308966) (v:=292038) (w:=601004) b3712_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 34186047307+597281 ≤ Nat.count Nat.Prime 34200545157 :=
  join_positive_delta (a:=34186047307) (b:=34192957440) (c:=34200545157) (u:=284742) (v:=312539) (w:=597281) b3840_3904 b3904_3968 (by decide)
theorem b3712_3968 : Nat.count Nat.Prime 34171453440+1198285 ≤ Nat.count Nat.Prime 34200545157 :=
  join_positive_delta (a:=34171453440) (b:=34186047307) (c:=34200545157) (u:=601004) (v:=597281) (w:=1198285) b3712_3840 b3840_3968 (by decide)
theorem b3392_3968 : Nat.count Nat.Prime 34135203840+2693895 ≤ Nat.count Nat.Prime 34200545157 :=
  join_positive_delta (a:=34135203840) (b:=34171453440) (c:=34200545157) (u:=1495610) (v:=1198285) (w:=2693895) b3392_3712 b3712_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 34200545157+598948 ≤ Nat.count Nat.Prime 34215075840 :=
  join_positive_delta (a:=34200545157) (b:=34207703040) (c:=34215075840) (u:=295256) (v:=303692) (w:=598948) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 34215075840+603857 ≤ Nat.count Nat.Prime 34229698560 :=
  join_positive_delta (a:=34215075840) (b:=34222325760) (c:=34229698560) (u:=299726) (v:=304131) (w:=603857) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 34200545157+1202805 ≤ Nat.count Nat.Prime 34229698560 :=
  join_positive_delta (a:=34200545157) (b:=34215075840) (c:=34229698560) (u:=598948) (v:=603857) (w:=1202805) b3968_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 34229698560+594053 ≤ Nat.count Nat.Prime 34244112581 :=
  join_positive_delta (a:=34229698560) (b:=34237071360) (c:=34244112581) (u:=303911) (v:=290142) (w:=594053) b4224_4288 b4288_4352 (by decide)
theorem b4352_4430 : Nat.count Nat.Prime 34244112581+373468 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34244112581) (b:=34251448320) (c:=34253168640) (u:=302482) (v:=70986) (w:=373468) b4352_4416 b4416_4430 (by decide)
theorem b4224_4430 : Nat.count Nat.Prime 34229698560+967521 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34229698560) (b:=34244112581) (c:=34253168640) (u:=594053) (v:=373468) (w:=967521) b4224_4352 b4352_4430 (by decide)
theorem b3968_4430 : Nat.count Nat.Prime 34200545157+2170326 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34200545157) (b:=34229698560) (c:=34253168640) (u:=1202805) (v:=967521) (w:=2170326) b3968_4224 b4224_4430 (by decide)
theorem b3392_4430 : Nat.count Nat.Prime 34135203840+4864221 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34135203840) (b:=34200545157) (c:=34253168640) (u:=2693895) (v:=2170326) (w:=4864221) b3392_3968 b3968_4430 (by decide)
theorem b2240_4430 : Nat.count Nat.Prime 34003476480+10295286 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34003476480) (b:=34135203840) (c:=34253168640) (u:=5431065) (v:=4864221) (w:=10295286) b2240_3392 b3392_4430 (by decide)
theorem b0_4430 : Nat.count Nat.Prime 33749852160+20755504 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=33749852160) (b:=34003476480) (c:=34253168640) (u:=10460218) (v:=10295286) (w:=20755504) b0_2240 b2240_4430 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33749852160=1455057637 := h0
theorem c4430 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34253168640=1475813141 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34003476480=1465517855 :=
  positive_midpoint (a:=33749852160) (b:=34003476480) (c:=34253168640) (lo:=1455057637) (mid:=1465517855) (hi:=1475813141) (u:=10460218) (v:=10295286) b0_2240 b2240_4430 (c0 h0 h1) (c4430 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33880719360=1460454585 :=
  positive_midpoint (a:=33749852160) (b:=33880719360) (c:=34003476480) (lo:=1455057637) (mid:=1460454585) (hi:=1465517855) (u:=5396948) (v:=5063270) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33814487040=1457723019 :=
  positive_midpoint (a:=33749852160) (b:=33814487040) (c:=33880719360) (lo:=1455057637) (mid:=1457723019) (hi:=1460454585) (u:=2665382) (v:=2731566) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33786101760=1456551923 :=
  positive_midpoint (a:=33749852160) (b:=33786101760) (c:=33814487040) (lo:=1455057637) (mid:=1456551923) (hi:=1457723019) (u:=1494286) (v:=1171096) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771479040=1455949544 :=
  positive_midpoint (a:=33749852160) (b:=33771479040) (c:=33786101760) (lo:=1455057637) (mid:=1455949544) (hi:=1456551923) (u:=891907) (v:=602379) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764106240=1455645613 :=
  positive_midpoint (a:=33749852160) (b:=33764106240) (c:=33771479040) (lo:=1455057637) (mid:=1455645613) (hi:=1455949544) (u:=587976) (v:=303931) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756755571=1455342272 :=
  positive_midpoint (a:=33749852160) (b:=33756755571) (c:=33764106240) (lo:=1455057637) (mid:=1455342272) (hi:=1455645613) (u:=284635) (v:=303341) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778851840=1456253069 :=
  positive_midpoint (a:=33771479040) (b:=33778851840) (c:=33786101760) (lo:=1455949544) (mid:=1456253069) (hi:=1456551923) (u:=303525) (v:=298854) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800110080=1457129634 :=
  positive_midpoint (a:=33786101760) (b:=33800110080) (c:=33814487040) (lo:=1456551923) (mid:=1457129634) (hi:=1457723019) (u:=577711) (v:=593385) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33793228800=1456846006 :=
  positive_midpoint (a:=33786101760) (b:=33793228800) (c:=33800110080) (lo:=1456551923) (mid:=1456846006) (hi:=1457129634) (u:=294083) (v:=283628) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33807237120=1457423914 :=
  positive_midpoint (a:=33800110080) (b:=33807237120) (c:=33814487040) (lo:=1457129634) (mid:=1457423914) (hi:=1457723019) (u:=294280) (v:=299105) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33851351040=1459244212 :=
  positive_midpoint (a:=33814487040) (b:=33851351040) (c:=33880719360) (lo:=1457723019) (mid:=1459244212) (hi:=1460454585) (u:=1521193) (v:=1210373) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33836728320=1458640779 :=
  positive_midpoint (a:=33814487040) (b:=33836728320) (c:=33851351040) (lo:=1457723019) (mid:=1458640779) (hi:=1459244212) (u:=917760) (v:=603433) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33829478400=1458341867 :=
  positive_midpoint (a:=33814487040) (b:=33829478400) (c:=33836728320) (lo:=1457723019) (mid:=1458341867) (hi:=1458640779) (u:=618848) (v:=298912) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33821859840=1458027489 :=
  positive_midpoint (a:=33814487040) (b:=33821859840) (c:=33829478400) (lo:=1457723019) (mid:=1458027489) (hi:=1458341867) (u:=304470) (v:=314378) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33844346880=1458955369 :=
  positive_midpoint (a:=33836728320) (b:=33844346880) (c:=33851351040) (lo:=1458640779) (mid:=1458955369) (hi:=1459244212) (u:=314590) (v:=288843) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33866096640=1459851918 :=
  positive_midpoint (a:=33851351040) (b:=33866096640) (c:=33880719360) (lo:=1459244212) (mid:=1459851918) (hi:=1460454585) (u:=607706) (v:=602667) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33858846720=1459553029 :=
  positive_midpoint (a:=33851351040) (b:=33858846720) (c:=33866096640) (lo:=1459244212) (mid:=1459553029) (hi:=1459851918) (u:=308817) (v:=298889) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33873223680=1460145525 :=
  positive_midpoint (a:=33866096640) (b:=33873223680) (c:=33880719360) (lo:=1459851918) (mid:=1460145525) (hi:=1460454585) (u:=293607) (v:=309060) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33945845760=1463141483 :=
  positive_midpoint (a:=33880719360) (b:=33945845760) (c:=34003476480) (lo:=1460454585) (mid:=1463141483) (hi:=1465517855) (u:=2686898) (v:=2376372) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33916846080=1461945604 :=
  positive_midpoint (a:=33880719360) (b:=33916846080) (c:=33945845760) (lo:=1460454585) (mid:=1461945604) (hi:=1463141483) (u:=1491019) (v:=1195879) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33902346240=1461346925 :=
  positive_midpoint (a:=33880719360) (b:=33902346240) (c:=33916846080) (lo:=1460454585) (mid:=1461346925) (hi:=1461945604) (u:=892340) (v:=598679) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33895096320=1461047917 :=
  positive_midpoint (a:=33880719360) (b:=33895096320) (c:=33902346240) (lo:=1460454585) (mid:=1461047917) (hi:=1461346925) (u:=593332) (v:=299008) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33888092160=1460759061 :=
  positive_midpoint (a:=33880719360) (b:=33888092160) (c:=33895096320) (lo:=1460454585) (mid:=1460759061) (hi:=1461047917) (u:=304476) (v:=288856) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33909473280=1461640974 :=
  positive_midpoint (a:=33902346240) (b:=33909473280) (c:=33916846080) (lo:=1461346925) (mid:=1461640974) (hi:=1461945604) (u:=294049) (v:=304630) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33930977280=1462528625 :=
  positive_midpoint (a:=33916846080) (b:=33930977280) (c:=33945845760) (lo:=1461945604) (mid:=1462528625) (hi:=1463141483) (u:=583021) (v:=612858) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33923727360=1462229297 :=
  positive_midpoint (a:=33916846080) (b:=33923727360) (c:=33930977280) (lo:=1461945604) (mid:=1462229297) (hi:=1462528625) (u:=283693) (v:=299328) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33938472960=1462837704 :=
  positive_midpoint (a:=33930977280) (b:=33938472960) (c:=33945845760) (lo:=1462528625) (mid:=1462837704) (hi:=1463141483) (u:=309079) (v:=303779) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33974968320=1464342588 :=
  positive_midpoint (a:=33945845760) (b:=33974968320) (c:=34003476480) (lo:=1463141483) (mid:=1464342588) (hi:=1465517855) (u:=1201105) (v:=1175267) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33960468480=1463744800 :=
  positive_midpoint (a:=33945845760) (b:=33960468480) (c:=33974968320) (lo:=1463141483) (mid:=1463744800) (hi:=1464342588) (u:=603317) (v:=597788) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33953218560=1463445724 :=
  positive_midpoint (a:=33945845760) (b:=33953218560) (c:=33960468480) (lo:=1463141483) (mid:=1463445724) (hi:=1463744800) (u:=304241) (v:=299076) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33967841280=1464048984 :=
  positive_midpoint (a:=33960468480) (b:=33967841280) (c:=33974968320) (lo:=1463744800) (mid:=1464048984) (hi:=1464342588) (u:=304184) (v:=293604) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33989099520=1464925397 :=
  positive_midpoint (a:=33974968320) (b:=33989099520) (c:=34003476480) (lo:=1464342588) (mid:=1464925397) (hi:=1465517855) (u:=582809) (v:=592458) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33981972480=1464631391 :=
  positive_midpoint (a:=33974968320) (b:=33981972480) (c:=33989099520) (lo:=1464342588) (mid:=1464631391) (hi:=1464925397) (u:=288803) (v:=294006) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33996103680=1465214015 :=
  positive_midpoint (a:=33989099520) (b:=33996103680) (c:=34003476480) (lo:=1464925397) (mid:=1465214015) (hi:=1465517855) (u:=288618) (v:=303840) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34135203840=1470948920 :=
  positive_midpoint (a:=34003476480) (b:=34135203840) (c:=34253168640) (lo:=1465517855) (mid:=1470948920) (hi:=1475813141) (u:=5431065) (v:=4864221) b2240_3392 b3392_4430 (c2240 h0 h1) (c4430 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34069463040=1468238352 :=
  positive_midpoint (a:=34003476480) (b:=34069463040) (c:=34135203840) (lo:=1465517855) (mid:=1468238352) (hi:=1470948920) (u:=2720497) (v:=2710568) b2240_2816 b2816_3392 (c2240 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34040094720=1467027607 :=
  positive_midpoint (a:=34003476480) (b:=34040094720) (c:=34069463040) (lo:=1465517855) (mid:=1467027607) (hi:=1468238352) (u:=1509752) (v:=1210745) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34025349120=1466420010 :=
  positive_midpoint (a:=34003476480) (b:=34025349120) (c:=34040094720) (lo:=1465517855) (mid:=1466420010) (hi:=1467027607) (u:=902155) (v:=607597) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34017853440=1466110207 :=
  positive_midpoint (a:=34003476480) (b:=34017853440) (c:=34025349120) (lo:=1465517855) (mid:=1466110207) (hi:=1466420010) (u:=592352) (v:=309803) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34010726400=1465816583 :=
  positive_midpoint (a:=34003476480) (b:=34010726400) (c:=34017853440) (lo:=1465517855) (mid:=1465816583) (hi:=1466110207) (u:=298728) (v:=293624) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34032844800=1466728870 :=
  positive_midpoint (a:=34025349120) (b:=34032844800) (c:=34040094720) (lo:=1466420010) (mid:=1466728870) (hi:=1467027607) (u:=308860) (v:=298737) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34054594560=1467624850 :=
  positive_midpoint (a:=34040094720) (b:=34054594560) (c:=34069463040) (lo:=1467027607) (mid:=1467624850) (hi:=1468238352) (u:=597243) (v:=613502) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34047344640=1467326109 :=
  positive_midpoint (a:=34040094720) (b:=34047344640) (c:=34054594560) (lo:=1467027607) (mid:=1467326109) (hi:=1467624850) (u:=298502) (v:=298741) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34061721600=1467918905 :=
  positive_midpoint (a:=34054594560) (b:=34061721600) (c:=34069463040) (lo:=1467624850) (mid:=1467918905) (hi:=1468238352) (u:=294055) (v:=319447) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34106081280=1469748212 :=
  positive_midpoint (a:=34069463040) (b:=34106081280) (c:=34135203840) (lo:=1468238352) (mid:=1469748212) (hi:=1470948920) (u:=1509860) (v:=1200708) b2816_3136 b3136_3392 (c2816 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34091412715=1469143674 :=
  positive_midpoint (a:=34069463040) (b:=34091412715) (c:=34106081280) (lo:=1468238352) (mid:=1469143674) (hi:=1469748212) (u:=905322) (v:=604538) b2816_3008 b3008_3136 (c2816 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34083962880=1468836125 :=
  positive_midpoint (a:=34069463040) (b:=34083962880) (c:=34091412715) (lo:=1468238352) (mid:=1468836125) (hi:=1469143674) (u:=597773) (v:=307549) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34076712960=1468537194 :=
  positive_midpoint (a:=34069463040) (b:=34076712960) (c:=34083962880) (lo:=1468238352) (mid:=1468537194) (hi:=1468836125) (u:=298842) (v:=298931) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34098954240=1469454398 :=
  positive_midpoint (a:=34091412715) (b:=34098954240) (c:=34106081280) (lo:=1469143674) (mid:=1469454398) (hi:=1469748212) (u:=310724) (v:=293814) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34120260270=1470332754 :=
  positive_midpoint (a:=34106081280) (b:=34120260270) (c:=34135203840) (lo:=1469748212) (mid:=1470332754) (hi:=1470948920) (u:=584542) (v:=616166) b3136_3264 b3264_3392 (c3136 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34113208320=1470042191 :=
  positive_midpoint (a:=34106081280) (b:=34113208320) (c:=34120260270) (lo:=1469748212) (mid:=1470042191) (hi:=1470332754) (u:=293979) (v:=290563) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34127831040=1470645004 :=
  positive_midpoint (a:=34120260270) (b:=34127831040) (c:=34135203840) (lo:=1470332754) (mid:=1470645004) (hi:=1470948920) (u:=312250) (v:=303916) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34200545157=1473642815 :=
  positive_midpoint (a:=34135203840) (b:=34200545157) (c:=34253168640) (lo:=1470948920) (mid:=1473642815) (hi:=1475813141) (u:=2693895) (v:=2170326) b3392_3968 b3968_4430 (c3392 h0 h1) (c4430 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34171453440=1472444530 :=
  positive_midpoint (a:=34135203840) (b:=34171453440) (c:=34200545157) (lo:=1470948920) (mid:=1472444530) (hi:=1473642815) (u:=1495610) (v:=1198285) b3392_3712 b3712_3968 (c3392 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34157199360=1471856332 :=
  positive_midpoint (a:=34135203840) (b:=34157199360) (c:=34171453440) (lo:=1470948920) (mid:=1471856332) (hi:=1472444530) (u:=907412) (v:=588198) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34149949440=1471557346 :=
  positive_midpoint (a:=34135203840) (b:=34149949440) (c:=34157199360) (lo:=1470948920) (mid:=1471557346) (hi:=1471856332) (u:=608426) (v:=298986) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34142699520=1471258341 :=
  positive_midpoint (a:=34135203840) (b:=34142699520) (c:=34149949440) (lo:=1470948920) (mid:=1471258341) (hi:=1471557346) (u:=309421) (v:=299005) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34164323564=1472150443 :=
  positive_midpoint (a:=34157199360) (b:=34164323564) (c:=34171453440) (lo:=1471856332) (mid:=1472150443) (hi:=1472444530) (u:=294111) (v:=294087) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34186047307=1473045534 :=
  positive_midpoint (a:=34171453440) (b:=34186047307) (c:=34200545157) (lo:=1472444530) (mid:=1473045534) (hi:=1473642815) (u:=601004) (v:=597281) b3712_3840 b3840_3968 (c3712 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34178949120=1472753496 :=
  positive_midpoint (a:=34171453440) (b:=34178949120) (c:=34186047307) (lo:=1472444530) (mid:=1472753496) (hi:=1473045534) (u:=308966) (v:=292038) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34192957440=1473330276 :=
  positive_midpoint (a:=34186047307) (b:=34192957440) (c:=34200545157) (lo:=1473045534) (mid:=1473330276) (hi:=1473642815) (u:=284742) (v:=312539) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34229698560=1474845620 :=
  positive_midpoint (a:=34200545157) (b:=34229698560) (c:=34253168640) (lo:=1473642815) (mid:=1474845620) (hi:=1475813141) (u:=1202805) (v:=967521) b3968_4224 b4224_4430 (c3968 h0 h1) (c4430 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34215075840=1474241763 :=
  positive_midpoint (a:=34200545157) (b:=34215075840) (c:=34229698560) (lo:=1473642815) (mid:=1474241763) (hi:=1474845620) (u:=598948) (v:=603857) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34207703040=1473938071 :=
  positive_midpoint (a:=34200545157) (b:=34207703040) (c:=34215075840) (lo:=1473642815) (mid:=1473938071) (hi:=1474241763) (u:=295256) (v:=303692) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34222325760=1474541489 :=
  positive_midpoint (a:=34215075840) (b:=34222325760) (c:=34229698560) (lo:=1474241763) (mid:=1474541489) (hi:=1474845620) (u:=299726) (v:=304131) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34244112581=1475439673 :=
  positive_midpoint (a:=34229698560) (b:=34244112581) (c:=34253168640) (lo:=1474845620) (mid:=1475439673) (hi:=1475813141) (u:=594053) (v:=373468) b4224_4352 b4352_4430 (c4224 h0 h1) (c4430 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34237071360=1475149531 :=
  positive_midpoint (a:=34229698560) (b:=34237071360) (c:=34244112581) (lo:=1474845620) (mid:=1475149531) (hi:=1475439673) (u:=303911) (v:=290142) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 34251448320=1475742155 :=
  positive_midpoint (a:=34244112581) (b:=34251448320) (c:=34253168640) (lo:=1475439673) (mid:=1475742155) (hi:=1475813141) (u:=302482) (v:=70986) b4352_4416 b4416_4430 (c4352 h0 h1) (c4430 h0 h1) (by decide) (by decide)
end ConfirmedCensus33749852160To34253168640
