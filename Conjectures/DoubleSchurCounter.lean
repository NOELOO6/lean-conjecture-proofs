import Conjectures.DoubleSchurCriterion
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.LinearCombination

/-! A polynomial connected input whose exponential has no content-product expansion. -/
namespace Conjectures.DoubleSchur
open Finset PowerSeries
noncomputable section
variable {K : Type*} [Field K]

def parameter : Laurent K := embed (X : PowerSeries K)

lemma parameter_ne : (parameter : Laurent K) ≠ 0 := by
  change HahnSeries.ofPowerSeries ℤ K X ≠ 0
  rw [← (HahnSeries.ofPowerSeries ℤ K).map_zero]
  exact HahnSeries.ofPowerSeries_injective (Γ:=ℤ) (R:=K) |>.ne PowerSeries.X_ne_zero

/-- For g=0 and one marked point the coefficient at d=2 is q₁². All other records vanish. -/
def numerator (g : ℕ) (q : K) : Polynomial K :=
  if g=0 then Polynomial.C (q^2) * Polynomial.X^2 else 0

lemma numerator_coeff (g d : ℕ) (q : K) :
    (numerator g q).coeff d = if g=0 ∧ d=2 then q^2 else 0 := by
  by_cases hg : g=0
  · rw [numerator,if_pos hg,Polynomial.coeff_C_mul,Polynomial.coeff_X_pow]
    by_cases hd : d=2 <;> simp [hg,hd]
  · simp [numerator,hg]

/-- Renormalize the second power sums by qᵣ=h·pᵣ(y).
The connected exponent h⁻¹p₂(x)q₁² is then h·p₂(x)p₁(y)². -/
def counterInput (d e : ℕ) (x y : List (Laurent K)) : Laurent K :=
  if d=2 ∧ e=2 then parameter * (x.map (·^2)).sum * y.sum^2 else 0

lemma counter_positive (e : ℕ) (x y : List (Laurent K)) :
    counterInput 0 e x y = 0 := by simp [counterInput]

lemma mul_counter_two (B : Series K) (x y : List (Laurent K)) :
    mulSlice counterInput B 2 2 x y =
      parameter * (x.map (·^2)).sum * y.sum^2 * B 0 0 x y := by
  unfold mulSlice
  rw [Finset.sum_eq_single 2]
  · rw [Finset.sum_eq_single 2]
    · simp [counterInput]
    · intro j _ hj
      simp [counterInput,hj]
    · simp
  · intro i _ hi
    simp [counterInput,hi]
  · simp

lemma exp_counter_two (x y : List (Laurent K)) :
    expSlices counterInput 2 2 x y = parameter * (x.map (·^2)).sum * y.sum^2 := by
  unfold expSlices
  rw [Finset.sum_range_succ,Finset.sum_range_succ,Finset.sum_range_succ]
  simp only [Finset.sum_range_zero,zero_add,convolutionPower,mul_counter_two]
  simp [mulSlice,counterInput,embed]

theorem polynomial_counterexample :
    ¬ ∃ G : PowerSeries K, expSlices counterInput = model G := by
  rintro ⟨G, hg⟩
  have h1 := congrArg (fun F : Series K => F 2 2 [1] [1,0]) hg
  have h2 := congrArg (fun F : Series K => F 2 2 [1] [1,1]) hg
  change expSlices counterInput 2 2 [1] [1,0] = model G 2 2 [1] [1,0] at h1
  change expSlices counterInput 2 2 [1] [1,1] = model G 2 2 [1] [1,1] at h2
  rw [exp_counter_two,model_two_left] at h1 h2
  simp at h1 h2
  apply (parameter_ne (K:=K))
  linear_combination h2 - 3*h1

end
end Conjectures.DoubleSchur
