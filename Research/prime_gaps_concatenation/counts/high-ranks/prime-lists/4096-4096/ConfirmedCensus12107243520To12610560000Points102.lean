import PrimeBatchCensus
import ConfirmedCensus12107243520To12610560000Boundaries
import ConfirmedCensus12107243520To12610560000Bounds102
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
namespace ConfirmedCensus12107243520To12610560000
theorem c6530 : Nat.count Nat.Prime 12610483600=567833264 :=
  positive_midpoint (a:=12610314240) (b:=12610483600) (c:=12610560000) (lo:=567826040) (mid:=567833264) (hi:=567836508) (u:=7224) (v:=3244) b6528_6530 b6530_6532 c6528 c6532 (by decide) (by decide)
theorem c6529 : Nat.count Nat.Prime 12610437120=567831269 :=
  positive_midpoint (a:=12610314240) (b:=12610437120) (c:=12610483600) (lo:=567826040) (mid:=567831269) (hi:=567833264) (u:=5229) (v:=1995) delta6528 delta6529 c6528 c6530 (by decide) (by decide)
theorem c6531 : Nat.count Nat.Prime 12610515405=567834641 :=
  positive_midpoint (a:=12610483600) (b:=12610515405) (c:=12610560000) (lo:=567833264) (mid:=567834641) (hi:=567836508) (u:=1377) (v:=1867) delta6530 delta6531 c6530 c6532 (by decide) (by decide)
theorem rank792991 : (12610483599:ℕ).primeCounting=567833264 := c6530
theorem rank792989 : (12610515404:ℕ).primeCounting=567834641 := c6531
end ConfirmedCensus12107243520To12610560000
