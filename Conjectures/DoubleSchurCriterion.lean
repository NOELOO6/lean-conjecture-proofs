import Conjectures.DoubleSchurBasis

/-! Recover a candidate from two bidegrees and test every coefficient against it. -/
namespace Conjectures.DoubleSchur
open Finset PowerSeries
noncomputable section
variable {K : Type*} [Field K]

def candidate (F : Series K) : PowerSeries K :=
  reconstruct (F 1 1 [1] [1]) (F 2 2 [1] [1])

lemma recover_model (G : PowerSeries K) : model (candidate (model G)) = model G := by
  unfold candidate
  rw [model_one,model_two_ones]
  by_cases h : constantCoeff G = 0
  · rw [reconstruct_zero G h]
    funext d e x y
    unfold model
    split
    · apply Finset.sum_congr rfl
      intro p _
      rw [null_content G h p]
    · rfl
  · rw [reconstruct_eq G h]

theorem criterion (F : Series K) :
    (∃ G : PowerSeries K, F = model G) ↔ F = model (candidate F) := by
  constructor
  · rintro ⟨G,rfl⟩
    exact (recover_model G).symm
  · exact fun h => ⟨_,h⟩

theorem unique_nonzero (F : Series K) (G : PowerSeries K) (hf : F=model G)
    (h : constantCoeff G ≠ 0) : candidate F = G := by
  rw [hf,candidate,model_one,model_two_ones,reconstruct_eq G h]

/-- Finite bivariate Cauchy product at the chosen pair of alphabets. -/
def mulSlice (A B : Series K) : Series K := fun d e x y =>
  ∑ i ∈ range (d+1), ∑ j ∈ range (e+1), A i j x y * B (d-i) (e-j) x y

def convolutionPower (A : Series K) : ℕ → Series K
  | 0 => fun d e _ _ => if d=0 ∧ e=0 then 1 else 0
  | r+1 => mulSlice A (convolutionPower A r)

/-- Coefficients of exp(A), for a connected input of positive first-alphabet degree. -/
def expSlices (A : Series K) : Series K := fun d e x y =>
  ∑ r ∈ range (d+1), embed (C ((r.factorial : K)⁻¹)) * convolutionPower A r d e x y

theorem connected_criterion (A : Series K) :
    (∃ G : PowerSeries K, expSlices A = model G) ↔
    expSlices A = model (candidate (expSlices A)) := criterion _

end
end Conjectures.DoubleSchur
