module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27206737920To27710054400Bounds0
import ConfirmedCensus27206737920To27710054400Bounds1
import ConfirmedCensus27206737920To27710054400Bounds10
import ConfirmedCensus27206737920To27710054400Bounds11
import ConfirmedCensus27206737920To27710054400Bounds12
import ConfirmedCensus27206737920To27710054400Bounds13
import ConfirmedCensus27206737920To27710054400Bounds14
import ConfirmedCensus27206737920To27710054400Bounds15
import ConfirmedCensus27206737920To27710054400Bounds16
import ConfirmedCensus27206737920To27710054400Bounds17
import ConfirmedCensus27206737920To27710054400Bounds18
import ConfirmedCensus27206737920To27710054400Bounds19
import ConfirmedCensus27206737920To27710054400Bounds2
import ConfirmedCensus27206737920To27710054400Bounds20
import ConfirmedCensus27206737920To27710054400Bounds21
import ConfirmedCensus27206737920To27710054400Bounds22
import ConfirmedCensus27206737920To27710054400Bounds23
import ConfirmedCensus27206737920To27710054400Bounds24
import ConfirmedCensus27206737920To27710054400Bounds25
import ConfirmedCensus27206737920To27710054400Bounds26
import ConfirmedCensus27206737920To27710054400Bounds27
import ConfirmedCensus27206737920To27710054400Bounds28
import ConfirmedCensus27206737920To27710054400Bounds29
import ConfirmedCensus27206737920To27710054400Bounds3
import ConfirmedCensus27206737920To27710054400Bounds30
import ConfirmedCensus27206737920To27710054400Bounds31
import ConfirmedCensus27206737920To27710054400Bounds32
import ConfirmedCensus27206737920To27710054400Bounds33
import ConfirmedCensus27206737920To27710054400Bounds34
import ConfirmedCensus27206737920To27710054400Bounds35
import ConfirmedCensus27206737920To27710054400Bounds36
import ConfirmedCensus27206737920To27710054400Bounds37
import ConfirmedCensus27206737920To27710054400Bounds38
import ConfirmedCensus27206737920To27710054400Bounds39
import ConfirmedCensus27206737920To27710054400Bounds4
import ConfirmedCensus27206737920To27710054400Bounds40
import ConfirmedCensus27206737920To27710054400Bounds41
import ConfirmedCensus27206737920To27710054400Bounds42
import ConfirmedCensus27206737920To27710054400Bounds43
import ConfirmedCensus27206737920To27710054400Bounds44
import ConfirmedCensus27206737920To27710054400Bounds45
import ConfirmedCensus27206737920To27710054400Bounds46
import ConfirmedCensus27206737920To27710054400Bounds47
import ConfirmedCensus27206737920To27710054400Bounds48
import ConfirmedCensus27206737920To27710054400Bounds49
import ConfirmedCensus27206737920To27710054400Bounds5
import ConfirmedCensus27206737920To27710054400Bounds50
import ConfirmedCensus27206737920To27710054400Bounds51
import ConfirmedCensus27206737920To27710054400Bounds52
import ConfirmedCensus27206737920To27710054400Bounds53
import ConfirmedCensus27206737920To27710054400Bounds54
import ConfirmedCensus27206737920To27710054400Bounds55
import ConfirmedCensus27206737920To27710054400Bounds56
import ConfirmedCensus27206737920To27710054400Bounds57
import ConfirmedCensus27206737920To27710054400Bounds58
import ConfirmedCensus27206737920To27710054400Bounds59
import ConfirmedCensus27206737920To27710054400Bounds6
import ConfirmedCensus27206737920To27710054400Bounds60
import ConfirmedCensus27206737920To27710054400Bounds61
import ConfirmedCensus27206737920To27710054400Bounds62
import ConfirmedCensus27206737920To27710054400Bounds63
import ConfirmedCensus27206737920To27710054400Bounds64
import ConfirmedCensus27206737920To27710054400Bounds65
import ConfirmedCensus27206737920To27710054400Bounds66
import ConfirmedCensus27206737920To27710054400Bounds67
import ConfirmedCensus27206737920To27710054400Bounds68
import ConfirmedCensus27206737920To27710054400Bounds69
import ConfirmedCensus27206737920To27710054400Bounds7
import ConfirmedCensus27206737920To27710054400Bounds70
import ConfirmedCensus27206737920To27710054400Bounds71
import ConfirmedCensus27206737920To27710054400Bounds72
import ConfirmedCensus27206737920To27710054400Bounds8
import ConfirmedCensus27206737920To27710054400Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27206737920To27710054400
theorem b0_128 : Nat.count Nat.Prime 27206737920+592983 ≤ Nat.count Nat.Prime 27220992000 :=
  join_positive_delta (a:=27206737920) (b:=27213864960) (c:=27220992000) (u:=296802) (v:=296181) (w:=592983) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 27206737920+884925 ≤ Nat.count Nat.Prime 27227996160 :=
  join_positive_delta (a:=27206737920) (b:=27220992000) (c:=27227996160) (u:=592983) (v:=291942) (w:=884925) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 27227996160+573110 ≤ Nat.count Nat.Prime 27241758720 :=
  join_positive_delta (a:=27227996160) (b:=27234631680) (c:=27241758720) (u:=276458) (v:=296652) (w:=573110) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 27206737920+1458035 ≤ Nat.count Nat.Prime 27241758720 :=
  join_positive_delta (a:=27206737920) (b:=27227996160) (c:=27241758720) (u:=884925) (v:=573110) (w:=1458035) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 27241758720+564541 ≤ Nat.count Nat.Prime 27255308653 :=
  join_positive_delta (a:=27241758720) (b:=27248517120) (c:=27255308653) (u:=281454) (v:=283087) (w:=564541) b320_384 b384_448 (by decide)
theorem b320_512 : Nat.count Nat.Prime 27241758720+844113 ≤ Nat.count Nat.Prime 27262033920 :=
  join_positive_delta (a:=27241758720) (b:=27255308653) (c:=27262033920) (u:=564541) (v:=279572) (w:=844113) b320_448 b448_512 (by decide)
theorem b512_640 : Nat.count Nat.Prime 27262033920+593141 ≤ Nat.count Nat.Prime 27276288000 :=
  join_positive_delta (a:=27262033920) (b:=27269281428) (c:=27276288000) (u:=301232) (v:=291909) (w:=593141) b512_576 b576_640 (by decide)
theorem b320_640 : Nat.count Nat.Prime 27241758720+1437254 ≤ Nat.count Nat.Prime 27276288000 :=
  join_positive_delta (a:=27241758720) (b:=27262033920) (c:=27276288000) (u:=844113) (v:=593141) (w:=1437254) b320_512 b512_640 (by decide)
theorem b0_640 : Nat.count Nat.Prime 27206737920+2895289 ≤ Nat.count Nat.Prime 27276288000 :=
  join_positive_delta (a:=27206737920) (b:=27241758720) (c:=27276288000) (u:=1458035) (v:=1437254) (w:=2895289) b0_320 b320_640 (by decide)
theorem b640_768 : Nat.count Nat.Prime 27276288000+578316 ≤ Nat.count Nat.Prime 27290173440 :=
  join_positive_delta (a:=27276288000) (b:=27283566290) (c:=27290173440) (u:=303245) (v:=275071) (w:=578316) b640_704 b704_768 (by decide)
theorem b640_832 : Nat.count Nat.Prime 27276288000+870127 ≤ Nat.count Nat.Prime 27297177600 :=
  join_positive_delta (a:=27276288000) (b:=27290173440) (c:=27297177600) (u:=578316) (v:=291811) (w:=870127) b640_768 b768_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 27297177600+552099 ≤ Nat.count Nat.Prime 27310448640 :=
  join_positive_delta (a:=27297177600) (b:=27304058880) (c:=27310448640) (u:=286105) (v:=265994) (w:=552099) b832_896 b896_960 (by decide)
theorem b640_960 : Nat.count Nat.Prime 27276288000+1422226 ≤ Nat.count Nat.Prime 27310448640 :=
  join_positive_delta (a:=27276288000) (b:=27297177600) (c:=27310448640) (u:=870127) (v:=552099) (w:=1422226) b640_832 b832_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 27310448640+587373 ≤ Nat.count Nat.Prime 27324579840 :=
  join_positive_delta (a:=27310448640) (b:=27317575680) (c:=27324579840) (u:=296573) (v:=290800) (w:=587373) b960_1024 b1024_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 27324579840+596219 ≤ Nat.count Nat.Prime 27338912295 :=
  join_positive_delta (a:=27324579840) (b:=27331829760) (c:=27338912295) (u:=301549) (v:=294670) (w:=596219) b1088_1152 b1152_1216 (by decide)
theorem b960_1216 : Nat.count Nat.Prime 27310448640+1183592 ≤ Nat.count Nat.Prime 27338912295 :=
  join_positive_delta (a:=27310448640) (b:=27324579840) (c:=27338912295) (u:=587373) (v:=596219) (w:=1183592) b960_1088 b1088_1216 (by decide)
theorem b640_1216 : Nat.count Nat.Prime 27276288000+2605818 ≤ Nat.count Nat.Prime 27338912295 :=
  join_positive_delta (a:=27276288000) (b:=27310448640) (c:=27338912295) (u:=1422226) (v:=1183592) (w:=2605818) b640_960 b960_1216 (by decide)
theorem b0_1216 : Nat.count Nat.Prime 27206737920+5501107 ≤ Nat.count Nat.Prime 27338912295 :=
  join_positive_delta (a:=27206737920) (b:=27276288000) (c:=27338912295) (u:=2895289) (v:=2605818) (w:=5501107) b0_640 b640_1216 (by decide)
theorem b1216_1344 : Nat.count Nat.Prime 27338912295+584809 ≤ Nat.count Nat.Prime 27352970943 :=
  join_positive_delta (a:=27338912295) (b:=27345960960) (c:=27352970943) (u:=293181) (v:=291628) (w:=584809) b1216_1280 b1280_1344 (by decide)
theorem b1216_1408 : Nat.count Nat.Prime 27338912295+860767 ≤ Nat.count Nat.Prime 27359600640 :=
  join_positive_delta (a:=27338912295) (b:=27352970943) (c:=27359600640) (u:=584809) (v:=275958) (w:=860767) b1216_1344 b1344_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 27359600640+572112 ≤ Nat.count Nat.Prime 27373363200 :=
  join_positive_delta (a:=27359600640) (b:=27366295124) (c:=27373363200) (u:=278045) (v:=294067) (w:=572112) b1408_1472 b1472_1536 (by decide)
theorem b1216_1536 : Nat.count Nat.Prime 27338912295+1432879 ≤ Nat.count Nat.Prime 27373363200 :=
  join_positive_delta (a:=27338912295) (b:=27359600640) (c:=27373363200) (u:=860767) (v:=572112) (w:=1432879) b1216_1408 b1408_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 27373363200+578224 ≤ Nat.count Nat.Prime 27387248640 :=
  join_positive_delta (a:=27373363200) (b:=27380244480) (c:=27387248640) (u:=286114) (v:=292110) (w:=578224) b1536_1600 b1600_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 27387248640+582843 ≤ Nat.count Nat.Prime 27401256960 :=
  join_positive_delta (a:=27387248640) (b:=27394333209) (c:=27401256960) (u:=294936) (v:=287907) (w:=582843) b1664_1728 b1728_1792 (by decide)
theorem b1536_1792 : Nat.count Nat.Prime 27373363200+1161067 ≤ Nat.count Nat.Prime 27401256960 :=
  join_positive_delta (a:=27373363200) (b:=27387248640) (c:=27401256960) (u:=578224) (v:=582843) (w:=1161067) b1536_1664 b1664_1792 (by decide)
theorem b1216_1792 : Nat.count Nat.Prime 27338912295+2593946 ≤ Nat.count Nat.Prime 27401256960 :=
  join_positive_delta (a:=27338912295) (b:=27373363200) (c:=27401256960) (u:=1432879) (v:=1161067) (w:=2593946) b1216_1536 b1536_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 27401256960+588309 ≤ Nat.count Nat.Prime 27415388160 :=
  join_positive_delta (a:=27401256960) (b:=27408015360) (c:=27415388160) (u:=281431) (v:=306878) (w:=588309) b1792_1856 b1856_1920 (by decide)
theorem b1792_1984 : Nat.count Nat.Prime 27401256960+869204 ≤ Nat.count Nat.Prime 27422146560 :=
  join_positive_delta (a:=27401256960) (b:=27415388160) (c:=27422146560) (u:=588309) (v:=280895) (w:=869204) b1792_1920 b1920_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 27422146560+583286 ≤ Nat.count Nat.Prime 27436154880 :=
  join_positive_delta (a:=27422146560) (b:=27429150720) (c:=27436154880) (u:=291113) (v:=292173) (w:=583286) b1984_2048 b2048_2112 (by decide)
theorem b1792_2112 : Nat.count Nat.Prime 27401256960+1452490 ≤ Nat.count Nat.Prime 27436154880 :=
  join_positive_delta (a:=27401256960) (b:=27422146560) (c:=27436154880) (u:=869204) (v:=583286) (w:=1452490) b1792_1984 b1984_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 27436154880+567590 ≤ Nat.count Nat.Prime 27449794560 :=
  join_positive_delta (a:=27436154880) (b:=27442913280) (c:=27449794560) (u:=280833) (v:=286757) (w:=567590) b2112_2176 b2176_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 27449794560+583326 ≤ Nat.count Nat.Prime 27463802880 :=
  join_positive_delta (a:=27449794560) (b:=27456798720) (c:=27463802880) (u:=291882) (v:=291444) (w:=583326) b2240_2304 b2304_2368 (by decide)
theorem b2112_2368 : Nat.count Nat.Prime 27436154880+1150916 ≤ Nat.count Nat.Prime 27463802880 :=
  join_positive_delta (a:=27436154880) (b:=27449794560) (c:=27463802880) (u:=567590) (v:=583326) (w:=1150916) b2112_2240 b2240_2368 (by decide)
theorem b1792_2368 : Nat.count Nat.Prime 27401256960+2603406 ≤ Nat.count Nat.Prime 27463802880 :=
  join_positive_delta (a:=27401256960) (b:=27436154880) (c:=27463802880) (u:=1452490) (v:=1150916) (w:=2603406) b1792_2112 b2112_2368 (by decide)
theorem b1216_2368 : Nat.count Nat.Prime 27338912295+5197352 ≤ Nat.count Nat.Prime 27463802880 :=
  join_positive_delta (a:=27338912295) (b:=27401256960) (c:=27463802880) (u:=2593946) (v:=2603406) (w:=5197352) b1216_1792 b1792_2368 (by decide)
theorem b0_2368 : Nat.count Nat.Prime 27206737920+10698459 ≤ Nat.count Nat.Prime 27463802880 :=
  join_positive_delta (a:=27206737920) (b:=27338912295) (c:=27463802880) (u:=5501107) (v:=5197352) (w:=10698459) b0_1216 b1216_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 27463802880+587631 ≤ Nat.count Nat.Prime 27477934080 :=
  join_positive_delta (a:=27463802880) (b:=27470929920) (c:=27477934080) (u:=296455) (v:=291176) (w:=587631) b2368_2432 b2432_2496 (by decide)
theorem b2368_2560 : Nat.count Nat.Prime 27463802880+878810 ≤ Nat.count Nat.Prime 27484938240 :=
  join_positive_delta (a:=27463802880) (b:=27477934080) (c:=27484938240) (u:=587631) (v:=291179) (w:=878810) b2368_2496 b2496_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 27484938240+577557 ≤ Nat.count Nat.Prime 27498823680 :=
  join_positive_delta (a:=27484938240) (b:=27491696640) (c:=27498823680) (u:=281088) (v:=296469) (w:=577557) b2560_2624 b2624_2688 (by decide)
theorem b2368_2688 : Nat.count Nat.Prime 27463802880+1456367 ≤ Nat.count Nat.Prime 27498823680 :=
  join_positive_delta (a:=27463802880) (b:=27484938240) (c:=27498823680) (u:=878810) (v:=577557) (w:=1456367) b2368_2560 b2560_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 27498823680+572712 ≤ Nat.count Nat.Prime 27512586240 :=
  join_positive_delta (a:=27498823680) (b:=27505827840) (c:=27512586240) (u:=291481) (v:=281231) (w:=572712) b2688_2752 b2752_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 27512586240+567308 ≤ Nat.count Nat.Prime 27526225920 :=
  join_positive_delta (a:=27512586240) (b:=27519476910) (c:=27526225920) (u:=286681) (v:=280627) (w:=567308) b2816_2880 b2880_2944 (by decide)
theorem b2688_2944 : Nat.count Nat.Prime 27498823680+1140020 ≤ Nat.count Nat.Prime 27526225920 :=
  join_positive_delta (a:=27498823680) (b:=27512586240) (c:=27526225920) (u:=572712) (v:=567308) (w:=1140020) b2688_2816 b2816_2944 (by decide)
theorem b2368_2944 : Nat.count Nat.Prime 27463802880+2596387 ≤ Nat.count Nat.Prime 27526225920 :=
  join_positive_delta (a:=27463802880) (b:=27498823680) (c:=27526225920) (u:=1456367) (v:=1140020) (w:=2596387) b2368_2688 b2688_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 27526225920+583279 ≤ Nat.count Nat.Prime 27540234240 :=
  join_positive_delta (a:=27526225920) (b:=27533230080) (c:=27540234240) (u:=291172) (v:=292107) (w:=583279) b2944_3008 b3008_3072 (by decide)
theorem b2944_3136 : Nat.count Nat.Prime 27526225920+870085 ≤ Nat.count Nat.Prime 27547115520 :=
  join_positive_delta (a:=27526225920) (b:=27540234240) (c:=27547115520) (u:=583279) (v:=286806) (w:=870085) b2944_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 27547115520+582219 ≤ Nat.count Nat.Prime 27561123840 :=
  join_positive_delta (a:=27547115520) (b:=27553996800) (c:=27561123840) (u:=285942) (v:=296277) (w:=582219) b3136_3200 b3200_3264 (by decide)
theorem b2944_3264 : Nat.count Nat.Prime 27526225920+1452304 ≤ Nat.count Nat.Prime 27561123840 :=
  join_positive_delta (a:=27526225920) (b:=27547115520) (c:=27561123840) (u:=870085) (v:=582219) (w:=1452304) b2944_3136 b3136_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 27561123840+598388 ≤ Nat.count Nat.Prime 27575500800 :=
  join_positive_delta (a:=27561123840) (b:=27568250880) (c:=27575500800) (u:=296718) (v:=301670) (w:=598388) b3264_3328 b3328_3392 (by decide)
theorem b3392_3520 : Nat.count Nat.Prime 27575500800+606538 ≤ Nat.count Nat.Prime 27590088537 :=
  join_positive_delta (a:=27575500800) (b:=27582627840) (c:=27590088537) (u:=296442) (v:=310096) (w:=606538) b3392_3456 b3456_3520 (by decide)
theorem b3264_3520 : Nat.count Nat.Prime 27561123840+1204926 ≤ Nat.count Nat.Prime 27590088537 :=
  join_positive_delta (a:=27561123840) (b:=27575500800) (c:=27590088537) (u:=598388) (v:=606538) (w:=1204926) b3264_3392 b3392_3520 (by decide)
theorem b2944_3520 : Nat.count Nat.Prime 27526225920+2657230 ≤ Nat.count Nat.Prime 27590088537 :=
  join_positive_delta (a:=27526225920) (b:=27561123840) (c:=27590088537) (u:=1452304) (v:=1204926) (w:=2657230) b2944_3264 b3264_3520 (by decide)
theorem b2368_3520 : Nat.count Nat.Prime 27463802880+5253617 ≤ Nat.count Nat.Prime 27590088537 :=
  join_positive_delta (a:=27463802880) (b:=27526225920) (c:=27590088537) (u:=2596387) (v:=2657230) (w:=5253617) b2368_2944 b2944_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 27590088537+548426 ≤ Nat.count Nat.Prime 27603271680 :=
  join_positive_delta (a:=27590088537) (b:=27596636522) (c:=27603271680) (u:=272456) (v:=275970) (w:=548426) b3520_3584 b3584_3648 (by decide)
theorem b3520_3712 : Nat.count Nat.Prime 27590088537+844838 ≤ Nat.count Nat.Prime 27610398720 :=
  join_positive_delta (a:=27590088537) (b:=27603271680) (c:=27610398720) (u:=548426) (v:=296412) (w:=844838) b3520_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 27610398720+577119 ≤ Nat.count Nat.Prime 27624284160 :=
  join_positive_delta (a:=27610398720) (b:=27617280000) (c:=27624284160) (u:=286064) (v:=291055) (w:=577119) b3712_3776 b3776_3840 (by decide)
theorem b3520_3840 : Nat.count Nat.Prime 27590088537+1421957 ≤ Nat.count Nat.Prime 27624284160 :=
  join_positive_delta (a:=27590088537) (b:=27610398720) (c:=27624284160) (u:=844838) (v:=577119) (w:=1421957) b3520_3712 b3712_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 27624284160+578298 ≤ Nat.count Nat.Prime 27638169600 :=
  join_positive_delta (a:=27624284160) (b:=27631165440) (c:=27638169600) (u:=286498) (v:=291800) (w:=578298) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 27638169600+572553 ≤ Nat.count Nat.Prime 27651932160 :=
  join_positive_delta (a:=27638169600) (b:=27645050880) (c:=27651932160) (u:=286149) (v:=286404) (w:=572553) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 27624284160+1150851 ≤ Nat.count Nat.Prime 27651932160 :=
  join_positive_delta (a:=27624284160) (b:=27638169600) (c:=27651932160) (u:=578298) (v:=572553) (w:=1150851) b3840_3968 b3968_4096 (by decide)
theorem b3520_4096 : Nat.count Nat.Prime 27590088537+2572808 ≤ Nat.count Nat.Prime 27651932160 :=
  join_positive_delta (a:=27590088537) (b:=27624284160) (c:=27651932160) (u:=1421957) (v:=1150851) (w:=2572808) b3520_3840 b3840_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 27651932160+587695 ≤ Nat.count Nat.Prime 27666063360 :=
  join_positive_delta (a:=27651932160) (b:=27659304960) (c:=27666063360) (u:=306204) (v:=281491) (w:=587695) b4096_4160 b4160_4224 (by decide)
theorem b4096_4288 : Nat.count Nat.Prime 27651932160+873397 ≤ Nat.count Nat.Prime 27672944640 :=
  join_positive_delta (a:=27651932160) (b:=27666063360) (c:=27672944640) (u:=587695) (v:=285702) (w:=873397) b4096_4224 b4224_4288 (by decide)
theorem b4288_4416 : Nat.count Nat.Prime 27672944640+567537 ≤ Nat.count Nat.Prime 27686584320 :=
  join_positive_delta (a:=27672944640) (b:=27679703040) (c:=27686584320) (u:=281244) (v:=286293) (w:=567537) b4288_4352 b4352_4416 (by decide)
theorem b4096_4416 : Nat.count Nat.Prime 27651932160+1440934 ≤ Nat.count Nat.Prime 27686584320 :=
  join_positive_delta (a:=27651932160) (b:=27672944640) (c:=27686584320) (u:=873397) (v:=567537) (w:=1440934) b4096_4288 b4288_4416 (by decide)
theorem b4416_4544 : Nat.count Nat.Prime 27686584320+602861 ≤ Nat.count Nat.Prime 27701084160 :=
  join_positive_delta (a:=27686584320) (b:=27693850027) (c:=27701084160) (u:=302211) (v:=300650) (w:=602861) b4416_4480 b4480_4544 (by decide)
theorem b4544_4627 : Nat.count Nat.Prime 27701084160+372922 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27701084160) (b:=27707965440) (c:=27710054400) (u:=285987) (v:=86935) (w:=372922) b4544_4608 b4608_4627 (by decide)
theorem b4416_4627 : Nat.count Nat.Prime 27686584320+975783 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27686584320) (b:=27701084160) (c:=27710054400) (u:=602861) (v:=372922) (w:=975783) b4416_4544 b4544_4627 (by decide)
theorem b4096_4627 : Nat.count Nat.Prime 27651932160+2416717 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27651932160) (b:=27686584320) (c:=27710054400) (u:=1440934) (v:=975783) (w:=2416717) b4096_4416 b4416_4627 (by decide)
theorem b3520_4627 : Nat.count Nat.Prime 27590088537+4989525 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27590088537) (b:=27651932160) (c:=27710054400) (u:=2572808) (v:=2416717) (w:=4989525) b3520_4096 b4096_4627 (by decide)
theorem b2368_4627 : Nat.count Nat.Prime 27463802880+10243142 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27463802880) (b:=27590088537) (c:=27710054400) (u:=5253617) (v:=4989525) (w:=10243142) b2368_3520 b3520_4627 (by decide)
theorem b0_4627 : Nat.count Nat.Prime 27206737920+20941601 ≤ Nat.count Nat.Prime 27710054400 :=
  join_positive_delta (a:=27206737920) (b:=27463802880) (c:=27710054400) (u:=10698459) (v:=10243142) (w:=20941601) b0_2368 b2368_4627 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27206737920=1183991532 := h0
theorem c4627 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27710054400=1204933133 := h1
theorem c2368 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27463802880=1194689991 :=
  positive_midpoint (a:=27206737920) (b:=27463802880) (c:=27710054400) (lo:=1183991532) (mid:=1194689991) (hi:=1204933133) (u:=10698459) (v:=10243142) b0_2368 b2368_4627 (c0 h0 h1) (c4627 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27338912295=1189492639 :=
  positive_midpoint (a:=27206737920) (b:=27338912295) (c:=27463802880) (lo:=1183991532) (mid:=1189492639) (hi:=1194689991) (u:=5501107) (v:=5197352) b0_1216 b1216_2368 (c0 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27276288000=1186886821 :=
  positive_midpoint (a:=27206737920) (b:=27276288000) (c:=27338912295) (lo:=1183991532) (mid:=1186886821) (hi:=1189492639) (u:=2895289) (v:=2605818) b0_640 b640_1216 (c0 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27241758720=1185449567 :=
  positive_midpoint (a:=27206737920) (b:=27241758720) (c:=27276288000) (lo:=1183991532) (mid:=1185449567) (hi:=1186886821) (u:=1458035) (v:=1437254) b0_320 b320_640 (c0 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27227996160=1184876457 :=
  positive_midpoint (a:=27206737920) (b:=27227996160) (c:=27241758720) (lo:=1183991532) (mid:=1184876457) (hi:=1185449567) (u:=884925) (v:=573110) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27220992000=1184584515 :=
  positive_midpoint (a:=27206737920) (b:=27220992000) (c:=27227996160) (lo:=1183991532) (mid:=1184584515) (hi:=1184876457) (u:=592983) (v:=291942) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27213864960=1184288334 :=
  positive_midpoint (a:=27206737920) (b:=27213864960) (c:=27220992000) (lo:=1183991532) (mid:=1184288334) (hi:=1184584515) (u:=296802) (v:=296181) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27234631680=1185152915 :=
  positive_midpoint (a:=27227996160) (b:=27234631680) (c:=27241758720) (lo:=1184876457) (mid:=1185152915) (hi:=1185449567) (u:=276458) (v:=296652) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27262033920=1186293680 :=
  positive_midpoint (a:=27241758720) (b:=27262033920) (c:=27276288000) (lo:=1185449567) (mid:=1186293680) (hi:=1186886821) (u:=844113) (v:=593141) b320_512 b512_640 (c320 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27255308653=1186014108 :=
  positive_midpoint (a:=27241758720) (b:=27255308653) (c:=27262033920) (lo:=1185449567) (mid:=1186014108) (hi:=1186293680) (u:=564541) (v:=279572) b320_448 b448_512 (c320 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27248517120=1185731021 :=
  positive_midpoint (a:=27241758720) (b:=27248517120) (c:=27255308653) (lo:=1185449567) (mid:=1185731021) (hi:=1186014108) (u:=281454) (v:=283087) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27269281428=1186594912 :=
  positive_midpoint (a:=27262033920) (b:=27269281428) (c:=27276288000) (lo:=1186293680) (mid:=1186594912) (hi:=1186886821) (u:=301232) (v:=291909) b512_576 b576_640 (c512 h0 h1) (c640 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27310448640=1188309047 :=
  positive_midpoint (a:=27276288000) (b:=27310448640) (c:=27338912295) (lo:=1186886821) (mid:=1188309047) (hi:=1189492639) (u:=1422226) (v:=1183592) b640_960 b960_1216 (c640 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27297177600=1187756948 :=
  positive_midpoint (a:=27276288000) (b:=27297177600) (c:=27310448640) (lo:=1186886821) (mid:=1187756948) (hi:=1188309047) (u:=870127) (v:=552099) b640_832 b832_960 (c640 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27290173440=1187465137 :=
  positive_midpoint (a:=27276288000) (b:=27290173440) (c:=27297177600) (lo:=1186886821) (mid:=1187465137) (hi:=1187756948) (u:=578316) (v:=291811) b640_768 b768_832 (c640 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27283566290=1187190066 :=
  positive_midpoint (a:=27276288000) (b:=27283566290) (c:=27290173440) (lo:=1186886821) (mid:=1187190066) (hi:=1187465137) (u:=303245) (v:=275071) b640_704 b704_768 (c640 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27304058880=1188043053 :=
  positive_midpoint (a:=27297177600) (b:=27304058880) (c:=27310448640) (lo:=1187756948) (mid:=1188043053) (hi:=1188309047) (u:=286105) (v:=265994) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27324579840=1188896420 :=
  positive_midpoint (a:=27310448640) (b:=27324579840) (c:=27338912295) (lo:=1188309047) (mid:=1188896420) (hi:=1189492639) (u:=587373) (v:=596219) b960_1088 b1088_1216 (c960 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27317575680=1188605620 :=
  positive_midpoint (a:=27310448640) (b:=27317575680) (c:=27324579840) (lo:=1188309047) (mid:=1188605620) (hi:=1188896420) (u:=296573) (v:=290800) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27331829760=1189197969 :=
  positive_midpoint (a:=27324579840) (b:=27331829760) (c:=27338912295) (lo:=1188896420) (mid:=1189197969) (hi:=1189492639) (u:=301549) (v:=294670) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27401256960=1192086585 :=
  positive_midpoint (a:=27338912295) (b:=27401256960) (c:=27463802880) (lo:=1189492639) (mid:=1192086585) (hi:=1194689991) (u:=2593946) (v:=2603406) b1216_1792 b1792_2368 (c1216 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27373363200=1190925518 :=
  positive_midpoint (a:=27338912295) (b:=27373363200) (c:=27401256960) (lo:=1189492639) (mid:=1190925518) (hi:=1192086585) (u:=1432879) (v:=1161067) b1216_1536 b1536_1792 (c1216 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27359600640=1190353406 :=
  positive_midpoint (a:=27338912295) (b:=27359600640) (c:=27373363200) (lo:=1189492639) (mid:=1190353406) (hi:=1190925518) (u:=860767) (v:=572112) b1216_1408 b1408_1536 (c1216 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27352970943=1190077448 :=
  positive_midpoint (a:=27338912295) (b:=27352970943) (c:=27359600640) (lo:=1189492639) (mid:=1190077448) (hi:=1190353406) (u:=584809) (v:=275958) b1216_1344 b1344_1408 (c1216 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27345960960=1189785820 :=
  positive_midpoint (a:=27338912295) (b:=27345960960) (c:=27352970943) (lo:=1189492639) (mid:=1189785820) (hi:=1190077448) (u:=293181) (v:=291628) b1216_1280 b1280_1344 (c1216 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27366295124=1190631451 :=
  positive_midpoint (a:=27359600640) (b:=27366295124) (c:=27373363200) (lo:=1190353406) (mid:=1190631451) (hi:=1190925518) (u:=278045) (v:=294067) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27387248640=1191503742 :=
  positive_midpoint (a:=27373363200) (b:=27387248640) (c:=27401256960) (lo:=1190925518) (mid:=1191503742) (hi:=1192086585) (u:=578224) (v:=582843) b1536_1664 b1664_1792 (c1536 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27380244480=1191211632 :=
  positive_midpoint (a:=27373363200) (b:=27380244480) (c:=27387248640) (lo:=1190925518) (mid:=1191211632) (hi:=1191503742) (u:=286114) (v:=292110) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27394333209=1191798678 :=
  positive_midpoint (a:=27387248640) (b:=27394333209) (c:=27401256960) (lo:=1191503742) (mid:=1191798678) (hi:=1192086585) (u:=294936) (v:=287907) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27436154880=1193539075 :=
  positive_midpoint (a:=27401256960) (b:=27436154880) (c:=27463802880) (lo:=1192086585) (mid:=1193539075) (hi:=1194689991) (u:=1452490) (v:=1150916) b1792_2112 b2112_2368 (c1792 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27422146560=1192955789 :=
  positive_midpoint (a:=27401256960) (b:=27422146560) (c:=27436154880) (lo:=1192086585) (mid:=1192955789) (hi:=1193539075) (u:=869204) (v:=583286) b1792_1984 b1984_2112 (c1792 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27415388160=1192674894 :=
  positive_midpoint (a:=27401256960) (b:=27415388160) (c:=27422146560) (lo:=1192086585) (mid:=1192674894) (hi:=1192955789) (u:=588309) (v:=280895) b1792_1920 b1920_1984 (c1792 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27408015360=1192368016 :=
  positive_midpoint (a:=27401256960) (b:=27408015360) (c:=27415388160) (lo:=1192086585) (mid:=1192368016) (hi:=1192674894) (u:=281431) (v:=306878) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27429150720=1193246902 :=
  positive_midpoint (a:=27422146560) (b:=27429150720) (c:=27436154880) (lo:=1192955789) (mid:=1193246902) (hi:=1193539075) (u:=291113) (v:=292173) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27449794560=1194106665 :=
  positive_midpoint (a:=27436154880) (b:=27449794560) (c:=27463802880) (lo:=1193539075) (mid:=1194106665) (hi:=1194689991) (u:=567590) (v:=583326) b2112_2240 b2240_2368 (c2112 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27442913280=1193819908 :=
  positive_midpoint (a:=27436154880) (b:=27442913280) (c:=27449794560) (lo:=1193539075) (mid:=1193819908) (hi:=1194106665) (u:=280833) (v:=286757) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27456798720=1194398547 :=
  positive_midpoint (a:=27449794560) (b:=27456798720) (c:=27463802880) (lo:=1194106665) (mid:=1194398547) (hi:=1194689991) (u:=291882) (v:=291444) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27590088537=1199943608 :=
  positive_midpoint (a:=27463802880) (b:=27590088537) (c:=27710054400) (lo:=1194689991) (mid:=1199943608) (hi:=1204933133) (u:=5253617) (v:=4989525) b2368_3520 b3520_4627 (c2368 h0 h1) (c4627 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27526225920=1197286378 :=
  positive_midpoint (a:=27463802880) (b:=27526225920) (c:=27590088537) (lo:=1194689991) (mid:=1197286378) (hi:=1199943608) (u:=2596387) (v:=2657230) b2368_2944 b2944_3520 (c2368 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27498823680=1196146358 :=
  positive_midpoint (a:=27463802880) (b:=27498823680) (c:=27526225920) (lo:=1194689991) (mid:=1196146358) (hi:=1197286378) (u:=1456367) (v:=1140020) b2368_2688 b2688_2944 (c2368 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27484938240=1195568801 :=
  positive_midpoint (a:=27463802880) (b:=27484938240) (c:=27498823680) (lo:=1194689991) (mid:=1195568801) (hi:=1196146358) (u:=878810) (v:=577557) b2368_2560 b2560_2688 (c2368 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27477934080=1195277622 :=
  positive_midpoint (a:=27463802880) (b:=27477934080) (c:=27484938240) (lo:=1194689991) (mid:=1195277622) (hi:=1195568801) (u:=587631) (v:=291179) b2368_2496 b2496_2560 (c2368 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27470929920=1194986446 :=
  positive_midpoint (a:=27463802880) (b:=27470929920) (c:=27477934080) (lo:=1194689991) (mid:=1194986446) (hi:=1195277622) (u:=296455) (v:=291176) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27491696640=1195849889 :=
  positive_midpoint (a:=27484938240) (b:=27491696640) (c:=27498823680) (lo:=1195568801) (mid:=1195849889) (hi:=1196146358) (u:=281088) (v:=296469) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27512586240=1196719070 :=
  positive_midpoint (a:=27498823680) (b:=27512586240) (c:=27526225920) (lo:=1196146358) (mid:=1196719070) (hi:=1197286378) (u:=572712) (v:=567308) b2688_2816 b2816_2944 (c2688 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27505827840=1196437839 :=
  positive_midpoint (a:=27498823680) (b:=27505827840) (c:=27512586240) (lo:=1196146358) (mid:=1196437839) (hi:=1196719070) (u:=291481) (v:=281231) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27519476910=1197005751 :=
  positive_midpoint (a:=27512586240) (b:=27519476910) (c:=27526225920) (lo:=1196719070) (mid:=1197005751) (hi:=1197286378) (u:=286681) (v:=280627) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27561123840=1198738682 :=
  positive_midpoint (a:=27526225920) (b:=27561123840) (c:=27590088537) (lo:=1197286378) (mid:=1198738682) (hi:=1199943608) (u:=1452304) (v:=1204926) b2944_3264 b3264_3520 (c2944 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27547115520=1198156463 :=
  positive_midpoint (a:=27526225920) (b:=27547115520) (c:=27561123840) (lo:=1197286378) (mid:=1198156463) (hi:=1198738682) (u:=870085) (v:=582219) b2944_3136 b3136_3264 (c2944 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27540234240=1197869657 :=
  positive_midpoint (a:=27526225920) (b:=27540234240) (c:=27547115520) (lo:=1197286378) (mid:=1197869657) (hi:=1198156463) (u:=583279) (v:=286806) b2944_3072 b3072_3136 (c2944 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27533230080=1197577550 :=
  positive_midpoint (a:=27526225920) (b:=27533230080) (c:=27540234240) (lo:=1197286378) (mid:=1197577550) (hi:=1197869657) (u:=291172) (v:=292107) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27553996800=1198442405 :=
  positive_midpoint (a:=27547115520) (b:=27553996800) (c:=27561123840) (lo:=1198156463) (mid:=1198442405) (hi:=1198738682) (u:=285942) (v:=296277) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27575500800=1199337070 :=
  positive_midpoint (a:=27561123840) (b:=27575500800) (c:=27590088537) (lo:=1198738682) (mid:=1199337070) (hi:=1199943608) (u:=598388) (v:=606538) b3264_3392 b3392_3520 (c3264 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27568250880=1199035400 :=
  positive_midpoint (a:=27561123840) (b:=27568250880) (c:=27575500800) (lo:=1198738682) (mid:=1199035400) (hi:=1199337070) (u:=296718) (v:=301670) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27582627840=1199633512 :=
  positive_midpoint (a:=27575500800) (b:=27582627840) (c:=27590088537) (lo:=1199337070) (mid:=1199633512) (hi:=1199943608) (u:=296442) (v:=310096) b3392_3456 b3456_3520 (c3392 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27651932160=1202516416 :=
  positive_midpoint (a:=27590088537) (b:=27651932160) (c:=27710054400) (lo:=1199943608) (mid:=1202516416) (hi:=1204933133) (u:=2572808) (v:=2416717) b3520_4096 b4096_4627 (c3520 h0 h1) (c4627 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27624284160=1201365565 :=
  positive_midpoint (a:=27590088537) (b:=27624284160) (c:=27651932160) (lo:=1199943608) (mid:=1201365565) (hi:=1202516416) (u:=1421957) (v:=1150851) b3520_3840 b3840_4096 (c3520 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27610398720=1200788446 :=
  positive_midpoint (a:=27590088537) (b:=27610398720) (c:=27624284160) (lo:=1199943608) (mid:=1200788446) (hi:=1201365565) (u:=844838) (v:=577119) b3520_3712 b3712_3840 (c3520 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27603271680=1200492034 :=
  positive_midpoint (a:=27590088537) (b:=27603271680) (c:=27610398720) (lo:=1199943608) (mid:=1200492034) (hi:=1200788446) (u:=548426) (v:=296412) b3520_3648 b3648_3712 (c3520 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27596636522=1200216064 :=
  positive_midpoint (a:=27590088537) (b:=27596636522) (c:=27603271680) (lo:=1199943608) (mid:=1200216064) (hi:=1200492034) (u:=272456) (v:=275970) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27617280000=1201074510 :=
  positive_midpoint (a:=27610398720) (b:=27617280000) (c:=27624284160) (lo:=1200788446) (mid:=1201074510) (hi:=1201365565) (u:=286064) (v:=291055) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27638169600=1201943863 :=
  positive_midpoint (a:=27624284160) (b:=27638169600) (c:=27651932160) (lo:=1201365565) (mid:=1201943863) (hi:=1202516416) (u:=578298) (v:=572553) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27631165440=1201652063 :=
  positive_midpoint (a:=27624284160) (b:=27631165440) (c:=27638169600) (lo:=1201365565) (mid:=1201652063) (hi:=1201943863) (u:=286498) (v:=291800) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27645050880=1202230012 :=
  positive_midpoint (a:=27638169600) (b:=27645050880) (c:=27651932160) (lo:=1201943863) (mid:=1202230012) (hi:=1202516416) (u:=286149) (v:=286404) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4416 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27686584320=1203957350 :=
  positive_midpoint (a:=27651932160) (b:=27686584320) (c:=27710054400) (lo:=1202516416) (mid:=1203957350) (hi:=1204933133) (u:=1440934) (v:=975783) b4096_4416 b4416_4627 (c4096 h0 h1) (c4627 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27672944640=1203389813 :=
  positive_midpoint (a:=27651932160) (b:=27672944640) (c:=27686584320) (lo:=1202516416) (mid:=1203389813) (hi:=1203957350) (u:=873397) (v:=567537) b4096_4288 b4288_4416 (c4096 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27666063360=1203104111 :=
  positive_midpoint (a:=27651932160) (b:=27666063360) (c:=27672944640) (lo:=1202516416) (mid:=1203104111) (hi:=1203389813) (u:=587695) (v:=285702) b4096_4224 b4224_4288 (c4096 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27659304960=1202822620 :=
  positive_midpoint (a:=27651932160) (b:=27659304960) (c:=27666063360) (lo:=1202516416) (mid:=1202822620) (hi:=1203104111) (u:=306204) (v:=281491) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27679703040=1203671057 :=
  positive_midpoint (a:=27672944640) (b:=27679703040) (c:=27686584320) (lo:=1203389813) (mid:=1203671057) (hi:=1203957350) (u:=281244) (v:=286293) b4288_4352 b4352_4416 (c4288 h0 h1) (c4416 h0 h1) (by decide) (by decide)
theorem c4544 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27701084160=1204560211 :=
  positive_midpoint (a:=27686584320) (b:=27701084160) (c:=27710054400) (lo:=1203957350) (mid:=1204560211) (hi:=1204933133) (u:=602861) (v:=372922) b4416_4544 b4544_4627 (c4416 h0 h1) (c4627 h0 h1) (by decide) (by decide)
theorem c4480 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27693850027=1204259561 :=
  positive_midpoint (a:=27686584320) (b:=27693850027) (c:=27701084160) (lo:=1203957350) (mid:=1204259561) (hi:=1204560211) (u:=302211) (v:=300650) b4416_4480 b4480_4544 (c4416 h0 h1) (c4544 h0 h1) (by decide) (by decide)
theorem c4608 (h0 : Nat.count Nat.Prime 27206737920=1183991532) (h1 : Nat.count Nat.Prime 27710054400=1204933133) : Nat.count Nat.Prime 27707965440=1204846198 :=
  positive_midpoint (a:=27701084160) (b:=27707965440) (c:=27710054400) (lo:=1204560211) (mid:=1204846198) (hi:=1204933133) (u:=285987) (v:=86935) b4544_4608 b4608_4627 (c4544 h0 h1) (c4627 h0 h1) (by decide) (by decide)
end ConfirmedCensus27206737920To27710054400
