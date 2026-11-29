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

public import Conjectures.ColumnDynamics

/-! # A376239. Every iterated triangular deletion has the predicted runs

Both sequence indices and column numbers are converted here to the
one-based conventions of Ali Sada and M. F. Hasler.
-/

@[expose] public section
namespace Conjectures.ColumnDeletion
noncomputable section

def entry (r n : ℕ) := layers game (r-1) (n-1)+1
def firstOfRun (r k : ℕ) := (k-1)*r+tri (k-2)+1

theorem all_runs (r k : ℕ) (hr : 1≤r) (hk : 2≤k) :
    (∀ u<r,entry r (firstOfRun r k-r+u)<k) ∧
    (∀ j<k-1,entry r (firstOfRun r k+j)=k) := by
  let t:=k-2
  have ek : k=t+2 := by dsimp [t];omega
  have start : firstOfRun r k=rowStart r t+r+1 := by
    unfold firstOfRun rowStart
    rw [ek,show t+2-1=t+1 by omega,show t+2-2=t by omega];ring
  have h:=hasler_sada (r-1)
  rw [show r-1+1=r by omega] at h
  constructor
  · intro u hu
    rw [entry,start,show rowStart r t+r+1-r+u-1=rowStart r t+u by omega]
    have b:=(h t).1 u hu;omega
  · intro j hj
    rw [entry,start,show rowStart r t+r+1+j-1=rowStart r t+r+j by omega,
      (h t).2 j (by omega)]
    omega

end
end Conjectures.ColumnDeletion
