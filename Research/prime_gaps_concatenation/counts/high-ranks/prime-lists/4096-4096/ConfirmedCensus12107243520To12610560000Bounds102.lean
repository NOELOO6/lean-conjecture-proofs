module
public import PrimeBatchCensus
import PositiveBatch12609945600To12610560000
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12107243520To12610560000
theorem delta6528 : Nat.count Nat.Prime 12610314240+5229 ≤ Nat.count Nat.Prime 12610437120 := PositiveBatch12609945600To12610560000.bound3
theorem delta6529 : Nat.count Nat.Prime 12610437120+1995 ≤ Nat.count Nat.Prime 12610483600 := PositiveBatch12609945600To12610560000.bound4
theorem delta6530 : Nat.count Nat.Prime 12610483600+1377 ≤ Nat.count Nat.Prime 12610515405 := PositiveBatch12609945600To12610560000.bound5
theorem delta6531 : Nat.count Nat.Prime 12610515405+1867 ≤ Nat.count Nat.Prime 12610560000 := PositiveBatch12609945600To12610560000.bound6
theorem b6528_6530 : Nat.count Nat.Prime 12610314240+7224 ≤ Nat.count Nat.Prime 12610483600 :=
  join_positive_delta (a:=12610314240) (b:=12610437120) (c:=12610483600) (u:=5229) (v:=1995) (w:=7224) delta6528 delta6529 (by decide)
theorem b6530_6532 : Nat.count Nat.Prime 12610483600+3244 ≤ Nat.count Nat.Prime 12610560000 :=
  join_positive_delta (a:=12610483600) (b:=12610515405) (c:=12610560000) (u:=1377) (v:=1867) (w:=3244) delta6530 delta6531 (by decide)
theorem b6528_6532 : Nat.count Nat.Prime 12610314240+10468 ≤ Nat.count Nat.Prime 12610560000 :=
  join_positive_delta (a:=12610314240) (b:=12610483600) (c:=12610560000) (u:=7224) (v:=3244) (w:=10468) b6528_6530 b6530_6532 (by decide)
end ConfirmedCensus12107243520To12610560000
