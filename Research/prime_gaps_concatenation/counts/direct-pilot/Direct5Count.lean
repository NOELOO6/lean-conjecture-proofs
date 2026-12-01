import DirectLoss
import Loss5Input
import Loss5DirectFrom7To42Total
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Direct5
theorem verified : phi 99999 (184:ℕ).factorial=10163 := by
  have h:=direct_sieve_losses (x:=99999) (y:=184) (a:=17) (by decide) Lmo5.index_actual
  have a : (17:ℕ).primeCounting=7 := (Loss5.ranks 17 (by decide)).symm.trans (by decide +kernel)
  have b : (184:ℕ).primeCounting=42 := (Loss5.ranks 184 (by decide)).symm.trans (by decide +kernel)
  have v : phi 99999 (17:ℕ).factorial=18053 := (Atlas5.wheel17_ok _).symm.trans (by decide +kernel)
  rw [a,b,Loss5DirectFrom7To42.total,v] at h;omega
end FiroozCount.Direct5
#print axioms FiroozCount.Direct5.verified
