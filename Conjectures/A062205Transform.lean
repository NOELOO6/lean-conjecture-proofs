import Conjectures.AlignmentMoments
import Mathlib.Tactic.LinearCombination

/-! # The signed binomial transform in OEIS A062205

Bala also observed an identity linking alignments of strings of length four
to alignments of strings of length two (A055203). The shifted binomial
polynomial satisfies 6 C(m+1,4) = C(m,2)(C(m,2)−1). Applying the alignment
counting functional accounts for the extra factor of two.
-/

namespace A062205
open Finset Conjectures.Alignment
noncomputable section

private theorem shifted_binomial (m : ℕ) :
    6*((m+1).choose 4 : ℤ) = (m.choose 2 : ℤ)*((m.choose 2 : ℤ)-1) := by
  obtain _|_|m := m
  · decide
  · decide
  let b : ℤ := ((m+2).choose 2 : ℕ)
  let c : ℤ := ((m+3).choose 4 : ℕ)
  change 6*c=b*(b-1)
  have h₂ := congrArg (fun z : ℕ => (z:ℤ)) (Nat.descFactorial_eq_factorial_mul_choose (m+2) 2)
  have h₄ := congrArg (fun z : ℕ => (z:ℤ)) (Nat.descFactorial_eq_factorial_mul_choose (m+3) 4)
  have hb : 2*b=((m:ℤ)+2)*(m+1) := by
    simpa [b,Nat.descFactorial,Nat.factorial,mul_comm] using h₂.symm
  have hc : 24*c=(m:ℤ)*(m+1)*(m+2)*(m+3) := by
    simpa [c,Nat.descFactorial,Nat.factorial,mul_comm,mul_assoc,mul_left_comm] using h₄.symm
  have he : 4*(6*c) = 4*(b*(b-1)) := calc
    _ = (m:ℤ)*(m+1)*(m+2)*(m+3) := by linarith only [hc]
    _ = (((m:ℤ)+2)*(m+1))*(((m:ℤ)+2)*(m+1)-2) := by ring
    _ = _ := by rw [← hb];ring
  linarith

private def weight (n k : ℕ) : ℤ := (-1:ℤ)^(n-k)*n.choose k

private theorem decomposition (n : ℕ) :
    (6:ℤ)^n • (fun m : ℕ => samples 4 n (m+1)) =
      ∑ k ∈ range (n+1), weight n k • samples 2 (n+k) := by
  funext m
  simp only [Pi.smul_apply,Finset.sum_apply,smul_eq_mul,samples]
  rw [← mul_pow,shifted_binomial,mul_pow,sub_eq_add_neg,add_pow,Finset.mul_sum]
  apply sum_congr rfl
  intro k _
  simp only [weight,pow_add]
  ring

/-- The additional empirical formula of December 2019, with integer
denominators cleared. The length-two counts are OEIS A055203. -/
theorem binomial_transform (n : ℕ) (hn : 0<n) :
    2*(6:ℤ)^n*(alignmentCount 4 n : ℤ) =
      ∑ k ∈ range (n+1), (-1:ℤ)^(n-k)*n.choose k*(alignmentCount 2 (n+k) : ℤ) := by
  let J := 4*n
  have hshift := moment_shift J (samples 4 n)
  have hz : difference (samples 4 n) (J+1)=0 := by
    rw [difference_eq_count,width_zero (by dsimp [J]; omega),Nat.cast_zero]
  have hz' : samples 4 n 0=0 := by simp [samples,hn.ne']
  rw [hz,hz',moment_samples 4 n (by rfl),add_zero,sub_zero] at hshift
  have h := congrArg (moment J) (decomposition n)
  rw [map_smul,map_sum,hshift] at h
  simp only [map_smul,smul_eq_mul] at h
  calc
    _ = (6:ℤ)^n*(2*(alignmentCount 4 n : ℤ)) := by ring
    _ = _ := h.trans (sum_congr rfl (by
      intro k hk
      rw [moment_samples 2 (n+k) (by dsimp [J]; have := mem_range.mp hk; omega)]
      rfl))

#print axioms binomial_transform
end
end A062205
