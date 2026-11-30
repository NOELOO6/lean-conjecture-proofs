import Conjectures.ShiftedExcedanceModel
import Conjectures.A373183

namespace Conjectures.ShiftedExcedance
open Finset BinaryRows

lemma weight_above (m n : ℕ) (k : ℤ) (hk : n<k) : weight m n k = 0 := by
  cases m with
  | zero => simp [weight]
  | succ m =>
    cases n with
    | zero => simp [weight,show k≠0 by omega]
    | succ n => rw [weight,if_neg (by omega)]

lemma weight_diagonal (m n : ℕ) (hn : 0<n) : weight m n (n:ℤ)=0 := by
  induction m with
  | zero => simp [weight]
  | succ m ih =>
    obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    rw [weight,if_pos (by omega), weight_above _ t _ (by omega), ih]
    simp

/-- The source recurrence and the row-polynomial convention agree on the removed diagonal. -/
theorem weight_agrees (m n : ℕ) (k : ℤ) : (weight m n k : ℚ) = W m n k := by
  cases m with
  | zero => simp [weight]
  | succ m =>
    cases n with
    | zero => simp [weight,W]
    | succ n =>
      by_cases hd : k=(n+1:ℕ)
      · subst k; rw [weight_diagonal _ _ (by omega),W,if_neg (by omega)];rfl
      · rw [weight,W]
        by_cases h : 0≤k ∧ k<(n:ℤ)+1
        · rw [if_pos h,if_pos (by omega)]
          push_cast
          rw [weight_agrees (m+1) n k,weight_agrees (m+1) n (k-1),weight_agrees m (n+1) k]
          ring
        · rw [if_neg h,if_neg (by omega)];rfl
termination_by m+n

lemma weight_origin (m : ℕ) : weight (m+1) 0 0=1 := by simp [weight]

lemma full_row (s t m q : ℕ) : rowSum s s t m q = shifted m q (block s 0 t) := by
  unfold rowSum
  rw [sum_eq_single s]
  · simp [coefficient,weight_origin]
  · intro l hl hne
    have hlt : l<s := by have := mem_range.mp hl;omega
    have he : (s:ℤ)-l = ((s-l:ℕ):ℤ) := by omega
    simp [coefficient,he,weight_diagonal _ _ (by omega : 0<s-l)]
  · simp

lemma shifted_count (m q n : ℕ) : shifted m q n =
    (BinaryStirling.A329369 (2^m*n+q):ℚ) := rfl

end Conjectures.ShiftedExcedance
