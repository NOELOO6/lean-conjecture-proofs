import Mathlib.Tactic

/-! # A uniqueness argument for Hanna's signed matrix

Array indices are expressed as (row minus column, column). The convolution is
the coefficient recurrence in A101897. Its zeroth column is A101900.
-/
namespace Conjectures.DottedPermutation
open Finset

structure HannaRules (T : ℕ → ℕ → ℤ) : Prop where
  initial : T 0 0 = 1
  row : ∀ n, ∑ j ∈ range (n+2), T (n+1-j) j = 0
  column : ∀ m k, T m (k+1) =
    ∑ j ∈ range (m+1), T (m-j) j * T j k

theorem hanna_unique {T U : ℕ → ℕ → ℤ} (hT : HannaRules T) (hU : HannaRules U) :
    ∀ n k, T n k = U n k := by
  have rows : ∀ t, ∀ m k, m+k=t → T m k=U m k := by
    intro t
    induction t using Nat.strong_induction_on with
    | h t ih =>
      have positive : ∀ m k, m+(k+1)=t → T m (k+1)=U m (k+1) := by
        intro m k ht
        rw [hT.column,hU.column]
        apply sum_congr rfl
        intro j hj
        have hj' := mem_range.mp hj
        rw [ih m (by omega) (m-j) j (by omega), ih (j+k) (by omega) j k rfl]
      intro m k ht
      cases k with
      | succ k => exact positive m k ht
      | zero =>
        cases m with
        | zero => exact hT.initial.trans hU.initial.symm
        | succ n =>
          have a := hT.row n
          have b := hU.row n
          rw [Finset.sum_range_succ' _ (n+1)] at a b
          simp only [Nat.sub_zero] at a b
          have tails : ∑ j ∈ range (n+1), T (n+1-(j+1)) (j+1) =
            ∑ j ∈ range (n+1), U (n+1-(j+1)) (j+1) := by
            apply sum_congr rfl
            intro j hj
            exact positive _ _ (by have := mem_range.mp hj; omega)
          rw [tails] at a
          linarith
  exact fun n k => rows _ n k rfl

theorem hanna_from_counts (P T : ℕ → ℕ → ℤ) (hT : HannaRules T)
    (one : P 0 0 = 1)
    (boundary : ∀ n, ∑ j ∈ range (n+2), (-1:ℤ)^(n+1-j)*P (n+1-j) j=0)
    (separate : ∀ m k, P m (k+1) = ∑ j ∈ range (m+1), P (m-j) j * P j k) :
    ∀ m k, T m k = (-1:ℤ)^m * P m k := by
  apply hanna_unique hT (U := fun m k => (-1:ℤ)^m * P m k)
  refine ⟨by simp [one],boundary,?_⟩
  intro m k
  rw [separate m k,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have split : m-j+j=m := Nat.sub_add_cancel (by simpa using (mem_range.mp hj))
  calc
    _ = ((-1:ℤ)^(m-j)*(-1:ℤ)^j)*(P (m-j) j * P j k) := by rw [←pow_add,split]
    _ = _ := by ring

end Conjectures.DottedPermutation
