import Mathlib.NumberTheory.Chebyshev
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

open Nat Finset Real ArithmeticFunction
open scoped Chebyshev
namespace DyadicAP

theorem lcm_half {n : ℕ} (hn : 2 ≤ n) :
    n.lcmUpto ∣ n.choose (n/2) * ((n+1)/2).lcmUpto := by
  let h := (n+1)/2
  let k := n/2
  have hsum : k + h = n := by dsimp [h,k]; omega
  have hk : k ≤ h := by dsimp [k,h]; omega
  have hk' : k ≤ n := by omega
  have hcn := Nat.choose_ne_zero hk'
  apply (Nat.factorization_prime_le_iff_dvd (Nat.lcmUpto_ne_zero _) (Nat.mul_ne_zero hcn (Nat.lcmUpto_ne_zero _))).mp
  intro p hp
  rw [Nat.factorization_mul hcn (Nat.lcmUpto_ne_zero _), Finsupp.add_apply,
    Nat.factorization_lcmUpto _ hp, Nat.factorization_lcmUpto _ hp]
  change p.log n ≤ (n.choose k).factorization p + p.log h
  by_cases le : p.log n ≤ p.log h
  · omega
  have hpow : p^(p.log h+1) > h := Nat.lt_pow_succ_log_self hp.one_lt _
  have two := hp.two_le
  have hbound : n < p^(p.log h+1+1) := by
    rw [pow_succ]; nlinarith [Nat.mul_le_mul (show 2≤p by omega) (show h+1≤p^(p.log h+1) by omega)]
  have hlog := Nat.log_lt_of_lt_pow (show n≠0 by omega) hbound
  have hc : 0 < (n.choose k).factorization p := by
    rw [Nat.factorization_choose hp hk' (Nat.lt_succ_self _), Finset.card_pos]
    use p.log n
    have hl : h < p^(p.log n) := by
      by_contra! hh; exact le (Nat.le_log_of_pow_le hp.one_lt hh)
    have hpN := Nat.pow_log_le_self p (show n≠0 by omega)
    have hnk : n-k = h := by omega
    simp only [mem_filter,mem_Ico,hnk,Nat.mod_eq_of_lt (hk.trans_lt hl),Nat.mod_eq_of_lt hl]
    exact ⟨⟨by omega,by omega⟩,by omega⟩
  omega

theorem lcmUpto_le_four (n : ℕ) : n.lcmUpto ≤ 4^n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases small : n<2
    · have hsmall : n=0 ∨ n=1 := by omega
      rcases hsmall with rfl|rfl <;> decide
    have hh : (n+1)/2<n := by omega
    have hc : n.choose (n/2) ≤ 2^(n-1) := by
      simpa only [show n-1+1=n by omega] using Nat.choose_succ_le_two_pow (n-1) (n/2)
    have hr := Nat.le_of_dvd (Nat.mul_pos (Nat.choose_pos (by omega)) (Nat.lcmUpto_pos _))
      (lcm_half (show 2≤n by omega))
    apply le_trans hr; apply le_trans (Nat.mul_le_mul hc (ih _ hh))
    rw [show (4:ℕ)=2^2 by decide, ← pow_mul, ← pow_mul, ← pow_add]
    apply Nat.pow_le_pow_right (by decide); omega

theorem psi_sharp {x : ℝ} (hx : 0≤x) : ψ x ≤ (7/5:ℝ)*x := by
  rw [Chebyshev.psi_eq_psi_coe_floor, Chebyshev.psi_eq_log_lcmUpto]
  have hb : (⌊x⌋₊.lcmUpto : ℝ) ≤ 4^⌊x⌋₊ := by exact_mod_cast lcmUpto_le_four ⌊x⌋₊
  have hl := Real.log_le_log (show (0:ℝ)<⌊x⌋₊.lcmUpto by exact_mod_cast Nat.lcmUpto_pos _) hb
  rw [Real.log_pow] at hl
  have h4 : Real.log 4 ≤ (7/5:ℝ) := by
    have hn : (4:ℝ) ≤ (1007/1000:ℝ)^200 := by norm_num
    have hh := Real.log_le_log (by norm_num : (0:ℝ)<4) hn
    rw [Real.log_pow] at hh
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<1007/1000)]
  nlinarith only [hl, mul_le_mul_of_nonneg_left h4 (Nat.cast_nonneg ⌊x⌋₊),Nat.floor_le hx]

theorem psi_powers {x : ℝ} (hx : 1≤x) : ψ x - θ x ≤ (21/5:ℝ)*√x := by
  have h (n : ℕ) (hn : 2≤n) : ψ (x ^ (1 / (n:ℝ))) ≤ (7/5:ℝ)*√x := by
    grw [psi_sharp (by positivity), Real.sqrt_eq_rpow]
    gcongr; norm_cast
  linarith only [Chebyshev.psi_sub_theta_le_psi_add_psi_add_psi x,h 2 (by decide),h 3 (by decide),h 5 (by decide)]
end DyadicAP
