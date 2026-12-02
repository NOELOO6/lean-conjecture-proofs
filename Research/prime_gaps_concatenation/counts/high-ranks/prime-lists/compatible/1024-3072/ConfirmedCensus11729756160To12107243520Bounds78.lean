module
public import PrimeBatchCensus
import PositiveBatch12106259057To12106786702
import PositiveBatch12106786702To12107243520
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11729756160To12107243520
theorem delta4992 : Nat.count Nat.Prime 12106752000+1517 ≤ Nat.count Nat.Prime 12106786702 := PositiveBatch12106259057To12106786702.bound7
theorem delta4993 : Nat.count Nat.Prime 12106786702+3756 ≤ Nat.count Nat.Prime 12106874880 := PositiveBatch12106786702To12107243520.bound0
theorem delta4994 : Nat.count Nat.Prime 12106874880+3724 ≤ Nat.count Nat.Prime 12106962594 := PositiveBatch12106786702To12107243520.bound1
theorem delta4995 : Nat.count Nat.Prime 12106962594+1531 ≤ Nat.count Nat.Prime 12106997760 := PositiveBatch12106786702To12107243520.bound2
theorem delta4996 : Nat.count Nat.Prime 12106997760+4752 ≤ Nat.count Nat.Prime 12107109174 := PositiveBatch12106786702To12107243520.bound3
theorem delta4997 : Nat.count Nat.Prime 12107109174+525 ≤ Nat.count Nat.Prime 12107120640 := PositiveBatch12106786702To12107243520.bound4
theorem delta4998 : Nat.count Nat.Prime 12107120640+793 ≤ Nat.count Nat.Prime 12107138490 := PositiveBatch12106786702To12107243520.bound5
theorem delta4999 : Nat.count Nat.Prime 12107138490+4532 ≤ Nat.count Nat.Prime 12107243520 := PositiveBatch12106786702To12107243520.bound6
theorem b4992_4994 : Nat.count Nat.Prime 12106752000+5273 ≤ Nat.count Nat.Prime 12106874880 :=
  join_positive_delta (a:=12106752000) (b:=12106786702) (c:=12106874880) (u:=1517) (v:=3756) (w:=5273) delta4992 delta4993 (by decide)
theorem b4994_4996 : Nat.count Nat.Prime 12106874880+5255 ≤ Nat.count Nat.Prime 12106997760 :=
  join_positive_delta (a:=12106874880) (b:=12106962594) (c:=12106997760) (u:=3724) (v:=1531) (w:=5255) delta4994 delta4995 (by decide)
theorem b4992_4996 : Nat.count Nat.Prime 12106752000+10528 ≤ Nat.count Nat.Prime 12106997760 :=
  join_positive_delta (a:=12106752000) (b:=12106874880) (c:=12106997760) (u:=5273) (v:=5255) (w:=10528) b4992_4994 b4994_4996 (by decide)
theorem b4996_4998 : Nat.count Nat.Prime 12106997760+5277 ≤ Nat.count Nat.Prime 12107120640 :=
  join_positive_delta (a:=12106997760) (b:=12107109174) (c:=12107120640) (u:=4752) (v:=525) (w:=5277) delta4996 delta4997 (by decide)
theorem b4998_5000 : Nat.count Nat.Prime 12107120640+5325 ≤ Nat.count Nat.Prime 12107243520 :=
  join_positive_delta (a:=12107120640) (b:=12107138490) (c:=12107243520) (u:=793) (v:=4532) (w:=5325) delta4998 delta4999 (by decide)
theorem b4996_5000 : Nat.count Nat.Prime 12106997760+10602 ≤ Nat.count Nat.Prime 12107243520 :=
  join_positive_delta (a:=12106997760) (b:=12107120640) (c:=12107243520) (u:=5277) (v:=5325) (w:=10602) b4996_4998 b4998_5000 (by decide)
theorem b4992_5000 : Nat.count Nat.Prime 12106752000+21130 ≤ Nat.count Nat.Prime 12107243520 :=
  join_positive_delta (a:=12106752000) (b:=12106997760) (c:=12107243520) (u:=10528) (v:=10602) (w:=21130) b4992_4996 b4996_5000 (by decide)
end ConfirmedCensus11729756160To12107243520
