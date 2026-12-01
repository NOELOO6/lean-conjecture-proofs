import Bands
namespace FiroozCount

theorem rank_from_rough {x r value below : ℕ} (nonzero : 0<x) (le : r≤x)
    (square : x<(r+1)^2) (small : r.primeCounting=below)
    (count : phi x r.factorial=value) : x.primeCounting=value+below-1 := by
  have eq:=easyPhi_spec (pc:=Nat.primeCounting) (limit:=x) (a:=r) (fun _ _=>rfl) le_rfl square
  rw [easyPhi,if_neg (by omega : x≠0),small,count] at eq
  have mono : below≤x.primeCounting := small ▸ Nat.count_monotone _ (Nat.succ_le_succ le)
  omega

end FiroozCount
#print axioms FiroozCount.rank_from_rough
