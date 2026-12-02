module
public import PrimeBatchCensus
import PositiveBatch22675292160To22676275200
import PositiveBatch22676275200To22676889600
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus22173573120To22676889600
theorem delta4864 : Nat.count Nat.Prime 22675906560+5172 ≤ Nat.count Nat.Prime 22676029440 := PositiveBatch22675292160To22676275200.bound5
theorem delta4865 : Nat.count Nat.Prime 22676029440+5111 ≤ Nat.count Nat.Prime 22676152320 := PositiveBatch22675292160To22676275200.bound6
theorem delta4866 : Nat.count Nat.Prime 22676152320+5240 ≤ Nat.count Nat.Prime 22676275200 := PositiveBatch22675292160To22676275200.bound7
theorem delta4867 : Nat.count Nat.Prime 22676275200+1142 ≤ Nat.count Nat.Prime 22676302584 := PositiveBatch22676275200To22676889600.bound0
theorem delta4868 : Nat.count Nat.Prime 22676302584+3992 ≤ Nat.count Nat.Prime 22676398080 := PositiveBatch22676275200To22676889600.bound1
theorem delta4869 : Nat.count Nat.Prime 22676398080+300 ≤ Nat.count Nat.Prime 22676405427 := PositiveBatch22676275200To22676889600.bound2
theorem delta4870 : Nat.count Nat.Prime 22676405427+4890 ≤ Nat.count Nat.Prime 22676520960 := PositiveBatch22676275200To22676889600.bound3
theorem delta4871 : Nat.count Nat.Prime 22676520960+3781 ≤ Nat.count Nat.Prime 22676611117 := PositiveBatch22676275200To22676889600.bound4
theorem delta4872 : Nat.count Nat.Prime 22676611117+1386 ≤ Nat.count Nat.Prime 22676643840 := PositiveBatch22676275200To22676889600.bound5
theorem delta4873 : Nat.count Nat.Prime 22676643840+5096 ≤ Nat.count Nat.Prime 22676766720 := PositiveBatch22676275200To22676889600.bound6
theorem delta4874 : Nat.count Nat.Prime 22676766720+5145 ≤ Nat.count Nat.Prime 22676889600 := PositiveBatch22676275200To22676889600.bound7
theorem b4864_4866 : Nat.count Nat.Prime 22675906560+10283 ≤ Nat.count Nat.Prime 22676152320 :=
  join_positive_delta (a:=22675906560) (b:=22676029440) (c:=22676152320) (u:=5172) (v:=5111) (w:=10283) delta4864 delta4865 (by decide)
theorem b4864_4867 : Nat.count Nat.Prime 22675906560+15523 ≤ Nat.count Nat.Prime 22676275200 :=
  join_positive_delta (a:=22675906560) (b:=22676152320) (c:=22676275200) (u:=10283) (v:=5240) (w:=15523) b4864_4866 delta4866 (by decide)
theorem b4867_4869 : Nat.count Nat.Prime 22676275200+5134 ≤ Nat.count Nat.Prime 22676398080 :=
  join_positive_delta (a:=22676275200) (b:=22676302584) (c:=22676398080) (u:=1142) (v:=3992) (w:=5134) delta4867 delta4868 (by decide)
theorem b4867_4870 : Nat.count Nat.Prime 22676275200+5434 ≤ Nat.count Nat.Prime 22676405427 :=
  join_positive_delta (a:=22676275200) (b:=22676398080) (c:=22676405427) (u:=5134) (v:=300) (w:=5434) b4867_4869 delta4869 (by decide)
theorem b4864_4870 : Nat.count Nat.Prime 22675906560+20957 ≤ Nat.count Nat.Prime 22676405427 :=
  join_positive_delta (a:=22675906560) (b:=22676275200) (c:=22676405427) (u:=15523) (v:=5434) (w:=20957) b4864_4867 b4867_4870 (by decide)
theorem b4870_4872 : Nat.count Nat.Prime 22676405427+8671 ≤ Nat.count Nat.Prime 22676611117 :=
  join_positive_delta (a:=22676405427) (b:=22676520960) (c:=22676611117) (u:=4890) (v:=3781) (w:=8671) delta4870 delta4871 (by decide)
theorem b4870_4873 : Nat.count Nat.Prime 22676405427+10057 ≤ Nat.count Nat.Prime 22676643840 :=
  join_positive_delta (a:=22676405427) (b:=22676611117) (c:=22676643840) (u:=8671) (v:=1386) (w:=10057) b4870_4872 delta4872 (by decide)
theorem b4873_4875 : Nat.count Nat.Prime 22676643840+10241 ≤ Nat.count Nat.Prime 22676889600 :=
  join_positive_delta (a:=22676643840) (b:=22676766720) (c:=22676889600) (u:=5096) (v:=5145) (w:=10241) delta4873 delta4874 (by decide)
theorem b4870_4875 : Nat.count Nat.Prime 22676405427+20298 ≤ Nat.count Nat.Prime 22676889600 :=
  join_positive_delta (a:=22676405427) (b:=22676643840) (c:=22676889600) (u:=10057) (v:=10241) (w:=20298) b4870_4873 b4873_4875 (by decide)
theorem b4864_4875 : Nat.count Nat.Prime 22675906560+41255 ≤ Nat.count Nat.Prime 22676889600 :=
  join_positive_delta (a:=22675906560) (b:=22676405427) (c:=22676889600) (u:=20957) (v:=20298) (w:=41255) b4864_4870 b4870_4875 (by decide)
end ConfirmedCensus22173573120To22676889600
