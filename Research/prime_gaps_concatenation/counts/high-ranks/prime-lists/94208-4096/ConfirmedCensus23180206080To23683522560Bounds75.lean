module
public import PrimeBatchCensus
import PositiveBatch23682170880To23683031040
import PositiveBatch23683031040To23683522560
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem delta4800 : Nat.count Nat.Prime 23682708545+3220 ≤ Nat.count Nat.Prime 23682785280 := PositiveBatch23682170880To23683031040.bound5
theorem delta4801 : Nat.count Nat.Prime 23682785280+5122 ≤ Nat.count Nat.Prime 23682908160 := PositiveBatch23682170880To23683031040.bound6
theorem delta4802 : Nat.count Nat.Prime 23682908160+5123 ≤ Nat.count Nat.Prime 23683031040 := PositiveBatch23682170880To23683031040.bound7
theorem delta4803 : Nat.count Nat.Prime 23683031040+583 ≤ Nat.count Nat.Prime 23683045072 := PositiveBatch23683031040To23683522560.bound0
theorem delta4804 : Nat.count Nat.Prime 23683045072+4587 ≤ Nat.count Nat.Prime 23683153920 := PositiveBatch23683031040To23683522560.bound1
theorem delta4805 : Nat.count Nat.Prime 23683153920+4754 ≤ Nat.count Nat.Prime 23683269428 := PositiveBatch23683031040To23683522560.bound2
theorem delta4806 : Nat.count Nat.Prime 23683269428+317 ≤ Nat.count Nat.Prime 23683276800 := PositiveBatch23683031040To23683522560.bound3
theorem delta4807 : Nat.count Nat.Prime 23683276800+5091 ≤ Nat.count Nat.Prime 23683399680 := PositiveBatch23683031040To23683522560.bound4
theorem delta4808 : Nat.count Nat.Prime 23683399680+5092 ≤ Nat.count Nat.Prime 23683522560 := PositiveBatch23683031040To23683522560.bound5
theorem b4800_4802 : Nat.count Nat.Prime 23682708545+8342 ≤ Nat.count Nat.Prime 23682908160 :=
  join_positive_delta (a:=23682708545) (b:=23682785280) (c:=23682908160) (u:=3220) (v:=5122) (w:=8342) delta4800 delta4801 (by decide)
theorem b4800_4803 : Nat.count Nat.Prime 23682708545+13465 ≤ Nat.count Nat.Prime 23683031040 :=
  join_positive_delta (a:=23682708545) (b:=23682908160) (c:=23683031040) (u:=8342) (v:=5123) (w:=13465) b4800_4802 delta4802 (by decide)
theorem b4803_4805 : Nat.count Nat.Prime 23683031040+5170 ≤ Nat.count Nat.Prime 23683153920 :=
  join_positive_delta (a:=23683031040) (b:=23683045072) (c:=23683153920) (u:=583) (v:=4587) (w:=5170) delta4803 delta4804 (by decide)
theorem b4800_4805 : Nat.count Nat.Prime 23682708545+18635 ≤ Nat.count Nat.Prime 23683153920 :=
  join_positive_delta (a:=23682708545) (b:=23683031040) (c:=23683153920) (u:=13465) (v:=5170) (w:=18635) b4800_4803 b4803_4805 (by decide)
theorem b4805_4807 : Nat.count Nat.Prime 23683153920+5071 ≤ Nat.count Nat.Prime 23683276800 :=
  join_positive_delta (a:=23683153920) (b:=23683269428) (c:=23683276800) (u:=4754) (v:=317) (w:=5071) delta4805 delta4806 (by decide)
theorem b4807_4809 : Nat.count Nat.Prime 23683276800+10183 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23683276800) (b:=23683399680) (c:=23683522560) (u:=5091) (v:=5092) (w:=10183) delta4807 delta4808 (by decide)
theorem b4805_4809 : Nat.count Nat.Prime 23683153920+15254 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23683153920) (b:=23683276800) (c:=23683522560) (u:=5071) (v:=10183) (w:=15254) b4805_4807 b4807_4809 (by decide)
theorem b4800_4809 : Nat.count Nat.Prime 23682708545+33889 ≤ Nat.count Nat.Prime 23683522560 :=
  join_positive_delta (a:=23682708545) (b:=23683153920) (c:=23683522560) (u:=18635) (v:=15254) (w:=33889) b4800_4805 b4805_4809 (by decide)
end ConfirmedCensus23180206080To23683522560
