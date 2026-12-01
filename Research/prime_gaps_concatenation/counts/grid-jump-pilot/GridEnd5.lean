import Loss5DirectFrom7To42Total
import Word5Q0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.GridEnd5
private theorem rough : phi 99999 (184:ℕ).factorial=10163 := by
  have h:=direct_sieve_losses (x:=99999) (a:=17) (y:=184) (by decide) Lmo5.index_actual
  have a : (17:ℕ).primeCounting=7 := (Loss5.ranks 17 (by decide)).symm.trans (by decide +kernel)
  have b : (184:ℕ).primeCounting=42 := (Loss5.ranks 184 (by decide)).symm.trans (by decide +kernel)
  have wheel : phi 99999 (17:ℕ).factorial=18053 := (Atlas5.wheel17_ok _).symm.trans (by decide +kernel)
  rw [a,b,wheel] at h
  change _=(18053:ℤ)-(linearSum (fun i=>primeLoss 99999 184 (Lmo5.atPrime i)) 7 35:ℤ) at h
  rw [Loss5DirectFrom7To42.total] at h
  omega
theorem final_sum : 10163+WordCert5.pc 184-1-(WordCert5.qv0+triangleFast (WordCert5.pc 184)-triangleFast (WordCert5.pc 316))=Firoozbakht.tabulated 5 := by decide +kernel
theorem count : (99999:ℕ).primeCounting=Firoozbakht.tabulated 5 :=
  count_frozen_root (x:=99999) (y:=184) (r:=316) (ph:=10163) (val:=Firoozbakht.tabulated 5)
    (sums:=WordCert5.qv0) (pc:=WordCert5.pc) (sel:=WordCert5.sel) WordCert5.oracle (by decide +kernel) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) WordCert5.primes_match rough WordCert5.qc0 final_sum
theorem verified : Firoozbakht.below 5=Firoozbakht.tabulated 5 :=
  count_boundary 5 99999 (Firoozbakht.tabulated 5) (by decide) count
end FiroozCount.GridEnd5
#print axioms FiroozCount.GridEnd5.verified
