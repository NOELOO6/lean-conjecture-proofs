module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Bounds0
import ConfirmedCensus30729953280To31233269760Bounds1
import ConfirmedCensus30729953280To31233269760Bounds10
import ConfirmedCensus30729953280To31233269760Bounds11
import ConfirmedCensus30729953280To31233269760Bounds12
import ConfirmedCensus30729953280To31233269760Bounds13
import ConfirmedCensus30729953280To31233269760Bounds14
import ConfirmedCensus30729953280To31233269760Bounds15
import ConfirmedCensus30729953280To31233269760Bounds16
import ConfirmedCensus30729953280To31233269760Bounds17
import ConfirmedCensus30729953280To31233269760Bounds18
import ConfirmedCensus30729953280To31233269760Bounds19
import ConfirmedCensus30729953280To31233269760Bounds2
import ConfirmedCensus30729953280To31233269760Bounds20
import ConfirmedCensus30729953280To31233269760Bounds21
import ConfirmedCensus30729953280To31233269760Bounds22
import ConfirmedCensus30729953280To31233269760Bounds23
import ConfirmedCensus30729953280To31233269760Bounds24
import ConfirmedCensus30729953280To31233269760Bounds25
import ConfirmedCensus30729953280To31233269760Bounds26
import ConfirmedCensus30729953280To31233269760Bounds27
import ConfirmedCensus30729953280To31233269760Bounds28
import ConfirmedCensus30729953280To31233269760Bounds29
import ConfirmedCensus30729953280To31233269760Bounds3
import ConfirmedCensus30729953280To31233269760Bounds30
import ConfirmedCensus30729953280To31233269760Bounds31
import ConfirmedCensus30729953280To31233269760Bounds32
import ConfirmedCensus30729953280To31233269760Bounds33
import ConfirmedCensus30729953280To31233269760Bounds34
import ConfirmedCensus30729953280To31233269760Bounds35
import ConfirmedCensus30729953280To31233269760Bounds36
import ConfirmedCensus30729953280To31233269760Bounds37
import ConfirmedCensus30729953280To31233269760Bounds38
import ConfirmedCensus30729953280To31233269760Bounds39
import ConfirmedCensus30729953280To31233269760Bounds4
import ConfirmedCensus30729953280To31233269760Bounds40
import ConfirmedCensus30729953280To31233269760Bounds41
import ConfirmedCensus30729953280To31233269760Bounds42
import ConfirmedCensus30729953280To31233269760Bounds43
import ConfirmedCensus30729953280To31233269760Bounds44
import ConfirmedCensus30729953280To31233269760Bounds45
import ConfirmedCensus30729953280To31233269760Bounds46
import ConfirmedCensus30729953280To31233269760Bounds47
import ConfirmedCensus30729953280To31233269760Bounds48
import ConfirmedCensus30729953280To31233269760Bounds49
import ConfirmedCensus30729953280To31233269760Bounds5
import ConfirmedCensus30729953280To31233269760Bounds50
import ConfirmedCensus30729953280To31233269760Bounds51
import ConfirmedCensus30729953280To31233269760Bounds52
import ConfirmedCensus30729953280To31233269760Bounds53
import ConfirmedCensus30729953280To31233269760Bounds54
import ConfirmedCensus30729953280To31233269760Bounds55
import ConfirmedCensus30729953280To31233269760Bounds56
import ConfirmedCensus30729953280To31233269760Bounds57
import ConfirmedCensus30729953280To31233269760Bounds58
import ConfirmedCensus30729953280To31233269760Bounds59
import ConfirmedCensus30729953280To31233269760Bounds6
import ConfirmedCensus30729953280To31233269760Bounds60
import ConfirmedCensus30729953280To31233269760Bounds61
import ConfirmedCensus30729953280To31233269760Bounds62
import ConfirmedCensus30729953280To31233269760Bounds63
import ConfirmedCensus30729953280To31233269760Bounds64
import ConfirmedCensus30729953280To31233269760Bounds65
import ConfirmedCensus30729953280To31233269760Bounds66
import ConfirmedCensus30729953280To31233269760Bounds67
import ConfirmedCensus30729953280To31233269760Bounds68
import ConfirmedCensus30729953280To31233269760Bounds69
import ConfirmedCensus30729953280To31233269760Bounds7
import ConfirmedCensus30729953280To31233269760Bounds70
import ConfirmedCensus30729953280To31233269760Bounds8
import ConfirmedCensus30729953280To31233269760Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem b0_128 : Nat.count Nat.Prime 30729953280+600664 ≤ Nat.count Nat.Prime 30744453120 :=
  join_positive_delta (a:=30729953280) (b:=30737326080) (c:=30744453120) (u:=305641) (v:=295023) (w:=600664) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 30729953280+890582 ≤ Nat.count Nat.Prime 30751457280 :=
  join_positive_delta (a:=30729953280) (b:=30744453120) (c:=30751457280) (u:=600664) (v:=289918) (w:=890582) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 30751457280+595344 ≤ Nat.count Nat.Prime 30765834240 :=
  join_positive_delta (a:=30751457280) (b:=30758707200) (c:=30765834240) (u:=299803) (v:=295541) (w:=595344) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 30729953280+1485926 ≤ Nat.count Nat.Prime 30765834240 :=
  join_positive_delta (a:=30729953280) (b:=30751457280) (c:=30765834240) (u:=890582) (v:=595344) (w:=1485926) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 30765834240+570289 ≤ Nat.count Nat.Prime 30779596800 :=
  join_positive_delta (a:=30765834240) (b:=30772469760) (c:=30779596800) (u:=275006) (v:=295283) (w:=570289) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 30779596800+579783 ≤ Nat.count Nat.Prime 30793605120 :=
  join_positive_delta (a:=30779596800) (b:=30786846720) (c:=30793605120) (u:=299822) (v:=279961) (w:=579783) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 30765834240+1150072 ≤ Nat.count Nat.Prime 30793605120 :=
  join_positive_delta (a:=30765834240) (b:=30779596800) (c:=30793605120) (u:=570289) (v:=579783) (w:=1150072) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 30729953280+2635998 ≤ Nat.count Nat.Prime 30793605120 :=
  join_positive_delta (a:=30729953280) (b:=30765834240) (c:=30793605120) (u:=1485926) (v:=1150072) (w:=2635998) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 30793605120+589698 ≤ Nat.count Nat.Prime 30807859200 :=
  join_positive_delta (a:=30793605120) (b:=30800855040) (c:=30807859200) (u:=300011) (v:=289687) (w:=589698) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 30793605120+886741 ≤ Nat.count Nat.Prime 30815026640 :=
  join_positive_delta (a:=30793605120) (b:=30807859200) (c:=30815026640) (u:=589698) (v:=297043) (w:=886741) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 30815026640+573674 ≤ Nat.count Nat.Prime 30828871680 :=
  join_positive_delta (a:=30815026640) (b:=30821990400) (c:=30828871680) (u:=288451) (v:=285223) (w:=573674) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 30793605120+1460415 ≤ Nat.count Nat.Prime 30828871680 :=
  join_positive_delta (a:=30793605120) (b:=30815026640) (c:=30828871680) (u:=886741) (v:=573674) (w:=1460415) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 30828871680+600601 ≤ Nat.count Nat.Prime 30843371520 :=
  join_positive_delta (a:=30828871680) (b:=30835998720) (c:=30843371520) (u:=295327) (v:=305274) (w:=600601) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 30843371520+574776 ≤ Nat.count Nat.Prime 30857256960 :=
  join_positive_delta (a:=30843371520) (b:=30850375680) (c:=30857256960) (u:=289870) (v:=284906) (w:=574776) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 30828871680+1175377 ≤ Nat.count Nat.Prime 30857256960 :=
  join_positive_delta (a:=30828871680) (b:=30843371520) (c:=30857256960) (u:=600601) (v:=574776) (w:=1175377) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 30793605120+2635792 ≤ Nat.count Nat.Prime 30857256960 :=
  join_positive_delta (a:=30793605120) (b:=30828871680) (c:=30857256960) (u:=1460415) (v:=1175377) (w:=2635792) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 30729953280+5271790 ≤ Nat.count Nat.Prime 30857256960 :=
  join_positive_delta (a:=30729953280) (b:=30793605120) (c:=30857256960) (u:=2635998) (v:=2635792) (w:=5271790) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 30857256960+599387 ≤ Nat.count Nat.Prime 30871756800 :=
  join_positive_delta (a:=30857256960) (b:=30864629760) (c:=30871756800) (u:=305084) (v:=294303) (w:=599387) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 30857256960+909604 ≤ Nat.count Nat.Prime 30879252480 :=
  join_positive_delta (a:=30857256960) (b:=30871756800) (c:=30879252480) (u:=599387) (v:=310217) (w:=909604) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 30879252480+590467 ≤ Nat.count Nat.Prime 30893506560 :=
  join_positive_delta (a:=30879252480) (b:=30886379520) (c:=30893506560) (u:=295326) (v:=295141) (w:=590467) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 30857256960+1500071 ≤ Nat.count Nat.Prime 30893506560 :=
  join_positive_delta (a:=30857256960) (b:=30879252480) (c:=30893506560) (u:=909604) (v:=590467) (w:=1500071) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 30893506560+595284 ≤ Nat.count Nat.Prime 30907883520 :=
  join_positive_delta (a:=30893506560) (b:=30900879360) (c:=30907883520) (u:=305264) (v:=290020) (w:=595284) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 30907883520+601297 ≤ Nat.count Nat.Prime 30922383360 :=
  join_positive_delta (a:=30907883520) (b:=30915054705) (c:=30922383360) (u:=297443) (v:=303854) (w:=601297) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 30893506560+1196581 ≤ Nat.count Nat.Prime 30922383360 :=
  join_positive_delta (a:=30893506560) (b:=30907883520) (c:=30922383360) (u:=595284) (v:=601297) (w:=1196581) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 30857256960+2696652 ≤ Nat.count Nat.Prime 30922383360 :=
  join_positive_delta (a:=30857256960) (b:=30893506560) (c:=30922383360) (u:=1500071) (v:=1196581) (w:=2696652) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 30922383360+584725 ≤ Nat.count Nat.Prime 30936514560 :=
  join_positive_delta (a:=30922383360) (b:=30929141760) (c:=30936514560) (u:=279734) (v:=304991) (w:=584725) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 30922383360+895044 ≤ Nat.count Nat.Prime 30944010240 :=
  join_positive_delta (a:=30922383360) (b:=30936514560) (c:=30944010240) (u:=584725) (v:=310319) (w:=895044) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 30944010240+595368 ≤ Nat.count Nat.Prime 30958387200 :=
  join_positive_delta (a:=30944010240) (b:=30951137280) (c:=30958387200) (u:=294977) (v:=300391) (w:=595368) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 30922383360+1490412 ≤ Nat.count Nat.Prime 30958387200 :=
  join_positive_delta (a:=30922383360) (b:=30944010240) (c:=30958387200) (u:=895044) (v:=595368) (w:=1490412) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 30958387200+579540 ≤ Nat.count Nat.Prime 30972395520 :=
  join_positive_delta (a:=30958387200) (b:=30965391360) (c:=30972395520) (u:=290100) (v:=289440) (w:=579540) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 30972395520+599467 ≤ Nat.count Nat.Prime 30986895360 :=
  join_positive_delta (a:=30972395520) (b:=30979891200) (c:=30986895360) (u:=309882) (v:=289585) (w:=599467) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 30958387200+1179007 ≤ Nat.count Nat.Prime 30986895360 :=
  join_positive_delta (a:=30958387200) (b:=30972395520) (c:=30986895360) (u:=579540) (v:=599467) (w:=1179007) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 30922383360+2669419 ≤ Nat.count Nat.Prime 30986895360 :=
  join_positive_delta (a:=30922383360) (b:=30958387200) (c:=30986895360) (u:=1490412) (v:=1179007) (w:=2669419) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 30857256960+5366071 ≤ Nat.count Nat.Prime 30986895360 :=
  join_positive_delta (a:=30857256960) (b:=30922383360) (c:=30986895360) (u:=2696652) (v:=2669419) (w:=5366071) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 30729953280+10637861 ≤ Nat.count Nat.Prime 30986895360 :=
  join_positive_delta (a:=30729953280) (b:=30857256960) (c:=30986895360) (u:=5271790) (v:=5366071) (w:=10637861) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 30986895360+584104 ≤ Nat.count Nat.Prime 31001026560 :=
  join_positive_delta (a:=30986895360) (b:=30994391040) (c:=31001026560) (u:=309755) (v:=274349) (w:=584104) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 30986895360+874237 ≤ Nat.count Nat.Prime 31008030720 :=
  join_positive_delta (a:=30986895360) (b:=31001026560) (c:=31008030720) (u:=584104) (v:=290133) (w:=874237) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 31008030720+600121 ≤ Nat.count Nat.Prime 31022530560 :=
  join_positive_delta (a:=31008030720) (b:=31015403520) (c:=31022530560) (u:=305145) (v:=294976) (w:=600121) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 30986895360+1474358 ≤ Nat.count Nat.Prime 31022530560 :=
  join_positive_delta (a:=30986895360) (b:=31008030720) (c:=31022530560) (u:=874237) (v:=600121) (w:=1474358) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 31022530560+595032 ≤ Nat.count Nat.Prime 31036907520 :=
  join_positive_delta (a:=31022530560) (b:=31029903360) (c:=31036907520) (u:=304980) (v:=290052) (w:=595032) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 31036907520+585025 ≤ Nat.count Nat.Prime 31051038720 :=
  join_positive_delta (a:=31036907520) (b:=31044280320) (c:=31051038720) (u:=305217) (v:=279808) (w:=585025) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 31022530560+1180057 ≤ Nat.count Nat.Prime 31051038720 :=
  join_positive_delta (a:=31022530560) (b:=31036907520) (c:=31051038720) (u:=595032) (v:=585025) (w:=1180057) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 30986895360+2654415 ≤ Nat.count Nat.Prime 31051038720 :=
  join_positive_delta (a:=30986895360) (b:=31022530560) (c:=31051038720) (u:=1474358) (v:=1180057) (w:=2654415) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 31051038720+595247 ≤ Nat.count Nat.Prime 31065415680 :=
  join_positive_delta (a:=31051038720) (b:=31058042880) (c:=31065415680) (u:=289976) (v:=305271) (w:=595247) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 31051038720+889955 ≤ Nat.count Nat.Prime 31072542720 :=
  join_positive_delta (a:=31051038720) (b:=31065415680) (c:=31072542720) (u:=595247) (v:=294708) (w:=889955) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 31072542720+590471 ≤ Nat.count Nat.Prime 31086796800 :=
  join_positive_delta (a:=31072542720) (b:=31079669760) (c:=31086796800) (u:=294769) (v:=295702) (w:=590471) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 31051038720+1480426 ≤ Nat.count Nat.Prime 31086796800 :=
  join_positive_delta (a:=31051038720) (b:=31072542720) (c:=31086796800) (u:=889955) (v:=590471) (w:=1480426) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 31086796800+584428 ≤ Nat.count Nat.Prime 31100928000 :=
  join_positive_delta (a:=31086796800) (b:=31093800960) (c:=31100928000) (u:=289589) (v:=294839) (w:=584428) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 31100928000+603784 ≤ Nat.count Nat.Prime 31115522601 :=
  join_positive_delta (a:=31100928000) (b:=31108423680) (c:=31115522601) (u:=310155) (v:=293629) (w:=603784) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 31086796800+1188212 ≤ Nat.count Nat.Prime 31115522601 :=
  join_positive_delta (a:=31086796800) (b:=31100928000) (c:=31115522601) (u:=584428) (v:=603784) (w:=1188212) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 31051038720+2668638 ≤ Nat.count Nat.Prime 31115522601 :=
  join_positive_delta (a:=31051038720) (b:=31086796800) (c:=31115522601) (u:=1480426) (v:=1188212) (w:=2668638) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 30986895360+5323053 ≤ Nat.count Nat.Prime 31115522601 :=
  join_positive_delta (a:=30986895360) (b:=31051038720) (c:=31115522601) (u:=2654415) (v:=2668638) (w:=5323053) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 31115522601+577789 ≤ Nat.count Nat.Prime 31129470582 :=
  join_positive_delta (a:=31115522601) (b:=31122301308) (c:=31129470582) (u:=280400) (v:=297389) (w:=577789) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 31115522601+866175 ≤ Nat.count Nat.Prime 31136440320 :=
  join_positive_delta (a:=31115522601) (b:=31129470582) (c:=31136440320) (u:=577789) (v:=288386) (w:=866175) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 31136440320+599450 ≤ Nat.count Nat.Prime 31150940160 :=
  join_positive_delta (a:=31136440320) (b:=31143819042) (c:=31150940160) (u:=304502) (v:=294948) (w:=599450) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 31115522601+1465625 ≤ Nat.count Nat.Prime 31150940160 :=
  join_positive_delta (a:=31115522601) (b:=31136440320) (c:=31150940160) (u:=866175) (v:=599450) (w:=1465625) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 31150940160+604746 ≤ Nat.count Nat.Prime 31165560809 :=
  join_positive_delta (a:=31150940160) (b:=31158374904) (c:=31165560809) (u:=307641) (v:=297105) (w:=604746) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 31165560809+594616 ≤ Nat.count Nat.Prime 31179939840 :=
  join_positive_delta (a:=31165560809) (b:=31172567040) (c:=31179939840) (u:=289813) (v:=304803) (w:=594616) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 31150940160+1199362 ≤ Nat.count Nat.Prime 31179939840 :=
  join_positive_delta (a:=31150940160) (b:=31165560809) (c:=31179939840) (u:=604746) (v:=594616) (w:=1199362) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 31115522601+2664987 ≤ Nat.count Nat.Prime 31179939840 :=
  join_positive_delta (a:=31115522601) (b:=31150940160) (c:=31179939840) (u:=1465625) (v:=1199362) (w:=2664987) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 31179939840+590463 ≤ Nat.count Nat.Prime 31194193920 :=
  join_positive_delta (a:=31179939840) (b:=31186943898) (c:=31194193920) (u:=289585) (v:=300878) (w:=590463) b4032_4096 b4096_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 31194193920+595308 ≤ Nat.count Nat.Prime 31208570880 :=
  join_positive_delta (a:=31194193920) (b:=31201320960) (c:=31208570880) (u:=295365) (v:=299943) (w:=595308) b4160_4224 b4224_4288 (by decide)
theorem b4032_4288 : Nat.count Nat.Prime 31179939840+1185771 ≤ Nat.count Nat.Prime 31208570880 :=
  join_positive_delta (a:=31179939840) (b:=31194193920) (c:=31208570880) (u:=590463) (v:=595308) (w:=1185771) b4032_4160 b4160_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 31208570880+595395 ≤ Nat.count Nat.Prime 31222947840 :=
  join_positive_delta (a:=31208570880) (b:=31215820800) (c:=31222947840) (u:=300011) (v:=295384) (w:=595395) b4288_4352 b4352_4416 (by decide)
theorem b4416_4509 : Nat.count Nat.Prime 31222947840+426561 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31222947840) (b:=31229829120) (c:=31233269760) (u:=284270) (v:=142291) (w:=426561) b4416_4480 b4480_4509 (by decide)
theorem b4288_4509 : Nat.count Nat.Prime 31208570880+1021956 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31208570880) (b:=31222947840) (c:=31233269760) (u:=595395) (v:=426561) (w:=1021956) b4288_4416 b4416_4509 (by decide)
theorem b4032_4509 : Nat.count Nat.Prime 31179939840+2207727 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31179939840) (b:=31208570880) (c:=31233269760) (u:=1185771) (v:=1021956) (w:=2207727) b4032_4288 b4288_4509 (by decide)
theorem b3456_4509 : Nat.count Nat.Prime 31115522601+4872714 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=31115522601) (b:=31179939840) (c:=31233269760) (u:=2664987) (v:=2207727) (w:=4872714) b3456_4032 b4032_4509 (by decide)
theorem b2304_4509 : Nat.count Nat.Prime 30986895360+10195767 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=30986895360) (b:=31115522601) (c:=31233269760) (u:=5323053) (v:=4872714) (w:=10195767) b2304_3456 b3456_4509 (by decide)
theorem b0_4509 : Nat.count Nat.Prime 30729953280+20833628 ≤ Nat.count Nat.Prime 31233269760 :=
  join_positive_delta (a:=30729953280) (b:=30986895360) (c:=31233269760) (u:=10637861) (v:=10195767) (w:=20833628) b0_2304 b2304_4509 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30729953280=1330251179 := h0
theorem c4509 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31233269760=1351084807 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30986895360=1340889040 :=
  positive_midpoint (a:=30729953280) (b:=30986895360) (c:=31233269760) (lo:=1330251179) (mid:=1340889040) (hi:=1351084807) (u:=10637861) (v:=10195767) b0_2304 b2304_4509 (c0 h0 h1) (c4509 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30857256960=1335522969 :=
  positive_midpoint (a:=30729953280) (b:=30857256960) (c:=30986895360) (lo:=1330251179) (mid:=1335522969) (hi:=1340889040) (u:=5271790) (v:=5366071) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30793605120=1332887177 :=
  positive_midpoint (a:=30729953280) (b:=30793605120) (c:=30857256960) (lo:=1330251179) (mid:=1332887177) (hi:=1335522969) (u:=2635998) (v:=2635792) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30765834240=1331737105 :=
  positive_midpoint (a:=30729953280) (b:=30765834240) (c:=30793605120) (lo:=1330251179) (mid:=1331737105) (hi:=1332887177) (u:=1485926) (v:=1150072) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30751457280=1331141761 :=
  positive_midpoint (a:=30729953280) (b:=30751457280) (c:=30765834240) (lo:=1330251179) (mid:=1331141761) (hi:=1331737105) (u:=890582) (v:=595344) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744453120=1330851843 :=
  positive_midpoint (a:=30729953280) (b:=30744453120) (c:=30751457280) (lo:=1330251179) (mid:=1330851843) (hi:=1331141761) (u:=600664) (v:=289918) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737326080=1330556820 :=
  positive_midpoint (a:=30729953280) (b:=30737326080) (c:=30744453120) (lo:=1330251179) (mid:=1330556820) (hi:=1330851843) (u:=305641) (v:=295023) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30758707200=1331441564 :=
  positive_midpoint (a:=30751457280) (b:=30758707200) (c:=30765834240) (lo:=1331141761) (mid:=1331441564) (hi:=1331737105) (u:=299803) (v:=295541) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779596800=1332307394 :=
  positive_midpoint (a:=30765834240) (b:=30779596800) (c:=30793605120) (lo:=1331737105) (mid:=1332307394) (hi:=1332887177) (u:=570289) (v:=579783) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30772469760=1332012111 :=
  positive_midpoint (a:=30765834240) (b:=30772469760) (c:=30779596800) (lo:=1331737105) (mid:=1332012111) (hi:=1332307394) (u:=275006) (v:=295283) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30786846720=1332607216 :=
  positive_midpoint (a:=30779596800) (b:=30786846720) (c:=30793605120) (lo:=1332307394) (mid:=1332607216) (hi:=1332887177) (u:=299822) (v:=279961) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30828871680=1334347592 :=
  positive_midpoint (a:=30793605120) (b:=30828871680) (c:=30857256960) (lo:=1332887177) (mid:=1334347592) (hi:=1335522969) (u:=1460415) (v:=1175377) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30815026640=1333773918 :=
  positive_midpoint (a:=30793605120) (b:=30815026640) (c:=30828871680) (lo:=1332887177) (mid:=1333773918) (hi:=1334347592) (u:=886741) (v:=573674) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30807859200=1333476875 :=
  positive_midpoint (a:=30793605120) (b:=30807859200) (c:=30815026640) (lo:=1332887177) (mid:=1333476875) (hi:=1333773918) (u:=589698) (v:=297043) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30800855040=1333187188 :=
  positive_midpoint (a:=30793605120) (b:=30800855040) (c:=30807859200) (lo:=1332887177) (mid:=1333187188) (hi:=1333476875) (u:=300011) (v:=289687) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30821990400=1334062369 :=
  positive_midpoint (a:=30815026640) (b:=30821990400) (c:=30828871680) (lo:=1333773918) (mid:=1334062369) (hi:=1334347592) (u:=288451) (v:=285223) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30843371520=1334948193 :=
  positive_midpoint (a:=30828871680) (b:=30843371520) (c:=30857256960) (lo:=1334347592) (mid:=1334948193) (hi:=1335522969) (u:=600601) (v:=574776) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30835998720=1334642919 :=
  positive_midpoint (a:=30828871680) (b:=30835998720) (c:=30843371520) (lo:=1334347592) (mid:=1334642919) (hi:=1334948193) (u:=295327) (v:=305274) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30850375680=1335238063 :=
  positive_midpoint (a:=30843371520) (b:=30850375680) (c:=30857256960) (lo:=1334948193) (mid:=1335238063) (hi:=1335522969) (u:=289870) (v:=284906) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30922383360=1338219621 :=
  positive_midpoint (a:=30857256960) (b:=30922383360) (c:=30986895360) (lo:=1335522969) (mid:=1338219621) (hi:=1340889040) (u:=2696652) (v:=2669419) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30893506560=1337023040 :=
  positive_midpoint (a:=30857256960) (b:=30893506560) (c:=30922383360) (lo:=1335522969) (mid:=1337023040) (hi:=1338219621) (u:=1500071) (v:=1196581) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30879252480=1336432573 :=
  positive_midpoint (a:=30857256960) (b:=30879252480) (c:=30893506560) (lo:=1335522969) (mid:=1336432573) (hi:=1337023040) (u:=909604) (v:=590467) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30871756800=1336122356 :=
  positive_midpoint (a:=30857256960) (b:=30871756800) (c:=30879252480) (lo:=1335522969) (mid:=1336122356) (hi:=1336432573) (u:=599387) (v:=310217) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30864629760=1335828053 :=
  positive_midpoint (a:=30857256960) (b:=30864629760) (c:=30871756800) (lo:=1335522969) (mid:=1335828053) (hi:=1336122356) (u:=305084) (v:=294303) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30886379520=1336727899 :=
  positive_midpoint (a:=30879252480) (b:=30886379520) (c:=30893506560) (lo:=1336432573) (mid:=1336727899) (hi:=1337023040) (u:=295326) (v:=295141) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30907883520=1337618324 :=
  positive_midpoint (a:=30893506560) (b:=30907883520) (c:=30922383360) (lo:=1337023040) (mid:=1337618324) (hi:=1338219621) (u:=595284) (v:=601297) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30900879360=1337328304 :=
  positive_midpoint (a:=30893506560) (b:=30900879360) (c:=30907883520) (lo:=1337023040) (mid:=1337328304) (hi:=1337618324) (u:=305264) (v:=290020) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30915054705=1337915767 :=
  positive_midpoint (a:=30907883520) (b:=30915054705) (c:=30922383360) (lo:=1337618324) (mid:=1337915767) (hi:=1338219621) (u:=297443) (v:=303854) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30958387200=1339710033 :=
  positive_midpoint (a:=30922383360) (b:=30958387200) (c:=30986895360) (lo:=1338219621) (mid:=1339710033) (hi:=1340889040) (u:=1490412) (v:=1179007) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30944010240=1339114665 :=
  positive_midpoint (a:=30922383360) (b:=30944010240) (c:=30958387200) (lo:=1338219621) (mid:=1339114665) (hi:=1339710033) (u:=895044) (v:=595368) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30936514560=1338804346 :=
  positive_midpoint (a:=30922383360) (b:=30936514560) (c:=30944010240) (lo:=1338219621) (mid:=1338804346) (hi:=1339114665) (u:=584725) (v:=310319) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30929141760=1338499355 :=
  positive_midpoint (a:=30922383360) (b:=30929141760) (c:=30936514560) (lo:=1338219621) (mid:=1338499355) (hi:=1338804346) (u:=279734) (v:=304991) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30951137280=1339409642 :=
  positive_midpoint (a:=30944010240) (b:=30951137280) (c:=30958387200) (lo:=1339114665) (mid:=1339409642) (hi:=1339710033) (u:=294977) (v:=300391) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30972395520=1340289573 :=
  positive_midpoint (a:=30958387200) (b:=30972395520) (c:=30986895360) (lo:=1339710033) (mid:=1340289573) (hi:=1340889040) (u:=579540) (v:=599467) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30965391360=1340000133 :=
  positive_midpoint (a:=30958387200) (b:=30965391360) (c:=30972395520) (lo:=1339710033) (mid:=1340000133) (hi:=1340289573) (u:=290100) (v:=289440) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30979891200=1340599455 :=
  positive_midpoint (a:=30972395520) (b:=30979891200) (c:=30986895360) (lo:=1340289573) (mid:=1340599455) (hi:=1340889040) (u:=309882) (v:=289585) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31115522601=1346212093 :=
  positive_midpoint (a:=30986895360) (b:=31115522601) (c:=31233269760) (lo:=1340889040) (mid:=1346212093) (hi:=1351084807) (u:=5323053) (v:=4872714) b2304_3456 b3456_4509 (c2304 h0 h1) (c4509 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31051038720=1343543455 :=
  positive_midpoint (a:=30986895360) (b:=31051038720) (c:=31115522601) (lo:=1340889040) (mid:=1343543455) (hi:=1346212093) (u:=2654415) (v:=2668638) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31022530560=1342363398 :=
  positive_midpoint (a:=30986895360) (b:=31022530560) (c:=31051038720) (lo:=1340889040) (mid:=1342363398) (hi:=1343543455) (u:=1474358) (v:=1180057) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31008030720=1341763277 :=
  positive_midpoint (a:=30986895360) (b:=31008030720) (c:=31022530560) (lo:=1340889040) (mid:=1341763277) (hi:=1342363398) (u:=874237) (v:=600121) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31001026560=1341473144 :=
  positive_midpoint (a:=30986895360) (b:=31001026560) (c:=31008030720) (lo:=1340889040) (mid:=1341473144) (hi:=1341763277) (u:=584104) (v:=290133) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30994391040=1341198795 :=
  positive_midpoint (a:=30986895360) (b:=30994391040) (c:=31001026560) (lo:=1340889040) (mid:=1341198795) (hi:=1341473144) (u:=309755) (v:=274349) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31015403520=1342068422 :=
  positive_midpoint (a:=31008030720) (b:=31015403520) (c:=31022530560) (lo:=1341763277) (mid:=1342068422) (hi:=1342363398) (u:=305145) (v:=294976) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31036907520=1342958430 :=
  positive_midpoint (a:=31022530560) (b:=31036907520) (c:=31051038720) (lo:=1342363398) (mid:=1342958430) (hi:=1343543455) (u:=595032) (v:=585025) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31029903360=1342668378 :=
  positive_midpoint (a:=31022530560) (b:=31029903360) (c:=31036907520) (lo:=1342363398) (mid:=1342668378) (hi:=1342958430) (u:=304980) (v:=290052) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31044280320=1343263647 :=
  positive_midpoint (a:=31036907520) (b:=31044280320) (c:=31051038720) (lo:=1342958430) (mid:=1343263647) (hi:=1343543455) (u:=305217) (v:=279808) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31086796800=1345023881 :=
  positive_midpoint (a:=31051038720) (b:=31086796800) (c:=31115522601) (lo:=1343543455) (mid:=1345023881) (hi:=1346212093) (u:=1480426) (v:=1188212) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31072542720=1344433410 :=
  positive_midpoint (a:=31051038720) (b:=31072542720) (c:=31086796800) (lo:=1343543455) (mid:=1344433410) (hi:=1345023881) (u:=889955) (v:=590471) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31065415680=1344138702 :=
  positive_midpoint (a:=31051038720) (b:=31065415680) (c:=31072542720) (lo:=1343543455) (mid:=1344138702) (hi:=1344433410) (u:=595247) (v:=294708) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31058042880=1343833431 :=
  positive_midpoint (a:=31051038720) (b:=31058042880) (c:=31065415680) (lo:=1343543455) (mid:=1343833431) (hi:=1344138702) (u:=289976) (v:=305271) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31079669760=1344728179 :=
  positive_midpoint (a:=31072542720) (b:=31079669760) (c:=31086796800) (lo:=1344433410) (mid:=1344728179) (hi:=1345023881) (u:=294769) (v:=295702) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31100928000=1345608309 :=
  positive_midpoint (a:=31086796800) (b:=31100928000) (c:=31115522601) (lo:=1345023881) (mid:=1345608309) (hi:=1346212093) (u:=584428) (v:=603784) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31093800960=1345313470 :=
  positive_midpoint (a:=31086796800) (b:=31093800960) (c:=31100928000) (lo:=1345023881) (mid:=1345313470) (hi:=1345608309) (u:=289589) (v:=294839) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31108423680=1345918464 :=
  positive_midpoint (a:=31100928000) (b:=31108423680) (c:=31115522601) (lo:=1345608309) (mid:=1345918464) (hi:=1346212093) (u:=310155) (v:=293629) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31179939840=1348877080 :=
  positive_midpoint (a:=31115522601) (b:=31179939840) (c:=31233269760) (lo:=1346212093) (mid:=1348877080) (hi:=1351084807) (u:=2664987) (v:=2207727) b3456_4032 b4032_4509 (c3456 h0 h1) (c4509 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31150940160=1347677718 :=
  positive_midpoint (a:=31115522601) (b:=31150940160) (c:=31179939840) (lo:=1346212093) (mid:=1347677718) (hi:=1348877080) (u:=1465625) (v:=1199362) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31136440320=1347078268 :=
  positive_midpoint (a:=31115522601) (b:=31136440320) (c:=31150940160) (lo:=1346212093) (mid:=1347078268) (hi:=1347677718) (u:=866175) (v:=599450) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31129470582=1346789882 :=
  positive_midpoint (a:=31115522601) (b:=31129470582) (c:=31136440320) (lo:=1346212093) (mid:=1346789882) (hi:=1347078268) (u:=577789) (v:=288386) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31122301308=1346492493 :=
  positive_midpoint (a:=31115522601) (b:=31122301308) (c:=31129470582) (lo:=1346212093) (mid:=1346492493) (hi:=1346789882) (u:=280400) (v:=297389) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31143819042=1347382770 :=
  positive_midpoint (a:=31136440320) (b:=31143819042) (c:=31150940160) (lo:=1347078268) (mid:=1347382770) (hi:=1347677718) (u:=304502) (v:=294948) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31165560809=1348282464 :=
  positive_midpoint (a:=31150940160) (b:=31165560809) (c:=31179939840) (lo:=1347677718) (mid:=1348282464) (hi:=1348877080) (u:=604746) (v:=594616) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31158374904=1347985359 :=
  positive_midpoint (a:=31150940160) (b:=31158374904) (c:=31165560809) (lo:=1347677718) (mid:=1347985359) (hi:=1348282464) (u:=307641) (v:=297105) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31172567040=1348572277 :=
  positive_midpoint (a:=31165560809) (b:=31172567040) (c:=31179939840) (lo:=1348282464) (mid:=1348572277) (hi:=1348877080) (u:=289813) (v:=304803) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31208570880=1350062851 :=
  positive_midpoint (a:=31179939840) (b:=31208570880) (c:=31233269760) (lo:=1348877080) (mid:=1350062851) (hi:=1351084807) (u:=1185771) (v:=1021956) b4032_4288 b4288_4509 (c4032 h0 h1) (c4509 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31194193920=1349467543 :=
  positive_midpoint (a:=31179939840) (b:=31194193920) (c:=31208570880) (lo:=1348877080) (mid:=1349467543) (hi:=1350062851) (u:=590463) (v:=595308) b4032_4160 b4160_4288 (c4032 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31186943898=1349166665 :=
  positive_midpoint (a:=31179939840) (b:=31186943898) (c:=31194193920) (lo:=1348877080) (mid:=1349166665) (hi:=1349467543) (u:=289585) (v:=300878) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31201320960=1349762908 :=
  positive_midpoint (a:=31194193920) (b:=31201320960) (c:=31208570880) (lo:=1349467543) (mid:=1349762908) (hi:=1350062851) (u:=295365) (v:=299943) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31222947840=1350658246 :=
  positive_midpoint (a:=31208570880) (b:=31222947840) (c:=31233269760) (lo:=1350062851) (mid:=1350658246) (hi:=1351084807) (u:=595395) (v:=426561) b4288_4416 b4416_4509 (c4288 h0 h1) (c4509 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31215820800=1350362862 :=
  positive_midpoint (a:=31208570880) (b:=31215820800) (c:=31222947840) (lo:=1350062851) (mid:=1350362862) (hi:=1350658246) (u:=300011) (v:=295384) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 31229829120=1350942516 :=
  positive_midpoint (a:=31222947840) (b:=31229829120) (c:=31233269760) (lo:=1350658246) (mid:=1350942516) (hi:=1351084807) (u:=284270) (v:=142291) b4416_4480 b4480_4509 (c4416 h0 h1) (c4509 h0 h1) (by decide) (by decide)
end ConfirmedCensus30729953280To31233269760
