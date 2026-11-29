module

public import Conjectures.KurkovMatrixPolynomials

/-! # Exact degree after each signed binary update -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset Polynomial
open scoped Polynomial
noncomputable section

def polynomialSweep (b : Bool) (v : ℕ → ℚ[X]) (j : ℕ) : ℚ[X] :=
  ∑ r∈range (j+1),C (signed b j r*(matrix j r:ℚ))*v (r+1)

theorem signed_diag (b : Bool) (j : ℕ) : signed b j j=1 := by
  cases b <;> simp [signed,←two_mul,pow_mul]

theorem sweep_degree (b : Bool) (v : ℕ → ℚ[X]) (a : ℕ) (h : ∀ j,(v j).natDegree=j+a) (j : ℕ) :
    (polynomialSweep b v j).natDegree=j+(a+1) := by
  rw [polynomialSweep,sum_range_succ,signed_diag,matrix_diag];simp only [Nat.cast_one,mul_one,map_one,one_mul]
  have small : (∑ r∈range j,C (signed b j r*(matrix j r:ℚ))*v (r+1)).natDegree≤j+a := by
    apply natDegree_sum_le_of_forall_le
    intro r hr
    exact (natDegree_C_mul_le ..).trans (by rw [h];have := mem_range.mp hr;omega)
  rw [natDegree_add_eq_right_of_natDegree_lt (by rw [h];omega),h];omega

def polyDigits (n e : ℕ) : ℕ → ℕ → ℚ[X]
  | 0,j => (rowPoly j).comp (C 2*X+C (e:ℚ))
  | b+1,j => polynomialSweep (n.testBit (n.log2-b)) (polyDigits n e b) j

theorem digits_degree (n e b j : ℕ) : (polyDigits n e b j).natDegree=j+b := by
  induction b generalizing j with
  | zero =>
    simp only [polyDigits,natDegree_comp,degree_row,Nat.add_zero]
    rw [natDegree_add_C,natDegree_C_mul (by norm_num),natDegree_X,mul_one]
  | succ b ih => exact sweep_degree _ _ b ih j

theorem eval_digits (n e b j k : ℕ) : (polyDigits n e b j).eval (k:ℚ)=
    digits n (powers (2*k+e)) b j := by
  induction b generalizing j with
  | zero => simp [polyDigits,digits,eval_comp,←eval_row]
  | succ b ih =>
    simp only [polyDigits,polynomialSweep,eval_finsetSum,eval_mul,eval_C,ih,digits,sweep]

theorem valuation_le (n : ℕ) (hn : n≠0) : n.factorization 2≤n.log2 := by
  rw [Nat.log2_eq_log_two]
  exact Nat.le_log_of_pow_le (by decide) (Nat.le_of_dvd (by omega) (Nat.ordProj_dvd n 2))

theorem polynomial_rows (n : ℕ) (hn : n≠0) : ∃ p : ℚ[X],p.natDegree=n.log2+1 ∧
    ∀ k : ℕ,p.eval (k:ℚ)=array n k := by
  refine ⟨polyDigits n 1 (n.log2-n.factorization 2) (n.factorization 2+1),?_,fun k => eval_digits ..⟩
  rw [digits_degree];have := valuation_le n hn;omega

end
end Conjectures.KurkovPartitions
