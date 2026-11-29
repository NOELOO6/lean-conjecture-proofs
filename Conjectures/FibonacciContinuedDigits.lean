module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Data.Nat.Fib.Basic
public import Mathlib.Tactic

/-! # Regular continued-fraction denominators and a run of ones

For a nonsquare positive radicand the continued fraction is infinite.
The functions below use its fractional part, remove one digit by the
ordinary floor-and-invert operation, and compute the convergent
denominators starting with 1.
-/

@[expose] public section
namespace Conjectures.FibonacciCF

noncomputable def digit (x : ℝ) : ℤ := ⌊x⁻¹⌋
noncomputable def shift (x : ℝ) : ℝ := Int.fract x⁻¹
noncomputable def digitAt (x : ℝ) (k : ℕ) : ℤ := digit (shift^[k] x)

noncomputable def den (x : ℝ) : ℕ → ℤ
  | 0 => 1
  | 1 => digitAt x 0
  | k+2 => digitAt x (k+1)*den x (k+1)+den x k

def hasDenominators (n : ℕ) (x : ℝ) := ∀ i < n,den x i=(Nat.fib (i+1):ℤ)
def ones (k : ℕ) (x : ℝ) := ∀ i < k,digitAt x i=1

theorem all_earlier {P : ℕ → Prop} (k : ℕ) : (∀ i < k+1,P i) ↔ (∀ i < k,P i) ∧ P k := by
  constructor
  · exact fun h => ⟨fun i hi => h i (by omega),h k (by omega)⟩
  · intro ⟨h,e⟩ i hi
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with lt|rfl
    · exact h i lt
    · exact e

theorem matches_ones (k : ℕ) (x : ℝ) : hasDenominators (k+1) x ↔ ones k x := by
  induction k with
  | zero => simp [hasDenominators,ones,den]
  | succ k ih =>
    change (∀ i < (k+1)+1,_) ↔ ∀ i < k+1,_
    rw [all_earlier (P:=fun i => den x i=(Nat.fib (i+1):ℤ)) (k+1),all_earlier (P:=fun i => digitAt x i=1) k]
    change (hasDenominators (k+1) x ∧ _) ↔ ones k x ∧ _
    refine and_congr_left' ih |>.trans ?_
    apply and_congr_right
    intro o
    have m:=ih.mpr o
    cases k with
    | zero => simp [den,Nat.fib_add_two]
    | succ k =>
      have dp:=m (k+1) (by omega)
      have prev:=m k (by omega)
      have pos : 0 < (Nat.fib (k+1+1):ℤ) := by exact_mod_cast Nat.fib_pos.mpr (by omega)
      rw [den,dp,prev,Nat.fib_add_two (n:=k+1),Nat.cast_add]
      constructor
      · intro e
        have hz : (digitAt x (k+1)-1)*(Nat.fib (k+1+1):ℤ)=0 := by linarith
        exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_right pos.ne')
      · intro e;rw [e];ring

theorem ones_tail (n : ℕ) (x : ℝ) : ones (n+1) x ↔ digit x=1 ∧ ones n (shift x) := by
  constructor
  · intro h
    refine ⟨h 0 (by omega),?_⟩
    intro i hi
    exact h (i+1) (by omega)
  · intro ⟨h,rest⟩ i hi
    cases i with
    | zero => exact h
    | succ i => exact rest i (by omega)

theorem irrational_shift {x : ℝ} (irr : Irrational x) : Irrational (shift x) :=
  irr.inv.sub_intCast _

theorem shift_unit {x : ℝ} (irr : Irrational x) : 0 < shift x ∧ shift x < 1 := by
  exact ⟨(Int.fract_nonneg _).lt_of_ne (irrational_shift irr).ne_zero.symm,Int.fract_lt_one _⟩

end Conjectures.FibonacciCF
