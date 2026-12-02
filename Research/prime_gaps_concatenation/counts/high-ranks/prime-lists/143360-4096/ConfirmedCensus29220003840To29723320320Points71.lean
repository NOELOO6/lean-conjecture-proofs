module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds71
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c4548 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29723074560=1288524333 :=
  positive_midpoint (a:=29722583040) (b:=29723074560) (c:=29723320320) (lo:=1288503930) (mid:=1288524333) (hi:=1288534671) (u:=20403) (v:=10338) b4544_4548 b4548_4551 (c4544 h0 h1) (c4551 h0 h1) (by decide) (by decide)
theorem c4546 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29722828800=1288514129 :=
  positive_midpoint (a:=29722583040) (b:=29722828800) (c:=29723074560) (lo:=1288503930) (mid:=1288514129) (hi:=1288524333) (u:=10199) (v:=10204) b4544_4546 b4546_4548 (c4544 h0 h1) (c4548 h0 h1) (by decide) (by decide)
theorem c4545 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29722705920=1288508962 :=
  positive_midpoint (a:=29722583040) (b:=29722705920) (c:=29722828800) (lo:=1288503930) (mid:=1288508962) (hi:=1288514129) (u:=5032) (v:=5167) delta4544 delta4545 (c4544 h0 h1) (c4546 h0 h1) (by decide) (by decide)
theorem c4547 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29722951680=1288519264 :=
  positive_midpoint (a:=29722828800) (b:=29722951680) (c:=29723074560) (lo:=1288514129) (mid:=1288519264) (hi:=1288524333) (u:=5135) (v:=5069) delta4546 delta4547 (c4546 h0 h1) (c4548 h0 h1) (by decide) (by decide)
theorem c4550 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29723246849=1288531526 :=
  positive_midpoint (a:=29723074560) (b:=29723246849) (c:=29723320320) (lo:=1288524333) (mid:=1288531526) (hi:=1288534671) (u:=7193) (v:=3145) b4548_4550 delta4550 (c4548 h0 h1) (c4551 h0 h1) (by decide) (by decide)
theorem c4549 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29723197440=1288529459 :=
  positive_midpoint (a:=29723074560) (b:=29723197440) (c:=29723246849) (lo:=1288524333) (mid:=1288529459) (hi:=1288531526) (u:=5126) (v:=2067) delta4548 delta4549 (c4548 h0 h1) (c4550 h0 h1) (by decide) (by decide)
theorem rank336437FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29723246848:ℕ).primeCounting=1288531526 := c4550 h0 h1
end ConfirmedCensus29220003840To29723320320
