module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Bounds0
import ConfirmedCensus17140408320To17643724800Bounds1
import ConfirmedCensus17140408320To17643724800Bounds10
import ConfirmedCensus17140408320To17643724800Bounds11
import ConfirmedCensus17140408320To17643724800Bounds12
import ConfirmedCensus17140408320To17643724800Bounds13
import ConfirmedCensus17140408320To17643724800Bounds14
import ConfirmedCensus17140408320To17643724800Bounds15
import ConfirmedCensus17140408320To17643724800Bounds16
import ConfirmedCensus17140408320To17643724800Bounds17
import ConfirmedCensus17140408320To17643724800Bounds18
import ConfirmedCensus17140408320To17643724800Bounds19
import ConfirmedCensus17140408320To17643724800Bounds2
import ConfirmedCensus17140408320To17643724800Bounds20
import ConfirmedCensus17140408320To17643724800Bounds21
import ConfirmedCensus17140408320To17643724800Bounds22
import ConfirmedCensus17140408320To17643724800Bounds23
import ConfirmedCensus17140408320To17643724800Bounds24
import ConfirmedCensus17140408320To17643724800Bounds25
import ConfirmedCensus17140408320To17643724800Bounds26
import ConfirmedCensus17140408320To17643724800Bounds27
import ConfirmedCensus17140408320To17643724800Bounds28
import ConfirmedCensus17140408320To17643724800Bounds29
import ConfirmedCensus17140408320To17643724800Bounds3
import ConfirmedCensus17140408320To17643724800Bounds30
import ConfirmedCensus17140408320To17643724800Bounds31
import ConfirmedCensus17140408320To17643724800Bounds32
import ConfirmedCensus17140408320To17643724800Bounds33
import ConfirmedCensus17140408320To17643724800Bounds34
import ConfirmedCensus17140408320To17643724800Bounds35
import ConfirmedCensus17140408320To17643724800Bounds36
import ConfirmedCensus17140408320To17643724800Bounds37
import ConfirmedCensus17140408320To17643724800Bounds38
import ConfirmedCensus17140408320To17643724800Bounds39
import ConfirmedCensus17140408320To17643724800Bounds4
import ConfirmedCensus17140408320To17643724800Bounds40
import ConfirmedCensus17140408320To17643724800Bounds41
import ConfirmedCensus17140408320To17643724800Bounds42
import ConfirmedCensus17140408320To17643724800Bounds43
import ConfirmedCensus17140408320To17643724800Bounds44
import ConfirmedCensus17140408320To17643724800Bounds45
import ConfirmedCensus17140408320To17643724800Bounds46
import ConfirmedCensus17140408320To17643724800Bounds47
import ConfirmedCensus17140408320To17643724800Bounds48
import ConfirmedCensus17140408320To17643724800Bounds49
import ConfirmedCensus17140408320To17643724800Bounds5
import ConfirmedCensus17140408320To17643724800Bounds50
import ConfirmedCensus17140408320To17643724800Bounds51
import ConfirmedCensus17140408320To17643724800Bounds52
import ConfirmedCensus17140408320To17643724800Bounds53
import ConfirmedCensus17140408320To17643724800Bounds54
import ConfirmedCensus17140408320To17643724800Bounds55
import ConfirmedCensus17140408320To17643724800Bounds56
import ConfirmedCensus17140408320To17643724800Bounds57
import ConfirmedCensus17140408320To17643724800Bounds58
import ConfirmedCensus17140408320To17643724800Bounds59
import ConfirmedCensus17140408320To17643724800Bounds6
import ConfirmedCensus17140408320To17643724800Bounds60
import ConfirmedCensus17140408320To17643724800Bounds61
import ConfirmedCensus17140408320To17643724800Bounds62
import ConfirmedCensus17140408320To17643724800Bounds63
import ConfirmedCensus17140408320To17643724800Bounds64
import ConfirmedCensus17140408320To17643724800Bounds65
import ConfirmedCensus17140408320To17643724800Bounds66
import ConfirmedCensus17140408320To17643724800Bounds67
import ConfirmedCensus17140408320To17643724800Bounds68
import ConfirmedCensus17140408320To17643724800Bounds69
import ConfirmedCensus17140408320To17643724800Bounds7
import ConfirmedCensus17140408320To17643724800Bounds70
import ConfirmedCensus17140408320To17643724800Bounds71
import ConfirmedCensus17140408320To17643724800Bounds72
import ConfirmedCensus17140408320To17643724800Bounds73
import ConfirmedCensus17140408320To17643724800Bounds74
import ConfirmedCensus17140408320To17643724800Bounds75
import ConfirmedCensus17140408320To17643724800Bounds76
import ConfirmedCensus17140408320To17643724800Bounds77
import ConfirmedCensus17140408320To17643724800Bounds78
import ConfirmedCensus17140408320To17643724800Bounds79
import ConfirmedCensus17140408320To17643724800Bounds8
import ConfirmedCensus17140408320To17643724800Bounds80
import ConfirmedCensus17140408320To17643724800Bounds81
import ConfirmedCensus17140408320To17643724800Bounds82
import ConfirmedCensus17140408320To17643724800Bounds83
import ConfirmedCensus17140408320To17643724800Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem b0_128 : Nat.count Nat.Prime 17140408320+503281 ≤ Nat.count Nat.Prime 17152276193 :=
  join_positive_delta (a:=17140408320) (b:=17146306560) (c:=17152276193) (u:=250094) (v:=253187) (w:=503281) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 17140408320+758102 ≤ Nat.count Nat.Prime 17158279986 :=
  join_positive_delta (a:=17140408320) (b:=17152276193) (c:=17158279986) (u:=503281) (v:=254821) (w:=758102) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 17158279986+500377 ≤ Nat.count Nat.Prime 17170064337 :=
  join_positive_delta (a:=17158279986) (b:=17164001280) (c:=17170064337) (u:=243038) (v:=257339) (w:=500377) b192_256 b256_320 (by decide)
theorem b192_384 : Nat.count Nat.Prime 17158279986+769572 ≤ Nat.count Nat.Prime 17176412160 :=
  join_positive_delta (a:=17158279986) (b:=17170064337) (c:=17176412160) (u:=500377) (v:=269195) (w:=769572) b192_320 b320_384 (by decide)
theorem b0_384 : Nat.count Nat.Prime 17140408320+1527674 ≤ Nat.count Nat.Prime 17176412160 :=
  join_positive_delta (a:=17140408320) (b:=17158279986) (c:=17176412160) (u:=758102) (v:=769572) (w:=1527674) b0_192 b192_384 (by decide)
theorem b384_512 : Nat.count Nat.Prime 17176412160+506402 ≤ Nat.count Nat.Prime 17188331520 :=
  join_positive_delta (a:=17176412160) (b:=17182433280) (c:=17188331520) (u:=255728) (v:=250674) (w:=506402) b384_448 b448_512 (by decide)
theorem b384_576 : Nat.count Nat.Prime 17176412160+756950 ≤ Nat.count Nat.Prime 17194229760 :=
  join_positive_delta (a:=17176412160) (b:=17188331520) (c:=17194229760) (u:=506402) (v:=250548) (w:=756950) b384_512 b512_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 17194229760+501241 ≤ Nat.count Nat.Prime 17206026240 :=
  join_positive_delta (a:=17194229760) (b:=17200250880) (c:=17206026240) (u:=255765) (v:=245476) (w:=501241) b576_640 b640_704 (by decide)
theorem b384_704 : Nat.count Nat.Prime 17176412160+1258191 ≤ Nat.count Nat.Prime 17206026240 :=
  join_positive_delta (a:=17176412160) (b:=17194229760) (c:=17206026240) (u:=756950) (v:=501241) (w:=1258191) b384_576 b576_704 (by decide)
theorem b0_704 : Nat.count Nat.Prime 17140408320+2785865 ≤ Nat.count Nat.Prime 17206026240 :=
  join_positive_delta (a:=17140408320) (b:=17176412160) (c:=17206026240) (u:=1527674) (v:=1258191) (w:=2785865) b0_384 b384_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 17206026240+500219 ≤ Nat.count Nat.Prime 17217838370 :=
  join_positive_delta (a:=17206026240) (b:=17211924480) (c:=17217838370) (u:=249885) (v:=250334) (w:=500219) b704_768 b768_832 (by decide)
theorem b704_896 : Nat.count Nat.Prime 17206026240+739479 ≤ Nat.count Nat.Prime 17223475200 :=
  join_positive_delta (a:=17206026240) (b:=17217838370) (c:=17223475200) (u:=500219) (v:=239260) (w:=739479) b704_832 b832_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 17223475200+523442 ≤ Nat.count Nat.Prime 17235822244 :=
  join_positive_delta (a:=17223475200) (b:=17229987840) (c:=17235822244) (u:=276226) (v:=247216) (w:=523442) b896_960 b960_1024 (by decide)
theorem b704_1024 : Nat.count Nat.Prime 17206026240+1262921 ≤ Nat.count Nat.Prime 17235822244 :=
  join_positive_delta (a:=17206026240) (b:=17223475200) (c:=17235822244) (u:=739479) (v:=523442) (w:=1262921) b704_896 b896_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 17235822244+524128 ≤ Nat.count Nat.Prime 17248174080 :=
  join_positive_delta (a:=17235822244) (b:=17242181964) (c:=17248174080) (u:=269862) (v:=254266) (w:=524128) b1024_1088 b1088_1152 (by decide)
theorem b1024_1216 : Nat.count Nat.Prime 17235822244+769204 ≤ Nat.count Nat.Prime 17253949440 :=
  join_positive_delta (a:=17235822244) (b:=17248174080) (c:=17253949440) (u:=524128) (v:=245076) (w:=769204) b1024_1152 b1152_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 17253949440+500540 ≤ Nat.count Nat.Prime 17265745920 :=
  join_positive_delta (a:=17253949440) (b:=17259601920) (c:=17265745920) (u:=239552) (v:=260988) (w:=500540) b1216_1280 b1280_1344 (by decide)
theorem b1024_1344 : Nat.count Nat.Prime 17235822244+1269744 ≤ Nat.count Nat.Prime 17265745920 :=
  join_positive_delta (a:=17235822244) (b:=17253949440) (c:=17265745920) (u:=769204) (v:=500540) (w:=1269744) b1024_1216 b1216_1344 (by decide)
theorem b704_1344 : Nat.count Nat.Prime 17206026240+2532665 ≤ Nat.count Nat.Prime 17265745920 :=
  join_positive_delta (a:=17206026240) (b:=17235822244) (c:=17265745920) (u:=1262921) (v:=1269744) (w:=2532665) b704_1024 b1024_1344 (by decide)
theorem b0_1344 : Nat.count Nat.Prime 17140408320+5318530 ≤ Nat.count Nat.Prime 17265745920 :=
  join_positive_delta (a:=17140408320) (b:=17206026240) (c:=17265745920) (u:=2785865) (v:=2532665) (w:=5318530) b0_704 b704_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 17265745920+515978 ≤ Nat.count Nat.Prime 17277911040 :=
  join_positive_delta (a:=17265745920) (b:=17272022261) (c:=17277911040) (u:=266369) (v:=249609) (w:=515978) b1344_1408 b1408_1472 (by decide)
theorem b1344_1536 : Nat.count Nat.Prime 17265745920+769774 ≤ Nat.count Nat.Prime 17283903674 :=
  join_positive_delta (a:=17265745920) (b:=17277911040) (c:=17283903674) (u:=515978) (v:=253796) (w:=769774) b1344_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 17283903674+496507 ≤ Nat.count Nat.Prime 17295605760 :=
  join_positive_delta (a:=17283903674) (b:=17289707520) (c:=17295605760) (u:=246018) (v:=250489) (w:=496507) b1536_1600 b1600_1664 (by decide)
theorem b1536_1728 : Nat.count Nat.Prime 17283903674+767765 ≤ Nat.count Nat.Prime 17301995520 :=
  join_positive_delta (a:=17283903674) (b:=17295605760) (c:=17301995520) (u:=496507) (v:=271258) (w:=767765) b1536_1664 b1664_1728 (by decide)
theorem b1344_1728 : Nat.count Nat.Prime 17265745920+1537539 ≤ Nat.count Nat.Prime 17301995520 :=
  join_positive_delta (a:=17265745920) (b:=17283903674) (c:=17301995520) (u:=769774) (v:=767765) (w:=1537539) b1344_1536 b1536_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 17301995520+516053 ≤ Nat.count Nat.Prime 17314160640 :=
  join_positive_delta (a:=17301995520) (b:=17307770880) (c:=17314160640) (u:=244829) (v:=271224) (w:=516053) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 17301995520+761227 ≤ Nat.count Nat.Prime 17319936000 :=
  join_positive_delta (a:=17301995520) (b:=17314160640) (c:=17319936000) (u:=516053) (v:=245174) (w:=761227) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 17319936000+510791 ≤ Nat.count Nat.Prime 17331978240 :=
  join_positive_delta (a:=17319936000) (b:=17325957120) (c:=17331978240) (u:=255316) (v:=255475) (w:=510791) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 17301995520+1272018 ≤ Nat.count Nat.Prime 17331978240 :=
  join_positive_delta (a:=17301995520) (b:=17319936000) (c:=17331978240) (u:=761227) (v:=510791) (w:=1272018) b1728_1920 b1920_2048 (by decide)
theorem b1344_2048 : Nat.count Nat.Prime 17265745920+2809557 ≤ Nat.count Nat.Prime 17331978240 :=
  join_positive_delta (a:=17265745920) (b:=17301995520) (c:=17331978240) (u:=1537539) (v:=1272018) (w:=2809557) b1344_1728 b1728_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 17331978240+505462 ≤ Nat.count Nat.Prime 17343897600 :=
  join_positive_delta (a:=17331978240) (b:=17338490880) (c:=17343897600) (u:=276610) (v:=228852) (w:=505462) b2048_2112 b2112_2176 (by decide)
theorem b2048_2240 : Nat.count Nat.Prime 17331978240+751144 ≤ Nat.count Nat.Prime 17349695253 :=
  join_positive_delta (a:=17331978240) (b:=17343897600) (c:=17349695253) (u:=505462) (v:=245682) (w:=751144) b2048_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 17349695253+509977 ≤ Nat.count Nat.Prime 17361715200 :=
  join_positive_delta (a:=17349695253) (b:=17355717581) (c:=17361715200) (u:=255475) (v:=254502) (w:=509977) b2240_2304 b2304_2368 (by decide)
theorem b2048_2368 : Nat.count Nat.Prime 17331978240+1261121 ≤ Nat.count Nat.Prime 17361715200 :=
  join_positive_delta (a:=17331978240) (b:=17349695253) (c:=17361715200) (u:=751144) (v:=509977) (w:=1261121) b2048_2240 b2240_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 17361715200+499794 ≤ Nat.count Nat.Prime 17373511680 :=
  join_positive_delta (a:=17361715200) (b:=17367736320) (c:=17373511680) (u:=255345) (v:=244449) (w:=499794) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 17361715200+755252 ≤ Nat.count Nat.Prime 17379532800 :=
  join_positive_delta (a:=17361715200) (b:=17373511680) (c:=17379532800) (u:=499794) (v:=255458) (w:=755252) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 17379532800+515646 ≤ Nat.count Nat.Prime 17391697920 :=
  join_positive_delta (a:=17379532800) (b:=17385676800) (c:=17391697920) (u:=260194) (v:=255452) (w:=515646) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 17361715200+1270898 ≤ Nat.count Nat.Prime 17391697920 :=
  join_positive_delta (a:=17361715200) (b:=17379532800) (c:=17391697920) (u:=755252) (v:=515646) (w:=1270898) b2368_2560 b2560_2688 (by decide)
theorem b2048_2688 : Nat.count Nat.Prime 17331978240+2532019 ≤ Nat.count Nat.Prime 17391697920 :=
  join_positive_delta (a:=17331978240) (b:=17361715200) (c:=17391697920) (u:=1261121) (v:=1270898) (w:=2532019) b2048_2368 b2368_2688 (by decide)
theorem b1344_2688 : Nat.count Nat.Prime 17265745920+5341576 ≤ Nat.count Nat.Prime 17391697920 :=
  join_positive_delta (a:=17265745920) (b:=17331978240) (c:=17391697920) (u:=2809557) (v:=2532019) (w:=5341576) b1344_2048 b2048_2688 (by decide)
theorem b0_2688 : Nat.count Nat.Prime 17140408320+10660106 ≤ Nat.count Nat.Prime 17391697920 :=
  join_positive_delta (a:=17140408320) (b:=17265745920) (c:=17391697920) (u:=5318530) (v:=5341576) (w:=10660106) b0_1344 b1344_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 17391697920+510725 ≤ Nat.count Nat.Prime 17403740160 :=
  join_positive_delta (a:=17391697920) (b:=17397841920) (c:=17403740160) (u:=260903) (v:=249822) (w:=510725) b2688_2752 b2752_2816 (by decide)
theorem b2688_2880 : Nat.count Nat.Prime 17391697920+775968 ≤ Nat.count Nat.Prime 17410007040 :=
  join_positive_delta (a:=17391697920) (b:=17403740160) (c:=17410007040) (u:=510725) (v:=265243) (w:=775968) b2688_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 17410007040+521184 ≤ Nat.count Nat.Prime 17422300894 :=
  join_positive_delta (a:=17410007040) (b:=17416151040) (c:=17422300894) (u:=260694) (v:=260490) (w:=521184) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 17410007040+765949 ≤ Nat.count Nat.Prime 17428069999 :=
  join_positive_delta (a:=17410007040) (b:=17422300894) (c:=17428069999) (u:=521184) (v:=244765) (w:=765949) b2880_3008 b3008_3072 (by decide)
theorem b2688_3072 : Nat.count Nat.Prime 17391697920+1541917 ≤ Nat.count Nat.Prime 17428069999 :=
  join_positive_delta (a:=17391697920) (b:=17410007040) (c:=17428069999) (u:=775968) (v:=765949) (w:=1541917) b2688_2880 b2880_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 17428069999+516084 ≤ Nat.count Nat.Prime 17440235520 :=
  join_positive_delta (a:=17428069999) (b:=17434460160) (c:=17440235520) (u:=271378) (v:=244706) (w:=516084) b3072_3136 b3136_3200 (by decide)
theorem b3072_3264 : Nat.count Nat.Prime 17428069999+776760 ≤ Nat.count Nat.Prime 17446379520 :=
  join_positive_delta (a:=17428069999) (b:=17440235520) (c:=17446379520) (u:=516084) (v:=260676) (w:=776760) b3072_3200 b3200_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 17446379520+508073 ≤ Nat.count Nat.Prime 17458374870 :=
  join_positive_delta (a:=17446379520) (b:=17452769280) (c:=17458374870) (u:=270433) (v:=237640) (w:=508073) b3264_3328 b3328_3392 (by decide)
theorem b3072_3392 : Nat.count Nat.Prime 17428069999+1284833 ≤ Nat.count Nat.Prime 17458374870 :=
  join_positive_delta (a:=17428069999) (b:=17446379520) (c:=17458374870) (u:=776760) (v:=508073) (w:=1284833) b3072_3264 b3264_3392 (by decide)
theorem b2688_3392 : Nat.count Nat.Prime 17391697920+2826750 ≤ Nat.count Nat.Prime 17458374870 :=
  join_positive_delta (a:=17391697920) (b:=17428069999) (c:=17458374870) (u:=1541917) (v:=1284833) (w:=2826750) b2688_3072 b3072_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 17458374870+486449 ≤ Nat.count Nat.Prime 17469849600 :=
  join_positive_delta (a:=17458374870) (b:=17464228894) (c:=17469849600) (u:=248186) (v:=238263) (w:=486449) b3392_3456 b3456_3520 (by decide)
theorem b3392_3584 : Nat.count Nat.Prime 17458374870+746853 ≤ Nat.count Nat.Prime 17475993600 :=
  join_positive_delta (a:=17458374870) (b:=17469849600) (c:=17475993600) (u:=486449) (v:=260404) (w:=746853) b3392_3520 b3520_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 17475993600+511266 ≤ Nat.count Nat.Prime 17488035840 :=
  join_positive_delta (a:=17475993600) (b:=17481814543) (c:=17488035840) (u:=246779) (v:=264487) (w:=511266) b3584_3648 b3648_3712 (by decide)
theorem b3392_3712 : Nat.count Nat.Prime 17458374870+1258119 ≤ Nat.count Nat.Prime 17488035840 :=
  join_positive_delta (a:=17458374870) (b:=17475993600) (c:=17488035840) (u:=746853) (v:=511266) (w:=1258119) b3392_3584 b3584_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 17488035840+521008 ≤ Nat.count Nat.Prime 17500323840 :=
  join_positive_delta (a:=17488035840) (b:=17493811200) (c:=17500323840) (u:=244925) (v:=276083) (w:=521008) b3712_3776 b3776_3840 (by decide)
theorem b3712_3904 : Nat.count Nat.Prime 17488035840+776519 ≤ Nat.count Nat.Prime 17506344960 :=
  join_positive_delta (a:=17488035840) (b:=17500323840) (c:=17506344960) (u:=521008) (v:=255511) (w:=776519) b3712_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 17506344960+505612 ≤ Nat.count Nat.Prime 17518264320 :=
  join_positive_delta (a:=17506344960) (b:=17512488960) (c:=17518264320) (u:=260399) (v:=245213) (w:=505612) b3904_3968 b3968_4032 (by decide)
theorem b3712_4032 : Nat.count Nat.Prime 17488035840+1282131 ≤ Nat.count Nat.Prime 17518264320 :=
  join_positive_delta (a:=17488035840) (b:=17506344960) (c:=17518264320) (u:=776519) (v:=505612) (w:=1282131) b3712_3904 b3904_4032 (by decide)
theorem b3392_4032 : Nat.count Nat.Prime 17458374870+2540250 ≤ Nat.count Nat.Prime 17518264320 :=
  join_positive_delta (a:=17458374870) (b:=17488035840) (c:=17518264320) (u:=1258119) (v:=1282131) (w:=2540250) b3392_3712 b3712_4032 (by decide)
theorem b2688_4032 : Nat.count Nat.Prime 17391697920+5367000 ≤ Nat.count Nat.Prime 17518264320 :=
  join_positive_delta (a:=17391697920) (b:=17458374870) (c:=17518264320) (u:=2826750) (v:=2540250) (w:=5367000) b2688_3392 b3392_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 17518264320+489381 ≤ Nat.count Nat.Prime 17529815040 :=
  join_positive_delta (a:=17518264320) (b:=17524275503) (c:=17529815040) (u:=255072) (v:=234309) (w:=489381) b4032_4096 b4096_4160 (by decide)
theorem b4032_4224 : Nat.count Nat.Prime 17518264320+760240 ≤ Nat.count Nat.Prime 17536204800 :=
  join_positive_delta (a:=17518264320) (b:=17529815040) (c:=17536204800) (u:=489381) (v:=270859) (w:=760240) b4032_4160 b4160_4224 (by decide)
theorem b4224_4352 : Nat.count Nat.Prime 17536204800+495575 ≤ Nat.count Nat.Prime 17547892586 :=
  join_positive_delta (a:=17536204800) (b:=17541980160) (c:=17547892586) (u:=245089) (v:=250486) (w:=495575) b4224_4288 b4288_4352 (by decide)
theorem b4224_4416 : Nat.count Nat.Prime 17536204800+734606 ≤ Nat.count Nat.Prime 17553530880 :=
  join_positive_delta (a:=17536204800) (b:=17547892586) (c:=17553530880) (u:=495575) (v:=239031) (w:=734606) b4224_4352 b4352_4416 (by decide)
theorem b4032_4416 : Nat.count Nat.Prime 17518264320+1494846 ≤ Nat.count Nat.Prime 17553530880 :=
  join_positive_delta (a:=17518264320) (b:=17536204800) (c:=17553530880) (u:=760240) (v:=734606) (w:=1494846) b4032_4224 b4224_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 17553530880+536606 ≤ Nat.count Nat.Prime 17566187520 :=
  join_positive_delta (a:=17553530880) (b:=17559552000) (c:=17566187520) (u:=255235) (v:=281371) (w:=536606) b4416_4480 b4480_4544 (by decide)
theorem b4416_4608 : Nat.count Nat.Prime 17553530880+776487 ≤ Nat.count Nat.Prime 17571840000 :=
  join_positive_delta (a:=17553530880) (b:=17566187520) (c:=17571840000) (u:=536606) (v:=239881) (w:=776487) b4416_4544 b4544_4608 (by decide)
theorem b4608_4736 : Nat.count Nat.Prime 17571840000+510238 ≤ Nat.count Nat.Prime 17583882240 :=
  join_positive_delta (a:=17571840000) (b:=17577565402) (c:=17583882240) (u:=242859) (v:=267379) (w:=510238) b4608_4672 b4672_4736 (by decide)
theorem b4416_4736 : Nat.count Nat.Prime 17553530880+1286725 ≤ Nat.count Nat.Prime 17583882240 :=
  join_positive_delta (a:=17553530880) (b:=17571840000) (c:=17583882240) (u:=776487) (v:=510238) (w:=1286725) b4416_4608 b4608_4736 (by decide)
theorem b4032_4736 : Nat.count Nat.Prime 17518264320+2781571 ≤ Nat.count Nat.Prime 17583882240 :=
  join_positive_delta (a:=17518264320) (b:=17553530880) (c:=17583882240) (u:=1494846) (v:=1286725) (w:=2781571) b4032_4416 b4416_4736 (by decide)
theorem b4736_4864 : Nat.count Nat.Prime 17583882240+531589 ≤ Nat.count Nat.Prime 17596416000 :=
  join_positive_delta (a:=17583882240) (b:=17590149120) (c:=17596416000) (u:=265902) (v:=265687) (w:=531589) b4736_4800 b4800_4864 (by decide)
theorem b4736_4928 : Nat.count Nat.Prime 17583882240+776779 ≤ Nat.count Nat.Prime 17602191360 :=
  join_positive_delta (a:=17583882240) (b:=17596416000) (c:=17602191360) (u:=531589) (v:=245190) (w:=776779) b4736_4864 b4864_4928 (by decide)
theorem b4928_5056 : Nat.count Nat.Prime 17602191360+499713 ≤ Nat.count Nat.Prime 17613987840 :=
  join_positive_delta (a:=17602191360) (b:=17608089600) (c:=17613987840) (u:=249516) (v:=250197) (w:=499713) b4928_4992 b4992_5056 (by decide)
theorem b4736_5056 : Nat.count Nat.Prime 17583882240+1276492 ≤ Nat.count Nat.Prime 17613987840 :=
  join_positive_delta (a:=17583882240) (b:=17602191360) (c:=17613987840) (u:=776779) (v:=499713) (w:=1276492) b4736_4928 b4928_5056 (by decide)
theorem b5056_5184 : Nat.count Nat.Prime 17613987840+520487 ≤ Nat.count Nat.Prime 17626275840 :=
  join_positive_delta (a:=17613987840) (b:=17620244957) (c:=17626275840) (u:=265069) (v:=255418) (w:=520487) b5056_5120 b5120_5184 (by decide)
theorem b5056_5248 : Nat.count Nat.Prime 17613987840+801409 ≤ Nat.count Nat.Prime 17632911360 :=
  join_positive_delta (a:=17613987840) (b:=17626275840) (c:=17632911360) (u:=520487) (v:=280922) (w:=801409) b5056_5184 b5184_5248 (by decide)
theorem b5248_5360 : Nat.count Nat.Prime 17632911360+457826 ≤ Nat.count Nat.Prime 17643724800 :=
  join_positive_delta (a:=17632911360) (b:=17638686720) (c:=17643724800) (u:=244363) (v:=213463) (w:=457826) b5248_5312 b5312_5360 (by decide)
theorem b5056_5360 : Nat.count Nat.Prime 17613987840+1259235 ≤ Nat.count Nat.Prime 17643724800 :=
  join_positive_delta (a:=17613987840) (b:=17632911360) (c:=17643724800) (u:=801409) (v:=457826) (w:=1259235) b5056_5248 b5248_5360 (by decide)
theorem b4736_5360 : Nat.count Nat.Prime 17583882240+2535727 ≤ Nat.count Nat.Prime 17643724800 :=
  join_positive_delta (a:=17583882240) (b:=17613987840) (c:=17643724800) (u:=1276492) (v:=1259235) (w:=2535727) b4736_5056 b5056_5360 (by decide)
theorem b4032_5360 : Nat.count Nat.Prime 17518264320+5317298 ≤ Nat.count Nat.Prime 17643724800 :=
  join_positive_delta (a:=17518264320) (b:=17583882240) (c:=17643724800) (u:=2781571) (v:=2535727) (w:=5317298) b4032_4736 b4736_5360 (by decide)
theorem b2688_5360 : Nat.count Nat.Prime 17391697920+10684298 ≤ Nat.count Nat.Prime 17643724800 :=
  join_positive_delta (a:=17391697920) (b:=17518264320) (c:=17643724800) (u:=5367000) (v:=5317298) (w:=10684298) b2688_4032 b4032_5360 (by decide)
theorem b0_5360 : Nat.count Nat.Prime 17140408320+21344404 ≤ Nat.count Nat.Prime 17643724800 :=
  join_positive_delta (a:=17140408320) (b:=17391697920) (c:=17643724800) (u:=10660106) (v:=10684298) (w:=21344404) b0_2688 b2688_5360 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17140408320=761264306 := h0
theorem c5360 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17643724800=782608710 := h1
theorem c2688 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17391697920=771924412 :=
  positive_midpoint (a:=17140408320) (b:=17391697920) (c:=17643724800) (lo:=761264306) (mid:=771924412) (hi:=782608710) (u:=10660106) (v:=10684298) b0_2688 b2688_5360 (c0 h0 h1) (c5360 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17265745920=766582836 :=
  positive_midpoint (a:=17140408320) (b:=17265745920) (c:=17391697920) (lo:=761264306) (mid:=766582836) (hi:=771924412) (u:=5318530) (v:=5341576) b0_1344 b1344_2688 (c0 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17206026240=764050171 :=
  positive_midpoint (a:=17140408320) (b:=17206026240) (c:=17265745920) (lo:=761264306) (mid:=764050171) (hi:=766582836) (u:=2785865) (v:=2532665) b0_704 b704_1344 (c0 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17176412160=762791980 :=
  positive_midpoint (a:=17140408320) (b:=17176412160) (c:=17206026240) (lo:=761264306) (mid:=762791980) (hi:=764050171) (u:=1527674) (v:=1258191) b0_384 b384_704 (c0 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158279986=762022408 :=
  positive_midpoint (a:=17140408320) (b:=17158279986) (c:=17176412160) (lo:=761264306) (mid:=762022408) (hi:=762791980) (u:=758102) (v:=769572) b0_192 b192_384 (c0 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152276193=761767587 :=
  positive_midpoint (a:=17140408320) (b:=17152276193) (c:=17158279986) (lo:=761264306) (mid:=761767587) (hi:=762022408) (u:=503281) (v:=254821) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17146306560=761514400 :=
  positive_midpoint (a:=17140408320) (b:=17146306560) (c:=17152276193) (lo:=761264306) (mid:=761514400) (hi:=761767587) (u:=250094) (v:=253187) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17170064337=762522785 :=
  positive_midpoint (a:=17158279986) (b:=17170064337) (c:=17176412160) (lo:=762022408) (mid:=762522785) (hi:=762791980) (u:=500377) (v:=269195) b192_320 b320_384 (c192 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164001280=762265446 :=
  positive_midpoint (a:=17158279986) (b:=17164001280) (c:=17170064337) (lo:=762022408) (mid:=762265446) (hi:=762522785) (u:=243038) (v:=257339) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17194229760=763548930 :=
  positive_midpoint (a:=17176412160) (b:=17194229760) (c:=17206026240) (lo:=762791980) (mid:=763548930) (hi:=764050171) (u:=756950) (v:=501241) b384_576 b576_704 (c384 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188331520=763298382 :=
  positive_midpoint (a:=17176412160) (b:=17188331520) (c:=17194229760) (lo:=762791980) (mid:=763298382) (hi:=763548930) (u:=506402) (v:=250548) b384_512 b512_576 (c384 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182433280=763047708 :=
  positive_midpoint (a:=17176412160) (b:=17182433280) (c:=17188331520) (lo:=762791980) (mid:=763047708) (hi:=763298382) (u:=255728) (v:=250674) b384_448 b448_512 (c384 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17200250880=763804695 :=
  positive_midpoint (a:=17194229760) (b:=17200250880) (c:=17206026240) (lo:=763548930) (mid:=763804695) (hi:=764050171) (u:=255765) (v:=245476) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235822244=765313092 :=
  positive_midpoint (a:=17206026240) (b:=17235822244) (c:=17265745920) (lo:=764050171) (mid:=765313092) (hi:=766582836) (u:=1262921) (v:=1269744) b704_1024 b1024_1344 (c704 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17223475200=764789650 :=
  positive_midpoint (a:=17206026240) (b:=17223475200) (c:=17235822244) (lo:=764050171) (mid:=764789650) (hi:=765313092) (u:=739479) (v:=523442) b704_896 b896_1024 (c704 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17217838370=764550390 :=
  positive_midpoint (a:=17206026240) (b:=17217838370) (c:=17223475200) (lo:=764050171) (mid:=764550390) (hi:=764789650) (u:=500219) (v:=239260) b704_832 b832_896 (c704 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17211924480=764300056 :=
  positive_midpoint (a:=17206026240) (b:=17211924480) (c:=17217838370) (lo:=764050171) (mid:=764300056) (hi:=764550390) (u:=249885) (v:=250334) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17229987840=765065876 :=
  positive_midpoint (a:=17223475200) (b:=17229987840) (c:=17235822244) (lo:=764789650) (mid:=765065876) (hi:=765313092) (u:=276226) (v:=247216) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17253949440=766082296 :=
  positive_midpoint (a:=17235822244) (b:=17253949440) (c:=17265745920) (lo:=765313092) (mid:=766082296) (hi:=766582836) (u:=769204) (v:=500540) b1024_1216 b1216_1344 (c1024 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17248174080=765837220 :=
  positive_midpoint (a:=17235822244) (b:=17248174080) (c:=17253949440) (lo:=765313092) (mid:=765837220) (hi:=766082296) (u:=524128) (v:=245076) b1024_1152 b1152_1216 (c1024 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17242181964=765582954 :=
  positive_midpoint (a:=17235822244) (b:=17242181964) (c:=17248174080) (lo:=765313092) (mid:=765582954) (hi:=765837220) (u:=269862) (v:=254266) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17259601920=766321848 :=
  positive_midpoint (a:=17253949440) (b:=17259601920) (c:=17265745920) (lo:=766082296) (mid:=766321848) (hi:=766582836) (u:=239552) (v:=260988) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17331978240=769392393 :=
  positive_midpoint (a:=17265745920) (b:=17331978240) (c:=17391697920) (lo:=766582836) (mid:=769392393) (hi:=771924412) (u:=2809557) (v:=2532019) b1344_2048 b2048_2688 (c1344 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17301995520=768120375 :=
  positive_midpoint (a:=17265745920) (b:=17301995520) (c:=17331978240) (lo:=766582836) (mid:=768120375) (hi:=769392393) (u:=1537539) (v:=1272018) b1344_1728 b1728_2048 (c1344 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17283903674=767352610 :=
  positive_midpoint (a:=17265745920) (b:=17283903674) (c:=17301995520) (lo:=766582836) (mid:=767352610) (hi:=768120375) (u:=769774) (v:=767765) b1344_1536 b1536_1728 (c1344 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17277911040=767098814 :=
  positive_midpoint (a:=17265745920) (b:=17277911040) (c:=17283903674) (lo:=766582836) (mid:=767098814) (hi:=767352610) (u:=515978) (v:=253796) b1344_1472 b1472_1536 (c1344 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17272022261=766849205 :=
  positive_midpoint (a:=17265745920) (b:=17272022261) (c:=17277911040) (lo:=766582836) (mid:=766849205) (hi:=767098814) (u:=266369) (v:=249609) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17295605760=767849117 :=
  positive_midpoint (a:=17283903674) (b:=17295605760) (c:=17301995520) (lo:=767352610) (mid:=767849117) (hi:=768120375) (u:=496507) (v:=271258) b1536_1664 b1664_1728 (c1536 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17289707520=767598628 :=
  positive_midpoint (a:=17283903674) (b:=17289707520) (c:=17295605760) (lo:=767352610) (mid:=767598628) (hi:=767849117) (u:=246018) (v:=250489) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17319936000=768881602 :=
  positive_midpoint (a:=17301995520) (b:=17319936000) (c:=17331978240) (lo:=768120375) (mid:=768881602) (hi:=769392393) (u:=761227) (v:=510791) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17314160640=768636428 :=
  positive_midpoint (a:=17301995520) (b:=17314160640) (c:=17319936000) (lo:=768120375) (mid:=768636428) (hi:=768881602) (u:=516053) (v:=245174) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17307770880=768365204 :=
  positive_midpoint (a:=17301995520) (b:=17307770880) (c:=17314160640) (lo:=768120375) (mid:=768365204) (hi:=768636428) (u:=244829) (v:=271224) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17325957120=769136918 :=
  positive_midpoint (a:=17319936000) (b:=17325957120) (c:=17331978240) (lo:=768881602) (mid:=769136918) (hi:=769392393) (u:=255316) (v:=255475) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17361715200=770653514 :=
  positive_midpoint (a:=17331978240) (b:=17361715200) (c:=17391697920) (lo:=769392393) (mid:=770653514) (hi:=771924412) (u:=1261121) (v:=1270898) b2048_2368 b2368_2688 (c2048 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17349695253=770143537 :=
  positive_midpoint (a:=17331978240) (b:=17349695253) (c:=17361715200) (lo:=769392393) (mid:=770143537) (hi:=770653514) (u:=751144) (v:=509977) b2048_2240 b2240_2368 (c2048 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17343897600=769897855 :=
  positive_midpoint (a:=17331978240) (b:=17343897600) (c:=17349695253) (lo:=769392393) (mid:=769897855) (hi:=770143537) (u:=505462) (v:=245682) b2048_2176 b2176_2240 (c2048 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17338490880=769669003 :=
  positive_midpoint (a:=17331978240) (b:=17338490880) (c:=17343897600) (lo:=769392393) (mid:=769669003) (hi:=769897855) (u:=276610) (v:=228852) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17355717581=770399012 :=
  positive_midpoint (a:=17349695253) (b:=17355717581) (c:=17361715200) (lo:=770143537) (mid:=770399012) (hi:=770653514) (u:=255475) (v:=254502) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17379532800=771408766 :=
  positive_midpoint (a:=17361715200) (b:=17379532800) (c:=17391697920) (lo:=770653514) (mid:=771408766) (hi:=771924412) (u:=755252) (v:=515646) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17373511680=771153308 :=
  positive_midpoint (a:=17361715200) (b:=17373511680) (c:=17379532800) (lo:=770653514) (mid:=771153308) (hi:=771408766) (u:=499794) (v:=255458) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17367736320=770908859 :=
  positive_midpoint (a:=17361715200) (b:=17367736320) (c:=17373511680) (lo:=770653514) (mid:=770908859) (hi:=771153308) (u:=255345) (v:=244449) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17385676800=771668960 :=
  positive_midpoint (a:=17379532800) (b:=17385676800) (c:=17391697920) (lo:=771408766) (mid:=771668960) (hi:=771924412) (u:=260194) (v:=255452) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17518264320=777291412 :=
  positive_midpoint (a:=17391697920) (b:=17518264320) (c:=17643724800) (lo:=771924412) (mid:=777291412) (hi:=782608710) (u:=5367000) (v:=5317298) b2688_4032 b4032_5360 (c2688 h0 h1) (c5360 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17458374870=774751162 :=
  positive_midpoint (a:=17391697920) (b:=17458374870) (c:=17518264320) (lo:=771924412) (mid:=774751162) (hi:=777291412) (u:=2826750) (v:=2540250) b2688_3392 b3392_4032 (c2688 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17428069999=773466329 :=
  positive_midpoint (a:=17391697920) (b:=17428069999) (c:=17458374870) (lo:=771924412) (mid:=773466329) (hi:=774751162) (u:=1541917) (v:=1284833) b2688_3072 b3072_3392 (c2688 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17410007040=772700380 :=
  positive_midpoint (a:=17391697920) (b:=17410007040) (c:=17428069999) (lo:=771924412) (mid:=772700380) (hi:=773466329) (u:=775968) (v:=765949) b2688_2880 b2880_3072 (c2688 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17403740160=772435137 :=
  positive_midpoint (a:=17391697920) (b:=17403740160) (c:=17410007040) (lo:=771924412) (mid:=772435137) (hi:=772700380) (u:=510725) (v:=265243) b2688_2816 b2816_2880 (c2688 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17397841920=772185315 :=
  positive_midpoint (a:=17391697920) (b:=17397841920) (c:=17403740160) (lo:=771924412) (mid:=772185315) (hi:=772435137) (u:=260903) (v:=249822) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17422300894=773221564 :=
  positive_midpoint (a:=17410007040) (b:=17422300894) (c:=17428069999) (lo:=772700380) (mid:=773221564) (hi:=773466329) (u:=521184) (v:=244765) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17416151040=772961074 :=
  positive_midpoint (a:=17410007040) (b:=17416151040) (c:=17422300894) (lo:=772700380) (mid:=772961074) (hi:=773221564) (u:=260694) (v:=260490) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17446379520=774243089 :=
  positive_midpoint (a:=17428069999) (b:=17446379520) (c:=17458374870) (lo:=773466329) (mid:=774243089) (hi:=774751162) (u:=776760) (v:=508073) b3072_3264 b3264_3392 (c3072 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17440235520=773982413 :=
  positive_midpoint (a:=17428069999) (b:=17440235520) (c:=17446379520) (lo:=773466329) (mid:=773982413) (hi:=774243089) (u:=516084) (v:=260676) b3072_3200 b3200_3264 (c3072 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17434460160=773737707 :=
  positive_midpoint (a:=17428069999) (b:=17434460160) (c:=17440235520) (lo:=773466329) (mid:=773737707) (hi:=773982413) (u:=271378) (v:=244706) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17452769280=774513522 :=
  positive_midpoint (a:=17446379520) (b:=17452769280) (c:=17458374870) (lo:=774243089) (mid:=774513522) (hi:=774751162) (u:=270433) (v:=237640) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17488035840=776009281 :=
  positive_midpoint (a:=17458374870) (b:=17488035840) (c:=17518264320) (lo:=774751162) (mid:=776009281) (hi:=777291412) (u:=1258119) (v:=1282131) b3392_3712 b3712_4032 (c3392 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17475993600=775498015 :=
  positive_midpoint (a:=17458374870) (b:=17475993600) (c:=17488035840) (lo:=774751162) (mid:=775498015) (hi:=776009281) (u:=746853) (v:=511266) b3392_3584 b3584_3712 (c3392 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17469849600=775237611 :=
  positive_midpoint (a:=17458374870) (b:=17469849600) (c:=17475993600) (lo:=774751162) (mid:=775237611) (hi:=775498015) (u:=486449) (v:=260404) b3392_3520 b3520_3584 (c3392 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17464228894=774999348 :=
  positive_midpoint (a:=17458374870) (b:=17464228894) (c:=17469849600) (lo:=774751162) (mid:=774999348) (hi:=775237611) (u:=248186) (v:=238263) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17481814543=775744794 :=
  positive_midpoint (a:=17475993600) (b:=17481814543) (c:=17488035840) (lo:=775498015) (mid:=775744794) (hi:=776009281) (u:=246779) (v:=264487) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17506344960=776785800 :=
  positive_midpoint (a:=17488035840) (b:=17506344960) (c:=17518264320) (lo:=776009281) (mid:=776785800) (hi:=777291412) (u:=776519) (v:=505612) b3712_3904 b3904_4032 (c3712 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17500323840=776530289 :=
  positive_midpoint (a:=17488035840) (b:=17500323840) (c:=17506344960) (lo:=776009281) (mid:=776530289) (hi:=776785800) (u:=521008) (v:=255511) b3712_3840 b3840_3904 (c3712 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17493811200=776254206 :=
  positive_midpoint (a:=17488035840) (b:=17493811200) (c:=17500323840) (lo:=776009281) (mid:=776254206) (hi:=776530289) (u:=244925) (v:=276083) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17512488960=777046199 :=
  positive_midpoint (a:=17506344960) (b:=17512488960) (c:=17518264320) (lo:=776785800) (mid:=777046199) (hi:=777291412) (u:=260399) (v:=245213) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4736 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17583882240=780072983 :=
  positive_midpoint (a:=17518264320) (b:=17583882240) (c:=17643724800) (lo:=777291412) (mid:=780072983) (hi:=782608710) (u:=2781571) (v:=2535727) b4032_4736 b4736_5360 (c4032 h0 h1) (c5360 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17553530880=778786258 :=
  positive_midpoint (a:=17518264320) (b:=17553530880) (c:=17583882240) (lo:=777291412) (mid:=778786258) (hi:=780072983) (u:=1494846) (v:=1286725) b4032_4416 b4416_4736 (c4032 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17536204800=778051652 :=
  positive_midpoint (a:=17518264320) (b:=17536204800) (c:=17553530880) (lo:=777291412) (mid:=778051652) (hi:=778786258) (u:=760240) (v:=734606) b4032_4224 b4224_4416 (c4032 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17529815040=777780793 :=
  positive_midpoint (a:=17518264320) (b:=17529815040) (c:=17536204800) (lo:=777291412) (mid:=777780793) (hi:=778051652) (u:=489381) (v:=270859) b4032_4160 b4160_4224 (c4032 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17524275503=777546484 :=
  positive_midpoint (a:=17518264320) (b:=17524275503) (c:=17529815040) (lo:=777291412) (mid:=777546484) (hi:=777780793) (u:=255072) (v:=234309) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17547892586=778547227 :=
  positive_midpoint (a:=17536204800) (b:=17547892586) (c:=17553530880) (lo:=778051652) (mid:=778547227) (hi:=778786258) (u:=495575) (v:=239031) b4224_4352 b4352_4416 (c4224 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17541980160=778296741 :=
  positive_midpoint (a:=17536204800) (b:=17541980160) (c:=17547892586) (lo:=778051652) (mid:=778296741) (hi:=778547227) (u:=245089) (v:=250486) b4224_4288 b4288_4352 (c4224 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17571840000=779562745 :=
  positive_midpoint (a:=17553530880) (b:=17571840000) (c:=17583882240) (lo:=778786258) (mid:=779562745) (hi:=780072983) (u:=776487) (v:=510238) b4416_4608 b4608_4736 (c4416 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17566187520=779322864 :=
  positive_midpoint (a:=17553530880) (b:=17566187520) (c:=17571840000) (lo:=778786258) (mid:=779322864) (hi:=779562745) (u:=536606) (v:=239881) b4416_4544 b4544_4608 (c4416 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17559552000=779041493 :=
  positive_midpoint (a:=17553530880) (b:=17559552000) (c:=17566187520) (lo:=778786258) (mid:=779041493) (hi:=779322864) (u:=255235) (v:=281371) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17577565402=779805604 :=
  positive_midpoint (a:=17571840000) (b:=17577565402) (c:=17583882240) (lo:=779562745) (mid:=779805604) (hi:=780072983) (u:=242859) (v:=267379) b4608_4672 b4672_4736 (c4608 h0 h1) (c4736 h0 h1) (by decide) (by decide)
theorem c5056 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17613987840=781349475 :=
  positive_midpoint (a:=17583882240) (b:=17613987840) (c:=17643724800) (lo:=780072983) (mid:=781349475) (hi:=782608710) (u:=1276492) (v:=1259235) b4736_5056 b5056_5360 (c4736 h0 h1) (c5360 h0 h1) (by decide) (by decide)
theorem c4928 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17602191360=780849762 :=
  positive_midpoint (a:=17583882240) (b:=17602191360) (c:=17613987840) (lo:=780072983) (mid:=780849762) (hi:=781349475) (u:=776779) (v:=499713) b4736_4928 b4928_5056 (c4736 h0 h1) (c5056 h0 h1) (by decide) (by decide)
theorem c4864 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17596416000=780604572 :=
  positive_midpoint (a:=17583882240) (b:=17596416000) (c:=17602191360) (lo:=780072983) (mid:=780604572) (hi:=780849762) (u:=531589) (v:=245190) b4736_4864 b4864_4928 (c4736 h0 h1) (c4928 h0 h1) (by decide) (by decide)
theorem c4800 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17590149120=780338885 :=
  positive_midpoint (a:=17583882240) (b:=17590149120) (c:=17596416000) (lo:=780072983) (mid:=780338885) (hi:=780604572) (u:=265902) (v:=265687) b4736_4800 b4800_4864 (c4736 h0 h1) (c4864 h0 h1) (by decide) (by decide)
theorem c4992 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17608089600=781099278 :=
  positive_midpoint (a:=17602191360) (b:=17608089600) (c:=17613987840) (lo:=780849762) (mid:=781099278) (hi:=781349475) (u:=249516) (v:=250197) b4928_4992 b4992_5056 (c4928 h0 h1) (c5056 h0 h1) (by decide) (by decide)
theorem c5248 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17632911360=782150884 :=
  positive_midpoint (a:=17613987840) (b:=17632911360) (c:=17643724800) (lo:=781349475) (mid:=782150884) (hi:=782608710) (u:=801409) (v:=457826) b5056_5248 b5248_5360 (c5056 h0 h1) (c5360 h0 h1) (by decide) (by decide)
theorem c5184 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17626275840=781869962 :=
  positive_midpoint (a:=17613987840) (b:=17626275840) (c:=17632911360) (lo:=781349475) (mid:=781869962) (hi:=782150884) (u:=520487) (v:=280922) b5056_5184 b5184_5248 (c5056 h0 h1) (c5248 h0 h1) (by decide) (by decide)
theorem c5120 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17620244957=781614544 :=
  positive_midpoint (a:=17613987840) (b:=17620244957) (c:=17626275840) (lo:=781349475) (mid:=781614544) (hi:=781869962) (u:=265069) (v:=255418) b5056_5120 b5120_5184 (c5056 h0 h1) (c5184 h0 h1) (by decide) (by decide)
theorem c5312 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17638686720=782395247 :=
  positive_midpoint (a:=17632911360) (b:=17638686720) (c:=17643724800) (lo:=782150884) (mid:=782395247) (hi:=782608710) (u:=244363) (v:=213463) b5248_5312 b5312_5360 (c5248 h0 h1) (c5360 h0 h1) (by decide) (by decide)
end ConfirmedCensus17140408320To17643724800
