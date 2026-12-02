module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31736586240To32239902720Boundaries
import ConfirmedCensus31736586240To32239902720Bounds70
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31736586240To32239902720
theorem c4483 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32239534080=1392700173 :=
  positive_midpoint (a:=32239240960) (b:=32239534080) (c:=32239902720) (lo:=1392688034) (mid:=1392700173) (hi:=1392715326) (u:=12139) (v:=15153) b4480_4483 b4483_4486 (c4480 h0 h1) (c4486 h0 h1) (by decide) (by decide)
theorem c4482 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32239411200=1392695060 :=
  positive_midpoint (a:=32239240960) (b:=32239411200) (c:=32239534080) (lo:=1392688034) (mid:=1392695060) (hi:=1392700173) (u:=7026) (v:=5113) b4480_4482 delta4482 (c4480 h0 h1) (c4483 h0 h1) (by decide) (by decide)
theorem c4481 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32239288320=1392689988 :=
  positive_midpoint (a:=32239240960) (b:=32239288320) (c:=32239411200) (lo:=1392688034) (mid:=1392689988) (hi:=1392695060) (u:=1954) (v:=5072) delta4480 delta4481 (c4480 h0 h1) (c4482 h0 h1) (by decide) (by decide)
theorem c4485 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32239779840=1392710330 :=
  positive_midpoint (a:=32239534080) (b:=32239779840) (c:=32239902720) (lo:=1392700173) (mid:=1392710330) (hi:=1392715326) (u:=10157) (v:=4996) b4483_4485 delta4485 (c4483 h0 h1) (c4486 h0 h1) (by decide) (by decide)
theorem c4484 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 32239656960=1392705270 :=
  positive_midpoint (a:=32239534080) (b:=32239656960) (c:=32239779840) (lo:=1392700173) (mid:=1392705270) (hi:=1392710330) (u:=5097) (v:=5060) delta4483 delta4484 (c4483 h0 h1) (c4485 h0 h1) (by decide) (by decide)
theorem rank310181FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (32239240959:ℕ).primeCounting=1392688034 := c4480 h0 h1
end ConfirmedCensus31736586240To32239902720
