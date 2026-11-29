module

public import Conjectures.KurkovPartitionMatrix
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.BigOperators.Module
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.Algebra.Polynomial.BigOperators
public import Mathlib.Tactic.FieldSimp

/-! # Polynomial rows of all powers and binary sweeps -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset Polynomial
open scoped Polynomial
noncomputable section

def delta : Module.End ℚ (ℕ → ℚ) where
  toFun := up
  map_add' f g := by ext j;simp [up,mul_add,sum_add_distrib]
  map_smul' c f := by ext j;simp [up,Finset.mul_sum,mul_left_comm]

def marks (a j : ℕ) : ℚ := ((delta^a) (fun _ => 1)) j

theorem marks_succ (a j : ℕ) : marks (a+1) j=∑ r∈range j,(matrix j r:ℚ)*marks a r := by
  rw [marks,pow_succ',Module.End.mul_apply]
  rfl

theorem marks_above (a j : ℕ) (h : j<a) : marks a j=0 := by
  induction a generalizing j with
  | zero => omega
  | succ a ih =>
    rw [marks_succ];apply sum_eq_zero;intro i hi
    rw [ih i (by have := mem_range.mp hi;omega),mul_zero]

theorem marks_diag (j : ℕ) : 0<marks j j := by
  induction j with
  | zero => norm_num [marks]
  | succ j ih =>
    rw [marks_succ,sum_range_succ,sum_eq_zero (fun i hi => by rw [marks_above j i (mem_range.mp hi),mul_zero]),zero_add,matrix_subdiag]
    positivity

theorem powers_expand (t j : ℕ) : powers t j=∑ i∈range (t+1),(t.choose i:ℚ)*marks i j := by
  have act (s : ℕ) : powers s=((delta+1)^s) (fun _ => 1) := by
    induction s with
    | zero => rfl
    | succ s ih =>
      ext i
      rw [powers,apply_split,pow_succ',Module.End.mul_apply,LinearMap.add_apply,Module.End.one_apply,←ih]
      exact add_comm _ _
  have h := congrFun (LinearMap.congr_fun ((Commute.one_right delta).add_pow t) (fun _ => (1:ℚ))) j
  rw [act]
  have h' : ((delta+1)^t) (fun _ => (1:ℚ)) j=∑ i∈range (t+1),t.choose i • marks i j := by
    simpa [marks,-nsmul_eq_mul,Pi.smul_apply] using h
  simpa only [nsmul_eq_mul] using h'

def rowPoly (j : ℕ) : ℚ[X] := ∑ i∈range (j+1),
    C (marks i j/(i.factorial:ℚ))*descPochhammer ℚ i

theorem eval_row (j t : ℕ) : (rowPoly j).eval (t:ℚ)=powers t j := by
  have each (i : ℕ) :
      (C (marks i j/(i.factorial:ℚ))*descPochhammer ℚ i).eval (t:ℚ)=(t.choose i:ℚ)*marks i j := by
    rw [eval_mul,eval_C,descPochhammer_eval_eq_descFactorial,Nat.descFactorial_eq_factorial_mul_choose]
    push_cast;field_simp
  rw [rowPoly,eval_finsetSum,powers_expand];simp_rw [each]
  rcases le_total j t with h|h
  · apply sum_subset_zero_on_sdiff (range_mono (by omega : j+1≤t+1)) _ (fun _ _ => rfl)
    intro i hi
    have notj := (mem_sdiff.mp hi).2
    simp only [mem_range] at notj
    rw [marks_above i j (by omega),mul_zero]
  · symm
    apply sum_subset_zero_on_sdiff (range_mono (by omega : t+1≤j+1)) _ (fun _ _ => rfl)
    intro i hi
    have nott := (mem_sdiff.mp hi).2
    simp only [mem_range] at nott
    simp [Nat.choose_eq_zero_of_lt (by omega : t<i)]

theorem degree_row (j : ℕ) : (rowPoly j).natDegree=j := by
  apply le_antisymm
  · apply natDegree_sum_le_of_forall_le
    intro i hi
    have e := mem_range.mp hi
    exact (natDegree_C_mul_le ..).trans (by rw [descPochhammer_natDegree];omega)
  · apply le_natDegree_of_ne_zero
    rw [rowPoly,sum_range_succ,coeff_add,finsetSum_coeff]
    rw [sum_eq_zero (fun i hi => by rw [coeff_C_mul,coeff_eq_zero_of_natDegree_lt
      (by rw [descPochhammer_natDegree];exact mem_range.mp hi),mul_zero]),zero_add,coeff_C_mul]
    have h := (monic_descPochhammer ℚ j).coeff_natDegree
    rw [descPochhammer_natDegree] at h
    rw [h,mul_one];exact div_ne_zero (marks_diag j).ne' (by positivity)

end
end Conjectures.KurkovPartitions
