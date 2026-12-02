module
public import PrimeBatchCensus
import PositiveBatch34251079680To34252062720
import PositiveBatch34252062720To34253045760
import PositiveBatch34253045760To34253168640
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33749852160To34253168640
theorem delta4416 : Nat.count Nat.Prime 34251448320+5104 ≤ Nat.count Nat.Prime 34251571200 := PositiveBatch34251079680To34252062720.bound3
theorem delta4417 : Nat.count Nat.Prime 34251571200+5058 ≤ Nat.count Nat.Prime 34251694080 := PositiveBatch34251079680To34252062720.bound4
theorem delta4418 : Nat.count Nat.Prime 34251694080+5124 ≤ Nat.count Nat.Prime 34251816960 := PositiveBatch34251079680To34252062720.bound5
theorem delta4419 : Nat.count Nat.Prime 34251816960+5056 ≤ Nat.count Nat.Prime 34251939840 := PositiveBatch34251079680To34252062720.bound6
theorem delta4420 : Nat.count Nat.Prime 34251939840+5088 ≤ Nat.count Nat.Prime 34252062720 := PositiveBatch34251079680To34252062720.bound7
theorem delta4421 : Nat.count Nat.Prime 34252062720+5013 ≤ Nat.count Nat.Prime 34252185600 := PositiveBatch34252062720To34253045760.bound0
theorem delta4422 : Nat.count Nat.Prime 34252185600+5108 ≤ Nat.count Nat.Prime 34252308480 := PositiveBatch34252062720To34253045760.bound1
theorem delta4423 : Nat.count Nat.Prime 34252308480+5071 ≤ Nat.count Nat.Prime 34252431360 := PositiveBatch34252062720To34253045760.bound2
theorem delta4424 : Nat.count Nat.Prime 34252431360+5029 ≤ Nat.count Nat.Prime 34252554240 := PositiveBatch34252062720To34253045760.bound3
theorem delta4425 : Nat.count Nat.Prime 34252554240+5001 ≤ Nat.count Nat.Prime 34252677120 := PositiveBatch34252062720To34253045760.bound4
theorem delta4426 : Nat.count Nat.Prime 34252677120+5062 ≤ Nat.count Nat.Prime 34252800000 := PositiveBatch34252062720To34253045760.bound5
theorem delta4427 : Nat.count Nat.Prime 34252800000+5094 ≤ Nat.count Nat.Prime 34252922880 := PositiveBatch34252062720To34253045760.bound6
theorem delta4428 : Nat.count Nat.Prime 34252922880+5108 ≤ Nat.count Nat.Prime 34253045760 := PositiveBatch34252062720To34253045760.bound7
theorem delta4429 : Nat.count Nat.Prime 34253045760+5070 ≤ Nat.count Nat.Prime 34253168640 := PositiveBatch34253045760To34253168640.bound0
theorem b4416_4418 : Nat.count Nat.Prime 34251448320+10162 ≤ Nat.count Nat.Prime 34251694080 :=
  join_positive_delta (a:=34251448320) (b:=34251571200) (c:=34251694080) (u:=5104) (v:=5058) (w:=10162) delta4416 delta4417 (by decide)
theorem b4418_4420 : Nat.count Nat.Prime 34251694080+10180 ≤ Nat.count Nat.Prime 34251939840 :=
  join_positive_delta (a:=34251694080) (b:=34251816960) (c:=34251939840) (u:=5124) (v:=5056) (w:=10180) delta4418 delta4419 (by decide)
theorem b4416_4420 : Nat.count Nat.Prime 34251448320+20342 ≤ Nat.count Nat.Prime 34251939840 :=
  join_positive_delta (a:=34251448320) (b:=34251694080) (c:=34251939840) (u:=10162) (v:=10180) (w:=20342) b4416_4418 b4418_4420 (by decide)
theorem b4420_4422 : Nat.count Nat.Prime 34251939840+10101 ≤ Nat.count Nat.Prime 34252185600 :=
  join_positive_delta (a:=34251939840) (b:=34252062720) (c:=34252185600) (u:=5088) (v:=5013) (w:=10101) delta4420 delta4421 (by decide)
theorem b4420_4423 : Nat.count Nat.Prime 34251939840+15209 ≤ Nat.count Nat.Prime 34252308480 :=
  join_positive_delta (a:=34251939840) (b:=34252185600) (c:=34252308480) (u:=10101) (v:=5108) (w:=15209) b4420_4422 delta4422 (by decide)
theorem b4416_4423 : Nat.count Nat.Prime 34251448320+35551 ≤ Nat.count Nat.Prime 34252308480 :=
  join_positive_delta (a:=34251448320) (b:=34251939840) (c:=34252308480) (u:=20342) (v:=15209) (w:=35551) b4416_4420 b4420_4423 (by decide)
theorem b4423_4425 : Nat.count Nat.Prime 34252308480+10100 ≤ Nat.count Nat.Prime 34252554240 :=
  join_positive_delta (a:=34252308480) (b:=34252431360) (c:=34252554240) (u:=5071) (v:=5029) (w:=10100) delta4423 delta4424 (by decide)
theorem b4425_4427 : Nat.count Nat.Prime 34252554240+10063 ≤ Nat.count Nat.Prime 34252800000 :=
  join_positive_delta (a:=34252554240) (b:=34252677120) (c:=34252800000) (u:=5001) (v:=5062) (w:=10063) delta4425 delta4426 (by decide)
theorem b4423_4427 : Nat.count Nat.Prime 34252308480+20163 ≤ Nat.count Nat.Prime 34252800000 :=
  join_positive_delta (a:=34252308480) (b:=34252554240) (c:=34252800000) (u:=10100) (v:=10063) (w:=20163) b4423_4425 b4425_4427 (by decide)
theorem b4427_4429 : Nat.count Nat.Prime 34252800000+10202 ≤ Nat.count Nat.Prime 34253045760 :=
  join_positive_delta (a:=34252800000) (b:=34252922880) (c:=34253045760) (u:=5094) (v:=5108) (w:=10202) delta4427 delta4428 (by decide)
theorem b4427_4430 : Nat.count Nat.Prime 34252800000+15272 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34252800000) (b:=34253045760) (c:=34253168640) (u:=10202) (v:=5070) (w:=15272) b4427_4429 delta4429 (by decide)
theorem b4423_4430 : Nat.count Nat.Prime 34252308480+35435 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34252308480) (b:=34252800000) (c:=34253168640) (u:=20163) (v:=15272) (w:=35435) b4423_4427 b4427_4430 (by decide)
theorem b4416_4430 : Nat.count Nat.Prime 34251448320+70986 ≤ Nat.count Nat.Prime 34253168640 :=
  join_positive_delta (a:=34251448320) (b:=34252308480) (c:=34253168640) (u:=35551) (v:=35435) (w:=70986) b4416_4423 b4423_4430 (by decide)
end ConfirmedCensus33749852160To34253168640
