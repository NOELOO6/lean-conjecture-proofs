module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus45829447680To46332764160Bounds0
import ConfirmedCensus45829447680To46332764160Bounds1
import ConfirmedCensus45829447680To46332764160Bounds10
import ConfirmedCensus45829447680To46332764160Bounds11
import ConfirmedCensus45829447680To46332764160Bounds12
import ConfirmedCensus45829447680To46332764160Bounds13
import ConfirmedCensus45829447680To46332764160Bounds14
import ConfirmedCensus45829447680To46332764160Bounds15
import ConfirmedCensus45829447680To46332764160Bounds16
import ConfirmedCensus45829447680To46332764160Bounds17
import ConfirmedCensus45829447680To46332764160Bounds18
import ConfirmedCensus45829447680To46332764160Bounds19
import ConfirmedCensus45829447680To46332764160Bounds2
import ConfirmedCensus45829447680To46332764160Bounds20
import ConfirmedCensus45829447680To46332764160Bounds21
import ConfirmedCensus45829447680To46332764160Bounds22
import ConfirmedCensus45829447680To46332764160Bounds23
import ConfirmedCensus45829447680To46332764160Bounds24
import ConfirmedCensus45829447680To46332764160Bounds25
import ConfirmedCensus45829447680To46332764160Bounds26
import ConfirmedCensus45829447680To46332764160Bounds27
import ConfirmedCensus45829447680To46332764160Bounds28
import ConfirmedCensus45829447680To46332764160Bounds29
import ConfirmedCensus45829447680To46332764160Bounds3
import ConfirmedCensus45829447680To46332764160Bounds30
import ConfirmedCensus45829447680To46332764160Bounds31
import ConfirmedCensus45829447680To46332764160Bounds32
import ConfirmedCensus45829447680To46332764160Bounds33
import ConfirmedCensus45829447680To46332764160Bounds34
import ConfirmedCensus45829447680To46332764160Bounds35
import ConfirmedCensus45829447680To46332764160Bounds36
import ConfirmedCensus45829447680To46332764160Bounds37
import ConfirmedCensus45829447680To46332764160Bounds38
import ConfirmedCensus45829447680To46332764160Bounds39
import ConfirmedCensus45829447680To46332764160Bounds4
import ConfirmedCensus45829447680To46332764160Bounds40
import ConfirmedCensus45829447680To46332764160Bounds41
import ConfirmedCensus45829447680To46332764160Bounds42
import ConfirmedCensus45829447680To46332764160Bounds43
import ConfirmedCensus45829447680To46332764160Bounds44
import ConfirmedCensus45829447680To46332764160Bounds45
import ConfirmedCensus45829447680To46332764160Bounds46
import ConfirmedCensus45829447680To46332764160Bounds47
import ConfirmedCensus45829447680To46332764160Bounds48
import ConfirmedCensus45829447680To46332764160Bounds49
import ConfirmedCensus45829447680To46332764160Bounds5
import ConfirmedCensus45829447680To46332764160Bounds50
import ConfirmedCensus45829447680To46332764160Bounds51
import ConfirmedCensus45829447680To46332764160Bounds52
import ConfirmedCensus45829447680To46332764160Bounds53
import ConfirmedCensus45829447680To46332764160Bounds54
import ConfirmedCensus45829447680To46332764160Bounds55
import ConfirmedCensus45829447680To46332764160Bounds56
import ConfirmedCensus45829447680To46332764160Bounds57
import ConfirmedCensus45829447680To46332764160Bounds58
import ConfirmedCensus45829447680To46332764160Bounds59
import ConfirmedCensus45829447680To46332764160Bounds6
import ConfirmedCensus45829447680To46332764160Bounds60
import ConfirmedCensus45829447680To46332764160Bounds61
import ConfirmedCensus45829447680To46332764160Bounds62
import ConfirmedCensus45829447680To46332764160Bounds63
import ConfirmedCensus45829447680To46332764160Bounds64
import ConfirmedCensus45829447680To46332764160Bounds65
import ConfirmedCensus45829447680To46332764160Bounds66
import ConfirmedCensus45829447680To46332764160Bounds7
import ConfirmedCensus45829447680To46332764160Bounds8
import ConfirmedCensus45829447680To46332764160Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus45829447680To46332764160
theorem b0_128 : Nat.count Nat.Prime 45829447680+610400 ≤ Nat.count Nat.Prime 45844439040 :=
  join_positive_delta (a:=45829447680) (b:=45837066240) (c:=45844439040) (u:=310746) (v:=299654) (w:=610400) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 45829447680+915580 ≤ Nat.count Nat.Prime 45851934720 :=
  join_positive_delta (a:=45829447680) (b:=45844439040) (c:=45851934720) (u:=610400) (v:=305180) (w:=915580) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 45851934720+610473 ≤ Nat.count Nat.Prime 45866926080 :=
  join_positive_delta (a:=45851934720) (b:=45859184640) (c:=45866926080) (u:=295141) (v:=315332) (w:=610473) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 45829447680+1526053 ≤ Nat.count Nat.Prime 45866926080 :=
  join_positive_delta (a:=45829447680) (b:=45851934720) (c:=45866926080) (u:=915580) (v:=610473) (w:=1526053) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 45866926080+615801 ≤ Nat.count Nat.Prime 45882040320 :=
  join_positive_delta (a:=45866926080) (b:=45874544640) (c:=45882040320) (u:=310226) (v:=305575) (w:=615801) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 45882040320+616573 ≤ Nat.count Nat.Prime 45897154560 :=
  join_positive_delta (a:=45882040320) (b:=45889658880) (c:=45897154560) (u:=310631) (v:=305942) (w:=616573) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 45866926080+1232374 ≤ Nat.count Nat.Prime 45897154560 :=
  join_positive_delta (a:=45866926080) (b:=45882040320) (c:=45897154560) (u:=615801) (v:=616573) (w:=1232374) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 45829447680+2758427 ≤ Nat.count Nat.Prime 45897154560 :=
  join_positive_delta (a:=45829447680) (b:=45866926080) (c:=45897154560) (u:=1526053) (v:=1232374) (w:=2758427) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 45897154560+620267 ≤ Nat.count Nat.Prime 45912391680 :=
  join_positive_delta (a:=45897154560) (b:=45904773120) (c:=45912391680) (u:=309882) (v:=310385) (w:=620267) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 45912391680+615667 ≤ Nat.count Nat.Prime 45927505920 :=
  join_positive_delta (a:=45912391680) (b:=45919887360) (c:=45927505920) (u:=305313) (v:=310354) (w:=615667) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 45897154560+1235934 ≤ Nat.count Nat.Prime 45927505920 :=
  join_positive_delta (a:=45897154560) (b:=45912391680) (c:=45927505920) (u:=620267) (v:=615667) (w:=1235934) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 45927505920+600310 ≤ Nat.count Nat.Prime 45942251520 :=
  join_positive_delta (a:=45927505920) (b:=45935001600) (c:=45942251520) (u:=305081) (v:=295229) (w:=600310) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 45942251520+625725 ≤ Nat.count Nat.Prime 45957611520 :=
  join_positive_delta (a:=45942251520) (b:=45949870080) (c:=45957611520) (u:=310009) (v:=315716) (w:=625725) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 45927505920+1226035 ≤ Nat.count Nat.Prime 45957611520 :=
  join_positive_delta (a:=45927505920) (b:=45942251520) (c:=45957611520) (u:=600310) (v:=625725) (w:=1226035) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 45897154560+2461969 ≤ Nat.count Nat.Prime 45957611520 :=
  join_positive_delta (a:=45897154560) (b:=45927505920) (c:=45957611520) (u:=1235934) (v:=1226035) (w:=2461969) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 45829447680+5220396 ≤ Nat.count Nat.Prime 45957611520 :=
  join_positive_delta (a:=45829447680) (b:=45897154560) (c:=45957611520) (u:=2758427) (v:=2461969) (w:=5220396) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 45957611520+616023 ≤ Nat.count Nat.Prime 45972725760 :=
  join_positive_delta (a:=45957611520) (b:=45964861440) (c:=45972725760) (u:=295003) (v:=321020) (w:=616023) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 45957611520+916141 ≤ Nat.count Nat.Prime 45980098560 :=
  join_positive_delta (a:=45957611520) (b:=45972725760) (c:=45980098560) (u:=616023) (v:=300118) (w:=916141) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 45980098560+615249 ≤ Nat.count Nat.Prime 45995212800 :=
  join_positive_delta (a:=45980098560) (b:=45987717120) (c:=45995212800) (u:=310075) (v:=305174) (w:=615249) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 45957611520+1531390 ≤ Nat.count Nat.Prime 45995212800 :=
  join_positive_delta (a:=45957611520) (b:=45980098560) (c:=45995212800) (u:=916141) (v:=615249) (w:=1531390) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 45995212800+595709 ≤ Nat.count Nat.Prime 46009835520 :=
  join_positive_delta (a:=45995212800) (b:=46002585600) (c:=46009835520) (u:=300598) (v:=295111) (w:=595709) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 46009835520+605815 ≤ Nat.count Nat.Prime 46024704000 :=
  join_positive_delta (a:=46009835520) (b:=46017085440) (c:=46024704000) (u:=295476) (v:=310339) (w:=605815) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 45995212800+1201524 ≤ Nat.count Nat.Prime 46024704000 :=
  join_positive_delta (a:=45995212800) (b:=46009835520) (c:=46024704000) (u:=595709) (v:=605815) (w:=1201524) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 45957611520+2732914 ≤ Nat.count Nat.Prime 46024704000 :=
  join_positive_delta (a:=45957611520) (b:=45995212800) (c:=46024704000) (u:=1531390) (v:=1201524) (w:=2732914) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 46024704000+605077 ≤ Nat.count Nat.Prime 46039572480 :=
  join_positive_delta (a:=46024704000) (b:=46032199680) (c:=46039572480) (u:=305120) (v:=299957) (w:=605077) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 46039572480+614966 ≤ Nat.count Nat.Prime 46054686720 :=
  join_positive_delta (a:=46039572480) (b:=46047087752) (c:=46054686720) (u:=305741) (v:=309225) (w:=614966) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 46024704000+1220043 ≤ Nat.count Nat.Prime 46054686720 :=
  join_positive_delta (a:=46024704000) (b:=46039572480) (c:=46054686720) (u:=605077) (v:=614966) (w:=1220043) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 46054686720+615487 ≤ Nat.count Nat.Prime 46069800960 :=
  join_positive_delta (a:=46054686720) (b:=46062182400) (c:=46069800960) (u:=305132) (v:=310355) (w:=615487) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 46069800960+613247 ≤ Nat.count Nat.Prime 46084860663 :=
  join_positive_delta (a:=46069800960) (b:=46077296640) (c:=46084860663) (u:=304961) (v:=308286) (w:=613247) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 46054686720+1228734 ≤ Nat.count Nat.Prime 46084860663 :=
  join_positive_delta (a:=46054686720) (b:=46069800960) (c:=46084860663) (u:=615487) (v:=613247) (w:=1228734) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 46024704000+2448777 ≤ Nat.count Nat.Prime 46084860663 :=
  join_positive_delta (a:=46024704000) (b:=46054686720) (c:=46084860663) (u:=1220043) (v:=1228734) (w:=2448777) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 45957611520+5181691 ≤ Nat.count Nat.Prime 46084860663 :=
  join_positive_delta (a:=45957611520) (b:=46024704000) (c:=46084860663) (u:=2732914) (v:=2448777) (w:=5181691) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 45829447680+10402087 ≤ Nat.count Nat.Prime 46084860663 :=
  join_positive_delta (a:=45829447680) (b:=45957611520) (c:=46084860663) (u:=5220396) (v:=5181691) (w:=10402087) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 46084860663+622116 ≤ Nat.count Nat.Prime 46100152320 :=
  join_positive_delta (a:=46084860663) (b:=46092410880) (c:=46100152320) (u:=307025) (v:=315091) (w:=622116) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 46084860663+917471 ≤ Nat.count Nat.Prime 46107402240 :=
  join_positive_delta (a:=46084860663) (b:=46100152320) (c:=46107402240) (u:=622116) (v:=295355) (w:=917471) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 46107402240+615371 ≤ Nat.count Nat.Prime 46122516480 :=
  join_positive_delta (a:=46107402240) (b:=46114897920) (c:=46122516480) (u:=305508) (v:=309863) (w:=615371) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 46084860663+1532842 ≤ Nat.count Nat.Prime 46122516480 :=
  join_positive_delta (a:=46084860663) (b:=46107402240) (c:=46122516480) (u:=917471) (v:=615371) (w:=1532842) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 46122516480+599865 ≤ Nat.count Nat.Prime 46137262080 :=
  join_positive_delta (a:=46122516480) (b:=46129889280) (c:=46137262080) (u:=300060) (v:=299805) (w:=599865) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 46137262080+616076 ≤ Nat.count Nat.Prime 46152376320 :=
  join_positive_delta (a:=46137262080) (b:=46144757760) (c:=46152376320) (u:=305791) (v:=310285) (w:=616076) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 46122516480+1215941 ≤ Nat.count Nat.Prime 46152376320 :=
  join_positive_delta (a:=46122516480) (b:=46137262080) (c:=46152376320) (u:=599865) (v:=616076) (w:=1215941) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 46084860663+2748783 ≤ Nat.count Nat.Prime 46152376320 :=
  join_positive_delta (a:=46084860663) (b:=46122516480) (c:=46152376320) (u:=1532842) (v:=1215941) (w:=2748783) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 46152376320+605873 ≤ Nat.count Nat.Prime 46167244800 :=
  join_positive_delta (a:=46152376320) (b:=46159626240) (c:=46167244800) (u:=295467) (v:=310406) (w:=605873) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 46167244800+615341 ≤ Nat.count Nat.Prime 46182359040 :=
  join_positive_delta (a:=46167244800) (b:=46174740480) (c:=46182359040) (u:=305113) (v:=310228) (w:=615341) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 46152376320+1221214 ≤ Nat.count Nat.Prime 46182359040 :=
  join_positive_delta (a:=46152376320) (b:=46167244800) (c:=46182359040) (u:=605873) (v:=615341) (w:=1221214) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 46182359040+620511 ≤ Nat.count Nat.Prime 46197596160 :=
  join_positive_delta (a:=46182359040) (b:=46189977600) (c:=46197596160) (u:=310386) (v:=310125) (w:=620511) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 46197596160+614832 ≤ Nat.count Nat.Prime 46212710400 :=
  join_positive_delta (a:=46197596160) (b:=46205214720) (c:=46212710400) (u:=309907) (v:=304925) (w:=614832) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 46182359040+1235343 ≤ Nat.count Nat.Prime 46212710400 :=
  join_positive_delta (a:=46182359040) (b:=46197596160) (c:=46212710400) (u:=620511) (v:=614832) (w:=1235343) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 46152376320+2456557 ≤ Nat.count Nat.Prime 46212710400 :=
  join_positive_delta (a:=46152376320) (b:=46182359040) (c:=46212710400) (u:=1221214) (v:=1235343) (w:=2456557) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 46084860663+5205340 ≤ Nat.count Nat.Prime 46212710400 :=
  join_positive_delta (a:=46084860663) (b:=46152376320) (c:=46212710400) (u:=2748783) (v:=2456557) (w:=5205340) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 46212710400+615638 ≤ Nat.count Nat.Prime 46227824640 :=
  join_positive_delta (a:=46212710400) (b:=46220206080) (c:=46227824640) (u:=305063) (v:=310575) (w:=615638) b3264_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 46227824640+615680 ≤ Nat.count Nat.Prime 46242938880 :=
  join_positive_delta (a:=46227824640) (b:=46235320320) (c:=46242938880) (u:=305491) (v:=310189) (w:=615680) b3392_3456 b3456_3520 (by decide)
theorem b3264_3520 : Nat.count Nat.Prime 46212710400+1231318 ≤ Nat.count Nat.Prime 46242938880 :=
  join_positive_delta (a:=46212710400) (b:=46227824640) (c:=46242938880) (u:=615638) (v:=615680) (w:=1231318) b3264_3392 b3392_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 46242938880+619997 ≤ Nat.count Nat.Prime 46258176000 :=
  join_positive_delta (a:=46242938880) (b:=46250557440) (c:=46258176000) (u:=310036) (v:=309961) (w:=619997) b3520_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 46258176000+605653 ≤ Nat.count Nat.Prime 46273044480 :=
  join_positive_delta (a:=46258176000) (b:=46265671680) (c:=46273044480) (u:=305458) (v:=300195) (w:=605653) b3648_3712 b3712_3776 (by decide)
theorem b3520_3776 : Nat.count Nat.Prime 46242938880+1225650 ≤ Nat.count Nat.Prime 46273044480 :=
  join_positive_delta (a:=46242938880) (b:=46258176000) (c:=46273044480) (u:=619997) (v:=605653) (w:=1225650) b3520_3648 b3648_3776 (by decide)
theorem b3264_3776 : Nat.count Nat.Prime 46212710400+2456968 ≤ Nat.count Nat.Prime 46273044480 :=
  join_positive_delta (a:=46212710400) (b:=46242938880) (c:=46273044480) (u:=1231318) (v:=1225650) (w:=2456968) b3264_3520 b3520_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 46273044480+615467 ≤ Nat.count Nat.Prime 46288158720 :=
  join_positive_delta (a:=46273044480) (b:=46280540160) (c:=46288158720) (u:=304900) (v:=310567) (w:=615467) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 46288158720+620286 ≤ Nat.count Nat.Prime 46303395840 :=
  join_positive_delta (a:=46288158720) (b:=46295777280) (c:=46303395840) (u:=310151) (v:=310135) (w:=620286) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 46273044480+1235753 ≤ Nat.count Nat.Prime 46303395840 :=
  join_positive_delta (a:=46273044480) (b:=46288158720) (c:=46303395840) (u:=615467) (v:=620286) (w:=1235753) b3776_3904 b3904_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 46303395840+604770 ≤ Nat.count Nat.Prime 46318264320 :=
  join_positive_delta (a:=46303395840) (b:=46310891520) (c:=46318264320) (u:=305074) (v:=299696) (w:=604770) b4032_4096 b4096_4160 (by decide)
theorem b4160_4284 : Nat.count Nat.Prime 46318264320+590327 ≤ Nat.count Nat.Prime 46332764160 :=
  join_positive_delta (a:=46318264320) (b:=46325882880) (c:=46332764160) (u:=310181) (v:=280146) (w:=590327) b4160_4224 b4224_4284 (by decide)
theorem b4032_4284 : Nat.count Nat.Prime 46303395840+1195097 ≤ Nat.count Nat.Prime 46332764160 :=
  join_positive_delta (a:=46303395840) (b:=46318264320) (c:=46332764160) (u:=604770) (v:=590327) (w:=1195097) b4032_4160 b4160_4284 (by decide)
theorem b3776_4284 : Nat.count Nat.Prime 46273044480+2430850 ≤ Nat.count Nat.Prime 46332764160 :=
  join_positive_delta (a:=46273044480) (b:=46303395840) (c:=46332764160) (u:=1235753) (v:=1195097) (w:=2430850) b3776_4032 b4032_4284 (by decide)
theorem b3264_4284 : Nat.count Nat.Prime 46212710400+4887818 ≤ Nat.count Nat.Prime 46332764160 :=
  join_positive_delta (a:=46212710400) (b:=46273044480) (c:=46332764160) (u:=2456968) (v:=2430850) (w:=4887818) b3264_3776 b3776_4284 (by decide)
theorem b2176_4284 : Nat.count Nat.Prime 46084860663+10093158 ≤ Nat.count Nat.Prime 46332764160 :=
  join_positive_delta (a:=46084860663) (b:=46212710400) (c:=46332764160) (u:=5205340) (v:=4887818) (w:=10093158) b2176_3264 b3264_4284 (by decide)
theorem b0_4284 : Nat.count Nat.Prime 45829447680+20495245 ≤ Nat.count Nat.Prime 46332764160 :=
  join_positive_delta (a:=45829447680) (b:=46084860663) (c:=46332764160) (u:=10402087) (v:=10093158) (w:=20495245) b0_2176 b2176_4284 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45829447680=1950071367 := h0
theorem c4284 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46332764160=1970566612 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46084860663=1960473454 :=
  positive_midpoint (a:=45829447680) (b:=46084860663) (c:=46332764160) (lo:=1950071367) (mid:=1960473454) (hi:=1970566612) (u:=10402087) (v:=10093158) b0_2176 b2176_4284 (c0 h0 h1) (c4284 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45957611520=1955291763 :=
  positive_midpoint (a:=45829447680) (b:=45957611520) (c:=46084860663) (lo:=1950071367) (mid:=1955291763) (hi:=1960473454) (u:=5220396) (v:=5181691) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45897154560=1952829794 :=
  positive_midpoint (a:=45829447680) (b:=45897154560) (c:=45957611520) (lo:=1950071367) (mid:=1952829794) (hi:=1955291763) (u:=2758427) (v:=2461969) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45866926080=1951597420 :=
  positive_midpoint (a:=45829447680) (b:=45866926080) (c:=45897154560) (lo:=1950071367) (mid:=1951597420) (hi:=1952829794) (u:=1526053) (v:=1232374) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45851934720=1950986947 :=
  positive_midpoint (a:=45829447680) (b:=45851934720) (c:=45866926080) (lo:=1950071367) (mid:=1950986947) (hi:=1951597420) (u:=915580) (v:=610473) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45844439040=1950681767 :=
  positive_midpoint (a:=45829447680) (b:=45844439040) (c:=45851934720) (lo:=1950071367) (mid:=1950681767) (hi:=1950986947) (u:=610400) (v:=305180) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45837066240=1950382113 :=
  positive_midpoint (a:=45829447680) (b:=45837066240) (c:=45844439040) (lo:=1950071367) (mid:=1950382113) (hi:=1950681767) (u:=310746) (v:=299654) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45859184640=1951282088 :=
  positive_midpoint (a:=45851934720) (b:=45859184640) (c:=45866926080) (lo:=1950986947) (mid:=1951282088) (hi:=1951597420) (u:=295141) (v:=315332) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45882040320=1952213221 :=
  positive_midpoint (a:=45866926080) (b:=45882040320) (c:=45897154560) (lo:=1951597420) (mid:=1952213221) (hi:=1952829794) (u:=615801) (v:=616573) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45874544640=1951907646 :=
  positive_midpoint (a:=45866926080) (b:=45874544640) (c:=45882040320) (lo:=1951597420) (mid:=1951907646) (hi:=1952213221) (u:=310226) (v:=305575) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45889658880=1952523852 :=
  positive_midpoint (a:=45882040320) (b:=45889658880) (c:=45897154560) (lo:=1952213221) (mid:=1952523852) (hi:=1952829794) (u:=310631) (v:=305942) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45927505920=1954065728 :=
  positive_midpoint (a:=45897154560) (b:=45927505920) (c:=45957611520) (lo:=1952829794) (mid:=1954065728) (hi:=1955291763) (u:=1235934) (v:=1226035) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45912391680=1953450061 :=
  positive_midpoint (a:=45897154560) (b:=45912391680) (c:=45927505920) (lo:=1952829794) (mid:=1953450061) (hi:=1954065728) (u:=620267) (v:=615667) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45904773120=1953139676 :=
  positive_midpoint (a:=45897154560) (b:=45904773120) (c:=45912391680) (lo:=1952829794) (mid:=1953139676) (hi:=1953450061) (u:=309882) (v:=310385) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45919887360=1953755374 :=
  positive_midpoint (a:=45912391680) (b:=45919887360) (c:=45927505920) (lo:=1953450061) (mid:=1953755374) (hi:=1954065728) (u:=305313) (v:=310354) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45942251520=1954666038 :=
  positive_midpoint (a:=45927505920) (b:=45942251520) (c:=45957611520) (lo:=1954065728) (mid:=1954666038) (hi:=1955291763) (u:=600310) (v:=625725) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45935001600=1954370809 :=
  positive_midpoint (a:=45927505920) (b:=45935001600) (c:=45942251520) (lo:=1954065728) (mid:=1954370809) (hi:=1954666038) (u:=305081) (v:=295229) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45949870080=1954976047 :=
  positive_midpoint (a:=45942251520) (b:=45949870080) (c:=45957611520) (lo:=1954666038) (mid:=1954976047) (hi:=1955291763) (u:=310009) (v:=315716) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46024704000=1958024677 :=
  positive_midpoint (a:=45957611520) (b:=46024704000) (c:=46084860663) (lo:=1955291763) (mid:=1958024677) (hi:=1960473454) (u:=2732914) (v:=2448777) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45995212800=1956823153 :=
  positive_midpoint (a:=45957611520) (b:=45995212800) (c:=46024704000) (lo:=1955291763) (mid:=1956823153) (hi:=1958024677) (u:=1531390) (v:=1201524) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45980098560=1956207904 :=
  positive_midpoint (a:=45957611520) (b:=45980098560) (c:=45995212800) (lo:=1955291763) (mid:=1956207904) (hi:=1956823153) (u:=916141) (v:=615249) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45972725760=1955907786 :=
  positive_midpoint (a:=45957611520) (b:=45972725760) (c:=45980098560) (lo:=1955291763) (mid:=1955907786) (hi:=1956207904) (u:=616023) (v:=300118) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45964861440=1955586766 :=
  positive_midpoint (a:=45957611520) (b:=45964861440) (c:=45972725760) (lo:=1955291763) (mid:=1955586766) (hi:=1955907786) (u:=295003) (v:=321020) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 45987717120=1956517979 :=
  positive_midpoint (a:=45980098560) (b:=45987717120) (c:=45995212800) (lo:=1956207904) (mid:=1956517979) (hi:=1956823153) (u:=310075) (v:=305174) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46009835520=1957418862 :=
  positive_midpoint (a:=45995212800) (b:=46009835520) (c:=46024704000) (lo:=1956823153) (mid:=1957418862) (hi:=1958024677) (u:=595709) (v:=605815) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46002585600=1957123751 :=
  positive_midpoint (a:=45995212800) (b:=46002585600) (c:=46009835520) (lo:=1956823153) (mid:=1957123751) (hi:=1957418862) (u:=300598) (v:=295111) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46017085440=1957714338 :=
  positive_midpoint (a:=46009835520) (b:=46017085440) (c:=46024704000) (lo:=1957418862) (mid:=1957714338) (hi:=1958024677) (u:=295476) (v:=310339) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46054686720=1959244720 :=
  positive_midpoint (a:=46024704000) (b:=46054686720) (c:=46084860663) (lo:=1958024677) (mid:=1959244720) (hi:=1960473454) (u:=1220043) (v:=1228734) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46039572480=1958629754 :=
  positive_midpoint (a:=46024704000) (b:=46039572480) (c:=46054686720) (lo:=1958024677) (mid:=1958629754) (hi:=1959244720) (u:=605077) (v:=614966) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46032199680=1958329797 :=
  positive_midpoint (a:=46024704000) (b:=46032199680) (c:=46039572480) (lo:=1958024677) (mid:=1958329797) (hi:=1958629754) (u:=305120) (v:=299957) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46047087752=1958935495 :=
  positive_midpoint (a:=46039572480) (b:=46047087752) (c:=46054686720) (lo:=1958629754) (mid:=1958935495) (hi:=1959244720) (u:=305741) (v:=309225) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46069800960=1959860207 :=
  positive_midpoint (a:=46054686720) (b:=46069800960) (c:=46084860663) (lo:=1959244720) (mid:=1959860207) (hi:=1960473454) (u:=615487) (v:=613247) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46062182400=1959549852 :=
  positive_midpoint (a:=46054686720) (b:=46062182400) (c:=46069800960) (lo:=1959244720) (mid:=1959549852) (hi:=1959860207) (u:=305132) (v:=310355) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46077296640=1960165168 :=
  positive_midpoint (a:=46069800960) (b:=46077296640) (c:=46084860663) (lo:=1959860207) (mid:=1960165168) (hi:=1960473454) (u:=304961) (v:=308286) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46212710400=1965678794 :=
  positive_midpoint (a:=46084860663) (b:=46212710400) (c:=46332764160) (lo:=1960473454) (mid:=1965678794) (hi:=1970566612) (u:=5205340) (v:=4887818) b2176_3264 b3264_4284 (c2176 h0 h1) (c4284 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46152376320=1963222237 :=
  positive_midpoint (a:=46084860663) (b:=46152376320) (c:=46212710400) (lo:=1960473454) (mid:=1963222237) (hi:=1965678794) (u:=2748783) (v:=2456557) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46122516480=1962006296 :=
  positive_midpoint (a:=46084860663) (b:=46122516480) (c:=46152376320) (lo:=1960473454) (mid:=1962006296) (hi:=1963222237) (u:=1532842) (v:=1215941) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46107402240=1961390925 :=
  positive_midpoint (a:=46084860663) (b:=46107402240) (c:=46122516480) (lo:=1960473454) (mid:=1961390925) (hi:=1962006296) (u:=917471) (v:=615371) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46100152320=1961095570 :=
  positive_midpoint (a:=46084860663) (b:=46100152320) (c:=46107402240) (lo:=1960473454) (mid:=1961095570) (hi:=1961390925) (u:=622116) (v:=295355) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46092410880=1960780479 :=
  positive_midpoint (a:=46084860663) (b:=46092410880) (c:=46100152320) (lo:=1960473454) (mid:=1960780479) (hi:=1961095570) (u:=307025) (v:=315091) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46114897920=1961696433 :=
  positive_midpoint (a:=46107402240) (b:=46114897920) (c:=46122516480) (lo:=1961390925) (mid:=1961696433) (hi:=1962006296) (u:=305508) (v:=309863) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46137262080=1962606161 :=
  positive_midpoint (a:=46122516480) (b:=46137262080) (c:=46152376320) (lo:=1962006296) (mid:=1962606161) (hi:=1963222237) (u:=599865) (v:=616076) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46129889280=1962306356 :=
  positive_midpoint (a:=46122516480) (b:=46129889280) (c:=46137262080) (lo:=1962006296) (mid:=1962306356) (hi:=1962606161) (u:=300060) (v:=299805) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46144757760=1962911952 :=
  positive_midpoint (a:=46137262080) (b:=46144757760) (c:=46152376320) (lo:=1962606161) (mid:=1962911952) (hi:=1963222237) (u:=305791) (v:=310285) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46182359040=1964443451 :=
  positive_midpoint (a:=46152376320) (b:=46182359040) (c:=46212710400) (lo:=1963222237) (mid:=1964443451) (hi:=1965678794) (u:=1221214) (v:=1235343) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46167244800=1963828110 :=
  positive_midpoint (a:=46152376320) (b:=46167244800) (c:=46182359040) (lo:=1963222237) (mid:=1963828110) (hi:=1964443451) (u:=605873) (v:=615341) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46159626240=1963517704 :=
  positive_midpoint (a:=46152376320) (b:=46159626240) (c:=46167244800) (lo:=1963222237) (mid:=1963517704) (hi:=1963828110) (u:=295467) (v:=310406) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46174740480=1964133223 :=
  positive_midpoint (a:=46167244800) (b:=46174740480) (c:=46182359040) (lo:=1963828110) (mid:=1964133223) (hi:=1964443451) (u:=305113) (v:=310228) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46197596160=1965063962 :=
  positive_midpoint (a:=46182359040) (b:=46197596160) (c:=46212710400) (lo:=1964443451) (mid:=1965063962) (hi:=1965678794) (u:=620511) (v:=614832) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46189977600=1964753837 :=
  positive_midpoint (a:=46182359040) (b:=46189977600) (c:=46197596160) (lo:=1964443451) (mid:=1964753837) (hi:=1965063962) (u:=310386) (v:=310125) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46205214720=1965373869 :=
  positive_midpoint (a:=46197596160) (b:=46205214720) (c:=46212710400) (lo:=1965063962) (mid:=1965373869) (hi:=1965678794) (u:=309907) (v:=304925) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46273044480=1968135762 :=
  positive_midpoint (a:=46212710400) (b:=46273044480) (c:=46332764160) (lo:=1965678794) (mid:=1968135762) (hi:=1970566612) (u:=2456968) (v:=2430850) b3264_3776 b3776_4284 (c3264 h0 h1) (c4284 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46242938880=1966910112 :=
  positive_midpoint (a:=46212710400) (b:=46242938880) (c:=46273044480) (lo:=1965678794) (mid:=1966910112) (hi:=1968135762) (u:=1231318) (v:=1225650) b3264_3520 b3520_3776 (c3264 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46227824640=1966294432 :=
  positive_midpoint (a:=46212710400) (b:=46227824640) (c:=46242938880) (lo:=1965678794) (mid:=1966294432) (hi:=1966910112) (u:=615638) (v:=615680) b3264_3392 b3392_3520 (c3264 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46220206080=1965983857 :=
  positive_midpoint (a:=46212710400) (b:=46220206080) (c:=46227824640) (lo:=1965678794) (mid:=1965983857) (hi:=1966294432) (u:=305063) (v:=310575) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46235320320=1966599923 :=
  positive_midpoint (a:=46227824640) (b:=46235320320) (c:=46242938880) (lo:=1966294432) (mid:=1966599923) (hi:=1966910112) (u:=305491) (v:=310189) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46258176000=1967530109 :=
  positive_midpoint (a:=46242938880) (b:=46258176000) (c:=46273044480) (lo:=1966910112) (mid:=1967530109) (hi:=1968135762) (u:=619997) (v:=605653) b3520_3648 b3648_3776 (c3520 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46250557440=1967220148 :=
  positive_midpoint (a:=46242938880) (b:=46250557440) (c:=46258176000) (lo:=1966910112) (mid:=1967220148) (hi:=1967530109) (u:=310036) (v:=309961) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46265671680=1967835567 :=
  positive_midpoint (a:=46258176000) (b:=46265671680) (c:=46273044480) (lo:=1967530109) (mid:=1967835567) (hi:=1968135762) (u:=305458) (v:=300195) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46303395840=1969371515 :=
  positive_midpoint (a:=46273044480) (b:=46303395840) (c:=46332764160) (lo:=1968135762) (mid:=1969371515) (hi:=1970566612) (u:=1235753) (v:=1195097) b3776_4032 b4032_4284 (c3776 h0 h1) (c4284 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46288158720=1968751229 :=
  positive_midpoint (a:=46273044480) (b:=46288158720) (c:=46303395840) (lo:=1968135762) (mid:=1968751229) (hi:=1969371515) (u:=615467) (v:=620286) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46280540160=1968440662 :=
  positive_midpoint (a:=46273044480) (b:=46280540160) (c:=46288158720) (lo:=1968135762) (mid:=1968440662) (hi:=1968751229) (u:=304900) (v:=310567) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46295777280=1969061380 :=
  positive_midpoint (a:=46288158720) (b:=46295777280) (c:=46303395840) (lo:=1968751229) (mid:=1969061380) (hi:=1969371515) (u:=310151) (v:=310135) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46318264320=1969976285 :=
  positive_midpoint (a:=46303395840) (b:=46318264320) (c:=46332764160) (lo:=1969371515) (mid:=1969976285) (hi:=1970566612) (u:=604770) (v:=590327) b4032_4160 b4160_4284 (c4032 h0 h1) (c4284 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46310891520=1969676589 :=
  positive_midpoint (a:=46303395840) (b:=46310891520) (c:=46318264320) (lo:=1969371515) (mid:=1969676589) (hi:=1969976285) (u:=305074) (v:=299696) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 45829447680=1950071367) (h1 : Nat.count Nat.Prime 46332764160=1970566612) : Nat.count Nat.Prime 46325882880=1970286466 :=
  positive_midpoint (a:=46318264320) (b:=46325882880) (c:=46332764160) (lo:=1969976285) (mid:=1970286466) (hi:=1970566612) (u:=310181) (v:=280146) b4160_4224 b4224_4284 (c4160 h0 h1) (c4284 h0 h1) (by decide) (by decide)
end ConfirmedCensus45829447680To46332764160
