module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36769751040To37273067520Bounds0
import ConfirmedCensus36769751040To37273067520Bounds1
import ConfirmedCensus36769751040To37273067520Bounds10
import ConfirmedCensus36769751040To37273067520Bounds11
import ConfirmedCensus36769751040To37273067520Bounds12
import ConfirmedCensus36769751040To37273067520Bounds13
import ConfirmedCensus36769751040To37273067520Bounds14
import ConfirmedCensus36769751040To37273067520Bounds15
import ConfirmedCensus36769751040To37273067520Bounds16
import ConfirmedCensus36769751040To37273067520Bounds17
import ConfirmedCensus36769751040To37273067520Bounds18
import ConfirmedCensus36769751040To37273067520Bounds19
import ConfirmedCensus36769751040To37273067520Bounds2
import ConfirmedCensus36769751040To37273067520Bounds20
import ConfirmedCensus36769751040To37273067520Bounds21
import ConfirmedCensus36769751040To37273067520Bounds22
import ConfirmedCensus36769751040To37273067520Bounds23
import ConfirmedCensus36769751040To37273067520Bounds24
import ConfirmedCensus36769751040To37273067520Bounds25
import ConfirmedCensus36769751040To37273067520Bounds26
import ConfirmedCensus36769751040To37273067520Bounds27
import ConfirmedCensus36769751040To37273067520Bounds28
import ConfirmedCensus36769751040To37273067520Bounds29
import ConfirmedCensus36769751040To37273067520Bounds3
import ConfirmedCensus36769751040To37273067520Bounds30
import ConfirmedCensus36769751040To37273067520Bounds31
import ConfirmedCensus36769751040To37273067520Bounds32
import ConfirmedCensus36769751040To37273067520Bounds33
import ConfirmedCensus36769751040To37273067520Bounds34
import ConfirmedCensus36769751040To37273067520Bounds35
import ConfirmedCensus36769751040To37273067520Bounds36
import ConfirmedCensus36769751040To37273067520Bounds37
import ConfirmedCensus36769751040To37273067520Bounds38
import ConfirmedCensus36769751040To37273067520Bounds39
import ConfirmedCensus36769751040To37273067520Bounds4
import ConfirmedCensus36769751040To37273067520Bounds40
import ConfirmedCensus36769751040To37273067520Bounds41
import ConfirmedCensus36769751040To37273067520Bounds42
import ConfirmedCensus36769751040To37273067520Bounds43
import ConfirmedCensus36769751040To37273067520Bounds44
import ConfirmedCensus36769751040To37273067520Bounds45
import ConfirmedCensus36769751040To37273067520Bounds46
import ConfirmedCensus36769751040To37273067520Bounds47
import ConfirmedCensus36769751040To37273067520Bounds48
import ConfirmedCensus36769751040To37273067520Bounds49
import ConfirmedCensus36769751040To37273067520Bounds5
import ConfirmedCensus36769751040To37273067520Bounds50
import ConfirmedCensus36769751040To37273067520Bounds51
import ConfirmedCensus36769751040To37273067520Bounds52
import ConfirmedCensus36769751040To37273067520Bounds53
import ConfirmedCensus36769751040To37273067520Bounds54
import ConfirmedCensus36769751040To37273067520Bounds55
import ConfirmedCensus36769751040To37273067520Bounds56
import ConfirmedCensus36769751040To37273067520Bounds57
import ConfirmedCensus36769751040To37273067520Bounds58
import ConfirmedCensus36769751040To37273067520Bounds59
import ConfirmedCensus36769751040To37273067520Bounds6
import ConfirmedCensus36769751040To37273067520Bounds60
import ConfirmedCensus36769751040To37273067520Bounds61
import ConfirmedCensus36769751040To37273067520Bounds62
import ConfirmedCensus36769751040To37273067520Bounds63
import ConfirmedCensus36769751040To37273067520Bounds64
import ConfirmedCensus36769751040To37273067520Bounds65
import ConfirmedCensus36769751040To37273067520Bounds66
import ConfirmedCensus36769751040To37273067520Bounds67
import ConfirmedCensus36769751040To37273067520Bounds68
import ConfirmedCensus36769751040To37273067520Bounds7
import ConfirmedCensus36769751040To37273067520Bounds8
import ConfirmedCensus36769751040To37273067520Bounds9
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36769751040To37273067520
theorem b0_128 : Nat.count Nat.Prime 36769751040+606174 ≤ Nat.count Nat.Prime 36784496640 :=
  join_positive_delta (a:=36769751040) (b:=36777246720) (c:=36784496640) (u:=308246) (v:=297928) (w:=606174) b0_64 b64_128 (by decide)
theorem b0_192 : Nat.count Nat.Prime 36769751040+899275 ≤ Nat.count Nat.Prime 36791623680 :=
  join_positive_delta (a:=36769751040) (b:=36784496640) (c:=36791623680) (u:=606174) (v:=293101) (w:=899275) b0_128 b128_192 (by decide)
theorem b192_320 : Nat.count Nat.Prime 36791623680+605829 ≤ Nat.count Nat.Prime 36806369280 :=
  join_positive_delta (a:=36791623680) (b:=36798996480) (c:=36806369280) (u:=302996) (v:=302833) (w:=605829) b192_256 b256_320 (by decide)
theorem b0_320 : Nat.count Nat.Prime 36769751040+1505104 ≤ Nat.count Nat.Prime 36806369280 :=
  join_positive_delta (a:=36769751040) (b:=36791623680) (c:=36806369280) (u:=899275) (v:=605829) (w:=1505104) b0_192 b192_320 (by decide)
theorem b320_448 : Nat.count Nat.Prime 36806369280+611379 ≤ Nat.count Nat.Prime 36821237760 :=
  join_positive_delta (a:=36806369280) (b:=36813836113) (c:=36821237760) (u:=307017) (v:=304362) (w:=611379) b320_384 b384_448 (by decide)
theorem b448_576 : Nat.count Nat.Prime 36821237760+600517 ≤ Nat.count Nat.Prime 36835860480 :=
  join_positive_delta (a:=36821237760) (b:=36828610560) (c:=36835860480) (u:=302903) (v:=297614) (w:=600517) b448_512 b512_576 (by decide)
theorem b320_576 : Nat.count Nat.Prime 36806369280+1211896 ≤ Nat.count Nat.Prime 36835860480 :=
  join_positive_delta (a:=36806369280) (b:=36821237760) (c:=36835860480) (u:=611379) (v:=600517) (w:=1211896) b320_448 b448_576 (by decide)
theorem b0_576 : Nat.count Nat.Prime 36769751040+2717000 ≤ Nat.count Nat.Prime 36835860480 :=
  join_positive_delta (a:=36769751040) (b:=36806369280) (c:=36835860480) (u:=1505104) (v:=1211896) (w:=2717000) b0_320 b320_576 (by decide)
theorem b576_704 : Nat.count Nat.Prime 36835860480+611652 ≤ Nat.count Nat.Prime 36850728960 :=
  join_positive_delta (a:=36835860480) (b:=36843233280) (c:=36850728960) (u:=303174) (v:=308478) (w:=611652) b576_640 b640_704 (by decide)
theorem b576_768 : Nat.count Nat.Prime 36835860480+914839 ≤ Nat.count Nat.Prime 36858101760 :=
  join_positive_delta (a:=36835860480) (b:=36850728960) (c:=36858101760) (u:=611652) (v:=303187) (w:=914839) b576_704 b704_768 (by decide)
theorem b768_896 : Nat.count Nat.Prime 36858101760+594840 ≤ Nat.count Nat.Prime 36872601600 :=
  join_positive_delta (a:=36858101760) (b:=36865351680) (c:=36872601600) (u:=297266) (v:=297574) (w:=594840) b768_832 b832_896 (by decide)
theorem b576_896 : Nat.count Nat.Prime 36835860480+1509679 ≤ Nat.count Nat.Prime 36872601600 :=
  join_positive_delta (a:=36835860480) (b:=36858101760) (c:=36872601600) (u:=914839) (v:=594840) (w:=1509679) b576_768 b768_896 (by decide)
theorem b896_1024 : Nat.count Nat.Prime 36872601600+606304 ≤ Nat.count Nat.Prime 36887347200 :=
  join_positive_delta (a:=36872601600) (b:=36879974400) (c:=36887347200) (u:=303056) (v:=303248) (w:=606304) b896_960 b960_1024 (by decide)
theorem b1024_1152 : Nat.count Nat.Prime 36887347200+606086 ≤ Nat.count Nat.Prime 36902092800 :=
  join_positive_delta (a:=36887347200) (b:=36894720000) (c:=36902092800) (u:=302901) (v:=303185) (w:=606086) b1024_1088 b1088_1152 (by decide)
theorem b896_1152 : Nat.count Nat.Prime 36872601600+1212390 ≤ Nat.count Nat.Prime 36902092800 :=
  join_positive_delta (a:=36872601600) (b:=36887347200) (c:=36902092800) (u:=606304) (v:=606086) (w:=1212390) b896_1024 b1024_1152 (by decide)
theorem b576_1152 : Nat.count Nat.Prime 36835860480+2722069 ≤ Nat.count Nat.Prime 36902092800 :=
  join_positive_delta (a:=36835860480) (b:=36872601600) (c:=36902092800) (u:=1509679) (v:=1212390) (w:=2722069) b576_896 b896_1152 (by decide)
theorem b0_1152 : Nat.count Nat.Prime 36769751040+5439069 ≤ Nat.count Nat.Prime 36902092800 :=
  join_positive_delta (a:=36769751040) (b:=36835860480) (c:=36902092800) (u:=2717000) (v:=2722069) (w:=5439069) b0_576 b576_1152 (by decide)
theorem b1152_1280 : Nat.count Nat.Prime 36902092800+600985 ≤ Nat.count Nat.Prime 36916715520 :=
  join_positive_delta (a:=36902092800) (b:=36909342720) (c:=36916715520) (u:=297766) (v:=303219) (w:=600985) b1152_1216 b1216_1280 (by decide)
theorem b1152_1344 : Nat.count Nat.Prime 36902092800+908909 ≤ Nat.count Nat.Prime 36924211200 :=
  join_positive_delta (a:=36902092800) (b:=36916715520) (c:=36924211200) (u:=600985) (v:=307924) (w:=908909) b1152_1280 b1280_1344 (by decide)
theorem b1344_1472 : Nat.count Nat.Prime 36924211200+601620 ≤ Nat.count Nat.Prime 36938833920 :=
  join_positive_delta (a:=36924211200) (b:=36931584000) (c:=36938833920) (u:=303363) (v:=298257) (w:=601620) b1344_1408 b1408_1472 (by decide)
theorem b1152_1472 : Nat.count Nat.Prime 36902092800+1510529 ≤ Nat.count Nat.Prime 36938833920 :=
  join_positive_delta (a:=36902092800) (b:=36924211200) (c:=36938833920) (u:=908909) (v:=601620) (w:=1510529) b1152_1344 b1344_1472 (by decide)
theorem b1472_1600 : Nat.count Nat.Prime 36938833920+600667 ≤ Nat.count Nat.Prime 36953456640 :=
  join_positive_delta (a:=36938833920) (b:=36946083840) (c:=36953456640) (u:=297918) (v:=302749) (w:=600667) b1472_1536 b1536_1600 (by decide)
theorem b1600_1728 : Nat.count Nat.Prime 36953456640+586095 ≤ Nat.count Nat.Prime 36967710720 :=
  join_positive_delta (a:=36953456640) (b:=36960583680) (c:=36967710720) (u:=293116) (v:=292979) (w:=586095) b1600_1664 b1664_1728 (by decide)
theorem b1472_1728 : Nat.count Nat.Prime 36938833920+1186762 ≤ Nat.count Nat.Prime 36967710720 :=
  join_positive_delta (a:=36938833920) (b:=36953456640) (c:=36967710720) (u:=600667) (v:=586095) (w:=1186762) b1472_1600 b1600_1728 (by decide)
theorem b1152_1728 : Nat.count Nat.Prime 36902092800+2697291 ≤ Nat.count Nat.Prime 36967710720 :=
  join_positive_delta (a:=36902092800) (b:=36938833920) (c:=36967710720) (u:=1510529) (v:=1186762) (w:=2697291) b1152_1472 b1472_1728 (by decide)
theorem b1728_1856 : Nat.count Nat.Prime 36967710720+605237 ≤ Nat.count Nat.Prime 36982456320 :=
  join_positive_delta (a:=36967710720) (b:=36975206400) (c:=36982456320) (u:=307727) (v:=297510) (w:=605237) b1728_1792 b1792_1856 (by decide)
theorem b1856_1984 : Nat.count Nat.Prime 36982456320+600392 ≤ Nat.count Nat.Prime 36997079040 :=
  join_positive_delta (a:=36982456320) (b:=36990045979) (c:=36997079040) (u:=311688) (v:=288704) (w:=600392) b1856_1920 b1920_1984 (by decide)
theorem b1728_1984 : Nat.count Nat.Prime 36967710720+1205629 ≤ Nat.count Nat.Prime 36997079040 :=
  join_positive_delta (a:=36967710720) (b:=36982456320) (c:=36997079040) (u:=605237) (v:=600392) (w:=1205629) b1728_1856 b1856_1984 (by decide)
theorem b1984_2112 : Nat.count Nat.Prime 36997079040+596213 ≤ Nat.count Nat.Prime 37011578880 :=
  join_positive_delta (a:=36997079040) (b:=37004328960) (c:=37011578880) (u:=298044) (v:=298169) (w:=596213) b1984_2048 b2048_2112 (by decide)
theorem b2112_2240 : Nat.count Nat.Prime 37011578880+605911 ≤ Nat.count Nat.Prime 37026324480 :=
  join_positive_delta (a:=37011578880) (b:=37018828800) (c:=37026324480) (u:=298349) (v:=307562) (w:=605911) b2112_2176 b2176_2240 (by decide)
theorem b1984_2240 : Nat.count Nat.Prime 36997079040+1202124 ≤ Nat.count Nat.Prime 37026324480 :=
  join_positive_delta (a:=36997079040) (b:=37011578880) (c:=37026324480) (u:=596213) (v:=605911) (w:=1202124) b1984_2112 b2112_2240 (by decide)
theorem b1728_2240 : Nat.count Nat.Prime 36967710720+2407753 ≤ Nat.count Nat.Prime 37026324480 :=
  join_positive_delta (a:=36967710720) (b:=36997079040) (c:=37026324480) (u:=1205629) (v:=1202124) (w:=2407753) b1728_1984 b1984_2240 (by decide)
theorem b1152_2240 : Nat.count Nat.Prime 36902092800+5105044 ≤ Nat.count Nat.Prime 37026324480 :=
  join_positive_delta (a:=36902092800) (b:=36967710720) (c:=37026324480) (u:=2697291) (v:=2407753) (w:=5105044) b1152_1728 b1728_2240 (by decide)
theorem b0_2240 : Nat.count Nat.Prime 36769751040+10544113 ≤ Nat.count Nat.Prime 37026324480 :=
  join_positive_delta (a:=36769751040) (b:=36902092800) (c:=37026324480) (u:=5439069) (v:=5105044) (w:=10544113) b0_1152 b1152_2240 (by decide)
theorem b2240_2368 : Nat.count Nat.Prime 37026324480+600854 ≤ Nat.count Nat.Prime 37040947200 :=
  join_positive_delta (a:=37026324480) (b:=37033451520) (c:=37040947200) (u:=293227) (v:=307627) (w:=600854) b2240_2304 b2304_2368 (by decide)
theorem b2240_2432 : Nat.count Nat.Prime 37026324480+904042 ≤ Nat.count Nat.Prime 37048320000 :=
  join_positive_delta (a:=37026324480) (b:=37040947200) (c:=37048320000) (u:=600854) (v:=303188) (w:=904042) b2240_2368 b2368_2432 (by decide)
theorem b2432_2560 : Nat.count Nat.Prime 37048320000+620689 ≤ Nat.count Nat.Prime 37063434240 :=
  join_positive_delta (a:=37048320000) (b:=37055692800) (c:=37063434240) (u:=302807) (v:=317882) (w:=620689) b2432_2496 b2496_2560 (by decide)
theorem b2240_2560 : Nat.count Nat.Prime 37026324480+1524731 ≤ Nat.count Nat.Prime 37063434240 :=
  join_positive_delta (a:=37026324480) (b:=37048320000) (c:=37063434240) (u:=904042) (v:=620689) (w:=1524731) b2240_2432 b2432_2560 (by decide)
theorem b2560_2688 : Nat.count Nat.Prime 37063434240+600961 ≤ Nat.count Nat.Prime 37078056960 :=
  join_positive_delta (a:=37063434240) (b:=37070807040) (c:=37078056960) (u:=302907) (v:=298054) (w:=600961) b2560_2624 b2624_2688 (by decide)
theorem b2688_2816 : Nat.count Nat.Prime 37078056960+606388 ≤ Nat.count Nat.Prime 37092802560 :=
  join_positive_delta (a:=37078056960) (b:=37085429760) (c:=37092802560) (u:=303219) (v:=303169) (w:=606388) b2688_2752 b2752_2816 (by decide)
theorem b2560_2816 : Nat.count Nat.Prime 37063434240+1207349 ≤ Nat.count Nat.Prime 37092802560 :=
  join_positive_delta (a:=37063434240) (b:=37078056960) (c:=37092802560) (u:=600961) (v:=606388) (w:=1207349) b2560_2688 b2688_2816 (by decide)
theorem b2240_2816 : Nat.count Nat.Prime 37026324480+2732080 ≤ Nat.count Nat.Prime 37092802560 :=
  join_positive_delta (a:=37026324480) (b:=37063434240) (c:=37092802560) (u:=1524731) (v:=1207349) (w:=2732080) b2240_2560 b2560_2816 (by decide)
theorem b2816_2944 : Nat.count Nat.Prime 37092802560+606262 ≤ Nat.count Nat.Prime 37107548160 :=
  join_positive_delta (a:=37092802560) (b:=37100175360) (c:=37107548160) (u:=302898) (v:=303364) (w:=606262) b2816_2880 b2880_2944 (by decide)
theorem b2944_3072 : Nat.count Nat.Prime 37107548160+590050 ≤ Nat.count Nat.Prime 37121925120 :=
  join_positive_delta (a:=37107548160) (b:=37115043840) (c:=37121925120) (u:=307804) (v:=282246) (w:=590050) b2944_3008 b3008_3072 (by decide)
theorem b2816_3072 : Nat.count Nat.Prime 37092802560+1196312 ≤ Nat.count Nat.Prime 37121925120 :=
  join_positive_delta (a:=37092802560) (b:=37107548160) (c:=37121925120) (u:=606262) (v:=590050) (w:=1196312) b2816_2944 b2944_3072 (by decide)
theorem b3072_3200 : Nat.count Nat.Prime 37121925120+610909 ≤ Nat.count Nat.Prime 37136793600 :=
  join_positive_delta (a:=37121925120) (b:=37129297920) (c:=37136793600) (u:=302812) (v:=308097) (w:=610909) b3072_3136 b3136_3200 (by decide)
theorem b3200_3328 : Nat.count Nat.Prime 37136793600+585735 ≤ Nat.count Nat.Prime 37151047680 :=
  join_positive_delta (a:=37136793600) (b:=37144166400) (c:=37151047680) (u:=302692) (v:=283043) (w:=585735) b3200_3264 b3264_3328 (by decide)
theorem b3072_3328 : Nat.count Nat.Prime 37121925120+1196644 ≤ Nat.count Nat.Prime 37151047680 :=
  join_positive_delta (a:=37121925120) (b:=37136793600) (c:=37151047680) (u:=610909) (v:=585735) (w:=1196644) b3072_3200 b3200_3328 (by decide)
theorem b2816_3328 : Nat.count Nat.Prime 37092802560+2392956 ≤ Nat.count Nat.Prime 37151047680 :=
  join_positive_delta (a:=37092802560) (b:=37121925120) (c:=37151047680) (u:=1196312) (v:=1196644) (w:=2392956) b2816_3072 b3072_3328 (by decide)
theorem b2240_3328 : Nat.count Nat.Prime 37026324480+5125036 ≤ Nat.count Nat.Prime 37151047680 :=
  join_positive_delta (a:=37026324480) (b:=37092802560) (c:=37151047680) (u:=2732080) (v:=2392956) (w:=5125036) b2240_2816 b2816_3328 (by decide)
theorem b3328_3456 : Nat.count Nat.Prime 37151047680+615204 ≤ Nat.count Nat.Prime 37166016881 :=
  join_positive_delta (a:=37151047680) (b:=37158543360) (c:=37166016881) (u:=308234) (v:=306970) (w:=615204) b3328_3392 b3392_3456 (by decide)
theorem b3328_3520 : Nat.count Nat.Prime 37151047680+908519 ≤ Nat.count Nat.Prime 37173166080 :=
  join_positive_delta (a:=37151047680) (b:=37166016881) (c:=37173166080) (u:=615204) (v:=293315) (w:=908519) b3328_3456 b3456_3520 (by decide)
theorem b3520_3648 : Nat.count Nat.Prime 37173166080+590645 ≤ Nat.count Nat.Prime 37187543040 :=
  join_positive_delta (a:=37173166080) (b:=37180293120) (c:=37187543040) (u:=292669) (v:=297976) (w:=590645) b3520_3584 b3584_3648 (by decide)
theorem b3328_3648 : Nat.count Nat.Prime 37151047680+1499164 ≤ Nat.count Nat.Prime 37187543040 :=
  join_positive_delta (a:=37151047680) (b:=37173166080) (c:=37187543040) (u:=908519) (v:=590645) (w:=1499164) b3328_3520 b3520_3648 (by decide)
theorem b3648_3776 : Nat.count Nat.Prime 37187543040+595893 ≤ Nat.count Nat.Prime 37202042880 :=
  join_positive_delta (a:=37187543040) (b:=37195038720) (c:=37202042880) (u:=307514) (v:=288379) (w:=595893) b3648_3712 b3712_3776 (by decide)
theorem b3776_3904 : Nat.count Nat.Prime 37202042880+590627 ≤ Nat.count Nat.Prime 37216419840 :=
  join_positive_delta (a:=37202042880) (b:=37209047040) (c:=37216419840) (u:=287757) (v:=302870) (w:=590627) b3776_3840 b3840_3904 (by decide)
theorem b3648_3904 : Nat.count Nat.Prime 37187543040+1186520 ≤ Nat.count Nat.Prime 37216419840 :=
  join_positive_delta (a:=37187543040) (b:=37202042880) (c:=37216419840) (u:=595893) (v:=590627) (w:=1186520) b3648_3776 b3776_3904 (by decide)
theorem b3328_3904 : Nat.count Nat.Prime 37151047680+2685684 ≤ Nat.count Nat.Prime 37216419840 :=
  join_positive_delta (a:=37151047680) (b:=37187543040) (c:=37216419840) (u:=1499164) (v:=1186520) (w:=2685684) b3328_3648 b3648_3904 (by decide)
theorem b3904_4032 : Nat.count Nat.Prime 37216419840+615985 ≤ Nat.count Nat.Prime 37231411200 :=
  join_positive_delta (a:=37216419840) (b:=37224038400) (c:=37231411200) (u:=313169) (v:=302816) (w:=615985) b3904_3968 b3968_4032 (by decide)
theorem b4032_4160 : Nat.count Nat.Prime 37231411200+591101 ≤ Nat.count Nat.Prime 37245788160 :=
  join_positive_delta (a:=37231411200) (b:=37238906880) (c:=37245788160) (u:=308354) (v:=282747) (w:=591101) b4032_4096 b4096_4160 (by decide)
theorem b3904_4160 : Nat.count Nat.Prime 37216419840+1207086 ≤ Nat.count Nat.Prime 37245788160 :=
  join_positive_delta (a:=37216419840) (b:=37231411200) (c:=37245788160) (u:=615985) (v:=591101) (w:=1207086) b3904_4032 b4032_4160 (by decide)
theorem b4160_4288 : Nat.count Nat.Prime 37245788160+630870 ≤ Nat.count Nat.Prime 37261148160 :=
  join_positive_delta (a:=37245788160) (b:=37253406720) (c:=37261148160) (u:=312749) (v:=318121) (w:=630870) b4160_4224 b4224_4288 (by decide)
theorem b4288_4388 : Nat.count Nat.Prime 37261148160+489625 ≤ Nat.count Nat.Prime 37273067520 :=
  join_positive_delta (a:=37261148160) (b:=37268889600) (c:=37273067520) (u:=318251) (v:=171374) (w:=489625) b4288_4352 b4352_4388 (by decide)
theorem b4160_4388 : Nat.count Nat.Prime 37245788160+1120495 ≤ Nat.count Nat.Prime 37273067520 :=
  join_positive_delta (a:=37245788160) (b:=37261148160) (c:=37273067520) (u:=630870) (v:=489625) (w:=1120495) b4160_4288 b4288_4388 (by decide)
theorem b3904_4388 : Nat.count Nat.Prime 37216419840+2327581 ≤ Nat.count Nat.Prime 37273067520 :=
  join_positive_delta (a:=37216419840) (b:=37245788160) (c:=37273067520) (u:=1207086) (v:=1120495) (w:=2327581) b3904_4160 b4160_4388 (by decide)
theorem b3328_4388 : Nat.count Nat.Prime 37151047680+5013265 ≤ Nat.count Nat.Prime 37273067520 :=
  join_positive_delta (a:=37151047680) (b:=37216419840) (c:=37273067520) (u:=2685684) (v:=2327581) (w:=5013265) b3328_3904 b3904_4388 (by decide)
theorem b2240_4388 : Nat.count Nat.Prime 37026324480+10138301 ≤ Nat.count Nat.Prime 37273067520 :=
  join_positive_delta (a:=37026324480) (b:=37151047680) (c:=37273067520) (u:=5125036) (v:=5013265) (w:=10138301) b2240_3328 b3328_4388 (by decide)
theorem b0_4388 : Nat.count Nat.Prime 36769751040+20682414 ≤ Nat.count Nat.Prime 37273067520 :=
  join_positive_delta (a:=36769751040) (b:=37026324480) (c:=37273067520) (u:=10544113) (v:=10138301) (w:=20682414) b0_2240 b2240_4388 (by decide)
theorem c0 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36769751040=1579410911 := h0
theorem c4388 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37273067520=1600093325 := h1
theorem c2240 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37026324480=1589955024 :=
  positive_midpoint (a:=36769751040) (b:=37026324480) (c:=37273067520) (lo:=1579410911) (mid:=1589955024) (hi:=1600093325) (u:=10544113) (v:=10138301) b0_2240 b2240_4388 (c0 h0 h1) (c4388 h0 h1) (by decide) (by decide)
theorem c1152 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36902092800=1584849980 :=
  positive_midpoint (a:=36769751040) (b:=36902092800) (c:=37026324480) (lo:=1579410911) (mid:=1584849980) (hi:=1589955024) (u:=5439069) (v:=5105044) b0_1152 b1152_2240 (c0 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c576 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36835860480=1582127911 :=
  positive_midpoint (a:=36769751040) (b:=36835860480) (c:=36902092800) (lo:=1579410911) (mid:=1582127911) (hi:=1584849980) (u:=2717000) (v:=2722069) b0_576 b576_1152 (c0 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c320 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36806369280=1580916015 :=
  positive_midpoint (a:=36769751040) (b:=36806369280) (c:=36835860480) (lo:=1579410911) (mid:=1580916015) (hi:=1582127911) (u:=1505104) (v:=1211896) b0_320 b320_576 (c0 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c192 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791623680=1580310186 :=
  positive_midpoint (a:=36769751040) (b:=36791623680) (c:=36806369280) (lo:=1579410911) (mid:=1580310186) (hi:=1580916015) (u:=899275) (v:=605829) b0_192 b192_320 (c0 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c128 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36784496640=1580017085 :=
  positive_midpoint (a:=36769751040) (b:=36784496640) (c:=36791623680) (lo:=1579410911) (mid:=1580017085) (hi:=1580310186) (u:=606174) (v:=293101) b0_128 b128_192 (c0 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c64 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36777246720=1579719157 :=
  positive_midpoint (a:=36769751040) (b:=36777246720) (c:=36784496640) (lo:=1579410911) (mid:=1579719157) (hi:=1580017085) (u:=308246) (v:=297928) b0_64 b64_128 (c0 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c256 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798996480=1580613182 :=
  positive_midpoint (a:=36791623680) (b:=36798996480) (c:=36806369280) (lo:=1580310186) (mid:=1580613182) (hi:=1580916015) (u:=302996) (v:=302833) b192_256 b256_320 (c192 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c448 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36821237760=1581527394 :=
  positive_midpoint (a:=36806369280) (b:=36821237760) (c:=36835860480) (lo:=1580916015) (mid:=1581527394) (hi:=1582127911) (u:=611379) (v:=600517) b320_448 b448_576 (c320 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c384 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36813836113=1581223032 :=
  positive_midpoint (a:=36806369280) (b:=36813836113) (c:=36821237760) (lo:=1580916015) (mid:=1581223032) (hi:=1581527394) (u:=307017) (v:=304362) b320_384 b384_448 (c320 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c512 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36828610560=1581830297 :=
  positive_midpoint (a:=36821237760) (b:=36828610560) (c:=36835860480) (lo:=1581527394) (mid:=1581830297) (hi:=1582127911) (u:=302903) (v:=297614) b448_512 b512_576 (c448 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c896 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36872601600=1583637590 :=
  positive_midpoint (a:=36835860480) (b:=36872601600) (c:=36902092800) (lo:=1582127911) (mid:=1583637590) (hi:=1584849980) (u:=1509679) (v:=1212390) b576_896 b896_1152 (c576 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c768 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36858101760=1583042750 :=
  positive_midpoint (a:=36835860480) (b:=36858101760) (c:=36872601600) (lo:=1582127911) (mid:=1583042750) (hi:=1583637590) (u:=914839) (v:=594840) b576_768 b768_896 (c576 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c704 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36850728960=1582739563 :=
  positive_midpoint (a:=36835860480) (b:=36850728960) (c:=36858101760) (lo:=1582127911) (mid:=1582739563) (hi:=1583042750) (u:=611652) (v:=303187) b576_704 b704_768 (c576 h0 h1) (c768 h0 h1) (by decide) (by decide)
theorem c640 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36843233280=1582431085 :=
  positive_midpoint (a:=36835860480) (b:=36843233280) (c:=36850728960) (lo:=1582127911) (mid:=1582431085) (hi:=1582739563) (u:=303174) (v:=308478) b576_640 b640_704 (c576 h0 h1) (c704 h0 h1) (by decide) (by decide)
theorem c832 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36865351680=1583340016 :=
  positive_midpoint (a:=36858101760) (b:=36865351680) (c:=36872601600) (lo:=1583042750) (mid:=1583340016) (hi:=1583637590) (u:=297266) (v:=297574) b768_832 b832_896 (c768 h0 h1) (c896 h0 h1) (by decide) (by decide)
theorem c1024 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36887347200=1584243894 :=
  positive_midpoint (a:=36872601600) (b:=36887347200) (c:=36902092800) (lo:=1583637590) (mid:=1584243894) (hi:=1584849980) (u:=606304) (v:=606086) b896_1024 b1024_1152 (c896 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c960 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36879974400=1583940646 :=
  positive_midpoint (a:=36872601600) (b:=36879974400) (c:=36887347200) (lo:=1583637590) (mid:=1583940646) (hi:=1584243894) (u:=303056) (v:=303248) b896_960 b960_1024 (c896 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1088 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36894720000=1584546795 :=
  positive_midpoint (a:=36887347200) (b:=36894720000) (c:=36902092800) (lo:=1584243894) (mid:=1584546795) (hi:=1584849980) (u:=302901) (v:=303185) b1024_1088 b1088_1152 (c1024 h0 h1) (c1152 h0 h1) (by decide) (by decide)
theorem c1728 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36967710720=1587547271 :=
  positive_midpoint (a:=36902092800) (b:=36967710720) (c:=37026324480) (lo:=1584849980) (mid:=1587547271) (hi:=1589955024) (u:=2697291) (v:=2407753) b1152_1728 b1728_2240 (c1152 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1472 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36938833920=1586360509 :=
  positive_midpoint (a:=36902092800) (b:=36938833920) (c:=36967710720) (lo:=1584849980) (mid:=1586360509) (hi:=1587547271) (u:=1510529) (v:=1186762) b1152_1472 b1472_1728 (c1152 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1344 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36924211200=1585758889 :=
  positive_midpoint (a:=36902092800) (b:=36924211200) (c:=36938833920) (lo:=1584849980) (mid:=1585758889) (hi:=1586360509) (u:=908909) (v:=601620) b1152_1344 b1344_1472 (c1152 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1280 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36916715520=1585450965 :=
  positive_midpoint (a:=36902092800) (b:=36916715520) (c:=36924211200) (lo:=1584849980) (mid:=1585450965) (hi:=1585758889) (u:=600985) (v:=307924) b1152_1280 b1280_1344 (c1152 h0 h1) (c1344 h0 h1) (by decide) (by decide)
theorem c1216 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36909342720=1585147746 :=
  positive_midpoint (a:=36902092800) (b:=36909342720) (c:=36916715520) (lo:=1584849980) (mid:=1585147746) (hi:=1585450965) (u:=297766) (v:=303219) b1152_1216 b1216_1280 (c1152 h0 h1) (c1280 h0 h1) (by decide) (by decide)
theorem c1408 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36931584000=1586062252 :=
  positive_midpoint (a:=36924211200) (b:=36931584000) (c:=36938833920) (lo:=1585758889) (mid:=1586062252) (hi:=1586360509) (u:=303363) (v:=298257) b1344_1408 b1408_1472 (c1344 h0 h1) (c1472 h0 h1) (by decide) (by decide)
theorem c1600 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36953456640=1586961176 :=
  positive_midpoint (a:=36938833920) (b:=36953456640) (c:=36967710720) (lo:=1586360509) (mid:=1586961176) (hi:=1587547271) (u:=600667) (v:=586095) b1472_1600 b1600_1728 (c1472 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1536 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36946083840=1586658427 :=
  positive_midpoint (a:=36938833920) (b:=36946083840) (c:=36953456640) (lo:=1586360509) (mid:=1586658427) (hi:=1586961176) (u:=297918) (v:=302749) b1472_1536 b1536_1600 (c1472 h0 h1) (c1600 h0 h1) (by decide) (by decide)
theorem c1664 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36960583680=1587254292 :=
  positive_midpoint (a:=36953456640) (b:=36960583680) (c:=36967710720) (lo:=1586961176) (mid:=1587254292) (hi:=1587547271) (u:=293116) (v:=292979) b1600_1664 b1664_1728 (c1600 h0 h1) (c1728 h0 h1) (by decide) (by decide)
theorem c1984 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36997079040=1588752900 :=
  positive_midpoint (a:=36967710720) (b:=36997079040) (c:=37026324480) (lo:=1587547271) (mid:=1588752900) (hi:=1589955024) (u:=1205629) (v:=1202124) b1728_1984 b1984_2240 (c1728 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c1856 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36982456320=1588152508 :=
  positive_midpoint (a:=36967710720) (b:=36982456320) (c:=36997079040) (lo:=1587547271) (mid:=1588152508) (hi:=1588752900) (u:=605237) (v:=600392) b1728_1856 b1856_1984 (c1728 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c1792 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36975206400=1587854998 :=
  positive_midpoint (a:=36967710720) (b:=36975206400) (c:=36982456320) (lo:=1587547271) (mid:=1587854998) (hi:=1588152508) (u:=307727) (v:=297510) b1728_1792 b1792_1856 (c1728 h0 h1) (c1856 h0 h1) (by decide) (by decide)
theorem c1920 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36990045979=1588464196 :=
  positive_midpoint (a:=36982456320) (b:=36990045979) (c:=36997079040) (lo:=1588152508) (mid:=1588464196) (hi:=1588752900) (u:=311688) (v:=288704) b1856_1920 b1920_1984 (c1856 h0 h1) (c1984 h0 h1) (by decide) (by decide)
theorem c2112 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37011578880=1589349113 :=
  positive_midpoint (a:=36997079040) (b:=37011578880) (c:=37026324480) (lo:=1588752900) (mid:=1589349113) (hi:=1589955024) (u:=596213) (v:=605911) b1984_2112 b2112_2240 (c1984 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c2048 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37004328960=1589050944 :=
  positive_midpoint (a:=36997079040) (b:=37004328960) (c:=37011578880) (lo:=1588752900) (mid:=1589050944) (hi:=1589349113) (u:=298044) (v:=298169) b1984_2048 b2048_2112 (c1984 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2176 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37018828800=1589647462 :=
  positive_midpoint (a:=37011578880) (b:=37018828800) (c:=37026324480) (lo:=1589349113) (mid:=1589647462) (hi:=1589955024) (u:=298349) (v:=307562) b2112_2176 b2176_2240 (c2112 h0 h1) (c2240 h0 h1) (by decide) (by decide)
theorem c3328 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37151047680=1595080060 :=
  positive_midpoint (a:=37026324480) (b:=37151047680) (c:=37273067520) (lo:=1589955024) (mid:=1595080060) (hi:=1600093325) (u:=5125036) (v:=5013265) b2240_3328 b3328_4388 (c2240 h0 h1) (c4388 h0 h1) (by decide) (by decide)
theorem c2816 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37092802560=1592687104 :=
  positive_midpoint (a:=37026324480) (b:=37092802560) (c:=37151047680) (lo:=1589955024) (mid:=1592687104) (hi:=1595080060) (u:=2732080) (v:=2392956) b2240_2816 b2816_3328 (c2240 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2560 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37063434240=1591479755 :=
  positive_midpoint (a:=37026324480) (b:=37063434240) (c:=37092802560) (lo:=1589955024) (mid:=1591479755) (hi:=1592687104) (u:=1524731) (v:=1207349) b2240_2560 b2560_2816 (c2240 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2432 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37048320000=1590859066 :=
  positive_midpoint (a:=37026324480) (b:=37048320000) (c:=37063434240) (lo:=1589955024) (mid:=1590859066) (hi:=1591479755) (u:=904042) (v:=620689) b2240_2432 b2432_2560 (c2240 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2368 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37040947200=1590555878 :=
  positive_midpoint (a:=37026324480) (b:=37040947200) (c:=37048320000) (lo:=1589955024) (mid:=1590555878) (hi:=1590859066) (u:=600854) (v:=303188) b2240_2368 b2368_2432 (c2240 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2304 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37033451520=1590248251 :=
  positive_midpoint (a:=37026324480) (b:=37033451520) (c:=37040947200) (lo:=1589955024) (mid:=1590248251) (hi:=1590555878) (u:=293227) (v:=307627) b2240_2304 b2304_2368 (c2240 h0 h1) (c2368 h0 h1) (by decide) (by decide)
theorem c2496 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37055692800=1591161873 :=
  positive_midpoint (a:=37048320000) (b:=37055692800) (c:=37063434240) (lo:=1590859066) (mid:=1591161873) (hi:=1591479755) (u:=302807) (v:=317882) b2432_2496 b2496_2560 (c2432 h0 h1) (c2560 h0 h1) (by decide) (by decide)
theorem c2688 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37078056960=1592080716 :=
  positive_midpoint (a:=37063434240) (b:=37078056960) (c:=37092802560) (lo:=1591479755) (mid:=1592080716) (hi:=1592687104) (u:=600961) (v:=606388) b2560_2688 b2688_2816 (c2560 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c2624 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37070807040=1591782662 :=
  positive_midpoint (a:=37063434240) (b:=37070807040) (c:=37078056960) (lo:=1591479755) (mid:=1591782662) (hi:=1592080716) (u:=302907) (v:=298054) b2560_2624 b2624_2688 (c2560 h0 h1) (c2688 h0 h1) (by decide) (by decide)
theorem c2752 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37085429760=1592383935 :=
  positive_midpoint (a:=37078056960) (b:=37085429760) (c:=37092802560) (lo:=1592080716) (mid:=1592383935) (hi:=1592687104) (u:=303219) (v:=303169) b2688_2752 b2752_2816 (c2688 h0 h1) (c2816 h0 h1) (by decide) (by decide)
theorem c3072 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37121925120=1593883416 :=
  positive_midpoint (a:=37092802560) (b:=37121925120) (c:=37151047680) (lo:=1592687104) (mid:=1593883416) (hi:=1595080060) (u:=1196312) (v:=1196644) b2816_3072 b3072_3328 (c2816 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c2944 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37107548160=1593293366 :=
  positive_midpoint (a:=37092802560) (b:=37107548160) (c:=37121925120) (lo:=1592687104) (mid:=1593293366) (hi:=1593883416) (u:=606262) (v:=590050) b2816_2944 b2944_3072 (c2816 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c2880 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37100175360=1592990002 :=
  positive_midpoint (a:=37092802560) (b:=37100175360) (c:=37107548160) (lo:=1592687104) (mid:=1592990002) (hi:=1593293366) (u:=302898) (v:=303364) b2816_2880 b2880_2944 (c2816 h0 h1) (c2944 h0 h1) (by decide) (by decide)
theorem c3008 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37115043840=1593601170 :=
  positive_midpoint (a:=37107548160) (b:=37115043840) (c:=37121925120) (lo:=1593293366) (mid:=1593601170) (hi:=1593883416) (u:=307804) (v:=282246) b2944_3008 b3008_3072 (c2944 h0 h1) (c3072 h0 h1) (by decide) (by decide)
theorem c3200 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37136793600=1594494325 :=
  positive_midpoint (a:=37121925120) (b:=37136793600) (c:=37151047680) (lo:=1593883416) (mid:=1594494325) (hi:=1595080060) (u:=610909) (v:=585735) b3072_3200 b3200_3328 (c3072 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3136 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37129297920=1594186228 :=
  positive_midpoint (a:=37121925120) (b:=37129297920) (c:=37136793600) (lo:=1593883416) (mid:=1594186228) (hi:=1594494325) (u:=302812) (v:=308097) b3072_3136 b3136_3200 (c3072 h0 h1) (c3200 h0 h1) (by decide) (by decide)
theorem c3264 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37144166400=1594797017 :=
  positive_midpoint (a:=37136793600) (b:=37144166400) (c:=37151047680) (lo:=1594494325) (mid:=1594797017) (hi:=1595080060) (u:=302692) (v:=283043) b3200_3264 b3264_3328 (c3200 h0 h1) (c3328 h0 h1) (by decide) (by decide)
theorem c3904 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37216419840=1597765744 :=
  positive_midpoint (a:=37151047680) (b:=37216419840) (c:=37273067520) (lo:=1595080060) (mid:=1597765744) (hi:=1600093325) (u:=2685684) (v:=2327581) b3328_3904 b3904_4388 (c3328 h0 h1) (c4388 h0 h1) (by decide) (by decide)
theorem c3648 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37187543040=1596579224 :=
  positive_midpoint (a:=37151047680) (b:=37187543040) (c:=37216419840) (lo:=1595080060) (mid:=1596579224) (hi:=1597765744) (u:=1499164) (v:=1186520) b3328_3648 b3648_3904 (c3328 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3520 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37173166080=1595988579 :=
  positive_midpoint (a:=37151047680) (b:=37173166080) (c:=37187543040) (lo:=1595080060) (mid:=1595988579) (hi:=1596579224) (u:=908519) (v:=590645) b3328_3520 b3520_3648 (c3328 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3456 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37166016881=1595695264 :=
  positive_midpoint (a:=37151047680) (b:=37166016881) (c:=37173166080) (lo:=1595080060) (mid:=1595695264) (hi:=1595988579) (u:=615204) (v:=293315) b3328_3456 b3456_3520 (c3328 h0 h1) (c3520 h0 h1) (by decide) (by decide)
theorem c3392 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37158543360=1595388294 :=
  positive_midpoint (a:=37151047680) (b:=37158543360) (c:=37166016881) (lo:=1595080060) (mid:=1595388294) (hi:=1595695264) (u:=308234) (v:=306970) b3328_3392 b3392_3456 (c3328 h0 h1) (c3456 h0 h1) (by decide) (by decide)
theorem c3584 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37180293120=1596281248 :=
  positive_midpoint (a:=37173166080) (b:=37180293120) (c:=37187543040) (lo:=1595988579) (mid:=1596281248) (hi:=1596579224) (u:=292669) (v:=297976) b3520_3584 b3584_3648 (c3520 h0 h1) (c3648 h0 h1) (by decide) (by decide)
theorem c3776 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37202042880=1597175117 :=
  positive_midpoint (a:=37187543040) (b:=37202042880) (c:=37216419840) (lo:=1596579224) (mid:=1597175117) (hi:=1597765744) (u:=595893) (v:=590627) b3648_3776 b3776_3904 (c3648 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c3712 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37195038720=1596886738 :=
  positive_midpoint (a:=37187543040) (b:=37195038720) (c:=37202042880) (lo:=1596579224) (mid:=1596886738) (hi:=1597175117) (u:=307514) (v:=288379) b3648_3712 b3712_3776 (c3648 h0 h1) (c3776 h0 h1) (by decide) (by decide)
theorem c3840 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37209047040=1597462874 :=
  positive_midpoint (a:=37202042880) (b:=37209047040) (c:=37216419840) (lo:=1597175117) (mid:=1597462874) (hi:=1597765744) (u:=287757) (v:=302870) b3776_3840 b3840_3904 (c3776 h0 h1) (c3904 h0 h1) (by decide) (by decide)
theorem c4160 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37245788160=1598972830 :=
  positive_midpoint (a:=37216419840) (b:=37245788160) (c:=37273067520) (lo:=1597765744) (mid:=1598972830) (hi:=1600093325) (u:=1207086) (v:=1120495) b3904_4160 b4160_4388 (c3904 h0 h1) (c4388 h0 h1) (by decide) (by decide)
theorem c4032 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37231411200=1598381729 :=
  positive_midpoint (a:=37216419840) (b:=37231411200) (c:=37245788160) (lo:=1597765744) (mid:=1598381729) (hi:=1598972830) (u:=615985) (v:=591101) b3904_4032 b4032_4160 (c3904 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c3968 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37224038400=1598078913 :=
  positive_midpoint (a:=37216419840) (b:=37224038400) (c:=37231411200) (lo:=1597765744) (mid:=1598078913) (hi:=1598381729) (u:=313169) (v:=302816) b3904_3968 b3968_4032 (c3904 h0 h1) (c4032 h0 h1) (by decide) (by decide)
theorem c4096 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37238906880=1598690083 :=
  positive_midpoint (a:=37231411200) (b:=37238906880) (c:=37245788160) (lo:=1598381729) (mid:=1598690083) (hi:=1598972830) (u:=308354) (v:=282747) b4032_4096 b4096_4160 (c4032 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4288 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37261148160=1599603700 :=
  positive_midpoint (a:=37245788160) (b:=37261148160) (c:=37273067520) (lo:=1598972830) (mid:=1599603700) (hi:=1600093325) (u:=630870) (v:=489625) b4160_4288 b4288_4388 (c4160 h0 h1) (c4388 h0 h1) (by decide) (by decide)
theorem c4224 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37253406720=1599285579 :=
  positive_midpoint (a:=37245788160) (b:=37253406720) (c:=37261148160) (lo:=1598972830) (mid:=1599285579) (hi:=1599603700) (u:=312749) (v:=318121) b4160_4224 b4224_4288 (c4160 h0 h1) (c4288 h0 h1) (by decide) (by decide)
theorem c4352 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 37268889600=1599921951 :=
  positive_midpoint (a:=37261148160) (b:=37268889600) (c:=37273067520) (lo:=1599603700) (mid:=1599921951) (hi:=1600093325) (u:=318251) (v:=171374) b4288_4352 b4352_4388 (c4288 h0 h1) (c4388 h0 h1) (by decide) (by decide)
end ConfirmedCensus36769751040To37273067520
