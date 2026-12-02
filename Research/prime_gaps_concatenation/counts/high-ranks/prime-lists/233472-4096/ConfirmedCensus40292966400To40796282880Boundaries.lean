module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Bounds0
import ConfirmedCensus40292966400To40796282880Bounds1
import ConfirmedCensus40292966400To40796282880Bounds10
import ConfirmedCensus40292966400To40796282880Bounds11
import ConfirmedCensus40292966400To40796282880Bounds12
import ConfirmedCensus40292966400To40796282880Bounds13
import ConfirmedCensus40292966400To40796282880Bounds14
import ConfirmedCensus40292966400To40796282880Bounds15
import ConfirmedCensus40292966400To40796282880Bounds16
import ConfirmedCensus40292966400To40796282880Bounds17
import ConfirmedCensus40292966400To40796282880Bounds18
import ConfirmedCensus40292966400To40796282880Bounds19
import ConfirmedCensus40292966400To40796282880Bounds2
import ConfirmedCensus40292966400To40796282880Bounds20
import ConfirmedCensus40292966400To40796282880Bounds21
import ConfirmedCensus40292966400To40796282880Bounds22
import ConfirmedCensus40292966400To40796282880Bounds23
import ConfirmedCensus40292966400To40796282880Bounds24
import ConfirmedCensus40292966400To40796282880Bounds25
import ConfirmedCensus40292966400To40796282880Bounds26
import ConfirmedCensus40292966400To40796282880Bounds27
import ConfirmedCensus40292966400To40796282880Bounds28
import ConfirmedCensus40292966400To40796282880Bounds29
import ConfirmedCensus40292966400To40796282880Bounds3
import ConfirmedCensus40292966400To40796282880Bounds30
import ConfirmedCensus40292966400To40796282880Bounds31
import ConfirmedCensus40292966400To40796282880Bounds32
import ConfirmedCensus40292966400To40796282880Bounds33
import ConfirmedCensus40292966400To40796282880Bounds34
import ConfirmedCensus40292966400To40796282880Bounds35
import ConfirmedCensus40292966400To40796282880Bounds36
import ConfirmedCensus40292966400To40796282880Bounds37
import ConfirmedCensus40292966400To40796282880Bounds38
import ConfirmedCensus40292966400To40796282880Bounds39
import ConfirmedCensus40292966400To40796282880Bounds4
import ConfirmedCensus40292966400To40796282880Bounds40
import ConfirmedCensus40292966400To40796282880Bounds41
import ConfirmedCensus40292966400To40796282880Bounds42
import ConfirmedCensus40292966400To40796282880Bounds43
import ConfirmedCensus40292966400To40796282880Bounds44
import ConfirmedCensus40292966400To40796282880Bounds45
import ConfirmedCensus40292966400To40796282880Bounds46
import ConfirmedCensus40292966400To40796282880Bounds47
import ConfirmedCensus40292966400To40796282880Bounds48
import ConfirmedCensus40292966400To40796282880Bounds49
import ConfirmedCensus40292966400To40796282880Bounds5
import ConfirmedCensus40292966400To40796282880Bounds50
import ConfirmedCensus40292966400To40796282880Bounds51
import ConfirmedCensus40292966400To40796282880Bounds52
import ConfirmedCensus40292966400To40796282880Bounds53
import ConfirmedCensus40292966400To40796282880Bounds54
import ConfirmedCensus40292966400To40796282880Bounds55
import ConfirmedCensus40292966400To40796282880Bounds56
import ConfirmedCensus40292966400To40796282880Bounds57
import ConfirmedCensus40292966400To40796282880Bounds58
import ConfirmedCensus40292966400To40796282880Bounds59
import ConfirmedCensus40292966400To40796282880Bounds6
import ConfirmedCensus40292966400To40796282880Bounds60
import ConfirmedCensus40292966400To40796282880Bounds61
import ConfirmedCensus40292966400To40796282880Bounds62
import ConfirmedCensus40292966400To40796282880Bounds63
import ConfirmedCensus40292966400To40796282880Bounds64
import ConfirmedCensus40292966400To40796282880Bounds65
import ConfirmedCensus40292966400To40796282880Bounds66
import ConfirmedCensus40292966400To40796282880Bounds67
import ConfirmedCensus40292966400To40796282880Bounds7
import ConfirmedCensus40292966400To40796282880Bounds8
import ConfirmedCensus40292966400To40796282880Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem b0_128 : Nat.count Nat.Prime 40292966400+598635 ≤ Nat.count Nat.Prime 40307589120 :=
  join_positive_delta (a:=40292966400) (b:=40300216320) (c:=40307589120) (u:=296867) (v:=301768) (w:=598635) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 40292966400+890239 ≤ Nat.count Nat.Prime 40314716160 :=
  join_positive_delta (a:=40292966400) (b:=40307589120) (c:=40314716160) (u:=598635) (v:=291604) (w:=890239) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 40314716160+608769 ≤ Nat.count Nat.Prime 40329573273 :=
  join_positive_delta (a:=40314716160) (b:=40322211840) (c:=40329573273) (u:=307079) (v:=301690) (w:=608769) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 40292966400+1499008 ≤ Nat.count Nat.Prime 40329573273 :=
  join_positive_delta (a:=40292966400) (b:=40314716160) (c:=40329573273) (u:=890239) (v:=608769) (w:=1499008) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 40329573273+603912 ≤ Nat.count Nat.Prime 40344330240 :=
  join_positive_delta (a:=40329573273) (b:=40336957440) (c:=40344330240) (u:=302229) (v:=301683) (w:=603912) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 40344330240+608928 ≤ Nat.count Nat.Prime 40359198720 :=
  join_positive_delta (a:=40344330240) (b:=40351825920) (c:=40359198720) (u:=306927) (v:=302001) (w:=608928) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 40329573273+1212840 ≤ Nat.count Nat.Prime 40359198720 :=
  join_positive_delta (a:=40329573273) (b:=40344330240) (c:=40359198720) (u:=603912) (v:=608928) (w:=1212840) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 40292966400+2711848 ≤ Nat.count Nat.Prime 40359198720 :=
  join_positive_delta (a:=40292966400) (b:=40329573273) (c:=40359198720) (u:=1499008) (v:=1212840) (w:=2711848) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 40359198720+593333 ≤ Nat.count Nat.Prime 40373698560 :=
  join_positive_delta (a:=40359198720) (b:=40366571520) (c:=40373698560) (u:=301380) (v:=291953) (w:=593333) b576_640 b640_704 (by decide)
theorem b704_832 : Nat.count Nat.Prime 40373698560+604186 ≤ Nat.count Nat.Prime 40388444160 :=
  join_positive_delta (a:=40373698560) (b:=40381317120) (c:=40388444160) (u:=312002) (v:=292184) (w:=604186) b704_768 b768_832 (by decide)
theorem b576_832 : Nat.count Nat.Prime 40359198720+1197519 ≤ Nat.count Nat.Prime 40388444160 :=
  join_positive_delta (a:=40359198720) (b:=40373698560) (c:=40388444160) (u:=593333) (v:=604186) (w:=1197519) b576_704 b704_832 (by decide)
theorem b832_960 : Nat.count Nat.Prime 40388444160+608705 ≤ Nat.count Nat.Prime 40403312640 :=
  join_positive_delta (a:=40388444160) (b:=40395939840) (c:=40403312640) (u:=306988) (v:=301717) (w:=608705) b832_896 b896_960 (by decide)
theorem b960_1088 : Nat.count Nat.Prime 40403312640+614415 ≤ Nat.count Nat.Prime 40418304000 :=
  join_positive_delta (a:=40403312640) (b:=40410931200) (c:=40418304000) (u:=312512) (v:=301903) (w:=614415) b960_1024 b1024_1088 (by decide)
theorem b832_1088 : Nat.count Nat.Prime 40388444160+1223120 ≤ Nat.count Nat.Prime 40418304000 :=
  join_positive_delta (a:=40388444160) (b:=40403312640) (c:=40418304000) (u:=608705) (v:=614415) (w:=1223120) b832_960 b960_1088 (by decide)
theorem b576_1088 : Nat.count Nat.Prime 40359198720+2420639 ≤ Nat.count Nat.Prime 40418304000 :=
  join_positive_delta (a:=40359198720) (b:=40388444160) (c:=40418304000) (u:=1197519) (v:=1223120) (w:=2420639) b576_832 b832_1088 (by decide)
theorem b0_1088 : Nat.count Nat.Prime 40292966400+5132487 ≤ Nat.count Nat.Prime 40418304000 :=
  join_positive_delta (a:=40292966400) (b:=40359198720) (c:=40418304000) (u:=2711848) (v:=2420639) (w:=5132487) b0_576 b576_1088 (by decide)
theorem b1088_1216 : Nat.count Nat.Prime 40418304000+598547 ≤ Nat.count Nat.Prime 40432926720 :=
  join_positive_delta (a:=40418304000) (b:=40425553920) (c:=40432926720) (u:=296705) (v:=301842) (w:=598547) b1088_1152 b1152_1216 (by decide)
theorem b1088_1280 : Nat.count Nat.Prime 40418304000+905620 ≤ Nat.count Nat.Prime 40440422400 :=
  join_positive_delta (a:=40418304000) (b:=40432926720) (c:=40440422400) (u:=598547) (v:=307073) (w:=905620) b1088_1216 b1216_1280 (by decide)
theorem b1280_1408 : Nat.count Nat.Prime 40440422400+608182 ≤ Nat.count Nat.Prime 40455290880 :=
  join_positive_delta (a:=40440422400) (b:=40447918080) (c:=40455290880) (u:=306559) (v:=301623) (w:=608182) b1280_1344 b1344_1408 (by decide)
theorem b1088_1408 : Nat.count Nat.Prime 40418304000+1513802 ≤ Nat.count Nat.Prime 40455290880 :=
  join_positive_delta (a:=40418304000) (b:=40440422400) (c:=40455290880) (u:=905620) (v:=608182) (w:=1513802) b1088_1280 b1280_1408 (by decide)
theorem b1408_1536 : Nat.count Nat.Prime 40455290880+628808 ≤ Nat.count Nat.Prime 40470650880 :=
  join_positive_delta (a:=40455290880) (b:=40462909440) (c:=40470650880) (u:=311839) (v:=316969) (w:=628808) b1408_1472 b1472_1536 (by decide)
theorem b1536_1664 : Nat.count Nat.Prime 40470650880+613530 ≤ Nat.count Nat.Prime 40485642240 :=
  join_positive_delta (a:=40470650880) (b:=40478023680) (c:=40485642240) (u:=301495) (v:=312035) (w:=613530) b1536_1600 b1600_1664 (by decide)
theorem b1408_1664 : Nat.count Nat.Prime 40455290880+1242338 ≤ Nat.count Nat.Prime 40485642240 :=
  join_positive_delta (a:=40455290880) (b:=40470650880) (c:=40485642240) (u:=628808) (v:=613530) (w:=1242338) b1408_1536 b1536_1664 (by decide)
theorem b1088_1664 : Nat.count Nat.Prime 40418304000+2756140 ≤ Nat.count Nat.Prime 40485642240 :=
  join_positive_delta (a:=40418304000) (b:=40455290880) (c:=40485642240) (u:=1513802) (v:=1242338) (w:=2756140) b1088_1408 b1408_1664 (by decide)
theorem b1664_1792 : Nat.count Nat.Prime 40485642240+591973 ≤ Nat.count Nat.Prime 40500095176 :=
  join_positive_delta (a:=40485642240) (b:=40493137920) (c:=40500095176) (u:=307169) (v:=284804) (w:=591973) b1664_1728 b1728_1792 (by decide)
theorem b1792_1920 : Nat.count Nat.Prime 40500095176+616956 ≤ Nat.count Nat.Prime 40515133440 :=
  join_positive_delta (a:=40500095176) (b:=40507514880) (c:=40515133440) (u:=304751) (v:=312205) (w:=616956) b1792_1856 b1856_1920 (by decide)
theorem b1664_1920 : Nat.count Nat.Prime 40485642240+1208929 ≤ Nat.count Nat.Prime 40515133440 :=
  join_positive_delta (a:=40485642240) (b:=40500095176) (c:=40515133440) (u:=591973) (v:=616956) (w:=1208929) b1664_1792 b1792_1920 (by decide)
theorem b1920_2048 : Nat.count Nat.Prime 40515133440+594384 ≤ Nat.count Nat.Prime 40529633280 :=
  join_positive_delta (a:=40515133440) (b:=40522137600) (c:=40529633280) (u:=287092) (v:=307292) (w:=594384) b1920_1984 b1984_2048 (by decide)
theorem b2048_2176 : Nat.count Nat.Prime 40529633280+605934 ≤ Nat.count Nat.Prime 40544430615 :=
  join_positive_delta (a:=40529633280) (b:=40536883200) (c:=40544430615) (u:=296826) (v:=309108) (w:=605934) b2048_2112 b2112_2176 (by decide)
theorem b1920_2176 : Nat.count Nat.Prime 40515133440+1200318 ≤ Nat.count Nat.Prime 40544430615 :=
  join_positive_delta (a:=40515133440) (b:=40529633280) (c:=40544430615) (u:=594384) (v:=605934) (w:=1200318) b1920_2048 b2048_2176 (by decide)
theorem b1664_2176 : Nat.count Nat.Prime 40485642240+2409247 ≤ Nat.count Nat.Prime 40544430615 :=
  join_positive_delta (a:=40485642240) (b:=40515133440) (c:=40544430615) (u:=1208929) (v:=1200318) (w:=2409247) b1664_1920 b1920_2176 (by decide)
theorem b1088_2176 : Nat.count Nat.Prime 40418304000+5165387 ≤ Nat.count Nat.Prime 40544430615 :=
  join_positive_delta (a:=40418304000) (b:=40485642240) (c:=40544430615) (u:=2756140) (v:=2409247) (w:=5165387) b1088_1664 b1664_2176 (by decide)
theorem b0_2176 : Nat.count Nat.Prime 40292966400+10297874 ≤ Nat.count Nat.Prime 40544430615 :=
  join_positive_delta (a:=40292966400) (b:=40418304000) (c:=40544430615) (u:=5132487) (v:=5165387) (w:=10297874) b0_1088 b1088_2176 (by decide)
theorem b2176_2304 : Nat.count Nat.Prime 40544430615+596751 ≤ Nat.count Nat.Prime 40559001600 :=
  join_positive_delta (a:=40544430615) (b:=40551628800) (c:=40559001600) (u:=295206) (v:=301545) (w:=596751) b2176_2240 b2240_2304 (by decide)
theorem b2176_2368 : Nat.count Nat.Prime 40544430615+898481 ≤ Nat.count Nat.Prime 40566374400 :=
  join_positive_delta (a:=40544430615) (b:=40559001600) (c:=40566374400) (u:=596751) (v:=301730) (w:=898481) b2176_2304 b2304_2368 (by decide)
theorem b2368_2496 : Nat.count Nat.Prime 40566374400+618308 ≤ Nat.count Nat.Prime 40581488640 :=
  join_positive_delta (a:=40566374400) (b:=40573747200) (c:=40581488640) (u:=301803) (v:=316505) (w:=618308) b2368_2432 b2432_2496 (by decide)
theorem b2176_2496 : Nat.count Nat.Prime 40544430615+1516789 ≤ Nat.count Nat.Prime 40581488640 :=
  join_positive_delta (a:=40544430615) (b:=40566374400) (c:=40581488640) (u:=898481) (v:=618308) (w:=1516789) b2176_2368 b2368_2496 (by decide)
theorem b2496_2624 : Nat.count Nat.Prime 40581488640+608767 ≤ Nat.count Nat.Prime 40596357120 :=
  join_positive_delta (a:=40581488640) (b:=40589107200) (c:=40596357120) (u:=311806) (v:=296961) (w:=608767) b2496_2560 b2560_2624 (by decide)
theorem b2624_2752 : Nat.count Nat.Prime 40596357120+603597 ≤ Nat.count Nat.Prime 40611102720 :=
  join_positive_delta (a:=40596357120) (b:=40603852800) (c:=40611102720) (u:=307050) (v:=296547) (w:=603597) b2624_2688 b2688_2752 (by decide)
theorem b2496_2752 : Nat.count Nat.Prime 40581488640+1212364 ≤ Nat.count Nat.Prime 40611102720 :=
  join_positive_delta (a:=40581488640) (b:=40596357120) (c:=40611102720) (u:=608767) (v:=603597) (w:=1212364) b2496_2624 b2624_2752 (by decide)
theorem b2176_2752 : Nat.count Nat.Prime 40544430615+2729153 ≤ Nat.count Nat.Prime 40611102720 :=
  join_positive_delta (a:=40544430615) (b:=40581488640) (c:=40611102720) (u:=1516789) (v:=1212364) (w:=2729153) b2176_2496 b2496_2752 (by decide)
theorem b2752_2880 : Nat.count Nat.Prime 40611102720+598149 ≤ Nat.count Nat.Prime 40625725440 :=
  join_positive_delta (a:=40611102720) (b:=40618475520) (c:=40625725440) (u:=301273) (v:=296876) (w:=598149) b2752_2816 b2816_2880 (by decide)
theorem b2880_3008 : Nat.count Nat.Prime 40625725440+613979 ≤ Nat.count Nat.Prime 40640716800 :=
  join_positive_delta (a:=40625725440) (b:=40633098240) (c:=40640716800) (u:=302012) (v:=311967) (w:=613979) b2880_2944 b2944_3008 (by decide)
theorem b2752_3008 : Nat.count Nat.Prime 40611102720+1212128 ≤ Nat.count Nat.Prime 40640716800 :=
  join_positive_delta (a:=40611102720) (b:=40625725440) (c:=40640716800) (u:=598149) (v:=613979) (w:=1212128) b2752_2880 b2880_3008 (by decide)
theorem b3008_3136 : Nat.count Nat.Prime 40640716800+608347 ≤ Nat.count Nat.Prime 40655585280 :=
  join_positive_delta (a:=40640716800) (b:=40648335360) (c:=40655585280) (u:=311289) (v:=297058) (w:=608347) b3008_3072 b3072_3136 (by decide)
theorem b3136_3264 : Nat.count Nat.Prime 40655585280+608601 ≤ Nat.count Nat.Prime 40670453760 :=
  join_positive_delta (a:=40655585280) (b:=40663203840) (c:=40670453760) (u:=311954) (v:=296647) (w:=608601) b3136_3200 b3200_3264 (by decide)
theorem b3008_3264 : Nat.count Nat.Prime 40640716800+1216948 ≤ Nat.count Nat.Prime 40670453760 :=
  join_positive_delta (a:=40640716800) (b:=40655585280) (c:=40670453760) (u:=608347) (v:=608601) (w:=1216948) b3008_3136 b3136_3264 (by decide)
theorem b2752_3264 : Nat.count Nat.Prime 40611102720+2429076 ≤ Nat.count Nat.Prime 40670453760 :=
  join_positive_delta (a:=40611102720) (b:=40640716800) (c:=40670453760) (u:=1212128) (v:=1216948) (w:=2429076) b2752_3008 b3008_3264 (by decide)
theorem b2176_3264 : Nat.count Nat.Prime 40544430615+5158229 ≤ Nat.count Nat.Prime 40670453760 :=
  join_positive_delta (a:=40544430615) (b:=40611102720) (c:=40670453760) (u:=2729153) (v:=2429076) (w:=5158229) b2176_2752 b2752_3264 (by decide)
theorem b3264_3392 : Nat.count Nat.Prime 40670453760+619025 ≤ Nat.count Nat.Prime 40685568000 :=
  join_positive_delta (a:=40670453760) (b:=40677949440) (c:=40685568000) (u:=306692) (v:=312333) (w:=619025) b3264_3328 b3328_3392 (by decide)
theorem b3264_3456 : Nat.count Nat.Prime 40670453760+915439 ≤ Nat.count Nat.Prime 40692817920 :=
  join_positive_delta (a:=40670453760) (b:=40685568000) (c:=40692817920) (u:=619025) (v:=296414) (w:=915439) b3264_3392 b3392_3456 (by decide)
theorem b3456_3584 : Nat.count Nat.Prime 40692817920+608472 ≤ Nat.count Nat.Prime 40707686400 :=
  join_positive_delta (a:=40692817920) (b:=40700190720) (c:=40707686400) (u:=301711) (v:=306761) (w:=608472) b3456_3520 b3520_3584 (by decide)
theorem b3264_3584 : Nat.count Nat.Prime 40670453760+1523911 ≤ Nat.count Nat.Prime 40707686400 :=
  join_positive_delta (a:=40670453760) (b:=40692817920) (c:=40707686400) (u:=915439) (v:=608472) (w:=1523911) b3264_3456 b3456_3584 (by decide)
theorem b3584_3712 : Nat.count Nat.Prime 40707686400+603698 ≤ Nat.count Nat.Prime 40722432000 :=
  join_positive_delta (a:=40707686400) (b:=40714936320) (c:=40722432000) (u:=296797) (v:=306901) (w:=603698) b3584_3648 b3648_3712 (by decide)
theorem b3712_3840 : Nat.count Nat.Prime 40722432000+598599 ≤ Nat.count Nat.Prime 40737054720 :=
  join_positive_delta (a:=40722432000) (b:=40729713548) (c:=40737054720) (u:=298129) (v:=300470) (w:=598599) b3712_3776 b3776_3840 (by decide)
theorem b3584_3840 : Nat.count Nat.Prime 40707686400+1202297 ≤ Nat.count Nat.Prime 40737054720 :=
  join_positive_delta (a:=40707686400) (b:=40722432000) (c:=40737054720) (u:=603698) (v:=598599) (w:=1202297) b3584_3712 b3712_3840 (by decide)
theorem b3264_3840 : Nat.count Nat.Prime 40670453760+2726208 ≤ Nat.count Nat.Prime 40737054720 :=
  join_positive_delta (a:=40670453760) (b:=40707686400) (c:=40737054720) (u:=1523911) (v:=1202297) (w:=2726208) b3264_3584 b3584_3840 (by decide)
theorem b3840_3968 : Nat.count Nat.Prime 40737054720+602926 ≤ Nat.count Nat.Prime 40751800320 :=
  join_positive_delta (a:=40737054720) (b:=40744550400) (c:=40751800320) (u:=306797) (v:=296129) (w:=602926) b3840_3904 b3904_3968 (by decide)
theorem b3968_4096 : Nat.count Nat.Prime 40751800320+619484 ≤ Nat.count Nat.Prime 40766914560 :=
  join_positive_delta (a:=40751800320) (b:=40759541760) (c:=40766914560) (u:=317701) (v:=301783) (w:=619484) b3968_4032 b4032_4096 (by decide)
theorem b3840_4096 : Nat.count Nat.Prime 40737054720+1222410 ≤ Nat.count Nat.Prime 40766914560 :=
  join_positive_delta (a:=40737054720) (b:=40751800320) (c:=40766914560) (u:=602926) (v:=619484) (w:=1222410) b3840_3968 b3968_4096 (by decide)
theorem b4096_4224 : Nat.count Nat.Prime 40766914560+609619 ≤ Nat.count Nat.Prime 40781783040 :=
  join_positive_delta (a:=40766914560) (b:=40774164480) (c:=40781783040) (u:=297382) (v:=312237) (w:=609619) b4096_4160 b4160_4224 (by decide)
theorem b4224_4349 : Nat.count Nat.Prime 40781783040+593785 ≤ Nat.count Nat.Prime 40796282880 :=
  join_positive_delta (a:=40781783040) (b:=40789155840) (c:=40796282880) (u:=302284) (v:=291501) (w:=593785) b4224_4288 b4288_4349 (by decide)
theorem b4096_4349 : Nat.count Nat.Prime 40766914560+1203404 ≤ Nat.count Nat.Prime 40796282880 :=
  join_positive_delta (a:=40766914560) (b:=40781783040) (c:=40796282880) (u:=609619) (v:=593785) (w:=1203404) b4096_4224 b4224_4349 (by decide)
theorem b3840_4349 : Nat.count Nat.Prime 40737054720+2425814 ≤ Nat.count Nat.Prime 40796282880 :=
  join_positive_delta (a:=40737054720) (b:=40766914560) (c:=40796282880) (u:=1222410) (v:=1203404) (w:=2425814) b3840_4096 b4096_4349 (by decide)
theorem b3264_4349 : Nat.count Nat.Prime 40670453760+5152022 ≤ Nat.count Nat.Prime 40796282880 :=
  join_positive_delta (a:=40670453760) (b:=40737054720) (c:=40796282880) (u:=2726208) (v:=2425814) (w:=5152022) b3264_3840 b3840_4349 (by decide)
theorem b2176_4349 : Nat.count Nat.Prime 40544430615+10310251 ≤ Nat.count Nat.Prime 40796282880 :=
  join_positive_delta (a:=40544430615) (b:=40670453760) (c:=40796282880) (u:=5158229) (v:=5152022) (w:=10310251) b2176_3264 b3264_4349 (by decide)
theorem b0_4349 : Nat.count Nat.Prime 40292966400+20608125 ≤ Nat.count Nat.Prime 40796282880 :=
  join_positive_delta (a:=40292966400) (b:=40544430615) (c:=40796282880) (u:=10297874) (v:=10310251) (w:=20608125) b0_2176 b2176_4349 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40292966400=1723953703 := h0
theorem c4349 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40796282880=1744561828 := h1
theorem c2176 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40544430615=1734251577 :=
  positive_midpoint (a:=40292966400) (b:=40544430615) (c:=40796282880) (lo:=1723953703) (mid:=1734251577) (hi:=1744561828) (u:=10297874) (v:=10310251) b0_2176 b2176_4349 (c0 h0 h1) (c4349 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40418304000=1729086190 :=
  positive_midpoint (a:=40292966400) (b:=40418304000) (c:=40544430615) (lo:=1723953703) (mid:=1729086190) (hi:=1734251577) (u:=5132487) (v:=5165387) b0_1088 b1088_2176 (c0 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40359198720=1726665551 :=
  positive_midpoint (a:=40292966400) (b:=40359198720) (c:=40418304000) (lo:=1723953703) (mid:=1726665551) (hi:=1729086190) (u:=2711848) (v:=2420639) b0_576 b576_1088 (c0 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40329573273=1725452711 :=
  positive_midpoint (a:=40292966400) (b:=40329573273) (c:=40359198720) (lo:=1723953703) (mid:=1725452711) (hi:=1726665551) (u:=1499008) (v:=1212840) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314716160=1724843942 :=
  positive_midpoint (a:=40292966400) (b:=40314716160) (c:=40329573273) (lo:=1723953703) (mid:=1724843942) (hi:=1725452711) (u:=890239) (v:=608769) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40307589120=1724552338 :=
  positive_midpoint (a:=40292966400) (b:=40307589120) (c:=40314716160) (lo:=1723953703) (mid:=1724552338) (hi:=1724843942) (u:=598635) (v:=291604) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40300216320=1724250570 :=
  positive_midpoint (a:=40292966400) (b:=40300216320) (c:=40307589120) (lo:=1723953703) (mid:=1724250570) (hi:=1724552338) (u:=296867) (v:=301768) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322211840=1725151021 :=
  positive_midpoint (a:=40314716160) (b:=40322211840) (c:=40329573273) (lo:=1724843942) (mid:=1725151021) (hi:=1725452711) (u:=307079) (v:=301690) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344330240=1726056623 :=
  positive_midpoint (a:=40329573273) (b:=40344330240) (c:=40359198720) (lo:=1725452711) (mid:=1726056623) (hi:=1726665551) (u:=603912) (v:=608928) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40336957440=1725754940 :=
  positive_midpoint (a:=40329573273) (b:=40336957440) (c:=40344330240) (lo:=1725452711) (mid:=1725754940) (hi:=1726056623) (u:=302229) (v:=301683) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40351825920=1726363550 :=
  positive_midpoint (a:=40344330240) (b:=40351825920) (c:=40359198720) (lo:=1726056623) (mid:=1726363550) (hi:=1726665551) (u:=306927) (v:=302001) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40388444160=1727863070 :=
  positive_midpoint (a:=40359198720) (b:=40388444160) (c:=40418304000) (lo:=1726665551) (mid:=1727863070) (hi:=1729086190) (u:=1197519) (v:=1223120) b576_832 b832_1088 (c576 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40373698560=1727258884 :=
  positive_midpoint (a:=40359198720) (b:=40373698560) (c:=40388444160) (lo:=1726665551) (mid:=1727258884) (hi:=1727863070) (u:=593333) (v:=604186) b576_704 b704_832 (c576 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40366571520=1726966931 :=
  positive_midpoint (a:=40359198720) (b:=40366571520) (c:=40373698560) (lo:=1726665551) (mid:=1726966931) (hi:=1727258884) (u:=301380) (v:=291953) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40381317120=1727570886 :=
  positive_midpoint (a:=40373698560) (b:=40381317120) (c:=40388444160) (lo:=1727258884) (mid:=1727570886) (hi:=1727863070) (u:=312002) (v:=292184) b704_768 b768_832 (c704 h0 h1) (c832 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40403312640=1728471775 :=
  positive_midpoint (a:=40388444160) (b:=40403312640) (c:=40418304000) (lo:=1727863070) (mid:=1728471775) (hi:=1729086190) (u:=608705) (v:=614415) b832_960 b960_1088 (c832 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40395939840=1728170058 :=
  positive_midpoint (a:=40388444160) (b:=40395939840) (c:=40403312640) (lo:=1727863070) (mid:=1728170058) (hi:=1728471775) (u:=306988) (v:=301717) b832_896 b896_960 (c832 h0 h1) (c960 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40410931200=1728784287 :=
  positive_midpoint (a:=40403312640) (b:=40410931200) (c:=40418304000) (lo:=1728471775) (mid:=1728784287) (hi:=1729086190) (u:=312512) (v:=301903) b960_1024 b1024_1088 (c960 h0 h1) (c1088 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40485642240=1731842330 :=
  positive_midpoint (a:=40418304000) (b:=40485642240) (c:=40544430615) (lo:=1729086190) (mid:=1731842330) (hi:=1734251577) (u:=2756140) (v:=2409247) b1088_1664 b1664_2176 (c1088 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40455290880=1730599992 :=
  positive_midpoint (a:=40418304000) (b:=40455290880) (c:=40485642240) (lo:=1729086190) (mid:=1730599992) (hi:=1731842330) (u:=1513802) (v:=1242338) b1088_1408 b1408_1664 (c1088 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40440422400=1729991810 :=
  positive_midpoint (a:=40418304000) (b:=40440422400) (c:=40455290880) (lo:=1729086190) (mid:=1729991810) (hi:=1730599992) (u:=905620) (v:=608182) b1088_1280 b1280_1408 (c1088 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40432926720=1729684737 :=
  positive_midpoint (a:=40418304000) (b:=40432926720) (c:=40440422400) (lo:=1729086190) (mid:=1729684737) (hi:=1729991810) (u:=598547) (v:=307073) b1088_1216 b1216_1280 (c1088 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40425553920=1729382895 :=
  positive_midpoint (a:=40418304000) (b:=40425553920) (c:=40432926720) (lo:=1729086190) (mid:=1729382895) (hi:=1729684737) (u:=296705) (v:=301842) b1088_1152 b1152_1216 (c1088 h0 h1) (c1216 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40447918080=1730298369 :=
  positive_midpoint (a:=40440422400) (b:=40447918080) (c:=40455290880) (lo:=1729991810) (mid:=1730298369) (hi:=1730599992) (u:=306559) (v:=301623) b1280_1344 b1344_1408 (c1280 h0 h1) (c1408 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40470650880=1731228800 :=
  positive_midpoint (a:=40455290880) (b:=40470650880) (c:=40485642240) (lo:=1730599992) (mid:=1731228800) (hi:=1731842330) (u:=628808) (v:=613530) b1408_1536 b1536_1664 (c1408 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40462909440=1730911831 :=
  positive_midpoint (a:=40455290880) (b:=40462909440) (c:=40470650880) (lo:=1730599992) (mid:=1730911831) (hi:=1731228800) (u:=311839) (v:=316969) b1408_1472 b1472_1536 (c1408 h0 h1) (c1536 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40478023680=1731530295 :=
  positive_midpoint (a:=40470650880) (b:=40478023680) (c:=40485642240) (lo:=1731228800) (mid:=1731530295) (hi:=1731842330) (u:=301495) (v:=312035) b1536_1600 b1600_1664 (c1536 h0 h1) (c1664 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40515133440=1733051259 :=
  positive_midpoint (a:=40485642240) (b:=40515133440) (c:=40544430615) (lo:=1731842330) (mid:=1733051259) (hi:=1734251577) (u:=1208929) (v:=1200318) b1664_1920 b1920_2176 (c1664 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40500095176=1732434303 :=
  positive_midpoint (a:=40485642240) (b:=40500095176) (c:=40515133440) (lo:=1731842330) (mid:=1732434303) (hi:=1733051259) (u:=591973) (v:=616956) b1664_1792 b1792_1920 (c1664 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40493137920=1732149499 :=
  positive_midpoint (a:=40485642240) (b:=40493137920) (c:=40500095176) (lo:=1731842330) (mid:=1732149499) (hi:=1732434303) (u:=307169) (v:=284804) b1664_1728 b1728_1792 (c1664 h0 h1) (c1792 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40507514880=1732739054 :=
  positive_midpoint (a:=40500095176) (b:=40507514880) (c:=40515133440) (lo:=1732434303) (mid:=1732739054) (hi:=1733051259) (u:=304751) (v:=312205) b1792_1856 b1856_1920 (c1792 h0 h1) (c1920 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40529633280=1733645643 :=
  positive_midpoint (a:=40515133440) (b:=40529633280) (c:=40544430615) (lo:=1733051259) (mid:=1733645643) (hi:=1734251577) (u:=594384) (v:=605934) b1920_2048 b2048_2176 (c1920 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40522137600=1733338351 :=
  positive_midpoint (a:=40515133440) (b:=40522137600) (c:=40529633280) (lo:=1733051259) (mid:=1733338351) (hi:=1733645643) (u:=287092) (v:=307292) b1920_1984 b1984_2048 (c1920 h0 h1) (c2048 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40536883200=1733942469 :=
  positive_midpoint (a:=40529633280) (b:=40536883200) (c:=40544430615) (lo:=1733645643) (mid:=1733942469) (hi:=1734251577) (u:=296826) (v:=309108) b2048_2112 b2112_2176 (c2048 h0 h1) (c2176 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40670453760=1739409806 :=
  positive_midpoint (a:=40544430615) (b:=40670453760) (c:=40796282880) (lo:=1734251577) (mid:=1739409806) (hi:=1744561828) (u:=5158229) (v:=5152022) b2176_3264 b3264_4349 (c2176 h0 h1) (c4349 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40611102720=1736980730 :=
  positive_midpoint (a:=40544430615) (b:=40611102720) (c:=40670453760) (lo:=1734251577) (mid:=1736980730) (hi:=1739409806) (u:=2729153) (v:=2429076) b2176_2752 b2752_3264 (c2176 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40581488640=1735768366 :=
  positive_midpoint (a:=40544430615) (b:=40581488640) (c:=40611102720) (lo:=1734251577) (mid:=1735768366) (hi:=1736980730) (u:=1516789) (v:=1212364) b2176_2496 b2496_2752 (c2176 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40566374400=1735150058 :=
  positive_midpoint (a:=40544430615) (b:=40566374400) (c:=40581488640) (lo:=1734251577) (mid:=1735150058) (hi:=1735768366) (u:=898481) (v:=618308) b2176_2368 b2368_2496 (c2176 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40559001600=1734848328 :=
  positive_midpoint (a:=40544430615) (b:=40559001600) (c:=40566374400) (lo:=1734251577) (mid:=1734848328) (hi:=1735150058) (u:=596751) (v:=301730) b2176_2304 b2304_2368 (c2176 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2240 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40551628800=1734546783 :=
  positive_midpoint (a:=40544430615) (b:=40551628800) (c:=40559001600) (lo:=1734251577) (mid:=1734546783) (hi:=1734848328) (u:=295206) (v:=301545) b2176_2240 b2240_2304 (c2176 h0 h1) (c2304 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40573747200=1735451861 :=
  positive_midpoint (a:=40566374400) (b:=40573747200) (c:=40581488640) (lo:=1735150058) (mid:=1735451861) (hi:=1735768366) (u:=301803) (v:=316505) b2368_2432 b2432_2496 (c2368 h0 h1) (c2496 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40596357120=1736377133 :=
  positive_midpoint (a:=40581488640) (b:=40596357120) (c:=40611102720) (lo:=1735768366) (mid:=1736377133) (hi:=1736980730) (u:=608767) (v:=603597) b2496_2624 b2624_2752 (c2496 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40589107200=1736080172 :=
  positive_midpoint (a:=40581488640) (b:=40589107200) (c:=40596357120) (lo:=1735768366) (mid:=1736080172) (hi:=1736377133) (u:=311806) (v:=296961) b2496_2560 b2560_2624 (c2496 h0 h1) (c2624 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40603852800=1736684183 :=
  positive_midpoint (a:=40596357120) (b:=40603852800) (c:=40611102720) (lo:=1736377133) (mid:=1736684183) (hi:=1736980730) (u:=307050) (v:=296547) b2624_2688 b2688_2752 (c2624 h0 h1) (c2752 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40640716800=1738192858 :=
  positive_midpoint (a:=40611102720) (b:=40640716800) (c:=40670453760) (lo:=1736980730) (mid:=1738192858) (hi:=1739409806) (u:=1212128) (v:=1216948) b2752_3008 b3008_3264 (c2752 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40625725440=1737578879 :=
  positive_midpoint (a:=40611102720) (b:=40625725440) (c:=40640716800) (lo:=1736980730) (mid:=1737578879) (hi:=1738192858) (u:=598149) (v:=613979) b2752_2880 b2880_3008 (c2752 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40618475520=1737282003 :=
  positive_midpoint (a:=40611102720) (b:=40618475520) (c:=40625725440) (lo:=1736980730) (mid:=1737282003) (hi:=1737578879) (u:=301273) (v:=296876) b2752_2816 b2816_2880 (c2752 h0 h1) (c2880 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40633098240=1737880891 :=
  positive_midpoint (a:=40625725440) (b:=40633098240) (c:=40640716800) (lo:=1737578879) (mid:=1737880891) (hi:=1738192858) (u:=302012) (v:=311967) b2880_2944 b2944_3008 (c2880 h0 h1) (c3008 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40655585280=1738801205 :=
  positive_midpoint (a:=40640716800) (b:=40655585280) (c:=40670453760) (lo:=1738192858) (mid:=1738801205) (hi:=1739409806) (u:=608347) (v:=608601) b3008_3136 b3136_3264 (c3008 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40648335360=1738504147 :=
  positive_midpoint (a:=40640716800) (b:=40648335360) (c:=40655585280) (lo:=1738192858) (mid:=1738504147) (hi:=1738801205) (u:=311289) (v:=297058) b3008_3072 b3072_3136 (c3008 h0 h1) (c3136 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40663203840=1739113159 :=
  positive_midpoint (a:=40655585280) (b:=40663203840) (c:=40670453760) (lo:=1738801205) (mid:=1739113159) (hi:=1739409806) (u:=311954) (v:=296647) b3136_3200 b3200_3264 (c3136 h0 h1) (c3264 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40737054720=1742136014 :=
  positive_midpoint (a:=40670453760) (b:=40737054720) (c:=40796282880) (lo:=1739409806) (mid:=1742136014) (hi:=1744561828) (u:=2726208) (v:=2425814) b3264_3840 b3840_4349 (c3264 h0 h1) (c4349 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40707686400=1740933717 :=
  positive_midpoint (a:=40670453760) (b:=40707686400) (c:=40737054720) (lo:=1739409806) (mid:=1740933717) (hi:=1742136014) (u:=1523911) (v:=1202297) b3264_3584 b3584_3840 (c3264 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40692817920=1740325245 :=
  positive_midpoint (a:=40670453760) (b:=40692817920) (c:=40707686400) (lo:=1739409806) (mid:=1740325245) (hi:=1740933717) (u:=915439) (v:=608472) b3264_3456 b3456_3584 (c3264 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40685568000=1740028831 :=
  positive_midpoint (a:=40670453760) (b:=40685568000) (c:=40692817920) (lo:=1739409806) (mid:=1740028831) (hi:=1740325245) (u:=619025) (v:=296414) b3264_3392 b3392_3456 (c3264 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40677949440=1739716498 :=
  positive_midpoint (a:=40670453760) (b:=40677949440) (c:=40685568000) (lo:=1739409806) (mid:=1739716498) (hi:=1740028831) (u:=306692) (v:=312333) b3264_3328 b3328_3392 (c3264 h0 h1) (c3392 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40700190720=1740626956 :=
  positive_midpoint (a:=40692817920) (b:=40700190720) (c:=40707686400) (lo:=1740325245) (mid:=1740626956) (hi:=1740933717) (u:=301711) (v:=306761) b3456_3520 b3520_3584 (c3456 h0 h1) (c3584 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40722432000=1741537415 :=
  positive_midpoint (a:=40707686400) (b:=40722432000) (c:=40737054720) (lo:=1740933717) (mid:=1741537415) (hi:=1742136014) (u:=603698) (v:=598599) b3584_3712 b3712_3840 (c3584 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40714936320=1741230514 :=
  positive_midpoint (a:=40707686400) (b:=40714936320) (c:=40722432000) (lo:=1740933717) (mid:=1741230514) (hi:=1741537415) (u:=296797) (v:=306901) b3584_3648 b3648_3712 (c3584 h0 h1) (c3712 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40729713548=1741835544 :=
  positive_midpoint (a:=40722432000) (b:=40729713548) (c:=40737054720) (lo:=1741537415) (mid:=1741835544) (hi:=1742136014) (u:=298129) (v:=300470) b3712_3776 b3776_3840 (c3712 h0 h1) (c3840 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40766914560=1743358424 :=
  positive_midpoint (a:=40737054720) (b:=40766914560) (c:=40796282880) (lo:=1742136014) (mid:=1743358424) (hi:=1744561828) (u:=1222410) (v:=1203404) b3840_4096 b4096_4349 (c3840 h0 h1) (c4349 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40751800320=1742738940 :=
  positive_midpoint (a:=40737054720) (b:=40751800320) (c:=40766914560) (lo:=1742136014) (mid:=1742738940) (hi:=1743358424) (u:=602926) (v:=619484) b3840_3968 b3968_4096 (c3840 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40744550400=1742442811 :=
  positive_midpoint (a:=40737054720) (b:=40744550400) (c:=40751800320) (lo:=1742136014) (mid:=1742442811) (hi:=1742738940) (u:=306797) (v:=296129) b3840_3904 b3904_3968 (c3840 h0 h1) (c3968 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40759541760=1743056641 :=
  positive_midpoint (a:=40751800320) (b:=40759541760) (c:=40766914560) (lo:=1742738940) (mid:=1743056641) (hi:=1743358424) (u:=317701) (v:=301783) b3968_4032 b4032_4096 (c3968 h0 h1) (c4096 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40781783040=1743968043 :=
  positive_midpoint (a:=40766914560) (b:=40781783040) (c:=40796282880) (lo:=1743358424) (mid:=1743968043) (hi:=1744561828) (u:=609619) (v:=593785) b4096_4224 b4224_4349 (c4096 h0 h1) (c4349 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40774164480=1743655806 :=
  positive_midpoint (a:=40766914560) (b:=40774164480) (c:=40781783040) (lo:=1743358424) (mid:=1743655806) (hi:=1743968043) (u:=297382) (v:=312237) b4096_4160 b4160_4224 (c4096 h0 h1) (c4224 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40789155840=1744270327 :=
  positive_midpoint (a:=40781783040) (b:=40789155840) (c:=40796282880) (lo:=1743968043) (mid:=1744270327) (hi:=1744561828) (u:=302284) (v:=291501) b4224_4288 b4288_4349 (c4224 h0 h1) (c4349 h0 h1) (by decide) (by decide)
end ConfirmedCensus40292966400To40796282880
