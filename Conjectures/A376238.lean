/-
Repeated deletion in a triangular array of queues

Where do prescribed runs appear after repeated deletions in the triangular array of
queues?

Ali Sada and M. F. Hasler distribute consecutive integers into columns of lengths 1, 2,
3, and so on. When the next integer comes off the bottom of column k, the top of every
later column shifts one place left. Record the column of every removal. They conjectured
that at every deletion level r, each prescribed run of k−1 copies of k starts at (k−1)r +
T(k−2) + 1 and has r smaller entries immediately before it.

The Lean proof follows the original board. A cell below the top stays in its column until
its own removal. The tops form an ordered list. Choosing a column takes that rank from
the list, so the triangular subsequence is obtained by repeatedly filling the indicated
vacant slot of a new sequence. A run of k−1 selections of rank k fills consecutive
positions. Removing these positions commutes with the placement of all other letters.
This proves the run and its preceding entries by induction for arbitrarily many
deletions.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A376239.md
-/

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
