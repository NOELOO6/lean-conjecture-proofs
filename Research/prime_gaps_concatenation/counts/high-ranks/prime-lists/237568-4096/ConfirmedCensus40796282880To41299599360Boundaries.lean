module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Bounds0
import ConfirmedCensus40796282880To41299599360Bounds1
import ConfirmedCensus40796282880To41299599360Bounds10
import ConfirmedCensus40796282880To41299599360Bounds11
import ConfirmedCensus40796282880To41299599360Bounds12
import ConfirmedCensus40796282880To41299599360Bounds13
import ConfirmedCensus40796282880To41299599360Bounds14
import ConfirmedCensus40796282880To41299599360Bounds15
import ConfirmedCensus40796282880To41299599360Bounds16
import ConfirmedCensus40796282880To41299599360Bounds17
import ConfirmedCensus40796282880To41299599360Bounds18
import ConfirmedCensus40796282880To41299599360Bounds19
import ConfirmedCensus40796282880To41299599360Bounds2
import ConfirmedCensus40796282880To41299599360Bounds20
import ConfirmedCensus40796282880To41299599360Bounds21
import ConfirmedCensus40796282880To41299599360Bounds22
import ConfirmedCensus40796282880To41299599360Bounds23
import ConfirmedCensus40796282880To41299599360Bounds24
import ConfirmedCensus40796282880To41299599360Bounds25
import ConfirmedCensus40796282880To41299599360Bounds26
import ConfirmedCensus40796282880To41299599360Bounds27
import ConfirmedCensus40796282880To41299599360Bounds28
import ConfirmedCensus40796282880To41299599360Bounds29
import ConfirmedCensus40796282880To41299599360Bounds3
import ConfirmedCensus40796282880To41299599360Bounds30
import ConfirmedCensus40796282880To41299599360Bounds31
import ConfirmedCensus40796282880To41299599360Bounds32
import ConfirmedCensus40796282880To41299599360Bounds33
import ConfirmedCensus40796282880To41299599360Bounds34
import ConfirmedCensus40796282880To41299599360Bounds35
import ConfirmedCensus40796282880To41299599360Bounds36
import ConfirmedCensus40796282880To41299599360Bounds37
import ConfirmedCensus40796282880To41299599360Bounds38
import ConfirmedCensus40796282880To41299599360Bounds39
import ConfirmedCensus40796282880To41299599360Bounds4
import ConfirmedCensus40796282880To41299599360Bounds40
import ConfirmedCensus40796282880To41299599360Bounds41
import ConfirmedCensus40796282880To41299599360Bounds42
import ConfirmedCensus40796282880To41299599360Bounds43
import ConfirmedCensus40796282880To41299599360Bounds44
import ConfirmedCensus40796282880To41299599360Bounds45
import ConfirmedCensus40796282880To41299599360Bounds46
import ConfirmedCensus40796282880To41299599360Bounds47
import ConfirmedCensus40796282880To41299599360Bounds48
import ConfirmedCensus40796282880To41299599360Bounds49
import ConfirmedCensus40796282880To41299599360Bounds5
import ConfirmedCensus40796282880To41299599360Bounds50
import ConfirmedCensus40796282880To41299599360Bounds51
import ConfirmedCensus40796282880To41299599360Bounds52
import ConfirmedCensus40796282880To41299599360Bounds53
import ConfirmedCensus40796282880To41299599360Bounds54
import ConfirmedCensus40796282880To41299599360Bounds55
import ConfirmedCensus40796282880To41299599360Bounds56
import ConfirmedCensus40796282880To41299599360Bounds57
import ConfirmedCensus40796282880To41299599360Bounds58
import ConfirmedCensus40796282880To41299599360Bounds59
import ConfirmedCensus40796282880To41299599360Bounds6
import ConfirmedCensus40796282880To41299599360Bounds60
import ConfirmedCensus40796282880To41299599360Bounds61
import ConfirmedCensus40796282880To41299599360Bounds62
import ConfirmedCensus40796282880To41299599360Bounds63
import ConfirmedCensus40796282880To41299599360Bounds64
import ConfirmedCensus40796282880To41299599360Bounds65
import ConfirmedCensus40796282880To41299599360Bounds66
import ConfirmedCensus40796282880To41299599360Bounds67
import ConfirmedCensus40796282880To41299599360Bounds7
import ConfirmedCensus40796282880To41299599360Bounds8
import ConfirmedCensus40796282880To41299599360Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem b0_128 : Nat.count Nat.Prime 40796282880+613276 ≤ Nat.count Nat.Prime 40811274240 :=
  join_positive_delta (a:=40796282880) (b:=40803778560) (c:=40811274240) (u:=306436) (v:=306840) (w:=613276) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 40796282880+919922 ≤ Nat.count Nat.Prime 40818769920 :=
  join_positive_delta (a:=40796282880) (b:=40811274240) (c:=40818769920) (u:=613276) (v:=306646) (w:=919922) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 40818769920+618507 ≤ Nat.count Nat.Prime 40833884160 :=
  join_positive_delta (a:=40818769920) (b:=40826388480) (c:=40833884160) (u:=312088) (v:=306419) (w:=618507) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 40796282880+1538429 ≤ Nat.count Nat.Prime 40833884160 :=
  join_positive_delta (a:=40796282880) (b:=40818769920) (c:=40833884160) (u:=919922) (v:=618507) (w:=1538429) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 40833884160+598073 ≤ Nat.count Nat.Prime 40848506880 :=
  join_positive_delta (a:=40833884160) (b:=40841134080) (c:=40848506880) (u:=296423) (v:=301650) (w:=598073) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 40848506880+607977 ≤ Nat.count Nat.Prime 40863375360 :=
  join_positive_delta (a:=40848506880) (b:=40856125440) (c:=40863375360) (u:=311475) (v:=296502) (w:=607977) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 40833884160+1206050 ≤ Nat.count Nat.Prime 40863375360 :=
  join_positive_delta (a:=40833884160) (b:=40848506880) (c:=40863375360) (u:=598073) (v:=607977) (w:=1206050) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 40796282880+2744479 ≤ Nat.count Nat.Prime 40863375360 :=
  join_positive_delta (a:=40796282880) (b:=40833884160) (c:=40863375360) (u:=1538429) (v:=1206050) (w:=2744479) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 40863375360+598238 ≤ Nat.count Nat.Prime 40877998080 :=
  join_positive_delta (a:=40863375360) (b:=40870748160) (c:=40877998080) (u:=301553) (v:=296685) (w:=598238) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 40877998080+598776 ≤ Nat.count Nat.Prime 40892620800 :=
  join_positive_delta (a:=40877998080) (b:=40885370880) (c:=40892620800) (u:=301372) (v:=297404) (w:=598776) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 40863375360+1197014 ≤ Nat.count Nat.Prime 40892620800 :=
  join_positive_delta (a:=40863375360) (b:=40877998080) (c:=40892620800) (u:=598238) (v:=598776) (w:=1197014) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 40892620800+609411 ≤ Nat.count Nat.Prime 40907489280 :=
  join_positive_delta (a:=40892620800) (b:=40900239360) (c:=40907489280) (u:=311991) (v:=297420) (w:=609411) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 40907489280+596035 ≤ Nat.count Nat.Prime 40922055761 :=
  join_positive_delta (a:=40907489280) (b:=40914862080) (c:=40922055761) (u:=301557) (v:=294478) (w:=596035) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 40892620800+1205446 ≤ Nat.count Nat.Prime 40922055761 :=
  join_positive_delta (a:=40892620800) (b:=40907489280) (c:=40922055761) (u:=609411) (v:=596035) (w:=1205446) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 40863375360+2402460 ≤ Nat.count Nat.Prime 40922055761 :=
  join_positive_delta (a:=40863375360) (b:=40892620800) (c:=40922055761) (u:=1197014) (v:=1205446) (w:=2402460) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 40796282880+5146939 ≤ Nat.count Nat.Prime 40922055761 :=
  join_positive_delta (a:=40796282880) (b:=40863375360) (c:=40922055761) (u:=2744479) (v:=2402460) (w:=5146939) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 40922055761+595688 ≤ Nat.count Nat.Prime 40936611840 :=
  join_positive_delta (a:=40922055761) (b:=40929361920) (c:=40936611840) (u:=299323) (v:=296365) (w:=595688) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 40922055761+896556 ≤ Nat.count Nat.Prime 40943984640 :=
  join_positive_delta (a:=40922055761) (b:=40936611840) (c:=40943984640) (u:=595688) (v:=300868) (w:=896556) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 40943984640+611863 ≤ Nat.count Nat.Prime 40958930481 :=
  join_positive_delta (a:=40943984640) (b:=40951480320) (c:=40958930481) (u:=306768) (v:=305095) (w:=611863) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 40922055761+1508419 ≤ Nat.count Nat.Prime 40958930481 :=
  join_positive_delta (a:=40922055761) (b:=40943984640) (c:=40958930481) (u:=896556) (v:=611863) (w:=1508419) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 40958930481+610171 ≤ Nat.count Nat.Prime 40973844480 :=
  join_positive_delta (a:=40958930481) (b:=40966225920) (c:=40973844480) (u:=298695) (v:=311476) (w:=610171) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 40973844480+608786 ≤ Nat.count Nat.Prime 40988712960 :=
  join_positive_delta (a:=40973844480) (b:=40981340160) (c:=40988712960) (u:=306528) (v:=302258) (w:=608786) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 40958930481+1218957 ≤ Nat.count Nat.Prime 40988712960 :=
  join_positive_delta (a:=40958930481) (b:=40973844480) (c:=40988712960) (u:=610171) (v:=608786) (w:=1218957) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 40922055761+2727376 ≤ Nat.count Nat.Prime 40988712960 :=
  join_positive_delta (a:=40922055761) (b:=40958930481) (c:=40988712960) (u:=1508419) (v:=1218957) (w:=2727376) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 40988712960+618420 ≤ Nat.count Nat.Prime 41003827200 :=
  join_positive_delta (a:=40988712960) (b:=40996331520) (c:=41003827200) (u:=311932) (v:=306488) (w:=618420) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 41003827200+603534 ≤ Nat.count Nat.Prime 41018572800 :=
  join_positive_delta (a:=41003827200) (b:=41011077120) (c:=41018572800) (u:=296663) (v:=306871) (w:=603534) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 40988712960+1221954 ≤ Nat.count Nat.Prime 41018572800 :=
  join_positive_delta (a:=40988712960) (b:=41003827200) (c:=41018572800) (u:=618420) (v:=603534) (w:=1221954) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 41018572800+612557 ≤ Nat.count Nat.Prime 41033564160 :=
  join_positive_delta (a:=41018572800) (b:=41026068480) (c:=41033564160) (u:=306085) (v:=306472) (w:=612557) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 41033564160+607748 ≤ Nat.count Nat.Prime 41048432640 :=
  join_positive_delta (a:=41033564160) (b:=41041059840) (c:=41048432640) (u:=306480) (v:=301268) (w:=607748) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 41018572800+1220305 ≤ Nat.count Nat.Prime 41048432640 :=
  join_positive_delta (a:=41018572800) (b:=41033564160) (c:=41048432640) (u:=612557) (v:=607748) (w:=1220305) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 40988712960+2442259 ≤ Nat.count Nat.Prime 41048432640 :=
  join_positive_delta (a:=40988712960) (b:=41018572800) (c:=41048432640) (u:=1221954) (v:=1220305) (w:=2442259) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 40922055761+5169635 ≤ Nat.count Nat.Prime 41048432640 :=
  join_positive_delta (a:=40922055761) (b:=40988712960) (c:=41048432640) (u:=2727376) (v:=2442259) (w:=5169635) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 40796282880+10316574 ≤ Nat.count Nat.Prime 41048432640 :=
  join_positive_delta (a:=40796282880) (b:=40922055761) (c:=41048432640) (u:=5146939) (v:=5169635) (w:=10316574) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 41048432640+602945 ≤ Nat.count Nat.Prime 41063178240 :=
  join_positive_delta (a:=41048432640) (b:=41055682560) (c:=41063178240) (u:=296442) (v:=306503) (w:=602945) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 41048432640+904396 ≤ Nat.count Nat.Prime 41070551040 :=
  join_positive_delta (a:=41048432640) (b:=41063178240) (c:=41070551040) (u:=602945) (v:=301451) (w:=904396) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 41070551040+593495 ≤ Nat.count Nat.Prime 41085050880 :=
  join_positive_delta (a:=41070551040) (b:=41077923840) (c:=41085050880) (u:=301899) (v:=291596) (w:=593495) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 41048432640+1497891 ≤ Nat.count Nat.Prime 41085050880 :=
  join_positive_delta (a:=41048432640) (b:=41070551040) (c:=41085050880) (u:=904396) (v:=593495) (w:=1497891) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 41085050880+623060 ≤ Nat.count Nat.Prime 41100288000 :=
  join_positive_delta (a:=41085050880) (b:=41092669440) (c:=41100288000) (u:=311714) (v:=311346) (w:=623060) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 41100288000+613097 ≤ Nat.count Nat.Prime 41115279360 :=
  join_positive_delta (a:=41100288000) (b:=41107906560) (c:=41115279360) (u:=311350) (v:=301747) (w:=613097) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 41085050880+1236157 ≤ Nat.count Nat.Prime 41115279360 :=
  join_positive_delta (a:=41085050880) (b:=41100288000) (c:=41115279360) (u:=623060) (v:=613097) (w:=1236157) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 41048432640+2734048 ≤ Nat.count Nat.Prime 41115279360 :=
  join_positive_delta (a:=41048432640) (b:=41085050880) (c:=41115279360) (u:=1497891) (v:=1236157) (w:=2734048) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 41115279360+603531 ≤ Nat.count Nat.Prime 41130024960 :=
  join_positive_delta (a:=41115279360) (b:=41122775040) (c:=41130024960) (u:=306289) (v:=297242) (w:=603531) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 41130024960+607890 ≤ Nat.count Nat.Prime 41144893440 :=
  join_positive_delta (a:=41130024960) (b:=41137274880) (c:=41144893440) (u:=296111) (v:=311779) (w:=607890) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 41115279360+1211421 ≤ Nat.count Nat.Prime 41144893440 :=
  join_positive_delta (a:=41115279360) (b:=41130024960) (c:=41144893440) (u:=603531) (v:=607890) (w:=1211421) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 41144893440+617512 ≤ Nat.count Nat.Prime 41160007680 :=
  join_positive_delta (a:=41144893440) (b:=41152432727) (c:=41160007680) (u:=308049) (v:=309463) (w:=617512) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 41160007680+613403 ≤ Nat.count Nat.Prime 41174999040 :=
  join_positive_delta (a:=41160007680) (b:=41167503360) (c:=41174999040) (u:=306659) (v:=306744) (w:=613403) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 41144893440+1230915 ≤ Nat.count Nat.Prime 41174999040 :=
  join_positive_delta (a:=41144893440) (b:=41160007680) (c:=41174999040) (u:=617512) (v:=613403) (w:=1230915) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 41115279360+2442336 ≤ Nat.count Nat.Prime 41174999040 :=
  join_positive_delta (a:=41115279360) (b:=41144893440) (c:=41174999040) (u:=1211421) (v:=1230915) (w:=2442336) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 41048432640+5176384 ≤ Nat.count Nat.Prime 41174999040 :=
  join_positive_delta (a:=41048432640) (b:=41115279360) (c:=41174999040) (u:=2734048) (v:=2442336) (w:=5176384) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 41174999040+608452 ≤ Nat.count Nat.Prime 41189867520 :=
  join_positive_delta (a:=41174999040) (b:=41182740480) (c:=41189867520) (u:=316992) (v:=291460) (w:=608452) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 41174999040+920541 ≤ Nat.count Nat.Prime 41197486080 :=
  join_positive_delta (a:=41174999040) (b:=41189867520) (c:=41197486080) (u:=608452) (v:=312089) (w:=920541) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 41197486080+603624 ≤ Nat.count Nat.Prime 41212231680 :=
  join_positive_delta (a:=41197486080) (b:=41204981760) (c:=41212231680) (u:=306519) (v:=297105) (w:=603624) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 41174999040+1524165 ≤ Nat.count Nat.Prime 41212231680 :=
  join_positive_delta (a:=41174999040) (b:=41197486080) (c:=41212231680) (u:=920541) (v:=603624) (w:=1524165) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 41212231680+608487 ≤ Nat.count Nat.Prime 41227100160 :=
  join_positive_delta (a:=41212231680) (b:=41219481600) (c:=41227100160) (u:=296723) (v:=311764) (w:=608487) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 41227100160+602967 ≤ Nat.count Nat.Prime 41241845760 :=
  join_positive_delta (a:=41227100160) (b:=41234472960) (c:=41241845760) (u:=301595) (v:=301372) (w:=602967) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 41212231680+1211454 ≤ Nat.count Nat.Prime 41241845760 :=
  join_positive_delta (a:=41212231680) (b:=41227100160) (c:=41241845760) (u:=608487) (v:=602967) (w:=1211454) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 41174999040+2735619 ≤ Nat.count Nat.Prime 41241845760 :=
  join_positive_delta (a:=41174999040) (b:=41212231680) (c:=41241845760) (u:=1524165) (v:=1211454) (w:=2735619) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 41241845760+597616 ≤ Nat.count Nat.Prime 41256468480 :=
  join_positive_delta (a:=41241845760) (b:=41249095680) (c:=41256468480) (u:=296232) (v:=301384) (w:=597616) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 41256468480+619526 ≤ Nat.count Nat.Prime 41271582720 :=
  join_positive_delta (a:=41256468480) (b:=41263964160) (c:=41271582720) (u:=307210) (v:=312316) (w:=619526) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 41241845760+1217142 ≤ Nat.count Nat.Prime 41271582720 :=
  join_positive_delta (a:=41241845760) (b:=41256468480) (c:=41271582720) (u:=597616) (v:=619526) (w:=1217142) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 41271582720+612927 ≤ Nat.count Nat.Prime 41286574080 :=
  join_positive_delta (a:=41271582720) (b:=41278955520) (c:=41286574080) (u:=301657) (v:=311270) (w:=612927) b4096_4160 b4160_4224 (by decide)
theorem b4224_4336 : Nat.count Nat.Prime 41286574080+533002 ≤ Nat.count Nat.Prime 41299599360 :=
  join_positive_delta (a:=41286574080) (b:=41293946880) (c:=41299599360) (u:=301551) (v:=231451) (w:=533002) b4224_4288 b4288_4336 (by decide)
theorem b4096_4336 : Nat.count Nat.Prime 41271582720+1145929 ≤ Nat.count Nat.Prime 41299599360 :=
  join_positive_delta (a:=41271582720) (b:=41286574080) (c:=41299599360) (u:=612927) (v:=533002) (w:=1145929) b4096_4224 b4224_4336 (by decide)
theorem b3840_4336 : Nat.count Nat.Prime 41241845760+2363071 ≤ Nat.count Nat.Prime 41299599360 :=
  join_positive_delta (a:=41241845760) (b:=41271582720) (c:=41299599360) (u:=1217142) (v:=1145929) (w:=2363071) b3840_4096 b4096_4336 (by decide)
theorem b3264_4336 : Nat.count Nat.Prime 41174999040+5098690 ≤ Nat.count Nat.Prime 41299599360 :=
  join_positive_delta (a:=41174999040) (b:=41241845760) (c:=41299599360) (u:=2735619) (v:=2363071) (w:=5098690) b3264_3840 b3840_4336 (by decide)
theorem b2176_4336 : Nat.count Nat.Prime 41048432640+10275074 ≤ Nat.count Nat.Prime 41299599360 :=
  join_positive_delta (a:=41048432640) (b:=41174999040) (c:=41299599360) (u:=5176384) (v:=5098690) (w:=10275074) b2176_3264 b3264_4336 (by decide)
theorem b0_4336 : Nat.count Nat.Prime 40796282880+20591648 ≤ Nat.count Nat.Prime 41299599360 :=
  join_positive_delta (a:=40796282880) (b:=41048432640) (c:=41299599360) (u:=10316574) (v:=10275074) (w:=20591648) b0_2176 b2176_4336 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40796282880=1744561828 := h0
theorem c4336 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41299599360=1765153476 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41048432640=1754878402 :=
  positive_midpoint (a:=40796282880) (b:=41048432640) (c:=41299599360) (lo:=1744561828) (mid:=1754878402) (hi:=1765153476) (u:=10316574) (v:=10275074) b0_2176 b2176_4336 (c0 h0 h1) (c4336 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40922055761=1749708767 :=
  positive_midpoint (a:=40796282880) (b:=40922055761) (c:=41048432640) (lo:=1744561828) (mid:=1749708767) (hi:=1754878402) (u:=5146939) (v:=5169635) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40863375360=1747306307 :=
  positive_midpoint (a:=40796282880) (b:=40863375360) (c:=40922055761) (lo:=1744561828) (mid:=1747306307) (hi:=1749708767) (u:=2744479) (v:=2402460) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833884160=1746100257 :=
  positive_midpoint (a:=40796282880) (b:=40833884160) (c:=40863375360) (lo:=1744561828) (mid:=1746100257) (hi:=1747306307) (u:=1538429) (v:=1206050) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818769920=1745481750 :=
  positive_midpoint (a:=40796282880) (b:=40818769920) (c:=40833884160) (lo:=1744561828) (mid:=1745481750) (hi:=1746100257) (u:=919922) (v:=618507) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40811274240=1745175104 :=
  positive_midpoint (a:=40796282880) (b:=40811274240) (c:=40818769920) (lo:=1744561828) (mid:=1745175104) (hi:=1745481750) (u:=613276) (v:=306646) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40803778560=1744868264 :=
  positive_midpoint (a:=40796282880) (b:=40803778560) (c:=40811274240) (lo:=1744561828) (mid:=1744868264) (hi:=1745175104) (u:=306436) (v:=306840) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826388480=1745793838 :=
  positive_midpoint (a:=40818769920) (b:=40826388480) (c:=40833884160) (lo:=1745481750) (mid:=1745793838) (hi:=1746100257) (u:=312088) (v:=306419) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40848506880=1746698330 :=
  positive_midpoint (a:=40833884160) (b:=40848506880) (c:=40863375360) (lo:=1746100257) (mid:=1746698330) (hi:=1747306307) (u:=598073) (v:=607977) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40841134080=1746396680 :=
  positive_midpoint (a:=40833884160) (b:=40841134080) (c:=40848506880) (lo:=1746100257) (mid:=1746396680) (hi:=1746698330) (u:=296423) (v:=301650) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40856125440=1747009805 :=
  positive_midpoint (a:=40848506880) (b:=40856125440) (c:=40863375360) (lo:=1746698330) (mid:=1747009805) (hi:=1747306307) (u:=311475) (v:=296502) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40892620800=1748503321 :=
  positive_midpoint (a:=40863375360) (b:=40892620800) (c:=40922055761) (lo:=1747306307) (mid:=1748503321) (hi:=1749708767) (u:=1197014) (v:=1205446) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40877998080=1747904545 :=
  positive_midpoint (a:=40863375360) (b:=40877998080) (c:=40892620800) (lo:=1747306307) (mid:=1747904545) (hi:=1748503321) (u:=598238) (v:=598776) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40870748160=1747607860 :=
  positive_midpoint (a:=40863375360) (b:=40870748160) (c:=40877998080) (lo:=1747306307) (mid:=1747607860) (hi:=1747904545) (u:=301553) (v:=296685) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40885370880=1748205917 :=
  positive_midpoint (a:=40877998080) (b:=40885370880) (c:=40892620800) (lo:=1747904545) (mid:=1748205917) (hi:=1748503321) (u:=301372) (v:=297404) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40907489280=1749112732 :=
  positive_midpoint (a:=40892620800) (b:=40907489280) (c:=40922055761) (lo:=1748503321) (mid:=1749112732) (hi:=1749708767) (u:=609411) (v:=596035) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40900239360=1748815312 :=
  positive_midpoint (a:=40892620800) (b:=40900239360) (c:=40907489280) (lo:=1748503321) (mid:=1748815312) (hi:=1749112732) (u:=311991) (v:=297420) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40914862080=1749414289 :=
  positive_midpoint (a:=40907489280) (b:=40914862080) (c:=40922055761) (lo:=1749112732) (mid:=1749414289) (hi:=1749708767) (u:=301557) (v:=294478) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40988712960=1752436143 :=
  positive_midpoint (a:=40922055761) (b:=40988712960) (c:=41048432640) (lo:=1749708767) (mid:=1752436143) (hi:=1754878402) (u:=2727376) (v:=2442259) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40958930481=1751217186 :=
  positive_midpoint (a:=40922055761) (b:=40958930481) (c:=40988712960) (lo:=1749708767) (mid:=1751217186) (hi:=1752436143) (u:=1508419) (v:=1218957) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40943984640=1750605323 :=
  positive_midpoint (a:=40922055761) (b:=40943984640) (c:=40958930481) (lo:=1749708767) (mid:=1750605323) (hi:=1751217186) (u:=896556) (v:=611863) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40936611840=1750304455 :=
  positive_midpoint (a:=40922055761) (b:=40936611840) (c:=40943984640) (lo:=1749708767) (mid:=1750304455) (hi:=1750605323) (u:=595688) (v:=300868) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40929361920=1750008090 :=
  positive_midpoint (a:=40922055761) (b:=40929361920) (c:=40936611840) (lo:=1749708767) (mid:=1750008090) (hi:=1750304455) (u:=299323) (v:=296365) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40951480320=1750912091 :=
  positive_midpoint (a:=40943984640) (b:=40951480320) (c:=40958930481) (lo:=1750605323) (mid:=1750912091) (hi:=1751217186) (u:=306768) (v:=305095) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40973844480=1751827357 :=
  positive_midpoint (a:=40958930481) (b:=40973844480) (c:=40988712960) (lo:=1751217186) (mid:=1751827357) (hi:=1752436143) (u:=610171) (v:=608786) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40966225920=1751515881 :=
  positive_midpoint (a:=40958930481) (b:=40966225920) (c:=40973844480) (lo:=1751217186) (mid:=1751515881) (hi:=1751827357) (u:=298695) (v:=311476) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40981340160=1752133885 :=
  positive_midpoint (a:=40973844480) (b:=40981340160) (c:=40988712960) (lo:=1751827357) (mid:=1752133885) (hi:=1752436143) (u:=306528) (v:=302258) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41018572800=1753658097 :=
  positive_midpoint (a:=40988712960) (b:=41018572800) (c:=41048432640) (lo:=1752436143) (mid:=1753658097) (hi:=1754878402) (u:=1221954) (v:=1220305) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41003827200=1753054563 :=
  positive_midpoint (a:=40988712960) (b:=41003827200) (c:=41018572800) (lo:=1752436143) (mid:=1753054563) (hi:=1753658097) (u:=618420) (v:=603534) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40996331520=1752748075 :=
  positive_midpoint (a:=40988712960) (b:=40996331520) (c:=41003827200) (lo:=1752436143) (mid:=1752748075) (hi:=1753054563) (u:=311932) (v:=306488) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41011077120=1753351226 :=
  positive_midpoint (a:=41003827200) (b:=41011077120) (c:=41018572800) (lo:=1753054563) (mid:=1753351226) (hi:=1753658097) (u:=296663) (v:=306871) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41033564160=1754270654 :=
  positive_midpoint (a:=41018572800) (b:=41033564160) (c:=41048432640) (lo:=1753658097) (mid:=1754270654) (hi:=1754878402) (u:=612557) (v:=607748) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41026068480=1753964182 :=
  positive_midpoint (a:=41018572800) (b:=41026068480) (c:=41033564160) (lo:=1753658097) (mid:=1753964182) (hi:=1754270654) (u:=306085) (v:=306472) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41041059840=1754577134 :=
  positive_midpoint (a:=41033564160) (b:=41041059840) (c:=41048432640) (lo:=1754270654) (mid:=1754577134) (hi:=1754878402) (u:=306480) (v:=301268) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41174999040=1760054786 :=
  positive_midpoint (a:=41048432640) (b:=41174999040) (c:=41299599360) (lo:=1754878402) (mid:=1760054786) (hi:=1765153476) (u:=5176384) (v:=5098690) b2176_3264 b3264_4336 (c2176 h0 h1) (c4336 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41115279360=1757612450 :=
  positive_midpoint (a:=41048432640) (b:=41115279360) (c:=41174999040) (lo:=1754878402) (mid:=1757612450) (hi:=1760054786) (u:=2734048) (v:=2442336) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41085050880=1756376293 :=
  positive_midpoint (a:=41048432640) (b:=41085050880) (c:=41115279360) (lo:=1754878402) (mid:=1756376293) (hi:=1757612450) (u:=1497891) (v:=1236157) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41070551040=1755782798 :=
  positive_midpoint (a:=41048432640) (b:=41070551040) (c:=41085050880) (lo:=1754878402) (mid:=1755782798) (hi:=1756376293) (u:=904396) (v:=593495) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41063178240=1755481347 :=
  positive_midpoint (a:=41048432640) (b:=41063178240) (c:=41070551040) (lo:=1754878402) (mid:=1755481347) (hi:=1755782798) (u:=602945) (v:=301451) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41055682560=1755174844 :=
  positive_midpoint (a:=41048432640) (b:=41055682560) (c:=41063178240) (lo:=1754878402) (mid:=1755174844) (hi:=1755481347) (u:=296442) (v:=306503) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41077923840=1756084697 :=
  positive_midpoint (a:=41070551040) (b:=41077923840) (c:=41085050880) (lo:=1755782798) (mid:=1756084697) (hi:=1756376293) (u:=301899) (v:=291596) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41100288000=1756999353 :=
  positive_midpoint (a:=41085050880) (b:=41100288000) (c:=41115279360) (lo:=1756376293) (mid:=1756999353) (hi:=1757612450) (u:=623060) (v:=613097) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41092669440=1756688007 :=
  positive_midpoint (a:=41085050880) (b:=41092669440) (c:=41100288000) (lo:=1756376293) (mid:=1756688007) (hi:=1756999353) (u:=311714) (v:=311346) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41107906560=1757310703 :=
  positive_midpoint (a:=41100288000) (b:=41107906560) (c:=41115279360) (lo:=1756999353) (mid:=1757310703) (hi:=1757612450) (u:=311350) (v:=301747) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41144893440=1758823871 :=
  positive_midpoint (a:=41115279360) (b:=41144893440) (c:=41174999040) (lo:=1757612450) (mid:=1758823871) (hi:=1760054786) (u:=1211421) (v:=1230915) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41130024960=1758215981 :=
  positive_midpoint (a:=41115279360) (b:=41130024960) (c:=41144893440) (lo:=1757612450) (mid:=1758215981) (hi:=1758823871) (u:=603531) (v:=607890) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41122775040=1757918739 :=
  positive_midpoint (a:=41115279360) (b:=41122775040) (c:=41130024960) (lo:=1757612450) (mid:=1757918739) (hi:=1758215981) (u:=306289) (v:=297242) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41137274880=1758512092 :=
  positive_midpoint (a:=41130024960) (b:=41137274880) (c:=41144893440) (lo:=1758215981) (mid:=1758512092) (hi:=1758823871) (u:=296111) (v:=311779) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41160007680=1759441383 :=
  positive_midpoint (a:=41144893440) (b:=41160007680) (c:=41174999040) (lo:=1758823871) (mid:=1759441383) (hi:=1760054786) (u:=617512) (v:=613403) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41152432727=1759131920 :=
  positive_midpoint (a:=41144893440) (b:=41152432727) (c:=41160007680) (lo:=1758823871) (mid:=1759131920) (hi:=1759441383) (u:=308049) (v:=309463) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41167503360=1759748042 :=
  positive_midpoint (a:=41160007680) (b:=41167503360) (c:=41174999040) (lo:=1759441383) (mid:=1759748042) (hi:=1760054786) (u:=306659) (v:=306744) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41241845760=1762790405 :=
  positive_midpoint (a:=41174999040) (b:=41241845760) (c:=41299599360) (lo:=1760054786) (mid:=1762790405) (hi:=1765153476) (u:=2735619) (v:=2363071) b3264_3840 b3840_4336 (c3264 h0 h1) (c4336 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41212231680=1761578951 :=
  positive_midpoint (a:=41174999040) (b:=41212231680) (c:=41241845760) (lo:=1760054786) (mid:=1761578951) (hi:=1762790405) (u:=1524165) (v:=1211454) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41197486080=1760975327 :=
  positive_midpoint (a:=41174999040) (b:=41197486080) (c:=41212231680) (lo:=1760054786) (mid:=1760975327) (hi:=1761578951) (u:=920541) (v:=603624) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41189867520=1760663238 :=
  positive_midpoint (a:=41174999040) (b:=41189867520) (c:=41197486080) (lo:=1760054786) (mid:=1760663238) (hi:=1760975327) (u:=608452) (v:=312089) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41182740480=1760371778 :=
  positive_midpoint (a:=41174999040) (b:=41182740480) (c:=41189867520) (lo:=1760054786) (mid:=1760371778) (hi:=1760663238) (u:=316992) (v:=291460) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41204981760=1761281846 :=
  positive_midpoint (a:=41197486080) (b:=41204981760) (c:=41212231680) (lo:=1760975327) (mid:=1761281846) (hi:=1761578951) (u:=306519) (v:=297105) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41227100160=1762187438 :=
  positive_midpoint (a:=41212231680) (b:=41227100160) (c:=41241845760) (lo:=1761578951) (mid:=1762187438) (hi:=1762790405) (u:=608487) (v:=602967) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41219481600=1761875674 :=
  positive_midpoint (a:=41212231680) (b:=41219481600) (c:=41227100160) (lo:=1761578951) (mid:=1761875674) (hi:=1762187438) (u:=296723) (v:=311764) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41234472960=1762489033 :=
  positive_midpoint (a:=41227100160) (b:=41234472960) (c:=41241845760) (lo:=1762187438) (mid:=1762489033) (hi:=1762790405) (u:=301595) (v:=301372) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41271582720=1764007547 :=
  positive_midpoint (a:=41241845760) (b:=41271582720) (c:=41299599360) (lo:=1762790405) (mid:=1764007547) (hi:=1765153476) (u:=1217142) (v:=1145929) b3840_4096 b4096_4336 (c3840 h0 h1) (c4336 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41256468480=1763388021 :=
  positive_midpoint (a:=41241845760) (b:=41256468480) (c:=41271582720) (lo:=1762790405) (mid:=1763388021) (hi:=1764007547) (u:=597616) (v:=619526) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41249095680=1763086637 :=
  positive_midpoint (a:=41241845760) (b:=41249095680) (c:=41256468480) (lo:=1762790405) (mid:=1763086637) (hi:=1763388021) (u:=296232) (v:=301384) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41263964160=1763695231 :=
  positive_midpoint (a:=41256468480) (b:=41263964160) (c:=41271582720) (lo:=1763388021) (mid:=1763695231) (hi:=1764007547) (u:=307210) (v:=312316) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41286574080=1764620474 :=
  positive_midpoint (a:=41271582720) (b:=41286574080) (c:=41299599360) (lo:=1764007547) (mid:=1764620474) (hi:=1765153476) (u:=612927) (v:=533002) b4096_4224 b4224_4336 (c4096 h0 h1) (c4336 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41278955520=1764309204 :=
  positive_midpoint (a:=41271582720) (b:=41278955520) (c:=41286574080) (lo:=1764007547) (mid:=1764309204) (hi:=1764620474) (u:=301657) (v:=311270) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 41293946880=1764922025 :=
  positive_midpoint (a:=41286574080) (b:=41293946880) (c:=41299599360) (lo:=1764620474) (mid:=1764922025) (hi:=1765153476) (u:=301551) (v:=231451) b4224_4288 b4288_4336 (c4224 h0 h1) (c4336 h0 h1) (by decide) (by decide)
end ConfirmedCensus40796282880To41299599360
