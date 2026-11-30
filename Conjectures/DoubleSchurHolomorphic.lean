import Conjectures.DoubleSchurCounter
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Complex.Basic

/-! The counterexample's nonzero one-point generating function is entire. -/
namespace Conjectures.DoubleSchur
open PowerSeries
noncomputable section

theorem entire_numerator (g : ℕ) (q : ℂ) :
    Differentiable ℂ (fun z : ℂ => (numerator g q).eval z) :=
  (numerator g q).differentiable

end
end Conjectures.DoubleSchur
