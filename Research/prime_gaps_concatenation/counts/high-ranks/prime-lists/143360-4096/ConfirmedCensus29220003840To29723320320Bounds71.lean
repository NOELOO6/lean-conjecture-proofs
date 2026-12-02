module
public import PrimeBatchCensus
import PositiveBatch29722214400To29723197440
import PositiveBatch29723197440To29723320320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem delta4544 : Nat.count Nat.Prime 29722583040+5032 ≤ Nat.count Nat.Prime 29722705920 := PositiveBatch29722214400To29723197440.bound3
theorem delta4545 : Nat.count Nat.Prime 29722705920+5167 ≤ Nat.count Nat.Prime 29722828800 := PositiveBatch29722214400To29723197440.bound4
theorem delta4546 : Nat.count Nat.Prime 29722828800+5135 ≤ Nat.count Nat.Prime 29722951680 := PositiveBatch29722214400To29723197440.bound5
theorem delta4547 : Nat.count Nat.Prime 29722951680+5069 ≤ Nat.count Nat.Prime 29723074560 := PositiveBatch29722214400To29723197440.bound6
theorem delta4548 : Nat.count Nat.Prime 29723074560+5126 ≤ Nat.count Nat.Prime 29723197440 := PositiveBatch29722214400To29723197440.bound7
theorem delta4549 : Nat.count Nat.Prime 29723197440+2067 ≤ Nat.count Nat.Prime 29723246849 := PositiveBatch29723197440To29723320320.bound0
theorem delta4550 : Nat.count Nat.Prime 29723246849+3145 ≤ Nat.count Nat.Prime 29723320320 := PositiveBatch29723197440To29723320320.bound1
theorem b4544_4546 : Nat.count Nat.Prime 29722583040+10199 ≤ Nat.count Nat.Prime 29722828800 :=
  join_positive_delta (a:=29722583040) (b:=29722705920) (c:=29722828800) (u:=5032) (v:=5167) (w:=10199) delta4544 delta4545 (by decide)
theorem b4546_4548 : Nat.count Nat.Prime 29722828800+10204 ≤ Nat.count Nat.Prime 29723074560 :=
  join_positive_delta (a:=29722828800) (b:=29722951680) (c:=29723074560) (u:=5135) (v:=5069) (w:=10204) delta4546 delta4547 (by decide)
theorem b4544_4548 : Nat.count Nat.Prime 29722583040+20403 ≤ Nat.count Nat.Prime 29723074560 :=
  join_positive_delta (a:=29722583040) (b:=29722828800) (c:=29723074560) (u:=10199) (v:=10204) (w:=20403) b4544_4546 b4546_4548 (by decide)
theorem b4548_4550 : Nat.count Nat.Prime 29723074560+7193 ≤ Nat.count Nat.Prime 29723246849 :=
  join_positive_delta (a:=29723074560) (b:=29723197440) (c:=29723246849) (u:=5126) (v:=2067) (w:=7193) delta4548 delta4549 (by decide)
theorem b4548_4551 : Nat.count Nat.Prime 29723074560+10338 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29723074560) (b:=29723246849) (c:=29723320320) (u:=7193) (v:=3145) (w:=10338) b4548_4550 delta4550 (by decide)
theorem b4544_4551 : Nat.count Nat.Prime 29722583040+30741 ≤ Nat.count Nat.Prime 29723320320 :=
  join_positive_delta (a:=29722583040) (b:=29723074560) (c:=29723320320) (u:=20403) (v:=10338) (w:=30741) b4544_4548 b4548_4551 (by decide)
end ConfirmedCensus29220003840To29723320320
