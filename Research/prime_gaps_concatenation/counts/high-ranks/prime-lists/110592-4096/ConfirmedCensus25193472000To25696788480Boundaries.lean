module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Bounds0
import ConfirmedCensus25193472000To25696788480Bounds1
import ConfirmedCensus25193472000To25696788480Bounds10
import ConfirmedCensus25193472000To25696788480Bounds11
import ConfirmedCensus25193472000To25696788480Bounds12
import ConfirmedCensus25193472000To25696788480Bounds13
import ConfirmedCensus25193472000To25696788480Bounds14
import ConfirmedCensus25193472000To25696788480Bounds15
import ConfirmedCensus25193472000To25696788480Bounds16
import ConfirmedCensus25193472000To25696788480Bounds17
import ConfirmedCensus25193472000To25696788480Bounds18
import ConfirmedCensus25193472000To25696788480Bounds19
import ConfirmedCensus25193472000To25696788480Bounds2
import ConfirmedCensus25193472000To25696788480Bounds20
import ConfirmedCensus25193472000To25696788480Bounds21
import ConfirmedCensus25193472000To25696788480Bounds22
import ConfirmedCensus25193472000To25696788480Bounds23
import ConfirmedCensus25193472000To25696788480Bounds24
import ConfirmedCensus25193472000To25696788480Bounds25
import ConfirmedCensus25193472000To25696788480Bounds26
import ConfirmedCensus25193472000To25696788480Bounds27
import ConfirmedCensus25193472000To25696788480Bounds28
import ConfirmedCensus25193472000To25696788480Bounds29
import ConfirmedCensus25193472000To25696788480Bounds3
import ConfirmedCensus25193472000To25696788480Bounds30
import ConfirmedCensus25193472000To25696788480Bounds31
import ConfirmedCensus25193472000To25696788480Bounds32
import ConfirmedCensus25193472000To25696788480Bounds33
import ConfirmedCensus25193472000To25696788480Bounds34
import ConfirmedCensus25193472000To25696788480Bounds35
import ConfirmedCensus25193472000To25696788480Bounds36
import ConfirmedCensus25193472000To25696788480Bounds37
import ConfirmedCensus25193472000To25696788480Bounds38
import ConfirmedCensus25193472000To25696788480Bounds39
import ConfirmedCensus25193472000To25696788480Bounds4
import ConfirmedCensus25193472000To25696788480Bounds40
import ConfirmedCensus25193472000To25696788480Bounds41
import ConfirmedCensus25193472000To25696788480Bounds42
import ConfirmedCensus25193472000To25696788480Bounds43
import ConfirmedCensus25193472000To25696788480Bounds44
import ConfirmedCensus25193472000To25696788480Bounds45
import ConfirmedCensus25193472000To25696788480Bounds46
import ConfirmedCensus25193472000To25696788480Bounds47
import ConfirmedCensus25193472000To25696788480Bounds48
import ConfirmedCensus25193472000To25696788480Bounds49
import ConfirmedCensus25193472000To25696788480Bounds5
import ConfirmedCensus25193472000To25696788480Bounds50
import ConfirmedCensus25193472000To25696788480Bounds51
import ConfirmedCensus25193472000To25696788480Bounds52
import ConfirmedCensus25193472000To25696788480Bounds53
import ConfirmedCensus25193472000To25696788480Bounds54
import ConfirmedCensus25193472000To25696788480Bounds55
import ConfirmedCensus25193472000To25696788480Bounds56
import ConfirmedCensus25193472000To25696788480Bounds57
import ConfirmedCensus25193472000To25696788480Bounds58
import ConfirmedCensus25193472000To25696788480Bounds59
import ConfirmedCensus25193472000To25696788480Bounds6
import ConfirmedCensus25193472000To25696788480Bounds60
import ConfirmedCensus25193472000To25696788480Bounds61
import ConfirmedCensus25193472000To25696788480Bounds62
import ConfirmedCensus25193472000To25696788480Bounds63
import ConfirmedCensus25193472000To25696788480Bounds64
import ConfirmedCensus25193472000To25696788480Bounds65
import ConfirmedCensus25193472000To25696788480Bounds66
import ConfirmedCensus25193472000To25696788480Bounds67
import ConfirmedCensus25193472000To25696788480Bounds68
import ConfirmedCensus25193472000To25696788480Bounds69
import ConfirmedCensus25193472000To25696788480Bounds7
import ConfirmedCensus25193472000To25696788480Bounds70
import ConfirmedCensus25193472000To25696788480Bounds71
import ConfirmedCensus25193472000To25696788480Bounds72
import ConfirmedCensus25193472000To25696788480Bounds73
import ConfirmedCensus25193472000To25696788480Bounds8
import ConfirmedCensus25193472000To25696788480Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem b0_128 : Nat.count Nat.Prime 25193472000+600416 ≤ Nat.count Nat.Prime 25207848960 :=
  join_positive_delta (a:=25193472000) (b:=25200599040) (c:=25207848960) (u:=297745) (v:=302671) (w:=600416) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 25193472000+882985 ≤ Nat.count Nat.Prime 25214607360 :=
  join_positive_delta (a:=25193472000) (b:=25207848960) (c:=25214607360) (u:=600416) (v:=282569) (w:=882985) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 25214607360+574749 ≤ Nat.count Nat.Prime 25228379910 :=
  join_positive_delta (a:=25214607360) (b:=25221365760) (c:=25228379910) (u:=281847) (v:=292902) (w:=574749) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 25193472000+1457734 ≤ Nat.count Nat.Prime 25228379910 :=
  join_positive_delta (a:=25193472000) (b:=25214607360) (c:=25228379910) (u:=882985) (v:=574749) (w:=1457734) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 25228379910+558547 ≤ Nat.count Nat.Prime 25241763840 :=
  join_positive_delta (a:=25228379910) (b:=25235128320) (c:=25241763840) (u:=281554) (v:=276993) (w:=558547) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 25228379910+850785 ≤ Nat.count Nat.Prime 25248768000 :=
  join_positive_delta (a:=25228379910) (b:=25241763840) (c:=25248768000) (u:=558547) (v:=292238) (w:=850785) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 25248768000+574783 ≤ Nat.count Nat.Prime 25262530560 :=
  join_positive_delta (a:=25248768000) (b:=25255649280) (c:=25262530560) (u:=287607) (v:=287176) (w:=574783) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 25228379910+1425568 ≤ Nat.count Nat.Prime 25262530560 :=
  join_positive_delta (a:=25228379910) (b:=25248768000) (c:=25262530560) (u:=850785) (v:=574783) (w:=1425568) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 25193472000+2883302 ≤ Nat.count Nat.Prime 25262530560 :=
  join_positive_delta (a:=25193472000) (b:=25228379910) (c:=25262530560) (u:=1457734) (v:=1425568) (w:=2883302) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 25262530560+591681 ≤ Nat.count Nat.Prime 25276716858 :=
  join_positive_delta (a:=25262530560) (b:=25269780480) (c:=25276716858) (u:=302474) (v:=289207) (w:=591681) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 25262530560+881860 ≤ Nat.count Nat.Prime 25283665920 :=
  join_positive_delta (a:=25262530560) (b:=25276716858) (c:=25283665920) (u:=591681) (v:=290179) (w:=881860) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 25283665920+579682 ≤ Nat.count Nat.Prime 25297551360 :=
  join_positive_delta (a:=25283665920) (b:=25290424320) (c:=25297551360) (u:=281785) (v:=297897) (w:=579682) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 25262530560+1461542 ≤ Nat.count Nat.Prime 25297551360 :=
  join_positive_delta (a:=25262530560) (b:=25283665920) (c:=25297551360) (u:=881860) (v:=579682) (w:=1461542) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 25297551360+551306 ≤ Nat.count Nat.Prime 25310752768 :=
  join_positive_delta (a:=25297551360) (b:=25304309760) (c:=25310752768) (u:=282347) (v:=268959) (w:=551306) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 25310752768+577120 ≤ Nat.count Nat.Prime 25324584960 :=
  join_positive_delta (a:=25310752768) (b:=25317673509) (c:=25324584960) (u:=288651) (v:=288469) (w:=577120) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 25297551360+1128426 ≤ Nat.count Nat.Prime 25324584960 :=
  join_positive_delta (a:=25297551360) (b:=25310752768) (c:=25324584960) (u:=551306) (v:=577120) (w:=1128426) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 25262530560+2589968 ≤ Nat.count Nat.Prime 25324584960 :=
  join_positive_delta (a:=25262530560) (b:=25297551360) (c:=25324584960) (u:=1461542) (v:=1128426) (w:=2589968) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 25193472000+5473270 ≤ Nat.count Nat.Prime 25324584960 :=
  join_positive_delta (a:=25193472000) (b:=25262530560) (c:=25324584960) (u:=2883302) (v:=2589968) (w:=5473270) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 25324584960+564409 ≤ Nat.count Nat.Prime 25338101760 :=
  join_positive_delta (a:=25324584960) (b:=25331466240) (c:=25338101760) (u:=287306) (v:=277103) (w:=564409) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 25324584960+846217 ≤ Nat.count Nat.Prime 25344860160 :=
  join_positive_delta (a:=25324584960) (b:=25338101760) (c:=25344860160) (u:=564409) (v:=281808) (w:=846217) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 25344860160+579196 ≤ Nat.count Nat.Prime 25358745600 :=
  join_positive_delta (a:=25344860160) (b:=25351741440) (c:=25358745600) (u:=286875) (v:=292321) (w:=579196) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 25324584960+1425413 ≤ Nat.count Nat.Prime 25358745600 :=
  join_positive_delta (a:=25324584960) (b:=25344860160) (c:=25358745600) (u:=846217) (v:=579196) (w:=1425413) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 25358745600+579571 ≤ Nat.count Nat.Prime 25372631040 :=
  join_positive_delta (a:=25358745600) (b:=25365749760) (c:=25372631040) (u:=292169) (v:=287402) (w:=579571) b1536_1600 b1600_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 25372631040+574287 ≤ Nat.count Nat.Prime 25386393600 :=
  join_positive_delta (a:=25372631040) (b:=25379635200) (c:=25386393600) (u:=292237) (v:=282050) (w:=574287) b1664_1728 b1728_1792 (by decide)
theorem b1536_1792 : Nat.count Nat.Prime 25358745600+1153858 ≤ Nat.count Nat.Prime 25386393600 :=
  join_positive_delta (a:=25358745600) (b:=25372631040) (c:=25386393600) (u:=579571) (v:=574287) (w:=1153858) b1536_1664 b1664_1792 (by decide)
theorem b1216_1792 : Nat.count Nat.Prime 25324584960+2579271 ≤ Nat.count Nat.Prime 25386393600 :=
  join_positive_delta (a:=25324584960) (b:=25358745600) (c:=25386393600) (u:=1425413) (v:=1153858) (w:=2579271) b1216_1536 b1536_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 25386393600+574272 ≤ Nat.count Nat.Prime 25400156160 :=
  join_positive_delta (a:=25386393600) (b:=25393397760) (c:=25400156160) (u:=292300) (v:=281972) (w:=574272) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 25386393600+856279 ≤ Nat.count Nat.Prime 25406914560 :=
  join_positive_delta (a:=25386393600) (b:=25400156160) (c:=25406914560) (u:=574272) (v:=282007) (w:=856279) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 25406914560+558967 ≤ Nat.count Nat.Prime 25420308480 :=
  join_positive_delta (a:=25406914560) (b:=25413304320) (c:=25420308480) (u:=266577) (v:=292390) (w:=558967) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 25386393600+1415246 ≤ Nat.count Nat.Prime 25420308480 :=
  join_positive_delta (a:=25386393600) (b:=25406914560) (c:=25420308480) (u:=856279) (v:=558967) (w:=1415246) b1792_1984 b1984_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 25420308480+564513 ≤ Nat.count Nat.Prime 25433825280 :=
  join_positive_delta (a:=25420308480) (b:=25427066880) (c:=25433825280) (u:=281865) (v:=282648) (w:=564513) b2112_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 25433825280+558810 ≤ Nat.count Nat.Prime 25447219200 :=
  join_positive_delta (a:=25433825280) (b:=25440337920) (c:=25447219200) (u:=271525) (v:=287285) (w:=558810) b2240_2304 b2304_2368 (by decide)
theorem b2112_2368 : Nat.count Nat.Prime 25420308480+1123323 ≤ Nat.count Nat.Prime 25447219200 :=
  join_positive_delta (a:=25420308480) (b:=25433825280) (c:=25447219200) (u:=564513) (v:=558810) (w:=1123323) b2112_2240 b2240_2368 (by decide)
theorem b1792_2368 : Nat.count Nat.Prime 25386393600+2538569 ≤ Nat.count Nat.Prime 25447219200 :=
  join_positive_delta (a:=25386393600) (b:=25420308480) (c:=25447219200) (u:=1415246) (v:=1123323) (w:=2538569) b1792_2112 b2112_2368 (by decide)
theorem b1216_2368 : Nat.count Nat.Prime 25324584960+5117840 ≤ Nat.count Nat.Prime 25447219200 :=
  join_positive_delta (a:=25324584960) (b:=25386393600) (c:=25447219200) (u:=2579271) (v:=2538569) (w:=5117840) b1216_1792 b1792_2368 (by decide)
theorem b0_2368 : Nat.count Nat.Prime 25193472000+10591110 ≤ Nat.count Nat.Prime 25447219200 :=
  join_positive_delta (a:=25193472000) (b:=25324584960) (c:=25447219200) (u:=5473270) (v:=5117840) (w:=10591110) b0_1216 b1216_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 25447219200+559007 ≤ Nat.count Nat.Prime 25460613120 :=
  join_positive_delta (a:=25447219200) (b:=25453977600) (c:=25460613120) (u:=281986) (v:=277021) (w:=559007) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 25447219200+845850 ≤ Nat.count Nat.Prime 25467494400 :=
  join_positive_delta (a:=25447219200) (b:=25460613120) (c:=25467494400) (u:=559007) (v:=286843) (w:=845850) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 25467494400+579996 ≤ Nat.count Nat.Prime 25481379840 :=
  join_positive_delta (a:=25467494400) (b:=25474526747) (c:=25481379840) (u:=293404) (v:=286592) (w:=579996) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 25447219200+1425846 ≤ Nat.count Nat.Prime 25481379840 :=
  join_positive_delta (a:=25447219200) (b:=25467494400) (c:=25481379840) (u:=845850) (v:=579996) (w:=1425846) b2368_2560 b2560_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 25481379840+553330 ≤ Nat.count Nat.Prime 25494650880 :=
  join_positive_delta (a:=25481379840) (b:=25488162024) (c:=25494650880) (u:=282800) (v:=270530) (w:=553330) b2688_2752 b2752_2816 (by decide)
theorem b2688_2880 : Nat.count Nat.Prime 25481379840+825057 ≤ Nat.count Nat.Prime 25501163520 :=
  join_positive_delta (a:=25481379840) (b:=25494650880) (c:=25501163520) (u:=553330) (v:=271727) (w:=825057) b2688_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 25501163520+574353 ≤ Nat.count Nat.Prime 25514926080 :=
  join_positive_delta (a:=25501163520) (b:=25507921920) (c:=25514926080) (u:=282008) (v:=292345) (w:=574353) b2880_2944 b2944_3008 (by decide)
theorem b2688_3008 : Nat.count Nat.Prime 25481379840+1399410 ≤ Nat.count Nat.Prime 25514926080 :=
  join_positive_delta (a:=25481379840) (b:=25501163520) (c:=25514926080) (u:=825057) (v:=574353) (w:=1399410) b2688_2880 b2880_3008 (by decide)
theorem b2368_3008 : Nat.count Nat.Prime 25447219200+2825256 ≤ Nat.count Nat.Prime 25514926080 :=
  join_positive_delta (a:=25447219200) (b:=25481379840) (c:=25514926080) (u:=1425846) (v:=1399410) (w:=2825256) b2368_2688 b2688_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 25514926080+563914 ≤ Nat.count Nat.Prime 25528442880 :=
  join_positive_delta (a:=25514926080) (b:=25521684480) (c:=25528442880) (u:=282218) (v:=281696) (w:=563914) b3008_3072 b3072_3136 (by decide)
theorem b3008_3200 : Nat.count Nat.Prime 25514926080+841287 ≤ Nat.count Nat.Prime 25535078400 :=
  join_positive_delta (a:=25514926080) (b:=25528442880) (c:=25535078400) (u:=563914) (v:=277373) (w:=841287) b3008_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 25535078400+599707 ≤ Nat.count Nat.Prime 25549455360 :=
  join_positive_delta (a:=25535078400) (b:=25542328320) (c:=25549455360) (u:=302597) (v:=297110) (w:=599707) b3200_3264 b3264_3328 (by decide)
theorem b3008_3328 : Nat.count Nat.Prime 25514926080+1440994 ≤ Nat.count Nat.Prime 25549455360 :=
  join_positive_delta (a:=25514926080) (b:=25535078400) (c:=25549455360) (u:=841287) (v:=599707) (w:=1440994) b3008_3200 b3200_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 25549455360+559443 ≤ Nat.count Nat.Prime 25562849280 :=
  join_positive_delta (a:=25549455360) (b:=25556090880) (c:=25562849280) (u:=277183) (v:=282260) (w:=559443) b3328_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 25562849280+563758 ≤ Nat.count Nat.Prime 25576366080 :=
  join_positive_delta (a:=25562849280) (b:=25569853440) (c:=25576366080) (u:=292550) (v:=271208) (w:=563758) b3456_3520 b3520_3584 (by decide)
theorem b3328_3584 : Nat.count Nat.Prime 25549455360+1123201 ≤ Nat.count Nat.Prime 25576366080 :=
  join_positive_delta (a:=25549455360) (b:=25562849280) (c:=25576366080) (u:=559443) (v:=563758) (w:=1123201) b3328_3456 b3456_3584 (by decide)
theorem b3008_3584 : Nat.count Nat.Prime 25514926080+2564195 ≤ Nat.count Nat.Prime 25576366080 :=
  join_positive_delta (a:=25514926080) (b:=25549455360) (c:=25576366080) (u:=1440994) (v:=1123201) (w:=2564195) b3008_3328 b3328_3584 (by decide)
theorem b2368_3584 : Nat.count Nat.Prime 25447219200+5389451 ≤ Nat.count Nat.Prime 25576366080 :=
  join_positive_delta (a:=25447219200) (b:=25514926080) (c:=25576366080) (u:=2825256) (v:=2564195) (w:=5389451) b2368_3008 b3008_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 25576366080+580155 ≤ Nat.count Nat.Prime 25590251520 :=
  join_positive_delta (a:=25576366080) (b:=25583370240) (c:=25590251520) (u:=292750) (v:=287405) (w:=580155) b3584_3648 b3648_3712 (by decide)
theorem b3584_3776 : Nat.count Nat.Prime 25576366080+857396 ≤ Nat.count Nat.Prime 25596887040 :=
  join_positive_delta (a:=25576366080) (b:=25590251520) (c:=25596887040) (u:=580155) (v:=277241) (w:=857396) b3584_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 25596887040+584046 ≤ Nat.count Nat.Prime 25610895360 :=
  join_positive_delta (a:=25596887040) (b:=25604259840) (c:=25610895360) (u:=307291) (v:=276755) (w:=584046) b3776_3840 b3840_3904 (by decide)
theorem b3584_3904 : Nat.count Nat.Prime 25576366080+1441442 ≤ Nat.count Nat.Prime 25610895360 :=
  join_positive_delta (a:=25576366080) (b:=25596887040) (c:=25610895360) (u:=857396) (v:=584046) (w:=1441442) b3584_3776 b3776_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 25610895360+553163 ≤ Nat.count Nat.Prime 25624166400 :=
  join_positive_delta (a:=25610895360) (b:=25617408000) (c:=25624166400) (u:=271446) (v:=281717) (w:=553163) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 25624166400+563587 ≤ Nat.count Nat.Prime 25637683200 :=
  join_positive_delta (a:=25624166400) (b:=25631047680) (c:=25637683200) (u:=287205) (v:=276382) (w:=563587) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 25610895360+1116750 ≤ Nat.count Nat.Prime 25637683200 :=
  join_positive_delta (a:=25610895360) (b:=25624166400) (c:=25637683200) (u:=553163) (v:=563587) (w:=1116750) b3904_4032 b4032_4160 (by decide)
theorem b3584_4160 : Nat.count Nat.Prime 25576366080+2558192 ≤ Nat.count Nat.Prime 25637683200 :=
  join_positive_delta (a:=25576366080) (b:=25610895360) (c:=25637683200) (u:=1441442) (v:=1116750) (w:=2558192) b3584_3904 b3904_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 25637683200+563629 ≤ Nat.count Nat.Prime 25651200000 :=
  join_positive_delta (a:=25637683200) (b:=25644510665) (c:=25651200000) (u:=284551) (v:=279078) (w:=563629) b4160_4224 b4224_4288 (by decide)
theorem b4160_4352 : Nat.count Nat.Prime 25637683200+846049 ≤ Nat.count Nat.Prime 25657958400 :=
  join_positive_delta (a:=25637683200) (b:=25651200000) (c:=25657958400) (u:=563629) (v:=282420) (w:=846049) b4160_4288 b4288_4352 (by decide)
theorem b4352_4480 : Nat.count Nat.Prime 25657958400+573425 ≤ Nat.count Nat.Prime 25671720960 :=
  join_positive_delta (a:=25657958400) (b:=25664962560) (c:=25671720960) (u:=292010) (v:=281415) (w:=573425) b4352_4416 b4416_4480 (by decide)
theorem b4160_4480 : Nat.count Nat.Prime 25637683200+1419474 ≤ Nat.count Nat.Prime 25671720960 :=
  join_positive_delta (a:=25637683200) (b:=25657958400) (c:=25671720960) (u:=846049) (v:=573425) (w:=1419474) b4160_4352 b4352_4480 (by decide)
theorem b4480_4608 : Nat.count Nat.Prime 25671720960+579655 ≤ Nat.count Nat.Prime 25685606400 :=
  join_positive_delta (a:=25671720960) (b:=25678356480) (c:=25685606400) (u:=277182) (v:=302473) (w:=579655) b4480_4544 b4544_4608 (by decide)
theorem b4608_4713 : Nat.count Nat.Prime 25685606400+466679 ≤ Nat.count Nat.Prime 25696788480 :=
  join_positive_delta (a:=25685606400) (b:=25692476473) (c:=25696788480) (u:=286877) (v:=179802) (w:=466679) b4608_4672 b4672_4713 (by decide)
theorem b4480_4713 : Nat.count Nat.Prime 25671720960+1046334 ≤ Nat.count Nat.Prime 25696788480 :=
  join_positive_delta (a:=25671720960) (b:=25685606400) (c:=25696788480) (u:=579655) (v:=466679) (w:=1046334) b4480_4608 b4608_4713 (by decide)
theorem b4160_4713 : Nat.count Nat.Prime 25637683200+2465808 ≤ Nat.count Nat.Prime 25696788480 :=
  join_positive_delta (a:=25637683200) (b:=25671720960) (c:=25696788480) (u:=1419474) (v:=1046334) (w:=2465808) b4160_4480 b4480_4713 (by decide)
theorem b3584_4713 : Nat.count Nat.Prime 25576366080+5024000 ≤ Nat.count Nat.Prime 25696788480 :=
  join_positive_delta (a:=25576366080) (b:=25637683200) (c:=25696788480) (u:=2558192) (v:=2465808) (w:=5024000) b3584_4160 b4160_4713 (by decide)
theorem b2368_4713 : Nat.count Nat.Prime 25447219200+10413451 ≤ Nat.count Nat.Prime 25696788480 :=
  join_positive_delta (a:=25447219200) (b:=25576366080) (c:=25696788480) (u:=5389451) (v:=5024000) (w:=10413451) b2368_3584 b3584_4713 (by decide)
theorem b0_4713 : Nat.count Nat.Prime 25193472000+21004561 ≤ Nat.count Nat.Prime 25696788480 :=
  join_positive_delta (a:=25193472000) (b:=25447219200) (c:=25696788480) (u:=10591110) (v:=10413451) (w:=21004561) b0_2368 b2368_4713 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25193472000=1100066935 := h0
theorem c4713 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25696788480=1121071496 := h1
theorem c2368 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25447219200=1110658045 :=
  positive_midpoint (a:=25193472000) (b:=25447219200) (c:=25696788480) (lo:=1100066935) (mid:=1110658045) (hi:=1121071496) (u:=10591110) (v:=10413451) b0_2368 b2368_4713 (c0 h0 h1) (c4713 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25324584960=1105540205 :=
  positive_midpoint (a:=25193472000) (b:=25324584960) (c:=25447219200) (lo:=1100066935) (mid:=1105540205) (hi:=1110658045) (u:=5473270) (v:=5117840) b0_1216 b1216_2368 (c0 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25262530560=1102950237 :=
  positive_midpoint (a:=25193472000) (b:=25262530560) (c:=25324584960) (lo:=1100066935) (mid:=1102950237) (hi:=1105540205) (u:=2883302) (v:=2589968) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25228379910=1101524669 :=
  positive_midpoint (a:=25193472000) (b:=25228379910) (c:=25262530560) (lo:=1100066935) (mid:=1101524669) (hi:=1102950237) (u:=1457734) (v:=1425568) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25214607360=1100949920 :=
  positive_midpoint (a:=25193472000) (b:=25214607360) (c:=25228379910) (lo:=1100066935) (mid:=1100949920) (hi:=1101524669) (u:=882985) (v:=574749) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25207848960=1100667351 :=
  positive_midpoint (a:=25193472000) (b:=25207848960) (c:=25214607360) (lo:=1100066935) (mid:=1100667351) (hi:=1100949920) (u:=600416) (v:=282569) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25200599040=1100364680 :=
  positive_midpoint (a:=25193472000) (b:=25200599040) (c:=25207848960) (lo:=1100066935) (mid:=1100364680) (hi:=1100667351) (u:=297745) (v:=302671) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221365760=1101231767 :=
  positive_midpoint (a:=25214607360) (b:=25221365760) (c:=25228379910) (lo:=1100949920) (mid:=1101231767) (hi:=1101524669) (u:=281847) (v:=292902) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25248768000=1102375454 :=
  positive_midpoint (a:=25228379910) (b:=25248768000) (c:=25262530560) (lo:=1101524669) (mid:=1102375454) (hi:=1102950237) (u:=850785) (v:=574783) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241763840=1102083216 :=
  positive_midpoint (a:=25228379910) (b:=25241763840) (c:=25248768000) (lo:=1101524669) (mid:=1102083216) (hi:=1102375454) (u:=558547) (v:=292238) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235128320=1101806223 :=
  positive_midpoint (a:=25228379910) (b:=25235128320) (c:=25241763840) (lo:=1101524669) (mid:=1101806223) (hi:=1102083216) (u:=281554) (v:=276993) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255649280=1102663061 :=
  positive_midpoint (a:=25248768000) (b:=25255649280) (c:=25262530560) (lo:=1102375454) (mid:=1102663061) (hi:=1102950237) (u:=287607) (v:=287176) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25297551360=1104411779 :=
  positive_midpoint (a:=25262530560) (b:=25297551360) (c:=25324584960) (lo:=1102950237) (mid:=1104411779) (hi:=1105540205) (u:=1461542) (v:=1128426) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25283665920=1103832097 :=
  positive_midpoint (a:=25262530560) (b:=25283665920) (c:=25297551360) (lo:=1102950237) (mid:=1103832097) (hi:=1104411779) (u:=881860) (v:=579682) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25276716858=1103541918 :=
  positive_midpoint (a:=25262530560) (b:=25276716858) (c:=25283665920) (lo:=1102950237) (mid:=1103541918) (hi:=1103832097) (u:=591681) (v:=290179) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25269780480=1103252711 :=
  positive_midpoint (a:=25262530560) (b:=25269780480) (c:=25276716858) (lo:=1102950237) (mid:=1103252711) (hi:=1103541918) (u:=302474) (v:=289207) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25290424320=1104113882 :=
  positive_midpoint (a:=25283665920) (b:=25290424320) (c:=25297551360) (lo:=1103832097) (mid:=1104113882) (hi:=1104411779) (u:=281785) (v:=297897) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25310752768=1104963085 :=
  positive_midpoint (a:=25297551360) (b:=25310752768) (c:=25324584960) (lo:=1104411779) (mid:=1104963085) (hi:=1105540205) (u:=551306) (v:=577120) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25304309760=1104694126 :=
  positive_midpoint (a:=25297551360) (b:=25304309760) (c:=25310752768) (lo:=1104411779) (mid:=1104694126) (hi:=1104963085) (u:=282347) (v:=268959) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25317673509=1105251736 :=
  positive_midpoint (a:=25310752768) (b:=25317673509) (c:=25324584960) (lo:=1104963085) (mid:=1105251736) (hi:=1105540205) (u:=288651) (v:=288469) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25386393600=1108119476 :=
  positive_midpoint (a:=25324584960) (b:=25386393600) (c:=25447219200) (lo:=1105540205) (mid:=1108119476) (hi:=1110658045) (u:=2579271) (v:=2538569) b1216_1792 b1792_2368 (c1216 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25358745600=1106965618 :=
  positive_midpoint (a:=25324584960) (b:=25358745600) (c:=25386393600) (lo:=1105540205) (mid:=1106965618) (hi:=1108119476) (u:=1425413) (v:=1153858) b1216_1536 b1536_1792 (c1216 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25344860160=1106386422 :=
  positive_midpoint (a:=25324584960) (b:=25344860160) (c:=25358745600) (lo:=1105540205) (mid:=1106386422) (hi:=1106965618) (u:=846217) (v:=579196) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25338101760=1106104614 :=
  positive_midpoint (a:=25324584960) (b:=25338101760) (c:=25344860160) (lo:=1105540205) (mid:=1106104614) (hi:=1106386422) (u:=564409) (v:=281808) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25331466240=1105827511 :=
  positive_midpoint (a:=25324584960) (b:=25331466240) (c:=25338101760) (lo:=1105540205) (mid:=1105827511) (hi:=1106104614) (u:=287306) (v:=277103) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25351741440=1106673297 :=
  positive_midpoint (a:=25344860160) (b:=25351741440) (c:=25358745600) (lo:=1106386422) (mid:=1106673297) (hi:=1106965618) (u:=286875) (v:=292321) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25372631040=1107545189 :=
  positive_midpoint (a:=25358745600) (b:=25372631040) (c:=25386393600) (lo:=1106965618) (mid:=1107545189) (hi:=1108119476) (u:=579571) (v:=574287) b1536_1664 b1664_1792 (c1536 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25365749760=1107257787 :=
  positive_midpoint (a:=25358745600) (b:=25365749760) (c:=25372631040) (lo:=1106965618) (mid:=1107257787) (hi:=1107545189) (u:=292169) (v:=287402) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25379635200=1107837426 :=
  positive_midpoint (a:=25372631040) (b:=25379635200) (c:=25386393600) (lo:=1107545189) (mid:=1107837426) (hi:=1108119476) (u:=292237) (v:=282050) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25420308480=1109534722 :=
  positive_midpoint (a:=25386393600) (b:=25420308480) (c:=25447219200) (lo:=1108119476) (mid:=1109534722) (hi:=1110658045) (u:=1415246) (v:=1123323) b1792_2112 b2112_2368 (c1792 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25406914560=1108975755 :=
  positive_midpoint (a:=25386393600) (b:=25406914560) (c:=25420308480) (lo:=1108119476) (mid:=1108975755) (hi:=1109534722) (u:=856279) (v:=558967) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25400156160=1108693748 :=
  positive_midpoint (a:=25386393600) (b:=25400156160) (c:=25406914560) (lo:=1108119476) (mid:=1108693748) (hi:=1108975755) (u:=574272) (v:=282007) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25393397760=1108411776 :=
  positive_midpoint (a:=25386393600) (b:=25393397760) (c:=25400156160) (lo:=1108119476) (mid:=1108411776) (hi:=1108693748) (u:=292300) (v:=281972) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25413304320=1109242332 :=
  positive_midpoint (a:=25406914560) (b:=25413304320) (c:=25420308480) (lo:=1108975755) (mid:=1109242332) (hi:=1109534722) (u:=266577) (v:=292390) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25433825280=1110099235 :=
  positive_midpoint (a:=25420308480) (b:=25433825280) (c:=25447219200) (lo:=1109534722) (mid:=1110099235) (hi:=1110658045) (u:=564513) (v:=558810) b2112_2240 b2240_2368 (c2112 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25427066880=1109816587 :=
  positive_midpoint (a:=25420308480) (b:=25427066880) (c:=25433825280) (lo:=1109534722) (mid:=1109816587) (hi:=1110099235) (u:=281865) (v:=282648) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25440337920=1110370760 :=
  positive_midpoint (a:=25433825280) (b:=25440337920) (c:=25447219200) (lo:=1110099235) (mid:=1110370760) (hi:=1110658045) (u:=271525) (v:=287285) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25576366080=1116047496 :=
  positive_midpoint (a:=25447219200) (b:=25576366080) (c:=25696788480) (lo:=1110658045) (mid:=1116047496) (hi:=1121071496) (u:=5389451) (v:=5024000) b2368_3584 b3584_4713 (c2368 h0 h1) (c4713 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25514926080=1113483301 :=
  positive_midpoint (a:=25447219200) (b:=25514926080) (c:=25576366080) (lo:=1110658045) (mid:=1113483301) (hi:=1116047496) (u:=2825256) (v:=2564195) b2368_3008 b3008_3584 (c2368 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25481379840=1112083891 :=
  positive_midpoint (a:=25447219200) (b:=25481379840) (c:=25514926080) (lo:=1110658045) (mid:=1112083891) (hi:=1113483301) (u:=1425846) (v:=1399410) b2368_2688 b2688_3008 (c2368 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25467494400=1111503895 :=
  positive_midpoint (a:=25447219200) (b:=25467494400) (c:=25481379840) (lo:=1110658045) (mid:=1111503895) (hi:=1112083891) (u:=845850) (v:=579996) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25460613120=1111217052 :=
  positive_midpoint (a:=25447219200) (b:=25460613120) (c:=25467494400) (lo:=1110658045) (mid:=1111217052) (hi:=1111503895) (u:=559007) (v:=286843) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25453977600=1110940031 :=
  positive_midpoint (a:=25447219200) (b:=25453977600) (c:=25460613120) (lo:=1110658045) (mid:=1110940031) (hi:=1111217052) (u:=281986) (v:=277021) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25474526747=1111797299 :=
  positive_midpoint (a:=25467494400) (b:=25474526747) (c:=25481379840) (lo:=1111503895) (mid:=1111797299) (hi:=1112083891) (u:=293404) (v:=286592) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25501163520=1112908948 :=
  positive_midpoint (a:=25481379840) (b:=25501163520) (c:=25514926080) (lo:=1112083891) (mid:=1112908948) (hi:=1113483301) (u:=825057) (v:=574353) b2688_2880 b2880_3008 (c2688 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25494650880=1112637221 :=
  positive_midpoint (a:=25481379840) (b:=25494650880) (c:=25501163520) (lo:=1112083891) (mid:=1112637221) (hi:=1112908948) (u:=553330) (v:=271727) b2688_2816 b2816_2880 (c2688 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25488162024=1112366691 :=
  positive_midpoint (a:=25481379840) (b:=25488162024) (c:=25494650880) (lo:=1112083891) (mid:=1112366691) (hi:=1112637221) (u:=282800) (v:=270530) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25507921920=1113190956 :=
  positive_midpoint (a:=25501163520) (b:=25507921920) (c:=25514926080) (lo:=1112908948) (mid:=1113190956) (hi:=1113483301) (u:=282008) (v:=292345) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25549455360=1114924295 :=
  positive_midpoint (a:=25514926080) (b:=25549455360) (c:=25576366080) (lo:=1113483301) (mid:=1114924295) (hi:=1116047496) (u:=1440994) (v:=1123201) b3008_3328 b3328_3584 (c3008 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25535078400=1114324588 :=
  positive_midpoint (a:=25514926080) (b:=25535078400) (c:=25549455360) (lo:=1113483301) (mid:=1114324588) (hi:=1114924295) (u:=841287) (v:=599707) b3008_3200 b3200_3328 (c3008 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25528442880=1114047215 :=
  positive_midpoint (a:=25514926080) (b:=25528442880) (c:=25535078400) (lo:=1113483301) (mid:=1114047215) (hi:=1114324588) (u:=563914) (v:=277373) b3008_3136 b3136_3200 (c3008 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25521684480=1113765519 :=
  positive_midpoint (a:=25514926080) (b:=25521684480) (c:=25528442880) (lo:=1113483301) (mid:=1113765519) (hi:=1114047215) (u:=282218) (v:=281696) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25542328320=1114627185 :=
  positive_midpoint (a:=25535078400) (b:=25542328320) (c:=25549455360) (lo:=1114324588) (mid:=1114627185) (hi:=1114924295) (u:=302597) (v:=297110) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25562849280=1115483738 :=
  positive_midpoint (a:=25549455360) (b:=25562849280) (c:=25576366080) (lo:=1114924295) (mid:=1115483738) (hi:=1116047496) (u:=559443) (v:=563758) b3328_3456 b3456_3584 (c3328 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25556090880=1115201478 :=
  positive_midpoint (a:=25549455360) (b:=25556090880) (c:=25562849280) (lo:=1114924295) (mid:=1115201478) (hi:=1115483738) (u:=277183) (v:=282260) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25569853440=1115776288 :=
  positive_midpoint (a:=25562849280) (b:=25569853440) (c:=25576366080) (lo:=1115483738) (mid:=1115776288) (hi:=1116047496) (u:=292550) (v:=271208) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25637683200=1118605688 :=
  positive_midpoint (a:=25576366080) (b:=25637683200) (c:=25696788480) (lo:=1116047496) (mid:=1118605688) (hi:=1121071496) (u:=2558192) (v:=2465808) b3584_4160 b4160_4713 (c3584 h0 h1) (c4713 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25610895360=1117488938 :=
  positive_midpoint (a:=25576366080) (b:=25610895360) (c:=25637683200) (lo:=1116047496) (mid:=1117488938) (hi:=1118605688) (u:=1441442) (v:=1116750) b3584_3904 b3904_4160 (c3584 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25596887040=1116904892 :=
  positive_midpoint (a:=25576366080) (b:=25596887040) (c:=25610895360) (lo:=1116047496) (mid:=1116904892) (hi:=1117488938) (u:=857396) (v:=584046) b3584_3776 b3776_3904 (c3584 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25590251520=1116627651 :=
  positive_midpoint (a:=25576366080) (b:=25590251520) (c:=25596887040) (lo:=1116047496) (mid:=1116627651) (hi:=1116904892) (u:=580155) (v:=277241) b3584_3712 b3712_3776 (c3584 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25583370240=1116340246 :=
  positive_midpoint (a:=25576366080) (b:=25583370240) (c:=25590251520) (lo:=1116047496) (mid:=1116340246) (hi:=1116627651) (u:=292750) (v:=287405) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25604259840=1117212183 :=
  positive_midpoint (a:=25596887040) (b:=25604259840) (c:=25610895360) (lo:=1116904892) (mid:=1117212183) (hi:=1117488938) (u:=307291) (v:=276755) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25624166400=1118042101 :=
  positive_midpoint (a:=25610895360) (b:=25624166400) (c:=25637683200) (lo:=1117488938) (mid:=1118042101) (hi:=1118605688) (u:=553163) (v:=563587) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25617408000=1117760384 :=
  positive_midpoint (a:=25610895360) (b:=25617408000) (c:=25624166400) (lo:=1117488938) (mid:=1117760384) (hi:=1118042101) (u:=271446) (v:=281717) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25631047680=1118329306 :=
  positive_midpoint (a:=25624166400) (b:=25631047680) (c:=25637683200) (lo:=1118042101) (mid:=1118329306) (hi:=1118605688) (u:=287205) (v:=276382) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25671720960=1120025162 :=
  positive_midpoint (a:=25637683200) (b:=25671720960) (c:=25696788480) (lo:=1118605688) (mid:=1120025162) (hi:=1121071496) (u:=1419474) (v:=1046334) b4160_4480 b4480_4713 (c4160 h0 h1) (c4713 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25657958400=1119451737 :=
  positive_midpoint (a:=25637683200) (b:=25657958400) (c:=25671720960) (lo:=1118605688) (mid:=1119451737) (hi:=1120025162) (u:=846049) (v:=573425) b4160_4352 b4352_4480 (c4160 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25651200000=1119169317 :=
  positive_midpoint (a:=25637683200) (b:=25651200000) (c:=25657958400) (lo:=1118605688) (mid:=1119169317) (hi:=1119451737) (u:=563629) (v:=282420) b4160_4288 b4288_4352 (c4160 h0 h1) (c4352 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25644510665=1118890239 :=
  positive_midpoint (a:=25637683200) (b:=25644510665) (c:=25651200000) (lo:=1118605688) (mid:=1118890239) (hi:=1119169317) (u:=284551) (v:=279078) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25664962560=1119743747 :=
  positive_midpoint (a:=25657958400) (b:=25664962560) (c:=25671720960) (lo:=1119451737) (mid:=1119743747) (hi:=1120025162) (u:=292010) (v:=281415) b4352_4416 b4416_4480 (c4352 h0 h1) (c4480 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25685606400=1120604817 :=
  positive_midpoint (a:=25671720960) (b:=25685606400) (c:=25696788480) (lo:=1120025162) (mid:=1120604817) (hi:=1121071496) (u:=579655) (v:=466679) b4480_4608 b4608_4713 (c4480 h0 h1) (c4713 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25678356480=1120302344 :=
  positive_midpoint (a:=25671720960) (b:=25678356480) (c:=25685606400) (lo:=1120025162) (mid:=1120302344) (hi:=1120604817) (u:=277182) (v:=302473) b4480_4544 b4544_4608 (c4480 h0 h1) (c4608 h0 h1) (by decide) (by decide)
theorem c4672 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25692476473=1120891694 :=
  positive_midpoint (a:=25685606400) (b:=25692476473) (c:=25696788480) (lo:=1120604817) (mid:=1120891694) (hi:=1121071496) (u:=286877) (v:=179802) b4608_4672 b4672_4713 (c4608 h0 h1) (c4713 h0 h1) (by decide) (by decide)
end ConfirmedCensus25193472000To25696788480
