module

public import Conjectures.A376239

/-! # A376238. The triangular subsequence and all its deletion layers -/

@[expose] public section
namespace Conjectures.ColumnDeletion
noncomputable section

theorem triangular_readout (n : ℕ) (hn : 1≤n) : entry 2 n=entry 1 (n*(n+1)/2) := by
  obtain ⟨t,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  have a:=tri_closed (t+1)
  have e : (t+1)*(t+1+1)/2=tri (t+1) := by omega
  change game (kept 1 t)+1=game (((t+1)*(t+1+1)/2)-1)+1
  rw [e,tri];simp [kept,add_comm]

theorem companion : (∀ n,1≤n → entry 2 n=entry 1 (n*(n+1)/2)) ∧
    ∀ r k,2≤r → 2≤k →
      (∀ u<r,entry r (firstOfRun r k-r+u)<k) ∧
      (∀ j<k-1,entry r (firstOfRun r k+j)=k) :=
  ⟨triangular_readout,fun r k hr hk => all_runs r k (by omega) hk⟩

end
end Conjectures.ColumnDeletion
