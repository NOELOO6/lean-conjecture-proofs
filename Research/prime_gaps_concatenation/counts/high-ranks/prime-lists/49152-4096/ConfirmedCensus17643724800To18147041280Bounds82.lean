module
public import PrimeBatchCensus
import PositiveBatch18144829440To18145560054
import PositiveBatch18145560054To18146304000
import PositiveBatch18146304000To18146918400
import PositiveBatch18146918400To18147041280
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem delta5248 : Nat.count Nat.Prime 18144829440+5157 ≤ Nat.count Nat.Prime 18144952320 := PositiveBatch18144829440To18145560054.bound0
theorem delta5249 : Nat.count Nat.Prime 18144952320+5324 ≤ Nat.count Nat.Prime 18145075200 := PositiveBatch18144829440To18145560054.bound1
theorem delta5250 : Nat.count Nat.Prime 18145075200+996 ≤ Nat.count Nat.Prime 18145099100 := PositiveBatch18144829440To18145560054.bound2
theorem delta5251 : Nat.count Nat.Prime 18145099100+4197 ≤ Nat.count Nat.Prime 18145198080 := PositiveBatch18144829440To18145560054.bound3
theorem delta5252 : Nat.count Nat.Prime 18145198080+4161 ≤ Nat.count Nat.Prime 18145296649 := PositiveBatch18144829440To18145560054.bound4
theorem delta5253 : Nat.count Nat.Prime 18145296649+1004 ≤ Nat.count Nat.Prime 18145320960 := PositiveBatch18144829440To18145560054.bound5
theorem delta5254 : Nat.count Nat.Prime 18145320960+5130 ≤ Nat.count Nat.Prime 18145443840 := PositiveBatch18144829440To18145560054.bound6
theorem delta5255 : Nat.count Nat.Prime 18145443840+4884 ≤ Nat.count Nat.Prime 18145560054 := PositiveBatch18144829440To18145560054.bound7
theorem delta5256 : Nat.count Nat.Prime 18145560054+268 ≤ Nat.count Nat.Prime 18145566720 := PositiveBatch18145560054To18146304000.bound0
theorem delta5257 : Nat.count Nat.Prime 18145566720+5269 ≤ Nat.count Nat.Prime 18145689600 := PositiveBatch18145560054To18146304000.bound1
theorem delta5258 : Nat.count Nat.Prime 18145689600+2840 ≤ Nat.count Nat.Prime 18145757613 := PositiveBatch18145560054To18146304000.bound2
theorem delta5259 : Nat.count Nat.Prime 18145757613+2333 ≤ Nat.count Nat.Prime 18145812480 := PositiveBatch18145560054To18146304000.bound3
theorem delta5260 : Nat.count Nat.Prime 18145812480+5195 ≤ Nat.count Nat.Prime 18145935360 := PositiveBatch18145560054To18146304000.bound4
theorem delta5261 : Nat.count Nat.Prime 18145935360+5249 ≤ Nat.count Nat.Prime 18146058240 := PositiveBatch18145560054To18146304000.bound5
theorem delta5262 : Nat.count Nat.Prime 18146058240+5138 ≤ Nat.count Nat.Prime 18146181120 := PositiveBatch18145560054To18146304000.bound6
theorem delta5263 : Nat.count Nat.Prime 18146181120+5153 ≤ Nat.count Nat.Prime 18146304000 := PositiveBatch18145560054To18146304000.bound7
theorem delta5264 : Nat.count Nat.Prime 18146304000+5130 ≤ Nat.count Nat.Prime 18146426880 := PositiveBatch18146304000To18146918400.bound0
theorem delta5265 : Nat.count Nat.Prime 18146426880+5091 ≤ Nat.count Nat.Prime 18146547892 := PositiveBatch18146304000To18146918400.bound1
theorem delta5266 : Nat.count Nat.Prime 18146547892+78 ≤ Nat.count Nat.Prime 18146549760 := PositiveBatch18146304000To18146918400.bound2
theorem delta5267 : Nat.count Nat.Prime 18146549760+5186 ≤ Nat.count Nat.Prime 18146672640 := PositiveBatch18146304000To18146918400.bound3
theorem delta5268 : Nat.count Nat.Prime 18146672640+3097 ≤ Nat.count Nat.Prime 18146745472 := PositiveBatch18146304000To18146918400.bound4
theorem delta5269 : Nat.count Nat.Prime 18146745472+2112 ≤ Nat.count Nat.Prime 18146795520 := PositiveBatch18146304000To18146918400.bound5
theorem delta5270 : Nat.count Nat.Prime 18146795520+3456 ≤ Nat.count Nat.Prime 18146877195 := PositiveBatch18146304000To18146918400.bound6
theorem delta5271 : Nat.count Nat.Prime 18146877195+1716 ≤ Nat.count Nat.Prime 18146918400 := PositiveBatch18146304000To18146918400.bound7
theorem delta5272 : Nat.count Nat.Prime 18146918400+5199 ≤ Nat.count Nat.Prime 18147041280 := PositiveBatch18146918400To18147041280.bound0
theorem b5248_5250 : Nat.count Nat.Prime 18144829440+10481 ≤ Nat.count Nat.Prime 18145075200 :=
  join_positive_delta (a:=18144829440) (b:=18144952320) (c:=18145075200) (u:=5157) (v:=5324) (w:=10481) delta5248 delta5249 (by decide)
theorem b5250_5252 : Nat.count Nat.Prime 18145075200+5193 ≤ Nat.count Nat.Prime 18145198080 :=
  join_positive_delta (a:=18145075200) (b:=18145099100) (c:=18145198080) (u:=996) (v:=4197) (w:=5193) delta5250 delta5251 (by decide)
theorem b5248_5252 : Nat.count Nat.Prime 18144829440+15674 ≤ Nat.count Nat.Prime 18145198080 :=
  join_positive_delta (a:=18144829440) (b:=18145075200) (c:=18145198080) (u:=10481) (v:=5193) (w:=15674) b5248_5250 b5250_5252 (by decide)
theorem b5252_5254 : Nat.count Nat.Prime 18145198080+5165 ≤ Nat.count Nat.Prime 18145320960 :=
  join_positive_delta (a:=18145198080) (b:=18145296649) (c:=18145320960) (u:=4161) (v:=1004) (w:=5165) delta5252 delta5253 (by decide)
theorem b5252_5255 : Nat.count Nat.Prime 18145198080+10295 ≤ Nat.count Nat.Prime 18145443840 :=
  join_positive_delta (a:=18145198080) (b:=18145320960) (c:=18145443840) (u:=5165) (v:=5130) (w:=10295) b5252_5254 delta5254 (by decide)
theorem b5248_5255 : Nat.count Nat.Prime 18144829440+25969 ≤ Nat.count Nat.Prime 18145443840 :=
  join_positive_delta (a:=18144829440) (b:=18145198080) (c:=18145443840) (u:=15674) (v:=10295) (w:=25969) b5248_5252 b5252_5255 (by decide)
theorem b5255_5257 : Nat.count Nat.Prime 18145443840+5152 ≤ Nat.count Nat.Prime 18145566720 :=
  join_positive_delta (a:=18145443840) (b:=18145560054) (c:=18145566720) (u:=4884) (v:=268) (w:=5152) delta5255 delta5256 (by decide)
theorem b5255_5258 : Nat.count Nat.Prime 18145443840+10421 ≤ Nat.count Nat.Prime 18145689600 :=
  join_positive_delta (a:=18145443840) (b:=18145566720) (c:=18145689600) (u:=5152) (v:=5269) (w:=10421) b5255_5257 delta5257 (by decide)
theorem b5258_5260 : Nat.count Nat.Prime 18145689600+5173 ≤ Nat.count Nat.Prime 18145812480 :=
  join_positive_delta (a:=18145689600) (b:=18145757613) (c:=18145812480) (u:=2840) (v:=2333) (w:=5173) delta5258 delta5259 (by decide)
theorem b5258_5261 : Nat.count Nat.Prime 18145689600+10368 ≤ Nat.count Nat.Prime 18145935360 :=
  join_positive_delta (a:=18145689600) (b:=18145812480) (c:=18145935360) (u:=5173) (v:=5195) (w:=10368) b5258_5260 delta5260 (by decide)
theorem b5255_5261 : Nat.count Nat.Prime 18145443840+20789 ≤ Nat.count Nat.Prime 18145935360 :=
  join_positive_delta (a:=18145443840) (b:=18145689600) (c:=18145935360) (u:=10421) (v:=10368) (w:=20789) b5255_5258 b5258_5261 (by decide)
theorem b5248_5261 : Nat.count Nat.Prime 18144829440+46758 ≤ Nat.count Nat.Prime 18145935360 :=
  join_positive_delta (a:=18144829440) (b:=18145443840) (c:=18145935360) (u:=25969) (v:=20789) (w:=46758) b5248_5255 b5255_5261 (by decide)
theorem b5261_5263 : Nat.count Nat.Prime 18145935360+10387 ≤ Nat.count Nat.Prime 18146181120 :=
  join_positive_delta (a:=18145935360) (b:=18146058240) (c:=18146181120) (u:=5249) (v:=5138) (w:=10387) delta5261 delta5262 (by decide)
theorem b5261_5264 : Nat.count Nat.Prime 18145935360+15540 ≤ Nat.count Nat.Prime 18146304000 :=
  join_positive_delta (a:=18145935360) (b:=18146181120) (c:=18146304000) (u:=10387) (v:=5153) (w:=15540) b5261_5263 delta5263 (by decide)
theorem b5264_5266 : Nat.count Nat.Prime 18146304000+10221 ≤ Nat.count Nat.Prime 18146547892 :=
  join_positive_delta (a:=18146304000) (b:=18146426880) (c:=18146547892) (u:=5130) (v:=5091) (w:=10221) delta5264 delta5265 (by decide)
theorem b5264_5267 : Nat.count Nat.Prime 18146304000+10299 ≤ Nat.count Nat.Prime 18146549760 :=
  join_positive_delta (a:=18146304000) (b:=18146547892) (c:=18146549760) (u:=10221) (v:=78) (w:=10299) b5264_5266 delta5266 (by decide)
theorem b5261_5267 : Nat.count Nat.Prime 18145935360+25839 ≤ Nat.count Nat.Prime 18146549760 :=
  join_positive_delta (a:=18145935360) (b:=18146304000) (c:=18146549760) (u:=15540) (v:=10299) (w:=25839) b5261_5264 b5264_5267 (by decide)
theorem b5267_5269 : Nat.count Nat.Prime 18146549760+8283 ≤ Nat.count Nat.Prime 18146745472 :=
  join_positive_delta (a:=18146549760) (b:=18146672640) (c:=18146745472) (u:=5186) (v:=3097) (w:=8283) delta5267 delta5268 (by decide)
theorem b5267_5270 : Nat.count Nat.Prime 18146549760+10395 ≤ Nat.count Nat.Prime 18146795520 :=
  join_positive_delta (a:=18146549760) (b:=18146745472) (c:=18146795520) (u:=8283) (v:=2112) (w:=10395) b5267_5269 delta5269 (by decide)
theorem b5270_5272 : Nat.count Nat.Prime 18146795520+5172 ≤ Nat.count Nat.Prime 18146918400 :=
  join_positive_delta (a:=18146795520) (b:=18146877195) (c:=18146918400) (u:=3456) (v:=1716) (w:=5172) delta5270 delta5271 (by decide)
theorem b5270_5273 : Nat.count Nat.Prime 18146795520+10371 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18146795520) (b:=18146918400) (c:=18147041280) (u:=5172) (v:=5199) (w:=10371) b5270_5272 delta5272 (by decide)
theorem b5267_5273 : Nat.count Nat.Prime 18146549760+20766 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18146549760) (b:=18146795520) (c:=18147041280) (u:=10395) (v:=10371) (w:=20766) b5267_5270 b5270_5273 (by decide)
theorem b5261_5273 : Nat.count Nat.Prime 18145935360+46605 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18145935360) (b:=18146549760) (c:=18147041280) (u:=25839) (v:=20766) (w:=46605) b5261_5267 b5267_5273 (by decide)
theorem b5248_5273 : Nat.count Nat.Prime 18144829440+93363 ≤ Nat.count Nat.Prime 18147041280 :=
  join_positive_delta (a:=18144829440) (b:=18145935360) (c:=18147041280) (u:=46758) (v:=46605) (w:=93363) b5248_5261 b5261_5273 (by decide)
end ConfirmedCensus17643724800To18147041280
