module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38783016960To39286333440Bounds0
import ConfirmedCensus38783016960To39286333440Bounds1
import ConfirmedCensus38783016960To39286333440Bounds10
import ConfirmedCensus38783016960To39286333440Bounds11
import ConfirmedCensus38783016960To39286333440Bounds12
import ConfirmedCensus38783016960To39286333440Bounds13
import ConfirmedCensus38783016960To39286333440Bounds14
import ConfirmedCensus38783016960To39286333440Bounds15
import ConfirmedCensus38783016960To39286333440Bounds16
import ConfirmedCensus38783016960To39286333440Bounds17
import ConfirmedCensus38783016960To39286333440Bounds18
import ConfirmedCensus38783016960To39286333440Bounds19
import ConfirmedCensus38783016960To39286333440Bounds2
import ConfirmedCensus38783016960To39286333440Bounds20
import ConfirmedCensus38783016960To39286333440Bounds21
import ConfirmedCensus38783016960To39286333440Bounds22
import ConfirmedCensus38783016960To39286333440Bounds23
import ConfirmedCensus38783016960To39286333440Bounds24
import ConfirmedCensus38783016960To39286333440Bounds25
import ConfirmedCensus38783016960To39286333440Bounds26
import ConfirmedCensus38783016960To39286333440Bounds27
import ConfirmedCensus38783016960To39286333440Bounds28
import ConfirmedCensus38783016960To39286333440Bounds29
import ConfirmedCensus38783016960To39286333440Bounds3
import ConfirmedCensus38783016960To39286333440Bounds30
import ConfirmedCensus38783016960To39286333440Bounds31
import ConfirmedCensus38783016960To39286333440Bounds32
import ConfirmedCensus38783016960To39286333440Bounds33
import ConfirmedCensus38783016960To39286333440Bounds34
import ConfirmedCensus38783016960To39286333440Bounds35
import ConfirmedCensus38783016960To39286333440Bounds36
import ConfirmedCensus38783016960To39286333440Bounds37
import ConfirmedCensus38783016960To39286333440Bounds38
import ConfirmedCensus38783016960To39286333440Bounds39
import ConfirmedCensus38783016960To39286333440Bounds4
import ConfirmedCensus38783016960To39286333440Bounds40
import ConfirmedCensus38783016960To39286333440Bounds41
import ConfirmedCensus38783016960To39286333440Bounds42
import ConfirmedCensus38783016960To39286333440Bounds43
import ConfirmedCensus38783016960To39286333440Bounds44
import ConfirmedCensus38783016960To39286333440Bounds45
import ConfirmedCensus38783016960To39286333440Bounds46
import ConfirmedCensus38783016960To39286333440Bounds47
import ConfirmedCensus38783016960To39286333440Bounds48
import ConfirmedCensus38783016960To39286333440Bounds49
import ConfirmedCensus38783016960To39286333440Bounds5
import ConfirmedCensus38783016960To39286333440Bounds50
import ConfirmedCensus38783016960To39286333440Bounds51
import ConfirmedCensus38783016960To39286333440Bounds52
import ConfirmedCensus38783016960To39286333440Bounds53
import ConfirmedCensus38783016960To39286333440Bounds54
import ConfirmedCensus38783016960To39286333440Bounds55
import ConfirmedCensus38783016960To39286333440Bounds56
import ConfirmedCensus38783016960To39286333440Bounds57
import ConfirmedCensus38783016960To39286333440Bounds58
import ConfirmedCensus38783016960To39286333440Bounds59
import ConfirmedCensus38783016960To39286333440Bounds6
import ConfirmedCensus38783016960To39286333440Bounds60
import ConfirmedCensus38783016960To39286333440Bounds61
import ConfirmedCensus38783016960To39286333440Bounds62
import ConfirmedCensus38783016960To39286333440Bounds63
import ConfirmedCensus38783016960To39286333440Bounds64
import ConfirmedCensus38783016960To39286333440Bounds65
import ConfirmedCensus38783016960To39286333440Bounds66
import ConfirmedCensus38783016960To39286333440Bounds67
import ConfirmedCensus38783016960To39286333440Bounds68
import ConfirmedCensus38783016960To39286333440Bounds7
import ConfirmedCensus38783016960To39286333440Bounds8
import ConfirmedCensus38783016960To39286333440Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38783016960To39286333440
theorem b0_128 : Nat.count Nat.Prime 38783016960+624783 ≤ Nat.count Nat.Prime 38798254080 :=
  join_positive_delta (a:=38783016960) (b:=38790635520) (c:=38798254080) (u:=312248) (v:=312535) (w:=624783) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 38783016960+922309 ≤ Nat.count Nat.Prime 38805504000 :=
  join_positive_delta (a:=38783016960) (b:=38798254080) (c:=38805504000) (u:=624783) (v:=297526) (w:=922309) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 38805504000+609051 ≤ Nat.count Nat.Prime 38820372480 :=
  join_positive_delta (a:=38805504000) (b:=38812876800) (c:=38820372480) (u:=301977) (v:=307074) (w:=609051) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 38783016960+1531360 ≤ Nat.count Nat.Prime 38820372480 :=
  join_positive_delta (a:=38783016960) (b:=38805504000) (c:=38820372480) (u:=922309) (v:=609051) (w:=1531360) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 38820372480+614732 ≤ Nat.count Nat.Prime 38835363840 :=
  join_positive_delta (a:=38820372480) (b:=38827991040) (c:=38835363840) (u:=312320) (v:=302412) (w:=614732) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 38835363840+599272 ≤ Nat.count Nat.Prime 38849986560 :=
  join_positive_delta (a:=38835363840) (b:=38842736640) (c:=38849986560) (u:=302173) (v:=297099) (w:=599272) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 38820372480+1214004 ≤ Nat.count Nat.Prime 38849986560 :=
  join_positive_delta (a:=38820372480) (b:=38835363840) (c:=38849986560) (u:=614732) (v:=599272) (w:=1214004) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 38783016960+2745364 ≤ Nat.count Nat.Prime 38849986560 :=
  join_positive_delta (a:=38783016960) (b:=38820372480) (c:=38849986560) (u:=1531360) (v:=1214004) (w:=2745364) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 38849986560+604267 ≤ Nat.count Nat.Prime 38864732160 :=
  join_positive_delta (a:=38849986560) (b:=38857359360) (c:=38864732160) (u:=302158) (v:=302109) (w:=604267) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 38849986560+896229 ≤ Nat.count Nat.Prime 38871859200 :=
  join_positive_delta (a:=38849986560) (b:=38864732160) (c:=38871859200) (u:=604267) (v:=291962) (w:=896229) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 38871859200+604724 ≤ Nat.count Nat.Prime 38886604800 :=
  join_positive_delta (a:=38871859200) (b:=38879232000) (c:=38886604800) (u:=302142) (v:=302582) (w:=604724) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 38849986560+1500953 ≤ Nat.count Nat.Prime 38886604800 :=
  join_positive_delta (a:=38849986560) (b:=38871859200) (c:=38886604800) (u:=896229) (v:=604724) (w:=1500953) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 38886604800+610258 ≤ Nat.count Nat.Prime 38901473280 :=
  join_positive_delta (a:=38886604800) (b:=38894223360) (c:=38901473280) (u:=312328) (v:=297930) (w:=610258) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 38901473280+620086 ≤ Nat.count Nat.Prime 38916587520 :=
  join_positive_delta (a:=38901473280) (b:=38909091840) (c:=38916587520) (u:=312399) (v:=307687) (w:=620086) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 38886604800+1230344 ≤ Nat.count Nat.Prime 38916587520 :=
  join_positive_delta (a:=38886604800) (b:=38901473280) (c:=38916587520) (u:=610258) (v:=620086) (w:=1230344) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 38849986560+2731297 ≤ Nat.count Nat.Prime 38916587520 :=
  join_positive_delta (a:=38849986560) (b:=38886604800) (c:=38916587520) (u:=1500953) (v:=1230344) (w:=2731297) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 38783016960+5476661 ≤ Nat.count Nat.Prime 38916587520 :=
  join_positive_delta (a:=38783016960) (b:=38849986560) (c:=38916587520) (u:=2745364) (v:=2731297) (w:=5476661) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 38916587520+604819 ≤ Nat.count Nat.Prime 38931333120 :=
  join_positive_delta (a:=38916587520) (b:=38924083200) (c:=38931333120) (u:=307330) (v:=297489) (w:=604819) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 38916587520+917159 ≤ Nat.count Nat.Prime 38938951680 :=
  join_positive_delta (a:=38916587520) (b:=38931333120) (c:=38938951680) (u:=604819) (v:=312340) (w:=917159) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 38938951680+614698 ≤ Nat.count Nat.Prime 38953943040 :=
  join_positive_delta (a:=38938951680) (b:=38946447360) (c:=38953943040) (u:=307433) (v:=307265) (w:=614698) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 38916587520+1531857 ≤ Nat.count Nat.Prime 38953943040 :=
  join_positive_delta (a:=38916587520) (b:=38938951680) (c:=38953943040) (u:=917159) (v:=614698) (w:=1531857) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 38953943040+615865 ≤ Nat.count Nat.Prime 38968934400 :=
  join_positive_delta (a:=38953943040) (b:=38961561600) (c:=38968934400) (u:=312684) (v:=303181) (w:=615865) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 38968934400+604617 ≤ Nat.count Nat.Prime 38983680000 :=
  join_positive_delta (a:=38968934400) (b:=38976173865) (c:=38983680000) (u:=296966) (v:=307651) (w:=604617) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 38953943040+1220482 ≤ Nat.count Nat.Prime 38983680000 :=
  join_positive_delta (a:=38953943040) (b:=38968934400) (c:=38983680000) (u:=615865) (v:=604617) (w:=1220482) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 38916587520+2752339 ≤ Nat.count Nat.Prime 38983680000 :=
  join_positive_delta (a:=38916587520) (b:=38953943040) (c:=38983680000) (u:=1531857) (v:=1220482) (w:=2752339) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 38983680000+599697 ≤ Nat.count Nat.Prime 38998302720 :=
  join_positive_delta (a:=38983680000) (b:=38990807040) (c:=38998302720) (u:=292524) (v:=307173) (w:=599697) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 38998302720+614737 ≤ Nat.count Nat.Prime 39013294080 :=
  join_positive_delta (a:=38998302720) (b:=39005921280) (c:=39013294080) (u:=312570) (v:=302167) (w:=614737) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 38983680000+1214434 ≤ Nat.count Nat.Prime 39013294080 :=
  join_positive_delta (a:=38983680000) (b:=38998302720) (c:=39013294080) (u:=599697) (v:=614737) (w:=1214434) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 39013294080+625228 ≤ Nat.count Nat.Prime 39028531200 :=
  join_positive_delta (a:=39013294080) (b:=39020666880) (c:=39028531200) (u:=302557) (v:=322671) (w:=625228) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 39028531200+589557 ≤ Nat.count Nat.Prime 39042908160 :=
  join_positive_delta (a:=39028531200) (b:=39035658240) (c:=39042908160) (u:=292196) (v:=297361) (w:=589557) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 39013294080+1214785 ≤ Nat.count Nat.Prime 39042908160 :=
  join_positive_delta (a:=39013294080) (b:=39028531200) (c:=39042908160) (u:=625228) (v:=589557) (w:=1214785) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 38983680000+2429219 ≤ Nat.count Nat.Prime 39042908160 :=
  join_positive_delta (a:=38983680000) (b:=39013294080) (c:=39042908160) (u:=1214434) (v:=1214785) (w:=2429219) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 38916587520+5181558 ≤ Nat.count Nat.Prime 39042908160 :=
  join_positive_delta (a:=38916587520) (b:=38983680000) (c:=39042908160) (u:=2752339) (v:=2429219) (w:=5181558) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 38783016960+10658219 ≤ Nat.count Nat.Prime 39042908160 :=
  join_positive_delta (a:=38783016960) (b:=38916587520) (c:=39042908160) (u:=5476661) (v:=5181558) (w:=10658219) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 39042908160+609968 ≤ Nat.count Nat.Prime 39057770349 :=
  join_positive_delta (a:=39042908160) (b:=39050403840) (c:=39057770349) (u:=307456) (v:=302512) (w:=609968) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 39042908160+912240 ≤ Nat.count Nat.Prime 39065149440 :=
  join_positive_delta (a:=39042908160) (b:=39057770349) (c:=39065149440) (u:=609968) (v:=302272) (w:=912240) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 39065149440+598216 ≤ Nat.count Nat.Prime 39079750046 :=
  join_positive_delta (a:=39065149440) (b:=39072399360) (c:=39079750046) (u:=296784) (v:=301432) (w:=598216) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 39042908160+1510456 ≤ Nat.count Nat.Prime 39079750046 :=
  join_positive_delta (a:=39042908160) (b:=39065149440) (c:=39079750046) (u:=912240) (v:=598216) (w:=1510456) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 39079750046+600393 ≤ Nat.count Nat.Prime 39094394880 :=
  join_positive_delta (a:=39079750046) (b:=39086776553) (c:=39094394880) (u:=288060) (v:=312333) (w:=600393) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 39094394880+608711 ≤ Nat.count Nat.Prime 39109263360 :=
  join_positive_delta (a:=39094394880) (b:=39101767680) (c:=39109263360) (u:=301760) (v:=306951) (w:=608711) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 39079750046+1209104 ≤ Nat.count Nat.Prime 39109263360 :=
  join_positive_delta (a:=39079750046) (b:=39094394880) (c:=39109263360) (u:=600393) (v:=608711) (w:=1209104) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 39042908160+2719560 ≤ Nat.count Nat.Prime 39109263360 :=
  join_positive_delta (a:=39042908160) (b:=39079750046) (c:=39109263360) (u:=1510456) (v:=1209104) (w:=2719560) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 39109263360+598714 ≤ Nat.count Nat.Prime 39123886080 :=
  join_positive_delta (a:=39109263360) (b:=39116513280) (c:=39123886080) (u:=296781) (v:=301933) (w:=598714) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 39123886080+604684 ≤ Nat.count Nat.Prime 39138631680 :=
  join_positive_delta (a:=39123886080) (b:=39131258880) (c:=39138631680) (u:=302336) (v:=302348) (w:=604684) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 39109263360+1203398 ≤ Nat.count Nat.Prime 39138631680 :=
  join_positive_delta (a:=39109263360) (b:=39123886080) (c:=39138631680) (u:=598714) (v:=604684) (w:=1203398) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 39138631680+599881 ≤ Nat.count Nat.Prime 39153254400 :=
  join_positive_delta (a:=39138631680) (b:=39145758720) (c:=39153254400) (u:=292295) (v:=307586) (w:=599881) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 39153254400+614519 ≤ Nat.count Nat.Prime 39168245760 :=
  join_positive_delta (a:=39153254400) (b:=39160750080) (c:=39168245760) (u:=307375) (v:=307144) (w:=614519) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 39138631680+1214400 ≤ Nat.count Nat.Prime 39168245760 :=
  join_positive_delta (a:=39138631680) (b:=39153254400) (c:=39168245760) (u:=599881) (v:=614519) (w:=1214400) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 39109263360+2417798 ≤ Nat.count Nat.Prime 39168245760 :=
  join_positive_delta (a:=39109263360) (b:=39138631680) (c:=39168245760) (u:=1203398) (v:=1214400) (w:=2417798) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 39042908160+5137358 ≤ Nat.count Nat.Prime 39168245760 :=
  join_positive_delta (a:=39042908160) (b:=39109263360) (c:=39168245760) (u:=2719560) (v:=2417798) (w:=5137358) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 39168245760+614312 ≤ Nat.count Nat.Prime 39183237120 :=
  join_positive_delta (a:=39168245760) (b:=39175987200) (c:=39183237120) (u:=316920) (v:=297392) (w:=614312) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 39168245760+900784 ≤ Nat.count Nat.Prime 39190241280 :=
  join_positive_delta (a:=39168245760) (b:=39183237120) (c:=39190241280) (u:=614312) (v:=286472) (w:=900784) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 39190241280+595805 ≤ Nat.count Nat.Prime 39204770437 :=
  join_positive_delta (a:=39190241280) (b:=39197491200) (c:=39204770437) (u:=297569) (v:=298236) (w:=595805) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 39168245760+1496589 ≤ Nat.count Nat.Prime 39204770437 :=
  join_positive_delta (a:=39168245760) (b:=39190241280) (c:=39204770437) (u:=900784) (v:=595805) (w:=1496589) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 39204770437+598610 ≤ Nat.count Nat.Prime 39219363840 :=
  join_positive_delta (a:=39204770437) (b:=39212149493) (c:=39219363840) (u:=302655) (v:=295955) (w:=598610) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 39219363840+599188 ≤ Nat.count Nat.Prime 39233986560 :=
  join_positive_delta (a:=39219363840) (b:=39226613760) (c:=39233986560) (u:=297026) (v:=302162) (w:=599188) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 39204770437+1197798 ≤ Nat.count Nat.Prime 39233986560 :=
  join_positive_delta (a:=39204770437) (b:=39219363840) (c:=39233986560) (u:=598610) (v:=599188) (w:=1197798) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 39168245760+2694387 ≤ Nat.count Nat.Prime 39233986560 :=
  join_positive_delta (a:=39168245760) (b:=39204770437) (c:=39233986560) (u:=1496589) (v:=1197798) (w:=2694387) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 39233986560+599827 ≤ Nat.count Nat.Prime 39248609280 :=
  join_positive_delta (a:=39233986560) (b:=39241359360) (c:=39248609280) (u:=302561) (v:=297266) (w:=599827) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 39248609280+594291 ≤ Nat.count Nat.Prime 39263109120 :=
  join_positive_delta (a:=39248609280) (b:=39255736320) (c:=39263109120) (u:=292240) (v:=302051) (w:=594291) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 39233986560+1194118 ≤ Nat.count Nat.Prime 39263109120 :=
  join_positive_delta (a:=39233986560) (b:=39248609280) (c:=39263109120) (u:=599827) (v:=594291) (w:=1194118) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 39263109120+619261 ≤ Nat.count Nat.Prime 39278223360 :=
  join_positive_delta (a:=39263109120) (b:=39270604800) (c:=39278223360) (u:=307441) (v:=311820) (w:=619261) b4160_4224 b4224_4288 (by decide)
theorem b4288_4356 : Nat.count Nat.Prime 39278223360+332744 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=39278223360) (b:=39285841920) (c:=39286333440) (u:=312603) (v:=20141) (w:=332744) b4288_4352 b4352_4356 (by decide)
theorem b4160_4356 : Nat.count Nat.Prime 39263109120+952005 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=39263109120) (b:=39278223360) (c:=39286333440) (u:=619261) (v:=332744) (w:=952005) b4160_4288 b4288_4356 (by decide)
theorem b3904_4356 : Nat.count Nat.Prime 39233986560+2146123 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=39233986560) (b:=39263109120) (c:=39286333440) (u:=1194118) (v:=952005) (w:=2146123) b3904_4160 b4160_4356 (by decide)
theorem b3328_4356 : Nat.count Nat.Prime 39168245760+4840510 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=39168245760) (b:=39233986560) (c:=39286333440) (u:=2694387) (v:=2146123) (w:=4840510) b3328_3904 b3904_4356 (by decide)
theorem b2240_4356 : Nat.count Nat.Prime 39042908160+9977868 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=39042908160) (b:=39168245760) (c:=39286333440) (u:=5137358) (v:=4840510) (w:=9977868) b2240_3328 b3328_4356 (by decide)
theorem b0_4356 : Nat.count Nat.Prime 38783016960+20636087 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=38783016960) (b:=39042908160) (c:=39286333440) (u:=10658219) (v:=9977868) (w:=20636087) b0_2240 b2240_4356 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38783016960=1662073780 := h0
theorem c4356 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39286333440=1682709867 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39042908160=1672731999 :=
  positive_midpoint (a:=38783016960) (b:=39042908160) (c:=39286333440) (lo:=1662073780) (mid:=1672731999) (hi:=1682709867) (u:=10658219) (v:=9977868) b0_2240 b2240_4356 (c0 h0 h1) (c4356 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38916587520=1667550441 :=
  positive_midpoint (a:=38783016960) (b:=38916587520) (c:=39042908160) (lo:=1662073780) (mid:=1667550441) (hi:=1672731999) (u:=5476661) (v:=5181558) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38849986560=1664819144 :=
  positive_midpoint (a:=38783016960) (b:=38849986560) (c:=38916587520) (lo:=1662073780) (mid:=1664819144) (hi:=1667550441) (u:=2745364) (v:=2731297) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38820372480=1663605140 :=
  positive_midpoint (a:=38783016960) (b:=38820372480) (c:=38849986560) (lo:=1662073780) (mid:=1663605140) (hi:=1664819144) (u:=1531360) (v:=1214004) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38805504000=1662996089 :=
  positive_midpoint (a:=38783016960) (b:=38805504000) (c:=38820372480) (lo:=1662073780) (mid:=1662996089) (hi:=1663605140) (u:=922309) (v:=609051) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38798254080=1662698563 :=
  positive_midpoint (a:=38783016960) (b:=38798254080) (c:=38805504000) (lo:=1662073780) (mid:=1662698563) (hi:=1662996089) (u:=624783) (v:=297526) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38790635520=1662386028 :=
  positive_midpoint (a:=38783016960) (b:=38790635520) (c:=38798254080) (lo:=1662073780) (mid:=1662386028) (hi:=1662698563) (u:=312248) (v:=312535) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38812876800=1663298066 :=
  positive_midpoint (a:=38805504000) (b:=38812876800) (c:=38820372480) (lo:=1662996089) (mid:=1663298066) (hi:=1663605140) (u:=301977) (v:=307074) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38835363840=1664219872 :=
  positive_midpoint (a:=38820372480) (b:=38835363840) (c:=38849986560) (lo:=1663605140) (mid:=1664219872) (hi:=1664819144) (u:=614732) (v:=599272) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38827991040=1663917460 :=
  positive_midpoint (a:=38820372480) (b:=38827991040) (c:=38835363840) (lo:=1663605140) (mid:=1663917460) (hi:=1664219872) (u:=312320) (v:=302412) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38842736640=1664522045 :=
  positive_midpoint (a:=38835363840) (b:=38842736640) (c:=38849986560) (lo:=1664219872) (mid:=1664522045) (hi:=1664819144) (u:=302173) (v:=297099) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38886604800=1666320097 :=
  positive_midpoint (a:=38849986560) (b:=38886604800) (c:=38916587520) (lo:=1664819144) (mid:=1666320097) (hi:=1667550441) (u:=1500953) (v:=1230344) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38871859200=1665715373 :=
  positive_midpoint (a:=38849986560) (b:=38871859200) (c:=38886604800) (lo:=1664819144) (mid:=1665715373) (hi:=1666320097) (u:=896229) (v:=604724) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38864732160=1665423411 :=
  positive_midpoint (a:=38849986560) (b:=38864732160) (c:=38871859200) (lo:=1664819144) (mid:=1665423411) (hi:=1665715373) (u:=604267) (v:=291962) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38857359360=1665121302 :=
  positive_midpoint (a:=38849986560) (b:=38857359360) (c:=38864732160) (lo:=1664819144) (mid:=1665121302) (hi:=1665423411) (u:=302158) (v:=302109) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38879232000=1666017515 :=
  positive_midpoint (a:=38871859200) (b:=38879232000) (c:=38886604800) (lo:=1665715373) (mid:=1666017515) (hi:=1666320097) (u:=302142) (v:=302582) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38901473280=1666930355 :=
  positive_midpoint (a:=38886604800) (b:=38901473280) (c:=38916587520) (lo:=1666320097) (mid:=1666930355) (hi:=1667550441) (u:=610258) (v:=620086) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38894223360=1666632425 :=
  positive_midpoint (a:=38886604800) (b:=38894223360) (c:=38901473280) (lo:=1666320097) (mid:=1666632425) (hi:=1666930355) (u:=312328) (v:=297930) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38909091840=1667242754 :=
  positive_midpoint (a:=38901473280) (b:=38909091840) (c:=38916587520) (lo:=1666930355) (mid:=1667242754) (hi:=1667550441) (u:=312399) (v:=307687) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38983680000=1670302780 :=
  positive_midpoint (a:=38916587520) (b:=38983680000) (c:=39042908160) (lo:=1667550441) (mid:=1670302780) (hi:=1672731999) (u:=2752339) (v:=2429219) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38953943040=1669082298 :=
  positive_midpoint (a:=38916587520) (b:=38953943040) (c:=38983680000) (lo:=1667550441) (mid:=1669082298) (hi:=1670302780) (u:=1531857) (v:=1220482) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38938951680=1668467600 :=
  positive_midpoint (a:=38916587520) (b:=38938951680) (c:=38953943040) (lo:=1667550441) (mid:=1668467600) (hi:=1669082298) (u:=917159) (v:=614698) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38931333120=1668155260 :=
  positive_midpoint (a:=38916587520) (b:=38931333120) (c:=38938951680) (lo:=1667550441) (mid:=1668155260) (hi:=1668467600) (u:=604819) (v:=312340) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38924083200=1667857771 :=
  positive_midpoint (a:=38916587520) (b:=38924083200) (c:=38931333120) (lo:=1667550441) (mid:=1667857771) (hi:=1668155260) (u:=307330) (v:=297489) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38946447360=1668775033 :=
  positive_midpoint (a:=38938951680) (b:=38946447360) (c:=38953943040) (lo:=1668467600) (mid:=1668775033) (hi:=1669082298) (u:=307433) (v:=307265) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38968934400=1669698163 :=
  positive_midpoint (a:=38953943040) (b:=38968934400) (c:=38983680000) (lo:=1669082298) (mid:=1669698163) (hi:=1670302780) (u:=615865) (v:=604617) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38961561600=1669394982 :=
  positive_midpoint (a:=38953943040) (b:=38961561600) (c:=38968934400) (lo:=1669082298) (mid:=1669394982) (hi:=1669698163) (u:=312684) (v:=303181) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38976173865=1669995129 :=
  positive_midpoint (a:=38968934400) (b:=38976173865) (c:=38983680000) (lo:=1669698163) (mid:=1669995129) (hi:=1670302780) (u:=296966) (v:=307651) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39013294080=1671517214 :=
  positive_midpoint (a:=38983680000) (b:=39013294080) (c:=39042908160) (lo:=1670302780) (mid:=1671517214) (hi:=1672731999) (u:=1214434) (v:=1214785) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38998302720=1670902477 :=
  positive_midpoint (a:=38983680000) (b:=38998302720) (c:=39013294080) (lo:=1670302780) (mid:=1670902477) (hi:=1671517214) (u:=599697) (v:=614737) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38990807040=1670595304 :=
  positive_midpoint (a:=38983680000) (b:=38990807040) (c:=38998302720) (lo:=1670302780) (mid:=1670595304) (hi:=1670902477) (u:=292524) (v:=307173) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39005921280=1671215047 :=
  positive_midpoint (a:=38998302720) (b:=39005921280) (c:=39013294080) (lo:=1670902477) (mid:=1671215047) (hi:=1671517214) (u:=312570) (v:=302167) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39028531200=1672142442 :=
  positive_midpoint (a:=39013294080) (b:=39028531200) (c:=39042908160) (lo:=1671517214) (mid:=1672142442) (hi:=1672731999) (u:=625228) (v:=589557) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39020666880=1671819771 :=
  positive_midpoint (a:=39013294080) (b:=39020666880) (c:=39028531200) (lo:=1671517214) (mid:=1671819771) (hi:=1672142442) (u:=302557) (v:=322671) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39035658240=1672434638 :=
  positive_midpoint (a:=39028531200) (b:=39035658240) (c:=39042908160) (lo:=1672142442) (mid:=1672434638) (hi:=1672731999) (u:=292196) (v:=297361) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39168245760=1677869357 :=
  positive_midpoint (a:=39042908160) (b:=39168245760) (c:=39286333440) (lo:=1672731999) (mid:=1677869357) (hi:=1682709867) (u:=5137358) (v:=4840510) b2240_3328 b3328_4356 (c2240 h0 h1) (c4356 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39109263360=1675451559 :=
  positive_midpoint (a:=39042908160) (b:=39109263360) (c:=39168245760) (lo:=1672731999) (mid:=1675451559) (hi:=1677869357) (u:=2719560) (v:=2417798) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39079750046=1674242455 :=
  positive_midpoint (a:=39042908160) (b:=39079750046) (c:=39109263360) (lo:=1672731999) (mid:=1674242455) (hi:=1675451559) (u:=1510456) (v:=1209104) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39065149440=1673644239 :=
  positive_midpoint (a:=39042908160) (b:=39065149440) (c:=39079750046) (lo:=1672731999) (mid:=1673644239) (hi:=1674242455) (u:=912240) (v:=598216) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39057770349=1673341967 :=
  positive_midpoint (a:=39042908160) (b:=39057770349) (c:=39065149440) (lo:=1672731999) (mid:=1673341967) (hi:=1673644239) (u:=609968) (v:=302272) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39050403840=1673039455 :=
  positive_midpoint (a:=39042908160) (b:=39050403840) (c:=39057770349) (lo:=1672731999) (mid:=1673039455) (hi:=1673341967) (u:=307456) (v:=302512) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39072399360=1673941023 :=
  positive_midpoint (a:=39065149440) (b:=39072399360) (c:=39079750046) (lo:=1673644239) (mid:=1673941023) (hi:=1674242455) (u:=296784) (v:=301432) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39094394880=1674842848 :=
  positive_midpoint (a:=39079750046) (b:=39094394880) (c:=39109263360) (lo:=1674242455) (mid:=1674842848) (hi:=1675451559) (u:=600393) (v:=608711) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39086776553=1674530515 :=
  positive_midpoint (a:=39079750046) (b:=39086776553) (c:=39094394880) (lo:=1674242455) (mid:=1674530515) (hi:=1674842848) (u:=288060) (v:=312333) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39101767680=1675144608 :=
  positive_midpoint (a:=39094394880) (b:=39101767680) (c:=39109263360) (lo:=1674842848) (mid:=1675144608) (hi:=1675451559) (u:=301760) (v:=306951) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39138631680=1676654957 :=
  positive_midpoint (a:=39109263360) (b:=39138631680) (c:=39168245760) (lo:=1675451559) (mid:=1676654957) (hi:=1677869357) (u:=1203398) (v:=1214400) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39123886080=1676050273 :=
  positive_midpoint (a:=39109263360) (b:=39123886080) (c:=39138631680) (lo:=1675451559) (mid:=1676050273) (hi:=1676654957) (u:=598714) (v:=604684) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39116513280=1675748340 :=
  positive_midpoint (a:=39109263360) (b:=39116513280) (c:=39123886080) (lo:=1675451559) (mid:=1675748340) (hi:=1676050273) (u:=296781) (v:=301933) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39131258880=1676352609 :=
  positive_midpoint (a:=39123886080) (b:=39131258880) (c:=39138631680) (lo:=1676050273) (mid:=1676352609) (hi:=1676654957) (u:=302336) (v:=302348) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39153254400=1677254838 :=
  positive_midpoint (a:=39138631680) (b:=39153254400) (c:=39168245760) (lo:=1676654957) (mid:=1677254838) (hi:=1677869357) (u:=599881) (v:=614519) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39145758720=1676947252 :=
  positive_midpoint (a:=39138631680) (b:=39145758720) (c:=39153254400) (lo:=1676654957) (mid:=1676947252) (hi:=1677254838) (u:=292295) (v:=307586) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39160750080=1677562213 :=
  positive_midpoint (a:=39153254400) (b:=39160750080) (c:=39168245760) (lo:=1677254838) (mid:=1677562213) (hi:=1677869357) (u:=307375) (v:=307144) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39233986560=1680563744 :=
  positive_midpoint (a:=39168245760) (b:=39233986560) (c:=39286333440) (lo:=1677869357) (mid:=1680563744) (hi:=1682709867) (u:=2694387) (v:=2146123) b3328_3904 b3904_4356 (c3328 h0 h1) (c4356 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39204770437=1679365946 :=
  positive_midpoint (a:=39168245760) (b:=39204770437) (c:=39233986560) (lo:=1677869357) (mid:=1679365946) (hi:=1680563744) (u:=1496589) (v:=1197798) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39190241280=1678770141 :=
  positive_midpoint (a:=39168245760) (b:=39190241280) (c:=39204770437) (lo:=1677869357) (mid:=1678770141) (hi:=1679365946) (u:=900784) (v:=595805) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39183237120=1678483669 :=
  positive_midpoint (a:=39168245760) (b:=39183237120) (c:=39190241280) (lo:=1677869357) (mid:=1678483669) (hi:=1678770141) (u:=614312) (v:=286472) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39175987200=1678186277 :=
  positive_midpoint (a:=39168245760) (b:=39175987200) (c:=39183237120) (lo:=1677869357) (mid:=1678186277) (hi:=1678483669) (u:=316920) (v:=297392) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39197491200=1679067710 :=
  positive_midpoint (a:=39190241280) (b:=39197491200) (c:=39204770437) (lo:=1678770141) (mid:=1679067710) (hi:=1679365946) (u:=297569) (v:=298236) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39219363840=1679964556 :=
  positive_midpoint (a:=39204770437) (b:=39219363840) (c:=39233986560) (lo:=1679365946) (mid:=1679964556) (hi:=1680563744) (u:=598610) (v:=599188) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39212149493=1679668601 :=
  positive_midpoint (a:=39204770437) (b:=39212149493) (c:=39219363840) (lo:=1679365946) (mid:=1679668601) (hi:=1679964556) (u:=302655) (v:=295955) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39226613760=1680261582 :=
  positive_midpoint (a:=39219363840) (b:=39226613760) (c:=39233986560) (lo:=1679964556) (mid:=1680261582) (hi:=1680563744) (u:=297026) (v:=302162) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39263109120=1681757862 :=
  positive_midpoint (a:=39233986560) (b:=39263109120) (c:=39286333440) (lo:=1680563744) (mid:=1681757862) (hi:=1682709867) (u:=1194118) (v:=952005) b3904_4160 b4160_4356 (c3904 h0 h1) (c4356 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39248609280=1681163571 :=
  positive_midpoint (a:=39233986560) (b:=39248609280) (c:=39263109120) (lo:=1680563744) (mid:=1681163571) (hi:=1681757862) (u:=599827) (v:=594291) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39241359360=1680866305 :=
  positive_midpoint (a:=39233986560) (b:=39241359360) (c:=39248609280) (lo:=1680563744) (mid:=1680866305) (hi:=1681163571) (u:=302561) (v:=297266) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39255736320=1681455811 :=
  positive_midpoint (a:=39248609280) (b:=39255736320) (c:=39263109120) (lo:=1681163571) (mid:=1681455811) (hi:=1681757862) (u:=292240) (v:=302051) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39278223360=1682377123 :=
  positive_midpoint (a:=39263109120) (b:=39278223360) (c:=39286333440) (lo:=1681757862) (mid:=1682377123) (hi:=1682709867) (u:=619261) (v:=332744) b4160_4288 b4288_4356 (c4160 h0 h1) (c4356 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39270604800=1682065303 :=
  positive_midpoint (a:=39263109120) (b:=39270604800) (c:=39278223360) (lo:=1681757862) (mid:=1682065303) (hi:=1682377123) (u:=307441) (v:=311820) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39285841920=1682689726 :=
  positive_midpoint (a:=39278223360) (b:=39285841920) (c:=39286333440) (lo:=1682377123) (mid:=1682689726) (hi:=1682709867) (u:=312603) (v:=20141) b4288_4352 b4352_4356 (c4288 h0 h1) (c4356 h0 h1) (by decide) (by decide)
end ConfirmedCensus38783016960To39286333440
