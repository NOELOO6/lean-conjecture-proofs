module
public import PrimeBatchCensus
import PositiveBatch24688680960To24689541120
import PositiveBatch24689541120To24690155520
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24186839040To24690155520
theorem delta4736 : Nat.count Nat.Prime 24689049600+2193 ≤ Nat.count Nat.Prime 24689102478 := PositiveBatch24688680960To24689541120.bound3
theorem delta4737 : Nat.count Nat.Prime 24689102478+2934 ≤ Nat.count Nat.Prime 24689172480 := PositiveBatch24688680960To24689541120.bound4
theorem delta4738 : Nat.count Nat.Prime 24689172480+5245 ≤ Nat.count Nat.Prime 24689295360 := PositiveBatch24688680960To24689541120.bound5
theorem delta4739 : Nat.count Nat.Prime 24689295360+5179 ≤ Nat.count Nat.Prime 24689418240 := PositiveBatch24688680960To24689541120.bound6
theorem delta4740 : Nat.count Nat.Prime 24689418240+5159 ≤ Nat.count Nat.Prime 24689541120 := PositiveBatch24688680960To24689541120.bound7
theorem delta4741 : Nat.count Nat.Prime 24689541120+2018 ≤ Nat.count Nat.Prime 24689590129 := PositiveBatch24689541120To24690155520.bound0
theorem delta4742 : Nat.count Nat.Prime 24689590129+3133 ≤ Nat.count Nat.Prime 24689664000 := PositiveBatch24689541120To24690155520.bound1
theorem delta4743 : Nat.count Nat.Prime 24689664000+5145 ≤ Nat.count Nat.Prime 24689786880 := PositiveBatch24689541120To24690155520.bound2
theorem delta4744 : Nat.count Nat.Prime 24689786880+5129 ≤ Nat.count Nat.Prime 24689909760 := PositiveBatch24689541120To24690155520.bound3
theorem delta4745 : Nat.count Nat.Prime 24689909760+5199 ≤ Nat.count Nat.Prime 24690032640 := PositiveBatch24689541120To24690155520.bound4
theorem delta4746 : Nat.count Nat.Prime 24690032640+5039 ≤ Nat.count Nat.Prime 24690155520 := PositiveBatch24689541120To24690155520.bound5
theorem b4736_4738 : Nat.count Nat.Prime 24689049600+5127 ≤ Nat.count Nat.Prime 24689172480 :=
  join_positive_delta (a:=24689049600) (b:=24689102478) (c:=24689172480) (u:=2193) (v:=2934) (w:=5127) delta4736 delta4737 (by decide)
theorem b4736_4739 : Nat.count Nat.Prime 24689049600+10372 ≤ Nat.count Nat.Prime 24689295360 :=
  join_positive_delta (a:=24689049600) (b:=24689172480) (c:=24689295360) (u:=5127) (v:=5245) (w:=10372) b4736_4738 delta4738 (by decide)
theorem b4739_4741 : Nat.count Nat.Prime 24689295360+10338 ≤ Nat.count Nat.Prime 24689541120 :=
  join_positive_delta (a:=24689295360) (b:=24689418240) (c:=24689541120) (u:=5179) (v:=5159) (w:=10338) delta4739 delta4740 (by decide)
theorem b4739_4742 : Nat.count Nat.Prime 24689295360+12356 ≤ Nat.count Nat.Prime 24689590129 :=
  join_positive_delta (a:=24689295360) (b:=24689541120) (c:=24689590129) (u:=10338) (v:=2018) (w:=12356) b4739_4741 delta4741 (by decide)
theorem b4736_4742 : Nat.count Nat.Prime 24689049600+22728 ≤ Nat.count Nat.Prime 24689590129 :=
  join_positive_delta (a:=24689049600) (b:=24689295360) (c:=24689590129) (u:=10372) (v:=12356) (w:=22728) b4736_4739 b4739_4742 (by decide)
theorem b4742_4744 : Nat.count Nat.Prime 24689590129+8278 ≤ Nat.count Nat.Prime 24689786880 :=
  join_positive_delta (a:=24689590129) (b:=24689664000) (c:=24689786880) (u:=3133) (v:=5145) (w:=8278) delta4742 delta4743 (by decide)
theorem b4742_4745 : Nat.count Nat.Prime 24689590129+13407 ≤ Nat.count Nat.Prime 24689909760 :=
  join_positive_delta (a:=24689590129) (b:=24689786880) (c:=24689909760) (u:=8278) (v:=5129) (w:=13407) b4742_4744 delta4744 (by decide)
theorem b4745_4747 : Nat.count Nat.Prime 24689909760+10238 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24689909760) (b:=24690032640) (c:=24690155520) (u:=5199) (v:=5039) (w:=10238) delta4745 delta4746 (by decide)
theorem b4742_4747 : Nat.count Nat.Prime 24689590129+23645 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24689590129) (b:=24689909760) (c:=24690155520) (u:=13407) (v:=10238) (w:=23645) b4742_4745 b4745_4747 (by decide)
theorem b4736_4747 : Nat.count Nat.Prime 24689049600+46373 ≤ Nat.count Nat.Prime 24690155520 :=
  join_positive_delta (a:=24689049600) (b:=24689590129) (c:=24690155520) (u:=22728) (v:=23645) (w:=46373) b4736_4742 b4742_4747 (by decide)
end ConfirmedCensus24186839040To24690155520
