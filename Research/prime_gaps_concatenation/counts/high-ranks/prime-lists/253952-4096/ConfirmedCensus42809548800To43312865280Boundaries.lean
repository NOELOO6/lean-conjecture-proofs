module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Bounds0
import ConfirmedCensus42809548800To43312865280Bounds1
import ConfirmedCensus42809548800To43312865280Bounds10
import ConfirmedCensus42809548800To43312865280Bounds11
import ConfirmedCensus42809548800To43312865280Bounds12
import ConfirmedCensus42809548800To43312865280Bounds13
import ConfirmedCensus42809548800To43312865280Bounds14
import ConfirmedCensus42809548800To43312865280Bounds15
import ConfirmedCensus42809548800To43312865280Bounds16
import ConfirmedCensus42809548800To43312865280Bounds17
import ConfirmedCensus42809548800To43312865280Bounds18
import ConfirmedCensus42809548800To43312865280Bounds19
import ConfirmedCensus42809548800To43312865280Bounds2
import ConfirmedCensus42809548800To43312865280Bounds20
import ConfirmedCensus42809548800To43312865280Bounds21
import ConfirmedCensus42809548800To43312865280Bounds22
import ConfirmedCensus42809548800To43312865280Bounds23
import ConfirmedCensus42809548800To43312865280Bounds24
import ConfirmedCensus42809548800To43312865280Bounds25
import ConfirmedCensus42809548800To43312865280Bounds26
import ConfirmedCensus42809548800To43312865280Bounds27
import ConfirmedCensus42809548800To43312865280Bounds28
import ConfirmedCensus42809548800To43312865280Bounds29
import ConfirmedCensus42809548800To43312865280Bounds3
import ConfirmedCensus42809548800To43312865280Bounds30
import ConfirmedCensus42809548800To43312865280Bounds31
import ConfirmedCensus42809548800To43312865280Bounds32
import ConfirmedCensus42809548800To43312865280Bounds33
import ConfirmedCensus42809548800To43312865280Bounds34
import ConfirmedCensus42809548800To43312865280Bounds35
import ConfirmedCensus42809548800To43312865280Bounds36
import ConfirmedCensus42809548800To43312865280Bounds37
import ConfirmedCensus42809548800To43312865280Bounds38
import ConfirmedCensus42809548800To43312865280Bounds39
import ConfirmedCensus42809548800To43312865280Bounds4
import ConfirmedCensus42809548800To43312865280Bounds40
import ConfirmedCensus42809548800To43312865280Bounds41
import ConfirmedCensus42809548800To43312865280Bounds42
import ConfirmedCensus42809548800To43312865280Bounds43
import ConfirmedCensus42809548800To43312865280Bounds44
import ConfirmedCensus42809548800To43312865280Bounds45
import ConfirmedCensus42809548800To43312865280Bounds46
import ConfirmedCensus42809548800To43312865280Bounds47
import ConfirmedCensus42809548800To43312865280Bounds48
import ConfirmedCensus42809548800To43312865280Bounds49
import ConfirmedCensus42809548800To43312865280Bounds5
import ConfirmedCensus42809548800To43312865280Bounds50
import ConfirmedCensus42809548800To43312865280Bounds51
import ConfirmedCensus42809548800To43312865280Bounds52
import ConfirmedCensus42809548800To43312865280Bounds53
import ConfirmedCensus42809548800To43312865280Bounds54
import ConfirmedCensus42809548800To43312865280Bounds55
import ConfirmedCensus42809548800To43312865280Bounds56
import ConfirmedCensus42809548800To43312865280Bounds57
import ConfirmedCensus42809548800To43312865280Bounds58
import ConfirmedCensus42809548800To43312865280Bounds59
import ConfirmedCensus42809548800To43312865280Bounds6
import ConfirmedCensus42809548800To43312865280Bounds60
import ConfirmedCensus42809548800To43312865280Bounds61
import ConfirmedCensus42809548800To43312865280Bounds62
import ConfirmedCensus42809548800To43312865280Bounds63
import ConfirmedCensus42809548800To43312865280Bounds64
import ConfirmedCensus42809548800To43312865280Bounds65
import ConfirmedCensus42809548800To43312865280Bounds66
import ConfirmedCensus42809548800To43312865280Bounds67
import ConfirmedCensus42809548800To43312865280Bounds7
import ConfirmedCensus42809548800To43312865280Bounds8
import ConfirmedCensus42809548800To43312865280Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem b0_128 : Nat.count Nat.Prime 42809548800+622185 ≤ Nat.count Nat.Prime 42824785920 :=
  join_positive_delta (a:=42809548800) (b:=42817167360) (c:=42824785920) (u:=310810) (v:=311375) (w:=622185) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 42809548800+928064 ≤ Nat.count Nat.Prime 42832281600 :=
  join_positive_delta (a:=42809548800) (b:=42824785920) (c:=42832281600) (u:=622185) (v:=305879) (w:=928064) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 42832281600+617839 ≤ Nat.count Nat.Prime 42847395840 :=
  join_positive_delta (a:=42832281600) (b:=42840023040) (c:=42847395840) (u:=316895) (v:=300944) (w:=617839) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 42809548800+1545903 ≤ Nat.count Nat.Prime 42847395840 :=
  join_positive_delta (a:=42809548800) (b:=42832281600) (c:=42847395840) (u:=928064) (v:=617839) (w:=1545903) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 42847395840+602340 ≤ Nat.count Nat.Prime 42862141440 :=
  join_positive_delta (a:=42847395840) (b:=42854768640) (c:=42862141440) (u:=301365) (v:=300975) (w:=602340) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 42862141440+607804 ≤ Nat.count Nat.Prime 42877009920 :=
  join_positive_delta (a:=42862141440) (b:=42869514240) (c:=42877009920) (u:=301204) (v:=306600) (w:=607804) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 42847395840+1210144 ≤ Nat.count Nat.Prime 42877009920 :=
  join_positive_delta (a:=42847395840) (b:=42862141440) (c:=42877009920) (u:=602340) (v:=607804) (w:=1210144) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 42809548800+2756047 ≤ Nat.count Nat.Prime 42877009920 :=
  join_positive_delta (a:=42809548800) (b:=42847395840) (c:=42877009920) (u:=1545903) (v:=1210144) (w:=2756047) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 42877009920+612285 ≤ Nat.count Nat.Prime 42892001280 :=
  join_positive_delta (a:=42877009920) (b:=42884628480) (c:=42892001280) (u:=311302) (v:=300983) (w:=612285) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 42892001280+607616 ≤ Nat.count Nat.Prime 42906869760 :=
  join_positive_delta (a:=42892001280) (b:=42899374080) (c:=42906869760) (u:=301500) (v:=306116) (w:=607616) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 42877009920+1219901 ≤ Nat.count Nat.Prime 42906869760 :=
  join_positive_delta (a:=42877009920) (b:=42892001280) (c:=42906869760) (u:=612285) (v:=607616) (w:=1219901) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 42906869760+632021 ≤ Nat.count Nat.Prime 42922352640 :=
  join_positive_delta (a:=42906869760) (b:=42914611200) (c:=42922352640) (u:=316250) (v:=315771) (w:=632021) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 42922352640+612509 ≤ Nat.count Nat.Prime 42937344000 :=
  join_positive_delta (a:=42922352640) (b:=42929971200) (c:=42937344000) (u:=311555) (v:=300954) (w:=612509) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 42906869760+1244530 ≤ Nat.count Nat.Prime 42937344000 :=
  join_positive_delta (a:=42906869760) (b:=42922352640) (c:=42937344000) (u:=632021) (v:=612509) (w:=1244530) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 42877009920+2464431 ≤ Nat.count Nat.Prime 42937344000 :=
  join_positive_delta (a:=42877009920) (b:=42906869760) (c:=42937344000) (u:=1219901) (v:=1244530) (w:=2464431) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 42809548800+5220478 ≤ Nat.count Nat.Prime 42937344000 :=
  join_positive_delta (a:=42809548800) (b:=42877009920) (c:=42937344000) (u:=2756047) (v:=2464431) (w:=5220478) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 42937344000+602039 ≤ Nat.count Nat.Prime 42952089600 :=
  join_positive_delta (a:=42937344000) (b:=42944716800) (c:=42952089600) (u:=300461) (v:=301578) (w:=602039) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 42937344000+908105 ≤ Nat.count Nat.Prime 42959585280 :=
  join_positive_delta (a:=42937344000) (b:=42952089600) (c:=42959585280) (u:=602039) (v:=306066) (w:=908105) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 42959585280+611310 ≤ Nat.count Nat.Prime 42974576640 :=
  join_positive_delta (a:=42959585280) (b:=42967080960) (c:=42974576640) (u:=305614) (v:=305696) (w:=611310) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 42937344000+1519415 ≤ Nat.count Nat.Prime 42974576640 :=
  join_positive_delta (a:=42937344000) (b:=42959585280) (c:=42974576640) (u:=908105) (v:=611310) (w:=1519415) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 42974576640+611643 ≤ Nat.count Nat.Prime 42989568000 :=
  join_positive_delta (a:=42974576640) (b:=42982072320) (c:=42989568000) (u:=305668) (v:=305975) (w:=611643) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 42989568000+612502 ≤ Nat.count Nat.Prime 43004559360 :=
  join_positive_delta (a:=42989568000) (b:=42997063680) (c:=43004559360) (u:=305862) (v:=306640) (w:=612502) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 42974576640+1224145 ≤ Nat.count Nat.Prime 43004559360 :=
  join_positive_delta (a:=42974576640) (b:=42989568000) (c:=43004559360) (u:=611643) (v:=612502) (w:=1224145) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 42937344000+2743560 ≤ Nat.count Nat.Prime 43004559360 :=
  join_positive_delta (a:=42937344000) (b:=42974576640) (c:=43004559360) (u:=1519415) (v:=1224145) (w:=2743560) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 43004559360+612590 ≤ Nat.count Nat.Prime 43019550720 :=
  join_positive_delta (a:=43004559360) (b:=43012055040) (c:=43019550720) (u:=306229) (v:=306361) (w:=612590) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 43019550720+601966 ≤ Nat.count Nat.Prime 43034296320 :=
  join_positive_delta (a:=43019550720) (b:=43026923520) (c:=43034296320) (u:=301016) (v:=300950) (w:=601966) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 43004559360+1214556 ≤ Nat.count Nat.Prime 43034296320 :=
  join_positive_delta (a:=43004559360) (b:=43019550720) (c:=43034296320) (u:=612590) (v:=601966) (w:=1214556) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 43034296320+612570 ≤ Nat.count Nat.Prime 43049287680 :=
  join_positive_delta (a:=43034296320) (b:=43041669120) (c:=43049287680) (u:=301164) (v:=311406) (w:=612570) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 43049287680+632236 ≤ Nat.count Nat.Prime 43064770560 :=
  join_positive_delta (a:=43049287680) (b:=43057029120) (c:=43064770560) (u:=315907) (v:=316329) (w:=632236) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 43034296320+1244806 ≤ Nat.count Nat.Prime 43064770560 :=
  join_positive_delta (a:=43034296320) (b:=43049287680) (c:=43064770560) (u:=612570) (v:=632236) (w:=1244806) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 43004559360+2459362 ≤ Nat.count Nat.Prime 43064770560 :=
  join_positive_delta (a:=43004559360) (b:=43034296320) (c:=43064770560) (u:=1214556) (v:=1244806) (w:=2459362) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 42937344000+5202922 ≤ Nat.count Nat.Prime 43064770560 :=
  join_positive_delta (a:=42937344000) (b:=43004559360) (c:=43064770560) (u:=2743560) (v:=2459362) (w:=5202922) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 42809548800+10423400 ≤ Nat.count Nat.Prime 43064770560 :=
  join_positive_delta (a:=42809548800) (b:=42937344000) (c:=43064770560) (u:=5220478) (v:=5202922) (w:=10423400) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 43064770560+612421 ≤ Nat.count Nat.Prime 43079761920 :=
  join_positive_delta (a:=43064770560) (b:=43072143360) (c:=43079761920) (u:=301378) (v:=311043) (w:=612421) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 43064770560+913340 ≤ Nat.count Nat.Prime 43087134720 :=
  join_positive_delta (a:=43064770560) (b:=43079761920) (c:=43087134720) (u:=612421) (v:=300919) (w:=913340) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 43087134720+612746 ≤ Nat.count Nat.Prime 43102126080 :=
  join_positive_delta (a:=43087134720) (b:=43094384640) (c:=43102126080) (u:=296241) (v:=316505) (w:=612746) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 43064770560+1526086 ≤ Nat.count Nat.Prime 43102126080 :=
  join_positive_delta (a:=43064770560) (b:=43087134720) (c:=43102126080) (u:=913340) (v:=612746) (w:=1526086) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 43102126080+611442 ≤ Nat.count Nat.Prime 43117117440 :=
  join_positive_delta (a:=43102126080) (b:=43109621760) (c:=43117117440) (u:=305586) (v:=305856) (w:=611442) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 43117117440+607156 ≤ Nat.count Nat.Prime 43131985920 :=
  join_positive_delta (a:=43117117440) (b:=43124490240) (c:=43131985920) (u:=301109) (v:=306047) (w:=607156) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 43102126080+1218598 ≤ Nat.count Nat.Prime 43131985920 :=
  join_positive_delta (a:=43102126080) (b:=43117117440) (c:=43131985920) (u:=611442) (v:=607156) (w:=1218598) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 43064770560+2744684 ≤ Nat.count Nat.Prime 43131985920 :=
  join_positive_delta (a:=43064770560) (b:=43102126080) (c:=43131985920) (u:=1526086) (v:=1218598) (w:=2744684) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 43131985920+601969 ≤ Nat.count Nat.Prime 43146731520 :=
  join_positive_delta (a:=43131985920) (b:=43139112960) (c:=43146731520) (u:=291122) (v:=310847) (w:=601969) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 43146731520+627445 ≤ Nat.count Nat.Prime 43162091520 :=
  join_positive_delta (a:=43146731520) (b:=43154595840) (c:=43162091520) (u:=321190) (v:=306255) (w:=627445) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 43131985920+1229414 ≤ Nat.count Nat.Prime 43162091520 :=
  join_positive_delta (a:=43131985920) (b:=43146731520) (c:=43162091520) (u:=601969) (v:=627445) (w:=1229414) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 43162091520+607010 ≤ Nat.count Nat.Prime 43176960000 :=
  join_positive_delta (a:=43162091520) (b:=43169710080) (c:=43176960000) (u:=311020) (v:=295990) (w:=607010) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 43176960000+597645 ≤ Nat.count Nat.Prime 43191582720 :=
  join_positive_delta (a:=43176960000) (b:=43184455680) (c:=43191582720) (u:=306389) (v:=291256) (w:=597645) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 43162091520+1204655 ≤ Nat.count Nat.Prime 43191582720 :=
  join_positive_delta (a:=43162091520) (b:=43176960000) (c:=43191582720) (u:=607010) (v:=597645) (w:=1204655) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 43131985920+2434069 ≤ Nat.count Nat.Prime 43191582720 :=
  join_positive_delta (a:=43131985920) (b:=43162091520) (c:=43191582720) (u:=1229414) (v:=1204655) (w:=2434069) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 43064770560+5178753 ≤ Nat.count Nat.Prime 43191582720 :=
  join_positive_delta (a:=43064770560) (b:=43131985920) (c:=43191582720) (u:=2744684) (v:=2434069) (w:=5178753) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 43191582720+611648 ≤ Nat.count Nat.Prime 43206574080 :=
  join_positive_delta (a:=43191582720) (b:=43199201280) (c:=43206574080) (u:=310122) (v:=301526) (w:=611648) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 43191582720+907918 ≤ Nat.count Nat.Prime 43213824000 :=
  join_positive_delta (a:=43191582720) (b:=43206574080) (c:=43213824000) (u:=611648) (v:=296270) (w:=907918) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 43213824000+611352 ≤ Nat.count Nat.Prime 43228815360 :=
  join_positive_delta (a:=43213824000) (b:=43221442560) (c:=43228815360) (u:=310296) (v:=301056) (w:=611352) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 43191582720+1519270 ≤ Nat.count Nat.Prime 43228815360 :=
  join_positive_delta (a:=43191582720) (b:=43213824000) (c:=43228815360) (u:=907918) (v:=611352) (w:=1519270) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 43228815360+601761 ≤ Nat.count Nat.Prime 43243560960 :=
  join_positive_delta (a:=43228815360) (b:=43236065280) (c:=43243560960) (u:=296240) (v:=305521) (w:=601761) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 43243560960+622549 ≤ Nat.count Nat.Prime 43258798080 :=
  join_positive_delta (a:=43243560960) (b:=43251179520) (c:=43258798080) (u:=311188) (v:=311361) (w:=622549) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 43228815360+1224310 ≤ Nat.count Nat.Prime 43258798080 :=
  join_positive_delta (a:=43228815360) (b:=43243560960) (c:=43258798080) (u:=601761) (v:=622549) (w:=1224310) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 43191582720+2743580 ≤ Nat.count Nat.Prime 43258798080 :=
  join_positive_delta (a:=43191582720) (b:=43228815360) (c:=43258798080) (u:=1519270) (v:=1224310) (w:=2743580) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 43258798080+626995 ≤ Nat.count Nat.Prime 43274158080 :=
  join_positive_delta (a:=43258798080) (b:=43266539520) (c:=43274158080) (u:=316004) (v:=310991) (w:=626995) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 43274158080+608011 ≤ Nat.count Nat.Prime 43289026560 :=
  join_positive_delta (a:=43274158080) (b:=43281653760) (c:=43289026560) (u:=306665) (v:=301346) (w:=608011) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 43258798080+1235006 ≤ Nat.count Nat.Prime 43289026560 :=
  join_positive_delta (a:=43258798080) (b:=43274158080) (c:=43289026560) (u:=626995) (v:=608011) (w:=1235006) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 43289026560+596817 ≤ Nat.count Nat.Prime 43303649280 :=
  join_positive_delta (a:=43289026560) (b:=43296399360) (c:=43303649280) (u:=300671) (v:=296146) (w:=596817) b4096_4160 b4160_4224 (by decide)
theorem b4224_4300 : Nat.count Nat.Prime 43303649280+376352 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43303649280) (b:=43311390720) (c:=43312865280) (u:=316215) (v:=60137) (w:=376352) b4224_4288 b4288_4300 (by decide)
theorem b4096_4300 : Nat.count Nat.Prime 43289026560+973169 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43289026560) (b:=43303649280) (c:=43312865280) (u:=596817) (v:=376352) (w:=973169) b4096_4224 b4224_4300 (by decide)
theorem b3840_4300 : Nat.count Nat.Prime 43258798080+2208175 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43258798080) (b:=43289026560) (c:=43312865280) (u:=1235006) (v:=973169) (w:=2208175) b3840_4096 b4096_4300 (by decide)
theorem b3264_4300 : Nat.count Nat.Prime 43191582720+4951755 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43191582720) (b:=43258798080) (c:=43312865280) (u:=2743580) (v:=2208175) (w:=4951755) b3264_3840 b3840_4300 (by decide)
theorem b2176_4300 : Nat.count Nat.Prime 43064770560+10130508 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=43064770560) (b:=43191582720) (c:=43312865280) (u:=5178753) (v:=4951755) (w:=10130508) b2176_3264 b3264_4300 (by decide)
theorem b0_4300 : Nat.count Nat.Prime 42809548800+20553908 ≤ Nat.count Nat.Prime 43312865280 :=
  join_positive_delta (a:=42809548800) (b:=43064770560) (c:=43312865280) (u:=10423400) (v:=10130508) (w:=20553908) b0_2176 b2176_4300 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42809548800=1826880540 := h0
theorem c4300 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43312865280=1847434448 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43064770560=1837303940 :=
  positive_midpoint (a:=42809548800) (b:=43064770560) (c:=43312865280) (lo:=1826880540) (mid:=1837303940) (hi:=1847434448) (u:=10423400) (v:=10130508) b0_2176 b2176_4300 (c0 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42937344000=1832101018 :=
  positive_midpoint (a:=42809548800) (b:=42937344000) (c:=43064770560) (lo:=1826880540) (mid:=1832101018) (hi:=1837303940) (u:=5220478) (v:=5202922) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42877009920=1829636587 :=
  positive_midpoint (a:=42809548800) (b:=42877009920) (c:=42937344000) (lo:=1826880540) (mid:=1829636587) (hi:=1832101018) (u:=2756047) (v:=2464431) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42847395840=1828426443 :=
  positive_midpoint (a:=42809548800) (b:=42847395840) (c:=42877009920) (lo:=1826880540) (mid:=1828426443) (hi:=1829636587) (u:=1545903) (v:=1210144) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832281600=1827808604 :=
  positive_midpoint (a:=42809548800) (b:=42832281600) (c:=42847395840) (lo:=1826880540) (mid:=1827808604) (hi:=1828426443) (u:=928064) (v:=617839) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42824785920=1827502725 :=
  positive_midpoint (a:=42809548800) (b:=42824785920) (c:=42832281600) (lo:=1826880540) (mid:=1827502725) (hi:=1827808604) (u:=622185) (v:=305879) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42817167360=1827191350 :=
  positive_midpoint (a:=42809548800) (b:=42817167360) (c:=42824785920) (lo:=1826880540) (mid:=1827191350) (hi:=1827502725) (u:=310810) (v:=311375) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42840023040=1828125499 :=
  positive_midpoint (a:=42832281600) (b:=42840023040) (c:=42847395840) (lo:=1827808604) (mid:=1828125499) (hi:=1828426443) (u:=316895) (v:=300944) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862141440=1829028783 :=
  positive_midpoint (a:=42847395840) (b:=42862141440) (c:=42877009920) (lo:=1828426443) (mid:=1829028783) (hi:=1829636587) (u:=602340) (v:=607804) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42854768640=1828727808 :=
  positive_midpoint (a:=42847395840) (b:=42854768640) (c:=42862141440) (lo:=1828426443) (mid:=1828727808) (hi:=1829028783) (u:=301365) (v:=300975) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42869514240=1829329987 :=
  positive_midpoint (a:=42862141440) (b:=42869514240) (c:=42877009920) (lo:=1829028783) (mid:=1829329987) (hi:=1829636587) (u:=301204) (v:=306600) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42906869760=1830856488 :=
  positive_midpoint (a:=42877009920) (b:=42906869760) (c:=42937344000) (lo:=1829636587) (mid:=1830856488) (hi:=1832101018) (u:=1219901) (v:=1244530) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42892001280=1830248872 :=
  positive_midpoint (a:=42877009920) (b:=42892001280) (c:=42906869760) (lo:=1829636587) (mid:=1830248872) (hi:=1830856488) (u:=612285) (v:=607616) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42884628480=1829947889 :=
  positive_midpoint (a:=42877009920) (b:=42884628480) (c:=42892001280) (lo:=1829636587) (mid:=1829947889) (hi:=1830248872) (u:=311302) (v:=300983) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42899374080=1830550372 :=
  positive_midpoint (a:=42892001280) (b:=42899374080) (c:=42906869760) (lo:=1830248872) (mid:=1830550372) (hi:=1830856488) (u:=301500) (v:=306116) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42922352640=1831488509 :=
  positive_midpoint (a:=42906869760) (b:=42922352640) (c:=42937344000) (lo:=1830856488) (mid:=1831488509) (hi:=1832101018) (u:=632021) (v:=612509) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42914611200=1831172738 :=
  positive_midpoint (a:=42906869760) (b:=42914611200) (c:=42922352640) (lo:=1830856488) (mid:=1831172738) (hi:=1831488509) (u:=316250) (v:=315771) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42929971200=1831800064 :=
  positive_midpoint (a:=42922352640) (b:=42929971200) (c:=42937344000) (lo:=1831488509) (mid:=1831800064) (hi:=1832101018) (u:=311555) (v:=300954) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43004559360=1834844578 :=
  positive_midpoint (a:=42937344000) (b:=43004559360) (c:=43064770560) (lo:=1832101018) (mid:=1834844578) (hi:=1837303940) (u:=2743560) (v:=2459362) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42974576640=1833620433 :=
  positive_midpoint (a:=42937344000) (b:=42974576640) (c:=43004559360) (lo:=1832101018) (mid:=1833620433) (hi:=1834844578) (u:=1519415) (v:=1224145) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42959585280=1833009123 :=
  positive_midpoint (a:=42937344000) (b:=42959585280) (c:=42974576640) (lo:=1832101018) (mid:=1833009123) (hi:=1833620433) (u:=908105) (v:=611310) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42952089600=1832703057 :=
  positive_midpoint (a:=42937344000) (b:=42952089600) (c:=42959585280) (lo:=1832101018) (mid:=1832703057) (hi:=1833009123) (u:=602039) (v:=306066) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42944716800=1832401479 :=
  positive_midpoint (a:=42937344000) (b:=42944716800) (c:=42952089600) (lo:=1832101018) (mid:=1832401479) (hi:=1832703057) (u:=300461) (v:=301578) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42967080960=1833314737 :=
  positive_midpoint (a:=42959585280) (b:=42967080960) (c:=42974576640) (lo:=1833009123) (mid:=1833314737) (hi:=1833620433) (u:=305614) (v:=305696) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42989568000=1834232076 :=
  positive_midpoint (a:=42974576640) (b:=42989568000) (c:=43004559360) (lo:=1833620433) (mid:=1834232076) (hi:=1834844578) (u:=611643) (v:=612502) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42982072320=1833926101 :=
  positive_midpoint (a:=42974576640) (b:=42982072320) (c:=42989568000) (lo:=1833620433) (mid:=1833926101) (hi:=1834232076) (u:=305668) (v:=305975) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42997063680=1834537938 :=
  positive_midpoint (a:=42989568000) (b:=42997063680) (c:=43004559360) (lo:=1834232076) (mid:=1834537938) (hi:=1834844578) (u:=305862) (v:=306640) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43034296320=1836059134 :=
  positive_midpoint (a:=43004559360) (b:=43034296320) (c:=43064770560) (lo:=1834844578) (mid:=1836059134) (hi:=1837303940) (u:=1214556) (v:=1244806) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43019550720=1835457168 :=
  positive_midpoint (a:=43004559360) (b:=43019550720) (c:=43034296320) (lo:=1834844578) (mid:=1835457168) (hi:=1836059134) (u:=612590) (v:=601966) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43012055040=1835150807 :=
  positive_midpoint (a:=43004559360) (b:=43012055040) (c:=43019550720) (lo:=1834844578) (mid:=1835150807) (hi:=1835457168) (u:=306229) (v:=306361) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43026923520=1835758184 :=
  positive_midpoint (a:=43019550720) (b:=43026923520) (c:=43034296320) (lo:=1835457168) (mid:=1835758184) (hi:=1836059134) (u:=301016) (v:=300950) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43049287680=1836671704 :=
  positive_midpoint (a:=43034296320) (b:=43049287680) (c:=43064770560) (lo:=1836059134) (mid:=1836671704) (hi:=1837303940) (u:=612570) (v:=632236) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43041669120=1836360298 :=
  positive_midpoint (a:=43034296320) (b:=43041669120) (c:=43049287680) (lo:=1836059134) (mid:=1836360298) (hi:=1836671704) (u:=301164) (v:=311406) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43057029120=1836987611 :=
  positive_midpoint (a:=43049287680) (b:=43057029120) (c:=43064770560) (lo:=1836671704) (mid:=1836987611) (hi:=1837303940) (u:=315907) (v:=316329) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43191582720=1842482693 :=
  positive_midpoint (a:=43064770560) (b:=43191582720) (c:=43312865280) (lo:=1837303940) (mid:=1842482693) (hi:=1847434448) (u:=5178753) (v:=4951755) b2176_3264 b3264_4300 (c2176 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43131985920=1840048624 :=
  positive_midpoint (a:=43064770560) (b:=43131985920) (c:=43191582720) (lo:=1837303940) (mid:=1840048624) (hi:=1842482693) (u:=2744684) (v:=2434069) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43102126080=1838830026 :=
  positive_midpoint (a:=43064770560) (b:=43102126080) (c:=43131985920) (lo:=1837303940) (mid:=1838830026) (hi:=1840048624) (u:=1526086) (v:=1218598) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43087134720=1838217280 :=
  positive_midpoint (a:=43064770560) (b:=43087134720) (c:=43102126080) (lo:=1837303940) (mid:=1838217280) (hi:=1838830026) (u:=913340) (v:=612746) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43079761920=1837916361 :=
  positive_midpoint (a:=43064770560) (b:=43079761920) (c:=43087134720) (lo:=1837303940) (mid:=1837916361) (hi:=1838217280) (u:=612421) (v:=300919) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43072143360=1837605318 :=
  positive_midpoint (a:=43064770560) (b:=43072143360) (c:=43079761920) (lo:=1837303940) (mid:=1837605318) (hi:=1837916361) (u:=301378) (v:=311043) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43094384640=1838513521 :=
  positive_midpoint (a:=43087134720) (b:=43094384640) (c:=43102126080) (lo:=1838217280) (mid:=1838513521) (hi:=1838830026) (u:=296241) (v:=316505) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43117117440=1839441468 :=
  positive_midpoint (a:=43102126080) (b:=43117117440) (c:=43131985920) (lo:=1838830026) (mid:=1839441468) (hi:=1840048624) (u:=611442) (v:=607156) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43109621760=1839135612 :=
  positive_midpoint (a:=43102126080) (b:=43109621760) (c:=43117117440) (lo:=1838830026) (mid:=1839135612) (hi:=1839441468) (u:=305586) (v:=305856) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43124490240=1839742577 :=
  positive_midpoint (a:=43117117440) (b:=43124490240) (c:=43131985920) (lo:=1839441468) (mid:=1839742577) (hi:=1840048624) (u:=301109) (v:=306047) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43162091520=1841278038 :=
  positive_midpoint (a:=43131985920) (b:=43162091520) (c:=43191582720) (lo:=1840048624) (mid:=1841278038) (hi:=1842482693) (u:=1229414) (v:=1204655) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43146731520=1840650593 :=
  positive_midpoint (a:=43131985920) (b:=43146731520) (c:=43162091520) (lo:=1840048624) (mid:=1840650593) (hi:=1841278038) (u:=601969) (v:=627445) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43139112960=1840339746 :=
  positive_midpoint (a:=43131985920) (b:=43139112960) (c:=43146731520) (lo:=1840048624) (mid:=1840339746) (hi:=1840650593) (u:=291122) (v:=310847) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43154595840=1840971783 :=
  positive_midpoint (a:=43146731520) (b:=43154595840) (c:=43162091520) (lo:=1840650593) (mid:=1840971783) (hi:=1841278038) (u:=321190) (v:=306255) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43176960000=1841885048 :=
  positive_midpoint (a:=43162091520) (b:=43176960000) (c:=43191582720) (lo:=1841278038) (mid:=1841885048) (hi:=1842482693) (u:=607010) (v:=597645) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43169710080=1841589058 :=
  positive_midpoint (a:=43162091520) (b:=43169710080) (c:=43176960000) (lo:=1841278038) (mid:=1841589058) (hi:=1841885048) (u:=311020) (v:=295990) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43184455680=1842191437 :=
  positive_midpoint (a:=43176960000) (b:=43184455680) (c:=43191582720) (lo:=1841885048) (mid:=1842191437) (hi:=1842482693) (u:=306389) (v:=291256) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43258798080=1845226273 :=
  positive_midpoint (a:=43191582720) (b:=43258798080) (c:=43312865280) (lo:=1842482693) (mid:=1845226273) (hi:=1847434448) (u:=2743580) (v:=2208175) b3264_3840 b3840_4300 (c3264 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43228815360=1844001963 :=
  positive_midpoint (a:=43191582720) (b:=43228815360) (c:=43258798080) (lo:=1842482693) (mid:=1844001963) (hi:=1845226273) (u:=1519270) (v:=1224310) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43213824000=1843390611 :=
  positive_midpoint (a:=43191582720) (b:=43213824000) (c:=43228815360) (lo:=1842482693) (mid:=1843390611) (hi:=1844001963) (u:=907918) (v:=611352) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43206574080=1843094341 :=
  positive_midpoint (a:=43191582720) (b:=43206574080) (c:=43213824000) (lo:=1842482693) (mid:=1843094341) (hi:=1843390611) (u:=611648) (v:=296270) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43199201280=1842792815 :=
  positive_midpoint (a:=43191582720) (b:=43199201280) (c:=43206574080) (lo:=1842482693) (mid:=1842792815) (hi:=1843094341) (u:=310122) (v:=301526) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43221442560=1843700907 :=
  positive_midpoint (a:=43213824000) (b:=43221442560) (c:=43228815360) (lo:=1843390611) (mid:=1843700907) (hi:=1844001963) (u:=310296) (v:=301056) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43243560960=1844603724 :=
  positive_midpoint (a:=43228815360) (b:=43243560960) (c:=43258798080) (lo:=1844001963) (mid:=1844603724) (hi:=1845226273) (u:=601761) (v:=622549) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43236065280=1844298203 :=
  positive_midpoint (a:=43228815360) (b:=43236065280) (c:=43243560960) (lo:=1844001963) (mid:=1844298203) (hi:=1844603724) (u:=296240) (v:=305521) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43251179520=1844914912 :=
  positive_midpoint (a:=43243560960) (b:=43251179520) (c:=43258798080) (lo:=1844603724) (mid:=1844914912) (hi:=1845226273) (u:=311188) (v:=311361) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43289026560=1846461279 :=
  positive_midpoint (a:=43258798080) (b:=43289026560) (c:=43312865280) (lo:=1845226273) (mid:=1846461279) (hi:=1847434448) (u:=1235006) (v:=973169) b3840_4096 b4096_4300 (c3840 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43274158080=1845853268 :=
  positive_midpoint (a:=43258798080) (b:=43274158080) (c:=43289026560) (lo:=1845226273) (mid:=1845853268) (hi:=1846461279) (u:=626995) (v:=608011) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43266539520=1845542277 :=
  positive_midpoint (a:=43258798080) (b:=43266539520) (c:=43274158080) (lo:=1845226273) (mid:=1845542277) (hi:=1845853268) (u:=316004) (v:=310991) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43281653760=1846159933 :=
  positive_midpoint (a:=43274158080) (b:=43281653760) (c:=43289026560) (lo:=1845853268) (mid:=1846159933) (hi:=1846461279) (u:=306665) (v:=301346) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43303649280=1847058096 :=
  positive_midpoint (a:=43289026560) (b:=43303649280) (c:=43312865280) (lo:=1846461279) (mid:=1847058096) (hi:=1847434448) (u:=596817) (v:=376352) b4096_4224 b4224_4300 (c4096 h0 h1) (c4300 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43296399360=1846761950 :=
  positive_midpoint (a:=43289026560) (b:=43296399360) (c:=43303649280) (lo:=1846461279) (mid:=1846761950) (hi:=1847058096) (u:=300671) (v:=296146) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 43311390720=1847374311 :=
  positive_midpoint (a:=43303649280) (b:=43311390720) (c:=43312865280) (lo:=1847058096) (mid:=1847374311) (hi:=1847434448) (u:=316215) (v:=60137) b4224_4288 b4288_4300 (c4224 h0 h1) (c4300 h0 h1) (by decide) (by decide)
end ConfirmedCensus42809548800To43312865280
