module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25696788480To26200104960Bounds0
import ConfirmedCensus25696788480To26200104960Bounds1
import ConfirmedCensus25696788480To26200104960Bounds10
import ConfirmedCensus25696788480To26200104960Bounds11
import ConfirmedCensus25696788480To26200104960Bounds12
import ConfirmedCensus25696788480To26200104960Bounds13
import ConfirmedCensus25696788480To26200104960Bounds14
import ConfirmedCensus25696788480To26200104960Bounds15
import ConfirmedCensus25696788480To26200104960Bounds16
import ConfirmedCensus25696788480To26200104960Bounds17
import ConfirmedCensus25696788480To26200104960Bounds18
import ConfirmedCensus25696788480To26200104960Bounds19
import ConfirmedCensus25696788480To26200104960Bounds2
import ConfirmedCensus25696788480To26200104960Bounds20
import ConfirmedCensus25696788480To26200104960Bounds21
import ConfirmedCensus25696788480To26200104960Bounds22
import ConfirmedCensus25696788480To26200104960Bounds23
import ConfirmedCensus25696788480To26200104960Bounds24
import ConfirmedCensus25696788480To26200104960Bounds25
import ConfirmedCensus25696788480To26200104960Bounds26
import ConfirmedCensus25696788480To26200104960Bounds27
import ConfirmedCensus25696788480To26200104960Bounds28
import ConfirmedCensus25696788480To26200104960Bounds29
import ConfirmedCensus25696788480To26200104960Bounds3
import ConfirmedCensus25696788480To26200104960Bounds30
import ConfirmedCensus25696788480To26200104960Bounds31
import ConfirmedCensus25696788480To26200104960Bounds32
import ConfirmedCensus25696788480To26200104960Bounds33
import ConfirmedCensus25696788480To26200104960Bounds34
import ConfirmedCensus25696788480To26200104960Bounds35
import ConfirmedCensus25696788480To26200104960Bounds36
import ConfirmedCensus25696788480To26200104960Bounds37
import ConfirmedCensus25696788480To26200104960Bounds38
import ConfirmedCensus25696788480To26200104960Bounds39
import ConfirmedCensus25696788480To26200104960Bounds4
import ConfirmedCensus25696788480To26200104960Bounds40
import ConfirmedCensus25696788480To26200104960Bounds41
import ConfirmedCensus25696788480To26200104960Bounds42
import ConfirmedCensus25696788480To26200104960Bounds43
import ConfirmedCensus25696788480To26200104960Bounds44
import ConfirmedCensus25696788480To26200104960Bounds45
import ConfirmedCensus25696788480To26200104960Bounds46
import ConfirmedCensus25696788480To26200104960Bounds47
import ConfirmedCensus25696788480To26200104960Bounds48
import ConfirmedCensus25696788480To26200104960Bounds49
import ConfirmedCensus25696788480To26200104960Bounds5
import ConfirmedCensus25696788480To26200104960Bounds50
import ConfirmedCensus25696788480To26200104960Bounds51
import ConfirmedCensus25696788480To26200104960Bounds52
import ConfirmedCensus25696788480To26200104960Bounds53
import ConfirmedCensus25696788480To26200104960Bounds54
import ConfirmedCensus25696788480To26200104960Bounds55
import ConfirmedCensus25696788480To26200104960Bounds56
import ConfirmedCensus25696788480To26200104960Bounds57
import ConfirmedCensus25696788480To26200104960Bounds58
import ConfirmedCensus25696788480To26200104960Bounds59
import ConfirmedCensus25696788480To26200104960Bounds6
import ConfirmedCensus25696788480To26200104960Bounds60
import ConfirmedCensus25696788480To26200104960Bounds61
import ConfirmedCensus25696788480To26200104960Bounds62
import ConfirmedCensus25696788480To26200104960Bounds63
import ConfirmedCensus25696788480To26200104960Bounds64
import ConfirmedCensus25696788480To26200104960Bounds65
import ConfirmedCensus25696788480To26200104960Bounds66
import ConfirmedCensus25696788480To26200104960Bounds67
import ConfirmedCensus25696788480To26200104960Bounds68
import ConfirmedCensus25696788480To26200104960Bounds69
import ConfirmedCensus25696788480To26200104960Bounds7
import ConfirmedCensus25696788480To26200104960Bounds70
import ConfirmedCensus25696788480To26200104960Bounds71
import ConfirmedCensus25696788480To26200104960Bounds72
import ConfirmedCensus25696788480To26200104960Bounds8
import ConfirmedCensus25696788480To26200104960Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25696788480To26200104960
theorem b0_128 : Nat.count Nat.Prime 25696788480+568909 ≤ Nat.count Nat.Prime 25710428160 :=
  join_positive_delta (a:=25696788480) (b:=25703669760) (c:=25710428160) (u:=287104) (v:=281805) (w:=568909) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 25696788480+851036 ≤ Nat.count Nat.Prime 25717186560 :=
  join_positive_delta (a:=25696788480) (b:=25710428160) (c:=25717186560) (u:=568909) (v:=282127) (w:=851036) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 25717186560+568129 ≤ Nat.count Nat.Prime 25730826240 :=
  join_positive_delta (a:=25717186560) (b:=25724067840) (c:=25730826240) (u:=287094) (v:=281035) (w:=568129) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 25696788480+1419165 ≤ Nat.count Nat.Prime 25730826240 :=
  join_positive_delta (a:=25696788480) (b:=25717186560) (c:=25730826240) (u:=851036) (v:=568129) (w:=1419165) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 25730826240+589246 ≤ Nat.count Nat.Prime 25744957440 :=
  join_positive_delta (a:=25730826240) (b:=25738104492) (c:=25744957440) (u:=303732) (v:=285514) (w:=589246) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 25730826240+883529 ≤ Nat.count Nat.Prime 25752023466 :=
  join_positive_delta (a:=25730826240) (b:=25744957440) (c:=25752023466) (u:=589246) (v:=294283) (w:=883529) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 25752023466+561981 ≤ Nat.count Nat.Prime 25765478400 :=
  join_positive_delta (a:=25752023466) (b:=25758842880) (c:=25765478400) (u:=284824) (v:=277157) (w:=561981) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 25730826240+1445510 ≤ Nat.count Nat.Prime 25765478400 :=
  join_positive_delta (a:=25730826240) (b:=25752023466) (c:=25765478400) (u:=883529) (v:=561981) (w:=1445510) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 25696788480+2864675 ≤ Nat.count Nat.Prime 25765478400 :=
  join_positive_delta (a:=25696788480) (b:=25730826240) (c:=25765478400) (u:=1419165) (v:=1445510) (w:=2864675) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 25765478400+574065 ≤ Nat.count Nat.Prime 25779240960 :=
  join_positive_delta (a:=25765478400) (b:=25772482560) (c:=25779240960) (u:=292395) (v:=281670) (w:=574065) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 25765478400+882064 ≤ Nat.count Nat.Prime 25786613760 :=
  join_positive_delta (a:=25765478400) (b:=25779240960) (c:=25786613760) (u:=574065) (v:=307999) (w:=882064) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 25786613760+574043 ≤ Nat.count Nat.Prime 25800376320 :=
  join_positive_delta (a:=25786613760) (b:=25793495040) (c:=25800376320) (u:=286869) (v:=287174) (w:=574043) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 25765478400+1456107 ≤ Nat.count Nat.Prime 25800376320 :=
  join_positive_delta (a:=25765478400) (b:=25786613760) (c:=25800376320) (u:=882064) (v:=574043) (w:=1456107) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 25800376320+589175 ≤ Nat.count Nat.Prime 25814507520 :=
  join_positive_delta (a:=25800376320) (b:=25807380480) (c:=25814507520) (u:=292251) (v:=296924) (w:=589175) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 25814507520+578774 ≤ Nat.count Nat.Prime 25828392960 :=
  join_positive_delta (a:=25814507520) (b:=25821634560) (c:=25828392960) (u:=297010) (v:=281764) (w:=578774) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 25800376320+1167949 ≤ Nat.count Nat.Prime 25828392960 :=
  join_positive_delta (a:=25800376320) (b:=25814507520) (c:=25828392960) (u:=589175) (v:=578774) (w:=1167949) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 25765478400+2624056 ≤ Nat.count Nat.Prime 25828392960 :=
  join_positive_delta (a:=25765478400) (b:=25800376320) (c:=25828392960) (u:=1456107) (v:=1167949) (w:=2624056) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 25696788480+5488731 ≤ Nat.count Nat.Prime 25828392960 :=
  join_positive_delta (a:=25696788480) (b:=25765478400) (c:=25828392960) (u:=2864675) (v:=2624056) (w:=5488731) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 25828392960+569188 ≤ Nat.count Nat.Prime 25842032640 :=
  join_positive_delta (a:=25828392960) (b:=25835151360) (c:=25842032640) (u:=282550) (v:=286638) (w:=569188) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 25828392960+872159 ≤ Nat.count Nat.Prime 25849282560 :=
  join_positive_delta (a:=25828392960) (b:=25842032640) (c:=25849282560) (u:=569188) (v:=302971) (w:=872159) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 25849282560+588633 ≤ Nat.count Nat.Prime 25863384431 :=
  join_positive_delta (a:=25849282560) (b:=25856655360) (c:=25863384431) (u:=307556) (v:=281077) (w:=588633) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 25828392960+1460792 ≤ Nat.count Nat.Prime 25863384431 :=
  join_positive_delta (a:=25828392960) (b:=25849282560) (c:=25863384431) (u:=872159) (v:=588633) (w:=1460792) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 25863384431+579849 ≤ Nat.count Nat.Prime 25877299200 :=
  join_positive_delta (a:=25863384431) (b:=25870172160) (c:=25877299200) (u:=282996) (v:=296853) (w:=579849) b1536_1600 b1600_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 25877299200+553236 ≤ Nat.count Nat.Prime 25890570240 :=
  join_positive_delta (a:=25877299200) (b:=25883811840) (c:=25890570240) (u:=271638) (v:=281598) (w:=553236) b1664_1728 b1728_1792 (by decide)
theorem b1536_1792 : Nat.count Nat.Prime 25863384431+1133085 ≤ Nat.count Nat.Prime 25890570240 :=
  join_positive_delta (a:=25863384431) (b:=25877299200) (c:=25890570240) (u:=579849) (v:=553236) (w:=1133085) b1536_1664 b1664_1792 (by decide)
theorem b1216_1792 : Nat.count Nat.Prime 25828392960+2593877 ≤ Nat.count Nat.Prime 25890570240 :=
  join_positive_delta (a:=25828392960) (b:=25863384431) (c:=25890570240) (u:=1460792) (v:=1133085) (w:=2593877) b1216_1536 b1536_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 25890570240+559166 ≤ Nat.count Nat.Prime 25903984292 :=
  join_positive_delta (a:=25890570240) (b:=25897205760) (c:=25903984292) (u:=276607) (v:=282559) (w:=559166) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 25890570240+850799 ≤ Nat.count Nat.Prime 25910968320 :=
  join_positive_delta (a:=25890570240) (b:=25903984292) (c:=25910968320) (u:=559166) (v:=291633) (w:=850799) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 25910968320+574386 ≤ Nat.count Nat.Prime 25924730880 :=
  join_positive_delta (a:=25910968320) (b:=25917849600) (c:=25924730880) (u:=287252) (v:=287134) (w:=574386) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 25890570240+1425185 ≤ Nat.count Nat.Prime 25924730880 :=
  join_positive_delta (a:=25890570240) (b:=25910968320) (c:=25924730880) (u:=850799) (v:=574386) (w:=1425185) b1792_1984 b1984_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 25924730880+568678 ≤ Nat.count Nat.Prime 25938370560 :=
  join_positive_delta (a:=25924730880) (b:=25931857920) (c:=25938370560) (u:=297404) (v:=271274) (w:=568678) b2112_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 25938370560+578733 ≤ Nat.count Nat.Prime 25952256000 :=
  join_positive_delta (a:=25938370560) (b:=25945497600) (c:=25952256000) (u:=296912) (v:=281821) (w:=578733) b2240_2304 b2304_2368 (by decide)
theorem b2112_2368 : Nat.count Nat.Prime 25924730880+1147411 ≤ Nat.count Nat.Prime 25952256000 :=
  join_positive_delta (a:=25924730880) (b:=25938370560) (c:=25952256000) (u:=568678) (v:=578733) (w:=1147411) b2112_2240 b2240_2368 (by decide)
theorem b1792_2368 : Nat.count Nat.Prime 25890570240+2572596 ≤ Nat.count Nat.Prime 25952256000 :=
  join_positive_delta (a:=25890570240) (b:=25924730880) (c:=25952256000) (u:=1425185) (v:=1147411) (w:=2572596) b1792_2112 b2112_2368 (by decide)
theorem b1216_2368 : Nat.count Nat.Prime 25828392960+5166473 ≤ Nat.count Nat.Prime 25952256000 :=
  join_positive_delta (a:=25828392960) (b:=25890570240) (c:=25952256000) (u:=2593877) (v:=2572596) (w:=5166473) b1216_1792 b1792_2368 (by decide)
theorem b0_2368 : Nat.count Nat.Prime 25696788480+10655204 ≤ Nat.count Nat.Prime 25952256000 :=
  join_positive_delta (a:=25696788480) (b:=25828392960) (c:=25952256000) (u:=5488731) (v:=5166473) (w:=10655204) b0_1216 b1216_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 25952256000+568934 ≤ Nat.count Nat.Prime 25965895680 :=
  join_positive_delta (a:=25952256000) (b:=25959137280) (c:=25965895680) (u:=287042) (v:=281892) (w:=568934) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 25952256000+856288 ≤ Nat.count Nat.Prime 25972776960 :=
  join_positive_delta (a:=25952256000) (b:=25965895680) (c:=25972776960) (u:=568934) (v:=287354) (w:=856288) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 25972776960+578548 ≤ Nat.count Nat.Prime 25986662400 :=
  join_positive_delta (a:=25972776960) (b:=25979896756) (c:=25986662400) (u:=296690) (v:=281858) (w:=578548) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 25952256000+1434836 ≤ Nat.count Nat.Prime 25986662400 :=
  join_positive_delta (a:=25952256000) (b:=25972776960) (c:=25986662400) (u:=856288) (v:=578548) (w:=1434836) b2368_2560 b2560_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 25986662400+579204 ≤ Nat.count Nat.Prime 26000547840 :=
  join_positive_delta (a:=25986662400) (b:=25993666560) (c:=26000547840) (u:=291959) (v:=287245) (w:=579204) b2688_2752 b2752_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 26000547840+576184 ≤ Nat.count Nat.Prime 26014365133 :=
  join_positive_delta (a:=26000547840) (b:=26007552000) (c:=26014365133) (u:=292048) (v:=284136) (w:=576184) b2816_2880 b2880_2944 (by decide)
theorem b2688_2944 : Nat.count Nat.Prime 25986662400+1155388 ≤ Nat.count Nat.Prime 26014365133 :=
  join_positive_delta (a:=25986662400) (b:=26000547840) (c:=26014365133) (u:=579204) (v:=576184) (w:=1155388) b2688_2816 b2816_2944 (by decide)
theorem b2368_2944 : Nat.count Nat.Prime 25952256000+2590224 ≤ Nat.count Nat.Prime 26014365133 :=
  join_positive_delta (a:=25952256000) (b:=25986662400) (c:=26014365133) (u:=1434836) (v:=1155388) (w:=2590224) b2368_2688 b2688_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 26014365133+566597 ≤ Nat.count Nat.Prime 26027950080 :=
  join_positive_delta (a:=26014365133) (b:=26021314560) (c:=26027950080) (u:=289733) (v:=276864) (w:=566597) b2944_3008 b3008_3072 (by decide)
theorem b2944_3136 : Nat.count Nat.Prime 26014365133+848326 ≤ Nat.count Nat.Prime 26034708480 :=
  join_positive_delta (a:=26014365133) (b:=26027950080) (c:=26034708480) (u:=566597) (v:=281729) (w:=848326) b2944_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 26034708480+568017 ≤ Nat.count Nat.Prime 26048348160 :=
  join_positive_delta (a:=26034708480) (b:=26041598851) (c:=26048348160) (u:=286708) (v:=281309) (w:=568017) b3136_3200 b3200_3264 (by decide)
theorem b2944_3264 : Nat.count Nat.Prime 26014365133+1416343 ≤ Nat.count Nat.Prime 26048348160 :=
  join_positive_delta (a:=26014365133) (b:=26034708480) (c:=26048348160) (u:=848326) (v:=568017) (w:=1416343) b2944_3136 b3136_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 26048348160+573602 ≤ Nat.count Nat.Prime 26062110720 :=
  join_positive_delta (a:=26048348160) (b:=26055229440) (c:=26062110720) (u:=286900) (v:=286702) (w:=573602) b3264_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 26062110720+558862 ≤ Nat.count Nat.Prime 26075504640 :=
  join_positive_delta (a:=26062110720) (b:=26068623360) (c:=26075504640) (u:=271769) (v:=287093) (w:=558862) b3392_3456 b3456_3520 (by decide)
theorem b3264_3520 : Nat.count Nat.Prime 26048348160+1132464 ≤ Nat.count Nat.Prime 26075504640 :=
  join_positive_delta (a:=26048348160) (b:=26062110720) (c:=26075504640) (u:=573602) (v:=558862) (w:=1132464) b3264_3392 b3392_3520 (by decide)
theorem b2944_3520 : Nat.count Nat.Prime 26014365133+2548807 ≤ Nat.count Nat.Prime 26075504640 :=
  join_positive_delta (a:=26014365133) (b:=26048348160) (c:=26075504640) (u:=1416343) (v:=1132464) (w:=2548807) b2944_3264 b3264_3520 (by decide)
theorem b2368_3520 : Nat.count Nat.Prime 25952256000+5139031 ≤ Nat.count Nat.Prime 26075504640 :=
  join_positive_delta (a:=25952256000) (b:=26014365133) (c:=26075504640) (u:=2590224) (v:=2548807) (w:=5139031) b2368_2944 b2944_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 26075504640+589253 ≤ Nat.count Nat.Prime 26089635840 :=
  join_positive_delta (a:=26075504640) (b:=26082508800) (c:=26089635840) (u:=291831) (v:=297422) (w:=589253) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 26075504640+886345 ≤ Nat.count Nat.Prime 26096762880 :=
  join_positive_delta (a:=26075504640) (b:=26089635840) (c:=26096762880) (u:=589253) (v:=297092) (w:=886345) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 26096762880+559044 ≤ Nat.count Nat.Prime 26110156800 :=
  join_positive_delta (a:=26096762880) (b:=26103521280) (c:=26110156800) (u:=282049) (v:=276995) (w:=559044) b3712_3776 b3776_3840 (by decide)
theorem b3520_3840 : Nat.count Nat.Prime 26075504640+1445389 ≤ Nat.count Nat.Prime 26110156800 :=
  join_positive_delta (a:=26075504640) (b:=26096762880) (c:=26110156800) (u:=886345) (v:=559044) (w:=1445389) b3520_3712 b3712_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 26110156800+578791 ≤ Nat.count Nat.Prime 26124042240 :=
  join_positive_delta (a:=26110156800) (b:=26117406720) (c:=26124042240) (u:=302281) (v:=276510) (w:=578791) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 26124042240+568445 ≤ Nat.count Nat.Prime 26137681920 :=
  join_positive_delta (a:=26124042240) (b:=26130677760) (c:=26137681920) (u:=276672) (v:=291773) (w:=568445) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 26110156800+1147236 ≤ Nat.count Nat.Prime 26137681920 :=
  join_positive_delta (a:=26110156800) (b:=26124042240) (c:=26137681920) (u:=578791) (v:=568445) (w:=1147236) b3840_3968 b3968_4096 (by decide)
theorem b3520_4096 : Nat.count Nat.Prime 26075504640+2592625 ≤ Nat.count Nat.Prime 26137681920 :=
  join_positive_delta (a:=26075504640) (b:=26110156800) (c:=26137681920) (u:=1445389) (v:=1147236) (w:=2592625) b3520_3840 b3840_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 26137681920+573470 ≤ Nat.count Nat.Prime 26151444480 :=
  join_positive_delta (a:=26137681920) (b:=26144269307) (c:=26151444480) (u:=274207) (v:=299263) (w:=573470) b4096_4160 b4160_4224 (by decide)
theorem b4096_4288 : Nat.count Nat.Prime 26137681920+870633 ≤ Nat.count Nat.Prime 26158571520 :=
  join_positive_delta (a:=26137681920) (b:=26151444480) (c:=26158571520) (u:=573470) (v:=297163) (w:=870633) b4096_4224 b4224_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 26158571520+594396 ≤ Nat.count Nat.Prime 26172825600 :=
  join_positive_delta (a:=26158571520) (b:=26165575680) (c:=26172825600) (u:=292212) (v:=302184) (w:=594396) b4288_4352 b4352_4416 (by decide)
theorem b4096_4416 : Nat.count Nat.Prime 26137681920+1465029 ≤ Nat.count Nat.Prime 26172825600 :=
  join_positive_delta (a:=26137681920) (b:=26158571520) (c:=26172825600) (u:=870633) (v:=594396) (w:=1465029) b4096_4288 b4288_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 26172825600+578997 ≤ Nat.count Nat.Prime 26186711040 :=
  join_positive_delta (a:=26172825600) (b:=26179584000) (c:=26186711040) (u:=281716) (v:=297281) (w:=578997) b4416_4480 b4480_4544 (by decide)
theorem b4544_4667 : Nat.count Nat.Prime 26186711040+558080 ≤ Nat.count Nat.Prime 26200104960 :=
  join_positive_delta (a:=26186711040) (b:=26193838080) (c:=26200104960) (u:=297322) (v:=260758) (w:=558080) b4544_4608 b4608_4667 (by decide)
theorem b4416_4667 : Nat.count Nat.Prime 26172825600+1137077 ≤ Nat.count Nat.Prime 26200104960 :=
  join_positive_delta (a:=26172825600) (b:=26186711040) (c:=26200104960) (u:=578997) (v:=558080) (w:=1137077) b4416_4544 b4544_4667 (by decide)
theorem b4096_4667 : Nat.count Nat.Prime 26137681920+2602106 ≤ Nat.count Nat.Prime 26200104960 :=
  join_positive_delta (a:=26137681920) (b:=26172825600) (c:=26200104960) (u:=1465029) (v:=1137077) (w:=2602106) b4096_4416 b4416_4667 (by decide)
theorem b3520_4667 : Nat.count Nat.Prime 26075504640+5194731 ≤ Nat.count Nat.Prime 26200104960 :=
  join_positive_delta (a:=26075504640) (b:=26137681920) (c:=26200104960) (u:=2592625) (v:=2602106) (w:=5194731) b3520_4096 b4096_4667 (by decide)
theorem b2368_4667 : Nat.count Nat.Prime 25952256000+10333762 ≤ Nat.count Nat.Prime 26200104960 :=
  join_positive_delta (a:=25952256000) (b:=26075504640) (c:=26200104960) (u:=5139031) (v:=5194731) (w:=10333762) b2368_3520 b3520_4667 (by decide)
theorem b0_4667 : Nat.count Nat.Prime 25696788480+20988966 ≤ Nat.count Nat.Prime 26200104960 :=
  join_positive_delta (a:=25696788480) (b:=25952256000) (c:=26200104960) (u:=10655204) (v:=10333762) (w:=20988966) b0_2368 b2368_4667 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25696788480=1121071496 := h0
theorem c4667 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26200104960=1142060462 := h1
theorem c2368 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25952256000=1131726700 :=
  positive_midpoint (a:=25696788480) (b:=25952256000) (c:=26200104960) (lo:=1121071496) (mid:=1131726700) (hi:=1142060462) (u:=10655204) (v:=10333762) b0_2368 b2368_4667 (c0 h0 h1) (c4667 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25828392960=1126560227 :=
  positive_midpoint (a:=25696788480) (b:=25828392960) (c:=25952256000) (lo:=1121071496) (mid:=1126560227) (hi:=1131726700) (u:=5488731) (v:=5166473) b0_1216 b1216_2368 (c0 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25765478400=1123936171 :=
  positive_midpoint (a:=25696788480) (b:=25765478400) (c:=25828392960) (lo:=1121071496) (mid:=1123936171) (hi:=1126560227) (u:=2864675) (v:=2624056) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25730826240=1122490661 :=
  positive_midpoint (a:=25696788480) (b:=25730826240) (c:=25765478400) (lo:=1121071496) (mid:=1122490661) (hi:=1123936171) (u:=1419165) (v:=1445510) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717186560=1121922532 :=
  positive_midpoint (a:=25696788480) (b:=25717186560) (c:=25730826240) (lo:=1121071496) (mid:=1121922532) (hi:=1122490661) (u:=851036) (v:=568129) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710428160=1121640405 :=
  positive_midpoint (a:=25696788480) (b:=25710428160) (c:=25717186560) (lo:=1121071496) (mid:=1121640405) (hi:=1121922532) (u:=568909) (v:=282127) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703669760=1121358600 :=
  positive_midpoint (a:=25696788480) (b:=25703669760) (c:=25710428160) (lo:=1121071496) (mid:=1121358600) (hi:=1121640405) (u:=287104) (v:=281805) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25724067840=1122209626 :=
  positive_midpoint (a:=25717186560) (b:=25724067840) (c:=25730826240) (lo:=1121922532) (mid:=1122209626) (hi:=1122490661) (u:=287094) (v:=281035) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25752023466=1123374190 :=
  positive_midpoint (a:=25730826240) (b:=25752023466) (c:=25765478400) (lo:=1122490661) (mid:=1123374190) (hi:=1123936171) (u:=883529) (v:=561981) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25744957440=1123079907 :=
  positive_midpoint (a:=25730826240) (b:=25744957440) (c:=25752023466) (lo:=1122490661) (mid:=1123079907) (hi:=1123374190) (u:=589246) (v:=294283) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25738104492=1122794393 :=
  positive_midpoint (a:=25730826240) (b:=25738104492) (c:=25744957440) (lo:=1122490661) (mid:=1122794393) (hi:=1123079907) (u:=303732) (v:=285514) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25758842880=1123659014 :=
  positive_midpoint (a:=25752023466) (b:=25758842880) (c:=25765478400) (lo:=1123374190) (mid:=1123659014) (hi:=1123936171) (u:=284824) (v:=277157) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25800376320=1125392278 :=
  positive_midpoint (a:=25765478400) (b:=25800376320) (c:=25828392960) (lo:=1123936171) (mid:=1125392278) (hi:=1126560227) (u:=1456107) (v:=1167949) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25786613760=1124818235 :=
  positive_midpoint (a:=25765478400) (b:=25786613760) (c:=25800376320) (lo:=1123936171) (mid:=1124818235) (hi:=1125392278) (u:=882064) (v:=574043) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25779240960=1124510236 :=
  positive_midpoint (a:=25765478400) (b:=25779240960) (c:=25786613760) (lo:=1123936171) (mid:=1124510236) (hi:=1124818235) (u:=574065) (v:=307999) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25772482560=1124228566 :=
  positive_midpoint (a:=25765478400) (b:=25772482560) (c:=25779240960) (lo:=1123936171) (mid:=1124228566) (hi:=1124510236) (u:=292395) (v:=281670) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25793495040=1125105104 :=
  positive_midpoint (a:=25786613760) (b:=25793495040) (c:=25800376320) (lo:=1124818235) (mid:=1125105104) (hi:=1125392278) (u:=286869) (v:=287174) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25814507520=1125981453 :=
  positive_midpoint (a:=25800376320) (b:=25814507520) (c:=25828392960) (lo:=1125392278) (mid:=1125981453) (hi:=1126560227) (u:=589175) (v:=578774) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25807380480=1125684529 :=
  positive_midpoint (a:=25800376320) (b:=25807380480) (c:=25814507520) (lo:=1125392278) (mid:=1125684529) (hi:=1125981453) (u:=292251) (v:=296924) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25821634560=1126278463 :=
  positive_midpoint (a:=25814507520) (b:=25821634560) (c:=25828392960) (lo:=1125981453) (mid:=1126278463) (hi:=1126560227) (u:=297010) (v:=281764) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25890570240=1129154104 :=
  positive_midpoint (a:=25828392960) (b:=25890570240) (c:=25952256000) (lo:=1126560227) (mid:=1129154104) (hi:=1131726700) (u:=2593877) (v:=2572596) b1216_1792 b1792_2368 (c1216 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25863384431=1128021019 :=
  positive_midpoint (a:=25828392960) (b:=25863384431) (c:=25890570240) (lo:=1126560227) (mid:=1128021019) (hi:=1129154104) (u:=1460792) (v:=1133085) b1216_1536 b1536_1792 (c1216 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25849282560=1127432386 :=
  positive_midpoint (a:=25828392960) (b:=25849282560) (c:=25863384431) (lo:=1126560227) (mid:=1127432386) (hi:=1128021019) (u:=872159) (v:=588633) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25842032640=1127129415 :=
  positive_midpoint (a:=25828392960) (b:=25842032640) (c:=25849282560) (lo:=1126560227) (mid:=1127129415) (hi:=1127432386) (u:=569188) (v:=302971) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25835151360=1126842777 :=
  positive_midpoint (a:=25828392960) (b:=25835151360) (c:=25842032640) (lo:=1126560227) (mid:=1126842777) (hi:=1127129415) (u:=282550) (v:=286638) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25856655360=1127739942 :=
  positive_midpoint (a:=25849282560) (b:=25856655360) (c:=25863384431) (lo:=1127432386) (mid:=1127739942) (hi:=1128021019) (u:=307556) (v:=281077) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25877299200=1128600868 :=
  positive_midpoint (a:=25863384431) (b:=25877299200) (c:=25890570240) (lo:=1128021019) (mid:=1128600868) (hi:=1129154104) (u:=579849) (v:=553236) b1536_1664 b1664_1792 (c1536 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25870172160=1128304015 :=
  positive_midpoint (a:=25863384431) (b:=25870172160) (c:=25877299200) (lo:=1128021019) (mid:=1128304015) (hi:=1128600868) (u:=282996) (v:=296853) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25883811840=1128872506 :=
  positive_midpoint (a:=25877299200) (b:=25883811840) (c:=25890570240) (lo:=1128600868) (mid:=1128872506) (hi:=1129154104) (u:=271638) (v:=281598) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25924730880=1130579289 :=
  positive_midpoint (a:=25890570240) (b:=25924730880) (c:=25952256000) (lo:=1129154104) (mid:=1130579289) (hi:=1131726700) (u:=1425185) (v:=1147411) b1792_2112 b2112_2368 (c1792 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25910968320=1130004903 :=
  positive_midpoint (a:=25890570240) (b:=25910968320) (c:=25924730880) (lo:=1129154104) (mid:=1130004903) (hi:=1130579289) (u:=850799) (v:=574386) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25903984292=1129713270 :=
  positive_midpoint (a:=25890570240) (b:=25903984292) (c:=25910968320) (lo:=1129154104) (mid:=1129713270) (hi:=1130004903) (u:=559166) (v:=291633) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25897205760=1129430711 :=
  positive_midpoint (a:=25890570240) (b:=25897205760) (c:=25903984292) (lo:=1129154104) (mid:=1129430711) (hi:=1129713270) (u:=276607) (v:=282559) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25917849600=1130292155 :=
  positive_midpoint (a:=25910968320) (b:=25917849600) (c:=25924730880) (lo:=1130004903) (mid:=1130292155) (hi:=1130579289) (u:=287252) (v:=287134) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25938370560=1131147967 :=
  positive_midpoint (a:=25924730880) (b:=25938370560) (c:=25952256000) (lo:=1130579289) (mid:=1131147967) (hi:=1131726700) (u:=568678) (v:=578733) b2112_2240 b2240_2368 (c2112 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25931857920=1130876693 :=
  positive_midpoint (a:=25924730880) (b:=25931857920) (c:=25938370560) (lo:=1130579289) (mid:=1130876693) (hi:=1131147967) (u:=297404) (v:=271274) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25945497600=1131444879 :=
  positive_midpoint (a:=25938370560) (b:=25945497600) (c:=25952256000) (lo:=1131147967) (mid:=1131444879) (hi:=1131726700) (u:=296912) (v:=281821) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26075504640=1136865731 :=
  positive_midpoint (a:=25952256000) (b:=26075504640) (c:=26200104960) (lo:=1131726700) (mid:=1136865731) (hi:=1142060462) (u:=5139031) (v:=5194731) b2368_3520 b3520_4667 (c2368 h0 h1) (c4667 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26014365133=1134316924 :=
  positive_midpoint (a:=25952256000) (b:=26014365133) (c:=26075504640) (lo:=1131726700) (mid:=1134316924) (hi:=1136865731) (u:=2590224) (v:=2548807) b2368_2944 b2944_3520 (c2368 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25986662400=1133161536 :=
  positive_midpoint (a:=25952256000) (b:=25986662400) (c:=26014365133) (lo:=1131726700) (mid:=1133161536) (hi:=1134316924) (u:=1434836) (v:=1155388) b2368_2688 b2688_2944 (c2368 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25972776960=1132582988 :=
  positive_midpoint (a:=25952256000) (b:=25972776960) (c:=25986662400) (lo:=1131726700) (mid:=1132582988) (hi:=1133161536) (u:=856288) (v:=578548) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25965895680=1132295634 :=
  positive_midpoint (a:=25952256000) (b:=25965895680) (c:=25972776960) (lo:=1131726700) (mid:=1132295634) (hi:=1132582988) (u:=568934) (v:=287354) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25959137280=1132013742 :=
  positive_midpoint (a:=25952256000) (b:=25959137280) (c:=25965895680) (lo:=1131726700) (mid:=1132013742) (hi:=1132295634) (u:=287042) (v:=281892) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25979896756=1132879678 :=
  positive_midpoint (a:=25972776960) (b:=25979896756) (c:=25986662400) (lo:=1132582988) (mid:=1132879678) (hi:=1133161536) (u:=296690) (v:=281858) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26000547840=1133740740 :=
  positive_midpoint (a:=25986662400) (b:=26000547840) (c:=26014365133) (lo:=1133161536) (mid:=1133740740) (hi:=1134316924) (u:=579204) (v:=576184) b2688_2816 b2816_2944 (c2688 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25993666560=1133453495 :=
  positive_midpoint (a:=25986662400) (b:=25993666560) (c:=26000547840) (lo:=1133161536) (mid:=1133453495) (hi:=1133740740) (u:=291959) (v:=287245) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26007552000=1134032788 :=
  positive_midpoint (a:=26000547840) (b:=26007552000) (c:=26014365133) (lo:=1133740740) (mid:=1134032788) (hi:=1134316924) (u:=292048) (v:=284136) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26048348160=1135733267 :=
  positive_midpoint (a:=26014365133) (b:=26048348160) (c:=26075504640) (lo:=1134316924) (mid:=1135733267) (hi:=1136865731) (u:=1416343) (v:=1132464) b2944_3264 b3264_3520 (c2944 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26034708480=1135165250 :=
  positive_midpoint (a:=26014365133) (b:=26034708480) (c:=26048348160) (lo:=1134316924) (mid:=1135165250) (hi:=1135733267) (u:=848326) (v:=568017) b2944_3136 b3136_3264 (c2944 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26027950080=1134883521 :=
  positive_midpoint (a:=26014365133) (b:=26027950080) (c:=26034708480) (lo:=1134316924) (mid:=1134883521) (hi:=1135165250) (u:=566597) (v:=281729) b2944_3072 b3072_3136 (c2944 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26021314560=1134606657 :=
  positive_midpoint (a:=26014365133) (b:=26021314560) (c:=26027950080) (lo:=1134316924) (mid:=1134606657) (hi:=1134883521) (u:=289733) (v:=276864) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26041598851=1135451958 :=
  positive_midpoint (a:=26034708480) (b:=26041598851) (c:=26048348160) (lo:=1135165250) (mid:=1135451958) (hi:=1135733267) (u:=286708) (v:=281309) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26062110720=1136306869 :=
  positive_midpoint (a:=26048348160) (b:=26062110720) (c:=26075504640) (lo:=1135733267) (mid:=1136306869) (hi:=1136865731) (u:=573602) (v:=558862) b3264_3392 b3392_3520 (c3264 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26055229440=1136020167 :=
  positive_midpoint (a:=26048348160) (b:=26055229440) (c:=26062110720) (lo:=1135733267) (mid:=1136020167) (hi:=1136306869) (u:=286900) (v:=286702) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26068623360=1136578638 :=
  positive_midpoint (a:=26062110720) (b:=26068623360) (c:=26075504640) (lo:=1136306869) (mid:=1136578638) (hi:=1136865731) (u:=271769) (v:=287093) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26137681920=1139458356 :=
  positive_midpoint (a:=26075504640) (b:=26137681920) (c:=26200104960) (lo:=1136865731) (mid:=1139458356) (hi:=1142060462) (u:=2592625) (v:=2602106) b3520_4096 b4096_4667 (c3520 h0 h1) (c4667 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26110156800=1138311120 :=
  positive_midpoint (a:=26075504640) (b:=26110156800) (c:=26137681920) (lo:=1136865731) (mid:=1138311120) (hi:=1139458356) (u:=1445389) (v:=1147236) b3520_3840 b3840_4096 (c3520 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26096762880=1137752076 :=
  positive_midpoint (a:=26075504640) (b:=26096762880) (c:=26110156800) (lo:=1136865731) (mid:=1137752076) (hi:=1138311120) (u:=886345) (v:=559044) b3520_3712 b3712_3840 (c3520 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26089635840=1137454984 :=
  positive_midpoint (a:=26075504640) (b:=26089635840) (c:=26096762880) (lo:=1136865731) (mid:=1137454984) (hi:=1137752076) (u:=589253) (v:=297092) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26082508800=1137157562 :=
  positive_midpoint (a:=26075504640) (b:=26082508800) (c:=26089635840) (lo:=1136865731) (mid:=1137157562) (hi:=1137454984) (u:=291831) (v:=297422) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26103521280=1138034125 :=
  positive_midpoint (a:=26096762880) (b:=26103521280) (c:=26110156800) (lo:=1137752076) (mid:=1138034125) (hi:=1138311120) (u:=282049) (v:=276995) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26124042240=1138889911 :=
  positive_midpoint (a:=26110156800) (b:=26124042240) (c:=26137681920) (lo:=1138311120) (mid:=1138889911) (hi:=1139458356) (u:=578791) (v:=568445) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26117406720=1138613401 :=
  positive_midpoint (a:=26110156800) (b:=26117406720) (c:=26124042240) (lo:=1138311120) (mid:=1138613401) (hi:=1138889911) (u:=302281) (v:=276510) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26130677760=1139166583 :=
  positive_midpoint (a:=26124042240) (b:=26130677760) (c:=26137681920) (lo:=1138889911) (mid:=1139166583) (hi:=1139458356) (u:=276672) (v:=291773) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26172825600=1140923385 :=
  positive_midpoint (a:=26137681920) (b:=26172825600) (c:=26200104960) (lo:=1139458356) (mid:=1140923385) (hi:=1142060462) (u:=1465029) (v:=1137077) b4096_4416 b4416_4667 (c4096 h0 h1) (c4667 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26158571520=1140328989 :=
  positive_midpoint (a:=26137681920) (b:=26158571520) (c:=26172825600) (lo:=1139458356) (mid:=1140328989) (hi:=1140923385) (u:=870633) (v:=594396) b4096_4288 b4288_4416 (c4096 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26151444480=1140031826 :=
  positive_midpoint (a:=26137681920) (b:=26151444480) (c:=26158571520) (lo:=1139458356) (mid:=1140031826) (hi:=1140328989) (u:=573470) (v:=297163) b4096_4224 b4224_4288 (c4096 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26144269307=1139732563 :=
  positive_midpoint (a:=26137681920) (b:=26144269307) (c:=26151444480) (lo:=1139458356) (mid:=1139732563) (hi:=1140031826) (u:=274207) (v:=299263) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26165575680=1140621201 :=
  positive_midpoint (a:=26158571520) (b:=26165575680) (c:=26172825600) (lo:=1140328989) (mid:=1140621201) (hi:=1140923385) (u:=292212) (v:=302184) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26186711040=1141502382 :=
  positive_midpoint (a:=26172825600) (b:=26186711040) (c:=26200104960) (lo:=1140923385) (mid:=1141502382) (hi:=1142060462) (u:=578997) (v:=558080) b4416_4544 b4544_4667 (c4416 h0 h1) (c4667 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26179584000=1141205101 :=
  positive_midpoint (a:=26172825600) (b:=26179584000) (c:=26186711040) (lo:=1140923385) (mid:=1141205101) (hi:=1141502382) (u:=281716) (v:=297281) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 26193838080=1141799704 :=
  positive_midpoint (a:=26186711040) (b:=26193838080) (c:=26200104960) (lo:=1141502382) (mid:=1141799704) (hi:=1142060462) (u:=297322) (v:=260758) b4544_4608 b4608_4667 (c4544 h0 h1) (c4667 h0 h1) (by decide) (by decide)
end ConfirmedCensus25696788480To26200104960
