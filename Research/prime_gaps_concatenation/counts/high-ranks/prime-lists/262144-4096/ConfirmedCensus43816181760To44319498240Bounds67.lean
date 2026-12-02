module
public import PrimeBatchCensus
import PositiveBatch44317532160To44318515200
import PositiveBatch44318515200To44319375360
import PositiveBatch44319375360To44319498240
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem delta4288 : Nat.count Nat.Prime 44318392320+5126 ≤ Nat.count Nat.Prime 44318515200 := PositiveBatch44317532160To44318515200.bound7
theorem delta4289 : Nat.count Nat.Prime 44318515200+5030 ≤ Nat.count Nat.Prime 44318638080 := PositiveBatch44318515200To44319375360.bound0
theorem delta4290 : Nat.count Nat.Prime 44318638080+5015 ≤ Nat.count Nat.Prime 44318760960 := PositiveBatch44318515200To44319375360.bound1
theorem delta4291 : Nat.count Nat.Prime 44318760960+4958 ≤ Nat.count Nat.Prime 44318883840 := PositiveBatch44318515200To44319375360.bound2
theorem delta4292 : Nat.count Nat.Prime 44318883840+3665 ≤ Nat.count Nat.Prime 44318972509 := PositiveBatch44318515200To44319375360.bound3
theorem delta4293 : Nat.count Nat.Prime 44318972509+1416 ≤ Nat.count Nat.Prime 44319006720 := PositiveBatch44318515200To44319375360.bound4
theorem delta4294 : Nat.count Nat.Prime 44319006720+5044 ≤ Nat.count Nat.Prime 44319129600 := PositiveBatch44318515200To44319375360.bound5
theorem delta4295 : Nat.count Nat.Prime 44319129600+5120 ≤ Nat.count Nat.Prime 44319252480 := PositiveBatch44318515200To44319375360.bound6
theorem delta4296 : Nat.count Nat.Prime 44319252480+4943 ≤ Nat.count Nat.Prime 44319375360 := PositiveBatch44318515200To44319375360.bound7
theorem delta4297 : Nat.count Nat.Prime 44319375360+5004 ≤ Nat.count Nat.Prime 44319498240 := PositiveBatch44319375360To44319498240.bound0
theorem b4288_4290 : Nat.count Nat.Prime 44318392320+10156 ≤ Nat.count Nat.Prime 44318638080 :=
  join_positive_delta (a:=44318392320) (b:=44318515200) (c:=44318638080) (u:=5126) (v:=5030) (w:=10156) delta4288 delta4289 (by decide)
theorem b4288_4291 : Nat.count Nat.Prime 44318392320+15171 ≤ Nat.count Nat.Prime 44318760960 :=
  join_positive_delta (a:=44318392320) (b:=44318638080) (c:=44318760960) (u:=10156) (v:=5015) (w:=15171) b4288_4290 delta4290 (by decide)
theorem b4291_4293 : Nat.count Nat.Prime 44318760960+8623 ≤ Nat.count Nat.Prime 44318972509 :=
  join_positive_delta (a:=44318760960) (b:=44318883840) (c:=44318972509) (u:=4958) (v:=3665) (w:=8623) delta4291 delta4292 (by decide)
theorem b4288_4293 : Nat.count Nat.Prime 44318392320+23794 ≤ Nat.count Nat.Prime 44318972509 :=
  join_positive_delta (a:=44318392320) (b:=44318760960) (c:=44318972509) (u:=15171) (v:=8623) (w:=23794) b4288_4291 b4291_4293 (by decide)
theorem b4293_4295 : Nat.count Nat.Prime 44318972509+6460 ≤ Nat.count Nat.Prime 44319129600 :=
  join_positive_delta (a:=44318972509) (b:=44319006720) (c:=44319129600) (u:=1416) (v:=5044) (w:=6460) delta4293 delta4294 (by decide)
theorem b4293_4296 : Nat.count Nat.Prime 44318972509+11580 ≤ Nat.count Nat.Prime 44319252480 :=
  join_positive_delta (a:=44318972509) (b:=44319129600) (c:=44319252480) (u:=6460) (v:=5120) (w:=11580) b4293_4295 delta4295 (by decide)
theorem b4296_4298 : Nat.count Nat.Prime 44319252480+9947 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44319252480) (b:=44319375360) (c:=44319498240) (u:=4943) (v:=5004) (w:=9947) delta4296 delta4297 (by decide)
theorem b4293_4298 : Nat.count Nat.Prime 44318972509+21527 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44318972509) (b:=44319252480) (c:=44319498240) (u:=11580) (v:=9947) (w:=21527) b4293_4296 b4296_4298 (by decide)
theorem b4288_4298 : Nat.count Nat.Prime 44318392320+45321 ≤ Nat.count Nat.Prime 44319498240 :=
  join_positive_delta (a:=44318392320) (b:=44318972509) (c:=44319498240) (u:=23794) (v:=21527) (w:=45321) b4288_4293 b4293_4298 (by decide)
end ConfirmedCensus43816181760To44319498240
