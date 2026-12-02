module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus44319498240To44822814720Bounds0
import ConfirmedCensus44319498240To44822814720Bounds1
import ConfirmedCensus44319498240To44822814720Bounds10
import ConfirmedCensus44319498240To44822814720Bounds11
import ConfirmedCensus44319498240To44822814720Bounds12
import ConfirmedCensus44319498240To44822814720Bounds13
import ConfirmedCensus44319498240To44822814720Bounds14
import ConfirmedCensus44319498240To44822814720Bounds15
import ConfirmedCensus44319498240To44822814720Bounds16
import ConfirmedCensus44319498240To44822814720Bounds17
import ConfirmedCensus44319498240To44822814720Bounds18
import ConfirmedCensus44319498240To44822814720Bounds19
import ConfirmedCensus44319498240To44822814720Bounds2
import ConfirmedCensus44319498240To44822814720Bounds20
import ConfirmedCensus44319498240To44822814720Bounds21
import ConfirmedCensus44319498240To44822814720Bounds22
import ConfirmedCensus44319498240To44822814720Bounds23
import ConfirmedCensus44319498240To44822814720Bounds24
import ConfirmedCensus44319498240To44822814720Bounds25
import ConfirmedCensus44319498240To44822814720Bounds26
import ConfirmedCensus44319498240To44822814720Bounds27
import ConfirmedCensus44319498240To44822814720Bounds28
import ConfirmedCensus44319498240To44822814720Bounds29
import ConfirmedCensus44319498240To44822814720Bounds3
import ConfirmedCensus44319498240To44822814720Bounds30
import ConfirmedCensus44319498240To44822814720Bounds31
import ConfirmedCensus44319498240To44822814720Bounds32
import ConfirmedCensus44319498240To44822814720Bounds33
import ConfirmedCensus44319498240To44822814720Bounds34
import ConfirmedCensus44319498240To44822814720Bounds35
import ConfirmedCensus44319498240To44822814720Bounds36
import ConfirmedCensus44319498240To44822814720Bounds37
import ConfirmedCensus44319498240To44822814720Bounds38
import ConfirmedCensus44319498240To44822814720Bounds39
import ConfirmedCensus44319498240To44822814720Bounds4
import ConfirmedCensus44319498240To44822814720Bounds40
import ConfirmedCensus44319498240To44822814720Bounds41
import ConfirmedCensus44319498240To44822814720Bounds42
import ConfirmedCensus44319498240To44822814720Bounds43
import ConfirmedCensus44319498240To44822814720Bounds44
import ConfirmedCensus44319498240To44822814720Bounds45
import ConfirmedCensus44319498240To44822814720Bounds46
import ConfirmedCensus44319498240To44822814720Bounds47
import ConfirmedCensus44319498240To44822814720Bounds48
import ConfirmedCensus44319498240To44822814720Bounds49
import ConfirmedCensus44319498240To44822814720Bounds5
import ConfirmedCensus44319498240To44822814720Bounds50
import ConfirmedCensus44319498240To44822814720Bounds51
import ConfirmedCensus44319498240To44822814720Bounds52
import ConfirmedCensus44319498240To44822814720Bounds53
import ConfirmedCensus44319498240To44822814720Bounds54
import ConfirmedCensus44319498240To44822814720Bounds55
import ConfirmedCensus44319498240To44822814720Bounds56
import ConfirmedCensus44319498240To44822814720Bounds57
import ConfirmedCensus44319498240To44822814720Bounds58
import ConfirmedCensus44319498240To44822814720Bounds59
import ConfirmedCensus44319498240To44822814720Bounds6
import ConfirmedCensus44319498240To44822814720Bounds60
import ConfirmedCensus44319498240To44822814720Bounds61
import ConfirmedCensus44319498240To44822814720Bounds62
import ConfirmedCensus44319498240To44822814720Bounds63
import ConfirmedCensus44319498240To44822814720Bounds64
import ConfirmedCensus44319498240To44822814720Bounds65
import ConfirmedCensus44319498240To44822814720Bounds66
import ConfirmedCensus44319498240To44822814720Bounds67
import ConfirmedCensus44319498240To44822814720Bounds7
import ConfirmedCensus44319498240To44822814720Bounds8
import ConfirmedCensus44319498240To44822814720Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44319498240To44822814720
theorem b0_128 : Nat.count Nat.Prime 44319498240+600773 ≤ Nat.count Nat.Prime 44334243840 :=
  join_positive_delta (a:=44319498240) (b:=44326748160) (c:=44334243840) (u:=295413) (v:=305360) (w:=600773) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 44319498240+906145 ≤ Nat.count Nat.Prime 44341739520 :=
  join_positive_delta (a:=44319498240) (b:=44334243840) (c:=44341739520) (u:=600773) (v:=305372) (w:=906145) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 44341739520+606055 ≤ Nat.count Nat.Prime 44356608000 :=
  join_positive_delta (a:=44341739520) (b:=44349112320) (c:=44356608000) (u:=300682) (v:=305373) (w:=606055) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 44319498240+1512200 ≤ Nat.count Nat.Prime 44356608000 :=
  join_positive_delta (a:=44319498240) (b:=44341739520) (c:=44356608000) (u:=906145) (v:=606055) (w:=1512200) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 44356608000+616889 ≤ Nat.count Nat.Prime 44371722240 :=
  join_positive_delta (a:=44356608000) (b:=44364226560) (c:=44371722240) (u:=310598) (v:=306291) (w:=616889) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 44371722240+606334 ≤ Nat.count Nat.Prime 44386590720 :=
  join_positive_delta (a:=44371722240) (b:=44378972160) (c:=44386590720) (u:=296047) (v:=310287) (w:=606334) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 44356608000+1223223 ≤ Nat.count Nat.Prime 44386590720 :=
  join_positive_delta (a:=44356608000) (b:=44371722240) (c:=44386590720) (u:=616889) (v:=606334) (w:=1223223) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 44319498240+2735423 ≤ Nat.count Nat.Prime 44386590720 :=
  join_positive_delta (a:=44319498240) (b:=44356608000) (c:=44386590720) (u:=1512200) (v:=1223223) (w:=2735423) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 44386590720+601409 ≤ Nat.count Nat.Prime 44401336320 :=
  join_positive_delta (a:=44386590720) (b:=44393963520) (c:=44401336320) (u:=300732) (v:=300677) (w:=601409) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 44401336320+606642 ≤ Nat.count Nat.Prime 44416215472 :=
  join_positive_delta (a:=44401336320) (b:=44409077760) (c:=44416215472) (u:=315461) (v:=291181) (w:=606642) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 44386590720+1208051 ≤ Nat.count Nat.Prime 44416215472 :=
  join_positive_delta (a:=44386590720) (b:=44401336320) (c:=44416215472) (u:=601409) (v:=606642) (w:=1208051) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 44416215472+611283 ≤ Nat.count Nat.Prime 44431196160 :=
  join_positive_delta (a:=44416215472) (b:=44423700480) (c:=44431196160) (u:=305882) (v:=305401) (w:=611283) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 44431196160+616546 ≤ Nat.count Nat.Prime 44446310400 :=
  join_positive_delta (a:=44431196160) (b:=44438691840) (c:=44446310400) (u:=305779) (v:=310767) (w:=616546) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 44416215472+1227829 ≤ Nat.count Nat.Prime 44446310400 :=
  join_positive_delta (a:=44416215472) (b:=44431196160) (c:=44446310400) (u:=611283) (v:=616546) (w:=1227829) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 44386590720+2435880 ≤ Nat.count Nat.Prime 44446310400 :=
  join_positive_delta (a:=44386590720) (b:=44416215472) (c:=44446310400) (u:=1208051) (v:=1227829) (w:=2435880) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 44319498240+5171303 ≤ Nat.count Nat.Prime 44446310400 :=
  join_positive_delta (a:=44319498240) (b:=44386590720) (c:=44446310400) (u:=2735423) (v:=2435880) (w:=5171303) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 44446310400+611387 ≤ Nat.count Nat.Prime 44461301760 :=
  join_positive_delta (a:=44446310400) (b:=44453928960) (c:=44461301760) (u:=310205) (v:=301182) (w:=611387) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 44446310400+907215 ≤ Nat.count Nat.Prime 44468551680 :=
  join_positive_delta (a:=44446310400) (b:=44461301760) (c:=44468551680) (u:=611387) (v:=295828) (w:=907215) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 44468551680+621523 ≤ Nat.count Nat.Prime 44483788800 :=
  join_positive_delta (a:=44468551680) (b:=44476170240) (c:=44483788800) (u:=310931) (v:=310592) (w:=621523) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 44446310400+1528738 ≤ Nat.count Nat.Prime 44483788800 :=
  join_positive_delta (a:=44446310400) (b:=44468551680) (c:=44483788800) (u:=907215) (v:=621523) (w:=1528738) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 44483788800+611643 ≤ Nat.count Nat.Prime 44498780160 :=
  join_positive_delta (a:=44483788800) (b:=44491407360) (c:=44498780160) (u:=310918) (v:=300725) (w:=611643) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 44498780160+611250 ≤ Nat.count Nat.Prime 44513771520 :=
  join_positive_delta (a:=44498780160) (b:=44506275840) (c:=44513771520) (u:=305990) (v:=305260) (w:=611250) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 44483788800+1222893 ≤ Nat.count Nat.Prime 44513771520 :=
  join_positive_delta (a:=44483788800) (b:=44498780160) (c:=44513771520) (u:=611643) (v:=611250) (w:=1222893) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 44446310400+2751631 ≤ Nat.count Nat.Prime 44513771520 :=
  join_positive_delta (a:=44446310400) (b:=44483788800) (c:=44513771520) (u:=1528738) (v:=1222893) (w:=2751631) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 44513771520+607112 ≤ Nat.count Nat.Prime 44528640000 :=
  join_positive_delta (a:=44513771520) (b:=44521267200) (c:=44528640000) (u:=306001) (v:=301111) (w:=607112) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 44528640000+616569 ≤ Nat.count Nat.Prime 44543754240 :=
  join_positive_delta (a:=44528640000) (b:=44536258560) (c:=44543754240) (u:=310521) (v:=306048) (w:=616569) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 44513771520+1223681 ≤ Nat.count Nat.Prime 44543754240 :=
  join_positive_delta (a:=44513771520) (b:=44528640000) (c:=44543754240) (u:=607112) (v:=616569) (w:=1223681) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 44543754240+605838 ≤ Nat.count Nat.Prime 44558622720 :=
  join_positive_delta (a:=44543754240) (b:=44551169246) (c:=44558622720) (u:=302088) (v:=303750) (w:=605838) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 44558622720+616361 ≤ Nat.count Nat.Prime 44573736960 :=
  join_positive_delta (a:=44558622720) (b:=44566241280) (c:=44573736960) (u:=310899) (v:=305462) (w:=616361) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 44543754240+1222199 ≤ Nat.count Nat.Prime 44573736960 :=
  join_positive_delta (a:=44543754240) (b:=44558622720) (c:=44573736960) (u:=605838) (v:=616361) (w:=1222199) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 44513771520+2445880 ≤ Nat.count Nat.Prime 44573736960 :=
  join_positive_delta (a:=44513771520) (b:=44543754240) (c:=44573736960) (u:=1223681) (v:=1222199) (w:=2445880) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 44446310400+5197511 ≤ Nat.count Nat.Prime 44573736960 :=
  join_positive_delta (a:=44446310400) (b:=44513771520) (c:=44573736960) (u:=2751631) (v:=2445880) (w:=5197511) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 44319498240+10368814 ≤ Nat.count Nat.Prime 44573736960 :=
  join_positive_delta (a:=44319498240) (b:=44446310400) (c:=44573736960) (u:=5171303) (v:=5197511) (w:=10368814) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 44573736960+611111 ≤ Nat.count Nat.Prime 44588728320 :=
  join_positive_delta (a:=44573736960) (b:=44581355520) (c:=44588728320) (u:=310341) (v:=300770) (w:=611111) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 44573736960+911840 ≤ Nat.count Nat.Prime 44596101120 :=
  join_positive_delta (a:=44573736960) (b:=44588728320) (c:=44596101120) (u:=611111) (v:=300729) (w:=911840) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 44596101120+606678 ≤ Nat.count Nat.Prime 44610969600 :=
  join_positive_delta (a:=44596101120) (b:=44603473920) (c:=44610969600) (u:=300982) (v:=305696) (w:=606678) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 44573736960+1518518 ≤ Nat.count Nat.Prime 44610969600 :=
  join_positive_delta (a:=44573736960) (b:=44596101120) (c:=44610969600) (u:=911840) (v:=606678) (w:=1518518) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 44610969600+611502 ≤ Nat.count Nat.Prime 44625960960 :=
  join_positive_delta (a:=44610969600) (b:=44618342400) (c:=44625960960) (u:=301034) (v:=310468) (w:=611502) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 44625960960+601524 ≤ Nat.count Nat.Prime 44640706560 :=
  join_positive_delta (a:=44625960960) (b:=44633456640) (c:=44640706560) (u:=306306) (v:=295218) (w:=601524) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 44610969600+1213026 ≤ Nat.count Nat.Prime 44640706560 :=
  join_positive_delta (a:=44610969600) (b:=44625960960) (c:=44640706560) (u:=611502) (v:=601524) (w:=1213026) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 44573736960+2731544 ≤ Nat.count Nat.Prime 44640706560 :=
  join_positive_delta (a:=44573736960) (b:=44610969600) (c:=44640706560) (u:=1518518) (v:=1213026) (w:=2731544) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 44640706560+621689 ≤ Nat.count Nat.Prime 44655943680 :=
  join_positive_delta (a:=44640706560) (b:=44648448000) (c:=44655943680) (u:=316388) (v:=305301) (w:=621689) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 44655943680+625919 ≤ Nat.count Nat.Prime 44671303680 :=
  join_positive_delta (a:=44655943680) (b:=44663439360) (c:=44671303680) (u:=305457) (v:=320462) (w:=625919) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 44640706560+1247608 ≤ Nat.count Nat.Prime 44671303680 :=
  join_positive_delta (a:=44640706560) (b:=44655943680) (c:=44671303680) (u:=621689) (v:=625919) (w:=1247608) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 44671303680+606288 ≤ Nat.count Nat.Prime 44686172160 :=
  join_positive_delta (a:=44671303680) (b:=44678307840) (c:=44686172160) (u:=285704) (v:=320584) (w:=606288) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 44686172160+611530 ≤ Nat.count Nat.Prime 44701163520 :=
  join_positive_delta (a:=44686172160) (b:=44693422080) (c:=44701163520) (u:=295622) (v:=315908) (w:=611530) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 44671303680+1217818 ≤ Nat.count Nat.Prime 44701163520 :=
  join_positive_delta (a:=44671303680) (b:=44686172160) (c:=44701163520) (u:=606288) (v:=611530) (w:=1217818) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 44640706560+2465426 ≤ Nat.count Nat.Prime 44701163520 :=
  join_positive_delta (a:=44640706560) (b:=44671303680) (c:=44701163520) (u:=1247608) (v:=1217818) (w:=2465426) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 44573736960+5196970 ≤ Nat.count Nat.Prime 44701163520 :=
  join_positive_delta (a:=44573736960) (b:=44640706560) (c:=44701163520) (u:=2731544) (v:=2465426) (w:=5196970) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 44701163520+611148 ≤ Nat.count Nat.Prime 44716154880 :=
  join_positive_delta (a:=44701163520) (b:=44708659200) (c:=44716154880) (u:=305817) (v:=305331) (w:=611148) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 44701163520+926321 ≤ Nat.count Nat.Prime 44723896320 :=
  join_positive_delta (a:=44701163520) (b:=44716154880) (c:=44723896320) (u:=611148) (v:=315173) (w:=926321) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 44723896320+611746 ≤ Nat.count Nat.Prime 44738887680 :=
  join_positive_delta (a:=44723896320) (b:=44731514880) (c:=44738887680) (u:=310639) (v:=301107) (w:=611746) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 44701163520+1538067 ≤ Nat.count Nat.Prime 44738887680 :=
  join_positive_delta (a:=44701163520) (b:=44723896320) (c:=44738887680) (u:=926321) (v:=611746) (w:=1538067) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 44738887680+616471 ≤ Nat.count Nat.Prime 44754001920 :=
  join_positive_delta (a:=44738887680) (b:=44746506240) (c:=44754001920) (u:=310782) (v:=305689) (w:=616471) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 44754001920+611755 ≤ Nat.count Nat.Prime 44768993280 :=
  join_positive_delta (a:=44754001920) (b:=44761374720) (c:=44768993280) (u:=300965) (v:=310790) (w:=611755) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 44738887680+1228226 ≤ Nat.count Nat.Prime 44768993280 :=
  join_positive_delta (a:=44738887680) (b:=44754001920) (c:=44768993280) (u:=616471) (v:=611755) (w:=1228226) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 44701163520+2766293 ≤ Nat.count Nat.Prime 44768993280 :=
  join_positive_delta (a:=44701163520) (b:=44738887680) (c:=44768993280) (u:=1538067) (v:=1228226) (w:=2766293) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 44768993280+601400 ≤ Nat.count Nat.Prime 44783738880 :=
  join_positive_delta (a:=44768993280) (b:=44776366080) (c:=44783738880) (u:=301116) (v:=300284) (w:=601400) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 44783738880+590957 ≤ Nat.count Nat.Prime 44798238720 :=
  join_positive_delta (a:=44783738880) (b:=44791027462) (c:=44798238720) (u:=296909) (v:=294048) (w:=590957) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 44768993280+1192357 ≤ Nat.count Nat.Prime 44798238720 :=
  join_positive_delta (a:=44768993280) (b:=44783738880) (c:=44798238720) (u:=601400) (v:=590957) (w:=1192357) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 44798238720+616914 ≤ Nat.count Nat.Prime 44813352960 :=
  join_positive_delta (a:=44798238720) (b:=44805611520) (c:=44813352960) (u:=301248) (v:=315666) (w:=616914) b4096_4160 b4160_4224 (by decide)
theorem b4224_4304 : Nat.count Nat.Prime 44813352960+386331 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44813352960) (b:=44820971520) (c:=44822814720) (u:=311095) (v:=75236) (w:=386331) b4224_4288 b4288_4304 (by decide)
theorem b4096_4304 : Nat.count Nat.Prime 44798238720+1003245 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44798238720) (b:=44813352960) (c:=44822814720) (u:=616914) (v:=386331) (w:=1003245) b4096_4224 b4224_4304 (by decide)
theorem b3840_4304 : Nat.count Nat.Prime 44768993280+2195602 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44768993280) (b:=44798238720) (c:=44822814720) (u:=1192357) (v:=1003245) (w:=2195602) b3840_4096 b4096_4304 (by decide)
theorem b3264_4304 : Nat.count Nat.Prime 44701163520+4961895 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44701163520) (b:=44768993280) (c:=44822814720) (u:=2766293) (v:=2195602) (w:=4961895) b3264_3840 b3840_4304 (by decide)
theorem b2176_4304 : Nat.count Nat.Prime 44573736960+10158865 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44573736960) (b:=44701163520) (c:=44822814720) (u:=5196970) (v:=4961895) (w:=10158865) b2176_3264 b3264_4304 (by decide)
theorem b0_4304 : Nat.count Nat.Prime 44319498240+20527679 ≤ Nat.count Nat.Prime 44822814720 :=
  join_positive_delta (a:=44319498240) (b:=44573736960) (c:=44822814720) (u:=10368814) (v:=10158865) (w:=20527679) b0_2176 b2176_4304 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44319498240=1888518244 := h0
theorem c4304 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44822814720=1909045923 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44573736960=1898887058 :=
  positive_midpoint (a:=44319498240) (b:=44573736960) (c:=44822814720) (lo:=1888518244) (mid:=1898887058) (hi:=1909045923) (u:=10368814) (v:=10158865) b0_2176 b2176_4304 (c0 h0 h1) (c4304 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44446310400=1893689547 :=
  positive_midpoint (a:=44319498240) (b:=44446310400) (c:=44573736960) (lo:=1888518244) (mid:=1893689547) (hi:=1898887058) (u:=5171303) (v:=5197511) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44386590720=1891253667 :=
  positive_midpoint (a:=44319498240) (b:=44386590720) (c:=44446310400) (lo:=1888518244) (mid:=1891253667) (hi:=1893689547) (u:=2735423) (v:=2435880) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44356608000=1890030444 :=
  positive_midpoint (a:=44319498240) (b:=44356608000) (c:=44386590720) (lo:=1888518244) (mid:=1890030444) (hi:=1891253667) (u:=1512200) (v:=1223223) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341739520=1889424389 :=
  positive_midpoint (a:=44319498240) (b:=44341739520) (c:=44356608000) (lo:=1888518244) (mid:=1889424389) (hi:=1890030444) (u:=906145) (v:=606055) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44334243840=1889119017 :=
  positive_midpoint (a:=44319498240) (b:=44334243840) (c:=44341739520) (lo:=1888518244) (mid:=1889119017) (hi:=1889424389) (u:=600773) (v:=305372) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44326748160=1888813657 :=
  positive_midpoint (a:=44319498240) (b:=44326748160) (c:=44334243840) (lo:=1888518244) (mid:=1888813657) (hi:=1889119017) (u:=295413) (v:=305360) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349112320=1889725071 :=
  positive_midpoint (a:=44341739520) (b:=44349112320) (c:=44356608000) (lo:=1889424389) (mid:=1889725071) (hi:=1890030444) (u:=300682) (v:=305373) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44371722240=1890647333 :=
  positive_midpoint (a:=44356608000) (b:=44371722240) (c:=44386590720) (lo:=1890030444) (mid:=1890647333) (hi:=1891253667) (u:=616889) (v:=606334) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44364226560=1890341042 :=
  positive_midpoint (a:=44356608000) (b:=44364226560) (c:=44371722240) (lo:=1890030444) (mid:=1890341042) (hi:=1890647333) (u:=310598) (v:=306291) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44378972160=1890943380 :=
  positive_midpoint (a:=44371722240) (b:=44378972160) (c:=44386590720) (lo:=1890647333) (mid:=1890943380) (hi:=1891253667) (u:=296047) (v:=310287) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44416215472=1892461718 :=
  positive_midpoint (a:=44386590720) (b:=44416215472) (c:=44446310400) (lo:=1891253667) (mid:=1892461718) (hi:=1893689547) (u:=1208051) (v:=1227829) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44401336320=1891855076 :=
  positive_midpoint (a:=44386590720) (b:=44401336320) (c:=44416215472) (lo:=1891253667) (mid:=1891855076) (hi:=1892461718) (u:=601409) (v:=606642) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44393963520=1891554399 :=
  positive_midpoint (a:=44386590720) (b:=44393963520) (c:=44401336320) (lo:=1891253667) (mid:=1891554399) (hi:=1891855076) (u:=300732) (v:=300677) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44409077760=1892170537 :=
  positive_midpoint (a:=44401336320) (b:=44409077760) (c:=44416215472) (lo:=1891855076) (mid:=1892170537) (hi:=1892461718) (u:=315461) (v:=291181) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44431196160=1893073001 :=
  positive_midpoint (a:=44416215472) (b:=44431196160) (c:=44446310400) (lo:=1892461718) (mid:=1893073001) (hi:=1893689547) (u:=611283) (v:=616546) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44423700480=1892767600 :=
  positive_midpoint (a:=44416215472) (b:=44423700480) (c:=44431196160) (lo:=1892461718) (mid:=1892767600) (hi:=1893073001) (u:=305882) (v:=305401) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44438691840=1893378780 :=
  positive_midpoint (a:=44431196160) (b:=44438691840) (c:=44446310400) (lo:=1893073001) (mid:=1893378780) (hi:=1893689547) (u:=305779) (v:=310767) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44513771520=1896441178 :=
  positive_midpoint (a:=44446310400) (b:=44513771520) (c:=44573736960) (lo:=1893689547) (mid:=1896441178) (hi:=1898887058) (u:=2751631) (v:=2445880) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44483788800=1895218285 :=
  positive_midpoint (a:=44446310400) (b:=44483788800) (c:=44513771520) (lo:=1893689547) (mid:=1895218285) (hi:=1896441178) (u:=1528738) (v:=1222893) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44468551680=1894596762 :=
  positive_midpoint (a:=44446310400) (b:=44468551680) (c:=44483788800) (lo:=1893689547) (mid:=1894596762) (hi:=1895218285) (u:=907215) (v:=621523) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44461301760=1894300934 :=
  positive_midpoint (a:=44446310400) (b:=44461301760) (c:=44468551680) (lo:=1893689547) (mid:=1894300934) (hi:=1894596762) (u:=611387) (v:=295828) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44453928960=1893999752 :=
  positive_midpoint (a:=44446310400) (b:=44453928960) (c:=44461301760) (lo:=1893689547) (mid:=1893999752) (hi:=1894300934) (u:=310205) (v:=301182) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44476170240=1894907693 :=
  positive_midpoint (a:=44468551680) (b:=44476170240) (c:=44483788800) (lo:=1894596762) (mid:=1894907693) (hi:=1895218285) (u:=310931) (v:=310592) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44498780160=1895829928 :=
  positive_midpoint (a:=44483788800) (b:=44498780160) (c:=44513771520) (lo:=1895218285) (mid:=1895829928) (hi:=1896441178) (u:=611643) (v:=611250) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44491407360=1895529203 :=
  positive_midpoint (a:=44483788800) (b:=44491407360) (c:=44498780160) (lo:=1895218285) (mid:=1895529203) (hi:=1895829928) (u:=310918) (v:=300725) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44506275840=1896135918 :=
  positive_midpoint (a:=44498780160) (b:=44506275840) (c:=44513771520) (lo:=1895829928) (mid:=1896135918) (hi:=1896441178) (u:=305990) (v:=305260) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44543754240=1897664859 :=
  positive_midpoint (a:=44513771520) (b:=44543754240) (c:=44573736960) (lo:=1896441178) (mid:=1897664859) (hi:=1898887058) (u:=1223681) (v:=1222199) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44528640000=1897048290 :=
  positive_midpoint (a:=44513771520) (b:=44528640000) (c:=44543754240) (lo:=1896441178) (mid:=1897048290) (hi:=1897664859) (u:=607112) (v:=616569) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44521267200=1896747179 :=
  positive_midpoint (a:=44513771520) (b:=44521267200) (c:=44528640000) (lo:=1896441178) (mid:=1896747179) (hi:=1897048290) (u:=306001) (v:=301111) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44536258560=1897358811 :=
  positive_midpoint (a:=44528640000) (b:=44536258560) (c:=44543754240) (lo:=1897048290) (mid:=1897358811) (hi:=1897664859) (u:=310521) (v:=306048) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44558622720=1898270697 :=
  positive_midpoint (a:=44543754240) (b:=44558622720) (c:=44573736960) (lo:=1897664859) (mid:=1898270697) (hi:=1898887058) (u:=605838) (v:=616361) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44551169246=1897966947 :=
  positive_midpoint (a:=44543754240) (b:=44551169246) (c:=44558622720) (lo:=1897664859) (mid:=1897966947) (hi:=1898270697) (u:=302088) (v:=303750) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44566241280=1898581596 :=
  positive_midpoint (a:=44558622720) (b:=44566241280) (c:=44573736960) (lo:=1898270697) (mid:=1898581596) (hi:=1898887058) (u:=310899) (v:=305462) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44701163520=1904084028 :=
  positive_midpoint (a:=44573736960) (b:=44701163520) (c:=44822814720) (lo:=1898887058) (mid:=1904084028) (hi:=1909045923) (u:=5196970) (v:=4961895) b2176_3264 b3264_4304 (c2176 h0 h1) (c4304 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44640706560=1901618602 :=
  positive_midpoint (a:=44573736960) (b:=44640706560) (c:=44701163520) (lo:=1898887058) (mid:=1901618602) (hi:=1904084028) (u:=2731544) (v:=2465426) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44610969600=1900405576 :=
  positive_midpoint (a:=44573736960) (b:=44610969600) (c:=44640706560) (lo:=1898887058) (mid:=1900405576) (hi:=1901618602) (u:=1518518) (v:=1213026) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44596101120=1899798898 :=
  positive_midpoint (a:=44573736960) (b:=44596101120) (c:=44610969600) (lo:=1898887058) (mid:=1899798898) (hi:=1900405576) (u:=911840) (v:=606678) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44588728320=1899498169 :=
  positive_midpoint (a:=44573736960) (b:=44588728320) (c:=44596101120) (lo:=1898887058) (mid:=1899498169) (hi:=1899798898) (u:=611111) (v:=300729) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44581355520=1899197399 :=
  positive_midpoint (a:=44573736960) (b:=44581355520) (c:=44588728320) (lo:=1898887058) (mid:=1899197399) (hi:=1899498169) (u:=310341) (v:=300770) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44603473920=1900099880 :=
  positive_midpoint (a:=44596101120) (b:=44603473920) (c:=44610969600) (lo:=1899798898) (mid:=1900099880) (hi:=1900405576) (u:=300982) (v:=305696) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44625960960=1901017078 :=
  positive_midpoint (a:=44610969600) (b:=44625960960) (c:=44640706560) (lo:=1900405576) (mid:=1901017078) (hi:=1901618602) (u:=611502) (v:=601524) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44618342400=1900706610 :=
  positive_midpoint (a:=44610969600) (b:=44618342400) (c:=44625960960) (lo:=1900405576) (mid:=1900706610) (hi:=1901017078) (u:=301034) (v:=310468) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44633456640=1901323384 :=
  positive_midpoint (a:=44625960960) (b:=44633456640) (c:=44640706560) (lo:=1901017078) (mid:=1901323384) (hi:=1901618602) (u:=306306) (v:=295218) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44671303680=1902866210 :=
  positive_midpoint (a:=44640706560) (b:=44671303680) (c:=44701163520) (lo:=1901618602) (mid:=1902866210) (hi:=1904084028) (u:=1247608) (v:=1217818) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44655943680=1902240291 :=
  positive_midpoint (a:=44640706560) (b:=44655943680) (c:=44671303680) (lo:=1901618602) (mid:=1902240291) (hi:=1902866210) (u:=621689) (v:=625919) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44648448000=1901934990 :=
  positive_midpoint (a:=44640706560) (b:=44648448000) (c:=44655943680) (lo:=1901618602) (mid:=1901934990) (hi:=1902240291) (u:=316388) (v:=305301) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44663439360=1902545748 :=
  positive_midpoint (a:=44655943680) (b:=44663439360) (c:=44671303680) (lo:=1902240291) (mid:=1902545748) (hi:=1902866210) (u:=305457) (v:=320462) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44686172160=1903472498 :=
  positive_midpoint (a:=44671303680) (b:=44686172160) (c:=44701163520) (lo:=1902866210) (mid:=1903472498) (hi:=1904084028) (u:=606288) (v:=611530) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44678307840=1903151914 :=
  positive_midpoint (a:=44671303680) (b:=44678307840) (c:=44686172160) (lo:=1902866210) (mid:=1903151914) (hi:=1903472498) (u:=285704) (v:=320584) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44693422080=1903768120 :=
  positive_midpoint (a:=44686172160) (b:=44693422080) (c:=44701163520) (lo:=1903472498) (mid:=1903768120) (hi:=1904084028) (u:=295622) (v:=315908) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44768993280=1906850321 :=
  positive_midpoint (a:=44701163520) (b:=44768993280) (c:=44822814720) (lo:=1904084028) (mid:=1906850321) (hi:=1909045923) (u:=2766293) (v:=2195602) b3264_3840 b3840_4304 (c3264 h0 h1) (c4304 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44738887680=1905622095 :=
  positive_midpoint (a:=44701163520) (b:=44738887680) (c:=44768993280) (lo:=1904084028) (mid:=1905622095) (hi:=1906850321) (u:=1538067) (v:=1228226) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44723896320=1905010349 :=
  positive_midpoint (a:=44701163520) (b:=44723896320) (c:=44738887680) (lo:=1904084028) (mid:=1905010349) (hi:=1905622095) (u:=926321) (v:=611746) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44716154880=1904695176 :=
  positive_midpoint (a:=44701163520) (b:=44716154880) (c:=44723896320) (lo:=1904084028) (mid:=1904695176) (hi:=1905010349) (u:=611148) (v:=315173) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44708659200=1904389845 :=
  positive_midpoint (a:=44701163520) (b:=44708659200) (c:=44716154880) (lo:=1904084028) (mid:=1904389845) (hi:=1904695176) (u:=305817) (v:=305331) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44731514880=1905320988 :=
  positive_midpoint (a:=44723896320) (b:=44731514880) (c:=44738887680) (lo:=1905010349) (mid:=1905320988) (hi:=1905622095) (u:=310639) (v:=301107) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44754001920=1906238566 :=
  positive_midpoint (a:=44738887680) (b:=44754001920) (c:=44768993280) (lo:=1905622095) (mid:=1906238566) (hi:=1906850321) (u:=616471) (v:=611755) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44746506240=1905932877 :=
  positive_midpoint (a:=44738887680) (b:=44746506240) (c:=44754001920) (lo:=1905622095) (mid:=1905932877) (hi:=1906238566) (u:=310782) (v:=305689) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44761374720=1906539531 :=
  positive_midpoint (a:=44754001920) (b:=44761374720) (c:=44768993280) (lo:=1906238566) (mid:=1906539531) (hi:=1906850321) (u:=300965) (v:=310790) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44798238720=1908042678 :=
  positive_midpoint (a:=44768993280) (b:=44798238720) (c:=44822814720) (lo:=1906850321) (mid:=1908042678) (hi:=1909045923) (u:=1192357) (v:=1003245) b3840_4096 b4096_4304 (c3840 h0 h1) (c4304 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44783738880=1907451721 :=
  positive_midpoint (a:=44768993280) (b:=44783738880) (c:=44798238720) (lo:=1906850321) (mid:=1907451721) (hi:=1908042678) (u:=601400) (v:=590957) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44776366080=1907151437 :=
  positive_midpoint (a:=44768993280) (b:=44776366080) (c:=44783738880) (lo:=1906850321) (mid:=1907151437) (hi:=1907451721) (u:=301116) (v:=300284) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44791027462=1907748630 :=
  positive_midpoint (a:=44783738880) (b:=44791027462) (c:=44798238720) (lo:=1907451721) (mid:=1907748630) (hi:=1908042678) (u:=296909) (v:=294048) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44813352960=1908659592 :=
  positive_midpoint (a:=44798238720) (b:=44813352960) (c:=44822814720) (lo:=1908042678) (mid:=1908659592) (hi:=1909045923) (u:=616914) (v:=386331) b4096_4224 b4224_4304 (c4096 h0 h1) (c4304 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44805611520=1908343926 :=
  positive_midpoint (a:=44798238720) (b:=44805611520) (c:=44813352960) (lo:=1908042678) (mid:=1908343926) (hi:=1908659592) (u:=301248) (v:=315666) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44820971520=1908970687 :=
  positive_midpoint (a:=44813352960) (b:=44820971520) (c:=44822814720) (lo:=1908659592) (mid:=1908970687) (hi:=1909045923) (u:=311095) (v:=75236) b4224_4288 b4288_4304 (c4224 h0 h1) (c4304 h0 h1) (by decide) (by decide)
end ConfirmedCensus44319498240To44822814720
