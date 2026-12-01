import CacheLoss
import DecadeTable
namespace FiroozCount

theorem end_cached (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ)
    (limit x : ℕ) (ps : List ℕ) (k : ℕ) (empty : ps=[]) :
    cachedLosses cache pc limit x ps k=0 := by subst ps;rfl

theorem end_values (f : ℕ→ℕ) (ps : List ℕ) (empty : ps=[]) :
    sumValues f ps=0 := by subst ps;rfl

theorem join_cached (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ)
    (limit x n : ℕ) (ps : List ℕ) (k v rest : ℕ)
    (chunk : cachedSlice cache pc limit x n ps k=v)
    (tail : cachedLosses cache pc limit x (ps.drop n) (k-n)=rest) :
    cachedLosses cache pc limit x ps k=v+rest :=
  (cached_split cache pc limit x n ps k).trans (congrArg₂ Nat.add chunk tail)

theorem join_values (f : ℕ→ℕ) (n : ℕ) (ps : List ℕ) (v rest : ℕ)
    (chunk : sumValues f (ps.take n)=v) (tail : sumValues f (ps.drop n)=rest) :
    sumValues f ps=v+rest :=
  (sumValues_split f n ps).trans (congrArg₂ Nat.add chunk tail)

/-- Specialize the boundary only after the numerical count is a theorem. -/
theorem count_boundary (e x v : ℕ) (index : 10^e-1=x) (count : x.primeCounting=v) :
    Firoozbakht.below e=v := by
  subst x
  exact (Nat.primeCounting_sub_one (10^e)).symm.trans count

/-- Transport the list under a square-root equality while the inputs are symbolic. -/
theorem outer_root (x y r : ℕ) (qs : List ℕ) (root : x.sqrt=r)
    (known : qs=(fastList r).filter (fun p=>y<p)) :
    qs=(fastList x.sqrt).filter (fun p=>y<p) := by rw [root,known]

end FiroozCount
#print axioms FiroozCount.count_boundary
