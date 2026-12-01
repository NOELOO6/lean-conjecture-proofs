import Loss5Input
import Loss5From7To42Total
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5
theorem initial : layers 99999 184 66=(9953:ℤ) := by
  have h:=indexed_start (x:=99999) (y:=184) (a:=17) (p:=73) (by decide) (by decide) (by decide) (by decide) Lmo5.index_actual
  have a : (17:ℕ).primeCounting=7 := (ranks 17 (by decide)).symm.trans (by decide +kernel)
  have b : (184:ℕ).primeCounting=42 := (ranks 184 (by decide)).symm.trans (by decide +kernel)
  have v : phi 99999 (17:ℕ).factorial=18053 := (Atlas5.wheel17_ok _).symm.trans (by decide +kernel)
  rw [a,b,Loss5From7To42.total,v] at h;exact h
end FiroozCount.Loss5
