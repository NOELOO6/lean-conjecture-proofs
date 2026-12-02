module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33246535680To33749852160Bounds0
import ConfirmedCensus33246535680To33749852160Bounds1
import ConfirmedCensus33246535680To33749852160Bounds10
import ConfirmedCensus33246535680To33749852160Bounds11
import ConfirmedCensus33246535680To33749852160Bounds12
import ConfirmedCensus33246535680To33749852160Bounds13
import ConfirmedCensus33246535680To33749852160Bounds14
import ConfirmedCensus33246535680To33749852160Bounds15
import ConfirmedCensus33246535680To33749852160Bounds16
import ConfirmedCensus33246535680To33749852160Bounds17
import ConfirmedCensus33246535680To33749852160Bounds18
import ConfirmedCensus33246535680To33749852160Bounds19
import ConfirmedCensus33246535680To33749852160Bounds2
import ConfirmedCensus33246535680To33749852160Bounds20
import ConfirmedCensus33246535680To33749852160Bounds21
import ConfirmedCensus33246535680To33749852160Bounds22
import ConfirmedCensus33246535680To33749852160Bounds23
import ConfirmedCensus33246535680To33749852160Bounds24
import ConfirmedCensus33246535680To33749852160Bounds25
import ConfirmedCensus33246535680To33749852160Bounds26
import ConfirmedCensus33246535680To33749852160Bounds27
import ConfirmedCensus33246535680To33749852160Bounds28
import ConfirmedCensus33246535680To33749852160Bounds29
import ConfirmedCensus33246535680To33749852160Bounds3
import ConfirmedCensus33246535680To33749852160Bounds30
import ConfirmedCensus33246535680To33749852160Bounds31
import ConfirmedCensus33246535680To33749852160Bounds32
import ConfirmedCensus33246535680To33749852160Bounds33
import ConfirmedCensus33246535680To33749852160Bounds34
import ConfirmedCensus33246535680To33749852160Bounds35
import ConfirmedCensus33246535680To33749852160Bounds36
import ConfirmedCensus33246535680To33749852160Bounds37
import ConfirmedCensus33246535680To33749852160Bounds38
import ConfirmedCensus33246535680To33749852160Bounds39
import ConfirmedCensus33246535680To33749852160Bounds4
import ConfirmedCensus33246535680To33749852160Bounds40
import ConfirmedCensus33246535680To33749852160Bounds41
import ConfirmedCensus33246535680To33749852160Bounds42
import ConfirmedCensus33246535680To33749852160Bounds43
import ConfirmedCensus33246535680To33749852160Bounds44
import ConfirmedCensus33246535680To33749852160Bounds45
import ConfirmedCensus33246535680To33749852160Bounds46
import ConfirmedCensus33246535680To33749852160Bounds47
import ConfirmedCensus33246535680To33749852160Bounds48
import ConfirmedCensus33246535680To33749852160Bounds49
import ConfirmedCensus33246535680To33749852160Bounds5
import ConfirmedCensus33246535680To33749852160Bounds50
import ConfirmedCensus33246535680To33749852160Bounds51
import ConfirmedCensus33246535680To33749852160Bounds52
import ConfirmedCensus33246535680To33749852160Bounds53
import ConfirmedCensus33246535680To33749852160Bounds54
import ConfirmedCensus33246535680To33749852160Bounds55
import ConfirmedCensus33246535680To33749852160Bounds56
import ConfirmedCensus33246535680To33749852160Bounds57
import ConfirmedCensus33246535680To33749852160Bounds58
import ConfirmedCensus33246535680To33749852160Bounds59
import ConfirmedCensus33246535680To33749852160Bounds6
import ConfirmedCensus33246535680To33749852160Bounds60
import ConfirmedCensus33246535680To33749852160Bounds61
import ConfirmedCensus33246535680To33749852160Bounds62
import ConfirmedCensus33246535680To33749852160Bounds63
import ConfirmedCensus33246535680To33749852160Bounds64
import ConfirmedCensus33246535680To33749852160Bounds65
import ConfirmedCensus33246535680To33749852160Bounds66
import ConfirmedCensus33246535680To33749852160Bounds67
import ConfirmedCensus33246535680To33749852160Bounds68
import ConfirmedCensus33246535680To33749852160Bounds69
import ConfirmedCensus33246535680To33749852160Bounds7
import ConfirmedCensus33246535680To33749852160Bounds8
import ConfirmedCensus33246535680To33749852160Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33246535680To33749852160
theorem b0_128 : Nat.count Nat.Prime 33246535680+577353 ≤ Nat.count Nat.Prime 33260544000 :=
  join_positive_delta (a:=33246535680) (b:=33253416960) (c:=33260544000) (u:=283749) (v:=293604) (w:=577353) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 33246535680+876343 ≤ Nat.count Nat.Prime 33267793920 :=
  join_positive_delta (a:=33246535680) (b:=33260544000) (c:=33267793920) (u:=577353) (v:=298990) (w:=876343) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 33267793920+588609 ≤ Nat.count Nat.Prime 33282048000 :=
  join_positive_delta (a:=33267793920) (b:=33275043840) (c:=33282048000) (u:=299605) (v:=289004) (w:=588609) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 33246535680+1464952 ≤ Nat.count Nat.Prime 33282048000 :=
  join_positive_delta (a:=33246535680) (b:=33267793920) (c:=33282048000) (u:=876343) (v:=588609) (w:=1464952) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 33282048000+603393 ≤ Nat.count Nat.Prime 33296670720 :=
  join_positive_delta (a:=33282048000) (b:=33289297920) (c:=33296670720) (u:=299399) (v:=303994) (w:=603393) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 33296670720+593163 ≤ Nat.count Nat.Prime 33311047680 :=
  join_positive_delta (a:=33296670720) (b:=33303797760) (c:=33311047680) (u:=293932) (v:=299231) (w:=593163) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 33282048000+1196556 ≤ Nat.count Nat.Prime 33311047680 :=
  join_positive_delta (a:=33282048000) (b:=33296670720) (c:=33311047680) (u:=603393) (v:=593163) (w:=1196556) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 33246535680+2661508 ≤ Nat.count Nat.Prime 33311047680 :=
  join_positive_delta (a:=33246535680) (b:=33282048000) (c:=33311047680) (u:=1464952) (v:=1196556) (w:=2661508) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 33311047680+593116 ≤ Nat.count Nat.Prime 33325424640 :=
  join_positive_delta (a:=33311047680) (b:=33318118060) (c:=33325424640) (u:=291724) (v:=301392) (w:=593116) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 33311047680+897103 ≤ Nat.count Nat.Prime 33332797440 :=
  join_positive_delta (a:=33311047680) (b:=33325424640) (c:=33332797440) (u:=593116) (v:=303987) (w:=897103) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 33332797440+593611 ≤ Nat.count Nat.Prime 33347174400 :=
  join_positive_delta (a:=33332797440) (b:=33339924480) (c:=33347174400) (u:=294335) (v:=299276) (w:=593611) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 33311047680+1490714 ≤ Nat.count Nat.Prime 33347174400 :=
  join_positive_delta (a:=33311047680) (b:=33332797440) (c:=33347174400) (u:=897103) (v:=593611) (w:=1490714) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 33347174400+608418 ≤ Nat.count Nat.Prime 33361920000 :=
  join_positive_delta (a:=33347174400) (b:=33354670080) (c:=33361920000) (u:=309212) (v:=299206) (w:=608418) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 33361920000+593489 ≤ Nat.count Nat.Prime 33376296960 :=
  join_positive_delta (a:=33361920000) (b:=33368924160) (c:=33376296960) (u:=288841) (v:=304648) (w:=593489) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 33347174400+1201907 ≤ Nat.count Nat.Prime 33376296960 :=
  join_positive_delta (a:=33347174400) (b:=33361920000) (c:=33376296960) (u:=608418) (v:=593489) (w:=1201907) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 33311047680+2692621 ≤ Nat.count Nat.Prime 33376296960 :=
  join_positive_delta (a:=33311047680) (b:=33347174400) (c:=33376296960) (u:=1490714) (v:=1201907) (w:=2692621) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 33246535680+5354129 ≤ Nat.count Nat.Prime 33376296960 :=
  join_positive_delta (a:=33246535680) (b:=33311047680) (c:=33376296960) (u:=2661508) (v:=2692621) (w:=5354129) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 33376296960+608947 ≤ Nat.count Nat.Prime 33391042560 :=
  join_positive_delta (a:=33376296960) (b:=33383792640) (c:=33391042560) (u:=309662) (v:=299285) (w:=608947) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 33376296960+902949 ≤ Nat.count Nat.Prime 33398169600 :=
  join_positive_delta (a:=33376296960) (b:=33391042560) (c:=33398169600) (u:=608947) (v:=294002) (w:=902949) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 33398169600+588467 ≤ Nat.count Nat.Prime 33412423680 :=
  join_positive_delta (a:=33398169600) (b:=33405050880) (c:=33412423680) (u:=284146) (v:=304321) (w:=588467) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 33376296960+1491416 ≤ Nat.count Nat.Prime 33412423680 :=
  join_positive_delta (a:=33376296960) (b:=33398169600) (c:=33412423680) (u:=902949) (v:=588467) (w:=1491416) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 33412423680+603646 ≤ Nat.count Nat.Prime 33427046400 :=
  join_positive_delta (a:=33412423680) (b:=33419796480) (c:=33427046400) (u:=304269) (v:=299377) (w:=603646) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 33427046400+598759 ≤ Nat.count Nat.Prime 33441572557 :=
  join_positive_delta (a:=33427046400) (b:=33434296320) (c:=33441572557) (u:=298702) (v:=300057) (w:=598759) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 33412423680+1202405 ≤ Nat.count Nat.Prime 33441572557 :=
  join_positive_delta (a:=33412423680) (b:=33427046400) (c:=33441572557) (u:=603646) (v:=598759) (w:=1202405) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 33376296960+2693821 ≤ Nat.count Nat.Prime 33441572557 :=
  join_positive_delta (a:=33376296960) (b:=33412423680) (c:=33441572557) (u:=1491416) (v:=1202405) (w:=2693821) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 33441572557+609516 ≤ Nat.count Nat.Prime 33456341148 :=
  join_positive_delta (a:=33441572557) (b:=33448796160) (c:=33456341148) (u:=298139) (v:=311377) (w:=609516) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 33456341148+601803 ≤ Nat.count Nat.Prime 33470914560 :=
  join_positive_delta (a:=33456341148) (b:=33463664640) (c:=33470914560) (u:=302434) (v:=299369) (w:=601803) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 33441572557+1211319 ≤ Nat.count Nat.Prime 33470914560 :=
  join_positive_delta (a:=33441572557) (b:=33456341148) (c:=33470914560) (u:=609516) (v:=601803) (w:=1211319) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 33470914560+587797 ≤ Nat.count Nat.Prime 33485168640 :=
  join_positive_delta (a:=33470914560) (b:=33478164480) (c:=33485168640) (u:=299082) (v:=288715) (w:=587797) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 33485168640+603172 ≤ Nat.count Nat.Prime 33499791360 :=
  join_positive_delta (a:=33485168640) (b:=33492172800) (c:=33499791360) (u:=288601) (v:=314571) (w:=603172) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 33470914560+1190969 ≤ Nat.count Nat.Prime 33499791360 :=
  join_positive_delta (a:=33470914560) (b:=33485168640) (c:=33499791360) (u:=587797) (v:=603172) (w:=1190969) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 33441572557+2402288 ≤ Nat.count Nat.Prime 33499791360 :=
  join_positive_delta (a:=33441572557) (b:=33470914560) (c:=33499791360) (u:=1211319) (v:=1190969) (w:=2402288) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 33376296960+5096109 ≤ Nat.count Nat.Prime 33499791360 :=
  join_positive_delta (a:=33376296960) (b:=33441572557) (c:=33499791360) (u:=2693821) (v:=2402288) (w:=5096109) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 33246535680+10450238 ≤ Nat.count Nat.Prime 33499791360 :=
  join_positive_delta (a:=33246535680) (b:=33376296960) (c:=33499791360) (u:=5354129) (v:=5096109) (w:=10450238) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 33499791360+613468 ≤ Nat.count Nat.Prime 33514659840 :=
  join_positive_delta (a:=33499791360) (b:=33507287040) (c:=33514659840) (u:=309406) (v:=304062) (w:=613468) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 33499791360+907457 ≤ Nat.count Nat.Prime 33521786880 :=
  join_positive_delta (a:=33499791360) (b:=33514659840) (c:=33521786880) (u:=613468) (v:=293989) (w:=907457) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 33521786880+592477 ≤ Nat.count Nat.Prime 33536163840 :=
  join_positive_delta (a:=33521786880) (b:=33529159680) (c:=33536163840) (u:=303620) (v:=288857) (w:=592477) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 33499791360+1499934 ≤ Nat.count Nat.Prime 33536163840 :=
  join_positive_delta (a:=33499791360) (b:=33521786880) (c:=33536163840) (u:=907457) (v:=592477) (w:=1499934) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 33536163840+603692 ≤ Nat.count Nat.Prime 33550786560 :=
  join_positive_delta (a:=33536163840) (b:=33543413760) (c:=33550786560) (u:=299161) (v:=304531) (w:=603692) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 33550786560+592725 ≤ Nat.count Nat.Prime 33565163520 :=
  join_positive_delta (a:=33550786560) (b:=33558036480) (c:=33565163520) (u:=299276) (v:=293449) (w:=592725) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 33536163840+1196417 ≤ Nat.count Nat.Prime 33565163520 :=
  join_positive_delta (a:=33536163840) (b:=33550786560) (c:=33565163520) (u:=603692) (v:=592725) (w:=1196417) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 33499791360+2696351 ≤ Nat.count Nat.Prime 33565163520 :=
  join_positive_delta (a:=33499791360) (b:=33536163840) (c:=33565163520) (u:=1499934) (v:=1196417) (w:=2696351) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 33565163520+598660 ≤ Nat.count Nat.Prime 33579663360 :=
  join_positive_delta (a:=33565163520) (b:=33572413440) (c:=33579663360) (u:=299052) (v:=299608) (w:=598660) b2816_2880 b2880_2944 (by decide)
theorem b2816_3008 : Nat.count Nat.Prime 33565163520+903028 ≤ Nat.count Nat.Prime 33587036160 :=
  join_positive_delta (a:=33565163520) (b:=33579663360) (c:=33587036160) (u:=598660) (v:=304368) (w:=903028) b2816_2944 b2944_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 33587036160+590619 ≤ Nat.count Nat.Prime 33601360184 :=
  join_positive_delta (a:=33587036160) (b:=33594286080) (c:=33601360184) (u:=298729) (v:=291890) (w:=590619) b3008_3072 b3072_3136 (by decide)
theorem b2816_3136 : Nat.count Nat.Prime 33565163520+1493647 ≤ Nat.count Nat.Prime 33601360184 :=
  join_positive_delta (a:=33565163520) (b:=33587036160) (c:=33601360184) (u:=903028) (v:=590619) (w:=1493647) b2816_3008 b3008_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 33601360184+600618 ≤ Nat.count Nat.Prime 33615912960 :=
  join_positive_delta (a:=33601360184) (b:=33608785920) (c:=33615912960) (u:=306573) (v:=294045) (w:=600618) b3136_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 33615912960+593000 ≤ Nat.count Nat.Prime 33630289920 :=
  join_positive_delta (a:=33615912960) (b:=33623162880) (c:=33630289920) (u:=298927) (v:=294073) (w:=593000) b3264_3328 b3328_3392 (by decide)
theorem b3136_3392 : Nat.count Nat.Prime 33601360184+1193618 ≤ Nat.count Nat.Prime 33630289920 :=
  join_positive_delta (a:=33601360184) (b:=33615912960) (c:=33630289920) (u:=600618) (v:=593000) (w:=1193618) b3136_3264 b3264_3392 (by decide)
theorem b2816_3392 : Nat.count Nat.Prime 33565163520+2687265 ≤ Nat.count Nat.Prime 33630289920 :=
  join_positive_delta (a:=33565163520) (b:=33601360184) (c:=33630289920) (u:=1493647) (v:=1193618) (w:=2687265) b2816_3136 b3136_3392 (by decide)
theorem b2240_3392 : Nat.count Nat.Prime 33499791360+5383616 ≤ Nat.count Nat.Prime 33630289920 :=
  join_positive_delta (a:=33499791360) (b:=33565163520) (c:=33630289920) (u:=2696351) (v:=2687265) (w:=5383616) b2240_2816 b2816_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 33630289920+612896 ≤ Nat.count Nat.Prime 33645158400 :=
  join_positive_delta (a:=33630289920) (b:=33637908480) (c:=33645158400) (u:=313996) (v:=298900) (w:=612896) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 33630289920+922559 ≤ Nat.count Nat.Prime 33652654080 :=
  join_positive_delta (a:=33630289920) (b:=33645158400) (c:=33652654080) (u:=612896) (v:=309663) (w:=922559) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 33652654080+603072 ≤ Nat.count Nat.Prime 33667276800 :=
  join_positive_delta (a:=33652654080) (b:=33660026880) (c:=33667276800) (u:=303718) (v:=299354) (w:=603072) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 33630289920+1525631 ≤ Nat.count Nat.Prime 33667276800 :=
  join_positive_delta (a:=33630289920) (b:=33652654080) (c:=33667276800) (u:=922559) (v:=603072) (w:=1525631) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 33667276800+587344 ≤ Nat.count Nat.Prime 33681530880 :=
  join_positive_delta (a:=33667276800) (b:=33674280960) (c:=33681530880) (u:=288943) (v:=298401) (w:=587344) b3712_3776 b3776_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 33681530880+603734 ≤ Nat.count Nat.Prime 33696153600 :=
  join_positive_delta (a:=33681530880) (b:=33689149440) (c:=33696153600) (u:=314466) (v:=289268) (w:=603734) b3840_3904 b3904_3968 (by decide)
theorem b3712_3968 : Nat.count Nat.Prime 33667276800+1191078 ≤ Nat.count Nat.Prime 33696153600 :=
  join_positive_delta (a:=33667276800) (b:=33681530880) (c:=33696153600) (u:=587344) (v:=603734) (w:=1191078) b3712_3840 b3840_3968 (by decide)
theorem b3392_3968 : Nat.count Nat.Prime 33630289920+2716709 ≤ Nat.count Nat.Prime 33696153600 :=
  join_positive_delta (a:=33630289920) (b:=33667276800) (c:=33696153600) (u:=1525631) (v:=1191078) (w:=2716709) b3392_3712 b3712_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 33696153600+578064 ≤ Nat.count Nat.Prime 33710161920 :=
  join_positive_delta (a:=33696153600) (b:=33703034880) (c:=33710161920) (u:=283966) (v:=294098) (w:=578064) b3968_4032 b4032_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 33710161920+597115 ≤ Nat.count Nat.Prime 33724661760 :=
  join_positive_delta (a:=33710161920) (b:=33717601600) (c:=33724661760) (u:=306360) (v:=290755) (w:=597115) b4096_4160 b4160_4224 (by decide)
theorem b3968_4224 : Nat.count Nat.Prime 33696153600+1175179 ≤ Nat.count Nat.Prime 33724661760 :=
  join_positive_delta (a:=33696153600) (b:=33710161920) (c:=33724661760) (u:=578064) (v:=597115) (w:=1175179) b3968_4096 b4096_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 33724661760+603105 ≤ Nat.count Nat.Prime 33739284480 :=
  join_positive_delta (a:=33724661760) (b:=33731665920) (c:=33739284480) (u:=288993) (v:=314112) (w:=603105) b4224_4288 b4288_4352 (by decide)
theorem b4352_4444 : Nat.count Nat.Prime 33739284480+435900 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33739284480) (b:=33746534400) (c:=33749852160) (u:=298941) (v:=136959) (w:=435900) b4352_4416 b4416_4444 (by decide)
theorem b4224_4444 : Nat.count Nat.Prime 33724661760+1039005 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33724661760) (b:=33739284480) (c:=33749852160) (u:=603105) (v:=435900) (w:=1039005) b4224_4352 b4352_4444 (by decide)
theorem b3968_4444 : Nat.count Nat.Prime 33696153600+2214184 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33696153600) (b:=33724661760) (c:=33749852160) (u:=1175179) (v:=1039005) (w:=2214184) b3968_4224 b4224_4444 (by decide)
theorem b3392_4444 : Nat.count Nat.Prime 33630289920+4930893 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33630289920) (b:=33696153600) (c:=33749852160) (u:=2716709) (v:=2214184) (w:=4930893) b3392_3968 b3968_4444 (by decide)
theorem b2240_4444 : Nat.count Nat.Prime 33499791360+10314509 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33499791360) (b:=33630289920) (c:=33749852160) (u:=5383616) (v:=4930893) (w:=10314509) b2240_3392 b3392_4444 (by decide)
theorem b0_4444 : Nat.count Nat.Prime 33246535680+20764747 ≤ Nat.count Nat.Prime 33749852160 :=
  join_positive_delta (a:=33246535680) (b:=33499791360) (c:=33749852160) (u:=10450238) (v:=10314509) (w:=20764747) b0_2240 b2240_4444 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33246535680=1434292890 := h0
theorem c4444 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33749852160=1455057637 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33499791360=1444743128 :=
  positive_midpoint (a:=33246535680) (b:=33499791360) (c:=33749852160) (lo:=1434292890) (mid:=1444743128) (hi:=1455057637) (u:=10450238) (v:=10314509) b0_2240 b2240_4444 (c0 h0 h1) (c4444 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33376296960=1439647019 :=
  positive_midpoint (a:=33246535680) (b:=33376296960) (c:=33499791360) (lo:=1434292890) (mid:=1439647019) (hi:=1444743128) (u:=5354129) (v:=5096109) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33311047680=1436954398 :=
  positive_midpoint (a:=33246535680) (b:=33311047680) (c:=33376296960) (lo:=1434292890) (mid:=1436954398) (hi:=1439647019) (u:=2661508) (v:=2692621) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33282048000=1435757842 :=
  positive_midpoint (a:=33246535680) (b:=33282048000) (c:=33311047680) (lo:=1434292890) (mid:=1435757842) (hi:=1436954398) (u:=1464952) (v:=1196556) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33267793920=1435169233 :=
  positive_midpoint (a:=33246535680) (b:=33267793920) (c:=33282048000) (lo:=1434292890) (mid:=1435169233) (hi:=1435757842) (u:=876343) (v:=588609) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33260544000=1434870243 :=
  positive_midpoint (a:=33246535680) (b:=33260544000) (c:=33267793920) (lo:=1434292890) (mid:=1434870243) (hi:=1435169233) (u:=577353) (v:=298990) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33253416960=1434576639 :=
  positive_midpoint (a:=33246535680) (b:=33253416960) (c:=33260544000) (lo:=1434292890) (mid:=1434576639) (hi:=1434870243) (u:=283749) (v:=293604) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33275043840=1435468838 :=
  positive_midpoint (a:=33267793920) (b:=33275043840) (c:=33282048000) (lo:=1435169233) (mid:=1435468838) (hi:=1435757842) (u:=299605) (v:=289004) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33296670720=1436361235 :=
  positive_midpoint (a:=33282048000) (b:=33296670720) (c:=33311047680) (lo:=1435757842) (mid:=1436361235) (hi:=1436954398) (u:=603393) (v:=593163) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33289297920=1436057241 :=
  positive_midpoint (a:=33282048000) (b:=33289297920) (c:=33296670720) (lo:=1435757842) (mid:=1436057241) (hi:=1436361235) (u:=299399) (v:=303994) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33303797760=1436655167 :=
  positive_midpoint (a:=33296670720) (b:=33303797760) (c:=33311047680) (lo:=1436361235) (mid:=1436655167) (hi:=1436954398) (u:=293932) (v:=299231) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33347174400=1438445112 :=
  positive_midpoint (a:=33311047680) (b:=33347174400) (c:=33376296960) (lo:=1436954398) (mid:=1438445112) (hi:=1439647019) (u:=1490714) (v:=1201907) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33332797440=1437851501 :=
  positive_midpoint (a:=33311047680) (b:=33332797440) (c:=33347174400) (lo:=1436954398) (mid:=1437851501) (hi:=1438445112) (u:=897103) (v:=593611) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33325424640=1437547514 :=
  positive_midpoint (a:=33311047680) (b:=33325424640) (c:=33332797440) (lo:=1436954398) (mid:=1437547514) (hi:=1437851501) (u:=593116) (v:=303987) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33318118060=1437246122 :=
  positive_midpoint (a:=33311047680) (b:=33318118060) (c:=33325424640) (lo:=1436954398) (mid:=1437246122) (hi:=1437547514) (u:=291724) (v:=301392) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33339924480=1438145836 :=
  positive_midpoint (a:=33332797440) (b:=33339924480) (c:=33347174400) (lo:=1437851501) (mid:=1438145836) (hi:=1438445112) (u:=294335) (v:=299276) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33361920000=1439053530 :=
  positive_midpoint (a:=33347174400) (b:=33361920000) (c:=33376296960) (lo:=1438445112) (mid:=1439053530) (hi:=1439647019) (u:=608418) (v:=593489) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33354670080=1438754324 :=
  positive_midpoint (a:=33347174400) (b:=33354670080) (c:=33361920000) (lo:=1438445112) (mid:=1438754324) (hi:=1439053530) (u:=309212) (v:=299206) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33368924160=1439342371 :=
  positive_midpoint (a:=33361920000) (b:=33368924160) (c:=33376296960) (lo:=1439053530) (mid:=1439342371) (hi:=1439647019) (u:=288841) (v:=304648) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33441572557=1442340840 :=
  positive_midpoint (a:=33376296960) (b:=33441572557) (c:=33499791360) (lo:=1439647019) (mid:=1442340840) (hi:=1444743128) (u:=2693821) (v:=2402288) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33412423680=1441138435 :=
  positive_midpoint (a:=33376296960) (b:=33412423680) (c:=33441572557) (lo:=1439647019) (mid:=1441138435) (hi:=1442340840) (u:=1491416) (v:=1202405) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33398169600=1440549968 :=
  positive_midpoint (a:=33376296960) (b:=33398169600) (c:=33412423680) (lo:=1439647019) (mid:=1440549968) (hi:=1441138435) (u:=902949) (v:=588467) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33391042560=1440255966 :=
  positive_midpoint (a:=33376296960) (b:=33391042560) (c:=33398169600) (lo:=1439647019) (mid:=1440255966) (hi:=1440549968) (u:=608947) (v:=294002) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33383792640=1439956681 :=
  positive_midpoint (a:=33376296960) (b:=33383792640) (c:=33391042560) (lo:=1439647019) (mid:=1439956681) (hi:=1440255966) (u:=309662) (v:=299285) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33405050880=1440834114 :=
  positive_midpoint (a:=33398169600) (b:=33405050880) (c:=33412423680) (lo:=1440549968) (mid:=1440834114) (hi:=1441138435) (u:=284146) (v:=304321) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33427046400=1441742081 :=
  positive_midpoint (a:=33412423680) (b:=33427046400) (c:=33441572557) (lo:=1441138435) (mid:=1441742081) (hi:=1442340840) (u:=603646) (v:=598759) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33419796480=1441442704 :=
  positive_midpoint (a:=33412423680) (b:=33419796480) (c:=33427046400) (lo:=1441138435) (mid:=1441442704) (hi:=1441742081) (u:=304269) (v:=299377) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33434296320=1442040783 :=
  positive_midpoint (a:=33427046400) (b:=33434296320) (c:=33441572557) (lo:=1441742081) (mid:=1442040783) (hi:=1442340840) (u:=298702) (v:=300057) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33470914560=1443552159 :=
  positive_midpoint (a:=33441572557) (b:=33470914560) (c:=33499791360) (lo:=1442340840) (mid:=1443552159) (hi:=1444743128) (u:=1211319) (v:=1190969) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33456341148=1442950356 :=
  positive_midpoint (a:=33441572557) (b:=33456341148) (c:=33470914560) (lo:=1442340840) (mid:=1442950356) (hi:=1443552159) (u:=609516) (v:=601803) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33448796160=1442638979 :=
  positive_midpoint (a:=33441572557) (b:=33448796160) (c:=33456341148) (lo:=1442340840) (mid:=1442638979) (hi:=1442950356) (u:=298139) (v:=311377) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33463664640=1443252790 :=
  positive_midpoint (a:=33456341148) (b:=33463664640) (c:=33470914560) (lo:=1442950356) (mid:=1443252790) (hi:=1443552159) (u:=302434) (v:=299369) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33485168640=1444139956 :=
  positive_midpoint (a:=33470914560) (b:=33485168640) (c:=33499791360) (lo:=1443552159) (mid:=1444139956) (hi:=1444743128) (u:=587797) (v:=603172) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33478164480=1443851241 :=
  positive_midpoint (a:=33470914560) (b:=33478164480) (c:=33485168640) (lo:=1443552159) (mid:=1443851241) (hi:=1444139956) (u:=299082) (v:=288715) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33492172800=1444428557 :=
  positive_midpoint (a:=33485168640) (b:=33492172800) (c:=33499791360) (lo:=1444139956) (mid:=1444428557) (hi:=1444743128) (u:=288601) (v:=314571) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33630289920=1450126744 :=
  positive_midpoint (a:=33499791360) (b:=33630289920) (c:=33749852160) (lo:=1444743128) (mid:=1450126744) (hi:=1455057637) (u:=5383616) (v:=4930893) b2240_3392 b3392_4444 (c2240 h0 h1) (c4444 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33565163520=1447439479 :=
  positive_midpoint (a:=33499791360) (b:=33565163520) (c:=33630289920) (lo:=1444743128) (mid:=1447439479) (hi:=1450126744) (u:=2696351) (v:=2687265) b2240_2816 b2816_3392 (c2240 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33536163840=1446243062 :=
  positive_midpoint (a:=33499791360) (b:=33536163840) (c:=33565163520) (lo:=1444743128) (mid:=1446243062) (hi:=1447439479) (u:=1499934) (v:=1196417) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33521786880=1445650585 :=
  positive_midpoint (a:=33499791360) (b:=33521786880) (c:=33536163840) (lo:=1444743128) (mid:=1445650585) (hi:=1446243062) (u:=907457) (v:=592477) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33514659840=1445356596 :=
  positive_midpoint (a:=33499791360) (b:=33514659840) (c:=33521786880) (lo:=1444743128) (mid:=1445356596) (hi:=1445650585) (u:=613468) (v:=293989) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33507287040=1445052534 :=
  positive_midpoint (a:=33499791360) (b:=33507287040) (c:=33514659840) (lo:=1444743128) (mid:=1445052534) (hi:=1445356596) (u:=309406) (v:=304062) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33529159680=1445954205 :=
  positive_midpoint (a:=33521786880) (b:=33529159680) (c:=33536163840) (lo:=1445650585) (mid:=1445954205) (hi:=1446243062) (u:=303620) (v:=288857) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33550786560=1446846754 :=
  positive_midpoint (a:=33536163840) (b:=33550786560) (c:=33565163520) (lo:=1446243062) (mid:=1446846754) (hi:=1447439479) (u:=603692) (v:=592725) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33543413760=1446542223 :=
  positive_midpoint (a:=33536163840) (b:=33543413760) (c:=33550786560) (lo:=1446243062) (mid:=1446542223) (hi:=1446846754) (u:=299161) (v:=304531) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33558036480=1447146030 :=
  positive_midpoint (a:=33550786560) (b:=33558036480) (c:=33565163520) (lo:=1446846754) (mid:=1447146030) (hi:=1447439479) (u:=299276) (v:=293449) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33601360184=1448933126 :=
  positive_midpoint (a:=33565163520) (b:=33601360184) (c:=33630289920) (lo:=1447439479) (mid:=1448933126) (hi:=1450126744) (u:=1493647) (v:=1193618) b2816_3136 b3136_3392 (c2816 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33587036160=1448342507 :=
  positive_midpoint (a:=33565163520) (b:=33587036160) (c:=33601360184) (lo:=1447439479) (mid:=1448342507) (hi:=1448933126) (u:=903028) (v:=590619) b2816_3008 b3008_3136 (c2816 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33579663360=1448038139 :=
  positive_midpoint (a:=33565163520) (b:=33579663360) (c:=33587036160) (lo:=1447439479) (mid:=1448038139) (hi:=1448342507) (u:=598660) (v:=304368) b2816_2944 b2944_3008 (c2816 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33572413440=1447738531 :=
  positive_midpoint (a:=33565163520) (b:=33572413440) (c:=33579663360) (lo:=1447439479) (mid:=1447738531) (hi:=1448038139) (u:=299052) (v:=299608) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33594286080=1448641236 :=
  positive_midpoint (a:=33587036160) (b:=33594286080) (c:=33601360184) (lo:=1448342507) (mid:=1448641236) (hi:=1448933126) (u:=298729) (v:=291890) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33615912960=1449533744 :=
  positive_midpoint (a:=33601360184) (b:=33615912960) (c:=33630289920) (lo:=1448933126) (mid:=1449533744) (hi:=1450126744) (u:=600618) (v:=593000) b3136_3264 b3264_3392 (c3136 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33608785920=1449239699 :=
  positive_midpoint (a:=33601360184) (b:=33608785920) (c:=33615912960) (lo:=1448933126) (mid:=1449239699) (hi:=1449533744) (u:=306573) (v:=294045) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33623162880=1449832671 :=
  positive_midpoint (a:=33615912960) (b:=33623162880) (c:=33630289920) (lo:=1449533744) (mid:=1449832671) (hi:=1450126744) (u:=298927) (v:=294073) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33696153600=1452843453 :=
  positive_midpoint (a:=33630289920) (b:=33696153600) (c:=33749852160) (lo:=1450126744) (mid:=1452843453) (hi:=1455057637) (u:=2716709) (v:=2214184) b3392_3968 b3968_4444 (c3392 h0 h1) (c4444 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33667276800=1451652375 :=
  positive_midpoint (a:=33630289920) (b:=33667276800) (c:=33696153600) (lo:=1450126744) (mid:=1451652375) (hi:=1452843453) (u:=1525631) (v:=1191078) b3392_3712 b3712_3968 (c3392 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33652654080=1451049303 :=
  positive_midpoint (a:=33630289920) (b:=33652654080) (c:=33667276800) (lo:=1450126744) (mid:=1451049303) (hi:=1451652375) (u:=922559) (v:=603072) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33645158400=1450739640 :=
  positive_midpoint (a:=33630289920) (b:=33645158400) (c:=33652654080) (lo:=1450126744) (mid:=1450739640) (hi:=1451049303) (u:=612896) (v:=309663) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33637908480=1450440740 :=
  positive_midpoint (a:=33630289920) (b:=33637908480) (c:=33645158400) (lo:=1450126744) (mid:=1450440740) (hi:=1450739640) (u:=313996) (v:=298900) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33660026880=1451353021 :=
  positive_midpoint (a:=33652654080) (b:=33660026880) (c:=33667276800) (lo:=1451049303) (mid:=1451353021) (hi:=1451652375) (u:=303718) (v:=299354) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33681530880=1452239719 :=
  positive_midpoint (a:=33667276800) (b:=33681530880) (c:=33696153600) (lo:=1451652375) (mid:=1452239719) (hi:=1452843453) (u:=587344) (v:=603734) b3712_3840 b3840_3968 (c3712 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33674280960=1451941318 :=
  positive_midpoint (a:=33667276800) (b:=33674280960) (c:=33681530880) (lo:=1451652375) (mid:=1451941318) (hi:=1452239719) (u:=288943) (v:=298401) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33689149440=1452554185 :=
  positive_midpoint (a:=33681530880) (b:=33689149440) (c:=33696153600) (lo:=1452239719) (mid:=1452554185) (hi:=1452843453) (u:=314466) (v:=289268) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33724661760=1454018632 :=
  positive_midpoint (a:=33696153600) (b:=33724661760) (c:=33749852160) (lo:=1452843453) (mid:=1454018632) (hi:=1455057637) (u:=1175179) (v:=1039005) b3968_4224 b4224_4444 (c3968 h0 h1) (c4444 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33710161920=1453421517 :=
  positive_midpoint (a:=33696153600) (b:=33710161920) (c:=33724661760) (lo:=1452843453) (mid:=1453421517) (hi:=1454018632) (u:=578064) (v:=597115) b3968_4096 b4096_4224 (c3968 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33703034880=1453127419 :=
  positive_midpoint (a:=33696153600) (b:=33703034880) (c:=33710161920) (lo:=1452843453) (mid:=1453127419) (hi:=1453421517) (u:=283966) (v:=294098) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33717601600=1453727877 :=
  positive_midpoint (a:=33710161920) (b:=33717601600) (c:=33724661760) (lo:=1453421517) (mid:=1453727877) (hi:=1454018632) (u:=306360) (v:=290755) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33739284480=1454621737 :=
  positive_midpoint (a:=33724661760) (b:=33739284480) (c:=33749852160) (lo:=1454018632) (mid:=1454621737) (hi:=1455057637) (u:=603105) (v:=435900) b4224_4352 b4352_4444 (c4224 h0 h1) (c4444 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33731665920=1454307625 :=
  positive_midpoint (a:=33724661760) (b:=33731665920) (c:=33739284480) (lo:=1454018632) (mid:=1454307625) (hi:=1454621737) (u:=288993) (v:=314112) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 33246535680=1434292890) (h1 : Nat.count Nat.Prime 33749852160=1455057637) : Nat.count Nat.Prime 33746534400=1454920678 :=
  positive_midpoint (a:=33739284480) (b:=33746534400) (c:=33749852160) (lo:=1454621737) (mid:=1454920678) (hi:=1455057637) (u:=298941) (v:=136959) b4352_4416 b4416_4444 (c4352 h0 h1) (c4444 h0 h1) (by decide) (by decide)
end ConfirmedCensus33246535680To33749852160
