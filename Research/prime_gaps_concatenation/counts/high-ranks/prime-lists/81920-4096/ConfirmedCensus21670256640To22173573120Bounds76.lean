module
public import PrimeBatchCensus
import PositiveBatch22172221440To22173081600
import PositiveBatch22173081600To22173573120
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21670256640To22173573120
theorem delta4864 : Nat.count Nat.Prime 22172958720+5154 ≤ Nat.count Nat.Prime 22173081600 := PositiveBatch22172221440To22173081600.bound7
theorem delta4865 : Nat.count Nat.Prime 22173081600+587 ≤ Nat.count Nat.Prime 22173096496 := PositiveBatch22173081600To22173573120.bound0
theorem delta4866 : Nat.count Nat.Prime 22173096496+4492 ≤ Nat.count Nat.Prime 22173204480 := PositiveBatch22173081600To22173573120.bound1
theorem delta4867 : Nat.count Nat.Prime 22173204480+5207 ≤ Nat.count Nat.Prime 22173327360 := PositiveBatch22173081600To22173573120.bound2
theorem delta4868 : Nat.count Nat.Prime 22173327360+2707 ≤ Nat.count Nat.Prime 22173391487 := PositiveBatch22173081600To22173573120.bound3
theorem delta4869 : Nat.count Nat.Prime 22173391487+2553 ≤ Nat.count Nat.Prime 22173450240 := PositiveBatch22173081600To22173573120.bound4
theorem delta4870 : Nat.count Nat.Prime 22173450240+5060 ≤ Nat.count Nat.Prime 22173573120 := PositiveBatch22173081600To22173573120.bound5
theorem b4864_4866 : Nat.count Nat.Prime 22172958720+5741 ≤ Nat.count Nat.Prime 22173096496 :=
  join_positive_delta (a:=22172958720) (b:=22173081600) (c:=22173096496) (u:=5154) (v:=587) (w:=5741) delta4864 delta4865 (by decide)
theorem b4866_4868 : Nat.count Nat.Prime 22173096496+9699 ≤ Nat.count Nat.Prime 22173327360 :=
  join_positive_delta (a:=22173096496) (b:=22173204480) (c:=22173327360) (u:=4492) (v:=5207) (w:=9699) delta4866 delta4867 (by decide)
theorem b4864_4868 : Nat.count Nat.Prime 22172958720+15440 ≤ Nat.count Nat.Prime 22173327360 :=
  join_positive_delta (a:=22172958720) (b:=22173096496) (c:=22173327360) (u:=5741) (v:=9699) (w:=15440) b4864_4866 b4866_4868 (by decide)
theorem b4868_4870 : Nat.count Nat.Prime 22173327360+5260 ≤ Nat.count Nat.Prime 22173450240 :=
  join_positive_delta (a:=22173327360) (b:=22173391487) (c:=22173450240) (u:=2707) (v:=2553) (w:=5260) delta4868 delta4869 (by decide)
theorem b4868_4871 : Nat.count Nat.Prime 22173327360+10320 ≤ Nat.count Nat.Prime 22173573120 :=
  join_positive_delta (a:=22173327360) (b:=22173450240) (c:=22173573120) (u:=5260) (v:=5060) (w:=10320) b4868_4870 delta4870 (by decide)
theorem b4864_4871 : Nat.count Nat.Prime 22172958720+25760 ≤ Nat.count Nat.Prime 22173573120 :=
  join_positive_delta (a:=22172958720) (b:=22173327360) (c:=22173573120) (u:=15440) (v:=10320) (w:=25760) b4864_4868 b4868_4871 (by decide)
end ConfirmedCensus21670256640To22173573120
