module

public import Conjectures.CyclotomicPeriodSpectrum
public import Mathlib.Analysis.SpecificLimits.Normed

/-! # Sum of the original doubly indexed geometric series -/
@[expose] public section
namespace Conjectures.RadicalCyclotomics
open Finset Polynomial
noncomputable section

theorem original_series (n : ℕ) (hn : 0<n) (x : ℂ) (hx : ‖x‖<1) :
    HasSum (fun h : ℕ => ∑ j∈range n,
      (weight (n.gcd (j+1)):ℂ)*x^(n*h+(j+1)))
      ((periodPoly n).eval x/(periodDen n).eval x) := by
  have hpow : ‖x^n‖<1 := by rw [norm_pow];exact pow_lt_one₀ (norm_nonneg _) hx hn.ne'
  have g := (hasSum_geometric_of_norm_lt_one hpow).mul_left ((periodPoly n).eval x)
  have block (h : ℕ) : (periodPoly n).eval x*(x^n)^h =
      ∑ j∈range n,(weight (n.gcd (j+1)):ℂ)*x^(n*h+(j+1)) := by
    simp only [periodPoly,eval_finsetSum,eval_mul,eval_C,eval_pow,eval_X,sum_mul,pow_add,pow_mul]
    apply sum_congr rfl;intro j _;ring
  simpa only [block,periodDen,eval_sub,eval_one,eval_pow,eval_X,div_eq_mul_inv] using g

end
end Conjectures.RadicalCyclotomics
