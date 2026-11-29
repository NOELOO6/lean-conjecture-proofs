import RowTarget
namespace Conjectures.WythoffProduct
open OMA.S_oeis_a357097
open scoped goldenRatio
noncomputable section

def gap (p : ℤ × ℤ) : ℝ := (p.1:ℝ) - φ*p.2

theorem phi_eq : φ*φ=φ+1 := by nlinarith [Real.goldenRatio_sq]
theorem phi_bounds : 1.6 < φ ∧ φ < 1.7 := by
  constructor
  · by_contra! h; nlinarith [mul_nonneg (show 0 ≤ 1.6-φ by linarith) (show 0 ≤ φ+0.6 by linarith [Real.one_lt_goldenRatio]),phi_eq]
  · by_contra! h; nlinarith [mul_nonneg (show 0 ≤ φ-1.7 by linarith) (show 0 ≤ φ+0.7 by linarith [Real.one_lt_goldenRatio]),phi_eq]

theorem gap_step (p : ℤ × ℤ) : gap (step p)=(1-φ)*gap p := by
  simp [gap,step]
  nlinarith only [congrArg (· * (p.2:ℝ)) phi_eq]

theorem gap_base (r : ℕ) : φ-1 < gap (basePair r) ∧ gap (basePair r) ≤ φ := by
  have hl := Int.floor_le (((r:ℝ)+1)*φ)
  have hu := Int.lt_floor_add_one (((r:ℝ)+1)*φ)
  simp only [gap,basePair,Int.cast_natCast]
  constructor <;> linarith

theorem same_refl (p : ℤ × ℤ) : sameRow p p := ⟨0,0,rfl⟩
theorem same_symm {p q : ℤ × ℤ} : sameRow p q → sameRow q p := fun ⟨a,b,h⟩ => ⟨b,a,h.symm⟩
theorem same_trans {p q s : ℤ × ℤ} (h₁ : sameRow p q) (h₂ : sameRow q s) : sameRow p s := by
  obtain ⟨a,b,h⟩ := h₁
  obtain ⟨c,d,g⟩ := h₂
  refine ⟨c+a,b+d,?_⟩
  rw [Function.iterate_add_apply, h, ← Function.iterate_add_apply, Nat.add_comm c b,
    Function.iterate_add_apply, g, ← Function.iterate_add_apply]

theorem step_inj : Function.Injective step := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg Prod.snd h
  simp only [step] at h₁ h₂
  exact Prod.ext h₂ (by dsimp; omega)

theorem gap_band_step {p : ℤ × ℤ} (h : φ-2 ≤ gap p ∧ gap p ≤ φ-1) :
    φ-2 ≤ gap (step p) ∧ gap (step p) ≤ φ-1 := by
  rw [gap_step]
  have h₁ := mul_le_mul_of_nonpos_left h.2 (show 1-φ≤0 by linarith [phi_bounds.1])
  have h₂ := mul_le_mul_of_nonpos_left h.1 (show 1-φ≤0 by linarith [phi_bounds.1])
  constructor <;> nlinarith [phi_eq, phi_bounds.2]

theorem gap_at_two (r : ℕ) (k : ℕ) :
    φ-2 ≤ gap ((step^[k+2]) (basePair r)) ∧ gap ((step^[k+2]) (basePair r)) ≤ φ-1 := by
  induction k with
  | zero =>
    change φ-2 ≤ gap (step (step (basePair r))) ∧ gap (step (step (basePair r))) ≤ φ-1
    rw [gap_step,gap_step,← mul_assoc,show (1-φ)*(1-φ)=2-φ by nlinarith [phi_eq]]
    obtain ⟨hl,hu⟩ := gap_base r
    have h₁ := mul_le_mul_of_nonneg_left hu (show 0 ≤ 2-φ by linarith [phi_bounds.2])
    have h₂ := mul_nonneg (show 0≤2-φ by linarith [phi_bounds.2]) (show 0≤gap (basePair r) by linarith [phi_bounds.1])
    constructor <;> nlinarith [phi_eq,phi_bounds.2]
  | succ k ih =>
    rw [show k+1+2=(k+2)+1 by omega, Function.iterate_succ_apply']
    exact gap_band_step ih

theorem base_unique (r s : ℕ) (hr : sameRow (basePair r) (basePair s)) : r=s := by
  have one (r s k : ℕ) (h : (step^[k]) (basePair r) = basePair s) : r=s := by
    obtain ⟨hr,_⟩ := gap_base r
    obtain ⟨hs,_⟩ := gap_base s
    match k with
    | 0 =>
      have hh : (r:ℤ) = (s:ℤ) := congrArg Prod.snd h
      exact_mod_cast hh
    | 1 =>
      change step (basePair r)=basePair s at h
      rw [← h,gap_step] at hs
      have hneg := mul_nonpos_of_nonpos_of_nonneg (show 1-φ≤0 by linarith [phi_bounds.1])
        (show 0≤gap (basePair r) by linarith [phi_bounds.1])
      linarith [phi_bounds.1]
    | k+2 =>
      have := (gap_at_two r k).2
      rw [h] at this
      linarith
  obtain ⟨a,b,h⟩ := hr
  rcases le_total a b with hle|hle
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hle
    rw [Function.iterate_add_apply] at h
    exact (one _ _ _ ((step_inj.iterate a) h).symm).symm
  · obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hle
    rw [Function.iterate_add_apply] at h
    exact one _ _ _ ((step_inj.iterate b) h)

end
end Conjectures.WythoffProduct
