/-
Logarithmic growth of a generating-function coefficient

How rapidly does the logarithm of the coefficient grow in Kotěšovec’s infinite sum of
products?

In 2024, Vaclav Kotesovec conjectured that log a(n) is asymptotic to n log(n)/2 − n(1+log
2)/2. The proof starts with the original infinite sum of products and proves that the
ratio tends to one.

Choosing the first ⌊n/2⌋ factors gives the lower bound ⌊n/2⌋!. Counting all possible
subsets gives the upper bound (n+1) 2ⁿ n^⌊n/2⌋. An elementary logarithmic bound for the
factorial then controls the difference from the stated comparison function by 4n.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A124380.md
-/

import Conjectures.A124380Coefficients
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # Kotesovec’s logarithmic asymptotic for A124380 -/

namespace A124380
open Filter Asymptotics
open scoped Topology Asymptotics
noncomputable section

def mainTerm (n : ℕ) : ℝ := n*Real.log n/2-n*(1+Real.log 2)/2

/-- An elementary lower bound follows by summing k log(1+1/k) ≤ 1. -/
private theorem factorial_lower (k : ℕ) (hk : 1 ≤ k) :
    (k:ℝ)*Real.log k-k ≤ Real.log (k.factorial:ℝ) := by
  induction k,hk using Nat.le_induction with
  | base => norm_num
  | succ k hk ih =>
    have hp : 0<(k:ℝ) := by exact_mod_cast (show 0<k by omega)
    have hq : 0<(k:ℝ)+1 := by positivity
    have h := Real.log_le_sub_one_of_pos (div_pos hq hp)
    rw [Real.log_div hq.ne' hp.ne'] at h
    have h' := mul_le_mul_of_nonneg_left h hp.le
    have hc : (k:ℝ)*(((k:ℝ)+1)/k-1)=1 := by field_simp; ring
    rw [hc] at h'
    rw [Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ,Real.log_mul hq.ne' (by positivity)]
    linarith only [ih,h']

private theorem estimate (n : ℕ) (hn : 4 ≤ n) :
    mainTerm n - 4*n ≤ Real.log (a n) ∧ Real.log (a n) ≤ mainTerm n + 4*n := by
  let k := n/2
  have hk : 1 ≤ k := by dsimp [k]; omega
  have hk' : k ≤ n := by dsimp [k]; omega
  have hkn₁ : 2*k ≤ n := by dsimp [k]; omega
  have hkn₂ : n ≤ 2*k+1 := by dsimp [k]; omega
  have hk₁ : (2:ℝ)*k ≤ n := by exact_mod_cast hkn₁
  have hk₂ : (n:ℝ) ≤ 2*k+1 := by exact_mod_cast hkn₂
  have hk₃ : (1:ℝ)≤k := by exact_mod_cast hk
  have hnreal : (4:ℝ)≤n := by exact_mod_cast hn
  have hnpos : (0:ℝ)<n := by linarith
  have hkpos : (0:ℝ)<k := by linarith
  have hlogn : 0 ≤ Real.log (n:ℝ) := Real.log_nonneg (by linarith)
  have hlogk : 0 ≤ Real.log (k:ℝ) := Real.log_nonneg hk₃
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hlog2' : Real.log 2 ≤ 1 := by linarith only [Real.log_le_sub_one_of_pos (show (0:ℝ)<2 by norm_num)]
  have hlog4 : Real.log 4 ≤ 3 := by linarith only [Real.log_le_sub_one_of_pos (show (0:ℝ)<4 by norm_num)]
  have hlogn' : Real.log (n:ℝ) ≤ n-1 := Real.log_le_sub_one_of_pos hnpos
  have hlognk : Real.log n - 3 ≤ Real.log k := by
    have hx : Real.log ((n:ℝ)/4) ≤ Real.log k := Real.log_le_log (by positivity) (by linarith)
    rw [Real.log_div hnpos.ne' (by norm_num)] at hx
    linarith
  obtain ⟨hl,hu⟩ := bounds n (by omega)
  have hL : (k.factorial:ℝ)≤(a n:ℝ) := by exact_mod_cast hl
  have hU : (a n:ℝ)≤((n:ℝ)+1)*2^n*(n:ℝ)^k := by exact_mod_cast hu
  have hf : (0:ℝ)<k.factorial := by exact_mod_cast Nat.factorial_pos k
  have logl := Real.log_le_log hf hL
  have logu := Real.log_le_log (lt_of_lt_of_le hf hL) hU
  rw [Real.log_mul (by positivity) (by positivity),Real.log_mul (by positivity) (by positivity),
    Real.log_pow,Real.log_pow] at logu
  have l1 : Real.log ((n:ℝ)+1) ≤ n := by simpa using Real.log_le_sub_one_of_pos (show 0<(n:ℝ)+1 by positivity)
  have st := factorial_lower k hk
  dsimp only [mainTerm]
  constructor
  · linarith only [st,logl,hk₁,hlogn',hnreal,mul_le_mul_of_nonneg_left hlognk hkpos.le,
      mul_le_mul_of_nonneg_right hk₂ hlogn, mul_nonneg hnpos.le hlog2]
  · linarith only [logu,l1,hnreal,mul_le_mul_of_nonneg_right hk₁ hlogn,mul_le_mul_of_nonneg_left hlog2' hnpos.le]

/-- The quotient converges even after including the linear term specified in the conjecture. -/
theorem ratio_limit : Tendsto (fun n : ℕ => Real.log (a n)/mainTerm n) atTop (𝓝 1) := by
  let d := fun n : ℕ => Real.log (n:ℝ)-(1+Real.log 2)
  have hd : Tendsto d atTop atTop := by
    apply tendsto_atTop.mpr
    intro b
    have ht : Tendsto (fun n : ℕ => Real.log (n:ℝ)) atTop atTop :=
      Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
    filter_upwards [ht.eventually (eventually_ge_atTop (b+(1+Real.log 2)))] with n hn
    dsimp only [d]
    linarith
  have he : Tendsto (fun n => 8/d n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hd
  have low : Tendsto (fun n => 1-8/d n) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1:ℝ))).sub he
  have high : Tendsto (fun n => 1+8/d n) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1:ℝ))).add he
  have both : ∀ᶠ n in atTop, 1-8/d n ≤ Real.log (a n)/mainTerm n ∧
      Real.log (a n)/mainTerm n ≤ 1+8/d n := by
    filter_upwards [eventually_ge_atTop 4, hd.eventually (eventually_gt_atTop 0)] with n hn hdn
    have hn' : (0:ℝ)<n := by exact_mod_cast (show 0<n by omega)
    have heq : mainTerm n=(n:ℝ)*d n/2 := by dsimp [mainTerm,d]; ring
    have hpos : 0<mainTerm n := heq ▸ by positivity
    rw [le_div_iff₀ hpos, div_le_iff₀ hpos]
    obtain ⟨hl,hu⟩ := estimate n hn
    constructor
    · calc
        (1-8/d n)*mainTerm n = mainTerm n-4*n := by rw [heq]; field_simp [hdn.ne']; ring
        _ ≤ _ := hl
    · calc
        _ ≤ mainTerm n+4*n := hu
        _ = (1+8/d n)*mainTerm n := by rw [heq]; field_simp [hdn.ne']; ring
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' low high
    (both.mono fun _ h => h.1) (both.mono fun _ h => h.2)

theorem asymptotic : (fun n : ℕ => Real.log (a n)) ~[atTop] mainTerm :=
  isEquivalent_of_tendsto_one ratio_limit

#print axioms ratio_limit
#print axioms asymptotic
end
end A124380
