module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds75
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c4805 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23683153920=1036926583 :=
  positive_midpoint (a:=23682708545) (b:=23683153920) (c:=23683522560) (lo:=1036907948) (mid:=1036926583) (hi:=1036941837) (u:=18635) (v:=15254) b4800_4805 b4805_4809 (c4800 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem c4803 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23683031040=1036921413 :=
  positive_midpoint (a:=23682708545) (b:=23683031040) (c:=23683153920) (lo:=1036907948) (mid:=1036921413) (hi:=1036926583) (u:=13465) (v:=5170) b4800_4803 b4803_4805 (c4800 h0 h1) (c4805 h0 h1) (by decide) (by decide)
theorem c4802 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23682908160=1036916290 :=
  positive_midpoint (a:=23682708545) (b:=23682908160) (c:=23683031040) (lo:=1036907948) (mid:=1036916290) (hi:=1036921413) (u:=8342) (v:=5123) b4800_4802 delta4802 (c4800 h0 h1) (c4803 h0 h1) (by decide) (by decide)
theorem c4801 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23682785280=1036911168 :=
  positive_midpoint (a:=23682708545) (b:=23682785280) (c:=23682908160) (lo:=1036907948) (mid:=1036911168) (hi:=1036916290) (u:=3220) (v:=5122) delta4800 delta4801 (c4800 h0 h1) (c4802 h0 h1) (by decide) (by decide)
theorem c4804 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23683045072=1036921996 :=
  positive_midpoint (a:=23683031040) (b:=23683045072) (c:=23683153920) (lo:=1036921413) (mid:=1036921996) (hi:=1036926583) (u:=583) (v:=4587) delta4803 delta4804 (c4803 h0 h1) (c4805 h0 h1) (by decide) (by decide)
theorem c4807 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23683276800=1036931654 :=
  positive_midpoint (a:=23683153920) (b:=23683276800) (c:=23683522560) (lo:=1036926583) (mid:=1036931654) (hi:=1036941837) (u:=5071) (v:=10183) b4805_4807 b4807_4809 (c4805 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem c4806 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23683269428=1036931337 :=
  positive_midpoint (a:=23683153920) (b:=23683269428) (c:=23683276800) (lo:=1036926583) (mid:=1036931337) (hi:=1036931654) (u:=4754) (v:=317) delta4805 delta4806 (c4805 h0 h1) (c4807 h0 h1) (by decide) (by decide)
theorem c4808 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23683399680=1036936745 :=
  positive_midpoint (a:=23683276800) (b:=23683399680) (c:=23683522560) (lo:=1036931654) (mid:=1036936745) (hi:=1036941837) (u:=5091) (v:=5092) delta4807 delta4808 (c4807 h0 h1) (c4809 h0 h1) (by decide) (by decide)
theorem rank422249FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23682708544:ℕ).primeCounting=1036907948 := c4800 h0 h1
theorem rank422243FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23683045071:ℕ).primeCounting=1036921996 := c4804 h0 h1
theorem rank422239FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23683269427:ℕ).primeCounting=1036931337 := c4806 h0 h1
end ConfirmedCensus23180206080To23683522560
