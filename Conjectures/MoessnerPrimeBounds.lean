module

public import Conjectures.MoessnerFactorial
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.Analysis.Complex.ExponentialBounds

/-! # Polynomial control of every prime used in a sieve row -/

@[expose] public section
namespace Conjectures.Moessner
open Finset

theorem tri_next (n : ℕ) : tri (n+1)=tri n+n+1 := by
  unfold tri
  rw [show (n+1)*(n+1+1)=n*(n+1)+2*(n+1) by ring]
  omega

theorem cell_between {a b c d : ℕ → ℕ} (t j : ℕ) (h : ∀ i≤j,a i≤b i)
    (hb : ∀ i,c i≤d i) : cell a c t j≤cell b d t j := by
  induction t generalizing j with
  | zero => exact h j le_rfl
  | succ t ih =>
    apply Nat.add_le_add (hb _) (sum_le_sum _)
    intro i hi
    have := mem_range.mp hi
    exact ih _ (fun k hk => h k (by omega))

theorem block_between {a b : ℕ → ℕ} (n t : ℕ) (h : ∀ i≤tri n,a i≤b i) :
    block a n t≤block b n t := by
  induction n generalizing t with
  | zero => exact le_rfl
  | succ n ih =>
    simp only [block]
    split
    · apply cell_between
      · intro i hi; apply h; rw [tri_next]; omega
      · intro i; apply ih; intro k hk; apply h; rw [tri_next]; omega
    · exact le_rfl

theorem scaled_cell (c : ℕ) (b : ℕ → ℕ) (t j : ℕ) :
    cell (fun _ => c) (fun i => c*b i) t j=c*cell ones b t j := by
  induction t generalizing j with
  | zero => simp [cell,ones]
  | succ t ih => simp only [cell,ih,mul_add,mul_sum]

theorem scaled_block (c n t : ℕ) : block (fun _ => c) n t=c*block ones n t := by
  induction n generalizing t with
  | zero => simp [block]
  | succ n ih =>
    rw [block,block]
    split
    · rw [show block (fun _ => c) n=(fun i => c*block ones n i) from funext ih,scaled_cell]
      rfl
    · simp_all

theorem primes_upto {n i : ℕ} (hn : 16≤n) (hi : i≤tri n) : primes i≤n^4 := by
  have hr : (16:ℝ)≤n := by exact_mod_cast hn
  have hp : 0<(n:ℝ) := by linarith
  have x : 1≤(n:ℝ)^4 := by nlinarith [one_le_pow₀ (by linarith : 1≤(n:ℝ)) (n:=4)]
  have logn := Real.log_le_sub_one_of_pos hp
  have logadd : Real.log ((n:ℝ)^4+1)≤1+4*Real.log n := by
    have a := Real.log_le_log (by positivity : 0<(n:ℝ)^4+1) (show (n:ℝ)^4+1≤2*(n:ℝ)^4 by linarith)
    rw [Real.log_mul (by norm_num) (by positivity),Real.log_pow] at a
    have b := Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))
    push_cast at a
    linarith
  have lower := (Chebyshev.psi_ge (n^4)).trans (Chebyshev.psi_le_primeCounting_mul_log (n^4))
  push_cast at lower
  rw [Real.log_pow] at lower
  have count : n^2<(n^4).primeCounting := by
    by_contra! h
    have hq : ((n^4).primeCounting:ℝ)≤(n:ℝ)^2 := by exact_mod_cast h
    have l0 := Real.log_nonneg (show 1≤(n:ℝ) by linarith)
    have z := mul_le_mul_of_nonneg_right hq (show 0≤(4:ℝ)*Real.log n by positivity)
    have zz := mul_le_mul_of_nonneg_left (show 4*Real.log n≤4*(n:ℝ) by linarith) (sq_nonneg (n:ℝ))
    have half := mul_le_mul_of_nonneg_left (show (1/2:ℝ)≤Real.log 2 by linarith [Real.log_two_gt_d9]) (pow_nonneg hp.le 4)
    have p := mul_nonneg (show (0:ℝ)≤n-16 by linarith) (pow_nonneg hp.le 3)
    have q := mul_nonneg (show (0:ℝ)≤n^2-1 by nlinarith) hp.le
    norm_num at lower
    nlinarith
  have bound : tri n≤n^2 := by
    unfold tri
    have e : n≤n*n := Nat.le_mul_of_pos_left _ (by omega)
    rw [pow_two]; nlinarith [Nat.div_mul_le_self (n*(n+1)) 2]
  have h : i-1<Nat.count Nat.Prime (n^4+1) := by
    change i-1<(n^4).primeCounting; omega
  exact Nat.le_of_lt_succ (Nat.nth_lt_of_lt_count h)

theorem two_sided {n : ℕ} (hn : 16≤n) :
    n.factorial≤rowSum primes n ∧ rowSum primes n≤n^4*n.factorial := by
  refine ⟨factorial_lower (by omega),?_⟩
  have h := (uniform_total n).resolve_right (by omega)
  rw [←h,rowSum,rowSum,mul_sum]
  apply sum_le_sum
  intro t _
  rw [←scaled_block]
  exact block_between n t (fun _ hi => primes_upto hn hi)

end Conjectures.Moessner
