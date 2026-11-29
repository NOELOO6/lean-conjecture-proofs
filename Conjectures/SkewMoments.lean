module

public import Conjectures.SkewOperators
public import Mathlib.RingTheory.PowerSeries.Basic

/-! # Endpoint recurrence for ordinary weighted Dyck walks

A walk with r down steps ending at height h takes exactly 2r+h steps.
Removing its last step gives equations for the truncated series at
every height. Each down step adds one unit of semilength. -/
@[expose] public section
namespace Conjectures.Skew
open Finset PowerSeries
open scoped PowerSeries
variable {R : Type*} [CommRing R]

def walk (q : R) (t h : ℕ) := (ordinaryOp q^t) vacuum h

theorem walk_zero (q : R) (t : ℕ) :
    walk q (t+1) 0=qnum q 1*walk q t 1 := by
  rw [walk,pow_succ' (ordinaryOp q)]
  simp [Module.End.mul_apply,ordinaryOp,walk]

theorem walk_succ (q : R) (t h : ℕ) :
    walk q (t+1) (h+1)=walk q t h+qnum q (h+2)*walk q t (h+2) := by
  rw [walk,pow_succ' (ordinaryOp q)]
  simp [Module.End.mul_apply,ordinaryOp,walk]

theorem walk_outside (q : R) {t h : ℕ} (lt : t < h) : walk q t h=0 := by
  induction t generalizing h with
  | zero =>
    obtain ⟨i,rfl⟩:=Nat.exists_eq_succ_of_ne_zero lt.ne'
    simp [walk,vacuum]
  | succ t ih =>
    obtain ⟨i,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : h≠0)
    rw [walk_succ,ih (by omega),ih (by omega)];simp

theorem walk_diag (q : R) (t : ℕ) : walk q t t=1 := by
  induction t with
  | zero => simp [walk,vacuum]
  | succ t ih => rw [walk_succ,ih,walk_outside q (by omega)];simp

def moment (q : R) (r h : ℕ) := walk q (2*r+h) h

theorem moment_zero (q : R) (h : ℕ) : moment q 0 h=1 := by simp [moment,walk_diag]
theorem moment_base (q : R) (r : ℕ) :
    moment q (r+1) 0=qnum q 1*moment q r 1 := by
  simpa [moment,show 2*(r+1)=2*r+1+1 by omega] using walk_zero q (2*r+1)
theorem moment_succ (q : R) (r h : ℕ) :
    moment q (r+1) (h+1)=moment q (r+1) h+qnum q (h+2)*moment q r (h+2) := by
  simpa [moment,show 2*r+(h+2)=2*(r+1)+h by omega,Nat.add_assoc] using
    walk_succ q (2*(r+1)+h) h

theorem moment_entry (q : R) (r : ℕ) : entry q r 0=moment q r 0 := by
  simp [entry,moment,walk,observe]

noncomputable section
abbrev Series := ℚ⟦X⟧
def partialM (n h : ℕ) : Series :=
  ∑ r∈range (n+1), X^r * moment (X : Series) r h

theorem partial_zero (h : ℕ) : partialM 0 h=1 := by simp [partialM,moment_zero]

theorem partial_base (n : ℕ) : partialM (n+1) 0=1+X*qnum (X:Series) 1*partialM n 1 := by
  rw [partialM,sum_range_succ',moment_zero,pow_zero,one_mul]
  rw [add_comm,partialM,mul_sum]
  congr 1
  apply sum_congr rfl;intro r _
  rw [moment_base,pow_succ];ring

theorem partial_succ (n h : ℕ) :
    partialM (n+1) (h+1)=partialM (n+1) h+X*qnum (X:Series) (h+2)*partialM n (h+2) := by
  unfold partialM
  rw [sum_range_succ' (fun r => X^r*moment (X:Series) r (h+1)),
    sum_range_succ' (fun r => X^r*moment (X:Series) r h)]
  simp only [pow_zero,one_mul,moment_zero,mul_sum]
  have he (r : ℕ) : X^(r+1)*moment (X:Series) (r+1) (h+1) =
      X^(r+1)*moment X (r+1) h + X*qnum X (h+2)*(X^r*moment X r (h+2)) := by
    rw [moment_succ,pow_succ];ring
  simp only [he,sum_add_distrib];abel

end
end Conjectures.Skew
