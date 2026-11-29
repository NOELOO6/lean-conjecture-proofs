module

public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Inverse
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Tactic

/-! # Telescoping products for the deformed exponential function

The derivative of E(x,q) is E(qx,q). In a product of logarithmic
derivatives at x,qx,... the intermediate exponential factors cancel.
-/

@[expose] public section
namespace Conjectures.HannaScaled
open Finset PowerSeries
open scoped PowerSeries
noncomputable section
variable {K : Type*} [Field K] [CharZero K]

def expQ (q : K) : K⟦X⟧ := mk fun n => q^(n.choose 2)/(n.factorial:K)
def logQ (q : K) : K⟦X⟧ := X*derivative K (expQ q)*(expQ q)⁻¹
def scaledProduct (q : K) (n : ℕ) : K⟦X⟧ := ∏ j∈range n,rescale (q^j) (logQ q)
def summand (q c : K) (n : ℕ) : K⟦X⟧ := C (c^n/(n.factorial:K))*scaledProduct q n
def total (q c : K) : K⟦X⟧ := mk fun k => coeff k (∑ j∈range (k+1),summand q c j)

theorem exp_constant (q : K) : constantCoeff (expQ q)=1 := by
  rw [← coeff_zero_eq_constantCoeff_apply,expQ,coeff_mk];simp

theorem tri_succ (n : ℕ) : (n+1).choose 2=n.choose 2+n := by
  rw [Nat.choose_succ_succ,Nat.choose_one_right]
  exact Nat.add_comm _ _

theorem tri_add (n k : ℕ) : (n+k).choose 2=n.choose 2+n*k+k.choose 2 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show n+(k+1)=n+k+1 by omega,tri_succ,ih,tri_succ,Nat.mul_succ];omega

theorem exp_derivative (q : K) : derivative K (expQ q)=rescale q (expQ q) := by
  ext k
  rw [coeff_derivative,coeff_rescale,expQ,coeff_mk,coeff_mk,tri_succ,Nat.factorial_succ,pow_add]
  push_cast
  field_simp

theorem log_cancel (q : K) : logQ q*expQ q=X*rescale q (expQ q) := by
  rw [logQ,mul_assoc,PowerSeries.inv_mul_cancel _ (by simp [exp_constant]),mul_one,exp_derivative]

theorem product_cancel (q : K) (n : ℕ) :
    scaledProduct q n*expQ q=C (q^(n.choose 2))*X^n*rescale (q^n) (expQ q) := by
  induction n with
  | zero => simp [scaledProduct,rescale_one]
  | succ n ih =>
    have h:=congrArg (rescale (q^n)) (log_cancel q)
    simp only [map_mul,rescale_X,rescale_rescale] at h
    rw [scaledProduct,prod_range_succ,← scaledProduct,mul_right_comm,ih]
    rw [mul_assoc,show rescale (q^n) (expQ q)*rescale (q^n) (logQ q)=_ from (mul_comm ..).trans h]
    rw [tri_succ,pow_add,map_mul,pow_succ X,pow_succ' q]
    ring

theorem summand_dvd (q c : K) (n : ℕ) : X^n∣summand q c n := by
  suffices h : X^n∣scaledProduct q n from h.trans (dvd_mul_left ..)
  induction n with
  | zero => simp
  | succ n ih =>
    rw [scaledProduct,prod_range_succ,← scaledProduct,pow_succ]
    apply mul_dvd_mul ih
    rw [logQ,map_mul,map_mul,rescale_X]
    exact (dvd_mul_left ..).trans ((dvd_mul_right ..).trans (dvd_mul_right ..))

theorem total_stable (q c : K) {k N : ℕ} (h : k≤N) :
    coeff k (total q c)=coeff k (∑ j∈range (N+1),summand q c j) := by
  rw [total,coeff_mk,map_sum,map_sum]
  apply sum_subset (range_mono (by omega))
  intro j _ hj
  exact X_pow_dvd_iff.mp (summand_dvd q c j) k (by simp only [mem_range] at hj; omega)

theorem total_product_coeff (q c : K) (n : ℕ) : coeff n (total q c*expQ q)=
    ∑ j∈range (n+1),coeff n (summand q c j*expQ q) := by
  rw [← map_sum,← sum_mul,coeff_mul,coeff_mul]
  apply sum_congr rfl
  rintro ⟨a,b⟩ hab
  have ab:=mem_antidiagonal.mp hab
  rw [total_stable q c (k:=a) (N:=n) (by change a+b=n at ab; omega)]

end
end Conjectures.HannaScaled
