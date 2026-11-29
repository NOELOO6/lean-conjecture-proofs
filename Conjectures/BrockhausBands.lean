module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Data.Nat.Nth
public import Mathlib.Tactic

/-! # Quet's logarithmic intervals and Brockhaus's fixed-point recurrence

The j-th interval starts at the least integer at least exp(j). The proposed
fixed positions F(j) satisfy F(0)=1 and F(j+1)+F(j)=2 ceil(exp(j+1))-1.
These inequalities place each F(j) inside its own interval. -/
@[expose] public section
namespace Conjectures.Brockhaus
noncomputable section

noncomputable def tab : ℕ → List ℕ
  | 0 => [1]
  | N + 1 =>
    let t := tab N
    t ++ [sInf {m : ℕ | 0 < m ∧ m ∉ t ∧
      ⌊Real.log (m : ℝ)⌋ ≠ ⌊Real.log ((t.getD N 0 : ℕ) : ℝ)⌋}]

/-- A114650(n) for `n ≥ 1`. -/
noncomputable def b (n : ℕ) : ℕ := (tab (n - 1)).getD (n - 1) 0

/-- The set of fixed points `n ≥ 1` of A114650. -/
def fixedPts : Set ℕ := {n : ℕ | 1 ≤ n ∧ b n = n}

/-- A114726(k): the `k`-th fixed point of A114650 (offset 1). -/
noncomputable def a (k : ℕ) : ℕ := Nat.nth (fun n => n ∈ fixedPts) (k - 1)


def band (n : ℕ) : ℤ := ⌊Real.log (n:ℝ)⌋
def boundary (j : ℕ) : ℕ := ⌈Real.exp (j:ℝ)⌉₊

@[simp] theorem boundary_zero : boundary 0=1 := by simp [boundary]
theorem boundary_pos (j : ℕ) : 0 < boundary j := Nat.ceil_pos.mpr (Real.exp_pos _)

theorem exp_step (j : ℕ) : Real.exp ((j+1:ℕ):ℝ)=Real.exp (j:ℝ)*Real.exp 1 := by
  rw [Nat.cast_add,Nat.cast_one,Real.exp_add]

theorem exp_large (j : ℕ) : 1 ≤ Real.exp (j:ℝ) := Real.one_le_exp (Nat.cast_nonneg _)

theorem boundary_lt (j : ℕ) : boundary j < boundary (j+1) := by
  apply Nat.lt_ceil.mpr
  have lo:=Nat.ceil_lt_add_one (Real.exp_pos (j:ℝ)).le
  have he:=Real.exp_one_gt_two
  rw [exp_step]
  change (⌈Real.exp (j:ℝ)⌉₊ : ℝ) < _
  nlinarith [mul_pos (Real.exp_pos (j:ℝ)) (sub_pos.mpr he),exp_large j]

theorem boundary_double (j : ℕ) : 2*boundary j-2 < boundary (j+1) := by
  apply Nat.lt_ceil.mpr
  rw [exp_step,Nat.cast_sub (by have:=boundary_pos j;omega),Nat.cast_mul,Nat.cast_ofNat]
  have lo:=Nat.ceil_lt_add_one (Real.exp_pos (j:ℝ)).le
  unfold boundary
  nlinarith [mul_pos (Real.exp_pos (j:ℝ)) (sub_pos.mpr Real.exp_one_gt_two)]

theorem band_of_bounds {j n : ℕ} (lo : boundary j ≤ n) (hi : n < boundary (j+1)) : band n=(j:ℤ) := by
  have hn : (0:ℝ) < n := by exact_mod_cast (lt_of_lt_of_le (boundary_pos j) lo)
  apply Int.floor_eq_iff.mpr
  simp only [Int.cast_natCast]
  constructor
  · exact (Real.le_log_iff_exp_le hn).mpr (Nat.ceil_le.mp lo)
  · apply (Real.log_lt_iff_lt_exp hn).mpr
    simpa using Nat.lt_ceil.mp hi

def point : ℕ → ℕ
  | 0 => 1
  | j+1 => 2*boundary (j+1)-point j-1

theorem point_bounds (j : ℕ) : boundary j ≤ point j ∧ point j < boundary (j+1) := by
  induction j with
  | zero => exact ⟨by simp [point],by simpa [point] using boundary_lt 0⟩
  | succ j ih =>
    have hp:=lt_of_lt_of_le (boundary_pos j) ih.1
    have hb:=boundary_double (j+1)
    change _ ≤ 2*boundary (j+1)-point j-1 ∧ 2*boundary (j+1)-point j-1 < _
    omega

theorem point_pos (j : ℕ) : 0 < point j := lt_of_lt_of_le (boundary_pos _) (point_bounds _).1
theorem point_succ (j : ℕ) : point (j+1)+point j+1=2*boundary (j+1) := by
  have :=(point_bounds j).2
  change 2*boundary (j+1)-point j-1+point j+1=_
  omega
theorem point_strict : StrictMono point :=
  strictMono_nat_of_lt_succ fun j => (point_bounds j).2.trans_le (point_bounds (j+1)).1

def gap (j : ℕ) := boundary (j+1)-point j-1
theorem gap_eq (j : ℕ) : point j+gap j+1=boundary (j+1) := by
  have:=(point_bounds j).2; unfold gap; omega
theorem end_eq (j : ℕ) : point j+2*gap j+1=point (j+1) := by
  have:=point_succ j; have:=gap_eq j; omega

end
end Conjectures.Brockhaus
