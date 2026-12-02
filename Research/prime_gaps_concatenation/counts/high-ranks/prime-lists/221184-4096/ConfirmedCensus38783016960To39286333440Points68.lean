module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38783016960To39286333440Boundaries
import ConfirmedCensus38783016960To39286333440Bounds68
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38783016960To39286333440
theorem c4354 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39286087680=1682699799 :=
  positive_midpoint (a:=39285841920) (b:=39286087680) (c:=39286333440) (lo:=1682689726) (mid:=1682699799) (hi:=1682709867) (u:=10073) (v:=10068) b4352_4354 b4354_4356 (c4352 h0 h1) (c4356 h0 h1) (by decide) (by decide)
theorem c4353 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39285964800=1682694771 :=
  positive_midpoint (a:=39285841920) (b:=39285964800) (c:=39286087680) (lo:=1682689726) (mid:=1682694771) (hi:=1682699799) (u:=5045) (v:=5028) delta4352 delta4353 (c4352 h0 h1) (c4354 h0 h1) (by decide) (by decide)
theorem c4355 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 39286210560=1682704824 :=
  positive_midpoint (a:=39286087680) (b:=39286210560) (c:=39286333440) (lo:=1682699799) (mid:=1682704824) (hi:=1682709867) (u:=5025) (v:=5043) delta4354 delta4355 (c4354 h0 h1) (c4356 h0 h1) (by decide) (by decide)
end ConfirmedCensus38783016960To39286333440
