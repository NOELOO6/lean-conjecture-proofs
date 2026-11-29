import DetGeometry
namespace Ramsey
open OMA.S_oeis_a022344
open scoped goldenRatio
noncomputable section

def normQ (p : ℤ × ℤ) : ℤ := p.1 ^ 2 - p.1*p.2 - p.2^2

theorem norm_step (p : ℤ × ℤ) : normQ (step p) = -normQ p := by
  simp [normQ,step]; ring

theorem norm_iter (p : ℤ × ℤ) (k : ℕ) : (normQ ((step^[k]) p)).natAbs = (normQ p).natAbs := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply',norm_step,Int.natAbs_neg,ih]

theorem norm_same {p q : ℤ × ℤ} (h : sameRow p q) : (normQ p).natAbs = (normQ q).natAbs := by
  obtain ⟨a,b,h⟩ := h
  rw [← norm_iter p a,h,norm_iter]

theorem base_norm (n : ℕ) : (normQ (basePair n)).natAbs = a022344 n := by
  simp [normQ,basePair,a022344,mul_comm]

theorem base_norm_pos (n : ℕ) : 0 < normQ (basePair n) := by
  let p := basePair n
  have h₁ : 0 < gap p := by linarith [(gap_base n).1,phi_bounds.1]
  have h₂ : 0 < gap p + (2*φ-1)*p.2 := by
    have hn : 0 ≤ (p.2:ℝ) := by dsimp [p,basePair]; positivity
    have hc : 0 ≤ 2*φ-1 := by linarith [phi_bounds.1]
    linarith [mul_nonneg hc hn]
  have he : ((normQ p:ℤ):ℝ) = gap p * (gap p + (2*φ-1)*p.2) := by
    simp only [normQ,gap,Int.cast_sub,Int.cast_mul,Int.cast_pow]
    nlinarith only [congrArg (· * ((p.2:ℝ)^2)) phi_eq]
  have hh : 0 < ((normQ p:ℤ):ℝ) := he.symm ▸ mul_pos h₁ h₂
  exact_mod_cast hh

theorem neg_rec {F : ℤ → ℤ} (hF : IsFibSeq F) : IsFibSeq (fun i => -F i) := by
  intro i; simp only [hF i]; ring

theorem pos_from_pair {F : ℤ → ℤ} (hF : IsFibSeq F) (i : ℤ) (hx : 0 < F i)
    (hy : 0 < F (i+1)) : EventuallyPos F := by
  refine ⟨i,fun t ht => ?_⟩
  have h (k : ℕ) : 0 < F (i+k) ∧ 0 < F (i+k+1) := by
    induction k with
    | zero => simpa using And.intro hx hy
    | succ k ih =>
      rw [Nat.cast_succ,← add_assoc]
      exact ⟨ih.2,by change 0 < F ((i+k)+2); rw [hF]; omega⟩
  have e : i+((t-i).toNat:ℤ) = t := by omega
  simpa only [e] using (h (t-i).toNat).1

theorem sign_exclusive {F : ℤ → ℤ} (h : EventuallyPos F) (hn : EventuallyPos (fun i => -F i)) :
    False := by
  obtain ⟨a,ha⟩ := h
  obtain ⟨b,hb⟩ := hn
  have hp := ha (max a b) (le_max_left _ _)
  have hm := hb (max a b) (le_max_right _ _)
  dsimp at hm; omega

theorem orientation_aux {F : ℤ → ℤ} (hF : IsFibSeq F) (i : ℤ)
    (nonzero : F i ≠ 0 ∨ F (i+1) ≠ 0) : EventuallyPos F ∨ EventuallyPos (fun j => -F j) := by
  by_cases hp : 0 ≤ F i ∧ 0 ≤ F (i+1)
  · left
    have h₂ := hF i
    have h₃ := hF (i+1)
    apply pos_from_pair hF (i+2) <;> omega
  by_cases hn : F i ≤ 0 ∧ F (i+1) ≤ 0
  · right
    have h₂ := hF i
    have h₃ := hF (i+1)
    apply pos_from_pair (neg_rec hF) (i+2) <;> dsimp <;> omega
  have h₂ := hF i
  by_cases hp' : 0 ≤ F (i+1) ∧ 0 ≤ F (i+2)
  · left
    have h₃ := hF (i+1)
    have h₄ := hF (i+2)
    apply pos_from_pair hF (i+3) <;> omega
  by_cases hn' : F (i+1) ≤ 0 ∧ F (i+2) ≤ 0
  · right
    have h₃ := hF (i+1)
    have h₄ := hF (i+2)
    apply pos_from_pair (neg_rec hF) (i+3) <;> dsimp <;> omega
  exact orientation_aux hF (i+1) (by omega)
termination_by (F i).natAbs
decreasing_by
  have h : (F (i+1)).natAbs < (F i).natAbs := by omega
  exact h

end
end Ramsey
