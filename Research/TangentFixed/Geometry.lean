module
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Tactic
@[expose] public section
namespace TangentFixed
open Real

theorem pole (x : ℝ) (hn : 2 ≤ x) (ht : x-1 < tan x) (hu : tan x ≤ x+1) :
    ∃ j : ℤ, 0 ≤ j ∧
      1/(x+2) < (2*(j:ℝ)+1)*π/2-x ∧ (2*(j:ℝ)+1)*π/2-x < 1/(x-1) := by
  let j : ℤ := ⌊x/π + 1/2⌋
  have hj₁ : (j:ℝ) ≤ x/π+1/2 := Int.floor_le _
  have hj₂ : x/π+1/2 < (j:ℝ)+1 := Int.lt_floor_add_one _
  have h₁ : ((j:ℝ)-1/2)*π ≤ x := (le_div_iff₀ pi_pos).mp (by linarith)
  have h₂ : x < ((j:ℝ)+1/2)*π := (div_lt_iff₀ pi_pos).mp (by linarith)
  let y := x-(j:ℝ)*π
  have hty : tan y=tan x := Real.tan_sub_int_mul_pi ..
  have hpos : 0 < tan x := by linarith
  have hyl : -(π/2) < y := by
    have hl : -(π/2) ≤ y := by dsimp [y]; linarith
    refine lt_of_le_of_ne hl ?_
    intro he
    rw [←he] at hty
    simp at hty
    linarith
  have hyu : y < π/2 := by dsimp [y]; linarith
  have hy : arctan (tan x)=y := by rw [←hty]; exact arctan_tan hyl hyu
  let d := arctan ((tan x)⁻¹)
  have hd : 0 < d := arctan_pos.mpr (inv_pos.mpr hpos)
  have he : (2*(j:ℝ)+1)*π/2-x=d := by
    dsimp [d]
    rw [arctan_inv_of_pos hpos,hy]
    dsimp [y];ring
  have hsin : sin d = 1/√(1+tan x^2) := by
    dsimp [d]
    rw [arctan_inv_of_pos hpos,sin_pi_div_two_sub,cos_arctan,one_div]
  have hs : √(1+tan x^2) < x+2 := by
    apply (Real.sqrt_lt' (by linarith)).mpr
    nlinarith [sq_le_sq' (show -(x+1) ≤ tan x by linarith) hu]
  have hbound := Real.sin_lt hd
  rw [hsin] at hbound
  have hj : 0 ≤ j := Int.floor_nonneg.mpr (by positivity)
  refine ⟨j,hj,?_,?_⟩
  · rw [he]
    exact (one_div_lt_one_div_of_lt (by positivity) hs).trans hbound
  · rw [he]
    have hh := lt_tan hd (arctan_lt_pi_div_two _)
    rw [show tan d = (tan x)⁻¹ from tan_arctan _] at hh
    exact hh.trans (by rw [←one_div]; exact one_div_lt_one_div_of_lt (by linarith) ht)

theorem floor_band (n : ℕ) (hn : 2 ≤ n)
    (h : ⌊tan (n:ℝ)⌋=(n:ℤ) ∨ ⌊tan (-(n:ℝ))⌋= -(n:ℤ)) :
    ∃ j : ℤ, 0 ≤ j ∧ 1/((n:ℝ)+2) < (2*(j:ℝ)+1)*π/2-n ∧
      (2*(j:ℝ)+1)*π/2-n < 1/((n:ℝ)-1) := by
  apply pole _ (by exact_mod_cast hn)
  · rcases h with h|h
    · have := Int.floor_le (tan (n:ℝ)); rw [h] at this; push_cast at this; linarith
    · have := Int.lt_floor_add_one (tan (-(n:ℝ))); rw [h,tan_neg] at this; push_cast at this; linarith
  · rcases h with h|h
    · have := Int.lt_floor_add_one (tan (n:ℝ)); rw [h] at this; push_cast at this; linarith
    · have := Int.floor_le (tan (-(n:ℝ))); rw [h,tan_neg] at this; push_cast at this; linarith
end TangentFixed
