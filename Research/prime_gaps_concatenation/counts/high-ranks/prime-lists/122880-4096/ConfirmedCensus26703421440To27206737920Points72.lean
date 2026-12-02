module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Boundaries
import ConfirmedCensus26703421440To27206737920Bounds72
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem c4610 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27206615040=1183986443 :=
  positive_midpoint (a:=27206492160) (b:=27206615040) (c:=27206737920) (lo:=1183981315) (mid:=1183986443) (hi:=1183991532) (u:=5128) (v:=5089) b4608_4610 delta4610 (c4608 h0 h1) (c4611 h0 h1) (by decide) (by decide)
theorem c4609 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 27206516505=1183982357 :=
  positive_midpoint (a:=27206492160) (b:=27206516505) (c:=27206615040) (lo:=1183981315) (mid:=1183982357) (hi:=1183986443) (u:=1042) (v:=4086) delta4608 delta4609 (c4608 h0 h1) (c4610 h0 h1) (by decide) (by decide)
theorem rank367559FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (27206516504:ℕ).primeCounting=1183982357 := c4609 h0 h1
end ConfirmedCensus26703421440To27206737920
