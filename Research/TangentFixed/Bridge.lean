module
public import BlocksBig
@[expose] public section
namespace TangentFixed
open Real

theorem squeeze_floor (n : ℕ)
    (h : ⌊tan (n:ℝ)⌋=(n:ℤ) ∨ ⌊tan (-(n:ℝ))⌋= -(n:ℤ)) :
    (n:ℝ)-1 < tan n ∧ tan n < (n:ℝ)+1 := by
  rcases h with h|h
  · have h₁ := Int.floor_le (tan (n:ℝ)); have h₂ := Int.lt_floor_add_one (tan (n:ℝ))
    rw [h] at h₁ h₂; push_cast at h₁ h₂; constructor <;> linarith
  · have h₁ := Int.floor_le (tan (-(n:ℝ))); have h₂ := Int.lt_floor_add_one (tan (-(n:ℝ)))
    rw [h,tan_neg] at h₁ h₂; push_cast at h₁ h₂; constructor <;> linarith

theorem exact_pole (n : ℕ) (hn : 2 ≤ n)
    (h : ⌊tan (n:ℝ)⌋=(n:ℤ) ∨ ⌊tan (-(n:ℝ))⌋= -(n:ℤ)) :
    ∃ j : ℤ, 0 ≤ j ∧ arctan (1/((n:ℝ)+1)) < (2*(j:ℝ)+1)*π/2-n ∧
      (2*(j:ℝ)+1)*π/2-n < arctan (1/((n:ℝ)-1)) := by
  obtain ⟨hlt,hut⟩ := squeeze_floor n h
  have hnR : (2:ℝ) ≤ n := by exact_mod_cast hn
  have htp : 0 < tan (n:ℝ) := by linarith
  let j : ℤ := ⌊(n:ℝ)/π+1/2⌋
  have hj₁ : (j:ℝ) ≤ (n:ℝ)/π+1/2 := Int.floor_le _
  have hj₂ : (n:ℝ)/π+1/2 < (j:ℝ)+1 := Int.lt_floor_add_one _
  have h₁ : ((j:ℝ)-1/2)*π ≤ n := (le_div_iff₀ pi_pos).mp (by linarith)
  have h₂ : (n:ℝ) < ((j:ℝ)+1/2)*π := (div_lt_iff₀ pi_pos).mp (by linarith)
  let y := (n:ℝ)-(j:ℝ)*π
  have hty : tan y=tan n := tan_sub_int_mul_pi ..
  have hyl : -(π/2) < y := by
    have hl : -(π/2) ≤ y := by dsimp [y]; linarith
    refine lt_of_le_of_ne hl ?_
    intro he; rw [←he] at hty; simp at hty; linarith
  have hyu : y < π/2 := by dsimp [y]; linarith
  have hy : arctan (tan n)=y := by rw [←hty]; exact arctan_tan hyl hyu
  have he : (2*(j:ℝ)+1)*π/2-n=arctan (1/tan n) := by
    rw [one_div,arctan_inv_of_pos htp,hy]; dsimp [y];ring
  refine ⟨j,Int.floor_nonneg.mpr (by positivity),?_,?_⟩ <;> rw [he,arctan_lt_arctan_iff]
  · exact one_div_lt_one_div_of_lt htp hut
  · exact one_div_lt_one_div_of_lt (by linarith) hlt

theorem sign_case (k : ℤ) (hk : ⌊tan (k:ℝ)⌋=k) :
    ⌊tan (k.natAbs:ℝ)⌋=(k.natAbs:ℤ) ∨ ⌊tan (-(k.natAbs:ℝ))⌋= -(k.natAbs:ℤ) := by
  rcases le_total 0 k with h|h
  · left; simpa [Int.natCast_natAbs,abs_of_nonneg h] using hk
  · right; simpa [Int.natCast_natAbs,abs_of_nonpos h] using hk

theorem small (k : ℤ) (hb : k.natAbs ≤ 10000000000) (hk : ⌊tan (k:ℝ)⌋=k) :
    k=0 ∨ k=1 := by
  by_cases hn : 2 ≤ k.natAbs
  · obtain ⟨j,hj,h₁,h₂⟩ := floor_band _ hn (sign_case k hk)
    exact (finite_band hn hb j hj h₁ h₂).elim
  · have hsmall : k=(-1) ∨ k=0 ∨ k=1 := by omega
    rcases hsmall with rfl|h
    · have ht := lt_tan (by norm_num : (0:ℝ) < 1) (by linarith [pi_gt_three])
      have hle := Int.floor_le (tan (((-1:ℤ):ℝ)))
      rw [hk] at hle
      norm_num [tan_neg] at hle
      linarith
    · exact h
end TangentFixed
