module
public import PrimeBatchCensus
import PositiveBatch19655393280To19656376320
import PositiveBatch19656376320To19656990720
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem delta5120 : Nat.count Nat.Prime 19656253440+5217 ≤ Nat.count Nat.Prime 19656376320 := PositiveBatch19655393280To19656376320.bound7
theorem delta5121 : Nat.count Nat.Prime 19656376320+5251 ≤ Nat.count Nat.Prime 19656499200 := PositiveBatch19656376320To19656990720.bound0
theorem delta5122 : Nat.count Nat.Prime 19656499200+5202 ≤ Nat.count Nat.Prime 19656622080 := PositiveBatch19656376320To19656990720.bound1
theorem delta5123 : Nat.count Nat.Prime 19656622080+5187 ≤ Nat.count Nat.Prime 19656744960 := PositiveBatch19656376320To19656990720.bound2
theorem delta5124 : Nat.count Nat.Prime 19656744960+5217 ≤ Nat.count Nat.Prime 19656867840 := PositiveBatch19656376320To19656990720.bound3
theorem delta5125 : Nat.count Nat.Prime 19656867840+1736 ≤ Nat.count Nat.Prime 19656908323 := PositiveBatch19656376320To19656990720.bound4
theorem delta5126 : Nat.count Nat.Prime 19656908323+3459 ≤ Nat.count Nat.Prime 19656990720 := PositiveBatch19656376320To19656990720.bound5
theorem b5120_5122 : Nat.count Nat.Prime 19656253440+10468 ≤ Nat.count Nat.Prime 19656499200 :=
  join_positive_delta (a:=19656253440) (b:=19656376320) (c:=19656499200) (u:=5217) (v:=5251) (w:=10468) delta5120 delta5121 (by decide)
theorem b5122_5124 : Nat.count Nat.Prime 19656499200+10389 ≤ Nat.count Nat.Prime 19656744960 :=
  join_positive_delta (a:=19656499200) (b:=19656622080) (c:=19656744960) (u:=5202) (v:=5187) (w:=10389) delta5122 delta5123 (by decide)
theorem b5120_5124 : Nat.count Nat.Prime 19656253440+20857 ≤ Nat.count Nat.Prime 19656744960 :=
  join_positive_delta (a:=19656253440) (b:=19656499200) (c:=19656744960) (u:=10468) (v:=10389) (w:=20857) b5120_5122 b5122_5124 (by decide)
theorem b5124_5126 : Nat.count Nat.Prime 19656744960+6953 ≤ Nat.count Nat.Prime 19656908323 :=
  join_positive_delta (a:=19656744960) (b:=19656867840) (c:=19656908323) (u:=5217) (v:=1736) (w:=6953) delta5124 delta5125 (by decide)
theorem b5124_5127 : Nat.count Nat.Prime 19656744960+10412 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19656744960) (b:=19656908323) (c:=19656990720) (u:=6953) (v:=3459) (w:=10412) b5124_5126 delta5126 (by decide)
theorem b5120_5127 : Nat.count Nat.Prime 19656253440+31269 ≤ Nat.count Nat.Prime 19656990720 :=
  join_positive_delta (a:=19656253440) (b:=19656744960) (c:=19656990720) (u:=20857) (v:=10412) (w:=31269) b5120_5124 b5124_5127 (by decide)
end ConfirmedCensus19153674240To19656990720
