module

public import Conjectures.RotatingStarLevels

/-! # A385330. The unique collision in the rotating-star construction

The first and second stars meet exactly at integer turns. For every
other pair of distinct revolutions, their grids are disjoint.
-/

@[expose] public section
namespace Conjectures.RotatingStars

theorem no_replacement (i j : ℕ) (lt : i < j) (q : ℚ) :
    (onGrid (stage i).current q ∧ onGrid (stage j).current q) ↔
      i=0 ∧ j=1 ∧ ∃ k : ℤ,q=k := by
  constructor
  · rintro ⟨old,new⟩
    by_cases h : 2 ≤ j
    · have lo:=(levels j).2.1 _ (prior_mem i j lt) _ old
      have hi:=(levels j).2.2 h _ new
      linarith
    · have i0 : i=0 := by omega
      have j1 : j=1 := by omega
      subst i j
      obtain ⟨k,hk⟩:=old
      exact ⟨rfl,rfl,k,by simpa [stage] using hk⟩
  · rintro ⟨rfl,rfl,k,rfl⟩
    constructor
    · exact ⟨k,by simp [stage]⟩
    · refine ⟨2*k+1,?_⟩
      have ph : (stage 1).current.phase= -1/2 := by norm_num [stage,step,lastPoint,nextPoint,nextOn]
      rw [ph,order_at]
      push_cast
      ring

end Conjectures.RotatingStars
