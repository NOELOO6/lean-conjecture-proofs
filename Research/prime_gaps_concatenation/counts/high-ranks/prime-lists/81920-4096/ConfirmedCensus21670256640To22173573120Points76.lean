module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21670256640To22173573120Boundaries
import ConfirmedCensus21670256640To22173573120Bounds76
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21670256640To22173573120
theorem c4868 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 22173327360=973635754 :=
  positive_midpoint (a:=22172958720) (b:=22173327360) (c:=22173573120) (lo:=973620314) (mid:=973635754) (hi:=973646074) (u:=15440) (v:=10320) b4864_4868 b4868_4871 (c4864 h0 h1) (c4871 h0 h1) (by decide) (by decide)
theorem c4866 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 22173096496=973626055 :=
  positive_midpoint (a:=22172958720) (b:=22173096496) (c:=22173327360) (lo:=973620314) (mid:=973626055) (hi:=973635754) (u:=5741) (v:=9699) b4864_4866 b4866_4868 (c4864 h0 h1) (c4868 h0 h1) (by decide) (by decide)
theorem c4865 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 22173081600=973625468 :=
  positive_midpoint (a:=22172958720) (b:=22173081600) (c:=22173096496) (lo:=973620314) (mid:=973625468) (hi:=973626055) (u:=5154) (v:=587) delta4864 delta4865 (c4864 h0 h1) (c4866 h0 h1) (by decide) (by decide)
theorem c4867 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 22173204480=973630547 :=
  positive_midpoint (a:=22173096496) (b:=22173204480) (c:=22173327360) (lo:=973626055) (mid:=973630547) (hi:=973635754) (u:=4492) (v:=5207) delta4866 delta4867 (c4866 h0 h1) (c4868 h0 h1) (by decide) (by decide)
theorem c4870 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 22173450240=973641014 :=
  positive_midpoint (a:=22173327360) (b:=22173450240) (c:=22173573120) (lo:=973635754) (mid:=973641014) (hi:=973646074) (u:=5260) (v:=5060) b4868_4870 delta4870 (c4868 h0 h1) (c4871 h0 h1) (by decide) (by decide)
theorem c4869 (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : Nat.count Nat.Prime 22173391487=973638461 :=
  positive_midpoint (a:=22173327360) (b:=22173391487) (c:=22173450240) (lo:=973635754) (mid:=973638461) (hi:=973641014) (u:=2707) (v:=2553) delta4868 delta4869 (c4868 h0 h1) (c4870 h0 h1) (by decide) (by decide)
theorem rank450997FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (22173096495:ℕ).primeCounting=973626055 := c4866 h0 h1
theorem rank450991FromCounts (h0 : Nat.count Nat.Prime 21670256640=952508335) (h1 : Nat.count Nat.Prime 22173573120=973646074) : (22173391486:ℕ).primeCounting=973638461 := c4869 h0 h1
end ConfirmedCensus21670256640To22173573120
