module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus37776384000To38279700480Bounds0
import ConfirmedCensus37776384000To38279700480Bounds1
import ConfirmedCensus37776384000To38279700480Bounds10
import ConfirmedCensus37776384000To38279700480Bounds11
import ConfirmedCensus37776384000To38279700480Bounds12
import ConfirmedCensus37776384000To38279700480Bounds13
import ConfirmedCensus37776384000To38279700480Bounds14
import ConfirmedCensus37776384000To38279700480Bounds15
import ConfirmedCensus37776384000To38279700480Bounds16
import ConfirmedCensus37776384000To38279700480Bounds17
import ConfirmedCensus37776384000To38279700480Bounds18
import ConfirmedCensus37776384000To38279700480Bounds19
import ConfirmedCensus37776384000To38279700480Bounds2
import ConfirmedCensus37776384000To38279700480Bounds20
import ConfirmedCensus37776384000To38279700480Bounds21
import ConfirmedCensus37776384000To38279700480Bounds22
import ConfirmedCensus37776384000To38279700480Bounds23
import ConfirmedCensus37776384000To38279700480Bounds24
import ConfirmedCensus37776384000To38279700480Bounds25
import ConfirmedCensus37776384000To38279700480Bounds26
import ConfirmedCensus37776384000To38279700480Bounds27
import ConfirmedCensus37776384000To38279700480Bounds28
import ConfirmedCensus37776384000To38279700480Bounds29
import ConfirmedCensus37776384000To38279700480Bounds3
import ConfirmedCensus37776384000To38279700480Bounds30
import ConfirmedCensus37776384000To38279700480Bounds31
import ConfirmedCensus37776384000To38279700480Bounds32
import ConfirmedCensus37776384000To38279700480Bounds33
import ConfirmedCensus37776384000To38279700480Bounds34
import ConfirmedCensus37776384000To38279700480Bounds35
import ConfirmedCensus37776384000To38279700480Bounds36
import ConfirmedCensus37776384000To38279700480Bounds37
import ConfirmedCensus37776384000To38279700480Bounds38
import ConfirmedCensus37776384000To38279700480Bounds39
import ConfirmedCensus37776384000To38279700480Bounds4
import ConfirmedCensus37776384000To38279700480Bounds40
import ConfirmedCensus37776384000To38279700480Bounds41
import ConfirmedCensus37776384000To38279700480Bounds42
import ConfirmedCensus37776384000To38279700480Bounds43
import ConfirmedCensus37776384000To38279700480Bounds44
import ConfirmedCensus37776384000To38279700480Bounds45
import ConfirmedCensus37776384000To38279700480Bounds46
import ConfirmedCensus37776384000To38279700480Bounds47
import ConfirmedCensus37776384000To38279700480Bounds48
import ConfirmedCensus37776384000To38279700480Bounds49
import ConfirmedCensus37776384000To38279700480Bounds5
import ConfirmedCensus37776384000To38279700480Bounds50
import ConfirmedCensus37776384000To38279700480Bounds51
import ConfirmedCensus37776384000To38279700480Bounds52
import ConfirmedCensus37776384000To38279700480Bounds53
import ConfirmedCensus37776384000To38279700480Bounds54
import ConfirmedCensus37776384000To38279700480Bounds55
import ConfirmedCensus37776384000To38279700480Bounds56
import ConfirmedCensus37776384000To38279700480Bounds57
import ConfirmedCensus37776384000To38279700480Bounds58
import ConfirmedCensus37776384000To38279700480Bounds59
import ConfirmedCensus37776384000To38279700480Bounds6
import ConfirmedCensus37776384000To38279700480Bounds60
import ConfirmedCensus37776384000To38279700480Bounds61
import ConfirmedCensus37776384000To38279700480Bounds62
import ConfirmedCensus37776384000To38279700480Bounds63
import ConfirmedCensus37776384000To38279700480Bounds64
import ConfirmedCensus37776384000To38279700480Bounds65
import ConfirmedCensus37776384000To38279700480Bounds66
import ConfirmedCensus37776384000To38279700480Bounds67
import ConfirmedCensus37776384000To38279700480Bounds68
import ConfirmedCensus37776384000To38279700480Bounds7
import ConfirmedCensus37776384000To38279700480Bounds8
import ConfirmedCensus37776384000To38279700480Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37776384000To38279700480
theorem b0_128 : Nat.count Nat.Prime 37776384000+614729 ≤ Nat.count Nat.Prime 37791375360 :=
  join_positive_delta (a:=37776384000) (b:=37784125440) (c:=37791375360) (u:=317431) (v:=297298) (w:=614729) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 37776384000+917586 ≤ Nat.count Nat.Prime 37798748160 :=
  join_positive_delta (a:=37776384000) (b:=37791375360) (c:=37798748160) (u:=614729) (v:=302857) (w:=917586) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 37798748160+615412 ≤ Nat.count Nat.Prime 37813739520 :=
  join_positive_delta (a:=37798748160) (b:=37806120960) (c:=37813739520) (u:=302758) (v:=312654) (w:=615412) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 37776384000+1532998 ≤ Nat.count Nat.Prime 37813739520 :=
  join_positive_delta (a:=37776384000) (b:=37798748160) (c:=37813739520) (u:=917586) (v:=615412) (w:=1532998) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 37813739520+611163 ≤ Nat.count Nat.Prime 37828608000 :=
  join_positive_delta (a:=37813739520) (b:=37821235200) (c:=37828608000) (u:=308361) (v:=302802) (w:=611163) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 37828608000+600635 ≤ Nat.count Nat.Prime 37843230720 :=
  join_positive_delta (a:=37828608000) (b:=37835857920) (c:=37843230720) (u:=297852) (v:=302783) (w:=600635) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 37813739520+1211798 ≤ Nat.count Nat.Prime 37843230720 :=
  join_positive_delta (a:=37813739520) (b:=37828608000) (c:=37843230720) (u:=611163) (v:=600635) (w:=1211798) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 37776384000+2744796 ≤ Nat.count Nat.Prime 37843230720 :=
  join_positive_delta (a:=37776384000) (b:=37813739520) (c:=37843230720) (u:=1532998) (v:=1211798) (w:=2744796) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 37843230720+620355 ≤ Nat.count Nat.Prime 37858344960 :=
  join_positive_delta (a:=37843230720) (b:=37850849280) (c:=37858344960) (u:=312755) (v:=307600) (w:=620355) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 37843230720+912644 ≤ Nat.count Nat.Prime 37865472000 :=
  join_positive_delta (a:=37843230720) (b:=37858344960) (c:=37865472000) (u:=620355) (v:=292289) (w:=912644) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 37865472000+600925 ≤ Nat.count Nat.Prime 37880094720 :=
  join_positive_delta (a:=37865472000) (b:=37872721920) (c:=37880094720) (u:=297805) (v:=303120) (w:=600925) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 37843230720+1513569 ≤ Nat.count Nat.Prime 37880094720 :=
  join_positive_delta (a:=37843230720) (b:=37865472000) (c:=37880094720) (u:=912644) (v:=600925) (w:=1513569) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 37880094720+594851 ≤ Nat.count Nat.Prime 37894594560 :=
  join_positive_delta (a:=37880094720) (b:=37887344640) (c:=37894594560) (u:=297438) (v:=297413) (w:=594851) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 37894594560+595241 ≤ Nat.count Nat.Prime 37909094400 :=
  join_positive_delta (a:=37894594560) (b:=37901721600) (c:=37909094400) (u:=292391) (v:=302850) (w:=595241) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 37880094720+1190092 ≤ Nat.count Nat.Prime 37909094400 :=
  join_positive_delta (a:=37880094720) (b:=37894594560) (c:=37909094400) (u:=594851) (v:=595241) (w:=1190092) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 37843230720+2703661 ≤ Nat.count Nat.Prime 37909094400 :=
  join_positive_delta (a:=37843230720) (b:=37880094720) (c:=37909094400) (u:=1513569) (v:=1190092) (w:=2703661) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 37776384000+5448457 ≤ Nat.count Nat.Prime 37909094400 :=
  join_positive_delta (a:=37776384000) (b:=37843230720) (c:=37909094400) (u:=2744796) (v:=2703661) (w:=5448457) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 37909094400+620644 ≤ Nat.count Nat.Prime 37924208640 :=
  join_positive_delta (a:=37909094400) (b:=37916590080) (c:=37924208640) (u:=307646) (v:=312998) (w:=620644) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 37909094400+923472 ≤ Nat.count Nat.Prime 37931581440 :=
  join_positive_delta (a:=37909094400) (b:=37924208640) (c:=37931581440) (u:=620644) (v:=302828) (w:=923472) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 37931581440+595166 ≤ Nat.count Nat.Prime 37946081280 :=
  join_positive_delta (a:=37931581440) (b:=37938831360) (c:=37946081280) (u:=297691) (v:=297475) (w:=595166) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 37909094400+1518638 ≤ Nat.count Nat.Prime 37946081280 :=
  join_positive_delta (a:=37909094400) (b:=37931581440) (c:=37946081280) (u:=923472) (v:=595166) (w:=1518638) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 37946081280+605202 ≤ Nat.count Nat.Prime 37960826880 :=
  join_positive_delta (a:=37946081280) (b:=37953208320) (c:=37960826880) (u:=292484) (v:=312718) (w:=605202) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 37960826880+605336 ≤ Nat.count Nat.Prime 37975572480 :=
  join_positive_delta (a:=37960826880) (b:=37967831040) (c:=37975572480) (u:=287241) (v:=318095) (w:=605336) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 37946081280+1210538 ≤ Nat.count Nat.Prime 37975572480 :=
  join_positive_delta (a:=37946081280) (b:=37960826880) (c:=37975572480) (u:=605202) (v:=605336) (w:=1210538) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 37909094400+2729176 ≤ Nat.count Nat.Prime 37975572480 :=
  join_positive_delta (a:=37909094400) (b:=37946081280) (c:=37975572480) (u:=1518638) (v:=1210538) (w:=2729176) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 37975572480+595761 ≤ Nat.count Nat.Prime 37990072320 :=
  join_positive_delta (a:=37975572480) (b:=37982945280) (c:=37990072320) (u:=303003) (v:=292758) (w:=595761) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 37990072320+606059 ≤ Nat.count Nat.Prime 38004817920 :=
  join_positive_delta (a:=37990072320) (b:=37997322240) (c:=38004817920) (u:=298072) (v:=307987) (w:=606059) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 37975572480+1201820 ≤ Nat.count Nat.Prime 38004817920 :=
  join_positive_delta (a:=37975572480) (b:=37990072320) (c:=38004817920) (u:=595761) (v:=606059) (w:=1201820) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 38004817920+600696 ≤ Nat.count Nat.Prime 38019440640 :=
  join_positive_delta (a:=38004817920) (b:=38011944960) (c:=38019440640) (u:=292981) (v:=307715) (w:=600696) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 38019440640+615246 ≤ Nat.count Nat.Prime 38034432000 :=
  join_positive_delta (a:=38019440640) (b:=38026936320) (c:=38034432000) (u:=307465) (v:=307781) (w:=615246) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 38004817920+1215942 ≤ Nat.count Nat.Prime 38034432000 :=
  join_positive_delta (a:=38004817920) (b:=38019440640) (c:=38034432000) (u:=600696) (v:=615246) (w:=1215942) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 37975572480+2417762 ≤ Nat.count Nat.Prime 38034432000 :=
  join_positive_delta (a:=37975572480) (b:=38004817920) (c:=38034432000) (u:=1201820) (v:=1215942) (w:=2417762) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 37909094400+5146938 ≤ Nat.count Nat.Prime 38034432000 :=
  join_positive_delta (a:=37909094400) (b:=37975572480) (c:=38034432000) (u:=2729176) (v:=2417762) (w:=5146938) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 37776384000+10595395 ≤ Nat.count Nat.Prime 38034432000 :=
  join_positive_delta (a:=37776384000) (b:=37909094400) (c:=38034432000) (u:=5448457) (v:=5146938) (w:=10595395) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 38034432000+610022 ≤ Nat.count Nat.Prime 38049300480 :=
  join_positive_delta (a:=38034432000) (b:=38041681920) (c:=38049300480) (u:=297251) (v:=312771) (w:=610022) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 38034432000+917957 ≤ Nat.count Nat.Prime 38056796160 :=
  join_positive_delta (a:=38034432000) (b:=38049300480) (c:=38056796160) (u:=610022) (v:=307935) (w:=917957) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 38056796160+600219 ≤ Nat.count Nat.Prime 38071418880 :=
  join_positive_delta (a:=38056796160) (b:=38064046080) (c:=38071418880) (u:=297416) (v:=302803) (w:=600219) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 38034432000+1518176 ≤ Nat.count Nat.Prime 38071418880 :=
  join_positive_delta (a:=38034432000) (b:=38056796160) (c:=38071418880) (u:=917957) (v:=600219) (w:=1518176) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 38071418880+600488 ≤ Nat.count Nat.Prime 38086041600 :=
  join_positive_delta (a:=38071418880) (b:=38078545920) (c:=38086041600) (u:=292782) (v:=307706) (w:=600488) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 38086041600+600622 ≤ Nat.count Nat.Prime 38100664320 :=
  join_positive_delta (a:=38086041600) (b:=38093351568) (c:=38100664320) (u:=300437) (v:=300185) (w:=600622) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 38071418880+1201110 ≤ Nat.count Nat.Prime 38100664320 :=
  join_positive_delta (a:=38071418880) (b:=38086041600) (c:=38100664320) (u:=600488) (v:=600622) (w:=1201110) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 38034432000+2719286 ≤ Nat.count Nat.Prime 38100664320 :=
  join_positive_delta (a:=38034432000) (b:=38071418880) (c:=38100664320) (u:=1518176) (v:=1201110) (w:=2719286) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 38100664320+609432 ≤ Nat.count Nat.Prime 38115532800 :=
  join_positive_delta (a:=38100664320) (b:=38108160000) (c:=38115532800) (u:=306851) (v:=302581) (w:=609432) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 38115532800+599933 ≤ Nat.count Nat.Prime 38130155520 :=
  join_positive_delta (a:=38115532800) (b:=38122659840) (c:=38130155520) (u:=292671) (v:=307262) (w:=599933) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 38100664320+1209365 ≤ Nat.count Nat.Prime 38130155520 :=
  join_positive_delta (a:=38100664320) (b:=38115532800) (c:=38130155520) (u:=609432) (v:=599933) (w:=1209365) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 38130155520+615156 ≤ Nat.count Nat.Prime 38145146880 :=
  join_positive_delta (a:=38130155520) (b:=38137528320) (c:=38145146880) (u:=302613) (v:=312543) (w:=615156) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 38145146880+586009 ≤ Nat.count Nat.Prime 38159400960 :=
  join_positive_delta (a:=38145146880) (b:=38152028160) (c:=38159400960) (u:=282770) (v:=303239) (w:=586009) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 38130155520+1201165 ≤ Nat.count Nat.Prime 38159400960 :=
  join_positive_delta (a:=38130155520) (b:=38145146880) (c:=38159400960) (u:=615156) (v:=586009) (w:=1201165) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 38100664320+2410530 ≤ Nat.count Nat.Prime 38159400960 :=
  join_positive_delta (a:=38100664320) (b:=38130155520) (c:=38159400960) (u:=1209365) (v:=1201165) (w:=2410530) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 38034432000+5129816 ≤ Nat.count Nat.Prime 38159400960 :=
  join_positive_delta (a:=38034432000) (b:=38100664320) (c:=38159400960) (u:=2719286) (v:=2410530) (w:=5129816) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 38159400960+600862 ≤ Nat.count Nat.Prime 38174023680 :=
  join_positive_delta (a:=38159400960) (b:=38166896640) (c:=38174023680) (u:=307905) (v:=292957) (w:=600862) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 38159400960+918251 ≤ Nat.count Nat.Prime 38181765120 :=
  join_positive_delta (a:=38159400960) (b:=38174023680) (c:=38181765120) (u:=600862) (v:=317389) (w:=918251) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 38181765120+625574 ≤ Nat.count Nat.Prime 38197002240 :=
  join_positive_delta (a:=38181765120) (b:=38189383680) (c:=38197002240) (u:=312786) (v:=312788) (w:=625574) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 38159400960+1543825 ≤ Nat.count Nat.Prime 38197002240 :=
  join_positive_delta (a:=38159400960) (b:=38181765120) (c:=38197002240) (u:=918251) (v:=625574) (w:=1543825) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 38197002240+594582 ≤ Nat.count Nat.Prime 38211502080 :=
  join_positive_delta (a:=38197002240) (b:=38204129280) (c:=38211502080) (u:=292218) (v:=302364) (w:=594582) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 38211502080+605355 ≤ Nat.count Nat.Prime 38226247680 :=
  join_positive_delta (a:=38211502080) (b:=38219120640) (c:=38226247680) (u:=312783) (v:=292572) (w:=605355) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 38197002240+1199937 ≤ Nat.count Nat.Prime 38226247680 :=
  join_positive_delta (a:=38197002240) (b:=38211502080) (c:=38226247680) (u:=594582) (v:=605355) (w:=1199937) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 38159400960+2743762 ≤ Nat.count Nat.Prime 38226247680 :=
  join_positive_delta (a:=38159400960) (b:=38197002240) (c:=38226247680) (u:=1543825) (v:=1199937) (w:=2743762) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 38226247680+600530 ≤ Nat.count Nat.Prime 38240870400 :=
  join_positive_delta (a:=38226247680) (b:=38233374720) (c:=38240870400) (u:=292782) (v:=307748) (w:=600530) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 38240870400+604876 ≤ Nat.count Nat.Prime 38255616000 :=
  join_positive_delta (a:=38240870400) (b:=38248366080) (c:=38255616000) (u:=307250) (v:=297626) (w:=604876) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 38226247680+1205406 ≤ Nat.count Nat.Prime 38255616000 :=
  join_positive_delta (a:=38226247680) (b:=38240870400) (c:=38255616000) (u:=600530) (v:=604876) (w:=1205406) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 38255616000+604989 ≤ Nat.count Nat.Prime 38270361600 :=
  join_positive_delta (a:=38255616000) (b:=38263111680) (c:=38270361600) (u:=307740) (v:=297249) (w:=604989) b4160_4224 b4224_4288 (by decide)
theorem b4288_4368 : Nat.count Nat.Prime 38270361600+382905 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38270361600) (b:=38277857280) (c:=38279700480) (u:=307551) (v:=75354) (w:=382905) b4288_4352 b4352_4368 (by decide)
theorem b4160_4368 : Nat.count Nat.Prime 38255616000+987894 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38255616000) (b:=38270361600) (c:=38279700480) (u:=604989) (v:=382905) (w:=987894) b4160_4288 b4288_4368 (by decide)
theorem b3904_4368 : Nat.count Nat.Prime 38226247680+2193300 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38226247680) (b:=38255616000) (c:=38279700480) (u:=1205406) (v:=987894) (w:=2193300) b3904_4160 b4160_4368 (by decide)
theorem b3328_4368 : Nat.count Nat.Prime 38159400960+4937062 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38159400960) (b:=38226247680) (c:=38279700480) (u:=2743762) (v:=2193300) (w:=4937062) b3328_3904 b3904_4368 (by decide)
theorem b2240_4368 : Nat.count Nat.Prime 38034432000+10066878 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=38034432000) (b:=38159400960) (c:=38279700480) (u:=5129816) (v:=4937062) (w:=10066878) b2240_3328 b3328_4368 (by decide)
theorem b0_4368 : Nat.count Nat.Prime 37776384000+20662273 ≤ Nat.count Nat.Prime 38279700480 :=
  join_positive_delta (a:=37776384000) (b:=38034432000) (c:=38279700480) (u:=10595395) (v:=10066878) (w:=20662273) b0_2240 b2240_4368 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37776384000=1620764716 := h0
theorem c4368 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38279700480=1641426989 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38034432000=1631360111 :=
  positive_midpoint (a:=37776384000) (b:=38034432000) (c:=38279700480) (lo:=1620764716) (mid:=1631360111) (hi:=1641426989) (u:=10595395) (v:=10066878) b0_2240 b2240_4368 (c0 h0 h1) (c4368 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37909094400=1626213173 :=
  positive_midpoint (a:=37776384000) (b:=37909094400) (c:=38034432000) (lo:=1620764716) (mid:=1626213173) (hi:=1631360111) (u:=5448457) (v:=5146938) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37843230720=1623509512 :=
  positive_midpoint (a:=37776384000) (b:=37843230720) (c:=37909094400) (lo:=1620764716) (mid:=1623509512) (hi:=1626213173) (u:=2744796) (v:=2703661) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37813739520=1622297714 :=
  positive_midpoint (a:=37776384000) (b:=37813739520) (c:=37843230720) (lo:=1620764716) (mid:=1622297714) (hi:=1623509512) (u:=1532998) (v:=1211798) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37798748160=1621682302 :=
  positive_midpoint (a:=37776384000) (b:=37798748160) (c:=37813739520) (lo:=1620764716) (mid:=1621682302) (hi:=1622297714) (u:=917586) (v:=615412) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37791375360=1621379445 :=
  positive_midpoint (a:=37776384000) (b:=37791375360) (c:=37798748160) (lo:=1620764716) (mid:=1621379445) (hi:=1621682302) (u:=614729) (v:=302857) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37784125440=1621082147 :=
  positive_midpoint (a:=37776384000) (b:=37784125440) (c:=37791375360) (lo:=1620764716) (mid:=1621082147) (hi:=1621379445) (u:=317431) (v:=297298) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37806120960=1621985060 :=
  positive_midpoint (a:=37798748160) (b:=37806120960) (c:=37813739520) (lo:=1621682302) (mid:=1621985060) (hi:=1622297714) (u:=302758) (v:=312654) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37828608000=1622908877 :=
  positive_midpoint (a:=37813739520) (b:=37828608000) (c:=37843230720) (lo:=1622297714) (mid:=1622908877) (hi:=1623509512) (u:=611163) (v:=600635) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37821235200=1622606075 :=
  positive_midpoint (a:=37813739520) (b:=37821235200) (c:=37828608000) (lo:=1622297714) (mid:=1622606075) (hi:=1622908877) (u:=308361) (v:=302802) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37835857920=1623206729 :=
  positive_midpoint (a:=37828608000) (b:=37835857920) (c:=37843230720) (lo:=1622908877) (mid:=1623206729) (hi:=1623509512) (u:=297852) (v:=302783) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37880094720=1625023081 :=
  positive_midpoint (a:=37843230720) (b:=37880094720) (c:=37909094400) (lo:=1623509512) (mid:=1625023081) (hi:=1626213173) (u:=1513569) (v:=1190092) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37865472000=1624422156 :=
  positive_midpoint (a:=37843230720) (b:=37865472000) (c:=37880094720) (lo:=1623509512) (mid:=1624422156) (hi:=1625023081) (u:=912644) (v:=600925) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37858344960=1624129867 :=
  positive_midpoint (a:=37843230720) (b:=37858344960) (c:=37865472000) (lo:=1623509512) (mid:=1624129867) (hi:=1624422156) (u:=620355) (v:=292289) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37850849280=1623822267 :=
  positive_midpoint (a:=37843230720) (b:=37850849280) (c:=37858344960) (lo:=1623509512) (mid:=1623822267) (hi:=1624129867) (u:=312755) (v:=307600) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37872721920=1624719961 :=
  positive_midpoint (a:=37865472000) (b:=37872721920) (c:=37880094720) (lo:=1624422156) (mid:=1624719961) (hi:=1625023081) (u:=297805) (v:=303120) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37894594560=1625617932 :=
  positive_midpoint (a:=37880094720) (b:=37894594560) (c:=37909094400) (lo:=1625023081) (mid:=1625617932) (hi:=1626213173) (u:=594851) (v:=595241) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37887344640=1625320519 :=
  positive_midpoint (a:=37880094720) (b:=37887344640) (c:=37894594560) (lo:=1625023081) (mid:=1625320519) (hi:=1625617932) (u:=297438) (v:=297413) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37901721600=1625910323 :=
  positive_midpoint (a:=37894594560) (b:=37901721600) (c:=37909094400) (lo:=1625617932) (mid:=1625910323) (hi:=1626213173) (u:=292391) (v:=302850) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37975572480=1628942349 :=
  positive_midpoint (a:=37909094400) (b:=37975572480) (c:=38034432000) (lo:=1626213173) (mid:=1628942349) (hi:=1631360111) (u:=2729176) (v:=2417762) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37946081280=1627731811 :=
  positive_midpoint (a:=37909094400) (b:=37946081280) (c:=37975572480) (lo:=1626213173) (mid:=1627731811) (hi:=1628942349) (u:=1518638) (v:=1210538) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37931581440=1627136645 :=
  positive_midpoint (a:=37909094400) (b:=37931581440) (c:=37946081280) (lo:=1626213173) (mid:=1627136645) (hi:=1627731811) (u:=923472) (v:=595166) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37924208640=1626833817 :=
  positive_midpoint (a:=37909094400) (b:=37924208640) (c:=37931581440) (lo:=1626213173) (mid:=1626833817) (hi:=1627136645) (u:=620644) (v:=302828) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37916590080=1626520819 :=
  positive_midpoint (a:=37909094400) (b:=37916590080) (c:=37924208640) (lo:=1626213173) (mid:=1626520819) (hi:=1626833817) (u:=307646) (v:=312998) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37938831360=1627434336 :=
  positive_midpoint (a:=37931581440) (b:=37938831360) (c:=37946081280) (lo:=1627136645) (mid:=1627434336) (hi:=1627731811) (u:=297691) (v:=297475) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37960826880=1628337013 :=
  positive_midpoint (a:=37946081280) (b:=37960826880) (c:=37975572480) (lo:=1627731811) (mid:=1628337013) (hi:=1628942349) (u:=605202) (v:=605336) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37953208320=1628024295 :=
  positive_midpoint (a:=37946081280) (b:=37953208320) (c:=37960826880) (lo:=1627731811) (mid:=1628024295) (hi:=1628337013) (u:=292484) (v:=312718) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37967831040=1628624254 :=
  positive_midpoint (a:=37960826880) (b:=37967831040) (c:=37975572480) (lo:=1628337013) (mid:=1628624254) (hi:=1628942349) (u:=287241) (v:=318095) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38004817920=1630144169 :=
  positive_midpoint (a:=37975572480) (b:=38004817920) (c:=38034432000) (lo:=1628942349) (mid:=1630144169) (hi:=1631360111) (u:=1201820) (v:=1215942) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37990072320=1629538110 :=
  positive_midpoint (a:=37975572480) (b:=37990072320) (c:=38004817920) (lo:=1628942349) (mid:=1629538110) (hi:=1630144169) (u:=595761) (v:=606059) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37982945280=1629245352 :=
  positive_midpoint (a:=37975572480) (b:=37982945280) (c:=37990072320) (lo:=1628942349) (mid:=1629245352) (hi:=1629538110) (u:=303003) (v:=292758) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37997322240=1629836182 :=
  positive_midpoint (a:=37990072320) (b:=37997322240) (c:=38004817920) (lo:=1629538110) (mid:=1629836182) (hi:=1630144169) (u:=298072) (v:=307987) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38019440640=1630744865 :=
  positive_midpoint (a:=38004817920) (b:=38019440640) (c:=38034432000) (lo:=1630144169) (mid:=1630744865) (hi:=1631360111) (u:=600696) (v:=615246) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38011944960=1630437150 :=
  positive_midpoint (a:=38004817920) (b:=38011944960) (c:=38019440640) (lo:=1630144169) (mid:=1630437150) (hi:=1630744865) (u:=292981) (v:=307715) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38026936320=1631052330 :=
  positive_midpoint (a:=38019440640) (b:=38026936320) (c:=38034432000) (lo:=1630744865) (mid:=1631052330) (hi:=1631360111) (u:=307465) (v:=307781) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38159400960=1636489927 :=
  positive_midpoint (a:=38034432000) (b:=38159400960) (c:=38279700480) (lo:=1631360111) (mid:=1636489927) (hi:=1641426989) (u:=5129816) (v:=4937062) b2240_3328 b3328_4368 (c2240 h0 h1) (c4368 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38100664320=1634079397 :=
  positive_midpoint (a:=38034432000) (b:=38100664320) (c:=38159400960) (lo:=1631360111) (mid:=1634079397) (hi:=1636489927) (u:=2719286) (v:=2410530) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38071418880=1632878287 :=
  positive_midpoint (a:=38034432000) (b:=38071418880) (c:=38100664320) (lo:=1631360111) (mid:=1632878287) (hi:=1634079397) (u:=1518176) (v:=1201110) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38056796160=1632278068 :=
  positive_midpoint (a:=38034432000) (b:=38056796160) (c:=38071418880) (lo:=1631360111) (mid:=1632278068) (hi:=1632878287) (u:=917957) (v:=600219) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38049300480=1631970133 :=
  positive_midpoint (a:=38034432000) (b:=38049300480) (c:=38056796160) (lo:=1631360111) (mid:=1631970133) (hi:=1632278068) (u:=610022) (v:=307935) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38041681920=1631657362 :=
  positive_midpoint (a:=38034432000) (b:=38041681920) (c:=38049300480) (lo:=1631360111) (mid:=1631657362) (hi:=1631970133) (u:=297251) (v:=312771) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38064046080=1632575484 :=
  positive_midpoint (a:=38056796160) (b:=38064046080) (c:=38071418880) (lo:=1632278068) (mid:=1632575484) (hi:=1632878287) (u:=297416) (v:=302803) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38086041600=1633478775 :=
  positive_midpoint (a:=38071418880) (b:=38086041600) (c:=38100664320) (lo:=1632878287) (mid:=1633478775) (hi:=1634079397) (u:=600488) (v:=600622) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38078545920=1633171069 :=
  positive_midpoint (a:=38071418880) (b:=38078545920) (c:=38086041600) (lo:=1632878287) (mid:=1633171069) (hi:=1633478775) (u:=292782) (v:=307706) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38093351568=1633779212 :=
  positive_midpoint (a:=38086041600) (b:=38093351568) (c:=38100664320) (lo:=1633478775) (mid:=1633779212) (hi:=1634079397) (u:=300437) (v:=300185) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38130155520=1635288762 :=
  positive_midpoint (a:=38100664320) (b:=38130155520) (c:=38159400960) (lo:=1634079397) (mid:=1635288762) (hi:=1636489927) (u:=1209365) (v:=1201165) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38115532800=1634688829 :=
  positive_midpoint (a:=38100664320) (b:=38115532800) (c:=38130155520) (lo:=1634079397) (mid:=1634688829) (hi:=1635288762) (u:=609432) (v:=599933) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38108160000=1634386248 :=
  positive_midpoint (a:=38100664320) (b:=38108160000) (c:=38115532800) (lo:=1634079397) (mid:=1634386248) (hi:=1634688829) (u:=306851) (v:=302581) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38122659840=1634981500 :=
  positive_midpoint (a:=38115532800) (b:=38122659840) (c:=38130155520) (lo:=1634688829) (mid:=1634981500) (hi:=1635288762) (u:=292671) (v:=307262) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38145146880=1635903918 :=
  positive_midpoint (a:=38130155520) (b:=38145146880) (c:=38159400960) (lo:=1635288762) (mid:=1635903918) (hi:=1636489927) (u:=615156) (v:=586009) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38137528320=1635591375 :=
  positive_midpoint (a:=38130155520) (b:=38137528320) (c:=38145146880) (lo:=1635288762) (mid:=1635591375) (hi:=1635903918) (u:=302613) (v:=312543) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38152028160=1636186688 :=
  positive_midpoint (a:=38145146880) (b:=38152028160) (c:=38159400960) (lo:=1635903918) (mid:=1636186688) (hi:=1636489927) (u:=282770) (v:=303239) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38226247680=1639233689 :=
  positive_midpoint (a:=38159400960) (b:=38226247680) (c:=38279700480) (lo:=1636489927) (mid:=1639233689) (hi:=1641426989) (u:=2743762) (v:=2193300) b3328_3904 b3904_4368 (c3328 h0 h1) (c4368 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38197002240=1638033752 :=
  positive_midpoint (a:=38159400960) (b:=38197002240) (c:=38226247680) (lo:=1636489927) (mid:=1638033752) (hi:=1639233689) (u:=1543825) (v:=1199937) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38181765120=1637408178 :=
  positive_midpoint (a:=38159400960) (b:=38181765120) (c:=38197002240) (lo:=1636489927) (mid:=1637408178) (hi:=1638033752) (u:=918251) (v:=625574) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38174023680=1637090789 :=
  positive_midpoint (a:=38159400960) (b:=38174023680) (c:=38181765120) (lo:=1636489927) (mid:=1637090789) (hi:=1637408178) (u:=600862) (v:=317389) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38166896640=1636797832 :=
  positive_midpoint (a:=38159400960) (b:=38166896640) (c:=38174023680) (lo:=1636489927) (mid:=1636797832) (hi:=1637090789) (u:=307905) (v:=292957) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38189383680=1637720964 :=
  positive_midpoint (a:=38181765120) (b:=38189383680) (c:=38197002240) (lo:=1637408178) (mid:=1637720964) (hi:=1638033752) (u:=312786) (v:=312788) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38211502080=1638628334 :=
  positive_midpoint (a:=38197002240) (b:=38211502080) (c:=38226247680) (lo:=1638033752) (mid:=1638628334) (hi:=1639233689) (u:=594582) (v:=605355) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38204129280=1638325970 :=
  positive_midpoint (a:=38197002240) (b:=38204129280) (c:=38211502080) (lo:=1638033752) (mid:=1638325970) (hi:=1638628334) (u:=292218) (v:=302364) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38219120640=1638941117 :=
  positive_midpoint (a:=38211502080) (b:=38219120640) (c:=38226247680) (lo:=1638628334) (mid:=1638941117) (hi:=1639233689) (u:=312783) (v:=292572) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38255616000=1640439095 :=
  positive_midpoint (a:=38226247680) (b:=38255616000) (c:=38279700480) (lo:=1639233689) (mid:=1640439095) (hi:=1641426989) (u:=1205406) (v:=987894) b3904_4160 b4160_4368 (c3904 h0 h1) (c4368 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38240870400=1639834219 :=
  positive_midpoint (a:=38226247680) (b:=38240870400) (c:=38255616000) (lo:=1639233689) (mid:=1639834219) (hi:=1640439095) (u:=600530) (v:=604876) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38233374720=1639526471 :=
  positive_midpoint (a:=38226247680) (b:=38233374720) (c:=38240870400) (lo:=1639233689) (mid:=1639526471) (hi:=1639834219) (u:=292782) (v:=307748) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38248366080=1640141469 :=
  positive_midpoint (a:=38240870400) (b:=38248366080) (c:=38255616000) (lo:=1639834219) (mid:=1640141469) (hi:=1640439095) (u:=307250) (v:=297626) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38270361600=1641044084 :=
  positive_midpoint (a:=38255616000) (b:=38270361600) (c:=38279700480) (lo:=1640439095) (mid:=1641044084) (hi:=1641426989) (u:=604989) (v:=382905) b4160_4288 b4288_4368 (c4160 h0 h1) (c4368 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38263111680=1640746835 :=
  positive_midpoint (a:=38255616000) (b:=38263111680) (c:=38270361600) (lo:=1640439095) (mid:=1640746835) (hi:=1641044084) (u:=307740) (v:=297249) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 38277857280=1641351635 :=
  positive_midpoint (a:=38270361600) (b:=38277857280) (c:=38279700480) (lo:=1641044084) (mid:=1641351635) (hi:=1641426989) (u:=307551) (v:=75354) b4288_4352 b4352_4368 (c4288 h0 h1) (c4368 h0 h1) (by decide) (by decide)
end ConfirmedCensus37776384000To38279700480
