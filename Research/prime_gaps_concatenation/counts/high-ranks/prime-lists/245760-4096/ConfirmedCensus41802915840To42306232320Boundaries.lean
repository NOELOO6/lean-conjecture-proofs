module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Bounds0
import ConfirmedCensus41802915840To42306232320Bounds1
import ConfirmedCensus41802915840To42306232320Bounds10
import ConfirmedCensus41802915840To42306232320Bounds11
import ConfirmedCensus41802915840To42306232320Bounds12
import ConfirmedCensus41802915840To42306232320Bounds13
import ConfirmedCensus41802915840To42306232320Bounds14
import ConfirmedCensus41802915840To42306232320Bounds15
import ConfirmedCensus41802915840To42306232320Bounds16
import ConfirmedCensus41802915840To42306232320Bounds17
import ConfirmedCensus41802915840To42306232320Bounds18
import ConfirmedCensus41802915840To42306232320Bounds19
import ConfirmedCensus41802915840To42306232320Bounds2
import ConfirmedCensus41802915840To42306232320Bounds20
import ConfirmedCensus41802915840To42306232320Bounds21
import ConfirmedCensus41802915840To42306232320Bounds22
import ConfirmedCensus41802915840To42306232320Bounds23
import ConfirmedCensus41802915840To42306232320Bounds24
import ConfirmedCensus41802915840To42306232320Bounds25
import ConfirmedCensus41802915840To42306232320Bounds26
import ConfirmedCensus41802915840To42306232320Bounds27
import ConfirmedCensus41802915840To42306232320Bounds28
import ConfirmedCensus41802915840To42306232320Bounds29
import ConfirmedCensus41802915840To42306232320Bounds3
import ConfirmedCensus41802915840To42306232320Bounds30
import ConfirmedCensus41802915840To42306232320Bounds31
import ConfirmedCensus41802915840To42306232320Bounds32
import ConfirmedCensus41802915840To42306232320Bounds33
import ConfirmedCensus41802915840To42306232320Bounds34
import ConfirmedCensus41802915840To42306232320Bounds35
import ConfirmedCensus41802915840To42306232320Bounds36
import ConfirmedCensus41802915840To42306232320Bounds37
import ConfirmedCensus41802915840To42306232320Bounds38
import ConfirmedCensus41802915840To42306232320Bounds39
import ConfirmedCensus41802915840To42306232320Bounds4
import ConfirmedCensus41802915840To42306232320Bounds40
import ConfirmedCensus41802915840To42306232320Bounds41
import ConfirmedCensus41802915840To42306232320Bounds42
import ConfirmedCensus41802915840To42306232320Bounds43
import ConfirmedCensus41802915840To42306232320Bounds44
import ConfirmedCensus41802915840To42306232320Bounds45
import ConfirmedCensus41802915840To42306232320Bounds46
import ConfirmedCensus41802915840To42306232320Bounds47
import ConfirmedCensus41802915840To42306232320Bounds48
import ConfirmedCensus41802915840To42306232320Bounds49
import ConfirmedCensus41802915840To42306232320Bounds5
import ConfirmedCensus41802915840To42306232320Bounds50
import ConfirmedCensus41802915840To42306232320Bounds51
import ConfirmedCensus41802915840To42306232320Bounds52
import ConfirmedCensus41802915840To42306232320Bounds53
import ConfirmedCensus41802915840To42306232320Bounds54
import ConfirmedCensus41802915840To42306232320Bounds55
import ConfirmedCensus41802915840To42306232320Bounds56
import ConfirmedCensus41802915840To42306232320Bounds57
import ConfirmedCensus41802915840To42306232320Bounds58
import ConfirmedCensus41802915840To42306232320Bounds59
import ConfirmedCensus41802915840To42306232320Bounds6
import ConfirmedCensus41802915840To42306232320Bounds60
import ConfirmedCensus41802915840To42306232320Bounds61
import ConfirmedCensus41802915840To42306232320Bounds62
import ConfirmedCensus41802915840To42306232320Bounds63
import ConfirmedCensus41802915840To42306232320Bounds64
import ConfirmedCensus41802915840To42306232320Bounds65
import ConfirmedCensus41802915840To42306232320Bounds66
import ConfirmedCensus41802915840To42306232320Bounds67
import ConfirmedCensus41802915840To42306232320Bounds7
import ConfirmedCensus41802915840To42306232320Bounds8
import ConfirmedCensus41802915840To42306232320Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem b0_128 : Nat.count Nat.Prime 41802915840+612810 ≤ Nat.count Nat.Prime 41817907200 :=
  join_positive_delta (a:=41802915840) (b:=41810534400) (c:=41817907200) (u:=311356) (v:=301454) (w:=612810) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 41802915840+929073 ≤ Nat.count Nat.Prime 41825648640 :=
  join_positive_delta (a:=41802915840) (b:=41817907200) (c:=41825648640) (u:=612810) (v:=316263) (w:=929073) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 41825648640+607123 ≤ Nat.count Nat.Prime 41840517120 :=
  join_positive_delta (a:=41825648640) (b:=41833021440) (c:=41840517120) (u:=301343) (v:=305780) (w:=607123) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 41802915840+1536196 ≤ Nat.count Nat.Prime 41840517120 :=
  join_positive_delta (a:=41802915840) (b:=41825648640) (c:=41840517120) (u:=929073) (v:=607123) (w:=1536196) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 41840517120+608646 ≤ Nat.count Nat.Prime 41855385600 :=
  join_positive_delta (a:=41840517120) (b:=41848135680) (c:=41855385600) (u:=312149) (v:=296497) (w:=608646) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 41855385600+602856 ≤ Nat.count Nat.Prime 41870131200 :=
  join_positive_delta (a:=41855385600) (b:=41862758400) (c:=41870131200) (u:=301048) (v:=301808) (w:=602856) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 41840517120+1211502 ≤ Nat.count Nat.Prime 41870131200 :=
  join_positive_delta (a:=41840517120) (b:=41855385600) (c:=41870131200) (u:=608646) (v:=602856) (w:=1211502) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 41802915840+2747698 ≤ Nat.count Nat.Prime 41870131200 :=
  join_positive_delta (a:=41802915840) (b:=41840517120) (c:=41870131200) (u:=1536196) (v:=1211502) (w:=2747698) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 41870131200+618471 ≤ Nat.count Nat.Prime 41885245440 :=
  join_positive_delta (a:=41870131200) (b:=41877749760) (c:=41885245440) (u:=311857) (v:=306614) (w:=618471) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 41885245440+597013 ≤ Nat.count Nat.Prime 41899868160 :=
  join_positive_delta (a:=41885245440) (b:=41892495360) (c:=41899868160) (u:=295967) (v:=301046) (w:=597013) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 41870131200+1215484 ≤ Nat.count Nat.Prime 41899868160 :=
  join_positive_delta (a:=41870131200) (b:=41885245440) (c:=41899868160) (u:=618471) (v:=597013) (w:=1215484) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 41899868160+618659 ≤ Nat.count Nat.Prime 41914982400 :=
  join_positive_delta (a:=41899868160) (b:=41907240960) (c:=41914982400) (u:=301958) (v:=316701) (w:=618659) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 41914982400+612543 ≤ Nat.count Nat.Prime 41929973760 :=
  join_positive_delta (a:=41914982400) (b:=41922600960) (c:=41929973760) (u:=311344) (v:=301199) (w:=612543) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 41899868160+1231202 ≤ Nat.count Nat.Prime 41929973760 :=
  join_positive_delta (a:=41899868160) (b:=41914982400) (c:=41929973760) (u:=618659) (v:=612543) (w:=1231202) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 41870131200+2446686 ≤ Nat.count Nat.Prime 41929973760 :=
  join_positive_delta (a:=41870131200) (b:=41899868160) (c:=41929973760) (u:=1215484) (v:=1231202) (w:=2446686) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 41802915840+5194384 ≤ Nat.count Nat.Prime 41929973760 :=
  join_positive_delta (a:=41802915840) (b:=41870131200) (c:=41929973760) (u:=2747698) (v:=2446686) (w:=5194384) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 41929973760+603012 ≤ Nat.count Nat.Prime 41944719360 :=
  join_positive_delta (a:=41929973760) (b:=41937337231) (c:=41944719360) (u:=300863) (v:=302149) (w:=603012) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 41929973760+909346 ≤ Nat.count Nat.Prime 41952215040 :=
  join_positive_delta (a:=41929973760) (b:=41944719360) (c:=41952215040) (u:=603012) (v:=306334) (w:=909346) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 41952215040+602446 ≤ Nat.count Nat.Prime 41966960640 :=
  join_positive_delta (a:=41952215040) (b:=41959587840) (c:=41966960640) (u:=301419) (v:=301027) (w:=602446) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 41929973760+1511792 ≤ Nat.count Nat.Prime 41966960640 :=
  join_positive_delta (a:=41929973760) (b:=41952215040) (c:=41966960640) (u:=909346) (v:=602446) (w:=1511792) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 41966960640+598025 ≤ Nat.count Nat.Prime 41981583360 :=
  join_positive_delta (a:=41966960640) (b:=41974456320) (c:=41981583360) (u:=306491) (v:=291534) (w:=598025) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 41981583360+608414 ≤ Nat.count Nat.Prime 41996451840 :=
  join_positive_delta (a:=41981583360) (b:=41988956160) (c:=41996451840) (u:=301707) (v:=306707) (w:=608414) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 41966960640+1206439 ≤ Nat.count Nat.Prime 41996451840 :=
  join_positive_delta (a:=41966960640) (b:=41981583360) (c:=41996451840) (u:=598025) (v:=608414) (w:=1206439) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 41929973760+2718231 ≤ Nat.count Nat.Prime 41996451840 :=
  join_positive_delta (a:=41929973760) (b:=41966960640) (c:=41996451840) (u:=1511792) (v:=1206439) (w:=2718231) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 41996451840+602928 ≤ Nat.count Nat.Prime 42011197440 :=
  join_positive_delta (a:=41996451840) (b:=42003578880) (c:=42011197440) (u:=291462) (v:=311466) (w:=602928) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 42011197440+592742 ≤ Nat.count Nat.Prime 42025697280 :=
  join_positive_delta (a:=42011197440) (b:=42018447360) (c:=42025697280) (u:=296006) (v:=296736) (w:=592742) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 41996451840+1195670 ≤ Nat.count Nat.Prime 42025697280 :=
  join_positive_delta (a:=41996451840) (b:=42011197440) (c:=42025697280) (u:=602928) (v:=592742) (w:=1195670) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 42025697280+617434 ≤ Nat.count Nat.Prime 42040811520 :=
  join_positive_delta (a:=42025697280) (b:=42033315840) (c:=42040811520) (u:=310984) (v:=306450) (w:=617434) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 42040811520+613099 ≤ Nat.count Nat.Prime 42055802880 :=
  join_positive_delta (a:=42040811520) (b:=42048307200) (c:=42055802880) (u:=306852) (v:=306247) (w:=613099) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 42025697280+1230533 ≤ Nat.count Nat.Prime 42055802880 :=
  join_positive_delta (a:=42025697280) (b:=42040811520) (c:=42055802880) (u:=617434) (v:=613099) (w:=1230533) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 41996451840+2426203 ≤ Nat.count Nat.Prime 42055802880 :=
  join_positive_delta (a:=41996451840) (b:=42025697280) (c:=42055802880) (u:=1195670) (v:=1230533) (w:=2426203) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 41929973760+5144434 ≤ Nat.count Nat.Prime 42055802880 :=
  join_positive_delta (a:=41929973760) (b:=41996451840) (c:=42055802880) (u:=2718231) (v:=2426203) (w:=5144434) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 41802915840+10338818 ≤ Nat.count Nat.Prime 42055802880 :=
  join_positive_delta (a:=41802915840) (b:=41929973760) (c:=42055802880) (u:=5194384) (v:=5144434) (w:=10338818) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 42055802880+607738 ≤ Nat.count Nat.Prime 42070671360 :=
  join_positive_delta (a:=42055802880) (b:=42063288424) (c:=42070671360) (u:=305734) (v:=302004) (w:=607738) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 42055802880+909098 ≤ Nat.count Nat.Prime 42078044160 :=
  join_positive_delta (a:=42055802880) (b:=42070671360) (c:=42078044160) (u:=607738) (v:=301360) (w:=909098) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 42078044160+618470 ≤ Nat.count Nat.Prime 42093158400 :=
  join_positive_delta (a:=42078044160) (b:=42085662720) (c:=42093158400) (u:=311790) (v:=306680) (w:=618470) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 42055802880+1527568 ≤ Nat.count Nat.Prime 42093158400 :=
  join_positive_delta (a:=42055802880) (b:=42078044160) (c:=42093158400) (u:=909098) (v:=618470) (w:=1527568) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 42093158400+622985 ≤ Nat.count Nat.Prime 42108395520 :=
  join_positive_delta (a:=42093158400) (b:=42100776960) (c:=42108395520) (u:=311661) (v:=311324) (w:=622985) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 42108395520+627678 ≤ Nat.count Nat.Prime 42123755520 :=
  join_positive_delta (a:=42108395520) (b:=42116136960) (c:=42123755520) (u:=316107) (v:=311571) (w:=627678) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 42093158400+1250663 ≤ Nat.count Nat.Prime 42123755520 :=
  join_positive_delta (a:=42093158400) (b:=42108395520) (c:=42123755520) (u:=622985) (v:=627678) (w:=1250663) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 42055802880+2778231 ≤ Nat.count Nat.Prime 42123755520 :=
  join_positive_delta (a:=42055802880) (b:=42093158400) (c:=42123755520) (u:=1527568) (v:=1250663) (w:=2778231) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 42123755520+608119 ≤ Nat.count Nat.Prime 42138624000 :=
  join_positive_delta (a:=42123755520) (b:=42131251200) (c:=42138624000) (u:=306704) (v:=301415) (w:=608119) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 42138624000+608502 ≤ Nat.count Nat.Prime 42153492480 :=
  join_positive_delta (a:=42138624000) (b:=42145900679) (c:=42153492480) (u:=297558) (v:=310944) (w:=608502) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 42123755520+1216621 ≤ Nat.count Nat.Prime 42153492480 :=
  join_positive_delta (a:=42123755520) (b:=42138624000) (c:=42153492480) (u:=608119) (v:=608502) (w:=1216621) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 42153492480+602703 ≤ Nat.count Nat.Prime 42168238080 :=
  join_positive_delta (a:=42153492480) (b:=42161111040) (c:=42168238080) (u:=311812) (v:=290891) (w:=602703) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 42168238080+607582 ≤ Nat.count Nat.Prime 42183106560 :=
  join_positive_delta (a:=42168238080) (b:=42175856640) (c:=42183106560) (u:=311172) (v:=296410) (w:=607582) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 42153492480+1210285 ≤ Nat.count Nat.Prime 42183106560 :=
  join_positive_delta (a:=42153492480) (b:=42168238080) (c:=42183106560) (u:=602703) (v:=607582) (w:=1210285) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 42123755520+2426906 ≤ Nat.count Nat.Prime 42183106560 :=
  join_positive_delta (a:=42123755520) (b:=42153492480) (c:=42183106560) (u:=1216621) (v:=1210285) (w:=2426906) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 42055802880+5205137 ≤ Nat.count Nat.Prime 42183106560 :=
  join_positive_delta (a:=42055802880) (b:=42123755520) (c:=42183106560) (u:=2778231) (v:=2426906) (w:=5205137) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 42183106560+607497 ≤ Nat.count Nat.Prime 42197975040 :=
  join_positive_delta (a:=42183106560) (b:=42190710450) (c:=42197975040) (u:=310595) (v:=296902) (w:=607497) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 42183106560+923775 ≤ Nat.count Nat.Prime 42205716480 :=
  join_positive_delta (a:=42183106560) (b:=42197975040) (c:=42205716480) (u:=607497) (v:=316278) (w:=923775) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 42205716480+597993 ≤ Nat.count Nat.Prime 42220339200 :=
  join_positive_delta (a:=42205716480) (b:=42213151086) (c:=42220339200) (u:=303772) (v:=294221) (w:=597993) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 42183106560+1521768 ≤ Nat.count Nat.Prime 42220339200 :=
  join_positive_delta (a:=42183106560) (b:=42205716480) (c:=42220339200) (u:=923775) (v:=597993) (w:=1521768) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 42220339200+612352 ≤ Nat.count Nat.Prime 42235330560 :=
  join_positive_delta (a:=42220339200) (b:=42228080640) (c:=42235330560) (u:=316284) (v:=296068) (w:=612352) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 42235330560+603599 ≤ Nat.count Nat.Prime 42250076160 :=
  join_positive_delta (a:=42235330560) (b:=42242826240) (c:=42250076160) (u:=306744) (v:=296855) (w:=603599) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 42220339200+1215951 ≤ Nat.count Nat.Prime 42250076160 :=
  join_positive_delta (a:=42220339200) (b:=42235330560) (c:=42250076160) (u:=612352) (v:=603599) (w:=1215951) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 42183106560+2737719 ≤ Nat.count Nat.Prime 42250076160 :=
  join_positive_delta (a:=42183106560) (b:=42220339200) (c:=42250076160) (u:=1521768) (v:=1215951) (w:=2737719) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 42250076160+612553 ≤ Nat.count Nat.Prime 42265067520 :=
  join_positive_delta (a:=42250076160) (b:=42257571840) (c:=42265067520) (u:=305731) (v:=306822) (w:=612553) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 42265067520+617298 ≤ Nat.count Nat.Prime 42280181760 :=
  join_positive_delta (a:=42265067520) (b:=42272686080) (c:=42280181760) (u:=310972) (v:=306326) (w:=617298) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 42250076160+1229851 ≤ Nat.count Nat.Prime 42280181760 :=
  join_positive_delta (a:=42250076160) (b:=42265067520) (c:=42280181760) (u:=612553) (v:=617298) (w:=1229851) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 42280181760+607589 ≤ Nat.count Nat.Prime 42295050240 :=
  join_positive_delta (a:=42280181760) (b:=42287554560) (c:=42295050240) (u:=301248) (v:=306341) (w:=607589) b4096_4160 b4160_4224 (by decide)
theorem b4224_4321 : Nat.count Nat.Prime 42295050240+457203 ≤ Nat.count Nat.Prime 42306232320 :=
  join_positive_delta (a:=42295050240) (b:=42302545920) (c:=42306232320) (u:=306367) (v:=150836) (w:=457203) b4224_4288 b4288_4321 (by decide)
theorem b4096_4321 : Nat.count Nat.Prime 42280181760+1064792 ≤ Nat.count Nat.Prime 42306232320 :=
  join_positive_delta (a:=42280181760) (b:=42295050240) (c:=42306232320) (u:=607589) (v:=457203) (w:=1064792) b4096_4224 b4224_4321 (by decide)
theorem b3840_4321 : Nat.count Nat.Prime 42250076160+2294643 ≤ Nat.count Nat.Prime 42306232320 :=
  join_positive_delta (a:=42250076160) (b:=42280181760) (c:=42306232320) (u:=1229851) (v:=1064792) (w:=2294643) b3840_4096 b4096_4321 (by decide)
theorem b3264_4321 : Nat.count Nat.Prime 42183106560+5032362 ≤ Nat.count Nat.Prime 42306232320 :=
  join_positive_delta (a:=42183106560) (b:=42250076160) (c:=42306232320) (u:=2737719) (v:=2294643) (w:=5032362) b3264_3840 b3840_4321 (by decide)
theorem b2176_4321 : Nat.count Nat.Prime 42055802880+10237499 ≤ Nat.count Nat.Prime 42306232320 :=
  join_positive_delta (a:=42055802880) (b:=42183106560) (c:=42306232320) (u:=5205137) (v:=5032362) (w:=10237499) b2176_3264 b3264_4321 (by decide)
theorem b0_4321 : Nat.count Nat.Prime 41802915840+20576317 ≤ Nat.count Nat.Prime 42306232320 :=
  join_positive_delta (a:=41802915840) (b:=42055802880) (c:=42306232320) (u:=10338818) (v:=10237499) (w:=20576317) b0_2176 b2176_4321 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41802915840=1785740913 := h0
theorem c4321 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42306232320=1806317230 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42055802880=1796079731 :=
  positive_midpoint (a:=41802915840) (b:=42055802880) (c:=42306232320) (lo:=1785740913) (mid:=1796079731) (hi:=1806317230) (u:=10338818) (v:=10237499) b0_2176 b2176_4321 (c0 h0 h1) (c4321 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41929973760=1790935297 :=
  positive_midpoint (a:=41802915840) (b:=41929973760) (c:=42055802880) (lo:=1785740913) (mid:=1790935297) (hi:=1796079731) (u:=5194384) (v:=5144434) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41870131200=1788488611 :=
  positive_midpoint (a:=41802915840) (b:=41870131200) (c:=41929973760) (lo:=1785740913) (mid:=1788488611) (hi:=1790935297) (u:=2747698) (v:=2446686) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41840517120=1787277109 :=
  positive_midpoint (a:=41802915840) (b:=41840517120) (c:=41870131200) (lo:=1785740913) (mid:=1787277109) (hi:=1788488611) (u:=1536196) (v:=1211502) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825648640=1786669986 :=
  positive_midpoint (a:=41802915840) (b:=41825648640) (c:=41840517120) (lo:=1785740913) (mid:=1786669986) (hi:=1787277109) (u:=929073) (v:=607123) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41817907200=1786353723 :=
  positive_midpoint (a:=41802915840) (b:=41817907200) (c:=41825648640) (lo:=1785740913) (mid:=1786353723) (hi:=1786669986) (u:=612810) (v:=316263) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41810534400=1786052269 :=
  positive_midpoint (a:=41802915840) (b:=41810534400) (c:=41817907200) (lo:=1785740913) (mid:=1786052269) (hi:=1786353723) (u:=311356) (v:=301454) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41833021440=1786971329 :=
  positive_midpoint (a:=41825648640) (b:=41833021440) (c:=41840517120) (lo:=1786669986) (mid:=1786971329) (hi:=1787277109) (u:=301343) (v:=305780) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41855385600=1787885755 :=
  positive_midpoint (a:=41840517120) (b:=41855385600) (c:=41870131200) (lo:=1787277109) (mid:=1787885755) (hi:=1788488611) (u:=608646) (v:=602856) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41848135680=1787589258 :=
  positive_midpoint (a:=41840517120) (b:=41848135680) (c:=41855385600) (lo:=1787277109) (mid:=1787589258) (hi:=1787885755) (u:=312149) (v:=296497) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41862758400=1788186803 :=
  positive_midpoint (a:=41855385600) (b:=41862758400) (c:=41870131200) (lo:=1787885755) (mid:=1788186803) (hi:=1788488611) (u:=301048) (v:=301808) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41899868160=1789704095 :=
  positive_midpoint (a:=41870131200) (b:=41899868160) (c:=41929973760) (lo:=1788488611) (mid:=1789704095) (hi:=1790935297) (u:=1215484) (v:=1231202) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41885245440=1789107082 :=
  positive_midpoint (a:=41870131200) (b:=41885245440) (c:=41899868160) (lo:=1788488611) (mid:=1789107082) (hi:=1789704095) (u:=618471) (v:=597013) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41877749760=1788800468 :=
  positive_midpoint (a:=41870131200) (b:=41877749760) (c:=41885245440) (lo:=1788488611) (mid:=1788800468) (hi:=1789107082) (u:=311857) (v:=306614) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41892495360=1789403049 :=
  positive_midpoint (a:=41885245440) (b:=41892495360) (c:=41899868160) (lo:=1789107082) (mid:=1789403049) (hi:=1789704095) (u:=295967) (v:=301046) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41914982400=1790322754 :=
  positive_midpoint (a:=41899868160) (b:=41914982400) (c:=41929973760) (lo:=1789704095) (mid:=1790322754) (hi:=1790935297) (u:=618659) (v:=612543) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41907240960=1790006053 :=
  positive_midpoint (a:=41899868160) (b:=41907240960) (c:=41914982400) (lo:=1789704095) (mid:=1790006053) (hi:=1790322754) (u:=301958) (v:=316701) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41922600960=1790634098 :=
  positive_midpoint (a:=41914982400) (b:=41922600960) (c:=41929973760) (lo:=1790322754) (mid:=1790634098) (hi:=1790935297) (u:=311344) (v:=301199) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41996451840=1793653528 :=
  positive_midpoint (a:=41929973760) (b:=41996451840) (c:=42055802880) (lo:=1790935297) (mid:=1793653528) (hi:=1796079731) (u:=2718231) (v:=2426203) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41966960640=1792447089 :=
  positive_midpoint (a:=41929973760) (b:=41966960640) (c:=41996451840) (lo:=1790935297) (mid:=1792447089) (hi:=1793653528) (u:=1511792) (v:=1206439) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41952215040=1791844643 :=
  positive_midpoint (a:=41929973760) (b:=41952215040) (c:=41966960640) (lo:=1790935297) (mid:=1791844643) (hi:=1792447089) (u:=909346) (v:=602446) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41944719360=1791538309 :=
  positive_midpoint (a:=41929973760) (b:=41944719360) (c:=41952215040) (lo:=1790935297) (mid:=1791538309) (hi:=1791844643) (u:=603012) (v:=306334) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41937337231=1791236160 :=
  positive_midpoint (a:=41929973760) (b:=41937337231) (c:=41944719360) (lo:=1790935297) (mid:=1791236160) (hi:=1791538309) (u:=300863) (v:=302149) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41959587840=1792146062 :=
  positive_midpoint (a:=41952215040) (b:=41959587840) (c:=41966960640) (lo:=1791844643) (mid:=1792146062) (hi:=1792447089) (u:=301419) (v:=301027) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41981583360=1793045114 :=
  positive_midpoint (a:=41966960640) (b:=41981583360) (c:=41996451840) (lo:=1792447089) (mid:=1793045114) (hi:=1793653528) (u:=598025) (v:=608414) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41974456320=1792753580 :=
  positive_midpoint (a:=41966960640) (b:=41974456320) (c:=41981583360) (lo:=1792447089) (mid:=1792753580) (hi:=1793045114) (u:=306491) (v:=291534) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41988956160=1793346821 :=
  positive_midpoint (a:=41981583360) (b:=41988956160) (c:=41996451840) (lo:=1793045114) (mid:=1793346821) (hi:=1793653528) (u:=301707) (v:=306707) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42025697280=1794849198 :=
  positive_midpoint (a:=41996451840) (b:=42025697280) (c:=42055802880) (lo:=1793653528) (mid:=1794849198) (hi:=1796079731) (u:=1195670) (v:=1230533) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42011197440=1794256456 :=
  positive_midpoint (a:=41996451840) (b:=42011197440) (c:=42025697280) (lo:=1793653528) (mid:=1794256456) (hi:=1794849198) (u:=602928) (v:=592742) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42003578880=1793944990 :=
  positive_midpoint (a:=41996451840) (b:=42003578880) (c:=42011197440) (lo:=1793653528) (mid:=1793944990) (hi:=1794256456) (u:=291462) (v:=311466) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42018447360=1794552462 :=
  positive_midpoint (a:=42011197440) (b:=42018447360) (c:=42025697280) (lo:=1794256456) (mid:=1794552462) (hi:=1794849198) (u:=296006) (v:=296736) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42040811520=1795466632 :=
  positive_midpoint (a:=42025697280) (b:=42040811520) (c:=42055802880) (lo:=1794849198) (mid:=1795466632) (hi:=1796079731) (u:=617434) (v:=613099) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42033315840=1795160182 :=
  positive_midpoint (a:=42025697280) (b:=42033315840) (c:=42040811520) (lo:=1794849198) (mid:=1795160182) (hi:=1795466632) (u:=310984) (v:=306450) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42048307200=1795773484 :=
  positive_midpoint (a:=42040811520) (b:=42048307200) (c:=42055802880) (lo:=1795466632) (mid:=1795773484) (hi:=1796079731) (u:=306852) (v:=306247) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42183106560=1801284868 :=
  positive_midpoint (a:=42055802880) (b:=42183106560) (c:=42306232320) (lo:=1796079731) (mid:=1801284868) (hi:=1806317230) (u:=5205137) (v:=5032362) b2176_3264 b3264_4321 (c2176 h0 h1) (c4321 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42123755520=1798857962 :=
  positive_midpoint (a:=42055802880) (b:=42123755520) (c:=42183106560) (lo:=1796079731) (mid:=1798857962) (hi:=1801284868) (u:=2778231) (v:=2426906) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42093158400=1797607299 :=
  positive_midpoint (a:=42055802880) (b:=42093158400) (c:=42123755520) (lo:=1796079731) (mid:=1797607299) (hi:=1798857962) (u:=1527568) (v:=1250663) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42078044160=1796988829 :=
  positive_midpoint (a:=42055802880) (b:=42078044160) (c:=42093158400) (lo:=1796079731) (mid:=1796988829) (hi:=1797607299) (u:=909098) (v:=618470) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42070671360=1796687469 :=
  positive_midpoint (a:=42055802880) (b:=42070671360) (c:=42078044160) (lo:=1796079731) (mid:=1796687469) (hi:=1796988829) (u:=607738) (v:=301360) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42063288424=1796385465 :=
  positive_midpoint (a:=42055802880) (b:=42063288424) (c:=42070671360) (lo:=1796079731) (mid:=1796385465) (hi:=1796687469) (u:=305734) (v:=302004) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42085662720=1797300619 :=
  positive_midpoint (a:=42078044160) (b:=42085662720) (c:=42093158400) (lo:=1796988829) (mid:=1797300619) (hi:=1797607299) (u:=311790) (v:=306680) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42108395520=1798230284 :=
  positive_midpoint (a:=42093158400) (b:=42108395520) (c:=42123755520) (lo:=1797607299) (mid:=1798230284) (hi:=1798857962) (u:=622985) (v:=627678) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42100776960=1797918960 :=
  positive_midpoint (a:=42093158400) (b:=42100776960) (c:=42108395520) (lo:=1797607299) (mid:=1797918960) (hi:=1798230284) (u:=311661) (v:=311324) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42116136960=1798546391 :=
  positive_midpoint (a:=42108395520) (b:=42116136960) (c:=42123755520) (lo:=1798230284) (mid:=1798546391) (hi:=1798857962) (u:=316107) (v:=311571) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42153492480=1800074583 :=
  positive_midpoint (a:=42123755520) (b:=42153492480) (c:=42183106560) (lo:=1798857962) (mid:=1800074583) (hi:=1801284868) (u:=1216621) (v:=1210285) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42138624000=1799466081 :=
  positive_midpoint (a:=42123755520) (b:=42138624000) (c:=42153492480) (lo:=1798857962) (mid:=1799466081) (hi:=1800074583) (u:=608119) (v:=608502) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42131251200=1799164666 :=
  positive_midpoint (a:=42123755520) (b:=42131251200) (c:=42138624000) (lo:=1798857962) (mid:=1799164666) (hi:=1799466081) (u:=306704) (v:=301415) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42145900679=1799763639 :=
  positive_midpoint (a:=42138624000) (b:=42145900679) (c:=42153492480) (lo:=1799466081) (mid:=1799763639) (hi:=1800074583) (u:=297558) (v:=310944) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42168238080=1800677286 :=
  positive_midpoint (a:=42153492480) (b:=42168238080) (c:=42183106560) (lo:=1800074583) (mid:=1800677286) (hi:=1801284868) (u:=602703) (v:=607582) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42161111040=1800386395 :=
  positive_midpoint (a:=42153492480) (b:=42161111040) (c:=42168238080) (lo:=1800074583) (mid:=1800386395) (hi:=1800677286) (u:=311812) (v:=290891) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42175856640=1800988458 :=
  positive_midpoint (a:=42168238080) (b:=42175856640) (c:=42183106560) (lo:=1800677286) (mid:=1800988458) (hi:=1801284868) (u:=311172) (v:=296410) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42250076160=1804022587 :=
  positive_midpoint (a:=42183106560) (b:=42250076160) (c:=42306232320) (lo:=1801284868) (mid:=1804022587) (hi:=1806317230) (u:=2737719) (v:=2294643) b3264_3840 b3840_4321 (c3264 h0 h1) (c4321 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42220339200=1802806636 :=
  positive_midpoint (a:=42183106560) (b:=42220339200) (c:=42250076160) (lo:=1801284868) (mid:=1802806636) (hi:=1804022587) (u:=1521768) (v:=1215951) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42205716480=1802208643 :=
  positive_midpoint (a:=42183106560) (b:=42205716480) (c:=42220339200) (lo:=1801284868) (mid:=1802208643) (hi:=1802806636) (u:=923775) (v:=597993) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42197975040=1801892365 :=
  positive_midpoint (a:=42183106560) (b:=42197975040) (c:=42205716480) (lo:=1801284868) (mid:=1801892365) (hi:=1802208643) (u:=607497) (v:=316278) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42190710450=1801595463 :=
  positive_midpoint (a:=42183106560) (b:=42190710450) (c:=42197975040) (lo:=1801284868) (mid:=1801595463) (hi:=1801892365) (u:=310595) (v:=296902) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42213151086=1802512415 :=
  positive_midpoint (a:=42205716480) (b:=42213151086) (c:=42220339200) (lo:=1802208643) (mid:=1802512415) (hi:=1802806636) (u:=303772) (v:=294221) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42235330560=1803418988 :=
  positive_midpoint (a:=42220339200) (b:=42235330560) (c:=42250076160) (lo:=1802806636) (mid:=1803418988) (hi:=1804022587) (u:=612352) (v:=603599) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42228080640=1803122920 :=
  positive_midpoint (a:=42220339200) (b:=42228080640) (c:=42235330560) (lo:=1802806636) (mid:=1803122920) (hi:=1803418988) (u:=316284) (v:=296068) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42242826240=1803725732 :=
  positive_midpoint (a:=42235330560) (b:=42242826240) (c:=42250076160) (lo:=1803418988) (mid:=1803725732) (hi:=1804022587) (u:=306744) (v:=296855) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42280181760=1805252438 :=
  positive_midpoint (a:=42250076160) (b:=42280181760) (c:=42306232320) (lo:=1804022587) (mid:=1805252438) (hi:=1806317230) (u:=1229851) (v:=1064792) b3840_4096 b4096_4321 (c3840 h0 h1) (c4321 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42265067520=1804635140 :=
  positive_midpoint (a:=42250076160) (b:=42265067520) (c:=42280181760) (lo:=1804022587) (mid:=1804635140) (hi:=1805252438) (u:=612553) (v:=617298) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42257571840=1804328318 :=
  positive_midpoint (a:=42250076160) (b:=42257571840) (c:=42265067520) (lo:=1804022587) (mid:=1804328318) (hi:=1804635140) (u:=305731) (v:=306822) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42272686080=1804946112 :=
  positive_midpoint (a:=42265067520) (b:=42272686080) (c:=42280181760) (lo:=1804635140) (mid:=1804946112) (hi:=1805252438) (u:=310972) (v:=306326) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42295050240=1805860027 :=
  positive_midpoint (a:=42280181760) (b:=42295050240) (c:=42306232320) (lo:=1805252438) (mid:=1805860027) (hi:=1806317230) (u:=607589) (v:=457203) b4096_4224 b4224_4321 (c4096 h0 h1) (c4321 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42287554560=1805553686 :=
  positive_midpoint (a:=42280181760) (b:=42287554560) (c:=42295050240) (lo:=1805252438) (mid:=1805553686) (hi:=1805860027) (u:=301248) (v:=306341) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 42302545920=1806166394 :=
  positive_midpoint (a:=42295050240) (b:=42302545920) (c:=42306232320) (lo:=1805860027) (mid:=1806166394) (hi:=1806317230) (u:=306367) (v:=150836) b4224_4288 b4288_4321 (c4224 h0 h1) (c4321 h0 h1) (by decide) (by decide)
end ConfirmedCensus41802915840To42306232320
