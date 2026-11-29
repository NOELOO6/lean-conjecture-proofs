module

public import Conjectures.KurepaCoefficients
public import Mathlib.LinearAlgebra.Matrix.Block

/-! # Row reduction of Meštrović's Kurepa determinant

Indices start at zero. Subtracting the first row from the interior rows
leaves a lower triangular minor after deletion of the first row and last column.
-/

@[expose] public section
namespace Conjectures.Kurepa
open Finset Matrix
noncomputable section

def entry (m i j : ℕ) : ℤ :=
  if i=0 then (if j+1=m then 3 else 1)
  else if i+1=m then (if j+1=m then -4 else if j+2=m then 1 else 0)
  else if j+1=m then 2 else if j+2 < i then 0
  else if i=j+1 then (i:ℤ)+2 else 1

def original (m : ℕ) : Matrix (Fin m) (Fin m) ℤ := fun i j => entry m i j

def kurepa (n : ℕ) : ℤ := (original (n-4)).det

def realMatrix (k : ℕ) : Matrix (Fin (k+2)) (Fin (k+2)) ℝ :=
  (original (k+2)).map (Int.castRingHom ℝ)

def flag {k : ℕ} (i : Fin (k+2)) : ℝ := if 0 < i.val ∧ i.val < k+1 then 1 else 0

def reduced (k : ℕ) : Matrix (Fin (k+2)) (Fin (k+2)) ℝ :=
  fun i j => realMatrix k i j - flag i * realMatrix k 0 j

private def lower (k : ℕ) : Matrix (Fin (k+2)) (Fin (k+2)) ℝ :=
  fun i j => (if j=i then 1 else 0) - (if j=0 then flag i else 0)

private theorem lower_det (k : ℕ) : (lower k).det=1 := by
  rw [Matrix.det_of_isLowerTriangular]
  · apply prod_eq_one
    intro i _
    by_cases h : i=0
    · subst i;simp [lower,flag]
    · simp [lower,h]
  · intro i j h
    have hij : j≠i := by intro e;subst j;exact lt_irrefl _ h
    have hj : j≠0 := by intro e;subst j;exact (not_lt_of_ge (Fin.zero_le i)) h
    simp [lower,hij,hj]

theorem reduced_det (k : ℕ) : (reduced k).det=(kurepa (k+6):ℝ) := by
  have he : reduced k = lower k * realMatrix k := by
    ext i j
    simp [reduced,Matrix.mul_apply,lower,sub_mul,Finset.sum_sub_distrib,ite_mul]
  rw [he,Matrix.det_mul,lower_det,one_mul]
  unfold realMatrix kurepa
  rw [show k+6-4=k+2 by omega]
  exact ((Int.castRingHom ℝ).map_det _).symm

theorem reduced_top (k : ℕ) (j : Fin (k+2)) :
    reduced k 0 j = if j.val=k+1 then 3 else 1 := by
  simp [reduced,flag,realMatrix,original,entry,show j.val+1=k+2 ↔ j.val=k+1 by omega]

theorem reduced_bottom (k : ℕ) (j : Fin (k+2)) :
    reduced k (Fin.last (k+1)) j = if j.val=k+1 then -4 else if j.val=k then 1 else 0 := by
  simp [reduced,flag,realMatrix,original,entry,show j.val+1=k+2 ↔ j.val=k+1 by omega,
    show j.val+2=k+2 ↔ j.val=k by omega]

theorem reduced_mid {k : ℕ} (i : Fin k) (j : Fin (k+2)) :
    reduced k i.succ.castSucc j = if j.val=k+1 then -1 else if j.val=i.val then
      (i.val:ℝ)+2 else if j.val+1 < i.val then -1 else 0 := by
  have hi := i.isLt
  simp [reduced,flag,realMatrix,original,entry,Fin.val_succ,show i.val+1 < k+1 by omega,
    show i.val+1+1≠k+2 by omega,show j.val+1=k+2 ↔ j.val=k+1 by omega,
    show j.val+2 < i.val+1 ↔ j.val+1 < i.val by omega]
  split_ifs  <;> push_cast  <;> first | omega | ring

end
end Conjectures.Kurepa
