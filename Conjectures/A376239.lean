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
