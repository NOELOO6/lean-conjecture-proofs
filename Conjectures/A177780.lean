/-
Hanna’s products at scaled arguments

Do Hanna’s two proposed formal power-series identities hold beyond the displayed
parameter values?

Paul Hanna stated the same two formal-series identities for a general parameter q in
A177780 and A177781, with respective specializations q = 3 and q = 4. One theorem proves
both entries over every field of characteristic zero, including a field of rational
functions.

Write E for the series whose nth exponential coefficient is q to the power binomial(n,2),
and put L = xE′/E. Each successive factor L(qᵏx) cancels one E against the next, since
E′(x) = E(qx). After summation with weights cⁿ/n!, the result times E(x) is E((1+c)x).
Taking c = q−1 and c = −1 gives Hanna’s two identities. Lean also proves coefficient
stabilization in the infinite sums.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A177780.md
-/

module

public import Conjectures.HannaProductTranslation

/-! # Hanna's product at the powers of three

The general scalar result also applies to a formal parameter by taking
the field of rational functions as the coefficient field.
-/

@[expose] public section
namespace Conjectures.HannaScaled
open PowerSeries
open scoped PowerSeries

theorem powers_three : logQ (3:ℚ)=X*total 3 2 ∧ (expQ (3:ℚ))⁻¹=total 3 (-1) := by
  simpa only [show (3:ℚ)-1=2 by norm_num] using hanna_general (3:ℚ)

end Conjectures.HannaScaled
