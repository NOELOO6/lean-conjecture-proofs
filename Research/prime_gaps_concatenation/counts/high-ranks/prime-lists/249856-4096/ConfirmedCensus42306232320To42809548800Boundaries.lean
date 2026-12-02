module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42306232320To42809548800Bounds0
import ConfirmedCensus42306232320To42809548800Bounds1
import ConfirmedCensus42306232320To42809548800Bounds10
import ConfirmedCensus42306232320To42809548800Bounds11
import ConfirmedCensus42306232320To42809548800Bounds12
import ConfirmedCensus42306232320To42809548800Bounds13
import ConfirmedCensus42306232320To42809548800Bounds14
import ConfirmedCensus42306232320To42809548800Bounds15
import ConfirmedCensus42306232320To42809548800Bounds16
import ConfirmedCensus42306232320To42809548800Bounds17
import ConfirmedCensus42306232320To42809548800Bounds18
import ConfirmedCensus42306232320To42809548800Bounds19
import ConfirmedCensus42306232320To42809548800Bounds2
import ConfirmedCensus42306232320To42809548800Bounds20
import ConfirmedCensus42306232320To42809548800Bounds21
import ConfirmedCensus42306232320To42809548800Bounds22
import ConfirmedCensus42306232320To42809548800Bounds23
import ConfirmedCensus42306232320To42809548800Bounds24
import ConfirmedCensus42306232320To42809548800Bounds25
import ConfirmedCensus42306232320To42809548800Bounds26
import ConfirmedCensus42306232320To42809548800Bounds27
import ConfirmedCensus42306232320To42809548800Bounds28
import ConfirmedCensus42306232320To42809548800Bounds29
import ConfirmedCensus42306232320To42809548800Bounds3
import ConfirmedCensus42306232320To42809548800Bounds30
import ConfirmedCensus42306232320To42809548800Bounds31
import ConfirmedCensus42306232320To42809548800Bounds32
import ConfirmedCensus42306232320To42809548800Bounds33
import ConfirmedCensus42306232320To42809548800Bounds34
import ConfirmedCensus42306232320To42809548800Bounds35
import ConfirmedCensus42306232320To42809548800Bounds36
import ConfirmedCensus42306232320To42809548800Bounds37
import ConfirmedCensus42306232320To42809548800Bounds38
import ConfirmedCensus42306232320To42809548800Bounds39
import ConfirmedCensus42306232320To42809548800Bounds4
import ConfirmedCensus42306232320To42809548800Bounds40
import ConfirmedCensus42306232320To42809548800Bounds41
import ConfirmedCensus42306232320To42809548800Bounds42
import ConfirmedCensus42306232320To42809548800Bounds43
import ConfirmedCensus42306232320To42809548800Bounds44
import ConfirmedCensus42306232320To42809548800Bounds45
import ConfirmedCensus42306232320To42809548800Bounds46
import ConfirmedCensus42306232320To42809548800Bounds47
import ConfirmedCensus42306232320To42809548800Bounds48
import ConfirmedCensus42306232320To42809548800Bounds49
import ConfirmedCensus42306232320To42809548800Bounds5
import ConfirmedCensus42306232320To42809548800Bounds50
import ConfirmedCensus42306232320To42809548800Bounds51
import ConfirmedCensus42306232320To42809548800Bounds52
import ConfirmedCensus42306232320To42809548800Bounds53
import ConfirmedCensus42306232320To42809548800Bounds54
import ConfirmedCensus42306232320To42809548800Bounds55
import ConfirmedCensus42306232320To42809548800Bounds56
import ConfirmedCensus42306232320To42809548800Bounds57
import ConfirmedCensus42306232320To42809548800Bounds58
import ConfirmedCensus42306232320To42809548800Bounds59
import ConfirmedCensus42306232320To42809548800Bounds6
import ConfirmedCensus42306232320To42809548800Bounds60
import ConfirmedCensus42306232320To42809548800Bounds61
import ConfirmedCensus42306232320To42809548800Bounds62
import ConfirmedCensus42306232320To42809548800Bounds63
import ConfirmedCensus42306232320To42809548800Bounds64
import ConfirmedCensus42306232320To42809548800Bounds65
import ConfirmedCensus42306232320To42809548800Bounds66
import ConfirmedCensus42306232320To42809548800Bounds67
import ConfirmedCensus42306232320To42809548800Bounds7
import ConfirmedCensus42306232320To42809548800Bounds8
import ConfirmedCensus42306232320To42809548800Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42306232320To42809548800
theorem b0_128 : Nat.count Nat.Prime 42306232320+611931 ≤ Nat.count Nat.Prime 42321223680 :=
  join_positive_delta (a:=42306232320) (b:=42313850880) (c:=42321223680) (u:=311034) (v:=300897) (w:=611931) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 42306232320+923684 ≤ Nat.count Nat.Prime 42328842240 :=
  join_positive_delta (a:=42306232320) (b:=42321223680) (c:=42328842240) (u:=611931) (v:=311753) (w:=923684) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 42328842240+617437 ≤ Nat.count Nat.Prime 42343956480 :=
  join_positive_delta (a:=42328842240) (b:=42336215040) (c:=42343956480) (u:=301013) (v:=316424) (w:=617437) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 42306232320+1541121 ≤ Nat.count Nat.Prime 42343956480 :=
  join_positive_delta (a:=42306232320) (b:=42328842240) (c:=42343956480) (u:=923684) (v:=617437) (w:=1541121) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 42343956480+612854 ≤ Nat.count Nat.Prime 42358947840 :=
  join_positive_delta (a:=42343956480) (b:=42351452160) (c:=42358947840) (u:=306709) (v:=306145) (w:=612854) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 42358947840+608422 ≤ Nat.count Nat.Prime 42373816320 :=
  join_positive_delta (a:=42358947840) (b:=42366320640) (c:=42373816320) (u:=301553) (v:=306869) (w:=608422) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 42343956480+1221276 ≤ Nat.count Nat.Prime 42373816320 :=
  join_positive_delta (a:=42343956480) (b:=42358947840) (c:=42373816320) (u:=612854) (v:=608422) (w:=1221276) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 42306232320+2762397 ≤ Nat.count Nat.Prime 42373816320 :=
  join_positive_delta (a:=42306232320) (b:=42343956480) (c:=42373816320) (u:=1541121) (v:=1221276) (w:=2762397) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 42373816320+618145 ≤ Nat.count Nat.Prime 42388930560 :=
  join_positive_delta (a:=42373816320) (b:=42381434880) (c:=42388930560) (u:=311173) (v:=306972) (w:=618145) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 42388930560+612502 ≤ Nat.count Nat.Prime 42403921920 :=
  join_positive_delta (a:=42388930560) (b:=42396180480) (c:=42403921920) (u:=296397) (v:=316105) (w:=612502) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 42373816320+1230647 ≤ Nat.count Nat.Prime 42403921920 :=
  join_positive_delta (a:=42373816320) (b:=42388930560) (c:=42403921920) (u:=618145) (v:=612502) (w:=1230647) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 42403921920+602269 ≤ Nat.count Nat.Prime 42418667520 :=
  join_positive_delta (a:=42403921920) (b:=42411171840) (c:=42418667520) (u:=295998) (v:=306271) (w:=602269) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 42418667520+618089 ≤ Nat.count Nat.Prime 42433781760 :=
  join_positive_delta (a:=42418667520) (b:=42426408960) (c:=42433781760) (u:=317047) (v:=301042) (w:=618089) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 42403921920+1220358 ≤ Nat.count Nat.Prime 42433781760 :=
  join_positive_delta (a:=42403921920) (b:=42418667520) (c:=42433781760) (u:=602269) (v:=618089) (w:=1220358) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 42373816320+2451005 ≤ Nat.count Nat.Prime 42433781760 :=
  join_positive_delta (a:=42373816320) (b:=42403921920) (c:=42433781760) (u:=1230647) (v:=1220358) (w:=2451005) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 42306232320+5213402 ≤ Nat.count Nat.Prime 42433781760 :=
  join_positive_delta (a:=42306232320) (b:=42373816320) (c:=42433781760) (u:=2762397) (v:=2451005) (w:=5213402) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 42433781760+617691 ≤ Nat.count Nat.Prime 42448896000 :=
  join_positive_delta (a:=42433781760) (b:=42441400320) (c:=42448896000) (u:=311877) (v:=305814) (w:=617691) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 42433781760+915016 ≤ Nat.count Nat.Prime 42456174614 :=
  join_positive_delta (a:=42433781760) (b:=42448896000) (c:=42456174614) (u:=617691) (v:=297325) (w:=915016) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 42456174614+611318 ≤ Nat.count Nat.Prime 42471137280 :=
  join_positive_delta (a:=42456174614) (b:=42463641600) (c:=42471137280) (u:=305361) (v:=305957) (w:=611318) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 42433781760+1526334 ≤ Nat.count Nat.Prime 42471137280 :=
  join_positive_delta (a:=42433781760) (b:=42456174614) (c:=42471137280) (u:=915016) (v:=611318) (w:=1526334) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 42471137280+622613 ≤ Nat.count Nat.Prime 42486374400 :=
  join_positive_delta (a:=42471137280) (b:=42478632960) (c:=42486374400) (u:=306307) (v:=316306) (w:=622613) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 42486374400+612246 ≤ Nat.count Nat.Prime 42501365760 :=
  join_positive_delta (a:=42486374400) (b:=42493870080) (c:=42501365760) (u:=306533) (v:=305713) (w:=612246) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 42471137280+1234859 ≤ Nat.count Nat.Prime 42501365760 :=
  join_positive_delta (a:=42471137280) (b:=42486374400) (c:=42501365760) (u:=622613) (v:=612246) (w:=1234859) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 42433781760+2761193 ≤ Nat.count Nat.Prime 42501365760 :=
  join_positive_delta (a:=42433781760) (b:=42471137280) (c:=42501365760) (u:=1526334) (v:=1234859) (w:=2761193) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 42501365760+618206 ≤ Nat.count Nat.Prime 42516480000 :=
  join_positive_delta (a:=42501365760) (b:=42509107200) (c:=42516480000) (u:=316366) (v:=301840) (w:=618206) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 42516480000+617850 ≤ Nat.count Nat.Prime 42531594240 :=
  join_positive_delta (a:=42516480000) (b:=42523852800) (c:=42531594240) (u:=301198) (v:=316652) (w:=617850) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 42501365760+1236056 ≤ Nat.count Nat.Prime 42531594240 :=
  join_positive_delta (a:=42501365760) (b:=42516480000) (c:=42531594240) (u:=618206) (v:=617850) (w:=1236056) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 42531594240+602828 ≤ Nat.count Nat.Prime 42546339840 :=
  join_positive_delta (a:=42531594240) (b:=42538967040) (c:=42546339840) (u:=301262) (v:=301566) (w:=602828) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 42546339840+592779 ≤ Nat.count Nat.Prime 42560839680 :=
  join_positive_delta (a:=42546339840) (b:=42553712640) (c:=42560839680) (u:=300931) (v:=291848) (w:=592779) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 42531594240+1195607 ≤ Nat.count Nat.Prime 42560839680 :=
  join_positive_delta (a:=42531594240) (b:=42546339840) (c:=42560839680) (u:=602828) (v:=592779) (w:=1195607) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 42501365760+2431663 ≤ Nat.count Nat.Prime 42560839680 :=
  join_positive_delta (a:=42501365760) (b:=42531594240) (c:=42560839680) (u:=1236056) (v:=1195607) (w:=2431663) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 42433781760+5192856 ≤ Nat.count Nat.Prime 42560839680 :=
  join_positive_delta (a:=42433781760) (b:=42501365760) (c:=42560839680) (u:=2761193) (v:=2431663) (w:=5192856) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 42306232320+10406258 ≤ Nat.count Nat.Prime 42560839680 :=
  join_positive_delta (a:=42306232320) (b:=42433781760) (c:=42560839680) (u:=5213402) (v:=5192856) (w:=10406258) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 42560839680+617336 ≤ Nat.count Nat.Prime 42575953920 :=
  join_positive_delta (a:=42560839680) (b:=42568335360) (c:=42575953920) (u:=306281) (v:=311055) (w:=617336) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 42560839680+918167 ≤ Nat.count Nat.Prime 42583326720 :=
  join_positive_delta (a:=42560839680) (b:=42575953920) (c:=42583326720) (u:=617336) (v:=300831) (w:=918167) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 42583326720+602364 ≤ Nat.count Nat.Prime 42598072320 :=
  join_positive_delta (a:=42583326720) (b:=42590576640) (c:=42598072320) (u:=296311) (v:=306053) (w:=602364) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 42560839680+1520531 ≤ Nat.count Nat.Prime 42598072320 :=
  join_positive_delta (a:=42560839680) (b:=42583326720) (c:=42598072320) (u:=918167) (v:=602364) (w:=1520531) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 42598072320+602055 ≤ Nat.count Nat.Prime 42612817920 :=
  join_positive_delta (a:=42598072320) (b:=42605224253) (c:=42612817920) (u:=291945) (v:=310110) (w:=602055) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 42612817920+611908 ≤ Nat.count Nat.Prime 42627809280 :=
  join_positive_delta (a:=42612817920) (b:=42620436480) (c:=42627809280) (u:=311034) (v:=300874) (w:=611908) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 42598072320+1213963 ≤ Nat.count Nat.Prime 42627809280 :=
  join_positive_delta (a:=42598072320) (b:=42612817920) (c:=42627809280) (u:=602055) (v:=611908) (w:=1213963) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 42560839680+2734494 ≤ Nat.count Nat.Prime 42627809280 :=
  join_positive_delta (a:=42560839680) (b:=42598072320) (c:=42627809280) (u:=1520531) (v:=1213963) (w:=2734494) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 42627809280+602438 ≤ Nat.count Nat.Prime 42642554880 :=
  join_positive_delta (a:=42627809280) (b:=42635377984) (c:=42642554880) (u:=308923) (v:=293515) (w:=602438) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 42642554880+607507 ≤ Nat.count Nat.Prime 42657423360 :=
  join_positive_delta (a:=42642554880) (b:=42650050560) (c:=42657423360) (u:=306160) (v:=301347) (w:=607507) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 42627809280+1209945 ≤ Nat.count Nat.Prime 42657423360 :=
  join_positive_delta (a:=42627809280) (b:=42642554880) (c:=42657423360) (u:=602438) (v:=607507) (w:=1209945) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 42657423360+627806 ≤ Nat.count Nat.Prime 42672783360 :=
  join_positive_delta (a:=42657423360) (b:=42665210361) (c:=42672783360) (u:=318522) (v:=309284) (w:=627806) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 42672783360+597834 ≤ Nat.count Nat.Prime 42687406080 :=
  join_positive_delta (a:=42672783360) (b:=42680033280) (c:=42687406080) (u:=296684) (v:=301150) (w:=597834) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 42657423360+1225640 ≤ Nat.count Nat.Prime 42687406080 :=
  join_positive_delta (a:=42657423360) (b:=42672783360) (c:=42687406080) (u:=627806) (v:=597834) (w:=1225640) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 42627809280+2435585 ≤ Nat.count Nat.Prime 42687406080 :=
  join_positive_delta (a:=42627809280) (b:=42657423360) (c:=42687406080) (u:=1209945) (v:=1225640) (w:=2435585) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 42560839680+5170079 ≤ Nat.count Nat.Prime 42687406080 :=
  join_positive_delta (a:=42560839680) (b:=42627809280) (c:=42687406080) (u:=2734494) (v:=2435585) (w:=5170079) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 42687406080+596449 ≤ Nat.count Nat.Prime 42702012546 :=
  join_positive_delta (a:=42687406080) (b:=42695024640) (c:=42702012546) (u:=310990) (v:=285459) (w:=596449) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 42687406080+897753 ≤ Nat.count Nat.Prime 42709401600 :=
  join_positive_delta (a:=42687406080) (b:=42702012546) (c:=42709401600) (u:=596449) (v:=301304) (w:=897753) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 42709401600+607820 ≤ Nat.count Nat.Prime 42724270080 :=
  join_positive_delta (a:=42709401600) (b:=42716774400) (c:=42724270080) (u:=301501) (v:=306319) (w:=607820) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 42687406080+1505573 ≤ Nat.count Nat.Prime 42724270080 :=
  join_positive_delta (a:=42687406080) (b:=42709401600) (c:=42724270080) (u:=897753) (v:=607820) (w:=1505573) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 42724270080+616731 ≤ Nat.count Nat.Prime 42739384320 :=
  join_positive_delta (a:=42724270080) (b:=42731888640) (c:=42739384320) (u:=310602) (v:=306129) (w:=616731) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 42739384320+606917 ≤ Nat.count Nat.Prime 42754252800 :=
  join_positive_delta (a:=42739384320) (b:=42746880000) (c:=42754252800) (u:=306132) (v:=300785) (w:=606917) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 42724270080+1223648 ≤ Nat.count Nat.Prime 42754252800 :=
  join_positive_delta (a:=42724270080) (b:=42739384320) (c:=42754252800) (u:=616731) (v:=606917) (w:=1223648) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 42687406080+2729221 ≤ Nat.count Nat.Prime 42754252800 :=
  join_positive_delta (a:=42687406080) (b:=42724270080) (c:=42754252800) (u:=1505573) (v:=1223648) (w:=2729221) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 42754252800+616580 ≤ Nat.count Nat.Prime 42769367040 :=
  join_positive_delta (a:=42754252800) (b:=42761748480) (c:=42769367040) (u:=305783) (v:=310797) (w:=616580) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 42769367040+622266 ≤ Nat.count Nat.Prime 42784604160 :=
  join_positive_delta (a:=42769367040) (b:=42777108480) (c:=42784604160) (u:=316539) (v:=305727) (w:=622266) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 42754252800+1238846 ≤ Nat.count Nat.Prime 42784604160 :=
  join_positive_delta (a:=42754252800) (b:=42769367040) (c:=42784604160) (u:=616580) (v:=622266) (w:=1238846) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 42784604160+606864 ≤ Nat.count Nat.Prime 42799472640 :=
  join_positive_delta (a:=42784604160) (b:=42792099840) (c:=42799472640) (u:=305890) (v:=300974) (w:=606864) b4096_4160 b4160_4224 (by decide)
theorem b4224_4311 : Nat.count Nat.Prime 42799472640+412042 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42799472640) (b:=42806845440) (c:=42809548800) (u:=301007) (v:=111035) (w:=412042) b4224_4288 b4288_4311 (by decide)
theorem b4096_4311 : Nat.count Nat.Prime 42784604160+1018906 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42784604160) (b:=42799472640) (c:=42809548800) (u:=606864) (v:=412042) (w:=1018906) b4096_4224 b4224_4311 (by decide)
theorem b3840_4311 : Nat.count Nat.Prime 42754252800+2257752 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42754252800) (b:=42784604160) (c:=42809548800) (u:=1238846) (v:=1018906) (w:=2257752) b3840_4096 b4096_4311 (by decide)
theorem b3264_4311 : Nat.count Nat.Prime 42687406080+4986973 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42687406080) (b:=42754252800) (c:=42809548800) (u:=2729221) (v:=2257752) (w:=4986973) b3264_3840 b3840_4311 (by decide)
theorem b2176_4311 : Nat.count Nat.Prime 42560839680+10157052 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42560839680) (b:=42687406080) (c:=42809548800) (u:=5170079) (v:=4986973) (w:=10157052) b2176_3264 b3264_4311 (by decide)
theorem b0_4311 : Nat.count Nat.Prime 42306232320+20563310 ≤ Nat.count Nat.Prime 42809548800 :=
  join_positive_delta (a:=42306232320) (b:=42560839680) (c:=42809548800) (u:=10406258) (v:=10157052) (w:=20563310) b0_2176 b2176_4311 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42306232320=1806317230 := h0
theorem c4311 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42809548800=1826880540 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42560839680=1816723488 :=
  positive_midpoint (a:=42306232320) (b:=42560839680) (c:=42809548800) (lo:=1806317230) (mid:=1816723488) (hi:=1826880540) (u:=10406258) (v:=10157052) b0_2176 b2176_4311 (c0 h0 h1) (c4311 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42433781760=1811530632 :=
  positive_midpoint (a:=42306232320) (b:=42433781760) (c:=42560839680) (lo:=1806317230) (mid:=1811530632) (hi:=1816723488) (u:=5213402) (v:=5192856) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42373816320=1809079627 :=
  positive_midpoint (a:=42306232320) (b:=42373816320) (c:=42433781760) (lo:=1806317230) (mid:=1809079627) (hi:=1811530632) (u:=2762397) (v:=2451005) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42343956480=1807858351 :=
  positive_midpoint (a:=42306232320) (b:=42343956480) (c:=42373816320) (lo:=1806317230) (mid:=1807858351) (hi:=1809079627) (u:=1541121) (v:=1221276) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42328842240=1807240914 :=
  positive_midpoint (a:=42306232320) (b:=42328842240) (c:=42343956480) (lo:=1806317230) (mid:=1807240914) (hi:=1807858351) (u:=923684) (v:=617437) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42321223680=1806929161 :=
  positive_midpoint (a:=42306232320) (b:=42321223680) (c:=42328842240) (lo:=1806317230) (mid:=1806929161) (hi:=1807240914) (u:=611931) (v:=311753) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42313850880=1806628264 :=
  positive_midpoint (a:=42306232320) (b:=42313850880) (c:=42321223680) (lo:=1806317230) (mid:=1806628264) (hi:=1806929161) (u:=311034) (v:=300897) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42336215040=1807541927 :=
  positive_midpoint (a:=42328842240) (b:=42336215040) (c:=42343956480) (lo:=1807240914) (mid:=1807541927) (hi:=1807858351) (u:=301013) (v:=316424) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42358947840=1808471205 :=
  positive_midpoint (a:=42343956480) (b:=42358947840) (c:=42373816320) (lo:=1807858351) (mid:=1808471205) (hi:=1809079627) (u:=612854) (v:=608422) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42351452160=1808165060 :=
  positive_midpoint (a:=42343956480) (b:=42351452160) (c:=42358947840) (lo:=1807858351) (mid:=1808165060) (hi:=1808471205) (u:=306709) (v:=306145) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42366320640=1808772758 :=
  positive_midpoint (a:=42358947840) (b:=42366320640) (c:=42373816320) (lo:=1808471205) (mid:=1808772758) (hi:=1809079627) (u:=301553) (v:=306869) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42403921920=1810310274 :=
  positive_midpoint (a:=42373816320) (b:=42403921920) (c:=42433781760) (lo:=1809079627) (mid:=1810310274) (hi:=1811530632) (u:=1230647) (v:=1220358) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42388930560=1809697772 :=
  positive_midpoint (a:=42373816320) (b:=42388930560) (c:=42403921920) (lo:=1809079627) (mid:=1809697772) (hi:=1810310274) (u:=618145) (v:=612502) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42381434880=1809390800 :=
  positive_midpoint (a:=42373816320) (b:=42381434880) (c:=42388930560) (lo:=1809079627) (mid:=1809390800) (hi:=1809697772) (u:=311173) (v:=306972) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42396180480=1809994169 :=
  positive_midpoint (a:=42388930560) (b:=42396180480) (c:=42403921920) (lo:=1809697772) (mid:=1809994169) (hi:=1810310274) (u:=296397) (v:=316105) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42418667520=1810912543 :=
  positive_midpoint (a:=42403921920) (b:=42418667520) (c:=42433781760) (lo:=1810310274) (mid:=1810912543) (hi:=1811530632) (u:=602269) (v:=618089) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42411171840=1810606272 :=
  positive_midpoint (a:=42403921920) (b:=42411171840) (c:=42418667520) (lo:=1810310274) (mid:=1810606272) (hi:=1810912543) (u:=295998) (v:=306271) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42426408960=1811229590 :=
  positive_midpoint (a:=42418667520) (b:=42426408960) (c:=42433781760) (lo:=1810912543) (mid:=1811229590) (hi:=1811530632) (u:=317047) (v:=301042) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42501365760=1814291825 :=
  positive_midpoint (a:=42433781760) (b:=42501365760) (c:=42560839680) (lo:=1811530632) (mid:=1814291825) (hi:=1816723488) (u:=2761193) (v:=2431663) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42471137280=1813056966 :=
  positive_midpoint (a:=42433781760) (b:=42471137280) (c:=42501365760) (lo:=1811530632) (mid:=1813056966) (hi:=1814291825) (u:=1526334) (v:=1234859) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42456174614=1812445648 :=
  positive_midpoint (a:=42433781760) (b:=42456174614) (c:=42471137280) (lo:=1811530632) (mid:=1812445648) (hi:=1813056966) (u:=915016) (v:=611318) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42448896000=1812148323 :=
  positive_midpoint (a:=42433781760) (b:=42448896000) (c:=42456174614) (lo:=1811530632) (mid:=1812148323) (hi:=1812445648) (u:=617691) (v:=297325) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42441400320=1811842509 :=
  positive_midpoint (a:=42433781760) (b:=42441400320) (c:=42448896000) (lo:=1811530632) (mid:=1811842509) (hi:=1812148323) (u:=311877) (v:=305814) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42463641600=1812751009 :=
  positive_midpoint (a:=42456174614) (b:=42463641600) (c:=42471137280) (lo:=1812445648) (mid:=1812751009) (hi:=1813056966) (u:=305361) (v:=305957) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42486374400=1813679579 :=
  positive_midpoint (a:=42471137280) (b:=42486374400) (c:=42501365760) (lo:=1813056966) (mid:=1813679579) (hi:=1814291825) (u:=622613) (v:=612246) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42478632960=1813363273 :=
  positive_midpoint (a:=42471137280) (b:=42478632960) (c:=42486374400) (lo:=1813056966) (mid:=1813363273) (hi:=1813679579) (u:=306307) (v:=316306) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42493870080=1813986112 :=
  positive_midpoint (a:=42486374400) (b:=42493870080) (c:=42501365760) (lo:=1813679579) (mid:=1813986112) (hi:=1814291825) (u:=306533) (v:=305713) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42531594240=1815527881 :=
  positive_midpoint (a:=42501365760) (b:=42531594240) (c:=42560839680) (lo:=1814291825) (mid:=1815527881) (hi:=1816723488) (u:=1236056) (v:=1195607) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42516480000=1814910031 :=
  positive_midpoint (a:=42501365760) (b:=42516480000) (c:=42531594240) (lo:=1814291825) (mid:=1814910031) (hi:=1815527881) (u:=618206) (v:=617850) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42509107200=1814608191 :=
  positive_midpoint (a:=42501365760) (b:=42509107200) (c:=42516480000) (lo:=1814291825) (mid:=1814608191) (hi:=1814910031) (u:=316366) (v:=301840) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42523852800=1815211229 :=
  positive_midpoint (a:=42516480000) (b:=42523852800) (c:=42531594240) (lo:=1814910031) (mid:=1815211229) (hi:=1815527881) (u:=301198) (v:=316652) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42546339840=1816130709 :=
  positive_midpoint (a:=42531594240) (b:=42546339840) (c:=42560839680) (lo:=1815527881) (mid:=1816130709) (hi:=1816723488) (u:=602828) (v:=592779) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42538967040=1815829143 :=
  positive_midpoint (a:=42531594240) (b:=42538967040) (c:=42546339840) (lo:=1815527881) (mid:=1815829143) (hi:=1816130709) (u:=301262) (v:=301566) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42553712640=1816431640 :=
  positive_midpoint (a:=42546339840) (b:=42553712640) (c:=42560839680) (lo:=1816130709) (mid:=1816431640) (hi:=1816723488) (u:=300931) (v:=291848) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42687406080=1821893567 :=
  positive_midpoint (a:=42560839680) (b:=42687406080) (c:=42809548800) (lo:=1816723488) (mid:=1821893567) (hi:=1826880540) (u:=5170079) (v:=4986973) b2176_3264 b3264_4311 (c2176 h0 h1) (c4311 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42627809280=1819457982 :=
  positive_midpoint (a:=42560839680) (b:=42627809280) (c:=42687406080) (lo:=1816723488) (mid:=1819457982) (hi:=1821893567) (u:=2734494) (v:=2435585) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42598072320=1818244019 :=
  positive_midpoint (a:=42560839680) (b:=42598072320) (c:=42627809280) (lo:=1816723488) (mid:=1818244019) (hi:=1819457982) (u:=1520531) (v:=1213963) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42583326720=1817641655 :=
  positive_midpoint (a:=42560839680) (b:=42583326720) (c:=42598072320) (lo:=1816723488) (mid:=1817641655) (hi:=1818244019) (u:=918167) (v:=602364) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42575953920=1817340824 :=
  positive_midpoint (a:=42560839680) (b:=42575953920) (c:=42583326720) (lo:=1816723488) (mid:=1817340824) (hi:=1817641655) (u:=617336) (v:=300831) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42568335360=1817029769 :=
  positive_midpoint (a:=42560839680) (b:=42568335360) (c:=42575953920) (lo:=1816723488) (mid:=1817029769) (hi:=1817340824) (u:=306281) (v:=311055) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42590576640=1817937966 :=
  positive_midpoint (a:=42583326720) (b:=42590576640) (c:=42598072320) (lo:=1817641655) (mid:=1817937966) (hi:=1818244019) (u:=296311) (v:=306053) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42612817920=1818846074 :=
  positive_midpoint (a:=42598072320) (b:=42612817920) (c:=42627809280) (lo:=1818244019) (mid:=1818846074) (hi:=1819457982) (u:=602055) (v:=611908) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42605224253=1818535964 :=
  positive_midpoint (a:=42598072320) (b:=42605224253) (c:=42612817920) (lo:=1818244019) (mid:=1818535964) (hi:=1818846074) (u:=291945) (v:=310110) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42620436480=1819157108 :=
  positive_midpoint (a:=42612817920) (b:=42620436480) (c:=42627809280) (lo:=1818846074) (mid:=1819157108) (hi:=1819457982) (u:=311034) (v:=300874) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42657423360=1820667927 :=
  positive_midpoint (a:=42627809280) (b:=42657423360) (c:=42687406080) (lo:=1819457982) (mid:=1820667927) (hi:=1821893567) (u:=1209945) (v:=1225640) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42642554880=1820060420 :=
  positive_midpoint (a:=42627809280) (b:=42642554880) (c:=42657423360) (lo:=1819457982) (mid:=1820060420) (hi:=1820667927) (u:=602438) (v:=607507) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42635377984=1819766905 :=
  positive_midpoint (a:=42627809280) (b:=42635377984) (c:=42642554880) (lo:=1819457982) (mid:=1819766905) (hi:=1820060420) (u:=308923) (v:=293515) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42650050560=1820366580 :=
  positive_midpoint (a:=42642554880) (b:=42650050560) (c:=42657423360) (lo:=1820060420) (mid:=1820366580) (hi:=1820667927) (u:=306160) (v:=301347) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42672783360=1821295733 :=
  positive_midpoint (a:=42657423360) (b:=42672783360) (c:=42687406080) (lo:=1820667927) (mid:=1821295733) (hi:=1821893567) (u:=627806) (v:=597834) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42665210361=1820986449 :=
  positive_midpoint (a:=42657423360) (b:=42665210361) (c:=42672783360) (lo:=1820667927) (mid:=1820986449) (hi:=1821295733) (u:=318522) (v:=309284) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42680033280=1821592417 :=
  positive_midpoint (a:=42672783360) (b:=42680033280) (c:=42687406080) (lo:=1821295733) (mid:=1821592417) (hi:=1821893567) (u:=296684) (v:=301150) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42754252800=1824622788 :=
  positive_midpoint (a:=42687406080) (b:=42754252800) (c:=42809548800) (lo:=1821893567) (mid:=1824622788) (hi:=1826880540) (u:=2729221) (v:=2257752) b3264_3840 b3840_4311 (c3264 h0 h1) (c4311 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42724270080=1823399140 :=
  positive_midpoint (a:=42687406080) (b:=42724270080) (c:=42754252800) (lo:=1821893567) (mid:=1823399140) (hi:=1824622788) (u:=1505573) (v:=1223648) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42709401600=1822791320 :=
  positive_midpoint (a:=42687406080) (b:=42709401600) (c:=42724270080) (lo:=1821893567) (mid:=1822791320) (hi:=1823399140) (u:=897753) (v:=607820) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42702012546=1822490016 :=
  positive_midpoint (a:=42687406080) (b:=42702012546) (c:=42709401600) (lo:=1821893567) (mid:=1822490016) (hi:=1822791320) (u:=596449) (v:=301304) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42695024640=1822204557 :=
  positive_midpoint (a:=42687406080) (b:=42695024640) (c:=42702012546) (lo:=1821893567) (mid:=1822204557) (hi:=1822490016) (u:=310990) (v:=285459) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42716774400=1823092821 :=
  positive_midpoint (a:=42709401600) (b:=42716774400) (c:=42724270080) (lo:=1822791320) (mid:=1823092821) (hi:=1823399140) (u:=301501) (v:=306319) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42739384320=1824015871 :=
  positive_midpoint (a:=42724270080) (b:=42739384320) (c:=42754252800) (lo:=1823399140) (mid:=1824015871) (hi:=1824622788) (u:=616731) (v:=606917) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42731888640=1823709742 :=
  positive_midpoint (a:=42724270080) (b:=42731888640) (c:=42739384320) (lo:=1823399140) (mid:=1823709742) (hi:=1824015871) (u:=310602) (v:=306129) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42746880000=1824322003 :=
  positive_midpoint (a:=42739384320) (b:=42746880000) (c:=42754252800) (lo:=1824015871) (mid:=1824322003) (hi:=1824622788) (u:=306132) (v:=300785) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42784604160=1825861634 :=
  positive_midpoint (a:=42754252800) (b:=42784604160) (c:=42809548800) (lo:=1824622788) (mid:=1825861634) (hi:=1826880540) (u:=1238846) (v:=1018906) b3840_4096 b4096_4311 (c3840 h0 h1) (c4311 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42769367040=1825239368 :=
  positive_midpoint (a:=42754252800) (b:=42769367040) (c:=42784604160) (lo:=1824622788) (mid:=1825239368) (hi:=1825861634) (u:=616580) (v:=622266) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42761748480=1824928571 :=
  positive_midpoint (a:=42754252800) (b:=42761748480) (c:=42769367040) (lo:=1824622788) (mid:=1824928571) (hi:=1825239368) (u:=305783) (v:=310797) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42777108480=1825555907 :=
  positive_midpoint (a:=42769367040) (b:=42777108480) (c:=42784604160) (lo:=1825239368) (mid:=1825555907) (hi:=1825861634) (u:=316539) (v:=305727) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42799472640=1826468498 :=
  positive_midpoint (a:=42784604160) (b:=42799472640) (c:=42809548800) (lo:=1825861634) (mid:=1826468498) (hi:=1826880540) (u:=606864) (v:=412042) b4096_4224 b4224_4311 (c4096 h0 h1) (c4311 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42792099840=1826167524 :=
  positive_midpoint (a:=42784604160) (b:=42792099840) (c:=42799472640) (lo:=1825861634) (mid:=1826167524) (hi:=1826468498) (u:=305890) (v:=300974) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 42306232320=1806317230) (h1 : Nat.count Nat.Prime 42809548800=1826880540) : Nat.count Nat.Prime 42806845440=1826769505 :=
  positive_midpoint (a:=42799472640) (b:=42806845440) (c:=42809548800) (lo:=1826468498) (mid:=1826769505) (hi:=1826880540) (u:=301007) (v:=111035) b4224_4288 b4288_4311 (c4224 h0 h1) (c4311 h0 h1) (by decide) (by decide)
end ConfirmedCensus42306232320To42809548800
