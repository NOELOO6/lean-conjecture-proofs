import Mathlib

/-! # One-row Schur functions in power-sum coordinates -/

namespace Conjectures.HurwitzCurve
open Finset PowerSeries
noncomputable section
variable {K : Type*} [Field K] [CharZero K]

/-- The logarithm of the generating series of the complete symmetric functions. -/
def schurLog (q : ℕ → K) : PowerSeries K :=
  mk fun d => if d=0 then 0 else q d / (d : K)

/-- One-row Schur functions in the power-sum variables. -/
def oneRow (q : ℕ → K) : PowerSeries K :=
  (PowerSeries.exp K).subst (schurLog q)

lemma schurLog_zero (q : ℕ → K) : constantCoeff (schurLog q) = 0 := by
  rw [←coeff_zero_eq_constantCoeff_apply]
  simp [schurLog]

lemma subst_constant {g : PowerSeries K} (hg : constantCoeff g=0) (f : PowerSeries K) :
    constantCoeff (f.subst g) = constantCoeff f := by
  rw [←coeff_zero_eq_constantCoeff_apply,coeff_subst' (HasSubst.of_constantCoeff_zero' hg)]
  have h : Function.support (fun j => coeff j f • coeff 0 (g^j)) ⊆ ({0}:Finset ℕ) := by
    intro j hj
    by_contra hn
    have hne : j≠0 := by simpa using hn
    apply hj
    change coeff j f • coeff 0 (g^j)=0
    rw [coeff_zero_eq_constantCoeff_apply,map_pow,hg,zero_pow hne,smul_zero]
  rw [finsum_eq_sum_of_support_subset _ h]
  simp [coeff_zero_eq_constantCoeff_apply]

lemma oneRow_zero (q : ℕ → K) : coeff 0 (oneRow q) = 1 := by
  rw [coeff_zero_eq_constantCoeff_apply, oneRow, subst_constant (schurLog_zero q), constantCoeff_exp]

lemma schurLog_derivative (q : ℕ → K) (k : ℕ) : coeff k (derivative K (schurLog q)) = q (k+1) := by
  rw [coeff_derivative, schurLog, coeff_mk, if_neg (by omega), Nat.cast_add_one]
  exact div_mul_cancel₀ _ (by exact_mod_cast Nat.succ_ne_zero k)

theorem newton (q : ℕ → K) (n : ℕ) :
    ((n:K)+1)*coeff (n+1) (oneRow q) =
      ∑ j ∈ range (n+1), q (j+1)*coeff (n-j) (oneRow q) := by
  have he : derivative K (oneRow q) = derivative K (schurLog q) * oneRow q := by
    rw [oneRow, derivative_subst (.of_constantCoeff_zero' (schurLog_zero q)), derivative_exp, mul_comm]
  have hc := congrArg (coeff n) he
  rw [coeff_derivative,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at hc
  simpa only [schurLog_derivative, mul_comm (coeff (n+1) (oneRow q))] using hc

end
end Conjectures.HurwitzCurve
