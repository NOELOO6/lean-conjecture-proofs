import Conjectures.StirlingBinaryRecurrence
import Conjectures.StirlingBinarySeries

namespace Conjectures.StirlingBinary
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def momentSeries (q : ℕ) : PS := mk fun j => (initial q j : ℚ)/(j.factorial:ℚ)

lemma ec_moment (q j : ℕ) : ec j (momentSeries q) = (initial q j : ℚ) := by
  simp [ec,momentSeries,Nat.factorial_ne_zero]

def partialSumEGF (b : ℕ → ℤ) : PS :=
  mk fun
    | 0 => 1
    | n+1 => (↑((∑ k ∈ range (2^n), b k) : ℤ) : ℚ)/((n+1).factorial:ℚ)

def exponent (q : ℕ) : PS :=
  mk fun
    | 0 => 0
    | n+1 => (∑ k ∈ range (n+1),
        (k.factorial:ℚ) * (Nat.stirlingSecond n k:ℚ) * ((q:ℚ)-1)^(n-k))/((n+1).factorial:ℚ)

def generating (q : ℕ) : PS := (momentSeries q).subst (jet (1-(q:ℤ)))

theorem partial_eq (q : ℕ) {b : ℕ → ℤ} (hb : satisfiesRecurrence q b) :
    partialSumEGF b = generating q := by
  have he := recurrence_unique q hb (obeys q)
  subst b
  apply ec_ext
  intro n
  rw [generating,ec_subst]
  simp only [ec_moment]
  cases n with
  | zero => simp [ec,partialSumEGF,secondRow,initial]
  | succ n =>
    have h := (partial_sum (q:ℤ) n).trans (forward_transform (1-(q:ℤ)) (n+1) (initial q))
    have hh := congrArg (fun t : ℤ => (t:ℚ)) h
    push_cast at hh
    simp only [ec,partialSumEGF,coeff_mk]
    rw [div_mul_cancel₀ _ (by positivity)]
    simpa [mul_comm] using hh

lemma ec_euler (A : PS) (n : ℕ) :
    ec n (derivative ℚ A*X) = (n:ℚ)*ec n A := by
  cases n with
  | zero => simp [ec,coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    rw [ec,coeff_succ_mul_X,coeff_derivative,ec,Nat.cast_add_one]
    ring

theorem moment_ode (q : ℕ) :
    (1-C (q:ℚ)*X)*derivative ℚ (momentSeries q)=momentSeries q := by
  have h : derivative ℚ (momentSeries q) = momentSeries q +
      C (q:ℚ)*(derivative ℚ (momentSeries q)*X) := by
    apply ec_ext
    intro n
    rw [ec_deriv,ec_moment,initial]
    have he := ec_euler (momentSeries q) n
    have hm := ec_moment q n
    simp only [ec,map_add,coeff_C_mul] at *
    push_cast
    linear_combination -(q:ℚ)*he - ((q:ℚ)*n+1)*hm
  linear_combination h

def geometric : PS := mk (fun _ => 1)

theorem geometric_identity : geometric*(1-X)=1 := by
  ext n
  cases n with
  | zero => simp [coeff_zero_eq_constantCoeff_apply,geometric]
  | succ n => rw [mul_sub,mul_one,map_sub,coeff_succ_mul_X]; simp [geometric,coeff_one]

lemma subst_one {g : PS} (hg : HasSubst g) : (1:PS).subst g=1 := by
  exact (substAlgHom (R:=ℚ) hg).map_one

lemma subst_const {g : PS} (hg : constantCoeff g=0) (A : PS) :
    constantCoeff (A.subst g) = constantCoeff A := by
  rw [←coeff_zero_eq_constantCoeff_apply,coeff_subst' (HasSubst.of_constantCoeff_zero' hg)]
  have h : Function.support (fun j => coeff j A • coeff 0 (g^j)) ⊆ ({0}:Finset ℕ) := by
    intro j hj
    by_contra hn
    have hne : j≠0 := by simpa using hn
    apply hj
    change coeff j A • coeff 0 (g^j)=0
    rw [coeff_zero_eq_constantCoeff_apply,map_pow,hg,zero_pow hne,smul_zero]
  rw [finsum_eq_sum_of_support_subset _ h]
  simp [coeff_zero_eq_constantCoeff_apply]

theorem exponent_deriv (q : ℕ) : derivative ℚ (exponent q) = geometric.subst (jet ((q:ℤ)-1)) := by
  apply ec_ext
  intro n
  rw [ec_deriv,ec_subst]
  simp only [ec,exponent,geometric,coeff_mk,one_mul,div_mul_cancel₀ _ (by positivity : ((n+1).factorial:ℚ)≠0)]
  apply sum_congr rfl
  intro j _
  simp [secondRow,mul_assoc]

theorem exponent_inverse (q : ℕ) :
    derivative ℚ (exponent q)*(1-jet ((q:ℤ)-1))=1 := by
  have h := congrArg (substAlgHom (R:=ℚ) (S:=ℚ) (jet_hasSubst ((q:ℤ)-1))) geometric_identity
  simpa only [map_mul,map_sub,map_one,coe_substAlgHom,subst_X (jet_hasSubst _),exponent_deriv] using h

end
end Conjectures.StirlingBinary
