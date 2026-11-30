import Conjectures.SelfSchurTableaux

/-! Corner removal proves the reciprocal-factorial determinant for a straight shape. -/
namespace Conjectures.SelfSchur
open Finset Matrix
noncomputable section

lemma baseline_le {n : ℕ} {e : Fin n → ℕ} (he : StrictMono e) (i : Fin n) : i.val ≤ e i := by
  cases n with
  | zero => exact Fin.elim0 i
  | succ n =>
    induction i using Fin.induction with
    | zero => exact Nat.zero_le _
    | succ i ih =>
      have h := he (Fin.castSucc_lt_succ (i := i))
      simp only [Fin.val_succ, Fin.val_castSucc] at *
      omega

lemma lower_degree {n : ℕ} (e : Fin n → ℕ) (i : Fin n) (hi : 0<e i) :
    (∑ j, lower e i j)+1 = ∑ j, e j := by
  have h : ∀ j : Fin n, lower e i j + (if j=i then 1 else 0) = e j := by
    intro j
    by_cases hj : j=i
    · subst j; simp [lower]; omega
    · simp [lower,hj]
  simpa [Finset.sum_add_distrib] using Finset.sum_congr (s₁:=univ) rfl (fun j _ => h j)

lemma aitken_empty (n : ℕ) : aitken (Fin.val : Fin n → ℕ) = 1 := by
  have ht : (factMatrix (Fin.val : Fin n → ℕ)).IsUpperTriangular := by
    intro i j hj
    have h : ¬ i.val ≤ j.val := not_le.mpr hj
    exact if_neg h
  rw [aitken,Matrix.det_of_isUpperTriangular ht]
  simp [factMatrix,factEntry]

lemma standard_normalized {n : ℕ} (d : ℕ) (e : Fin n → ℕ) (he : StrictMono e)
    (hd : ∑ i, e i = (∑ i : Fin n, i.val)+d) :
    (standard d e : ℚ) = (d.factorial:ℚ) * aitken e := by
  classical
  induction d generalizing e with
  | zero =>
    have h : e = Fin.val := by
      ext i
      have hsum : (∑ j : Fin n, j.val) = ∑ j, e j := by simpa using hd.symm
      exact ((Finset.sum_eq_sum_iff_of_le (fun j _ => baseline_le he j)).mp hsum i (mem_univ _)).symm
    subst e
    simp [standard,aitken_empty]
  | succ d ih =>
    have terms (i : Fin n) :
        ((if available e i then standard d (lower e i) else 0 : ℕ):ℚ) =
          (d.factorial:ℚ) * (markedMatrix e i).det := by
      rw [marked_value e he]
      by_cases ha : available e i
      · rw [if_pos ha,if_pos ha]
        apply ih _ ha.2
        have hh := lower_degree e i ha.1
        omega
      · simp [ha]
    have hq : (∑ i, (e i:ℚ)) - (∑ i : Fin n,(i.val:ℚ)) = d+1 := by
      have hh := congrArg (fun t : ℕ => (t:ℚ)) hd
      push_cast at hh
      linarith
    rw [standard,Nat.cast_sum]
    simp_rw [terms]
    rw [← Finset.mul_sum,marked_sum,hq,Nat.factorial_succ]
    push_cast
    ring

def boxes {n : ℕ} (e : Fin n → ℕ) := ∑ i, (e i-i.val)

theorem normalized_count {n : ℕ} (e : Fin n → ℕ) (he : StrictMono e) :
    (standard (boxes e) e : ℚ) / (boxes e).factorial = aitken e := by
  have hd : ∑ i, e i = (∑ i : Fin n, i.val) + boxes e := by
    rw [boxes,← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun i _ => by have h := baseline_le he i; omega)
  rw [standard_normalized _ _ he hd]
  field_simp

end
end Conjectures.SelfSchur
