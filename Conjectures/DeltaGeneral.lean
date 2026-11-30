import Conjectures.DeltaFinal

namespace Conjectures.ExcedanceDelta
open Polynomial Finset
noncomputable section

/-- The two DELTA inputs for arbitrary fixed p, written as the affine polynomial r_j X+s_j. -/
def generalWeight (p : ℝ) (j : ℕ) : ℝ[X] :=
  let k : ℝ := (j/2 : ℕ)
  if j%2=0 then C (k*(1+k*p))*X + C ((k+1)*(1+k*p))
  else C ((k+1)*(1+k*p))*X + C ((k+1)*(1+(k+1)*p))

lemma eval_general_weight (p q : ℝ) (j : ℕ) :
    (generalWeight p j).eval (q-1) = rise p q (j+1) := by
  obtain ⟨k,rfl|rfl⟩ : ∃ k, j=2*k ∨ j=2*k+1 := ⟨j/2,by omega⟩
  · rw [rise_odd];simp [generalWeight];ring
  · rw [show 2*k+1+1=2*(k+1) by omega,rise_even]
    simp [generalWeight, show (2*k+1)/2=k by omega];ring

def generalRow (p : ℝ) : ℕ → ℕ → ℝ[X]
  | 0, _ => 1
  | n+1,h => ∑ j ∈ range (h+1),generalWeight p j*generalRow p n (j+1)

lemma general_eval (p q : ℝ) (n h : ℕ) :
    (generalRow p n h).eval (q-1) = paths p q (2*n+h) h := by
  induction n generalizing h with
  | zero => simp [generalRow,paths_down]
  | succ n ih => simp only [generalRow,eval_finset_sum,eval_mul,eval_general_weight,ih,first_rise]

lemma general_degree (p : ℝ) (n h : ℕ) : (generalRow p n h).natDegree ≤ n := by
  induction n generalizing h with
  | zero => simp [generalRow]
  | succ n ih =>
    rw [generalRow]
    apply natDegree_sum_le_of_forall_le
    intro j _
    have hw : (generalWeight p j).natDegree ≤ 1 := by
      unfold generalWeight
      split <;> apply natDegree_add_le_of_degree_le
      all_goals first | exact (natDegree_C_mul_le ..).trans (by simp) | (rw [natDegree_C]; decide)
    exact (natDegree_mul_le ..).trans (by have := ih (j+1); omega)

/-- The explicit triangle generalization requested in the original question. -/
theorem general_triangle {a : ℕ → ℝ} {p q : ℝ} (h0 : a 0=1)
    (ho : ∀ k, a (2*k+1) = a k)
    (he : ∀ i b, a (2^(i+1)*(2*b+1)) =
      p*a (2^i*(2*b+1))+q*a (2^(i+1)*b)+a (2^i*(4*b+1)))
    (n : ℕ) : a ((4^n-1)/3) =
      ∑ k ∈ range (n+1), (q-1)^(n-k)*(generalRow p n 0).coeff (n-k) := by
  rw [subsequence_paths h0 ho he]
  have hh := general_eval p q n 0
  rw [Nat.add_zero,eval_eq_sum_range' (show (generalRow p n 0).natDegree < n+1 by
    have := general_degree p n 0; omega)] at hh
  rw [←hh]
  simpa [mul_comm] using (sum_range_reflect
    (fun i => (generalRow p n 0).coeff i*(q-1)^i) (n+1)).symm

end
end Conjectures.ExcedanceDelta
