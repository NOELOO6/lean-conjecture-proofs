module

public import Conjectures.KurepaMatrix

/-! # A column operation that isolates the top corner -/
@[expose] public section
namespace Conjectures.Kurepa
open Finset Matrix
noncomputable section

def weight {k : ℕ} (j : Fin (k+2)) : ℝ :=
  if j.val < k then q j.val else if j.val=k then 4 else 1

def column (k : ℕ) (i : Fin (k+2)) : ℝ := ∑ j, weight j * reduced k i j

def eliminated (k : ℕ) := (reduced k).updateCol (Fin.last (k+1)) (column k)

theorem eliminated_det (k : ℕ) : (eliminated k).det=(kurepa (k+6):ℝ) := by
  unfold eliminated column
  rw [show (fun i => ∑ j, weight j * reduced k i j) =
     (fun i => ∑ j, weight j • reduced k i j) by rfl, Matrix.det_updateCol_sum]
  simpa [weight] using reduced_det k

private theorem split_column (k : ℕ) (i : Fin (k+2)) :
    column k i = (∑ j : Fin k, q j.val * reduced k i j.castSucc.castSucc) +
      4 * reduced k i (Fin.last k).castSucc + reduced k i (Fin.last (k+1)) := by
  unfold column
  rw [Fin.sum_univ_castSucc,Fin.sum_univ_castSucc]
  simp [weight,Fin.is_lt]

theorem column_top (k : ℕ) : column k 0=6+((k:ℝ)+3)*q (k+1) := by
  rw [split_column,←short_sum]
  simp only [reduced_top,Fin.val_castSucc,Fin.val_last]
  simp only [show k≠k+1 by omega,if_false,if_true,mul_one]
  have h : (∑ j : Fin k, q j.val*(if j.val=k+1 then (3:ℝ) else 1)) =
      ∑ j∈range k,q j := by
    rw [←Fin.sum_univ_eq_sum_range]
    apply sum_congr rfl
    intro j _
    simp [show j.val≠k+1 by have := j.isLt;omega]
  rw [h]
  ring

theorem column_bottom (k : ℕ) : column k (Fin.last (k+1))=0 := by
  rw [split_column]
  simp only [reduced_bottom,Fin.val_castSucc,Fin.val_last]
  have h (j : Fin k) : j.val≠k ∧ j.val≠k+1 := by have := j.isLt;omega
  simp [h,show k≠k+1 by omega]

private theorem truncated (k : ℕ) (i : Fin k) :
    (∑ j : Fin k, if j.val+1 < i.val then q j.val else 0) =
      ∑ j∈range (i.val-1),q j := by
  rw [Fin.sum_univ_eq_sum_range (fun j => if j+1 < i.val then q j else 0)]
  rw [←sum_filter]
  congr 1
  ext j
  simp only [mem_filter,mem_range]
  have := i.isLt
  omega

theorem column_mid {k : ℕ} (i : Fin k) : column k i.succ.castSucc=0 := by
  have hi := i.isLt
  rw [split_column]
  simp only [reduced_mid,Fin.val_castSucc,Fin.val_last]
  have hki : k≠i.val := by omega
  have hk1 : ¬ k+1 < i.val := by omega
  simp only [show k≠k+1 by omega,hki,hk1,if_false,if_true,mul_zero,add_zero]
  have he (j : Fin k) :
      q j.val*(if j.val=k+1 then -1 else if j.val=i.val then (i.val:ℝ)+2 else
          if j.val+1 < i.val then -1 else 0) =
       (if j=i then q i.val*((i.val:ℝ)+2) else 0) -
       (if j.val+1 < i.val then q j.val else 0) := by
    have hj := j.isLt
    by_cases a : j=i
    · subst j;simp [show i.val≠k+1 by omega]
    · have b : j.val≠i.val := fun e => a (Fin.ext e)
      simp [a,b,show j.val≠k+1 by omega]
      split_ifs <;> ring
  simp_rw [he]
  rw [sum_sub_distrib,truncated]
  simp only [sum_ite_eq',mem_univ,if_true]
  linarith [balance i.val]

end
end Conjectures.Kurepa
