import FastLevels
import LowerUpperPrimeCount

namespace FiroozCount
set_option maxHeartbeats 0
set_option maxRecDepth 100000

private def countAtRoot (n r : ℕ) :=
  let ps:=fastLevels r
  evalPhi ps n+ps.length+4-1

private theorem count_at (n r v : ℕ) (rt : n.sqrt=r) (lo : 7≤r)
    (h : countAtRoot n r=v) : n.primeCounting=v := by
  rw [←legendre_spec,legendre,rt,if_neg (by omega : ¬ r<7)]
  simpa only [countAtRoot,fastLevels_spec] using h

theorem lower_cutoff_rank : (215443:ℕ).primeCounting=19244 :=
  count_at 215443 464 19244 (by decide +kernel) (by decide) (by decide +kernel)

theorem upper_cutoff_rank : (861772:ℕ).primeCounting=68473 :=
  count_at 861772 928 68473 (by decide +kernel) (by decide) (by decide +kernel)

theorem rough_of_lower_upper
    (lower : phi 9999999999999999 (215443:ℕ).factorial=460465621186423)
    (upper : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))
      19244 49229=46811866351027) : phi 9999999999999999 (861772:ℕ).factorial=413653754835396 :=
  ten_quadrillion_rough_join lower_cutoff_rank upper_cutoff_rank lower upper

end FiroozCount
#print axioms FiroozCount.lower_cutoff_rank
#print axioms FiroozCount.upper_cutoff_rank
#print axioms FiroozCount.rough_of_lower_upper
