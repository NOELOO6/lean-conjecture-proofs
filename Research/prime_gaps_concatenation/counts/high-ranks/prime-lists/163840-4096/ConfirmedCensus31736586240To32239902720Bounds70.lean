module
public import PrimeBatchCensus
import PositiveBatch32238796800To32239656960
import PositiveBatch32239656960To32239902720
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31736586240To32239902720
theorem delta4480 : Nat.count Nat.Prime 32239240960+1954 ≤ Nat.count Nat.Prime 32239288320 := PositiveBatch32238796800To32239656960.bound4
theorem delta4481 : Nat.count Nat.Prime 32239288320+5072 ≤ Nat.count Nat.Prime 32239411200 := PositiveBatch32238796800To32239656960.bound5
theorem delta4482 : Nat.count Nat.Prime 32239411200+5113 ≤ Nat.count Nat.Prime 32239534080 := PositiveBatch32238796800To32239656960.bound6
theorem delta4483 : Nat.count Nat.Prime 32239534080+5097 ≤ Nat.count Nat.Prime 32239656960 := PositiveBatch32238796800To32239656960.bound7
theorem delta4484 : Nat.count Nat.Prime 32239656960+5060 ≤ Nat.count Nat.Prime 32239779840 := PositiveBatch32239656960To32239902720.bound0
theorem delta4485 : Nat.count Nat.Prime 32239779840+4996 ≤ Nat.count Nat.Prime 32239902720 := PositiveBatch32239656960To32239902720.bound1
theorem b4480_4482 : Nat.count Nat.Prime 32239240960+7026 ≤ Nat.count Nat.Prime 32239411200 :=
  join_positive_delta (a:=32239240960) (b:=32239288320) (c:=32239411200) (u:=1954) (v:=5072) (w:=7026) delta4480 delta4481 (by decide)
theorem b4480_4483 : Nat.count Nat.Prime 32239240960+12139 ≤ Nat.count Nat.Prime 32239534080 :=
  join_positive_delta (a:=32239240960) (b:=32239411200) (c:=32239534080) (u:=7026) (v:=5113) (w:=12139) b4480_4482 delta4482 (by decide)
theorem b4483_4485 : Nat.count Nat.Prime 32239534080+10157 ≤ Nat.count Nat.Prime 32239779840 :=
  join_positive_delta (a:=32239534080) (b:=32239656960) (c:=32239779840) (u:=5097) (v:=5060) (w:=10157) delta4483 delta4484 (by decide)
theorem b4483_4486 : Nat.count Nat.Prime 32239534080+15153 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=32239534080) (b:=32239779840) (c:=32239902720) (u:=10157) (v:=4996) (w:=15153) b4483_4485 delta4485 (by decide)
theorem b4480_4486 : Nat.count Nat.Prime 32239240960+27292 ≤ Nat.count Nat.Prime 32239902720 :=
  join_positive_delta (a:=32239240960) (b:=32239534080) (c:=32239902720) (u:=12139) (v:=15153) (w:=27292) b4480_4483 b4483_4486 (by decide)
end ConfirmedCensus31736586240To32239902720
