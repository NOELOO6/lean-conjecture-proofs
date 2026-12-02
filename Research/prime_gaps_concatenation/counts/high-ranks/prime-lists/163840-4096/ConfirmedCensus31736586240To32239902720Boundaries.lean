module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31736586240To32239902720Bounds0
import ConfirmedCensus31736586240To32239902720Bounds1
import ConfirmedCensus31736586240To32239902720Bounds10
import ConfirmedCensus31736586240To32239902720Bounds11
import ConfirmedCensus31736586240To32239902720Bounds12
import ConfirmedCensus31736586240To32239902720Bounds13
import ConfirmedCensus31736586240To32239902720Bounds14
import ConfirmedCensus31736586240To32239902720Bounds15
import ConfirmedCensus31736586240To32239902720Bounds16
import ConfirmedCensus31736586240To32239902720Bounds17
import ConfirmedCensus31736586240To32239902720Bounds18
import ConfirmedCensus31736586240To32239902720Bounds19
import ConfirmedCensus31736586240To32239902720Bounds2
import ConfirmedCensus31736586240To32239902720Bounds20
import ConfirmedCensus31736586240To32239902720Bounds21
import ConfirmedCensus31736586240To32239902720Bounds22
import ConfirmedCensus31736586240To32239902720Bounds23
import ConfirmedCensus31736586240To32239902720Bounds24
import ConfirmedCensus31736586240To32239902720Bounds25
import ConfirmedCensus31736586240To32239902720Bounds26
import ConfirmedCensus31736586240To32239902720Bounds27
import ConfirmedCensus31736586240To32239902720Bounds28
import ConfirmedCensus31736586240To32239902720Bounds29
import ConfirmedCensus31736586240To32239902720Bounds3
import ConfirmedCensus31736586240To32239902720Bounds30
import ConfirmedCensus31736586240To32239902720Bounds31
import ConfirmedCensus31736586240To32239902720Bounds32
import ConfirmedCensus31736586240To32239902720Bounds33
import ConfirmedCensus31736586240To32239902720Bounds34
import ConfirmedCensus31736586240To32239902720Bounds35
import ConfirmedCensus31736586240To32239902720Bounds36
import ConfirmedCensus31736586240To32239902720Bounds37
import ConfirmedCensus31736586240To32239902720Bounds38
import ConfirmedCensus31736586240To32239902720Bounds39
import ConfirmedCensus31736586240To32239902720Bounds4
import ConfirmedCensus31736586240To32239902720Bounds40
import ConfirmedCensus31736586240To32239902720Bounds41
import ConfirmedCensus31736586240To32239902720Bounds42
import ConfirmedCensus31736586240To32239902720Bounds43
import ConfirmedCensus31736586240To32239902720Bounds44
import ConfirmedCensus31736586240To32239902720Bounds45
import ConfirmedCensus31736586240To32239902720Bounds46
import ConfirmedCensus31736586240To32239902720Bounds47
import ConfirmedCensus31736586240To32239902720Bounds48
import ConfirmedCensus31736586240To32239902720Bounds49
import ConfirmedCensus31736586240To32239902720Bounds5
import ConfirmedCensus31736586240To32239902720Bounds50
import ConfirmedCensus31736586240To32239902720Bounds51
import ConfirmedCensus31736586240To32239902720Bounds52
import ConfirmedCensus31736586240To32239902720Bounds53
import ConfirmedCensus31736586240To32239902720Bounds54
import ConfirmedCensus31736586240To32239902720Bounds55
import ConfirmedCensus31736586240To32239902720Bounds56
import ConfirmedCensus31736586240To32239902720Bounds57
import ConfirmedCensus31736586240To32239902720Bounds58
import ConfirmedCensus31736586240To32239902720Bounds59
import ConfirmedCensus31736586240To32239902720Bounds6
import ConfirmedCensus31736586240To32239902720Bounds60
import ConfirmedCensus31736586240To32239902720Bounds61
import ConfirmedCensus31736586240To32239902720Bounds62
import ConfirmedCensus31736586240To32239902720Bounds63
import ConfirmedCensus31736586240To32239902720Bounds64
import ConfirmedCensus31736586240To32239902720Bounds65
import ConfirmedCensus31736586240To32239902720Bounds66
import ConfirmedCensus31736586240To32239902720Bounds67
import ConfirmedCensus31736586240To32239902720Bounds68
import ConfirmedCensus31736586240To32239902720Bounds69
import ConfirmedCensus31736586240To32239902720Bounds7
import ConfirmedCensus31736586240To32239902720Bounds70
import ConfirmedCensus31736586240To32239902720Bounds8
import ConfirmedCensus31736586240To32239902720Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31736586240To32239902720
theorem b0_128 : Nat.count Nat.Prime 31736586240+594735 ≤ Nat.count Nat.Prime 31750963200 :=
  join_positive_delta (a:=31736586240) (b:=31743836160) (c:=31750963200) (u:=299973) (v:=294762) (w:=594735) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 31736586240+895035 ≤ Nat.count Nat.Prime 31758230940 :=
  join_positive_delta (a:=31736586240) (b:=31750963200) (c:=31758230940) (u:=594735) (v:=300300) (w:=895035) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 31758230940+604207 ≤ Nat.count Nat.Prime 31772835840 :=
  join_positive_delta (a:=31758230940) (b:=31765585920) (c:=31772835840) (u:=303940) (v:=300267) (w:=604207) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 31736586240+1499242 ≤ Nat.count Nat.Prime 31772835840 :=
  join_positive_delta (a:=31736586240) (b:=31758230940) (c:=31772835840) (u:=895035) (v:=604207) (w:=1499242) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 31772835840+589214 ≤ Nat.count Nat.Prime 31787089920 :=
  join_positive_delta (a:=31772835840) (b:=31780085760) (c:=31787089920) (u:=299372) (v:=289842) (w:=589214) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 31787089920+594608 ≤ Nat.count Nat.Prime 31801466880 :=
  join_positive_delta (a:=31787089920) (b:=31794216960) (c:=31801466880) (u:=294568) (v:=300040) (w:=594608) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 31772835840+1183822 ≤ Nat.count Nat.Prime 31801466880 :=
  join_positive_delta (a:=31772835840) (b:=31787089920) (c:=31801466880) (u:=589214) (v:=594608) (w:=1183822) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 31736586240+2683064 ≤ Nat.count Nat.Prime 31801466880 :=
  join_positive_delta (a:=31736586240) (b:=31772835840) (c:=31801466880) (u:=1499242) (v:=1183822) (w:=2683064) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 31801466880+599244 ≤ Nat.count Nat.Prime 31815966720 :=
  join_positive_delta (a:=31801466880) (b:=31808716800) (c:=31815966720) (u:=299635) (v:=299609) (w:=599244) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 31801466880+889260 ≤ Nat.count Nat.Prime 31822970880 :=
  join_positive_delta (a:=31801466880) (b:=31815966720) (c:=31822970880) (u:=599244) (v:=290016) (w:=889260) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 31822970880+584588 ≤ Nat.count Nat.Prime 31837102080 :=
  join_positive_delta (a:=31822970880) (b:=31830097920) (c:=31837102080) (u:=294722) (v:=289866) (w:=584588) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 31801466880+1473848 ≤ Nat.count Nat.Prime 31837102080 :=
  join_positive_delta (a:=31801466880) (b:=31822970880) (c:=31837102080) (u:=889260) (v:=584588) (w:=1473848) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 31837102080+584650 ≤ Nat.count Nat.Prime 31851233280 :=
  join_positive_delta (a:=31837102080) (b:=31844597760) (c:=31851233280) (u:=310093) (v:=274557) (w:=584650) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 31851233280+589277 ≤ Nat.count Nat.Prime 31865487360 :=
  join_positive_delta (a:=31851233280) (b:=31858360320) (c:=31865487360) (u:=295030) (v:=294247) (w:=589277) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 31837102080+1173927 ≤ Nat.count Nat.Prime 31865487360 :=
  join_positive_delta (a:=31837102080) (b:=31851233280) (c:=31865487360) (u:=584650) (v:=589277) (w:=1173927) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 31801466880+2647775 ≤ Nat.count Nat.Prime 31865487360 :=
  join_positive_delta (a:=31801466880) (b:=31837102080) (c:=31865487360) (u:=1473848) (v:=1173927) (w:=2647775) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 31736586240+5330839 ≤ Nat.count Nat.Prime 31865487360 :=
  join_positive_delta (a:=31736586240) (b:=31801466880) (c:=31865487360) (u:=2683064) (v:=2647775) (w:=5330839) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 31865487360+594533 ≤ Nat.count Nat.Prime 31879864320 :=
  join_positive_delta (a:=31865487360) (b:=31872983040) (c:=31879864320) (u:=310125) (v:=284408) (w:=594533) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 31865487360+889082 ≤ Nat.count Nat.Prime 31886991360 :=
  join_positive_delta (a:=31865487360) (b:=31879864320) (c:=31886991360) (u:=594533) (v:=294549) (w:=889082) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 31886991360+579368 ≤ Nat.count Nat.Prime 31900999680 :=
  join_positive_delta (a:=31886991360) (b:=31893626880) (c:=31900999680) (u:=274420) (v:=304948) (w:=579368) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 31865487360+1468450 ≤ Nat.count Nat.Prime 31900999680 :=
  join_positive_delta (a:=31865487360) (b:=31886991360) (c:=31900999680) (u:=889082) (v:=579368) (w:=1468450) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 31900999680+604694 ≤ Nat.count Nat.Prime 31915622400 :=
  join_positive_delta (a:=31900999680) (b:=31908618240) (c:=31915622400) (u:=314957) (v:=289737) (w:=604694) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 31915622400+588896 ≤ Nat.count Nat.Prime 31929876480 :=
  join_positive_delta (a:=31915622400) (b:=31922626560) (c:=31929876480) (u:=289553) (v:=299343) (w:=588896) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 31900999680+1193590 ≤ Nat.count Nat.Prime 31929876480 :=
  join_positive_delta (a:=31900999680) (b:=31915622400) (c:=31929876480) (u:=604694) (v:=588896) (w:=1193590) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 31865487360+2662040 ≤ Nat.count Nat.Prime 31929876480 :=
  join_positive_delta (a:=31865487360) (b:=31900999680) (c:=31929876480) (u:=1468450) (v:=1193590) (w:=2662040) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 31929876480+599922 ≤ Nat.count Nat.Prime 31944376320 :=
  join_positive_delta (a:=31929876480) (b:=31936880640) (c:=31944376320) (u:=289346) (v:=310576) (w:=599922) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 31929876480+894445 ≤ Nat.count Nat.Prime 31951503360 :=
  join_positive_delta (a:=31929876480) (b:=31944376320) (c:=31951503360) (u:=599922) (v:=294523) (w:=894445) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 31951503360+584628 ≤ Nat.count Nat.Prime 31965634560 :=
  join_positive_delta (a:=31951503360) (b:=31958507520) (c:=31965634560) (u:=289738) (v:=294890) (w:=584628) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 31929876480+1479073 ≤ Nat.count Nat.Prime 31965634560 :=
  join_positive_delta (a:=31929876480) (b:=31951503360) (c:=31965634560) (u:=894445) (v:=584628) (w:=1479073) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 31965634560+599966 ≤ Nat.count Nat.Prime 31980134400 :=
  join_positive_delta (a:=31965634560) (b:=31973130240) (c:=31980134400) (u:=310655) (v:=289311) (w:=599966) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 31980134400+588849 ≤ Nat.count Nat.Prime 31994388480 :=
  join_positive_delta (a:=31980134400) (b:=31987409756) (c:=31994388480) (u:=300780) (v:=288069) (w:=588849) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 31965634560+1188815 ≤ Nat.count Nat.Prime 31994388480 :=
  join_positive_delta (a:=31965634560) (b:=31980134400) (c:=31994388480) (u:=599966) (v:=588849) (w:=1188815) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 31929876480+2667888 ≤ Nat.count Nat.Prime 31994388480 :=
  join_positive_delta (a:=31929876480) (b:=31965634560) (c:=31994388480) (u:=1479073) (v:=1188815) (w:=2667888) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 31865487360+5329928 ≤ Nat.count Nat.Prime 31994388480 :=
  join_positive_delta (a:=31865487360) (b:=31929876480) (c:=31994388480) (u:=2662040) (v:=2667888) (w:=5329928) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 31736586240+10660767 ≤ Nat.count Nat.Prime 31994388480 :=
  join_positive_delta (a:=31736586240) (b:=31865487360) (c:=31994388480) (u:=5330839) (v:=5329928) (w:=10660767) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 31994388480+605109 ≤ Nat.count Nat.Prime 32009011200 :=
  join_positive_delta (a:=31994388480) (b:=32001638400) (c:=32009011200) (u:=300150) (v:=304959) (w:=605109) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 31994388480+894159 ≤ Nat.count Nat.Prime 32016015360 :=
  join_positive_delta (a:=31994388480) (b:=32009011200) (c:=32016015360) (u:=605109) (v:=289050) (w:=894159) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 32016015360+571043 ≤ Nat.count Nat.Prime 32029826175 :=
  join_positive_delta (a:=32016015360) (b:=32023019520) (c:=32029826175) (u:=289633) (v:=281410) (w:=571043) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 31994388480+1465202 ≤ Nat.count Nat.Prime 32029826175 :=
  join_positive_delta (a:=31994388480) (b:=32016015360) (c:=32029826175) (u:=894159) (v:=571043) (w:=1465202) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 32029826175+592183 ≤ Nat.count Nat.Prime 32044154880 :=
  join_positive_delta (a:=32029826175) (b:=32037150720) (c:=32044154880) (u:=302564) (v:=289619) (w:=592183) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 32044154880+599962 ≤ Nat.count Nat.Prime 32058654720 :=
  join_positive_delta (a:=32044154880) (b:=32051281920) (c:=32058654720) (u:=295003) (v:=304959) (w:=599962) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 32029826175+1192145 ≤ Nat.count Nat.Prime 32058654720 :=
  join_positive_delta (a:=32029826175) (b:=32044154880) (c:=32058654720) (u:=592183) (v:=599962) (w:=1192145) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 31994388480+2657347 ≤ Nat.count Nat.Prime 32058654720 :=
  join_positive_delta (a:=31994388480) (b:=32029826175) (c:=32058654720) (u:=1465202) (v:=1192145) (w:=2657347) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 32058654720+604581 ≤ Nat.count Nat.Prime 32073277440 :=
  join_positive_delta (a:=32058654720) (b:=32066027520) (c:=32073277440) (u:=304767) (v:=299814) (w:=604581) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 32058654720+909316 ≤ Nat.count Nat.Prime 32080650240 :=
  join_positive_delta (a:=32058654720) (b:=32073277440) (c:=32080650240) (u:=604581) (v:=304735) (w:=909316) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 32080650240+599288 ≤ Nat.count Nat.Prime 32095150080 :=
  join_positive_delta (a:=32080650240) (b:=32087531520) (c:=32095150080) (u:=284458) (v:=314830) (w:=599288) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 32058654720+1508604 ≤ Nat.count Nat.Prime 32095150080 :=
  join_positive_delta (a:=32058654720) (b:=32080650240) (c:=32095150080) (u:=909316) (v:=599288) (w:=1508604) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 32095150080+594179 ≤ Nat.count Nat.Prime 32109527040 :=
  join_positive_delta (a:=32095150080) (b:=32102031360) (c:=32109527040) (u:=284358) (v:=309821) (w:=594179) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 32109527040+594712 ≤ Nat.count Nat.Prime 32123904000 :=
  join_positive_delta (a:=32109527040) (b:=32116899840) (c:=32123904000) (u:=304781) (v:=289931) (w:=594712) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 32095150080+1188891 ≤ Nat.count Nat.Prime 32123904000 :=
  join_positive_delta (a:=32095150080) (b:=32109527040) (c:=32123904000) (u:=594179) (v:=594712) (w:=1188891) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 32058654720+2697495 ≤ Nat.count Nat.Prime 32123904000 :=
  join_positive_delta (a:=32058654720) (b:=32095150080) (c:=32123904000) (u:=1508604) (v:=1188891) (w:=2697495) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 31994388480+5354842 ≤ Nat.count Nat.Prime 32123904000 :=
  join_positive_delta (a:=31994388480) (b:=32058654720) (c:=32123904000) (u:=2657347) (v:=2697495) (w:=5354842) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 32123904000+598960 ≤ Nat.count Nat.Prime 32138403840 :=
  join_positive_delta (a:=32123904000) (b:=32131276800) (c:=32138403840) (u:=304483) (v:=294477) (w:=598960) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 32123904000+898481 ≤ Nat.count Nat.Prime 32145653760 :=
  join_positive_delta (a:=32123904000) (b:=32138403840) (c:=32145653760) (u:=598960) (v:=299521) (w:=898481) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 32145653760+603874 ≤ Nat.count Nat.Prime 32160276480 :=
  join_positive_delta (a:=32145653760) (b:=32153026560) (c:=32160276480) (u:=304387) (v:=299487) (w:=603874) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 32123904000+1502355 ≤ Nat.count Nat.Prime 32160276480 :=
  join_positive_delta (a:=32123904000) (b:=32145653760) (c:=32160276480) (u:=898481) (v:=603874) (w:=1502355) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 32160276480+593662 ≤ Nat.count Nat.Prime 32174653440 :=
  join_positive_delta (a:=32160276480) (b:=32167526400) (c:=32174653440) (u:=299370) (v:=294292) (w:=593662) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 32174653440+583959 ≤ Nat.count Nat.Prime 32188784640 :=
  join_positive_delta (a:=32174653440) (b:=32181780480) (c:=32188784640) (u:=294684) (v:=289275) (w:=583959) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 32160276480+1177621 ≤ Nat.count Nat.Prime 32188784640 :=
  join_positive_delta (a:=32160276480) (b:=32174653440) (c:=32188784640) (u:=593662) (v:=583959) (w:=1177621) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 32123904000+2679976 ≤ Nat.count Nat.Prime 32188784640 :=
  join_positive_delta (a:=32123904000) (b:=32160276480) (c:=32188784640) (u:=1502355) (v:=1177621) (w:=2679976) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 32188784640+599247 ≤ Nat.count Nat.Prime 32203284480 :=
  join_positive_delta (a:=32188784640) (b:=32196280320) (c:=32203284480) (u:=309762) (v:=289485) (w:=599247) b4032_4096 b4096_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 32203284480+589917 ≤ Nat.count Nat.Prime 32217538560 :=
  join_positive_delta (a:=32203284480) (b:=32210372385) (c:=32217538560) (u:=293357) (v:=296560) (w:=589917) b4160_4224 b4224_4288 (by decide)
theorem b4032_4288 : Nat.count Nat.Prime 32188784640+1189164 ≤ Nat.count Nat.Prime 32217538560 :=
  join_positive_delta (a:=32188784640) (b:=32203284480) (c:=32217538560) (u:=599247) (v:=589917) (w:=1189164) b4032_4160 b4160_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 32217538560+604454 ≤ Nat.count Nat.Prime 32232161280 :=
  join_positive_delta (a:=32217538560) (b:=32224788480) (c:=32232161280) (u:=299780) (v:=304674) (w:=604454) b4288_4352 b4352_4416 (by decide)
theorem b4416_4486 : Nat.count Nat.Prime 32232161280+319596 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=32232161280) (b:=32239240960) (c:=32239902720) (u:=292304) (v:=27292) (w:=319596) b4416_4480 b4480_4486 (by decide)
theorem b4288_4486 : Nat.count Nat.Prime 32217538560+924050 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=32217538560) (b:=32232161280) (c:=32239902720) (u:=604454) (v:=319596) (w:=924050) b4288_4416 b4416_4486 (by decide)
theorem b4032_4486 : Nat.count Nat.Prime 32188784640+2113214 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=32188784640) (b:=32217538560) (c:=32239902720) (u:=1189164) (v:=924050) (w:=2113214) b4032_4288 b4288_4486 (by decide)
theorem b3456_4486 : Nat.count Nat.Prime 32123904000+4793190 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=32123904000) (b:=32188784640) (c:=32239902720) (u:=2679976) (v:=2113214) (w:=4793190) b3456_4032 b4032_4486 (by decide)
theorem b2304_4486 : Nat.count Nat.Prime 31994388480+10148032 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=31994388480) (b:=32123904000) (c:=32239902720) (u:=5354842) (v:=4793190) (w:=10148032) b2304_3456 b3456_4486 (by decide)
theorem b0_4486 : Nat.count Nat.Prime 31736586240+20808799 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=31736586240) (b:=31994388480) (c:=32239902720) (u:=10660767) (v:=10148032) (w:=20808799) b0_2304 b2304_4486 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31736586240=1371906527 := h0
theorem c4486 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32239902720=1392715326 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31994388480=1382567294 :=
  positive_midpoint (a:=31736586240) (b:=31994388480) (c:=32239902720) (lo:=1371906527) (mid:=1382567294) (hi:=1392715326) (u:=10660767) (v:=10148032) b0_2304 b2304_4486 (c0 h0 h1) (c4486 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31865487360=1377237366 :=
  positive_midpoint (a:=31736586240) (b:=31865487360) (c:=31994388480) (lo:=1371906527) (mid:=1377237366) (hi:=1382567294) (u:=5330839) (v:=5329928) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31801466880=1374589591 :=
  positive_midpoint (a:=31736586240) (b:=31801466880) (c:=31865487360) (lo:=1371906527) (mid:=1374589591) (hi:=1377237366) (u:=2683064) (v:=2647775) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31772835840=1373405769 :=
  positive_midpoint (a:=31736586240) (b:=31772835840) (c:=31801466880) (lo:=1371906527) (mid:=1373405769) (hi:=1374589591) (u:=1499242) (v:=1183822) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758230940=1372801562 :=
  positive_midpoint (a:=31736586240) (b:=31758230940) (c:=31772835840) (lo:=1371906527) (mid:=1372801562) (hi:=1373405769) (u:=895035) (v:=604207) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31750963200=1372501262 :=
  positive_midpoint (a:=31736586240) (b:=31750963200) (c:=31758230940) (lo:=1371906527) (mid:=1372501262) (hi:=1372801562) (u:=594735) (v:=300300) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31743836160=1372206500 :=
  positive_midpoint (a:=31736586240) (b:=31743836160) (c:=31750963200) (lo:=1371906527) (mid:=1372206500) (hi:=1372501262) (u:=299973) (v:=294762) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31765585920=1373105502 :=
  positive_midpoint (a:=31758230940) (b:=31765585920) (c:=31772835840) (lo:=1372801562) (mid:=1373105502) (hi:=1373405769) (u:=303940) (v:=300267) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31787089920=1373994983 :=
  positive_midpoint (a:=31772835840) (b:=31787089920) (c:=31801466880) (lo:=1373405769) (mid:=1373994983) (hi:=1374589591) (u:=589214) (v:=594608) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31780085760=1373705141 :=
  positive_midpoint (a:=31772835840) (b:=31780085760) (c:=31787089920) (lo:=1373405769) (mid:=1373705141) (hi:=1373994983) (u:=299372) (v:=289842) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31794216960=1374289551 :=
  positive_midpoint (a:=31787089920) (b:=31794216960) (c:=31801466880) (lo:=1373994983) (mid:=1374289551) (hi:=1374589591) (u:=294568) (v:=300040) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31837102080=1376063439 :=
  positive_midpoint (a:=31801466880) (b:=31837102080) (c:=31865487360) (lo:=1374589591) (mid:=1376063439) (hi:=1377237366) (u:=1473848) (v:=1173927) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31822970880=1375478851 :=
  positive_midpoint (a:=31801466880) (b:=31822970880) (c:=31837102080) (lo:=1374589591) (mid:=1375478851) (hi:=1376063439) (u:=889260) (v:=584588) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31815966720=1375188835 :=
  positive_midpoint (a:=31801466880) (b:=31815966720) (c:=31822970880) (lo:=1374589591) (mid:=1375188835) (hi:=1375478851) (u:=599244) (v:=290016) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31808716800=1374889226 :=
  positive_midpoint (a:=31801466880) (b:=31808716800) (c:=31815966720) (lo:=1374589591) (mid:=1374889226) (hi:=1375188835) (u:=299635) (v:=299609) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31830097920=1375773573 :=
  positive_midpoint (a:=31822970880) (b:=31830097920) (c:=31837102080) (lo:=1375478851) (mid:=1375773573) (hi:=1376063439) (u:=294722) (v:=289866) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31851233280=1376648089 :=
  positive_midpoint (a:=31837102080) (b:=31851233280) (c:=31865487360) (lo:=1376063439) (mid:=1376648089) (hi:=1377237366) (u:=584650) (v:=589277) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31844597760=1376373532 :=
  positive_midpoint (a:=31837102080) (b:=31844597760) (c:=31851233280) (lo:=1376063439) (mid:=1376373532) (hi:=1376648089) (u:=310093) (v:=274557) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31858360320=1376943119 :=
  positive_midpoint (a:=31851233280) (b:=31858360320) (c:=31865487360) (lo:=1376648089) (mid:=1376943119) (hi:=1377237366) (u:=295030) (v:=294247) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31929876480=1379899406 :=
  positive_midpoint (a:=31865487360) (b:=31929876480) (c:=31994388480) (lo:=1377237366) (mid:=1379899406) (hi:=1382567294) (u:=2662040) (v:=2667888) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31900999680=1378705816 :=
  positive_midpoint (a:=31865487360) (b:=31900999680) (c:=31929876480) (lo:=1377237366) (mid:=1378705816) (hi:=1379899406) (u:=1468450) (v:=1193590) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31886991360=1378126448 :=
  positive_midpoint (a:=31865487360) (b:=31886991360) (c:=31900999680) (lo:=1377237366) (mid:=1378126448) (hi:=1378705816) (u:=889082) (v:=579368) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31879864320=1377831899 :=
  positive_midpoint (a:=31865487360) (b:=31879864320) (c:=31886991360) (lo:=1377237366) (mid:=1377831899) (hi:=1378126448) (u:=594533) (v:=294549) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31872983040=1377547491 :=
  positive_midpoint (a:=31865487360) (b:=31872983040) (c:=31879864320) (lo:=1377237366) (mid:=1377547491) (hi:=1377831899) (u:=310125) (v:=284408) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31893626880=1378400868 :=
  positive_midpoint (a:=31886991360) (b:=31893626880) (c:=31900999680) (lo:=1378126448) (mid:=1378400868) (hi:=1378705816) (u:=274420) (v:=304948) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31915622400=1379310510 :=
  positive_midpoint (a:=31900999680) (b:=31915622400) (c:=31929876480) (lo:=1378705816) (mid:=1379310510) (hi:=1379899406) (u:=604694) (v:=588896) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31908618240=1379020773 :=
  positive_midpoint (a:=31900999680) (b:=31908618240) (c:=31915622400) (lo:=1378705816) (mid:=1379020773) (hi:=1379310510) (u:=314957) (v:=289737) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31922626560=1379600063 :=
  positive_midpoint (a:=31915622400) (b:=31922626560) (c:=31929876480) (lo:=1379310510) (mid:=1379600063) (hi:=1379899406) (u:=289553) (v:=299343) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31965634560=1381378479 :=
  positive_midpoint (a:=31929876480) (b:=31965634560) (c:=31994388480) (lo:=1379899406) (mid:=1381378479) (hi:=1382567294) (u:=1479073) (v:=1188815) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31951503360=1380793851 :=
  positive_midpoint (a:=31929876480) (b:=31951503360) (c:=31965634560) (lo:=1379899406) (mid:=1380793851) (hi:=1381378479) (u:=894445) (v:=584628) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31944376320=1380499328 :=
  positive_midpoint (a:=31929876480) (b:=31944376320) (c:=31951503360) (lo:=1379899406) (mid:=1380499328) (hi:=1380793851) (u:=599922) (v:=294523) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31936880640=1380188752 :=
  positive_midpoint (a:=31929876480) (b:=31936880640) (c:=31944376320) (lo:=1379899406) (mid:=1380188752) (hi:=1380499328) (u:=289346) (v:=310576) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31958507520=1381083589 :=
  positive_midpoint (a:=31951503360) (b:=31958507520) (c:=31965634560) (lo:=1380793851) (mid:=1381083589) (hi:=1381378479) (u:=289738) (v:=294890) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31980134400=1381978445 :=
  positive_midpoint (a:=31965634560) (b:=31980134400) (c:=31994388480) (lo:=1381378479) (mid:=1381978445) (hi:=1382567294) (u:=599966) (v:=588849) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31973130240=1381689134 :=
  positive_midpoint (a:=31965634560) (b:=31973130240) (c:=31980134400) (lo:=1381378479) (mid:=1381689134) (hi:=1381978445) (u:=310655) (v:=289311) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31987409756=1382279225 :=
  positive_midpoint (a:=31980134400) (b:=31987409756) (c:=31994388480) (lo:=1381978445) (mid:=1382279225) (hi:=1382567294) (u:=300780) (v:=288069) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32123904000=1387922136 :=
  positive_midpoint (a:=31994388480) (b:=32123904000) (c:=32239902720) (lo:=1382567294) (mid:=1387922136) (hi:=1392715326) (u:=5354842) (v:=4793190) b2304_3456 b3456_4486 (c2304 h0 h1) (c4486 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32058654720=1385224641 :=
  positive_midpoint (a:=31994388480) (b:=32058654720) (c:=32123904000) (lo:=1382567294) (mid:=1385224641) (hi:=1387922136) (u:=2657347) (v:=2697495) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32029826175=1384032496 :=
  positive_midpoint (a:=31994388480) (b:=32029826175) (c:=32058654720) (lo:=1382567294) (mid:=1384032496) (hi:=1385224641) (u:=1465202) (v:=1192145) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32016015360=1383461453 :=
  positive_midpoint (a:=31994388480) (b:=32016015360) (c:=32029826175) (lo:=1382567294) (mid:=1383461453) (hi:=1384032496) (u:=894159) (v:=571043) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32009011200=1383172403 :=
  positive_midpoint (a:=31994388480) (b:=32009011200) (c:=32016015360) (lo:=1382567294) (mid:=1383172403) (hi:=1383461453) (u:=605109) (v:=289050) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32001638400=1382867444 :=
  positive_midpoint (a:=31994388480) (b:=32001638400) (c:=32009011200) (lo:=1382567294) (mid:=1382867444) (hi:=1383172403) (u:=300150) (v:=304959) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32023019520=1383751086 :=
  positive_midpoint (a:=32016015360) (b:=32023019520) (c:=32029826175) (lo:=1383461453) (mid:=1383751086) (hi:=1384032496) (u:=289633) (v:=281410) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32044154880=1384624679 :=
  positive_midpoint (a:=32029826175) (b:=32044154880) (c:=32058654720) (lo:=1384032496) (mid:=1384624679) (hi:=1385224641) (u:=592183) (v:=599962) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32037150720=1384335060 :=
  positive_midpoint (a:=32029826175) (b:=32037150720) (c:=32044154880) (lo:=1384032496) (mid:=1384335060) (hi:=1384624679) (u:=302564) (v:=289619) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32051281920=1384919682 :=
  positive_midpoint (a:=32044154880) (b:=32051281920) (c:=32058654720) (lo:=1384624679) (mid:=1384919682) (hi:=1385224641) (u:=295003) (v:=304959) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32095150080=1386733245 :=
  positive_midpoint (a:=32058654720) (b:=32095150080) (c:=32123904000) (lo:=1385224641) (mid:=1386733245) (hi:=1387922136) (u:=1508604) (v:=1188891) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32080650240=1386133957 :=
  positive_midpoint (a:=32058654720) (b:=32080650240) (c:=32095150080) (lo:=1385224641) (mid:=1386133957) (hi:=1386733245) (u:=909316) (v:=599288) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32073277440=1385829222 :=
  positive_midpoint (a:=32058654720) (b:=32073277440) (c:=32080650240) (lo:=1385224641) (mid:=1385829222) (hi:=1386133957) (u:=604581) (v:=304735) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32066027520=1385529408 :=
  positive_midpoint (a:=32058654720) (b:=32066027520) (c:=32073277440) (lo:=1385224641) (mid:=1385529408) (hi:=1385829222) (u:=304767) (v:=299814) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32087531520=1386418415 :=
  positive_midpoint (a:=32080650240) (b:=32087531520) (c:=32095150080) (lo:=1386133957) (mid:=1386418415) (hi:=1386733245) (u:=284458) (v:=314830) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32109527040=1387327424 :=
  positive_midpoint (a:=32095150080) (b:=32109527040) (c:=32123904000) (lo:=1386733245) (mid:=1387327424) (hi:=1387922136) (u:=594179) (v:=594712) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32102031360=1387017603 :=
  positive_midpoint (a:=32095150080) (b:=32102031360) (c:=32109527040) (lo:=1386733245) (mid:=1387017603) (hi:=1387327424) (u:=284358) (v:=309821) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32116899840=1387632205 :=
  positive_midpoint (a:=32109527040) (b:=32116899840) (c:=32123904000) (lo:=1387327424) (mid:=1387632205) (hi:=1387922136) (u:=304781) (v:=289931) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32188784640=1390602112 :=
  positive_midpoint (a:=32123904000) (b:=32188784640) (c:=32239902720) (lo:=1387922136) (mid:=1390602112) (hi:=1392715326) (u:=2679976) (v:=2113214) b3456_4032 b4032_4486 (c3456 h0 h1) (c4486 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32160276480=1389424491 :=
  positive_midpoint (a:=32123904000) (b:=32160276480) (c:=32188784640) (lo:=1387922136) (mid:=1389424491) (hi:=1390602112) (u:=1502355) (v:=1177621) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32145653760=1388820617 :=
  positive_midpoint (a:=32123904000) (b:=32145653760) (c:=32160276480) (lo:=1387922136) (mid:=1388820617) (hi:=1389424491) (u:=898481) (v:=603874) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32138403840=1388521096 :=
  positive_midpoint (a:=32123904000) (b:=32138403840) (c:=32145653760) (lo:=1387922136) (mid:=1388521096) (hi:=1388820617) (u:=598960) (v:=299521) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32131276800=1388226619 :=
  positive_midpoint (a:=32123904000) (b:=32131276800) (c:=32138403840) (lo:=1387922136) (mid:=1388226619) (hi:=1388521096) (u:=304483) (v:=294477) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32153026560=1389125004 :=
  positive_midpoint (a:=32145653760) (b:=32153026560) (c:=32160276480) (lo:=1388820617) (mid:=1389125004) (hi:=1389424491) (u:=304387) (v:=299487) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32174653440=1390018153 :=
  positive_midpoint (a:=32160276480) (b:=32174653440) (c:=32188784640) (lo:=1389424491) (mid:=1390018153) (hi:=1390602112) (u:=593662) (v:=583959) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32167526400=1389723861 :=
  positive_midpoint (a:=32160276480) (b:=32167526400) (c:=32174653440) (lo:=1389424491) (mid:=1389723861) (hi:=1390018153) (u:=299370) (v:=294292) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32181780480=1390312837 :=
  positive_midpoint (a:=32174653440) (b:=32181780480) (c:=32188784640) (lo:=1390018153) (mid:=1390312837) (hi:=1390602112) (u:=294684) (v:=289275) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32217538560=1391791276 :=
  positive_midpoint (a:=32188784640) (b:=32217538560) (c:=32239902720) (lo:=1390602112) (mid:=1391791276) (hi:=1392715326) (u:=1189164) (v:=924050) b4032_4288 b4288_4486 (c4032 h0 h1) (c4486 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32203284480=1391201359 :=
  positive_midpoint (a:=32188784640) (b:=32203284480) (c:=32217538560) (lo:=1390602112) (mid:=1391201359) (hi:=1391791276) (u:=599247) (v:=589917) b4032_4160 b4160_4288 (c4032 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32196280320=1390911874 :=
  positive_midpoint (a:=32188784640) (b:=32196280320) (c:=32203284480) (lo:=1390602112) (mid:=1390911874) (hi:=1391201359) (u:=309762) (v:=289485) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32210372385=1391494716 :=
  positive_midpoint (a:=32203284480) (b:=32210372385) (c:=32217538560) (lo:=1391201359) (mid:=1391494716) (hi:=1391791276) (u:=293357) (v:=296560) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32232161280=1392395730 :=
  positive_midpoint (a:=32217538560) (b:=32232161280) (c:=32239902720) (lo:=1391791276) (mid:=1392395730) (hi:=1392715326) (u:=604454) (v:=319596) b4288_4416 b4416_4486 (c4288 h0 h1) (c4486 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32224788480=1392091056 :=
  positive_midpoint (a:=32217538560) (b:=32224788480) (c:=32232161280) (lo:=1391791276) (mid:=1392091056) (hi:=1392395730) (u:=299780) (v:=304674) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32239240960=1392688034 :=
  positive_midpoint (a:=32232161280) (b:=32239240960) (c:=32239902720) (lo:=1392395730) (mid:=1392688034) (hi:=1392715326) (u:=292304) (v:=27292) b4416_4480 b4480_4486 (c4416 h0 h1) (c4486 h0 h1) (by decide) (by decide)
end ConfirmedCensus31736586240To32239902720
