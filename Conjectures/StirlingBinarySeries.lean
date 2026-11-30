import Conjectures.StirlingBinaryBasis

namespace Conjectures.StirlingBinary
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

abbrev PS := PowerSeries ℚ

/-- Coefficient in the exponential normalization. -/
def ec (n : ℕ) (A : PS) : ℚ := coeff n A * n.factorial

lemma ec_deriv (n : ℕ) (A : PS) : ec n (derivative ℚ A)=ec (n+1) A := by
  simp only [ec,coeff_derivative,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add,Nat.cast_one]
  ring

lemma ec_ext {A B : PS} (h : ∀ n, ec n A=ec n B) : A=B := by
  ext n
  exact (mul_right_cancel₀ (by positivity : (n.factorial:ℚ)≠0)) (h n)

def jet (c : ℤ) : PS := mk fun
  | 0 => 0
  | n+1 => (c:ℚ)^n/((n+1).factorial:ℚ)

@[simp] theorem jet_zero (c : ℤ) : constantCoeff (jet c)=0 := rfl

theorem ec_jet (c : ℤ) (n : ℕ) : ec (n+1) (jet c)=(c:ℚ)^n := by
  simp [ec,jet, Nat.factorial_ne_zero]

theorem jet_deriv (c : ℤ) : derivative ℚ (jet c)=1+C (c:ℚ)*jet c := by
  apply ec_ext
  intro n
  rw [ec_deriv,ec_jet]
  cases n with
  | zero => simp [ec,coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    have e := ec_jet c n
    simp only [ec,map_add,coeff_one,if_neg (Nat.succ_ne_zero _),zero_add,coeff_C_mul] at *
    rw [mul_assoc,e,pow_succ']

theorem jet_deriv_exp (c : ℤ) : derivative ℚ (jet c)=rescale (c:ℚ) (exp ℚ) := by
  apply ec_ext
  intro n
  rw [ec_deriv,ec_jet]
  simp [ec,coeff_rescale,coeff_exp, Nat.factorial_ne_zero]

theorem jet_hasSubst (c : ℤ) : HasSubst (jet c) :=
  HasSubst.of_constantCoeff_zero' (jet_zero c)

theorem jet_column (c : ℤ) (n j : ℕ) :
    ec n ((jet c)^j) = (j.factorial:ℚ)*(secondRow c n j : ℚ) := by
  induction n generalizing j with
  | zero =>
    cases j <;> simp [ec,coeff_zero_eq_constantCoeff_apply,secondRow]
  | succ n ih =>
    cases j with
    | zero => simp [ec,secondRow,coeff_one]
    | succ j =>
      have hd : derivative ℚ (jet c^(j+1)) =
          C ((j+1:ℕ):ℚ) * (jet c^j+C (c:ℚ)*jet c^(j+1)) := by
        rw [derivative_pow,jet_deriv,Nat.add_sub_cancel,pow_succ]
        simp only [Nat.cast_add_one,map_add,map_one,map_natCast]
        ring
      rw [←ec_deriv,hd,second_next]
      have hj := ih j
      have hj' := ih (j+1)
      simp only [ec,coeff_C_mul,map_add] at *
      rw [Nat.factorial_succ j] at hj' ⊢
      push_cast at *
      linear_combination ((j:ℚ)+1)*hj + (((j:ℚ)+1)*(c:ℚ))*hj'

/-- Coefficients of substitution into a series with zero constant coefficient. -/
theorem ec_subst (c : ℤ) (A : PS) (n : ℕ) :
    ec n (A.subst (jet c)) = ∑ j ∈ range (n+1), ec j A * (secondRow c n j : ℚ) := by
  unfold ec
  rw [coeff_subst' (jet_hasSubst c)]
  have hb : Function.support (fun j => coeff j A • coeff n (jet c^j)) ⊆ (range (n+1) : Set ℕ) := by
    intro j hj
    by_contra h
    have lt : n<j := by change j∉range (n+1) at h; simp only [mem_range] at h; omega
    apply hj
    obtain ⟨p,ep⟩ := X_dvd_iff.mpr (jet_zero c)
    change coeff j A • coeff n (jet c^j)=0
    rw [ep,mul_pow,coeff_X_pow_mul',if_neg (by omega)]
    exact smul_zero _ 
  rw [finsum_eq_sum_of_support_subset _ hb,Finset.sum_mul]
  apply sum_congr rfl
  intro j _
  have e := jet_column c n j
  unfold ec at e
  simp only [smul_eq_mul]
  linear_combination coeff j A * e

end
end Conjectures.StirlingBinary
