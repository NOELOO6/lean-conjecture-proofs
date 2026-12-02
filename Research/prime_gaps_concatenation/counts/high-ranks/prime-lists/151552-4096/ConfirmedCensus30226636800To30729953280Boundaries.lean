module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Bounds0
import ConfirmedCensus30226636800To30729953280Bounds1
import ConfirmedCensus30226636800To30729953280Bounds10
import ConfirmedCensus30226636800To30729953280Bounds11
import ConfirmedCensus30226636800To30729953280Bounds12
import ConfirmedCensus30226636800To30729953280Bounds13
import ConfirmedCensus30226636800To30729953280Bounds14
import ConfirmedCensus30226636800To30729953280Bounds15
import ConfirmedCensus30226636800To30729953280Bounds16
import ConfirmedCensus30226636800To30729953280Bounds17
import ConfirmedCensus30226636800To30729953280Bounds18
import ConfirmedCensus30226636800To30729953280Bounds19
import ConfirmedCensus30226636800To30729953280Bounds2
import ConfirmedCensus30226636800To30729953280Bounds20
import ConfirmedCensus30226636800To30729953280Bounds21
import ConfirmedCensus30226636800To30729953280Bounds22
import ConfirmedCensus30226636800To30729953280Bounds23
import ConfirmedCensus30226636800To30729953280Bounds24
import ConfirmedCensus30226636800To30729953280Bounds25
import ConfirmedCensus30226636800To30729953280Bounds26
import ConfirmedCensus30226636800To30729953280Bounds27
import ConfirmedCensus30226636800To30729953280Bounds28
import ConfirmedCensus30226636800To30729953280Bounds29
import ConfirmedCensus30226636800To30729953280Bounds3
import ConfirmedCensus30226636800To30729953280Bounds30
import ConfirmedCensus30226636800To30729953280Bounds31
import ConfirmedCensus30226636800To30729953280Bounds32
import ConfirmedCensus30226636800To30729953280Bounds33
import ConfirmedCensus30226636800To30729953280Bounds34
import ConfirmedCensus30226636800To30729953280Bounds35
import ConfirmedCensus30226636800To30729953280Bounds36
import ConfirmedCensus30226636800To30729953280Bounds37
import ConfirmedCensus30226636800To30729953280Bounds38
import ConfirmedCensus30226636800To30729953280Bounds39
import ConfirmedCensus30226636800To30729953280Bounds4
import ConfirmedCensus30226636800To30729953280Bounds40
import ConfirmedCensus30226636800To30729953280Bounds41
import ConfirmedCensus30226636800To30729953280Bounds42
import ConfirmedCensus30226636800To30729953280Bounds43
import ConfirmedCensus30226636800To30729953280Bounds44
import ConfirmedCensus30226636800To30729953280Bounds45
import ConfirmedCensus30226636800To30729953280Bounds46
import ConfirmedCensus30226636800To30729953280Bounds47
import ConfirmedCensus30226636800To30729953280Bounds48
import ConfirmedCensus30226636800To30729953280Bounds49
import ConfirmedCensus30226636800To30729953280Bounds5
import ConfirmedCensus30226636800To30729953280Bounds50
import ConfirmedCensus30226636800To30729953280Bounds51
import ConfirmedCensus30226636800To30729953280Bounds52
import ConfirmedCensus30226636800To30729953280Bounds53
import ConfirmedCensus30226636800To30729953280Bounds54
import ConfirmedCensus30226636800To30729953280Bounds55
import ConfirmedCensus30226636800To30729953280Bounds56
import ConfirmedCensus30226636800To30729953280Bounds57
import ConfirmedCensus30226636800To30729953280Bounds58
import ConfirmedCensus30226636800To30729953280Bounds59
import ConfirmedCensus30226636800To30729953280Bounds6
import ConfirmedCensus30226636800To30729953280Bounds60
import ConfirmedCensus30226636800To30729953280Bounds61
import ConfirmedCensus30226636800To30729953280Bounds62
import ConfirmedCensus30226636800To30729953280Bounds63
import ConfirmedCensus30226636800To30729953280Bounds64
import ConfirmedCensus30226636800To30729953280Bounds65
import ConfirmedCensus30226636800To30729953280Bounds66
import ConfirmedCensus30226636800To30729953280Bounds67
import ConfirmedCensus30226636800To30729953280Bounds68
import ConfirmedCensus30226636800To30729953280Bounds69
import ConfirmedCensus30226636800To30729953280Bounds7
import ConfirmedCensus30226636800To30729953280Bounds70
import ConfirmedCensus30226636800To30729953280Bounds8
import ConfirmedCensus30226636800To30729953280Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem b0_128 : Nat.count Nat.Prime 30226636800+580852 ≤ Nat.count Nat.Prime 30240645120 :=
  join_positive_delta (a:=30226636800) (b:=30233763840) (c:=30240645120) (u:=295733) (v:=285119) (w:=580852) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 30226636800+865997 ≤ Nat.count Nat.Prime 30247526400 :=
  join_positive_delta (a:=30226636800) (b:=30240645120) (c:=30247526400) (u:=580852) (v:=285145) (w:=865997) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 30247526400+621320 ≤ Nat.count Nat.Prime 30262517760 :=
  join_positive_delta (a:=30247526400) (b:=30254899200) (c:=30262517760) (u:=305613) (v:=315707) (w:=621320) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 30226636800+1487317 ≤ Nat.count Nat.Prime 30262517760 :=
  join_positive_delta (a:=30226636800) (b:=30247526400) (c:=30262517760) (u:=865997) (v:=621320) (w:=1487317) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 30262517760+580124 ≤ Nat.count Nat.Prime 30276515416 :=
  join_positive_delta (a:=30262517760) (b:=30269399040) (c:=30276515416) (u:=284991) (v:=295133) (w:=580124) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 30276515416+580962 ≤ Nat.count Nat.Prime 30290534400 :=
  join_positive_delta (a:=30276515416) (b:=30283284480) (c:=30290534400) (u:=280344) (v:=300618) (w:=580962) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 30262517760+1161086 ≤ Nat.count Nat.Prime 30290534400 :=
  join_positive_delta (a:=30262517760) (b:=30276515416) (c:=30290534400) (u:=580124) (v:=580962) (w:=1161086) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 30226636800+2648403 ≤ Nat.count Nat.Prime 30290534400 :=
  join_positive_delta (a:=30226636800) (b:=30262517760) (c:=30290534400) (u:=1487317) (v:=1161086) (w:=2648403) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 30290534400+580468 ≤ Nat.count Nat.Prime 30304542720 :=
  join_positive_delta (a:=30290534400) (b:=30297661440) (c:=30304542720) (u:=295021) (v:=285447) (w:=580468) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 30290534400+875607 ≤ Nat.count Nat.Prime 30311669760 :=
  join_positive_delta (a:=30290534400) (b:=30304542720) (c:=30311669760) (u:=580468) (v:=295139) (w:=875607) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 30311669760+595796 ≤ Nat.count Nat.Prime 30326046720 :=
  join_positive_delta (a:=30311669760) (b:=30318919680) (c:=30326046720) (u:=300220) (v:=295576) (w:=595796) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 30290534400+1471403 ≤ Nat.count Nat.Prime 30326046720 :=
  join_positive_delta (a:=30290534400) (b:=30311669760) (c:=30326046720) (u:=875607) (v:=595796) (w:=1471403) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 30326046720+574695 ≤ Nat.count Nat.Prime 30339932160 :=
  join_positive_delta (a:=30326046720) (b:=30333050880) (c:=30339932160) (u:=290523) (v:=284172) (w:=574695) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 30339932160+595939 ≤ Nat.count Nat.Prime 30354309120 :=
  join_positive_delta (a:=30339932160) (b:=30347059200) (c:=30354309120) (u:=295430) (v:=300509) (w:=595939) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 30326046720+1170634 ≤ Nat.count Nat.Prime 30354309120 :=
  join_positive_delta (a:=30326046720) (b:=30339932160) (c:=30354309120) (u:=574695) (v:=595939) (w:=1170634) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 30290534400+2642037 ≤ Nat.count Nat.Prime 30354309120 :=
  join_positive_delta (a:=30290534400) (b:=30326046720) (c:=30354309120) (u:=1471403) (v:=1170634) (w:=2642037) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 30226636800+5290440 ≤ Nat.count Nat.Prime 30354309120 :=
  join_positive_delta (a:=30226636800) (b:=30290534400) (c:=30354309120) (u:=2648403) (v:=2642037) (w:=5290440) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 30354309120+585667 ≤ Nat.count Nat.Prime 30368440320 :=
  join_positive_delta (a:=30354309120) (b:=30361559040) (c:=30368440320) (u:=300255) (v:=285412) (w:=585667) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 30354309120+880914 ≤ Nat.count Nat.Prime 30375567360 :=
  join_positive_delta (a:=30354309120) (b:=30368440320) (c:=30375567360) (u:=585667) (v:=295247) (w:=880914) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 30375567360+584660 ≤ Nat.count Nat.Prime 30389686956 :=
  join_positive_delta (a:=30375567360) (b:=30382571520) (c:=30389686956) (u:=290014) (v:=294646) (w:=584660) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 30354309120+1465574 ≤ Nat.count Nat.Prime 30389686956 :=
  join_positive_delta (a:=30354309120) (b:=30375567360) (c:=30389686956) (u:=880914) (v:=584660) (w:=1465574) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 30389686956+604870 ≤ Nat.count Nat.Prime 30404285789 :=
  join_positive_delta (a:=30389686956) (b:=30396948480) (c:=30404285789) (u:=300545) (v:=304325) (w:=604870) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 30404285789+581114 ≤ Nat.count Nat.Prime 30418329600 :=
  join_positive_delta (a:=30404285789) (b:=30411202560) (c:=30418329600) (u:=286411) (v:=294703) (w:=581114) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 30389686956+1185984 ≤ Nat.count Nat.Prime 30418329600 :=
  join_positive_delta (a:=30389686956) (b:=30404285789) (c:=30418329600) (u:=604870) (v:=581114) (w:=1185984) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 30354309120+2651558 ≤ Nat.count Nat.Prime 30418329600 :=
  join_positive_delta (a:=30354309120) (b:=30389686956) (c:=30418329600) (u:=1465574) (v:=1185984) (w:=2651558) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 30418329600+600883 ≤ Nat.count Nat.Prime 30432829440 :=
  join_positive_delta (a:=30418329600) (b:=30425825280) (c:=30432829440) (u:=310801) (v:=290082) (w:=600883) b1728_1792 b1792_1856 (by decide)
theorem b1728_1920 : Nat.count Nat.Prime 30418329600+901180 ≤ Nat.count Nat.Prime 30440079360 :=
  join_positive_delta (a:=30418329600) (b:=30432829440) (c:=30440079360) (u:=600883) (v:=300297) (w:=901180) b1728_1856 b1856_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 30440079360+595416 ≤ Nat.count Nat.Prime 30454456320 :=
  join_positive_delta (a:=30440079360) (b:=30447452160) (c:=30454456320) (u:=305396) (v:=290020) (w:=595416) b1920_1984 b1984_2048 (by decide)
theorem b1728_2048 : Nat.count Nat.Prime 30418329600+1496596 ≤ Nat.count Nat.Prime 30454456320 :=
  join_positive_delta (a:=30418329600) (b:=30440079360) (c:=30454456320) (u:=901180) (v:=595416) (w:=1496596) b1728_1920 b1920_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 30454456320+585084 ≤ Nat.count Nat.Prime 30468587520 :=
  join_positive_delta (a:=30454456320) (b:=30461460480) (c:=30468587520) (u:=289948) (v:=295136) (w:=585084) b2048_2112 b2112_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 30468587520+595571 ≤ Nat.count Nat.Prime 30482964480 :=
  join_positive_delta (a:=30468587520) (b:=30476004718) (c:=30482964480) (u:=306939) (v:=288632) (w:=595571) b2176_2240 b2240_2304 (by decide)
theorem b2048_2304 : Nat.count Nat.Prime 30454456320+1180655 ≤ Nat.count Nat.Prime 30482964480 :=
  join_positive_delta (a:=30454456320) (b:=30468587520) (c:=30482964480) (u:=585084) (v:=595571) (w:=1180655) b2048_2176 b2176_2304 (by decide)
theorem b1728_2304 : Nat.count Nat.Prime 30418329600+2677251 ≤ Nat.count Nat.Prime 30482964480 :=
  join_positive_delta (a:=30418329600) (b:=30454456320) (c:=30482964480) (u:=1496596) (v:=1180655) (w:=2677251) b1728_2048 b2048_2304 (by decide)
theorem b1152_2304 : Nat.count Nat.Prime 30354309120+5328809 ≤ Nat.count Nat.Prime 30482964480 :=
  join_positive_delta (a:=30354309120) (b:=30418329600) (c:=30482964480) (u:=2651558) (v:=2677251) (w:=5328809) b1152_1728 b1728_2304 (by decide)
theorem b0_2304 : Nat.count Nat.Prime 30226636800+10619249 ≤ Nat.count Nat.Prime 30482964480 :=
  join_positive_delta (a:=30226636800) (b:=30354309120) (c:=30482964480) (u:=5290440) (v:=5328809) (w:=10619249) b0_1152 b1152_2304 (by decide)
theorem b2304_2432 : Nat.count Nat.Prime 30482964480+594970 ≤ Nat.count Nat.Prime 30497341440 :=
  join_positive_delta (a:=30482964480) (b:=30490091520) (c:=30497341440) (u:=294814) (v:=300156) (w:=594970) b2304_2368 b2368_2432 (by decide)
theorem b2304_2496 : Nat.count Nat.Prime 30482964480+875007 ≤ Nat.count Nat.Prime 30504099840 :=
  join_positive_delta (a:=30482964480) (b:=30497341440) (c:=30504099840) (u:=594970) (v:=280037) (w:=875007) b2304_2432 b2432_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 30504099840+590967 ≤ Nat.count Nat.Prime 30518353920 :=
  join_positive_delta (a:=30504099840) (b:=30511226880) (c:=30518353920) (u:=295791) (v:=295176) (w:=590967) b2496_2560 b2560_2624 (by decide)
theorem b2304_2624 : Nat.count Nat.Prime 30482964480+1465974 ≤ Nat.count Nat.Prime 30518353920 :=
  join_positive_delta (a:=30482964480) (b:=30504099840) (c:=30518353920) (u:=875007) (v:=590967) (w:=1465974) b2304_2496 b2496_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 30518353920+585460 ≤ Nat.count Nat.Prime 30532485120 :=
  join_positive_delta (a:=30518353920) (b:=30525480960) (c:=30532485120) (u:=295428) (v:=290032) (w:=585460) b2624_2688 b2688_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 30532485120+570164 ≤ Nat.count Nat.Prime 30546247680 :=
  join_positive_delta (a:=30532485120) (b:=30539243520) (c:=30546247680) (u:=280141) (v:=290023) (w:=570164) b2752_2816 b2816_2880 (by decide)
theorem b2624_2880 : Nat.count Nat.Prime 30518353920+1155624 ≤ Nat.count Nat.Prime 30546247680 :=
  join_positive_delta (a:=30518353920) (b:=30532485120) (c:=30546247680) (u:=585460) (v:=570164) (w:=1155624) b2624_2752 b2752_2880 (by decide)
theorem b2304_2880 : Nat.count Nat.Prime 30482964480+2621598 ≤ Nat.count Nat.Prime 30546247680 :=
  join_positive_delta (a:=30482964480) (b:=30518353920) (c:=30546247680) (u:=1465974) (v:=1155624) (w:=2621598) b2304_2624 b2624_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 30546247680+585300 ≤ Nat.count Nat.Prime 30560378880 :=
  join_positive_delta (a:=30546247680) (b:=30553128960) (c:=30560378880) (u:=284843) (v:=300457) (w:=585300) b2880_2944 b2944_3008 (by decide)
theorem b2880_3072 : Nat.count Nat.Prime 30546247680+880651 ≤ Nat.count Nat.Prime 30567505920 :=
  join_positive_delta (a:=30546247680) (b:=30560378880) (c:=30567505920) (u:=585300) (v:=295351) (w:=880651) b2880_3008 b3008_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 30567505920+590386 ≤ Nat.count Nat.Prime 30581760000 :=
  join_positive_delta (a:=30567505920) (b:=30574878720) (c:=30581760000) (u:=305559) (v:=284827) (w:=590386) b3072_3136 b3136_3200 (by decide)
theorem b2880_3200 : Nat.count Nat.Prime 30546247680+1471037 ≤ Nat.count Nat.Prime 30581760000 :=
  join_positive_delta (a:=30546247680) (b:=30567505920) (c:=30581760000) (u:=880651) (v:=590386) (w:=1471037) b2880_3072 b3072_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 30581760000+590693 ≤ Nat.count Nat.Prime 30596014080 :=
  join_positive_delta (a:=30581760000) (b:=30588887040) (c:=30596014080) (u:=295236) (v:=295457) (w:=590693) b3200_3264 b3264_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 30596014080+605803 ≤ Nat.count Nat.Prime 30610636800 :=
  join_positive_delta (a:=30596014080) (b:=30603509760) (c:=30610636800) (u:=310421) (v:=295382) (w:=605803) b3328_3392 b3392_3456 (by decide)
theorem b3200_3456 : Nat.count Nat.Prime 30581760000+1196496 ≤ Nat.count Nat.Prime 30610636800 :=
  join_positive_delta (a:=30581760000) (b:=30596014080) (c:=30610636800) (u:=590693) (v:=605803) (w:=1196496) b3200_3328 b3328_3456 (by decide)
theorem b2880_3456 : Nat.count Nat.Prime 30546247680+2667533 ≤ Nat.count Nat.Prime 30610636800 :=
  join_positive_delta (a:=30546247680) (b:=30581760000) (c:=30610636800) (u:=1471037) (v:=1196496) (w:=2667533) b2880_3200 b3200_3456 (by decide)
theorem b2304_3456 : Nat.count Nat.Prime 30482964480+5289131 ≤ Nat.count Nat.Prime 30610636800 :=
  join_positive_delta (a:=30482964480) (b:=30546247680) (c:=30610636800) (u:=2621598) (v:=2667533) (w:=5289131) b2304_2880 b2880_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 30610636800+570147 ≤ Nat.count Nat.Prime 30624399360 :=
  join_positive_delta (a:=30610636800) (b:=30617640960) (c:=30624399360) (u:=290285) (v:=279862) (w:=570147) b3456_3520 b3520_3584 (by decide)
theorem b3456_3648 : Nat.count Nat.Prime 30610636800+870741 ≤ Nat.count Nat.Prime 30631649280 :=
  join_positive_delta (a:=30610636800) (b:=30624399360) (c:=30631649280) (u:=570147) (v:=300594) (w:=870741) b3456_3584 b3584_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 30631649280+610460 ≤ Nat.count Nat.Prime 30646394880 :=
  join_positive_delta (a:=30631649280) (b:=30639144960) (c:=30646394880) (u:=309994) (v:=300466) (w:=610460) b3648_3712 b3712_3776 (by decide)
theorem b3456_3776 : Nat.count Nat.Prime 30610636800+1481201 ≤ Nat.count Nat.Prime 30646394880 :=
  join_positive_delta (a:=30610636800) (b:=30631649280) (c:=30646394880) (u:=870741) (v:=610460) (w:=1481201) b3456_3648 b3648_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 30646394880+604985 ≤ Nat.count Nat.Prime 30661017600 :=
  join_positive_delta (a:=30646394880) (b:=30654013440) (c:=30661017600) (u:=315312) (v:=289673) (w:=604985) b3776_3840 b3840_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 30661017600+585777 ≤ Nat.count Nat.Prime 30675148800 :=
  join_positive_delta (a:=30661017600) (b:=30667776000) (c:=30675148800) (u:=280099) (v:=305678) (w:=585777) b3904_3968 b3968_4032 (by decide)
theorem b3776_4032 : Nat.count Nat.Prime 30646394880+1190762 ≤ Nat.count Nat.Prime 30675148800 :=
  join_positive_delta (a:=30646394880) (b:=30661017600) (c:=30675148800) (u:=604985) (v:=585777) (w:=1190762) b3776_3904 b3904_4032 (by decide)
theorem b3456_4032 : Nat.count Nat.Prime 30610636800+2671963 ≤ Nat.count Nat.Prime 30675148800 :=
  join_positive_delta (a:=30610636800) (b:=30646394880) (c:=30675148800) (u:=1481201) (v:=1190762) (w:=2671963) b3456_3776 b3776_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 30675148800+580785 ≤ Nat.count Nat.Prime 30689157120 :=
  join_positive_delta (a:=30675148800) (b:=30682275840) (c:=30689157120) (u:=295439) (v:=285346) (w:=580785) b4032_4096 b4096_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 30689157120+589722 ≤ Nat.count Nat.Prime 30703383820 :=
  join_positive_delta (a:=30689157120) (b:=30696407040) (c:=30703383820) (u:=300312) (v:=289410) (w:=589722) b4160_4224 b4224_4288 (by decide)
theorem b4032_4288 : Nat.count Nat.Prime 30675148800+1170507 ≤ Nat.count Nat.Prime 30703383820 :=
  join_positive_delta (a:=30675148800) (b:=30689157120) (c:=30703383820) (u:=580785) (v:=589722) (w:=1170507) b4032_4160 b4160_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 30703383820+591120 ≤ Nat.count Nat.Prime 30717665280 :=
  join_positive_delta (a:=30703383820) (b:=30710169600) (c:=30717665280) (u:=280765) (v:=310355) (w:=591120) b4288_4352 b4352_4416 (by decide)
theorem b4416_4529 : Nat.count Nat.Prime 30717665280+508853 ≤ Nat.count Nat.Prime 30729953280 :=
  join_positive_delta (a:=30717665280) (b:=30724669440) (c:=30729953280) (u:=290077) (v:=218776) (w:=508853) b4416_4480 b4480_4529 (by decide)
theorem b4288_4529 : Nat.count Nat.Prime 30703383820+1099973 ≤ Nat.count Nat.Prime 30729953280 :=
  join_positive_delta (a:=30703383820) (b:=30717665280) (c:=30729953280) (u:=591120) (v:=508853) (w:=1099973) b4288_4416 b4416_4529 (by decide)
theorem b4032_4529 : Nat.count Nat.Prime 30675148800+2270480 ≤ Nat.count Nat.Prime 30729953280 :=
  join_positive_delta (a:=30675148800) (b:=30703383820) (c:=30729953280) (u:=1170507) (v:=1099973) (w:=2270480) b4032_4288 b4288_4529 (by decide)
theorem b3456_4529 : Nat.count Nat.Prime 30610636800+4942443 ≤ Nat.count Nat.Prime 30729953280 :=
  join_positive_delta (a:=30610636800) (b:=30675148800) (c:=30729953280) (u:=2671963) (v:=2270480) (w:=4942443) b3456_4032 b4032_4529 (by decide)
theorem b2304_4529 : Nat.count Nat.Prime 30482964480+10231574 ≤ Nat.count Nat.Prime 30729953280 :=
  join_positive_delta (a:=30482964480) (b:=30610636800) (c:=30729953280) (u:=5289131) (v:=4942443) (w:=10231574) b2304_3456 b3456_4529 (by decide)
theorem b0_4529 : Nat.count Nat.Prime 30226636800+20850823 ≤ Nat.count Nat.Prime 30729953280 :=
  join_positive_delta (a:=30226636800) (b:=30482964480) (c:=30729953280) (u:=10619249) (v:=10231574) (w:=20850823) b0_2304 b2304_4529 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30226636800=1309400356 := h0
theorem c4529 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30729953280=1330251179 := h1
theorem c2304 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30482964480=1320019605 :=
  positive_midpoint (a:=30226636800) (b:=30482964480) (c:=30729953280) (lo:=1309400356) (mid:=1320019605) (hi:=1330251179) (u:=10619249) (v:=10231574) b0_2304 b2304_4529 (c0 h0 h1) (c4529 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30354309120=1314690796 :=
  positive_midpoint (a:=30226636800) (b:=30354309120) (c:=30482964480) (lo:=1309400356) (mid:=1314690796) (hi:=1320019605) (u:=5290440) (v:=5328809) b0_1152 b1152_2304 (c0 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30290534400=1312048759 :=
  positive_midpoint (a:=30226636800) (b:=30290534400) (c:=30354309120) (lo:=1309400356) (mid:=1312048759) (hi:=1314690796) (u:=2648403) (v:=2642037) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30262517760=1310887673 :=
  positive_midpoint (a:=30226636800) (b:=30262517760) (c:=30290534400) (lo:=1309400356) (mid:=1310887673) (hi:=1312048759) (u:=1487317) (v:=1161086) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247526400=1310266353 :=
  positive_midpoint (a:=30226636800) (b:=30247526400) (c:=30262517760) (lo:=1309400356) (mid:=1310266353) (hi:=1310887673) (u:=865997) (v:=621320) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240645120=1309981208 :=
  positive_midpoint (a:=30226636800) (b:=30240645120) (c:=30247526400) (lo:=1309400356) (mid:=1309981208) (hi:=1310266353) (u:=580852) (v:=285145) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30233763840=1309696089 :=
  positive_midpoint (a:=30226636800) (b:=30233763840) (c:=30240645120) (lo:=1309400356) (mid:=1309696089) (hi:=1309981208) (u:=295733) (v:=285119) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254899200=1310571966 :=
  positive_midpoint (a:=30247526400) (b:=30254899200) (c:=30262517760) (lo:=1310266353) (mid:=1310571966) (hi:=1310887673) (u:=305613) (v:=315707) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30276515416=1311467797 :=
  positive_midpoint (a:=30262517760) (b:=30276515416) (c:=30290534400) (lo:=1310887673) (mid:=1311467797) (hi:=1312048759) (u:=580124) (v:=580962) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30269399040=1311172664 :=
  positive_midpoint (a:=30262517760) (b:=30269399040) (c:=30276515416) (lo:=1310887673) (mid:=1311172664) (hi:=1311467797) (u:=284991) (v:=295133) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30283284480=1311748141 :=
  positive_midpoint (a:=30276515416) (b:=30283284480) (c:=30290534400) (lo:=1311467797) (mid:=1311748141) (hi:=1312048759) (u:=280344) (v:=300618) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30326046720=1313520162 :=
  positive_midpoint (a:=30290534400) (b:=30326046720) (c:=30354309120) (lo:=1312048759) (mid:=1313520162) (hi:=1314690796) (u:=1471403) (v:=1170634) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30311669760=1312924366 :=
  positive_midpoint (a:=30290534400) (b:=30311669760) (c:=30326046720) (lo:=1312048759) (mid:=1312924366) (hi:=1313520162) (u:=875607) (v:=595796) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30304542720=1312629227 :=
  positive_midpoint (a:=30290534400) (b:=30304542720) (c:=30311669760) (lo:=1312048759) (mid:=1312629227) (hi:=1312924366) (u:=580468) (v:=295139) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30297661440=1312343780 :=
  positive_midpoint (a:=30290534400) (b:=30297661440) (c:=30304542720) (lo:=1312048759) (mid:=1312343780) (hi:=1312629227) (u:=295021) (v:=285447) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30318919680=1313224586 :=
  positive_midpoint (a:=30311669760) (b:=30318919680) (c:=30326046720) (lo:=1312924366) (mid:=1313224586) (hi:=1313520162) (u:=300220) (v:=295576) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30339932160=1314094857 :=
  positive_midpoint (a:=30326046720) (b:=30339932160) (c:=30354309120) (lo:=1313520162) (mid:=1314094857) (hi:=1314690796) (u:=574695) (v:=595939) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30333050880=1313810685 :=
  positive_midpoint (a:=30326046720) (b:=30333050880) (c:=30339932160) (lo:=1313520162) (mid:=1313810685) (hi:=1314094857) (u:=290523) (v:=284172) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30347059200=1314390287 :=
  positive_midpoint (a:=30339932160) (b:=30347059200) (c:=30354309120) (lo:=1314094857) (mid:=1314390287) (hi:=1314690796) (u:=295430) (v:=300509) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30418329600=1317342354 :=
  positive_midpoint (a:=30354309120) (b:=30418329600) (c:=30482964480) (lo:=1314690796) (mid:=1317342354) (hi:=1320019605) (u:=2651558) (v:=2677251) b1152_1728 b1728_2304 (c1152 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30389686956=1316156370 :=
  positive_midpoint (a:=30354309120) (b:=30389686956) (c:=30418329600) (lo:=1314690796) (mid:=1316156370) (hi:=1317342354) (u:=1465574) (v:=1185984) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30375567360=1315571710 :=
  positive_midpoint (a:=30354309120) (b:=30375567360) (c:=30389686956) (lo:=1314690796) (mid:=1315571710) (hi:=1316156370) (u:=880914) (v:=584660) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30368440320=1315276463 :=
  positive_midpoint (a:=30354309120) (b:=30368440320) (c:=30375567360) (lo:=1314690796) (mid:=1315276463) (hi:=1315571710) (u:=585667) (v:=295247) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30361559040=1314991051 :=
  positive_midpoint (a:=30354309120) (b:=30361559040) (c:=30368440320) (lo:=1314690796) (mid:=1314991051) (hi:=1315276463) (u:=300255) (v:=285412) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30382571520=1315861724 :=
  positive_midpoint (a:=30375567360) (b:=30382571520) (c:=30389686956) (lo:=1315571710) (mid:=1315861724) (hi:=1316156370) (u:=290014) (v:=294646) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30404285789=1316761240 :=
  positive_midpoint (a:=30389686956) (b:=30404285789) (c:=30418329600) (lo:=1316156370) (mid:=1316761240) (hi:=1317342354) (u:=604870) (v:=581114) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30396948480=1316456915 :=
  positive_midpoint (a:=30389686956) (b:=30396948480) (c:=30404285789) (lo:=1316156370) (mid:=1316456915) (hi:=1316761240) (u:=300545) (v:=304325) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30411202560=1317047651 :=
  positive_midpoint (a:=30404285789) (b:=30411202560) (c:=30418329600) (lo:=1316761240) (mid:=1317047651) (hi:=1317342354) (u:=286411) (v:=294703) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30454456320=1318838950 :=
  positive_midpoint (a:=30418329600) (b:=30454456320) (c:=30482964480) (lo:=1317342354) (mid:=1318838950) (hi:=1320019605) (u:=1496596) (v:=1180655) b1728_2048 b2048_2304 (c1728 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30440079360=1318243534 :=
  positive_midpoint (a:=30418329600) (b:=30440079360) (c:=30454456320) (lo:=1317342354) (mid:=1318243534) (hi:=1318838950) (u:=901180) (v:=595416) b1728_1920 b1920_2048 (c1728 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30432829440=1317943237 :=
  positive_midpoint (a:=30418329600) (b:=30432829440) (c:=30440079360) (lo:=1317342354) (mid:=1317943237) (hi:=1318243534) (u:=600883) (v:=300297) b1728_1856 b1856_1920 (c1728 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30425825280=1317653155 :=
  positive_midpoint (a:=30418329600) (b:=30425825280) (c:=30432829440) (lo:=1317342354) (mid:=1317653155) (hi:=1317943237) (u:=310801) (v:=290082) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30447452160=1318548930 :=
  positive_midpoint (a:=30440079360) (b:=30447452160) (c:=30454456320) (lo:=1318243534) (mid:=1318548930) (hi:=1318838950) (u:=305396) (v:=290020) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30468587520=1319424034 :=
  positive_midpoint (a:=30454456320) (b:=30468587520) (c:=30482964480) (lo:=1318838950) (mid:=1319424034) (hi:=1320019605) (u:=585084) (v:=595571) b2048_2176 b2176_2304 (c2048 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30461460480=1319128898 :=
  positive_midpoint (a:=30454456320) (b:=30461460480) (c:=30468587520) (lo:=1318838950) (mid:=1319128898) (hi:=1319424034) (u:=289948) (v:=295136) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30476004718=1319730973 :=
  positive_midpoint (a:=30468587520) (b:=30476004718) (c:=30482964480) (lo:=1319424034) (mid:=1319730973) (hi:=1320019605) (u:=306939) (v:=288632) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30610636800=1325308736 :=
  positive_midpoint (a:=30482964480) (b:=30610636800) (c:=30729953280) (lo:=1320019605) (mid:=1325308736) (hi:=1330251179) (u:=5289131) (v:=4942443) b2304_3456 b3456_4529 (c2304 h0 h1) (c4529 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30546247680=1322641203 :=
  positive_midpoint (a:=30482964480) (b:=30546247680) (c:=30610636800) (lo:=1320019605) (mid:=1322641203) (hi:=1325308736) (u:=2621598) (v:=2667533) b2304_2880 b2880_3456 (c2304 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30518353920=1321485579 :=
  positive_midpoint (a:=30482964480) (b:=30518353920) (c:=30546247680) (lo:=1320019605) (mid:=1321485579) (hi:=1322641203) (u:=1465974) (v:=1155624) b2304_2624 b2624_2880 (c2304 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30504099840=1320894612 :=
  positive_midpoint (a:=30482964480) (b:=30504099840) (c:=30518353920) (lo:=1320019605) (mid:=1320894612) (hi:=1321485579) (u:=875007) (v:=590967) b2304_2496 b2496_2624 (c2304 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30497341440=1320614575 :=
  positive_midpoint (a:=30482964480) (b:=30497341440) (c:=30504099840) (lo:=1320019605) (mid:=1320614575) (hi:=1320894612) (u:=594970) (v:=280037) b2304_2432 b2432_2496 (c2304 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30490091520=1320314419 :=
  positive_midpoint (a:=30482964480) (b:=30490091520) (c:=30497341440) (lo:=1320019605) (mid:=1320314419) (hi:=1320614575) (u:=294814) (v:=300156) b2304_2368 b2368_2432 (c2304 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30511226880=1321190403 :=
  positive_midpoint (a:=30504099840) (b:=30511226880) (c:=30518353920) (lo:=1320894612) (mid:=1321190403) (hi:=1321485579) (u:=295791) (v:=295176) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30532485120=1322071039 :=
  positive_midpoint (a:=30518353920) (b:=30532485120) (c:=30546247680) (lo:=1321485579) (mid:=1322071039) (hi:=1322641203) (u:=585460) (v:=570164) b2624_2752 b2752_2880 (c2624 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30525480960=1321781007 :=
  positive_midpoint (a:=30518353920) (b:=30525480960) (c:=30532485120) (lo:=1321485579) (mid:=1321781007) (hi:=1322071039) (u:=295428) (v:=290032) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30539243520=1322351180 :=
  positive_midpoint (a:=30532485120) (b:=30539243520) (c:=30546247680) (lo:=1322071039) (mid:=1322351180) (hi:=1322641203) (u:=280141) (v:=290023) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30581760000=1324112240 :=
  positive_midpoint (a:=30546247680) (b:=30581760000) (c:=30610636800) (lo:=1322641203) (mid:=1324112240) (hi:=1325308736) (u:=1471037) (v:=1196496) b2880_3200 b3200_3456 (c2880 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30567505920=1323521854 :=
  positive_midpoint (a:=30546247680) (b:=30567505920) (c:=30581760000) (lo:=1322641203) (mid:=1323521854) (hi:=1324112240) (u:=880651) (v:=590386) b2880_3072 b3072_3200 (c2880 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30560378880=1323226503 :=
  positive_midpoint (a:=30546247680) (b:=30560378880) (c:=30567505920) (lo:=1322641203) (mid:=1323226503) (hi:=1323521854) (u:=585300) (v:=295351) b2880_3008 b3008_3072 (c2880 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30553128960=1322926046 :=
  positive_midpoint (a:=30546247680) (b:=30553128960) (c:=30560378880) (lo:=1322641203) (mid:=1322926046) (hi:=1323226503) (u:=284843) (v:=300457) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30574878720=1323827413 :=
  positive_midpoint (a:=30567505920) (b:=30574878720) (c:=30581760000) (lo:=1323521854) (mid:=1323827413) (hi:=1324112240) (u:=305559) (v:=284827) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30596014080=1324702933 :=
  positive_midpoint (a:=30581760000) (b:=30596014080) (c:=30610636800) (lo:=1324112240) (mid:=1324702933) (hi:=1325308736) (u:=590693) (v:=605803) b3200_3328 b3328_3456 (c3200 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30588887040=1324407476 :=
  positive_midpoint (a:=30581760000) (b:=30588887040) (c:=30596014080) (lo:=1324112240) (mid:=1324407476) (hi:=1324702933) (u:=295236) (v:=295457) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30603509760=1325013354 :=
  positive_midpoint (a:=30596014080) (b:=30603509760) (c:=30610636800) (lo:=1324702933) (mid:=1325013354) (hi:=1325308736) (u:=310421) (v:=295382) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30675148800=1327980699 :=
  positive_midpoint (a:=30610636800) (b:=30675148800) (c:=30729953280) (lo:=1325308736) (mid:=1327980699) (hi:=1330251179) (u:=2671963) (v:=2270480) b3456_4032 b4032_4529 (c3456 h0 h1) (c4529 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30646394880=1326789937 :=
  positive_midpoint (a:=30610636800) (b:=30646394880) (c:=30675148800) (lo:=1325308736) (mid:=1326789937) (hi:=1327980699) (u:=1481201) (v:=1190762) b3456_3776 b3776_4032 (c3456 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30631649280=1326179477 :=
  positive_midpoint (a:=30610636800) (b:=30631649280) (c:=30646394880) (lo:=1325308736) (mid:=1326179477) (hi:=1326789937) (u:=870741) (v:=610460) b3456_3648 b3648_3776 (c3456 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30624399360=1325878883 :=
  positive_midpoint (a:=30610636800) (b:=30624399360) (c:=30631649280) (lo:=1325308736) (mid:=1325878883) (hi:=1326179477) (u:=570147) (v:=300594) b3456_3584 b3584_3648 (c3456 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30617640960=1325599021 :=
  positive_midpoint (a:=30610636800) (b:=30617640960) (c:=30624399360) (lo:=1325308736) (mid:=1325599021) (hi:=1325878883) (u:=290285) (v:=279862) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30639144960=1326489471 :=
  positive_midpoint (a:=30631649280) (b:=30639144960) (c:=30646394880) (lo:=1326179477) (mid:=1326489471) (hi:=1326789937) (u:=309994) (v:=300466) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30661017600=1327394922 :=
  positive_midpoint (a:=30646394880) (b:=30661017600) (c:=30675148800) (lo:=1326789937) (mid:=1327394922) (hi:=1327980699) (u:=604985) (v:=585777) b3776_3904 b3904_4032 (c3776 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30654013440=1327105249 :=
  positive_midpoint (a:=30646394880) (b:=30654013440) (c:=30661017600) (lo:=1326789937) (mid:=1327105249) (hi:=1327394922) (u:=315312) (v:=289673) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30667776000=1327675021 :=
  positive_midpoint (a:=30661017600) (b:=30667776000) (c:=30675148800) (lo:=1327394922) (mid:=1327675021) (hi:=1327980699) (u:=280099) (v:=305678) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30703383820=1329151206 :=
  positive_midpoint (a:=30675148800) (b:=30703383820) (c:=30729953280) (lo:=1327980699) (mid:=1329151206) (hi:=1330251179) (u:=1170507) (v:=1099973) b4032_4288 b4288_4529 (c4032 h0 h1) (c4529 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30689157120=1328561484 :=
  positive_midpoint (a:=30675148800) (b:=30689157120) (c:=30703383820) (lo:=1327980699) (mid:=1328561484) (hi:=1329151206) (u:=580785) (v:=589722) b4032_4160 b4160_4288 (c4032 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30682275840=1328276138 :=
  positive_midpoint (a:=30675148800) (b:=30682275840) (c:=30689157120) (lo:=1327980699) (mid:=1328276138) (hi:=1328561484) (u:=295439) (v:=285346) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30696407040=1328861796 :=
  positive_midpoint (a:=30689157120) (b:=30696407040) (c:=30703383820) (lo:=1328561484) (mid:=1328861796) (hi:=1329151206) (u:=300312) (v:=289410) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30717665280=1329742326 :=
  positive_midpoint (a:=30703383820) (b:=30717665280) (c:=30729953280) (lo:=1329151206) (mid:=1329742326) (hi:=1330251179) (u:=591120) (v:=508853) b4288_4416 b4416_4529 (c4288 h0 h1) (c4529 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30710169600=1329431971 :=
  positive_midpoint (a:=30703383820) (b:=30710169600) (c:=30717665280) (lo:=1329151206) (mid:=1329431971) (hi:=1329742326) (u:=280765) (v:=310355) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30724669440=1330032403 :=
  positive_midpoint (a:=30717665280) (b:=30724669440) (c:=30729953280) (lo:=1329742326) (mid:=1330032403) (hi:=1330251179) (u:=290077) (v:=218776) b4416_4480 b4480_4529 (c4416 h0 h1) (c4529 h0 h1) (by decide) (by decide)
end ConfirmedCensus30226636800To30729953280
