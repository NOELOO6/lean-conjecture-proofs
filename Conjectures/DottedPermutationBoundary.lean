import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-! # Alternating boundary in Hanna's triangular array

This finite convolution lemma is the algebraic part of a proposed enumeration
of dotted-pattern avoiding permutations. The first coordinate counts separators,
and the second counts ordinary points and separators together.
-/
namespace Conjectures.DottedPermutation
open Finset

def shifted (P : ℕ → ℕ → ℤ) : ℕ → ℕ → ℤ
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 0
  | i+1, n+1 => P i n

def diagonal (P : ℕ → ℕ → ℤ) (n : ℕ) : ℤ :=
  ∑ i ∈ range (n+1), (-1:ℤ)^i * P i n

theorem shifted_diagonal (P : ℕ → ℕ → ℤ) (n : ℕ) :
    diagonal (shifted P) (n+1) = -diagonal P n := by
  unfold diagonal
  rw [Finset.sum_range_succ' _ (n+1)]
  simp only [shifted, mul_zero, add_zero, pow_succ]
  rw [←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem truncate_col (P : ℕ → ℕ → ℤ) (tri : ∀ i j, j < i → P i j=0)
    (j n : ℕ) (hj : j ≤ n) :
    ∑ i ∈ range (n+1), (-1:ℤ)^i * P i j = diagonal P j := by
  unfold diagonal
  symm
  apply Finset.sum_subset (Finset.range_mono (by omega))
  intro i _ hi
  rw [tri i j (by simpa using hi),mul_zero]

theorem alternating_boundary (P : ℕ → ℕ → ℤ) (initial : P 0 0=1)
    (tri : ∀ i j, j < i → P i j=0)
    (step : ∀ i n, P i (n+1) = shifted P i (n+1) +
      ∑ j ∈ range (n+1), P i j * shifted P j n) :
    ∀ n, diagonal P n = if n=0 then 1 else 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simp [diagonal,initial]
    | succ n =>
      have hrec : diagonal P (n+1) = diagonal (shifted P) (n+1) +
          ∑ j ∈ range (n+1), diagonal P j * shifted P j n := by
        unfold diagonal
        simp_rw [step _ n, mul_add, Finset.mul_sum]
        rw [Finset.sum_add_distrib,Finset.sum_comm (s:=range (n+1+1)) (t:=range (n+1))]
        congr 1
        apply Finset.sum_congr rfl
        intro j hj
        simp_rw [←mul_assoc]
        rw [←Finset.sum_mul,truncate_col P tri j (n+1) (by simpa using (Nat.le_of_lt (mem_range.mp hj)))]
        rfl
      rw [hrec,shifted_diagonal,ih n (by omega)]
      have reduce : ∑ j ∈ range (n+1), diagonal P j * shifted P j n = shifted P 0 n := by
        rw [Finset.sum_eq_single 0]
        · rw [ih 0 (by omega),if_pos rfl,one_mul]
        · intro j hj hne
          rw [ih j (mem_range.mp hj),if_neg hne,zero_mul]
        · simp
      rw [reduce]
      cases n <;> simp [shifted]

end Conjectures.DottedPermutation
