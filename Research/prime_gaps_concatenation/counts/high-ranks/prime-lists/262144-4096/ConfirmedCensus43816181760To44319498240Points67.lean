module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds67
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c4293 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44318972509=1888496717 :=
  positive_midpoint (a:=44318392320) (b:=44318972509) (c:=44319498240) (lo:=1888472923) (mid:=1888496717) (hi:=1888518244) (u:=23794) (v:=21527) b4288_4293 b4293_4298 (c4288 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem c4291 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44318760960=1888488094 :=
  positive_midpoint (a:=44318392320) (b:=44318760960) (c:=44318972509) (lo:=1888472923) (mid:=1888488094) (hi:=1888496717) (u:=15171) (v:=8623) b4288_4291 b4291_4293 (c4288 h0 h1) (c4293 h0 h1) (by decide) (by decide)
theorem c4290 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44318638080=1888483079 :=
  positive_midpoint (a:=44318392320) (b:=44318638080) (c:=44318760960) (lo:=1888472923) (mid:=1888483079) (hi:=1888488094) (u:=10156) (v:=5015) b4288_4290 delta4290 (c4288 h0 h1) (c4291 h0 h1) (by decide) (by decide)
theorem c4289 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44318515200=1888478049 :=
  positive_midpoint (a:=44318392320) (b:=44318515200) (c:=44318638080) (lo:=1888472923) (mid:=1888478049) (hi:=1888483079) (u:=5126) (v:=5030) delta4288 delta4289 (c4288 h0 h1) (c4290 h0 h1) (by decide) (by decide)
theorem c4292 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44318883840=1888493052 :=
  positive_midpoint (a:=44318760960) (b:=44318883840) (c:=44318972509) (lo:=1888488094) (mid:=1888493052) (hi:=1888496717) (u:=4958) (v:=3665) delta4291 delta4292 (c4291 h0 h1) (c4293 h0 h1) (by decide) (by decide)
theorem c4296 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44319252480=1888508297 :=
  positive_midpoint (a:=44318972509) (b:=44319252480) (c:=44319498240) (lo:=1888496717) (mid:=1888508297) (hi:=1888518244) (u:=11580) (v:=9947) b4293_4296 b4296_4298 (c4293 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem c4295 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44319129600=1888503177 :=
  positive_midpoint (a:=44318972509) (b:=44319129600) (c:=44319252480) (lo:=1888496717) (mid:=1888503177) (hi:=1888508297) (u:=6460) (v:=5120) b4293_4295 delta4295 (c4293 h0 h1) (c4296 h0 h1) (by decide) (by decide)
theorem c4294 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44319006720=1888498133 :=
  positive_midpoint (a:=44318972509) (b:=44319006720) (c:=44319129600) (lo:=1888496717) (mid:=1888498133) (hi:=1888503177) (u:=1416) (v:=5044) delta4293 delta4294 (c4293 h0 h1) (c4295 h0 h1) (by decide) (by decide)
theorem c4297 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 44319375360=1888513240 :=
  positive_midpoint (a:=44319252480) (b:=44319375360) (c:=44319498240) (lo:=1888508297) (mid:=1888513240) (hi:=1888518244) (u:=4943) (v:=5004) delta4296 delta4297 (c4296 h0 h1) (c4298 h0 h1) (by decide) (by decide)
theorem rank225637FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (44318972508:ℕ).primeCounting=1888496717 := c4293 h0 h1
end ConfirmedCensus43816181760To44319498240
