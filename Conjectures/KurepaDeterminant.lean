module

public import Conjectures.KurepaColumn

/-! # Exact evaluation of the Kurepa determinant -/
@[expose] public section
namespace Conjectures.Kurepa
open Finset Matrix
noncomputable section

private def minorMatrix (k : ℕ) : Matrix (Fin (k+1)) (Fin (k+1)) ℝ :=
  (eliminated k).submatrix Fin.succ Fin.castSucc

private theorem minor_entry {k : ℕ} (i j : Fin (k+1)) :
    minorMatrix k i j = reduced k i.succ j.castSucc := by
  exact Matrix.updateCol_ne (Fin.castSucc_ne_last j)

private theorem minor_lower (k : ℕ) : (minorMatrix k).IsLowerTriangular := by
  intro i j h
  rw [minor_entry]
  have h' : i.val < j.val := h
  have hj := j.isLt
  refine Fin.lastCases ?_ (fun a => ?_) i h'
  · intro ha
    change k < j.val at ha
    omega
  · intro ha
    change a.val < j.val at ha
    change reduced k a.succ.castSucc j.castSucc=0
    rw [reduced_mid]
    simp [show j.val≠k+1 by omega, show j.val≠a.val by omega,
      show ¬ j.val+1 < a.val by omega]

private theorem prod_shift (k : ℕ) :
    (∏ j : Fin k, ((j.val:ℝ)+2))=((k+1).factorial:ℝ) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Fin.prod_univ_castSucc,Nat.factorial_succ (k+1)]
    simp only [Fin.val_castSucc,Fin.val_last,ih,Nat.cast_mul,Nat.cast_succ]
    ring

private theorem minor_det (k : ℕ) : (minorMatrix k).det=((k+1).factorial:ℝ) := by
  rw [Matrix.det_of_isLowerTriangular _ (minor_lower k),Fin.prod_univ_castSucc]
  have ha (j : Fin k) : minorMatrix k j.castSucc j.castSucc=(j.val:ℝ)+2 := by
    rw [minor_entry]
    change reduced k j.succ.castSucc j.castSucc.castSucc=_
    rw [reduced_mid]
    simp [show j.val≠k+1 by have := j.isLt;omega]
  have hb : minorMatrix k (Fin.last k) (Fin.last k)=1 := by
    rw [minor_entry]
    change reduced k (Fin.last (k+1)) (Fin.last k).castSucc=1
    simp [reduced_bottom]
  simp only [ha,hb,mul_one,prod_shift]

private theorem nonzero_row {k : ℕ} (i : Fin (k+2)) (hi : i≠0) : column k i=0 := by
  refine Fin.cases ?_ (fun j => ?_) i hi
  · simp
  · intro _
    refine Fin.lastCases ?_ (fun a => ?_) j
    · exact column_bottom k
    · exact column_mid a

theorem exact_value (k : ℕ) : (kurepa (k+6):ℝ) =
    (-1:ℝ)^(k+1) * ((k+1).factorial:ℝ) * (6+((k:ℝ)+3)*q (k+1)) := by
  rw [←eliminated_det,Matrix.det_succ_column _ (Fin.last (k+1)),sum_eq_single (0:Fin (k+2))]
  · simp only [Fin.val_zero,Fin.val_last,zero_add,Fin.succAbove_last]
    have e : (eliminated k).submatrix (0:Fin (k+2)).succAbove Fin.castSucc=minorMatrix k := by rfl
    rw [e,minor_det]
    rw [eliminated,Matrix.updateCol_self,column_top]
    ring
  · intro i _ hi
    simp [eliminated,Matrix.updateCol_self,nonzero_row i hi]
  · simp

end
end Conjectures.Kurepa
