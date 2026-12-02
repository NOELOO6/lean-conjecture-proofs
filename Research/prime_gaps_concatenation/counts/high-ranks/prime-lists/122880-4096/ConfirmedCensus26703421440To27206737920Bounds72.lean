module
public import PrimeBatchCensus
import PositiveBatch27206368467To27206737920
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem delta4608 : Nat.count Nat.Prime 27206492160+1042 ≤ Nat.count Nat.Prime 27206516505 := PositiveBatch27206368467To27206737920.bound2
theorem delta4609 : Nat.count Nat.Prime 27206516505+4086 ≤ Nat.count Nat.Prime 27206615040 := PositiveBatch27206368467To27206737920.bound3
theorem delta4610 : Nat.count Nat.Prime 27206615040+5089 ≤ Nat.count Nat.Prime 27206737920 := PositiveBatch27206368467To27206737920.bound4
theorem b4608_4610 : Nat.count Nat.Prime 27206492160+5128 ≤ Nat.count Nat.Prime 27206615040 :=
  join_positive_delta (a:=27206492160) (b:=27206516505) (c:=27206615040) (u:=1042) (v:=4086) (w:=5128) delta4608 delta4609 (by decide)
theorem b4608_4611 : Nat.count Nat.Prime 27206492160+10217 ≤ Nat.count Nat.Prime 27206737920 :=
  join_positive_delta (a:=27206492160) (b:=27206615040) (c:=27206737920) (u:=5128) (v:=5089) (w:=10217) b4608_4610 delta4610 (by decide)
end ConfirmedCensus26703421440To27206737920
