module
public import PrimeBatchCensus
import PositiveBatch16635371520To16636231680
import PositiveBatch16636231680To16636968960
import PositiveBatch16636968960To16637091840
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem delta5504 : Nat.count Nat.Prime 16636108800+5257 ≤ Nat.count Nat.Prime 16636231680 := PositiveBatch16635371520To16636231680.bound7
theorem delta5505 : Nat.count Nat.Prime 16636231680+5151 ≤ Nat.count Nat.Prime 16636354560 := PositiveBatch16636231680To16636968960.bound0
theorem delta5506 : Nat.count Nat.Prime 16636354560+269 ≤ Nat.count Nat.Prime 16636360763 := PositiveBatch16636231680To16636968960.bound1
theorem delta5507 : Nat.count Nat.Prime 16636360763+4918 ≤ Nat.count Nat.Prime 16636477440 := PositiveBatch16636231680To16636968960.bound2
theorem delta5508 : Nat.count Nat.Prime 16636477440+5185 ≤ Nat.count Nat.Prime 16636600320 := PositiveBatch16636231680To16636968960.bound3
theorem delta5509 : Nat.count Nat.Prime 16636600320+5217 ≤ Nat.count Nat.Prime 16636723200 := PositiveBatch16636231680To16636968960.bound4
theorem delta5510 : Nat.count Nat.Prime 16636723200+1061 ≤ Nat.count Nat.Prime 16636748248 := PositiveBatch16636231680To16636968960.bound5
theorem delta5511 : Nat.count Nat.Prime 16636748248+4222 ≤ Nat.count Nat.Prime 16636846080 := PositiveBatch16636231680To16636968960.bound6
theorem delta5512 : Nat.count Nat.Prime 16636846080+5237 ≤ Nat.count Nat.Prime 16636968960 := PositiveBatch16636231680To16636968960.bound7
theorem delta5513 : Nat.count Nat.Prime 16636968960+4757 ≤ Nat.count Nat.Prime 16637080393 := PositiveBatch16636968960To16637091840.bound0
theorem delta5514 : Nat.count Nat.Prime 16637080393+509 ≤ Nat.count Nat.Prime 16637091840 := PositiveBatch16636968960To16637091840.bound1
theorem b5504_5506 : Nat.count Nat.Prime 16636108800+10408 ≤ Nat.count Nat.Prime 16636354560 :=
  join_positive_delta (a:=16636108800) (b:=16636231680) (c:=16636354560) (u:=5257) (v:=5151) (w:=10408) delta5504 delta5505 (by decide)
theorem b5504_5507 : Nat.count Nat.Prime 16636108800+10677 ≤ Nat.count Nat.Prime 16636360763 :=
  join_positive_delta (a:=16636108800) (b:=16636354560) (c:=16636360763) (u:=10408) (v:=269) (w:=10677) b5504_5506 delta5506 (by decide)
theorem b5507_5509 : Nat.count Nat.Prime 16636360763+10103 ≤ Nat.count Nat.Prime 16636600320 :=
  join_positive_delta (a:=16636360763) (b:=16636477440) (c:=16636600320) (u:=4918) (v:=5185) (w:=10103) delta5507 delta5508 (by decide)
theorem b5507_5510 : Nat.count Nat.Prime 16636360763+15320 ≤ Nat.count Nat.Prime 16636723200 :=
  join_positive_delta (a:=16636360763) (b:=16636600320) (c:=16636723200) (u:=10103) (v:=5217) (w:=15320) b5507_5509 delta5509 (by decide)
theorem b5504_5510 : Nat.count Nat.Prime 16636108800+25997 ≤ Nat.count Nat.Prime 16636723200 :=
  join_positive_delta (a:=16636108800) (b:=16636360763) (c:=16636723200) (u:=10677) (v:=15320) (w:=25997) b5504_5507 b5507_5510 (by decide)
theorem b5510_5512 : Nat.count Nat.Prime 16636723200+5283 ≤ Nat.count Nat.Prime 16636846080 :=
  join_positive_delta (a:=16636723200) (b:=16636748248) (c:=16636846080) (u:=1061) (v:=4222) (w:=5283) delta5510 delta5511 (by decide)
theorem b5510_5513 : Nat.count Nat.Prime 16636723200+10520 ≤ Nat.count Nat.Prime 16636968960 :=
  join_positive_delta (a:=16636723200) (b:=16636846080) (c:=16636968960) (u:=5283) (v:=5237) (w:=10520) b5510_5512 delta5512 (by decide)
theorem b5513_5515 : Nat.count Nat.Prime 16636968960+5266 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16636968960) (b:=16637080393) (c:=16637091840) (u:=4757) (v:=509) (w:=5266) delta5513 delta5514 (by decide)
theorem b5510_5515 : Nat.count Nat.Prime 16636723200+15786 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16636723200) (b:=16636968960) (c:=16637091840) (u:=10520) (v:=5266) (w:=15786) b5510_5513 b5513_5515 (by decide)
theorem b5504_5515 : Nat.count Nat.Prime 16636108800+41783 ≤ Nat.count Nat.Prime 16637091840 :=
  join_positive_delta (a:=16636108800) (b:=16636723200) (c:=16637091840) (u:=25997) (v:=15786) (w:=41783) b5504_5510 b5510_5515 (by decide)
end ConfirmedCensus16133775360To16637091840
