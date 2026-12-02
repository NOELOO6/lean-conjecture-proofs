module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus22173573120To22676889600Boundaries
import ConfirmedCensus22173573120To22676889600Bounds76
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus22173573120To22676889600
theorem c4870 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676405427=994743928 :=
  positive_midpoint (a:=22675906560) (b:=22676405427) (c:=22676889600) (lo:=994722971) (mid:=994743928) (hi:=994764226) (u:=20957) (v:=20298) b4864_4870 b4870_4875 (c4864 h0 h1) (c4875 h0 h1) (by decide) (by decide)
theorem c4867 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676275200=994738494 :=
  positive_midpoint (a:=22675906560) (b:=22676275200) (c:=22676405427) (lo:=994722971) (mid:=994738494) (hi:=994743928) (u:=15523) (v:=5434) b4864_4867 b4867_4870 (c4864 h0 h1) (c4870 h0 h1) (by decide) (by decide)
theorem c4866 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676152320=994733254 :=
  positive_midpoint (a:=22675906560) (b:=22676152320) (c:=22676275200) (lo:=994722971) (mid:=994733254) (hi:=994738494) (u:=10283) (v:=5240) b4864_4866 delta4866 (c4864 h0 h1) (c4867 h0 h1) (by decide) (by decide)
theorem c4865 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676029440=994728143 :=
  positive_midpoint (a:=22675906560) (b:=22676029440) (c:=22676152320) (lo:=994722971) (mid:=994728143) (hi:=994733254) (u:=5172) (v:=5111) delta4864 delta4865 (c4864 h0 h1) (c4866 h0 h1) (by decide) (by decide)
theorem c4869 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676398080=994743628 :=
  positive_midpoint (a:=22676275200) (b:=22676398080) (c:=22676405427) (lo:=994738494) (mid:=994743628) (hi:=994743928) (u:=5134) (v:=300) b4867_4869 delta4869 (c4867 h0 h1) (c4870 h0 h1) (by decide) (by decide)
theorem c4868 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676302584=994739636 :=
  positive_midpoint (a:=22676275200) (b:=22676302584) (c:=22676398080) (lo:=994738494) (mid:=994739636) (hi:=994743628) (u:=1142) (v:=3992) delta4867 delta4868 (c4867 h0 h1) (c4869 h0 h1) (by decide) (by decide)
theorem c4873 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676643840=994753985 :=
  positive_midpoint (a:=22676405427) (b:=22676643840) (c:=22676889600) (lo:=994743928) (mid:=994753985) (hi:=994764226) (u:=10057) (v:=10241) b4870_4873 b4873_4875 (c4870 h0 h1) (c4875 h0 h1) (by decide) (by decide)
theorem c4872 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676611117=994752599 :=
  positive_midpoint (a:=22676405427) (b:=22676611117) (c:=22676643840) (lo:=994743928) (mid:=994752599) (hi:=994753985) (u:=8671) (v:=1386) b4870_4872 delta4872 (c4870 h0 h1) (c4873 h0 h1) (by decide) (by decide)
theorem c4871 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676520960=994748818 :=
  positive_midpoint (a:=22676405427) (b:=22676520960) (c:=22676611117) (lo:=994743928) (mid:=994748818) (hi:=994752599) (u:=4890) (v:=3781) delta4870 delta4871 (c4870 h0 h1) (c4872 h0 h1) (by decide) (by decide)
theorem c4874 (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : Nat.count Nat.Prime 22676766720=994759081 :=
  positive_midpoint (a:=22676643840) (b:=22676766720) (c:=22676889600) (lo:=994753985) (mid:=994759081) (hi:=994764226) (u:=5096) (v:=5145) delta4873 delta4874 (c4873 h0 h1) (c4875 h0 h1) (by decide) (by decide)
theorem rank440989FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22676302583:ℕ).primeCounting=994739636 := c4868 h0 h1
theorem rank440987FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22676405426:ℕ).primeCounting=994743928 := c4870 h0 h1
theorem rank440983FromCounts (h0 : Nat.count Nat.Prime 22173573120=973646074) (h1 : Nat.count Nat.Prime 22676889600=994764226) : (22676611116:ℕ).primeCounting=994752599 := c4872 h0 h1
end ConfirmedCensus22173573120To22676889600
