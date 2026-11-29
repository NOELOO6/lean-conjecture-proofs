module

public import Mathlib.Algebra.BigOperators.Group.Finset.Pi
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Log
public import Mathlib.RingTheory.Polynomial.Pochhammer
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! # The matrix whose square is its southeast submatrix (A078121) -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

/-- Evaluate the published triangular recursion using only earlier rows. -/
def matrix : (i j : ℕ) → ℕ
  | 0,j => if j=0 then 1 else 0
  | _+1,0 => 1
  | i+1,j+1 => ∑ r : Fin (i+1),matrix i r.val*matrix r.val j
termination_by i j => i
decreasing_by all_goals omega

theorem matrix_zero (i : ℕ) : matrix i 0=1 := by cases i <;> simp [matrix]

theorem matrix_step (i j : ℕ) : matrix (i+1) (j+1)=
    ∑ r∈range (i+1),matrix i r*matrix r j := by
  rw [matrix];exact Fin.sum_univ_eq_sum_range (fun r => matrix i r*matrix r j) _

theorem matrix_above (i j : ℕ) (h : i<j) : matrix i j=0 := by
  induction i using Nat.strong_induction_on generalizing j with
  | h i ih =>
    cases i with
    | zero => simp [matrix,show j≠0 by omega]
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        rw [matrix_step]
        apply sum_eq_zero
        intro r hr
        have er := mem_range.mp hr
        simp [ih r (by omega) j (by omega)]

theorem matrix_diag (i : ℕ) : matrix i i=1 := by
  induction i with
  | zero => simp [matrix]
  | succ i ih =>
    rw [matrix_step,sum_range_succ]
    rw [sum_eq_zero (fun r hr => by rw [matrix_above r i (mem_range.mp hr),mul_zero]),zero_add,ih,one_mul]

theorem matrix_subdiag (i : ℕ) : matrix (i+1) i=2^i := by
  induction i with
  | zero => simp [matrix_zero]
  | succ i ih =>
    rw [matrix_step,sum_range_succ,sum_range_succ]
    rw [sum_eq_zero (fun r hr => by rw [matrix_above r i (mem_range.mp hr),mul_zero]),zero_add]
    rw [matrix_diag,matrix_diag,ih,pow_succ];ring

def applyRow (j : ℕ) (v : ℕ → ℚ) : ℚ := ∑ r∈range (j+1),(matrix j r:ℚ)*v r

def up (v : ℕ → ℚ) (j : ℕ) := ∑ r∈range j,(matrix j r:ℚ)*v r

theorem apply_split (j : ℕ) (v : ℕ → ℚ) : applyRow j v=v j+up v j := by
  simp [applyRow,up,sum_range_succ,matrix_diag,add_comm]

def powers : ℕ → ℕ → ℚ
  | 0,_ => 1
  | t+1,j => applyRow j (powers t)

def signed (bit : Bool) (j r : ℕ) : ℚ := if bit then 1 else (-1:ℚ)^(j+r)

def sweep (bit : Bool) (v : ℕ → ℚ) (j : ℕ) :=
  ∑ r∈range (j+1),signed bit j r*(matrix j r:ℚ)*v (r+1)

def digits (n : ℕ) (v : ℕ → ℚ) : ℕ → ℕ → ℚ
  | 0 => v
  | b+1 => sweep (n.testBit (n.log2-b)) (digits n v b)

def array (n k : ℕ) : ℚ :=
  let a := n.factorization 2
  digits n (powers (2*k+1)) (n.log2-a) (a+1)

end Conjectures.KurkovPartitions
