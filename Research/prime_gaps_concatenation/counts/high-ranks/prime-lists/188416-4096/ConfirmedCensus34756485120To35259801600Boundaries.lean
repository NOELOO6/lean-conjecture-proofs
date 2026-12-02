module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34756485120To35259801600Bounds0
import ConfirmedCensus34756485120To35259801600Bounds1
import ConfirmedCensus34756485120To35259801600Bounds10
import ConfirmedCensus34756485120To35259801600Bounds11
import ConfirmedCensus34756485120To35259801600Bounds12
import ConfirmedCensus34756485120To35259801600Bounds13
import ConfirmedCensus34756485120To35259801600Bounds14
import ConfirmedCensus34756485120To35259801600Bounds15
import ConfirmedCensus34756485120To35259801600Bounds16
import ConfirmedCensus34756485120To35259801600Bounds17
import ConfirmedCensus34756485120To35259801600Bounds18
import ConfirmedCensus34756485120To35259801600Bounds19
import ConfirmedCensus34756485120To35259801600Bounds2
import ConfirmedCensus34756485120To35259801600Bounds20
import ConfirmedCensus34756485120To35259801600Bounds21
import ConfirmedCensus34756485120To35259801600Bounds22
import ConfirmedCensus34756485120To35259801600Bounds23
import ConfirmedCensus34756485120To35259801600Bounds24
import ConfirmedCensus34756485120To35259801600Bounds25
import ConfirmedCensus34756485120To35259801600Bounds26
import ConfirmedCensus34756485120To35259801600Bounds27
import ConfirmedCensus34756485120To35259801600Bounds28
import ConfirmedCensus34756485120To35259801600Bounds29
import ConfirmedCensus34756485120To35259801600Bounds3
import ConfirmedCensus34756485120To35259801600Bounds30
import ConfirmedCensus34756485120To35259801600Bounds31
import ConfirmedCensus34756485120To35259801600Bounds32
import ConfirmedCensus34756485120To35259801600Bounds33
import ConfirmedCensus34756485120To35259801600Bounds34
import ConfirmedCensus34756485120To35259801600Bounds35
import ConfirmedCensus34756485120To35259801600Bounds36
import ConfirmedCensus34756485120To35259801600Bounds37
import ConfirmedCensus34756485120To35259801600Bounds38
import ConfirmedCensus34756485120To35259801600Bounds39
import ConfirmedCensus34756485120To35259801600Bounds4
import ConfirmedCensus34756485120To35259801600Bounds40
import ConfirmedCensus34756485120To35259801600Bounds41
import ConfirmedCensus34756485120To35259801600Bounds42
import ConfirmedCensus34756485120To35259801600Bounds43
import ConfirmedCensus34756485120To35259801600Bounds44
import ConfirmedCensus34756485120To35259801600Bounds45
import ConfirmedCensus34756485120To35259801600Bounds46
import ConfirmedCensus34756485120To35259801600Bounds47
import ConfirmedCensus34756485120To35259801600Bounds48
import ConfirmedCensus34756485120To35259801600Bounds49
import ConfirmedCensus34756485120To35259801600Bounds5
import ConfirmedCensus34756485120To35259801600Bounds50
import ConfirmedCensus34756485120To35259801600Bounds51
import ConfirmedCensus34756485120To35259801600Bounds52
import ConfirmedCensus34756485120To35259801600Bounds53
import ConfirmedCensus34756485120To35259801600Bounds54
import ConfirmedCensus34756485120To35259801600Bounds55
import ConfirmedCensus34756485120To35259801600Bounds56
import ConfirmedCensus34756485120To35259801600Bounds57
import ConfirmedCensus34756485120To35259801600Bounds58
import ConfirmedCensus34756485120To35259801600Bounds59
import ConfirmedCensus34756485120To35259801600Bounds6
import ConfirmedCensus34756485120To35259801600Bounds60
import ConfirmedCensus34756485120To35259801600Bounds61
import ConfirmedCensus34756485120To35259801600Bounds62
import ConfirmedCensus34756485120To35259801600Bounds63
import ConfirmedCensus34756485120To35259801600Bounds64
import ConfirmedCensus34756485120To35259801600Bounds65
import ConfirmedCensus34756485120To35259801600Bounds66
import ConfirmedCensus34756485120To35259801600Bounds67
import ConfirmedCensus34756485120To35259801600Bounds68
import ConfirmedCensus34756485120To35259801600Bounds7
import ConfirmedCensus34756485120To35259801600Bounds8
import ConfirmedCensus34756485120To35259801600Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34756485120To35259801600
theorem b0_128 : Nat.count Nat.Prime 34756485120+607521 ≤ Nat.count Nat.Prime 34771230720 :=
  join_positive_delta (a:=34756485120) (b:=34763735040) (c:=34771230720) (u:=298631) (v:=308890) (w:=607521) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 34756485120+911102 ≤ Nat.count Nat.Prime 34778603520 :=
  join_positive_delta (a:=34756485120) (b:=34771230720) (c:=34778603520) (u:=607521) (v:=303581) (w:=911102) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 34778603520+622860 ≤ Nat.count Nat.Prime 34793717760 :=
  join_positive_delta (a:=34778603520) (b:=34786099200) (c:=34793717760) (u:=309106) (v:=313754) (w:=622860) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 34756485120+1533962 ≤ Nat.count Nat.Prime 34793717760 :=
  join_positive_delta (a:=34756485120) (b:=34778603520) (c:=34793717760) (u:=911102) (v:=622860) (w:=1533962) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 34793717760+596442 ≤ Nat.count Nat.Prime 34808217600 :=
  join_positive_delta (a:=34793717760) (b:=34801128949) (c:=34808217600) (u:=304833) (v:=291609) (w:=596442) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 34808217600+587657 ≤ Nat.count Nat.Prime 34822471680 :=
  join_positive_delta (a:=34808217600) (b:=34815098880) (c:=34822471680) (u:=283327) (v:=304330) (w:=587657) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 34793717760+1184099 ≤ Nat.count Nat.Prime 34822471680 :=
  join_positive_delta (a:=34793717760) (b:=34808217600) (c:=34822471680) (u:=596442) (v:=587657) (w:=1184099) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 34756485120+2718061 ≤ Nat.count Nat.Prime 34822471680 :=
  join_positive_delta (a:=34756485120) (b:=34793717760) (c:=34822471680) (u:=1533962) (v:=1184099) (w:=2718061) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 34822471680+587055 ≤ Nat.count Nat.Prime 34836725760 :=
  join_positive_delta (a:=34822471680) (b:=34829598720) (c:=34836725760) (u:=293345) (v:=293710) (w:=587055) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 34822471680+895540 ≤ Nat.count Nat.Prime 34844221440 :=
  join_positive_delta (a:=34822471680) (b:=34836725760) (c:=34844221440) (u:=587055) (v:=308485) (w:=895540) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 34844221440+623202 ≤ Nat.count Nat.Prime 34859335680 :=
  join_positive_delta (a:=34844221440) (b:=34851717120) (c:=34859335680) (u:=308962) (v:=314240) (w:=623202) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 34822471680+1518742 ≤ Nat.count Nat.Prime 34859335680 :=
  join_positive_delta (a:=34822471680) (b:=34844221440) (c:=34859335680) (u:=895540) (v:=623202) (w:=1518742) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 34859335680+596693 ≤ Nat.count Nat.Prime 34873835520 :=
  join_positive_delta (a:=34859335680) (b:=34866831360) (c:=34873835520) (u:=308573) (v:=288120) (w:=596693) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 34873835520+602841 ≤ Nat.count Nat.Prime 34888458240 :=
  join_positive_delta (a:=34873835520) (b:=34881085440) (c:=34888458240) (u:=299014) (v:=303827) (w:=602841) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 34859335680+1199534 ≤ Nat.count Nat.Prime 34888458240 :=
  join_positive_delta (a:=34859335680) (b:=34873835520) (c:=34888458240) (u:=596693) (v:=602841) (w:=1199534) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 34822471680+2718276 ≤ Nat.count Nat.Prime 34888458240 :=
  join_positive_delta (a:=34822471680) (b:=34859335680) (c:=34888458240) (u:=1518742) (v:=1199534) (w:=2718276) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 34756485120+5436337 ≤ Nat.count Nat.Prime 34888458240 :=
  join_positive_delta (a:=34756485120) (b:=34822471680) (c:=34888458240) (u:=2718061) (v:=2718276) (w:=5436337) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 34888458240+592048 ≤ Nat.count Nat.Prime 34902835200 :=
  join_positive_delta (a:=34888458240) (b:=34895708160) (c:=34902835200) (u:=298598) (v:=293450) (w:=592048) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 34888458240+875882 ≤ Nat.count Nat.Prime 34909716480 :=
  join_positive_delta (a:=34888458240) (b:=34902835200) (c:=34909716480) (u:=592048) (v:=283834) (w:=875882) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 34909716480+603078 ≤ Nat.count Nat.Prime 34924339200 :=
  join_positive_delta (a:=34909716480) (b:=34916966400) (c:=34924339200) (u:=299118) (v:=303960) (w:=603078) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 34888458240+1478960 ≤ Nat.count Nat.Prime 34924339200 :=
  join_positive_delta (a:=34888458240) (b:=34909716480) (c:=34924339200) (u:=875882) (v:=603078) (w:=1478960) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 34924339200+622462 ≤ Nat.count Nat.Prime 34939453440 :=
  join_positive_delta (a:=34924339200) (b:=34931834880) (c:=34939453440) (u:=308992) (v:=313470) (w:=622462) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 34939453440+622667 ≤ Nat.count Nat.Prime 34954567680 :=
  join_positive_delta (a:=34939453440) (b:=34946949120) (c:=34954567680) (u:=308751) (v:=313916) (w:=622667) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 34924339200+1245129 ≤ Nat.count Nat.Prime 34954567680 :=
  join_positive_delta (a:=34924339200) (b:=34939453440) (c:=34954567680) (u:=622462) (v:=622667) (w:=1245129) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 34888458240+2724089 ≤ Nat.count Nat.Prime 34954567680 :=
  join_positive_delta (a:=34888458240) (b:=34924339200) (c:=34954567680) (u:=1478960) (v:=1245129) (w:=2724089) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 34954567680+587329 ≤ Nat.count Nat.Prime 34968821760 :=
  join_positive_delta (a:=34954567680) (b:=34961817600) (c:=34968821760) (u:=298587) (v:=288742) (w:=587329) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 34968821760+627501 ≤ Nat.count Nat.Prime 34984058880 :=
  join_positive_delta (a:=34968821760) (b:=34976317440) (c:=34984058880) (u:=308357) (v:=319144) (w:=627501) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 34954567680+1214830 ≤ Nat.count Nat.Prime 34984058880 :=
  join_positive_delta (a:=34954567680) (b:=34968821760) (c:=34984058880) (u:=587329) (v:=627501) (w:=1214830) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 34984058880+592866 ≤ Nat.count Nat.Prime 34998435840 :=
  join_positive_delta (a:=34984058880) (b:=34991431680) (c:=34998435840) (u:=303836) (v:=289030) (w:=592866) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 34998435840+585958 ≤ Nat.count Nat.Prime 35012657076 :=
  join_positive_delta (a:=34998435840) (b:=35005685760) (c:=35012657076) (u:=298617) (v:=287341) (w:=585958) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 34984058880+1178824 ≤ Nat.count Nat.Prime 35012657076 :=
  join_positive_delta (a:=34984058880) (b:=34998435840) (c:=35012657076) (u:=592866) (v:=585958) (w:=1178824) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 34954567680+2393654 ≤ Nat.count Nat.Prime 35012657076 :=
  join_positive_delta (a:=34954567680) (b:=34984058880) (c:=35012657076) (u:=1214830) (v:=1178824) (w:=2393654) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 34888458240+5117743 ≤ Nat.count Nat.Prime 35012657076 :=
  join_positive_delta (a:=34888458240) (b:=34954567680) (c:=35012657076) (u:=2724089) (v:=2393654) (w:=5117743) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 34756485120+10554080 ≤ Nat.count Nat.Prime 35012657076 :=
  join_positive_delta (a:=34756485120) (b:=34888458240) (c:=35012657076) (u:=5436337) (v:=5117743) (w:=10554080) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 35012657076+592594 ≤ Nat.count Nat.Prime 35027066880 :=
  join_positive_delta (a:=35012657076) (b:=35019816960) (c:=35027066880) (u:=294251) (v:=298343) (w:=592594) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 35012657076+891405 ≤ Nat.count Nat.Prime 35034316800 :=
  join_positive_delta (a:=35012657076) (b:=35027066880) (c:=35034316800) (u:=592594) (v:=298811) (w:=891405) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 35034316800+622032 ≤ Nat.count Nat.Prime 35049431040 :=
  join_positive_delta (a:=35034316800) (b:=35041812480) (c:=35049431040) (u:=308402) (v:=313630) (w:=622032) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 35012657076+1513437 ≤ Nat.count Nat.Prime 35049431040 :=
  join_positive_delta (a:=35012657076) (b:=35034316800) (c:=35049431040) (u:=891405) (v:=622032) (w:=1513437) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 35049431040+601809 ≤ Nat.count Nat.Prime 35064053760 :=
  join_positive_delta (a:=35049431040) (b:=35056680960) (c:=35064053760) (u:=298676) (v:=303133) (w:=601809) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 35064053760+591762 ≤ Nat.count Nat.Prime 35078430720 :=
  join_positive_delta (a:=35064053760) (b:=35071303680) (c:=35078430720) (u:=298527) (v:=293235) (w:=591762) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 35049431040+1193571 ≤ Nat.count Nat.Prime 35078430720 :=
  join_positive_delta (a:=35049431040) (b:=35064053760) (c:=35078430720) (u:=601809) (v:=591762) (w:=1193571) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 35012657076+2707008 ≤ Nat.count Nat.Prime 35078430720 :=
  join_positive_delta (a:=35012657076) (b:=35049431040) (c:=35078430720) (u:=1513437) (v:=1193571) (w:=2707008) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 35078430720+606469 ≤ Nat.count Nat.Prime 35093176320 :=
  join_positive_delta (a:=35078430720) (b:=35085803520) (c:=35093176320) (u:=302955) (v:=303514) (w:=606469) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 35093176320+612535 ≤ Nat.count Nat.Prime 35108044800 :=
  join_positive_delta (a:=35093176320) (b:=35100549120) (c:=35108044800) (u:=303854) (v:=308681) (w:=612535) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 35078430720+1219004 ≤ Nat.count Nat.Prime 35108044800 :=
  join_positive_delta (a:=35078430720) (b:=35093176320) (c:=35108044800) (u:=606469) (v:=612535) (w:=1219004) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 35108044800+567089 ≤ Nat.count Nat.Prime 35121807360 :=
  join_positive_delta (a:=35108044800) (b:=35115048960) (c:=35121807360) (u:=288630) (v:=278459) (w:=567089) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 35121807360+596888 ≤ Nat.count Nat.Prime 35136307200 :=
  join_positive_delta (a:=35121807360) (b:=35129057280) (c:=35136307200) (u:=298504) (v:=298384) (w:=596888) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 35108044800+1163977 ≤ Nat.count Nat.Prime 35136307200 :=
  join_positive_delta (a:=35108044800) (b:=35121807360) (c:=35136307200) (u:=567089) (v:=596888) (w:=1163977) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 35078430720+2382981 ≤ Nat.count Nat.Prime 35136307200 :=
  join_positive_delta (a:=35078430720) (b:=35108044800) (c:=35136307200) (u:=1219004) (v:=1163977) (w:=2382981) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 35012657076+5089989 ≤ Nat.count Nat.Prime 35136307200 :=
  join_positive_delta (a:=35012657076) (b:=35078430720) (c:=35136307200) (u:=2707008) (v:=2382981) (w:=5089989) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 35136307200+592103 ≤ Nat.count Nat.Prime 35150684160 :=
  join_positive_delta (a:=35136307200) (b:=35143434240) (c:=35150684160) (u:=293862) (v:=298241) (w:=592103) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 35136307200+890985 ≤ Nat.count Nat.Prime 35157934080 :=
  join_positive_delta (a:=35136307200) (b:=35150684160) (c:=35157934080) (u:=592103) (v:=298882) (w:=890985) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 35157934080+602507 ≤ Nat.count Nat.Prime 35172556800 :=
  join_positive_delta (a:=35157934080) (b:=35165061120) (c:=35172556800) (u:=293353) (v:=309154) (w:=602507) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 35136307200+1493492 ≤ Nat.count Nat.Prime 35172556800 :=
  join_positive_delta (a:=35136307200) (b:=35157934080) (c:=35172556800) (u:=890985) (v:=602507) (w:=1493492) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 35172556800+592095 ≤ Nat.count Nat.Prime 35186933760 :=
  join_positive_delta (a:=35172556800) (b:=35179806720) (c:=35186933760) (u:=298574) (v:=293521) (w:=592095) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 35186933760+586934 ≤ Nat.count Nat.Prime 35201187840 :=
  join_positive_delta (a:=35186933760) (b:=35194060800) (c:=35201187840) (u:=293240) (v:=293694) (w:=586934) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 35172556800+1179029 ≤ Nat.count Nat.Prime 35201187840 :=
  join_positive_delta (a:=35172556800) (b:=35186933760) (c:=35201187840) (u:=592095) (v:=586934) (w:=1179029) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 35136307200+2672521 ≤ Nat.count Nat.Prime 35201187840 :=
  join_positive_delta (a:=35136307200) (b:=35172556800) (c:=35201187840) (u:=1493492) (v:=1179029) (w:=2672521) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 35201187840+612416 ≤ Nat.count Nat.Prime 35216056320 :=
  join_positive_delta (a:=35201187840) (b:=35208437760) (c:=35216056320) (u:=298480) (v:=313936) (w:=612416) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 35216056320+607845 ≤ Nat.count Nat.Prime 35230801920 :=
  join_positive_delta (a:=35216056320) (b:=35223306240) (c:=35230801920) (u:=299222) (v:=308623) (w:=607845) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 35201187840+1220261 ≤ Nat.count Nat.Prime 35230801920 :=
  join_positive_delta (a:=35201187840) (b:=35216056320) (c:=35230801920) (u:=612416) (v:=607845) (w:=1220261) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 35230801920+591502 ≤ Nat.count Nat.Prime 35245178880 :=
  join_positive_delta (a:=35230801920) (b:=35237806080) (c:=35245178880) (u:=288100) (v:=303402) (w:=591502) b4160_4224 b4224_4288 (by decide)
theorem b4288_4414 : Nat.count Nat.Prime 35245178880+602296 ≤ Nat.count Nat.Prime 35259801600 :=
  join_positive_delta (a:=35245178880) (b:=35252551680) (c:=35259801600) (u:=303565) (v:=298731) (w:=602296) b4288_4352 b4352_4414 (by decide)
theorem b4160_4414 : Nat.count Nat.Prime 35230801920+1193798 ≤ Nat.count Nat.Prime 35259801600 :=
  join_positive_delta (a:=35230801920) (b:=35245178880) (c:=35259801600) (u:=591502) (v:=602296) (w:=1193798) b4160_4288 b4288_4414 (by decide)
theorem b3904_4414 : Nat.count Nat.Prime 35201187840+2414059 ≤ Nat.count Nat.Prime 35259801600 :=
  join_positive_delta (a:=35201187840) (b:=35230801920) (c:=35259801600) (u:=1220261) (v:=1193798) (w:=2414059) b3904_4160 b4160_4414 (by decide)
theorem b3328_4414 : Nat.count Nat.Prime 35136307200+5086580 ≤ Nat.count Nat.Prime 35259801600 :=
  join_positive_delta (a:=35136307200) (b:=35201187840) (c:=35259801600) (u:=2672521) (v:=2414059) (w:=5086580) b3328_3904 b3904_4414 (by decide)
theorem b2240_4414 : Nat.count Nat.Prime 35012657076+10176569 ≤ Nat.count Nat.Prime 35259801600 :=
  join_positive_delta (a:=35012657076) (b:=35136307200) (c:=35259801600) (u:=5089989) (v:=5086580) (w:=10176569) b2240_3328 b3328_4414 (by decide)
theorem b0_4414 : Nat.count Nat.Prime 34756485120+20730649 ≤ Nat.count Nat.Prime 35259801600 :=
  join_positive_delta (a:=34756485120) (b:=35012657076) (c:=35259801600) (u:=10554080) (v:=10176569) (w:=20730649) b0_2240 b2240_4414 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34756485120=1496557423 := h0
theorem c4414 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35259801600=1517288072 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35012657076=1507111503 :=
  positive_midpoint (a:=34756485120) (b:=35012657076) (c:=35259801600) (lo:=1496557423) (mid:=1507111503) (hi:=1517288072) (u:=10554080) (v:=10176569) b0_2240 b2240_4414 (c0 h0 h1) (c4414 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34888458240=1501993760 :=
  positive_midpoint (a:=34756485120) (b:=34888458240) (c:=35012657076) (lo:=1496557423) (mid:=1501993760) (hi:=1507111503) (u:=5436337) (v:=5117743) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34822471680=1499275484 :=
  positive_midpoint (a:=34756485120) (b:=34822471680) (c:=34888458240) (lo:=1496557423) (mid:=1499275484) (hi:=1501993760) (u:=2718061) (v:=2718276) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34793717760=1498091385 :=
  positive_midpoint (a:=34756485120) (b:=34793717760) (c:=34822471680) (lo:=1496557423) (mid:=1498091385) (hi:=1499275484) (u:=1533962) (v:=1184099) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778603520=1497468525 :=
  positive_midpoint (a:=34756485120) (b:=34778603520) (c:=34793717760) (lo:=1496557423) (mid:=1497468525) (hi:=1498091385) (u:=911102) (v:=622860) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34771230720=1497164944 :=
  positive_midpoint (a:=34756485120) (b:=34771230720) (c:=34778603520) (lo:=1496557423) (mid:=1497164944) (hi:=1497468525) (u:=607521) (v:=303581) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34763735040=1496856054 :=
  positive_midpoint (a:=34756485120) (b:=34763735040) (c:=34771230720) (lo:=1496557423) (mid:=1496856054) (hi:=1497164944) (u:=298631) (v:=308890) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34786099200=1497777631 :=
  positive_midpoint (a:=34778603520) (b:=34786099200) (c:=34793717760) (lo:=1497468525) (mid:=1497777631) (hi:=1498091385) (u:=309106) (v:=313754) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34808217600=1498687827 :=
  positive_midpoint (a:=34793717760) (b:=34808217600) (c:=34822471680) (lo:=1498091385) (mid:=1498687827) (hi:=1499275484) (u:=596442) (v:=587657) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34801128949=1498396218 :=
  positive_midpoint (a:=34793717760) (b:=34801128949) (c:=34808217600) (lo:=1498091385) (mid:=1498396218) (hi:=1498687827) (u:=304833) (v:=291609) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34815098880=1498971154 :=
  positive_midpoint (a:=34808217600) (b:=34815098880) (c:=34822471680) (lo:=1498687827) (mid:=1498971154) (hi:=1499275484) (u:=283327) (v:=304330) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34859335680=1500794226 :=
  positive_midpoint (a:=34822471680) (b:=34859335680) (c:=34888458240) (lo:=1499275484) (mid:=1500794226) (hi:=1501993760) (u:=1518742) (v:=1199534) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34844221440=1500171024 :=
  positive_midpoint (a:=34822471680) (b:=34844221440) (c:=34859335680) (lo:=1499275484) (mid:=1500171024) (hi:=1500794226) (u:=895540) (v:=623202) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34836725760=1499862539 :=
  positive_midpoint (a:=34822471680) (b:=34836725760) (c:=34844221440) (lo:=1499275484) (mid:=1499862539) (hi:=1500171024) (u:=587055) (v:=308485) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34829598720=1499568829 :=
  positive_midpoint (a:=34822471680) (b:=34829598720) (c:=34836725760) (lo:=1499275484) (mid:=1499568829) (hi:=1499862539) (u:=293345) (v:=293710) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34851717120=1500479986 :=
  positive_midpoint (a:=34844221440) (b:=34851717120) (c:=34859335680) (lo:=1500171024) (mid:=1500479986) (hi:=1500794226) (u:=308962) (v:=314240) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34873835520=1501390919 :=
  positive_midpoint (a:=34859335680) (b:=34873835520) (c:=34888458240) (lo:=1500794226) (mid:=1501390919) (hi:=1501993760) (u:=596693) (v:=602841) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34866831360=1501102799 :=
  positive_midpoint (a:=34859335680) (b:=34866831360) (c:=34873835520) (lo:=1500794226) (mid:=1501102799) (hi:=1501390919) (u:=308573) (v:=288120) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34881085440=1501689933 :=
  positive_midpoint (a:=34873835520) (b:=34881085440) (c:=34888458240) (lo:=1501390919) (mid:=1501689933) (hi:=1501993760) (u:=299014) (v:=303827) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34954567680=1504717849 :=
  positive_midpoint (a:=34888458240) (b:=34954567680) (c:=35012657076) (lo:=1501993760) (mid:=1504717849) (hi:=1507111503) (u:=2724089) (v:=2393654) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34924339200=1503472720 :=
  positive_midpoint (a:=34888458240) (b:=34924339200) (c:=34954567680) (lo:=1501993760) (mid:=1503472720) (hi:=1504717849) (u:=1478960) (v:=1245129) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34909716480=1502869642 :=
  positive_midpoint (a:=34888458240) (b:=34909716480) (c:=34924339200) (lo:=1501993760) (mid:=1502869642) (hi:=1503472720) (u:=875882) (v:=603078) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34902835200=1502585808 :=
  positive_midpoint (a:=34888458240) (b:=34902835200) (c:=34909716480) (lo:=1501993760) (mid:=1502585808) (hi:=1502869642) (u:=592048) (v:=283834) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34895708160=1502292358 :=
  positive_midpoint (a:=34888458240) (b:=34895708160) (c:=34902835200) (lo:=1501993760) (mid:=1502292358) (hi:=1502585808) (u:=298598) (v:=293450) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34916966400=1503168760 :=
  positive_midpoint (a:=34909716480) (b:=34916966400) (c:=34924339200) (lo:=1502869642) (mid:=1503168760) (hi:=1503472720) (u:=299118) (v:=303960) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34939453440=1504095182 :=
  positive_midpoint (a:=34924339200) (b:=34939453440) (c:=34954567680) (lo:=1503472720) (mid:=1504095182) (hi:=1504717849) (u:=622462) (v:=622667) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34931834880=1503781712 :=
  positive_midpoint (a:=34924339200) (b:=34931834880) (c:=34939453440) (lo:=1503472720) (mid:=1503781712) (hi:=1504095182) (u:=308992) (v:=313470) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34946949120=1504403933 :=
  positive_midpoint (a:=34939453440) (b:=34946949120) (c:=34954567680) (lo:=1504095182) (mid:=1504403933) (hi:=1504717849) (u:=308751) (v:=313916) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34984058880=1505932679 :=
  positive_midpoint (a:=34954567680) (b:=34984058880) (c:=35012657076) (lo:=1504717849) (mid:=1505932679) (hi:=1507111503) (u:=1214830) (v:=1178824) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34968821760=1505305178 :=
  positive_midpoint (a:=34954567680) (b:=34968821760) (c:=34984058880) (lo:=1504717849) (mid:=1505305178) (hi:=1505932679) (u:=587329) (v:=627501) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34961817600=1505016436 :=
  positive_midpoint (a:=34954567680) (b:=34961817600) (c:=34968821760) (lo:=1504717849) (mid:=1505016436) (hi:=1505305178) (u:=298587) (v:=288742) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34976317440=1505613535 :=
  positive_midpoint (a:=34968821760) (b:=34976317440) (c:=34984058880) (lo:=1505305178) (mid:=1505613535) (hi:=1505932679) (u:=308357) (v:=319144) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34998435840=1506525545 :=
  positive_midpoint (a:=34984058880) (b:=34998435840) (c:=35012657076) (lo:=1505932679) (mid:=1506525545) (hi:=1507111503) (u:=592866) (v:=585958) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34991431680=1506236515 :=
  positive_midpoint (a:=34984058880) (b:=34991431680) (c:=34998435840) (lo:=1505932679) (mid:=1506236515) (hi:=1506525545) (u:=303836) (v:=289030) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35005685760=1506824162 :=
  positive_midpoint (a:=34998435840) (b:=35005685760) (c:=35012657076) (lo:=1506525545) (mid:=1506824162) (hi:=1507111503) (u:=298617) (v:=287341) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35136307200=1512201492 :=
  positive_midpoint (a:=35012657076) (b:=35136307200) (c:=35259801600) (lo:=1507111503) (mid:=1512201492) (hi:=1517288072) (u:=5089989) (v:=5086580) b2240_3328 b3328_4414 (c2240 h0 h1) (c4414 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35078430720=1509818511 :=
  positive_midpoint (a:=35012657076) (b:=35078430720) (c:=35136307200) (lo:=1507111503) (mid:=1509818511) (hi:=1512201492) (u:=2707008) (v:=2382981) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35049431040=1508624940 :=
  positive_midpoint (a:=35012657076) (b:=35049431040) (c:=35078430720) (lo:=1507111503) (mid:=1508624940) (hi:=1509818511) (u:=1513437) (v:=1193571) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35034316800=1508002908 :=
  positive_midpoint (a:=35012657076) (b:=35034316800) (c:=35049431040) (lo:=1507111503) (mid:=1508002908) (hi:=1508624940) (u:=891405) (v:=622032) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35027066880=1507704097 :=
  positive_midpoint (a:=35012657076) (b:=35027066880) (c:=35034316800) (lo:=1507111503) (mid:=1507704097) (hi:=1508002908) (u:=592594) (v:=298811) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35019816960=1507405754 :=
  positive_midpoint (a:=35012657076) (b:=35019816960) (c:=35027066880) (lo:=1507111503) (mid:=1507405754) (hi:=1507704097) (u:=294251) (v:=298343) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35041812480=1508311310 :=
  positive_midpoint (a:=35034316800) (b:=35041812480) (c:=35049431040) (lo:=1508002908) (mid:=1508311310) (hi:=1508624940) (u:=308402) (v:=313630) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35064053760=1509226749 :=
  positive_midpoint (a:=35049431040) (b:=35064053760) (c:=35078430720) (lo:=1508624940) (mid:=1509226749) (hi:=1509818511) (u:=601809) (v:=591762) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35056680960=1508923616 :=
  positive_midpoint (a:=35049431040) (b:=35056680960) (c:=35064053760) (lo:=1508624940) (mid:=1508923616) (hi:=1509226749) (u:=298676) (v:=303133) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35071303680=1509525276 :=
  positive_midpoint (a:=35064053760) (b:=35071303680) (c:=35078430720) (lo:=1509226749) (mid:=1509525276) (hi:=1509818511) (u:=298527) (v:=293235) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35108044800=1511037515 :=
  positive_midpoint (a:=35078430720) (b:=35108044800) (c:=35136307200) (lo:=1509818511) (mid:=1511037515) (hi:=1512201492) (u:=1219004) (v:=1163977) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35093176320=1510424980 :=
  positive_midpoint (a:=35078430720) (b:=35093176320) (c:=35108044800) (lo:=1509818511) (mid:=1510424980) (hi:=1511037515) (u:=606469) (v:=612535) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35085803520=1510121466 :=
  positive_midpoint (a:=35078430720) (b:=35085803520) (c:=35093176320) (lo:=1509818511) (mid:=1510121466) (hi:=1510424980) (u:=302955) (v:=303514) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35100549120=1510728834 :=
  positive_midpoint (a:=35093176320) (b:=35100549120) (c:=35108044800) (lo:=1510424980) (mid:=1510728834) (hi:=1511037515) (u:=303854) (v:=308681) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35121807360=1511604604 :=
  positive_midpoint (a:=35108044800) (b:=35121807360) (c:=35136307200) (lo:=1511037515) (mid:=1511604604) (hi:=1512201492) (u:=567089) (v:=596888) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35115048960=1511326145 :=
  positive_midpoint (a:=35108044800) (b:=35115048960) (c:=35121807360) (lo:=1511037515) (mid:=1511326145) (hi:=1511604604) (u:=288630) (v:=278459) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35129057280=1511903108 :=
  positive_midpoint (a:=35121807360) (b:=35129057280) (c:=35136307200) (lo:=1511604604) (mid:=1511903108) (hi:=1512201492) (u:=298504) (v:=298384) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35201187840=1514874013 :=
  positive_midpoint (a:=35136307200) (b:=35201187840) (c:=35259801600) (lo:=1512201492) (mid:=1514874013) (hi:=1517288072) (u:=2672521) (v:=2414059) b3328_3904 b3904_4414 (c3328 h0 h1) (c4414 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35172556800=1513694984 :=
  positive_midpoint (a:=35136307200) (b:=35172556800) (c:=35201187840) (lo:=1512201492) (mid:=1513694984) (hi:=1514874013) (u:=1493492) (v:=1179029) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35157934080=1513092477 :=
  positive_midpoint (a:=35136307200) (b:=35157934080) (c:=35172556800) (lo:=1512201492) (mid:=1513092477) (hi:=1513694984) (u:=890985) (v:=602507) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35150684160=1512793595 :=
  positive_midpoint (a:=35136307200) (b:=35150684160) (c:=35157934080) (lo:=1512201492) (mid:=1512793595) (hi:=1513092477) (u:=592103) (v:=298882) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35143434240=1512495354 :=
  positive_midpoint (a:=35136307200) (b:=35143434240) (c:=35150684160) (lo:=1512201492) (mid:=1512495354) (hi:=1512793595) (u:=293862) (v:=298241) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35165061120=1513385830 :=
  positive_midpoint (a:=35157934080) (b:=35165061120) (c:=35172556800) (lo:=1513092477) (mid:=1513385830) (hi:=1513694984) (u:=293353) (v:=309154) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35186933760=1514287079 :=
  positive_midpoint (a:=35172556800) (b:=35186933760) (c:=35201187840) (lo:=1513694984) (mid:=1514287079) (hi:=1514874013) (u:=592095) (v:=586934) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35179806720=1513993558 :=
  positive_midpoint (a:=35172556800) (b:=35179806720) (c:=35186933760) (lo:=1513694984) (mid:=1513993558) (hi:=1514287079) (u:=298574) (v:=293521) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35194060800=1514580319 :=
  positive_midpoint (a:=35186933760) (b:=35194060800) (c:=35201187840) (lo:=1514287079) (mid:=1514580319) (hi:=1514874013) (u:=293240) (v:=293694) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35230801920=1516094274 :=
  positive_midpoint (a:=35201187840) (b:=35230801920) (c:=35259801600) (lo:=1514874013) (mid:=1516094274) (hi:=1517288072) (u:=1220261) (v:=1193798) b3904_4160 b4160_4414 (c3904 h0 h1) (c4414 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35216056320=1515486429 :=
  positive_midpoint (a:=35201187840) (b:=35216056320) (c:=35230801920) (lo:=1514874013) (mid:=1515486429) (hi:=1516094274) (u:=612416) (v:=607845) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35208437760=1515172493 :=
  positive_midpoint (a:=35201187840) (b:=35208437760) (c:=35216056320) (lo:=1514874013) (mid:=1515172493) (hi:=1515486429) (u:=298480) (v:=313936) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35223306240=1515785651 :=
  positive_midpoint (a:=35216056320) (b:=35223306240) (c:=35230801920) (lo:=1515486429) (mid:=1515785651) (hi:=1516094274) (u:=299222) (v:=308623) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35245178880=1516685776 :=
  positive_midpoint (a:=35230801920) (b:=35245178880) (c:=35259801600) (lo:=1516094274) (mid:=1516685776) (hi:=1517288072) (u:=591502) (v:=602296) b4160_4288 b4288_4414 (c4160 h0 h1) (c4414 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35237806080=1516382374 :=
  positive_midpoint (a:=35230801920) (b:=35237806080) (c:=35245178880) (lo:=1516094274) (mid:=1516382374) (hi:=1516685776) (u:=288100) (v:=303402) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 35252551680=1516989341 :=
  positive_midpoint (a:=35245178880) (b:=35252551680) (c:=35259801600) (lo:=1516685776) (mid:=1516989341) (hi:=1517288072) (u:=303565) (v:=298731) b4288_4352 b4352_4414 (c4288 h0 h1) (c4414 h0 h1) (by decide) (by decide)
end ConfirmedCensus34756485120To35259801600
