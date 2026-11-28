module

public import Conjectures.EulerPairs

/-! # Exact entries witnessing the two indexing and integrality exceptions

The scalar recurrence evaluates coefficients of the very same inverse
polynomials. Small rational certificates thus avoid inverting a
matrix with noncomputable polynomial operations inside the kernel.
-/

@[expose] public section
namespace Conjectures.EulerTriangle
open Polynomial Finset

def scalarE (n k : ℕ) : ℚ :=
  (if k=n then 1 else 0)-(1/2:ℚ)*∑ j : Fin n, (n.choose j:ℚ)*scalarE j k
termination_by n

theorem scalar_eq (n k : ℕ) : scalarE n k=(euler n).coeff k := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [scalarE,euler,coeff_sub,coeff_X_pow,coeff_C_mul,finsetSum_coeff]
    simp only [coeff_C_mul,ih _ (Fin.isLt _)]

def entry : ℕ → ℕ → ℚ
  | 0,k => if k=0 then 1 else 0
  | n+1,0 => -entry n 0
  | n+1,k+1 => scalarE n k-entry n (k+1)

theorem entry_eq (n k : ℕ) : entry n k=(row n).coeff k := by
  induction n generalizing k with
  | zero => simp [entry,row,coeff_one]
  | succ n ih =>
    cases k <;> simp [entry,row,coeff_sub,scalar_eq,ih]

set_option maxRecDepth 8000 in
theorem explicit_values : (row 10).coeff 3=66 ∧ (row 2).coeff 2=1 ∧ (row 3).coeff 2= -2 := by
  rw [←entry_eq,←entry_eq,←entry_eq]
  decide +kernel

end Conjectures.EulerTriangle
