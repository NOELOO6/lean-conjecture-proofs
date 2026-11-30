import Conjectures.DeltaNewton
import Conjectures.DeltaPaths

namespace Conjectures.ExcedanceDelta
open Polynomial Finset
noncomputable section

def alt : ℕ → ℕ
  | 0 => 0
  | n+1 => 4*alt n + 1

lemma alt_index (n : ℕ) : (4^n-1)/3 = alt n := by
  have h (k : ℕ) : 4^k = 3*alt k+1 := by
    induction k with
    | zero => rfl
    | succ k ih => rw [pow_succ,ih,alt];ring
  rw [h]; omega

def scale (p q : ℝ) : ℕ → ℝ
  | 0 => 1
  | j+1 => lower p q (j+1)*scale p q j

lemma diagonal_heights (p q : ℝ) (j : ℕ) :
    diagWeight p q j = rise p q (2*j)+rise p q (2*j+1) := by
  rw [rise_even,rise_odd]; unfold diagWeight;ring

lemma adjacent_heights (p q : ℝ) (j : ℕ) :
    upper q j * lower p q (j+1) = rise p q (2*j+1)*rise p q (2*j+2) := by
  rw [rise_odd, show 2*j+2=2*(j+1) by omega,rise_even]
  simp [upper,lower];ring

lemma weighted_scale (p q : ℝ) (j : ℕ) :
    upper q j*scale p q (j+1) =
      (rise p q (2*j+1)*rise p q (2*j+2))*scale p q j := by
  rw [scale,←mul_assoc,adjacent_heights]

lemma pair_ground (p q : ℝ) (n : ℕ) :
    paths p q (2*(n+1)) 0 = (rise p q 1)*paths p q (2*n) 0 +
      (rise p q 1*rise p q 2)*paths p q (2*n) 2 := by
  rw [show 2*(n+1)=2*n+1+1 by omega]
  simp only [paths];ring

lemma pair_above (p q : ℝ) (n j : ℕ) :
    paths p q (2*(n+1)) (2*(j+1)) = paths p q (2*n) (2*j) +
      (rise p q (2*(j+1))+rise p q (2*(j+1)+1))*paths p q (2*n) (2*(j+1)) +
      (rise p q (2*(j+1)+1)*rise p q (2*(j+1)+2))*paths p q (2*n) (2*(j+2)) := by
  rw [show 2*(n+1)=2*n+1+1 by omega,show 2*(j+1)=2*j+1+1 by omega,
    show 2*(j+2)=2*j+4 by omega]
  simp only [paths];ring

section
variable {a : ℕ → ℝ} {p q : ℝ} (h0 : a 0=1)
variable (ho : ∀ k, a (2*k+1) = a k)
variable (he : ∀ i b, a (2^(i+1)*(2*b+1)) =
  p*a (2^i*(2*b+1))+q*a (2^(i+1)*b)+a (2^i*(4*b+1)))

include h0 ho he

/-- Pairing steps in a Dyck path recovers the tridiagonal action of the binary map. -/
theorem transfer (n j : ℕ) :
    moment a (alt n) (basis p j) = scale p q j * paths p q (2*n) (2*j) := by
  induction n generalizing j with
  | zero =>
    rw [alt, moment_initial h0, initial_basis]
    cases j <;> simp [scale,paths]
  | succ n ih =>
    rw [alt, append_pair ho he]
    cases j with
    | zero =>
      rw [base_expansion,map_add,moment_Cmul,moment_Cmul,ih,ih]
      simp only [Nat.mul_zero, Nat.mul_one, pair_ground, scale, upper, diagWeight, lower,
        Nat.cast_one, Nat.cast_zero, rise_one, mul_one, one_mul, zero_mul, mul_zero,
        zero_add, add_zero, sub_self]
      have h := adjacent_heights p q 0
      simp [rise, upper, lower] at h ⊢
      ring
    | succ j =>
      rw [newton_expansion,map_add,map_add,moment_Cmul,moment_Cmul,moment_Cmul,ih,ih,ih,
        pair_above]
      rw [←mul_assoc (upper q (j+1)), weighted_scale, diagonal_heights]
      conv_lhs => rhs; rw [←mul_assoc, ←scale]
      ring

theorem subsequence_paths (n : ℕ) : a ((4^n-1)/3) = paths p q (2*n) 0 := by
  have h := transfer h0 ho he n 0
  have hu : moment a (alt n) (basis p 0) = a (alt n) := by
    change moment a (alt n) 1 = _
    simpa using moment_pow a (alt n) 0
  simpa only [alt_index, hu, scale, one_mul, Nat.mul_zero] using h

end

lemma row_degree (n h : ℕ) : (row n h).natDegree ≤ n := by
  induction n generalizing h with
  | zero => simp [row]
  | succ n ih =>
    rw [row]
    apply natDegree_sum_le_of_forall_le
    intro j _
    have hw : (weight j).natDegree ≤ 1 := by
      unfold weight
      apply natDegree_add_le_of_degree_le
      · exact (natDegree_C_mul_le ..).trans (by simp)
      · simp
    exact (natDegree_mul_le ..).trans (by have := ih (j+1); omega)

lemma triangle_value (q : ℝ) (n : ℕ) :
    paths 2 q (2*n) 0 = ∑ k ∈ range (n+1), (q-1)^(n-k)*T n k := by
  have hh := delta_eval q n 0
  rw [Nat.add_zero,eval_eq_sum_range' (show (row n 0).natDegree<n+1 by
    have := row_degree n 0; omega)] at hh
  rw [←hh]
  simp only [T]
  simpa [mul_comm] using (sum_range_reflect
    (fun i => (row n 0).coeff i*(q-1)^i) (n+1)).symm

/-- Both equalities of the proposed formula for every real q and every binary depth. -/
theorem complete (a : ℕ → ℝ → ℝ → ℝ)
    (h0 : ∀ p q, a 0 p q = 1)
    (ho : ∀ n p q, a (2*n+1) p q = a n p q)
    (he : ∀ i b p q, a (2^(i+1)*(2*b+1)) p q =
      p*a (2^i*(2*b+1)) p q + q*a (2^(i+1)*b) p q + a (2^i*(4*b+1)) p q)
    (n : ℕ) (q : ℝ) :
    let m := (4^n-1)/3
    a m 2 q = a m q 2 ∧ a m q 2 = ∑ k ∈ range (n+1), (q-1)^(n-k)*T n k := by
  have h (p q : ℝ) := subsequence_paths (a:=fun i => a i p q) (h0 p q)
    (fun k => ho k p q) (fun i b => he i b p q) n
  dsimp only
  rw [h 2 q,h q 2,←paths_swap 2 q]
  exact ⟨rfl,triangle_value q n⟩

end
end Conjectures.ExcedanceDelta
