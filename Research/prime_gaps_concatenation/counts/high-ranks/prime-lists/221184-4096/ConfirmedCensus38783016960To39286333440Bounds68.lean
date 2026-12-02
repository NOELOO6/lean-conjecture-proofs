module
public import PrimeBatchCensus
import PositiveBatch39285227520To39286210560
import PositiveBatch39286210560To39286333440
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38783016960To39286333440
theorem delta4352 : Nat.count Nat.Prime 39285841920+5045 ≤ Nat.count Nat.Prime 39285964800 := PositiveBatch39285227520To39286210560.bound5
theorem delta4353 : Nat.count Nat.Prime 39285964800+5028 ≤ Nat.count Nat.Prime 39286087680 := PositiveBatch39285227520To39286210560.bound6
theorem delta4354 : Nat.count Nat.Prime 39286087680+5025 ≤ Nat.count Nat.Prime 39286210560 := PositiveBatch39285227520To39286210560.bound7
theorem delta4355 : Nat.count Nat.Prime 39286210560+5043 ≤ Nat.count Nat.Prime 39286333440 := PositiveBatch39286210560To39286333440.bound0
theorem b4352_4354 : Nat.count Nat.Prime 39285841920+10073 ≤ Nat.count Nat.Prime 39286087680 :=
  join_positive_delta (a:=39285841920) (b:=39285964800) (c:=39286087680) (u:=5045) (v:=5028) (w:=10073) delta4352 delta4353 (by decide)
theorem b4354_4356 : Nat.count Nat.Prime 39286087680+10068 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=39286087680) (b:=39286210560) (c:=39286333440) (u:=5025) (v:=5043) (w:=10068) delta4354 delta4355 (by decide)
theorem b4352_4356 : Nat.count Nat.Prime 39285841920+20141 ≤ Nat.count Nat.Prime 39286333440 :=
  join_positive_delta (a:=39285841920) (b:=39286087680) (c:=39286333440) (u:=10073) (v:=10068) (w:=20141) b4352_4354 b4354_4356 (by decide)
end ConfirmedCensus38783016960To39286333440
