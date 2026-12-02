module
public import PrimeBatchCensus
import PositiveBatch20660428800To20661411840
import PositiveBatch20661411840To20662272000
import PositiveBatch20662272000To20663132160
import PositiveBatch20663132160To20663623680
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem delta4992 : Nat.count Nat.Prime 20660551680+5206 ≤ Nat.count Nat.Prime 20660674560 := PositiveBatch20660428800To20661411840.bound1
theorem delta4993 : Nat.count Nat.Prime 20660674560+5094 ≤ Nat.count Nat.Prime 20660797440 := PositiveBatch20660428800To20661411840.bound2
theorem delta4994 : Nat.count Nat.Prime 20660797440+5230 ≤ Nat.count Nat.Prime 20660920320 := PositiveBatch20660428800To20661411840.bound3
theorem delta4995 : Nat.count Nat.Prime 20660920320+5166 ≤ Nat.count Nat.Prime 20661043200 := PositiveBatch20660428800To20661411840.bound4
theorem delta4996 : Nat.count Nat.Prime 20661043200+5231 ≤ Nat.count Nat.Prime 20661166080 := PositiveBatch20660428800To20661411840.bound5
theorem delta4997 : Nat.count Nat.Prime 20661166080+5216 ≤ Nat.count Nat.Prime 20661288960 := PositiveBatch20660428800To20661411840.bound6
theorem delta4998 : Nat.count Nat.Prime 20661288960+5117 ≤ Nat.count Nat.Prime 20661411840 := PositiveBatch20660428800To20661411840.bound7
theorem delta4999 : Nat.count Nat.Prime 20661411840+5178 ≤ Nat.count Nat.Prime 20661534720 := PositiveBatch20661411840To20662272000.bound0
theorem delta5000 : Nat.count Nat.Prime 20661534720+275 ≤ Nat.count Nat.Prime 20661541228 := PositiveBatch20661411840To20662272000.bound1
theorem delta5001 : Nat.count Nat.Prime 20661541228+4945 ≤ Nat.count Nat.Prime 20661657600 := PositiveBatch20661411840To20662272000.bound2
theorem delta5002 : Nat.count Nat.Prime 20661657600+5170 ≤ Nat.count Nat.Prime 20661780480 := PositiveBatch20661411840To20662272000.bound3
theorem delta5003 : Nat.count Nat.Prime 20661780480+5152 ≤ Nat.count Nat.Prime 20661903360 := PositiveBatch20661411840To20662272000.bound4
theorem delta5004 : Nat.count Nat.Prime 20661903360+5142 ≤ Nat.count Nat.Prime 20662026240 := PositiveBatch20661411840To20662272000.bound5
theorem delta5005 : Nat.count Nat.Prime 20662026240+5130 ≤ Nat.count Nat.Prime 20662149120 := PositiveBatch20661411840To20662272000.bound6
theorem delta5006 : Nat.count Nat.Prime 20662149120+5098 ≤ Nat.count Nat.Prime 20662272000 := PositiveBatch20661411840To20662272000.bound7
theorem delta5007 : Nat.count Nat.Prime 20662272000+5239 ≤ Nat.count Nat.Prime 20662394880 := PositiveBatch20662272000To20663132160.bound0
theorem delta5008 : Nat.count Nat.Prime 20662394880+7 ≤ Nat.count Nat.Prime 20662395061 := PositiveBatch20662272000To20663132160.bound1
theorem delta5009 : Nat.count Nat.Prime 20662395061+5179 ≤ Nat.count Nat.Prime 20662517760 := PositiveBatch20662272000To20663132160.bound2
theorem delta5010 : Nat.count Nat.Prime 20662517760+5093 ≤ Nat.count Nat.Prime 20662640640 := PositiveBatch20662272000To20663132160.bound3
theorem delta5011 : Nat.count Nat.Prime 20662640640+5176 ≤ Nat.count Nat.Prime 20662763520 := PositiveBatch20662272000To20663132160.bound4
theorem delta5012 : Nat.count Nat.Prime 20662763520+5143 ≤ Nat.count Nat.Prime 20662886400 := PositiveBatch20662272000To20663132160.bound5
theorem delta5013 : Nat.count Nat.Prime 20662886400+5174 ≤ Nat.count Nat.Prime 20663009280 := PositiveBatch20662272000To20663132160.bound6
theorem delta5014 : Nat.count Nat.Prime 20663009280+5140 ≤ Nat.count Nat.Prime 20663132160 := PositiveBatch20662272000To20663132160.bound7
theorem delta5015 : Nat.count Nat.Prime 20663132160+1327 ≤ Nat.count Nat.Prime 20663163572 := PositiveBatch20663132160To20663623680.bound0
theorem delta5016 : Nat.count Nat.Prime 20663163572+3743 ≤ Nat.count Nat.Prime 20663255040 := PositiveBatch20663132160To20663623680.bound1
theorem delta5017 : Nat.count Nat.Prime 20663255040+5151 ≤ Nat.count Nat.Prime 20663377920 := PositiveBatch20663132160To20663623680.bound2
theorem delta5018 : Nat.count Nat.Prime 20663377920+5114 ≤ Nat.count Nat.Prime 20663500800 := PositiveBatch20663132160To20663623680.bound3
theorem delta5019 : Nat.count Nat.Prime 20663500800+5163 ≤ Nat.count Nat.Prime 20663623680 := PositiveBatch20663132160To20663623680.bound4
theorem b4992_4994 : Nat.count Nat.Prime 20660551680+10300 ≤ Nat.count Nat.Prime 20660797440 :=
  join_positive_delta (a:=20660551680) (b:=20660674560) (c:=20660797440) (u:=5206) (v:=5094) (w:=10300) delta4992 delta4993 (by decide)
theorem b4994_4996 : Nat.count Nat.Prime 20660797440+10396 ≤ Nat.count Nat.Prime 20661043200 :=
  join_positive_delta (a:=20660797440) (b:=20660920320) (c:=20661043200) (u:=5230) (v:=5166) (w:=10396) delta4994 delta4995 (by decide)
theorem b4992_4996 : Nat.count Nat.Prime 20660551680+20696 ≤ Nat.count Nat.Prime 20661043200 :=
  join_positive_delta (a:=20660551680) (b:=20660797440) (c:=20661043200) (u:=10300) (v:=10396) (w:=20696) b4992_4994 b4994_4996 (by decide)
theorem b4996_4998 : Nat.count Nat.Prime 20661043200+10447 ≤ Nat.count Nat.Prime 20661288960 :=
  join_positive_delta (a:=20661043200) (b:=20661166080) (c:=20661288960) (u:=5231) (v:=5216) (w:=10447) delta4996 delta4997 (by decide)
theorem b4996_4999 : Nat.count Nat.Prime 20661043200+15564 ≤ Nat.count Nat.Prime 20661411840 :=
  join_positive_delta (a:=20661043200) (b:=20661288960) (c:=20661411840) (u:=10447) (v:=5117) (w:=15564) b4996_4998 delta4998 (by decide)
theorem b4992_4999 : Nat.count Nat.Prime 20660551680+36260 ≤ Nat.count Nat.Prime 20661411840 :=
  join_positive_delta (a:=20660551680) (b:=20661043200) (c:=20661411840) (u:=20696) (v:=15564) (w:=36260) b4992_4996 b4996_4999 (by decide)
theorem b4999_5001 : Nat.count Nat.Prime 20661411840+5453 ≤ Nat.count Nat.Prime 20661541228 :=
  join_positive_delta (a:=20661411840) (b:=20661534720) (c:=20661541228) (u:=5178) (v:=275) (w:=5453) delta4999 delta5000 (by decide)
theorem b5001_5003 : Nat.count Nat.Prime 20661541228+10115 ≤ Nat.count Nat.Prime 20661780480 :=
  join_positive_delta (a:=20661541228) (b:=20661657600) (c:=20661780480) (u:=4945) (v:=5170) (w:=10115) delta5001 delta5002 (by decide)
theorem b4999_5003 : Nat.count Nat.Prime 20661411840+15568 ≤ Nat.count Nat.Prime 20661780480 :=
  join_positive_delta (a:=20661411840) (b:=20661541228) (c:=20661780480) (u:=5453) (v:=10115) (w:=15568) b4999_5001 b5001_5003 (by decide)
theorem b5003_5005 : Nat.count Nat.Prime 20661780480+10294 ≤ Nat.count Nat.Prime 20662026240 :=
  join_positive_delta (a:=20661780480) (b:=20661903360) (c:=20662026240) (u:=5152) (v:=5142) (w:=10294) delta5003 delta5004 (by decide)
theorem b5003_5006 : Nat.count Nat.Prime 20661780480+15424 ≤ Nat.count Nat.Prime 20662149120 :=
  join_positive_delta (a:=20661780480) (b:=20662026240) (c:=20662149120) (u:=10294) (v:=5130) (w:=15424) b5003_5005 delta5005 (by decide)
theorem b4999_5006 : Nat.count Nat.Prime 20661411840+30992 ≤ Nat.count Nat.Prime 20662149120 :=
  join_positive_delta (a:=20661411840) (b:=20661780480) (c:=20662149120) (u:=15568) (v:=15424) (w:=30992) b4999_5003 b5003_5006 (by decide)
theorem b4992_5006 : Nat.count Nat.Prime 20660551680+67252 ≤ Nat.count Nat.Prime 20662149120 :=
  join_positive_delta (a:=20660551680) (b:=20661411840) (c:=20662149120) (u:=36260) (v:=30992) (w:=67252) b4992_4999 b4999_5006 (by decide)
theorem b5006_5008 : Nat.count Nat.Prime 20662149120+10337 ≤ Nat.count Nat.Prime 20662394880 :=
  join_positive_delta (a:=20662149120) (b:=20662272000) (c:=20662394880) (u:=5098) (v:=5239) (w:=10337) delta5006 delta5007 (by decide)
theorem b5008_5010 : Nat.count Nat.Prime 20662394880+5186 ≤ Nat.count Nat.Prime 20662517760 :=
  join_positive_delta (a:=20662394880) (b:=20662395061) (c:=20662517760) (u:=7) (v:=5179) (w:=5186) delta5008 delta5009 (by decide)
theorem b5006_5010 : Nat.count Nat.Prime 20662149120+15523 ≤ Nat.count Nat.Prime 20662517760 :=
  join_positive_delta (a:=20662149120) (b:=20662394880) (c:=20662517760) (u:=10337) (v:=5186) (w:=15523) b5006_5008 b5008_5010 (by decide)
theorem b5010_5012 : Nat.count Nat.Prime 20662517760+10269 ≤ Nat.count Nat.Prime 20662763520 :=
  join_positive_delta (a:=20662517760) (b:=20662640640) (c:=20662763520) (u:=5093) (v:=5176) (w:=10269) delta5010 delta5011 (by decide)
theorem b5010_5013 : Nat.count Nat.Prime 20662517760+15412 ≤ Nat.count Nat.Prime 20662886400 :=
  join_positive_delta (a:=20662517760) (b:=20662763520) (c:=20662886400) (u:=10269) (v:=5143) (w:=15412) b5010_5012 delta5012 (by decide)
theorem b5006_5013 : Nat.count Nat.Prime 20662149120+30935 ≤ Nat.count Nat.Prime 20662886400 :=
  join_positive_delta (a:=20662149120) (b:=20662517760) (c:=20662886400) (u:=15523) (v:=15412) (w:=30935) b5006_5010 b5010_5013 (by decide)
theorem b5013_5015 : Nat.count Nat.Prime 20662886400+10314 ≤ Nat.count Nat.Prime 20663132160 :=
  join_positive_delta (a:=20662886400) (b:=20663009280) (c:=20663132160) (u:=5174) (v:=5140) (w:=10314) delta5013 delta5014 (by decide)
theorem b5015_5017 : Nat.count Nat.Prime 20663132160+5070 ≤ Nat.count Nat.Prime 20663255040 :=
  join_positive_delta (a:=20663132160) (b:=20663163572) (c:=20663255040) (u:=1327) (v:=3743) (w:=5070) delta5015 delta5016 (by decide)
theorem b5013_5017 : Nat.count Nat.Prime 20662886400+15384 ≤ Nat.count Nat.Prime 20663255040 :=
  join_positive_delta (a:=20662886400) (b:=20663132160) (c:=20663255040) (u:=10314) (v:=5070) (w:=15384) b5013_5015 b5015_5017 (by decide)
theorem b5017_5019 : Nat.count Nat.Prime 20663255040+10265 ≤ Nat.count Nat.Prime 20663500800 :=
  join_positive_delta (a:=20663255040) (b:=20663377920) (c:=20663500800) (u:=5151) (v:=5114) (w:=10265) delta5017 delta5018 (by decide)
theorem b5017_5020 : Nat.count Nat.Prime 20663255040+15428 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20663255040) (b:=20663500800) (c:=20663623680) (u:=10265) (v:=5163) (w:=15428) b5017_5019 delta5019 (by decide)
theorem b5013_5020 : Nat.count Nat.Prime 20662886400+30812 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20662886400) (b:=20663255040) (c:=20663623680) (u:=15384) (v:=15428) (w:=30812) b5013_5017 b5017_5020 (by decide)
theorem b5006_5020 : Nat.count Nat.Prime 20662149120+61747 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20662149120) (b:=20662886400) (c:=20663623680) (u:=30935) (v:=30812) (w:=61747) b5006_5013 b5013_5020 (by decide)
theorem b4992_5020 : Nat.count Nat.Prime 20660551680+128999 ≤ Nat.count Nat.Prime 20663623680 :=
  join_positive_delta (a:=20660551680) (b:=20662149120) (c:=20663623680) (u:=67252) (v:=61747) (w:=128999) b4992_5006 b5006_5020 (by decide)
end ConfirmedCensus20160307200To20663623680
