module

public import Conjectures.MoessnerBlocks
public import Mathlib.Data.Nat.Choose.Sum

/-! # Factorial row sums for the unit-input sieve

If Fₙ(x) weights the circled output at stage t by x^(n−1−t),
Pascal's rule inside each block gives Fₙ₊₁(x)=(1+x)Fₙ(1+x).
Starting at F₁=1 gives Fₙ(1)=n!.
-/

@[expose] public section
namespace Conjectures.Moessner
open Finset

theorem triangular_sum (n : ℕ) (f : ℕ → ℕ → ℕ) :
    (∑ t∈range (n+1),∑ i∈range (t+1),f i t)=
      ∑ i∈range (n+1),∑ j∈range (n-i+1),f i (i+j) := by
  calc
    _ = ∑ t∈range (n+1),∑ i∈range (n+1),if i≤t then f i t else 0 := by
      apply sum_congr rfl
      intro t ht
      rw [←sum_filter]
      apply sum_congr _ fun _ _ => rfl
      ext i
      simp only [mem_range,mem_filter] at *
      omega
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro i hi
      rw [←sum_filter]
      have eq : (range (n+1)).filter (fun t => i≤t)=Ico i (n+1) := by
        ext t; simp only [mem_filter,mem_range,mem_Ico]; tauto
      rw [eq,sum_Ico_eq_sum_range,show n+1-i=n-i+1 by have := mem_range.mp hi; omega]

def weighted (n x : ℕ) := ∑ t∈range n,block ones n t*x^(n-1-t)

theorem weights_transfer (n x : ℕ) (hn : 0<n) : weighted (n+1) x=(1+x)*weighted n (1+x) := by
  unfold weighted
  simp only [Nat.add_sub_cancel]
  calc
    _ = ∑ t∈range (n+1),∑ i∈range (t+1),((n-i).choose (t-i)*block ones n i)*x^(n-t) := by
      apply sum_congr rfl
      intro t ht
      rw [transfer hn (by have := mem_range.mp ht; omega),sum_mul]
    _ = ∑ i∈range (n+1),block ones n i*(1+x)^(n-i) := by
      rw [triangular_sum]
      apply sum_congr rfl
      intro i hi
      rw [add_pow, mul_sum]
      apply sum_congr rfl
      intro j hj
      rw [show i+j-i=j by omega,show n-(i+j)=n-i-j by omega,one_pow,one_mul]
      change (n-i).choose j*block ones n i*x^(n-i-j)=block ones n i*(x^(n-i-j)*(n-i).choose j)
      ring
    _ = _ := by
      rw [sum_range_succ,mul_sum]
      have last : block ones n n=0 := by
        obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
        simp [block]
      rw [last,zero_mul,add_zero]
      apply sum_congr rfl
      intro i hi
      have h := mem_range.mp hi
      rw [show n-i=n-1-i+1 by omega,pow_succ]
      ring

theorem weights_factorial (n x : ℕ) : weighted (n+1) x=(x+1).ascFactorial n := by
  induction n generalizing x with
  | zero => simp [weighted,block_top]
  | succ n ih =>
    rw [weights_transfer (n+1) x (by omega),ih]
    have e := Nat.ascFactorial_mul_ascFactorial (x+1) 1 n
    rw [show (x+1).ascFactorial 1=x+1 by simp [Nat.ascFactorial]] at e
    simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using e

theorem uniform_total (n : ℕ) : rowSum ones n=n.factorial ∨ n=0 := by
  cases n with
  | zero => exact Or.inr rfl
  | succ n =>
    left
    have h := weights_factorial n 1
    have e := Nat.factorial_mul_ascFactorial 1 n
    simpa [weighted,rowSum,add_comm] using h.trans (by simpa [add_comm] using e)

theorem factorial_lower {n : ℕ} (hn : 0<n) : n.factorial≤rowSum primes n := by
  have e := (uniform_total n).resolve_right hn.ne'
  exact e ▸ prime_dominates n

end Conjectures.Moessner
