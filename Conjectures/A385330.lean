/-
Nagy’s rotating stars

Can a point from any rotating star after the second coincide with a point placed earlier?

On revolution m, a marker places m equally spaced points around a circle. It starts
halfway between the preceding star’s last point and the next point already on the circle.
Nagy conjectured that only the second point of the 2-star ever replaces an existing
point.

The Lean proof characterizes every collision. For m ≥ 3 each point of the m-star,
measured in turns, has exactly 2^(m−1) as the power of two in its reduced denominator.
Earlier stars therefore cannot contain it. The geometric step shows that the next
midpoint uses a neighbor from a strictly older star. The two endpoints have different
2-adic norms, so taking their midpoint adds exactly one power of two to the denominator.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A385330.md
-/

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
