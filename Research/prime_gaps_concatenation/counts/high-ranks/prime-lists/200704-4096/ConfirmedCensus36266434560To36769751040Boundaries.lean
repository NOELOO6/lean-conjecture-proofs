module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36266434560To36769751040Bounds0
import ConfirmedCensus36266434560To36769751040Bounds1
import ConfirmedCensus36266434560To36769751040Bounds10
import ConfirmedCensus36266434560To36769751040Bounds11
import ConfirmedCensus36266434560To36769751040Bounds12
import ConfirmedCensus36266434560To36769751040Bounds13
import ConfirmedCensus36266434560To36769751040Bounds14
import ConfirmedCensus36266434560To36769751040Bounds15
import ConfirmedCensus36266434560To36769751040Bounds16
import ConfirmedCensus36266434560To36769751040Bounds17
import ConfirmedCensus36266434560To36769751040Bounds18
import ConfirmedCensus36266434560To36769751040Bounds19
import ConfirmedCensus36266434560To36769751040Bounds2
import ConfirmedCensus36266434560To36769751040Bounds20
import ConfirmedCensus36266434560To36769751040Bounds21
import ConfirmedCensus36266434560To36769751040Bounds22
import ConfirmedCensus36266434560To36769751040Bounds23
import ConfirmedCensus36266434560To36769751040Bounds24
import ConfirmedCensus36266434560To36769751040Bounds25
import ConfirmedCensus36266434560To36769751040Bounds26
import ConfirmedCensus36266434560To36769751040Bounds27
import ConfirmedCensus36266434560To36769751040Bounds28
import ConfirmedCensus36266434560To36769751040Bounds29
import ConfirmedCensus36266434560To36769751040Bounds3
import ConfirmedCensus36266434560To36769751040Bounds30
import ConfirmedCensus36266434560To36769751040Bounds31
import ConfirmedCensus36266434560To36769751040Bounds32
import ConfirmedCensus36266434560To36769751040Bounds33
import ConfirmedCensus36266434560To36769751040Bounds34
import ConfirmedCensus36266434560To36769751040Bounds35
import ConfirmedCensus36266434560To36769751040Bounds36
import ConfirmedCensus36266434560To36769751040Bounds37
import ConfirmedCensus36266434560To36769751040Bounds38
import ConfirmedCensus36266434560To36769751040Bounds39
import ConfirmedCensus36266434560To36769751040Bounds4
import ConfirmedCensus36266434560To36769751040Bounds40
import ConfirmedCensus36266434560To36769751040Bounds41
import ConfirmedCensus36266434560To36769751040Bounds42
import ConfirmedCensus36266434560To36769751040Bounds43
import ConfirmedCensus36266434560To36769751040Bounds44
import ConfirmedCensus36266434560To36769751040Bounds45
import ConfirmedCensus36266434560To36769751040Bounds46
import ConfirmedCensus36266434560To36769751040Bounds47
import ConfirmedCensus36266434560To36769751040Bounds48
import ConfirmedCensus36266434560To36769751040Bounds49
import ConfirmedCensus36266434560To36769751040Bounds5
import ConfirmedCensus36266434560To36769751040Bounds50
import ConfirmedCensus36266434560To36769751040Bounds51
import ConfirmedCensus36266434560To36769751040Bounds52
import ConfirmedCensus36266434560To36769751040Bounds53
import ConfirmedCensus36266434560To36769751040Bounds54
import ConfirmedCensus36266434560To36769751040Bounds55
import ConfirmedCensus36266434560To36769751040Bounds56
import ConfirmedCensus36266434560To36769751040Bounds57
import ConfirmedCensus36266434560To36769751040Bounds58
import ConfirmedCensus36266434560To36769751040Bounds59
import ConfirmedCensus36266434560To36769751040Bounds6
import ConfirmedCensus36266434560To36769751040Bounds60
import ConfirmedCensus36266434560To36769751040Bounds61
import ConfirmedCensus36266434560To36769751040Bounds62
import ConfirmedCensus36266434560To36769751040Bounds63
import ConfirmedCensus36266434560To36769751040Bounds64
import ConfirmedCensus36266434560To36769751040Bounds65
import ConfirmedCensus36266434560To36769751040Bounds66
import ConfirmedCensus36266434560To36769751040Bounds67
import ConfirmedCensus36266434560To36769751040Bounds68
import ConfirmedCensus36266434560To36769751040Bounds7
import ConfirmedCensus36266434560To36769751040Bounds8
import ConfirmedCensus36266434560To36769751040Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36266434560To36769751040
theorem b0_128 : Nat.count Nat.Prime 36266434560+601127 ≤ Nat.count Nat.Prime 36281057280 :=
  join_positive_delta (a:=36266434560) (b:=36273807360) (c:=36281057280) (u:=303448) (v:=297679) (w:=601127) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 36266434560+889469 ≤ Nat.count Nat.Prime 36288061440 :=
  join_positive_delta (a:=36266434560) (b:=36281057280) (c:=36288061440) (u:=601127) (v:=288342) (w:=889469) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 36288061440+605915 ≤ Nat.count Nat.Prime 36302807040 :=
  join_positive_delta (a:=36288061440) (b:=36295434240) (c:=36302807040) (u:=302757) (v:=303158) (w:=605915) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 36266434560+1495384 ≤ Nat.count Nat.Prime 36302807040 :=
  join_positive_delta (a:=36266434560) (b:=36288061440) (c:=36302807040) (u:=889469) (v:=605915) (w:=1495384) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 36302807040+590975 ≤ Nat.count Nat.Prime 36317184000 :=
  join_positive_delta (a:=36302807040) (b:=36309934080) (c:=36317184000) (u:=293444) (v:=297531) (w:=590975) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 36317184000+606802 ≤ Nat.count Nat.Prime 36331929600 :=
  join_positive_delta (a:=36317184000) (b:=36324433920) (c:=36331929600) (u:=298485) (v:=308317) (w:=606802) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 36302807040+1197777 ≤ Nat.count Nat.Prime 36331929600 :=
  join_positive_delta (a:=36302807040) (b:=36317184000) (c:=36331929600) (u:=590975) (v:=606802) (w:=1197777) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 36266434560+2693161 ≤ Nat.count Nat.Prime 36331929600 :=
  join_positive_delta (a:=36266434560) (b:=36302807040) (c:=36331929600) (u:=1495384) (v:=1197777) (w:=2693161) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 36331929600+595204 ≤ Nat.count Nat.Prime 36346429440 :=
  join_positive_delta (a:=36331929600) (b:=36339425280) (c:=36346429440) (u:=307808) (v:=287396) (w:=595204) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 36331929600+903247 ≤ Nat.count Nat.Prime 36353925120 :=
  join_positive_delta (a:=36331929600) (b:=36346429440) (c:=36353925120) (u:=595204) (v:=308043) (w:=903247) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 36353925120+606676 ≤ Nat.count Nat.Prime 36368670720 :=
  join_positive_delta (a:=36353925120) (b:=36361175040) (c:=36368670720) (u:=298270) (v:=308406) (w:=606676) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 36331929600+1509923 ≤ Nat.count Nat.Prime 36368670720 :=
  join_positive_delta (a:=36331929600) (b:=36353925120) (c:=36368670720) (u:=903247) (v:=606676) (w:=1509923) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 36368670720+591877 ≤ Nat.count Nat.Prime 36383084777 :=
  join_positive_delta (a:=36368670720) (b:=36375797760) (c:=36383084777) (u:=292669) (v:=299208) (w:=591877) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 36383084777+590008 ≤ Nat.count Nat.Prime 36397424640 :=
  join_positive_delta (a:=36383084777) (b:=36390051840) (c:=36397424640) (u:=286639) (v:=303369) (w:=590008) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 36368670720+1181885 ≤ Nat.count Nat.Prime 36397424640 :=
  join_positive_delta (a:=36368670720) (b:=36383084777) (c:=36397424640) (u:=591877) (v:=590008) (w:=1181885) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 36331929600+2691808 ≤ Nat.count Nat.Prime 36397424640 :=
  join_positive_delta (a:=36331929600) (b:=36368670720) (c:=36397424640) (u:=1509923) (v:=1181885) (w:=2691808) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 36266434560+5384969 ≤ Nat.count Nat.Prime 36397424640 :=
  join_positive_delta (a:=36266434560) (b:=36331929600) (c:=36397424640) (u:=2693161) (v:=2691808) (w:=5384969) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 36397424640+601226 ≤ Nat.count Nat.Prime 36412047360 :=
  join_positive_delta (a:=36397424640) (b:=36404551680) (c:=36412047360) (u:=292992) (v:=308234) (w:=601226) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 36397424640+902840 ≤ Nat.count Nat.Prime 36419391141 :=
  join_positive_delta (a:=36397424640) (b:=36412047360) (c:=36419391141) (u:=601226) (v:=301614) (w:=902840) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 36419391141+621780 ≤ Nat.count Nat.Prime 36434534400 :=
  join_positive_delta (a:=36419391141) (b:=36427038720) (c:=36434534400) (u:=313978) (v:=307802) (w:=621780) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 36397424640+1524620 ≤ Nat.count Nat.Prime 36434534400 :=
  join_positive_delta (a:=36397424640) (b:=36419391141) (c:=36434534400) (u:=902840) (v:=621780) (w:=1524620) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 36434534400+606778 ≤ Nat.count Nat.Prime 36449280000 :=
  join_positive_delta (a:=36434534400) (b:=36441784320) (c:=36449280000) (u:=298239) (v:=308539) (w:=606778) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 36449280000+606860 ≤ Nat.count Nat.Prime 36464025600 :=
  join_positive_delta (a:=36449280000) (b:=36456775680) (c:=36464025600) (u:=308869) (v:=297991) (w:=606860) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 36434534400+1213638 ≤ Nat.count Nat.Prime 36464025600 :=
  join_positive_delta (a:=36434534400) (b:=36449280000) (c:=36464025600) (u:=606778) (v:=606860) (w:=1213638) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 36397424640+2738258 ≤ Nat.count Nat.Prime 36464025600 :=
  join_positive_delta (a:=36397424640) (b:=36434534400) (c:=36464025600) (u:=1524620) (v:=1213638) (w:=2738258) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 36464025600+591074 ≤ Nat.count Nat.Prime 36478402560 :=
  join_positive_delta (a:=36464025600) (b:=36471275520) (c:=36478402560) (u:=298055) (v:=293019) (w:=591074) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 36478402560+601600 ≤ Nat.count Nat.Prime 36493025280 :=
  join_positive_delta (a:=36478402560) (b:=36485564487) (c:=36493025280) (u:=294440) (v:=307160) (w:=601600) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 36464025600+1192674 ≤ Nat.count Nat.Prime 36493025280 :=
  join_positive_delta (a:=36464025600) (b:=36478402560) (c:=36493025280) (u:=591074) (v:=601600) (w:=1192674) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 36493025280+595893 ≤ Nat.count Nat.Prime 36507525120 :=
  join_positive_delta (a:=36493025280) (b:=36500275200) (c:=36507525120) (u:=297737) (v:=298156) (w:=595893) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 36507525120+612625 ≤ Nat.count Nat.Prime 36522393600 :=
  join_positive_delta (a:=36507525120) (b:=36514897920) (c:=36522393600) (u:=303303) (v:=309322) (w:=612625) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 36493025280+1208518 ≤ Nat.count Nat.Prime 36522393600 :=
  join_positive_delta (a:=36493025280) (b:=36507525120) (c:=36522393600) (u:=595893) (v:=612625) (w:=1208518) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 36464025600+2401192 ≤ Nat.count Nat.Prime 36522393600 :=
  join_positive_delta (a:=36464025600) (b:=36493025280) (c:=36522393600) (u:=1192674) (v:=1208518) (w:=2401192) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 36397424640+5139450 ≤ Nat.count Nat.Prime 36522393600 :=
  join_positive_delta (a:=36397424640) (b:=36464025600) (c:=36522393600) (u:=2738258) (v:=2401192) (w:=5139450) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 36266434560+10524419 ≤ Nat.count Nat.Prime 36522393600 :=
  join_positive_delta (a:=36266434560) (b:=36397424640) (c:=36522393600) (u:=5384969) (v:=5139450) (w:=10524419) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 36522393600+600990 ≤ Nat.count Nat.Prime 36537016320 :=
  join_positive_delta (a:=36522393600) (b:=36529766400) (c:=36537016320) (u:=302887) (v:=298103) (w:=600990) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 36522393600+909135 ≤ Nat.count Nat.Prime 36544512000 :=
  join_positive_delta (a:=36522393600) (b:=36537016320) (c:=36544512000) (u:=600990) (v:=308145) (w:=909135) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 36544512000+614333 ≤ Nat.count Nat.Prime 36559462138 :=
  join_positive_delta (a:=36544512000) (b:=36551884800) (c:=36559462138) (u:=303038) (v:=311295) (w:=614333) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 36522393600+1523468 ≤ Nat.count Nat.Prime 36559462138 :=
  join_positive_delta (a:=36522393600) (b:=36544512000) (c:=36559462138) (u:=909135) (v:=614333) (w:=1523468) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 36559462138+613247 ≤ Nat.count Nat.Prime 36574371840 :=
  join_positive_delta (a:=36559462138) (b:=36566753280) (c:=36574371840) (u:=299572) (v:=313675) (w:=613247) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 36574371840+616113 ≤ Nat.count Nat.Prime 36589363200 :=
  join_positive_delta (a:=36574371840) (b:=36581990400) (c:=36589363200) (u:=312978) (v:=303135) (w:=616113) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 36559462138+1229360 ≤ Nat.count Nat.Prime 36589363200 :=
  join_positive_delta (a:=36559462138) (b:=36574371840) (c:=36589363200) (u:=613247) (v:=616113) (w:=1229360) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 36522393600+2752828 ≤ Nat.count Nat.Prime 36589363200 :=
  join_positive_delta (a:=36522393600) (b:=36559462138) (c:=36589363200) (u:=1523468) (v:=1229360) (w:=2752828) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 36589363200+608185 ≤ Nat.count Nat.Prime 36604158965 :=
  join_positive_delta (a:=36589363200) (b:=36596490240) (c:=36604158965) (u:=293093) (v:=315092) (w:=608185) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 36604158965+604899 ≤ Nat.count Nat.Prime 36618854400 :=
  join_positive_delta (a:=36604158965) (b:=36611481600) (c:=36618854400) (u:=301247) (v:=303652) (w:=604899) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 36589363200+1213084 ≤ Nat.count Nat.Prime 36618854400 :=
  join_positive_delta (a:=36589363200) (b:=36604158965) (c:=36618854400) (u:=608185) (v:=604899) (w:=1213084) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 36618854400+581269 ≤ Nat.count Nat.Prime 36632985600 :=
  join_positive_delta (a:=36618854400) (b:=36625858560) (c:=36632985600) (u:=288335) (v:=292934) (w:=581269) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 36632985600+601305 ≤ Nat.count Nat.Prime 36647608320 :=
  join_positive_delta (a:=36632985600) (b:=36640358400) (c:=36647608320) (u:=303120) (v:=298185) (w:=601305) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 36618854400+1182574 ≤ Nat.count Nat.Prime 36647608320 :=
  join_positive_delta (a:=36618854400) (b:=36632985600) (c:=36647608320) (u:=581269) (v:=601305) (w:=1182574) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 36589363200+2395658 ≤ Nat.count Nat.Prime 36647608320 :=
  join_positive_delta (a:=36589363200) (b:=36618854400) (c:=36647608320) (u:=1213084) (v:=1182574) (w:=2395658) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 36522393600+5148486 ≤ Nat.count Nat.Prime 36647608320 :=
  join_positive_delta (a:=36522393600) (b:=36589363200) (c:=36647608320) (u:=2752828) (v:=2395658) (w:=5148486) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 36647608320+608229 ≤ Nat.count Nat.Prime 36662401608 :=
  join_positive_delta (a:=36647608320) (b:=36655226880) (c:=36662401608) (u:=313411) (v:=294818) (w:=608229) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 36647608320+914902 ≤ Nat.count Nat.Prime 36669849600 :=
  join_positive_delta (a:=36647608320) (b:=36662401608) (c:=36669849600) (u:=608229) (v:=306673) (w:=914902) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 36669849600+616523 ≤ Nat.count Nat.Prime 36684840960 :=
  join_positive_delta (a:=36669849600) (b:=36677222400) (c:=36684840960) (u:=303223) (v:=313300) (w:=616523) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 36647608320+1531425 ≤ Nat.count Nat.Prime 36684840960 :=
  join_positive_delta (a:=36647608320) (b:=36669849600) (c:=36684840960) (u:=914902) (v:=616523) (w:=1531425) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 36684840960+605528 ≤ Nat.count Nat.Prime 36699586560 :=
  join_positive_delta (a:=36684840960) (b:=36692090880) (c:=36699586560) (u:=297741) (v:=307787) (w:=605528) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 36699586560+595746 ≤ Nat.count Nat.Prime 36714086400 :=
  join_positive_delta (a:=36699586560) (b:=36707082240) (c:=36714086400) (u:=308087) (v:=287659) (w:=595746) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 36684840960+1201274 ≤ Nat.count Nat.Prime 36714086400 :=
  join_positive_delta (a:=36684840960) (b:=36699586560) (c:=36714086400) (u:=605528) (v:=595746) (w:=1201274) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 36647608320+2732699 ≤ Nat.count Nat.Prime 36714086400 :=
  join_positive_delta (a:=36647608320) (b:=36684840960) (c:=36714086400) (u:=1531425) (v:=1201274) (w:=2732699) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 36714086400+588089 ≤ Nat.count Nat.Prime 36728382593 :=
  join_positive_delta (a:=36714086400) (b:=36720967680) (c:=36728382593) (u:=283047) (v:=305042) (w:=588089) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 36728382593+579024 ≤ Nat.count Nat.Prime 36742471680 :=
  join_positive_delta (a:=36728382593) (b:=36735467520) (c:=36742471680) (u:=291259) (v:=287765) (w:=579024) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 36714086400+1167113 ≤ Nat.count Nat.Prime 36742471680 :=
  join_positive_delta (a:=36714086400) (b:=36728382593) (c:=36742471680) (u:=588089) (v:=579024) (w:=1167113) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 36742471680+620801 ≤ Nat.count Nat.Prime 36757585920 :=
  join_positive_delta (a:=36742471680) (b:=36750090240) (c:=36757585920) (u:=312763) (v:=308038) (w:=620801) b4160_4224 b4224_4288 (by decide)
theorem b4288_4395 : Nat.count Nat.Prime 36757585920+499704 ≤ Nat.count Nat.Prime 36769751040 :=
  join_positive_delta (a:=36757585920) (b:=36764835840) (c:=36769751040) (u:=297850) (v:=201854) (w:=499704) b4288_4352 b4352_4395 (by decide)
theorem b4160_4395 : Nat.count Nat.Prime 36742471680+1120505 ≤ Nat.count Nat.Prime 36769751040 :=
  join_positive_delta (a:=36742471680) (b:=36757585920) (c:=36769751040) (u:=620801) (v:=499704) (w:=1120505) b4160_4288 b4288_4395 (by decide)
theorem b3904_4395 : Nat.count Nat.Prime 36714086400+2287618 ≤ Nat.count Nat.Prime 36769751040 :=
  join_positive_delta (a:=36714086400) (b:=36742471680) (c:=36769751040) (u:=1167113) (v:=1120505) (w:=2287618) b3904_4160 b4160_4395 (by decide)
theorem b3328_4395 : Nat.count Nat.Prime 36647608320+5020317 ≤ Nat.count Nat.Prime 36769751040 :=
  join_positive_delta (a:=36647608320) (b:=36714086400) (c:=36769751040) (u:=2732699) (v:=2287618) (w:=5020317) b3328_3904 b3904_4395 (by decide)
theorem b2240_4395 : Nat.count Nat.Prime 36522393600+10168803 ≤ Nat.count Nat.Prime 36769751040 :=
  join_positive_delta (a:=36522393600) (b:=36647608320) (c:=36769751040) (u:=5148486) (v:=5020317) (w:=10168803) b2240_3328 b3328_4395 (by decide)
theorem b0_4395 : Nat.count Nat.Prime 36266434560+20693222 ≤ Nat.count Nat.Prime 36769751040 :=
  join_positive_delta (a:=36266434560) (b:=36522393600) (c:=36769751040) (u:=10524419) (v:=10168803) (w:=20693222) b0_2240 b2240_4395 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36266434560=1558717689 := h0
theorem c4395 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36769751040=1579410911 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36522393600=1569242108 :=
  positive_midpoint (a:=36266434560) (b:=36522393600) (c:=36769751040) (lo:=1558717689) (mid:=1569242108) (hi:=1579410911) (u:=10524419) (v:=10168803) b0_2240 b2240_4395 (c0 h0 h1) (c4395 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36397424640=1564102658 :=
  positive_midpoint (a:=36266434560) (b:=36397424640) (c:=36522393600) (lo:=1558717689) (mid:=1564102658) (hi:=1569242108) (u:=5384969) (v:=5139450) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36331929600=1561410850 :=
  positive_midpoint (a:=36266434560) (b:=36331929600) (c:=36397424640) (lo:=1558717689) (mid:=1561410850) (hi:=1564102658) (u:=2693161) (v:=2691808) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36302807040=1560213073 :=
  positive_midpoint (a:=36266434560) (b:=36302807040) (c:=36331929600) (lo:=1558717689) (mid:=1560213073) (hi:=1561410850) (u:=1495384) (v:=1197777) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288061440=1559607158 :=
  positive_midpoint (a:=36266434560) (b:=36288061440) (c:=36302807040) (lo:=1558717689) (mid:=1559607158) (hi:=1560213073) (u:=889469) (v:=605915) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281057280=1559318816 :=
  positive_midpoint (a:=36266434560) (b:=36281057280) (c:=36288061440) (lo:=1558717689) (mid:=1559318816) (hi:=1559607158) (u:=601127) (v:=288342) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36273807360=1559021137 :=
  positive_midpoint (a:=36266434560) (b:=36273807360) (c:=36281057280) (lo:=1558717689) (mid:=1559021137) (hi:=1559318816) (u:=303448) (v:=297679) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36295434240=1559909915 :=
  positive_midpoint (a:=36288061440) (b:=36295434240) (c:=36302807040) (lo:=1559607158) (mid:=1559909915) (hi:=1560213073) (u:=302757) (v:=303158) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36317184000=1560804048 :=
  positive_midpoint (a:=36302807040) (b:=36317184000) (c:=36331929600) (lo:=1560213073) (mid:=1560804048) (hi:=1561410850) (u:=590975) (v:=606802) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36309934080=1560506517 :=
  positive_midpoint (a:=36302807040) (b:=36309934080) (c:=36317184000) (lo:=1560213073) (mid:=1560506517) (hi:=1560804048) (u:=293444) (v:=297531) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36324433920=1561102533 :=
  positive_midpoint (a:=36317184000) (b:=36324433920) (c:=36331929600) (lo:=1560804048) (mid:=1561102533) (hi:=1561410850) (u:=298485) (v:=308317) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36368670720=1562920773 :=
  positive_midpoint (a:=36331929600) (b:=36368670720) (c:=36397424640) (lo:=1561410850) (mid:=1562920773) (hi:=1564102658) (u:=1509923) (v:=1181885) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36353925120=1562314097 :=
  positive_midpoint (a:=36331929600) (b:=36353925120) (c:=36368670720) (lo:=1561410850) (mid:=1562314097) (hi:=1562920773) (u:=903247) (v:=606676) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36346429440=1562006054 :=
  positive_midpoint (a:=36331929600) (b:=36346429440) (c:=36353925120) (lo:=1561410850) (mid:=1562006054) (hi:=1562314097) (u:=595204) (v:=308043) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36339425280=1561718658 :=
  positive_midpoint (a:=36331929600) (b:=36339425280) (c:=36346429440) (lo:=1561410850) (mid:=1561718658) (hi:=1562006054) (u:=307808) (v:=287396) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36361175040=1562612367 :=
  positive_midpoint (a:=36353925120) (b:=36361175040) (c:=36368670720) (lo:=1562314097) (mid:=1562612367) (hi:=1562920773) (u:=298270) (v:=308406) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36383084777=1563512650 :=
  positive_midpoint (a:=36368670720) (b:=36383084777) (c:=36397424640) (lo:=1562920773) (mid:=1563512650) (hi:=1564102658) (u:=591877) (v:=590008) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36375797760=1563213442 :=
  positive_midpoint (a:=36368670720) (b:=36375797760) (c:=36383084777) (lo:=1562920773) (mid:=1563213442) (hi:=1563512650) (u:=292669) (v:=299208) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36390051840=1563799289 :=
  positive_midpoint (a:=36383084777) (b:=36390051840) (c:=36397424640) (lo:=1563512650) (mid:=1563799289) (hi:=1564102658) (u:=286639) (v:=303369) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36464025600=1566840916 :=
  positive_midpoint (a:=36397424640) (b:=36464025600) (c:=36522393600) (lo:=1564102658) (mid:=1566840916) (hi:=1569242108) (u:=2738258) (v:=2401192) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36434534400=1565627278 :=
  positive_midpoint (a:=36397424640) (b:=36434534400) (c:=36464025600) (lo:=1564102658) (mid:=1565627278) (hi:=1566840916) (u:=1524620) (v:=1213638) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36419391141=1565005498 :=
  positive_midpoint (a:=36397424640) (b:=36419391141) (c:=36434534400) (lo:=1564102658) (mid:=1565005498) (hi:=1565627278) (u:=902840) (v:=621780) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36412047360=1564703884 :=
  positive_midpoint (a:=36397424640) (b:=36412047360) (c:=36419391141) (lo:=1564102658) (mid:=1564703884) (hi:=1565005498) (u:=601226) (v:=301614) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36404551680=1564395650 :=
  positive_midpoint (a:=36397424640) (b:=36404551680) (c:=36412047360) (lo:=1564102658) (mid:=1564395650) (hi:=1564703884) (u:=292992) (v:=308234) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36427038720=1565319476 :=
  positive_midpoint (a:=36419391141) (b:=36427038720) (c:=36434534400) (lo:=1565005498) (mid:=1565319476) (hi:=1565627278) (u:=313978) (v:=307802) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36449280000=1566234056 :=
  positive_midpoint (a:=36434534400) (b:=36449280000) (c:=36464025600) (lo:=1565627278) (mid:=1566234056) (hi:=1566840916) (u:=606778) (v:=606860) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36441784320=1565925517 :=
  positive_midpoint (a:=36434534400) (b:=36441784320) (c:=36449280000) (lo:=1565627278) (mid:=1565925517) (hi:=1566234056) (u:=298239) (v:=308539) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36456775680=1566542925 :=
  positive_midpoint (a:=36449280000) (b:=36456775680) (c:=36464025600) (lo:=1566234056) (mid:=1566542925) (hi:=1566840916) (u:=308869) (v:=297991) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36493025280=1568033590 :=
  positive_midpoint (a:=36464025600) (b:=36493025280) (c:=36522393600) (lo:=1566840916) (mid:=1568033590) (hi:=1569242108) (u:=1192674) (v:=1208518) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36478402560=1567431990 :=
  positive_midpoint (a:=36464025600) (b:=36478402560) (c:=36493025280) (lo:=1566840916) (mid:=1567431990) (hi:=1568033590) (u:=591074) (v:=601600) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36471275520=1567138971 :=
  positive_midpoint (a:=36464025600) (b:=36471275520) (c:=36478402560) (lo:=1566840916) (mid:=1567138971) (hi:=1567431990) (u:=298055) (v:=293019) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36485564487=1567726430 :=
  positive_midpoint (a:=36478402560) (b:=36485564487) (c:=36493025280) (lo:=1567431990) (mid:=1567726430) (hi:=1568033590) (u:=294440) (v:=307160) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36507525120=1568629483 :=
  positive_midpoint (a:=36493025280) (b:=36507525120) (c:=36522393600) (lo:=1568033590) (mid:=1568629483) (hi:=1569242108) (u:=595893) (v:=612625) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36500275200=1568331327 :=
  positive_midpoint (a:=36493025280) (b:=36500275200) (c:=36507525120) (lo:=1568033590) (mid:=1568331327) (hi:=1568629483) (u:=297737) (v:=298156) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36514897920=1568932786 :=
  positive_midpoint (a:=36507525120) (b:=36514897920) (c:=36522393600) (lo:=1568629483) (mid:=1568932786) (hi:=1569242108) (u:=303303) (v:=309322) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36647608320=1574390594 :=
  positive_midpoint (a:=36522393600) (b:=36647608320) (c:=36769751040) (lo:=1569242108) (mid:=1574390594) (hi:=1579410911) (u:=5148486) (v:=5020317) b2240_3328 b3328_4395 (c2240 h0 h1) (c4395 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36589363200=1571994936 :=
  positive_midpoint (a:=36522393600) (b:=36589363200) (c:=36647608320) (lo:=1569242108) (mid:=1571994936) (hi:=1574390594) (u:=2752828) (v:=2395658) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36559462138=1570765576 :=
  positive_midpoint (a:=36522393600) (b:=36559462138) (c:=36589363200) (lo:=1569242108) (mid:=1570765576) (hi:=1571994936) (u:=1523468) (v:=1229360) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36544512000=1570151243 :=
  positive_midpoint (a:=36522393600) (b:=36544512000) (c:=36559462138) (lo:=1569242108) (mid:=1570151243) (hi:=1570765576) (u:=909135) (v:=614333) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36537016320=1569843098 :=
  positive_midpoint (a:=36522393600) (b:=36537016320) (c:=36544512000) (lo:=1569242108) (mid:=1569843098) (hi:=1570151243) (u:=600990) (v:=308145) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36529766400=1569544995 :=
  positive_midpoint (a:=36522393600) (b:=36529766400) (c:=36537016320) (lo:=1569242108) (mid:=1569544995) (hi:=1569843098) (u:=302887) (v:=298103) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36551884800=1570454281 :=
  positive_midpoint (a:=36544512000) (b:=36551884800) (c:=36559462138) (lo:=1570151243) (mid:=1570454281) (hi:=1570765576) (u:=303038) (v:=311295) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36574371840=1571378823 :=
  positive_midpoint (a:=36559462138) (b:=36574371840) (c:=36589363200) (lo:=1570765576) (mid:=1571378823) (hi:=1571994936) (u:=613247) (v:=616113) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36566753280=1571065148 :=
  positive_midpoint (a:=36559462138) (b:=36566753280) (c:=36574371840) (lo:=1570765576) (mid:=1571065148) (hi:=1571378823) (u:=299572) (v:=313675) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36581990400=1571691801 :=
  positive_midpoint (a:=36574371840) (b:=36581990400) (c:=36589363200) (lo:=1571378823) (mid:=1571691801) (hi:=1571994936) (u:=312978) (v:=303135) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36618854400=1573208020 :=
  positive_midpoint (a:=36589363200) (b:=36618854400) (c:=36647608320) (lo:=1571994936) (mid:=1573208020) (hi:=1574390594) (u:=1213084) (v:=1182574) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36604158965=1572603121 :=
  positive_midpoint (a:=36589363200) (b:=36604158965) (c:=36618854400) (lo:=1571994936) (mid:=1572603121) (hi:=1573208020) (u:=608185) (v:=604899) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36596490240=1572288029 :=
  positive_midpoint (a:=36589363200) (b:=36596490240) (c:=36604158965) (lo:=1571994936) (mid:=1572288029) (hi:=1572603121) (u:=293093) (v:=315092) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36611481600=1572904368 :=
  positive_midpoint (a:=36604158965) (b:=36611481600) (c:=36618854400) (lo:=1572603121) (mid:=1572904368) (hi:=1573208020) (u:=301247) (v:=303652) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36632985600=1573789289 :=
  positive_midpoint (a:=36618854400) (b:=36632985600) (c:=36647608320) (lo:=1573208020) (mid:=1573789289) (hi:=1574390594) (u:=581269) (v:=601305) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36625858560=1573496355 :=
  positive_midpoint (a:=36618854400) (b:=36625858560) (c:=36632985600) (lo:=1573208020) (mid:=1573496355) (hi:=1573789289) (u:=288335) (v:=292934) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36640358400=1574092409 :=
  positive_midpoint (a:=36632985600) (b:=36640358400) (c:=36647608320) (lo:=1573789289) (mid:=1574092409) (hi:=1574390594) (u:=303120) (v:=298185) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36714086400=1577123293 :=
  positive_midpoint (a:=36647608320) (b:=36714086400) (c:=36769751040) (lo:=1574390594) (mid:=1577123293) (hi:=1579410911) (u:=2732699) (v:=2287618) b3328_3904 b3904_4395 (c3328 h0 h1) (c4395 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36684840960=1575922019 :=
  positive_midpoint (a:=36647608320) (b:=36684840960) (c:=36714086400) (lo:=1574390594) (mid:=1575922019) (hi:=1577123293) (u:=1531425) (v:=1201274) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36669849600=1575305496 :=
  positive_midpoint (a:=36647608320) (b:=36669849600) (c:=36684840960) (lo:=1574390594) (mid:=1575305496) (hi:=1575922019) (u:=914902) (v:=616523) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36662401608=1574998823 :=
  positive_midpoint (a:=36647608320) (b:=36662401608) (c:=36669849600) (lo:=1574390594) (mid:=1574998823) (hi:=1575305496) (u:=608229) (v:=306673) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36655226880=1574704005 :=
  positive_midpoint (a:=36647608320) (b:=36655226880) (c:=36662401608) (lo:=1574390594) (mid:=1574704005) (hi:=1574998823) (u:=313411) (v:=294818) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36677222400=1575608719 :=
  positive_midpoint (a:=36669849600) (b:=36677222400) (c:=36684840960) (lo:=1575305496) (mid:=1575608719) (hi:=1575922019) (u:=303223) (v:=313300) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36699586560=1576527547 :=
  positive_midpoint (a:=36684840960) (b:=36699586560) (c:=36714086400) (lo:=1575922019) (mid:=1576527547) (hi:=1577123293) (u:=605528) (v:=595746) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36692090880=1576219760 :=
  positive_midpoint (a:=36684840960) (b:=36692090880) (c:=36699586560) (lo:=1575922019) (mid:=1576219760) (hi:=1576527547) (u:=297741) (v:=307787) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36707082240=1576835634 :=
  positive_midpoint (a:=36699586560) (b:=36707082240) (c:=36714086400) (lo:=1576527547) (mid:=1576835634) (hi:=1577123293) (u:=308087) (v:=287659) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36742471680=1578290406 :=
  positive_midpoint (a:=36714086400) (b:=36742471680) (c:=36769751040) (lo:=1577123293) (mid:=1578290406) (hi:=1579410911) (u:=1167113) (v:=1120505) b3904_4160 b4160_4395 (c3904 h0 h1) (c4395 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36728382593=1577711382 :=
  positive_midpoint (a:=36714086400) (b:=36728382593) (c:=36742471680) (lo:=1577123293) (mid:=1577711382) (hi:=1578290406) (u:=588089) (v:=579024) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36720967680=1577406340 :=
  positive_midpoint (a:=36714086400) (b:=36720967680) (c:=36728382593) (lo:=1577123293) (mid:=1577406340) (hi:=1577711382) (u:=283047) (v:=305042) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36735467520=1578002641 :=
  positive_midpoint (a:=36728382593) (b:=36735467520) (c:=36742471680) (lo:=1577711382) (mid:=1578002641) (hi:=1578290406) (u:=291259) (v:=287765) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36757585920=1578911207 :=
  positive_midpoint (a:=36742471680) (b:=36757585920) (c:=36769751040) (lo:=1578290406) (mid:=1578911207) (hi:=1579410911) (u:=620801) (v:=499704) b4160_4288 b4288_4395 (c4160 h0 h1) (c4395 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36750090240=1578603169 :=
  positive_midpoint (a:=36742471680) (b:=36750090240) (c:=36757585920) (lo:=1578290406) (mid:=1578603169) (hi:=1578911207) (u:=312763) (v:=308038) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36764835840=1579209057 :=
  positive_midpoint (a:=36757585920) (b:=36764835840) (c:=36769751040) (lo:=1578911207) (mid:=1579209057) (hi:=1579410911) (u:=297850) (v:=201854) b4288_4352 b4352_4395 (c4288 h0 h1) (c4395 h0 h1) (by decide) (by decide)
end ConfirmedCensus36266434560To36769751040
