import Mathlib

/-! Restriction of a Schur character to two letters and a cancellation-free second moment. -/
namespace Conjectures.SchurMoment
open Finset
noncomputable section

/-- Horizontal strips are indexed independently in the interlacing intervals. -/
abbrev Extensions {n : ℕ} (p : Fin (n+1) → ℕ) :=
  (i : Fin n) → Fin (p i.castSucc - p i.succ + 1)

def child {n : ℕ} (p : Fin (n+1) → ℕ) (c : Extensions p) (i : Fin n) :=
  p i.succ + (c i).val

lemma between {n : ℕ} (p : Fin (n+1) → ℕ) (hp : Antitone p) (c : Extensions p) (i : Fin n) :
    p i.succ ≤ child p c i ∧ child p c i ≤ p i.castSucc := by
  have lo := hp (Fin.castSucc_lt_succ (i:=i)).le
  have hi := (c i).isLt
  unfold child
  omega

/-- The exponent of x records the number of ones minus the number of twos.
All letters above two have weight one. -/
def branching {R : Type*} [AddCommMonoid R] (f : ℤ → R) :
    (r : ℕ) → (Fin (r+2) → ℕ) → R
  | 0,p => ∑ j ∈ range (p 0-p 1+1), f (2*(j:ℤ)-(p 0-p 1:ℕ))
  | r+1,p => ∑ c : Extensions p, branching f r (child p c)

/-- The two-row coefficient is d(d+1)(d+2)/6, where d is the row difference. -/
def evaluation : (r : ℕ) → (Fin (r+2) → ℕ) → ℚ
  | 0,p => let d : ℚ := (p 0 - p 1 : ℕ); d*(d+1)*(d+2)/6
  | r+1,p => ∑ c : Extensions p, evaluation r (child p c)

lemma square_sum (d : ℕ) :
    (∑ j ∈ range (d+1), (2*(j:ℚ)-d)^2) = (d:ℚ)*(d+1)*(d+2)/3 := by
  have hlin (n : ℕ) : (∑ j ∈ range (n+1), (j:ℚ)) = (n:ℚ)*(n+1)/2 := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ,ih]; push_cast; ring
  have hsq (n : ℕ) : (∑ j ∈ range (n+1), (j:ℚ)^2) = (n:ℚ)*(n+1)*(2*n+1)/6 := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ,ih]; push_cast; ring
  simp_rw [show ∀ j : ℕ, (2*(j:ℚ)-d)^2 = 4*(j:ℚ)^2 - (4*d)*j + (d:ℚ)^2 by intro j; ring]
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum,← Finset.mul_sum,hlin,hsq]
  simp
  ring

theorem second_moment (r : ℕ) (p : Fin (r+2) → ℕ) :
    branching (fun z => (z:ℚ)^2) r p = 2 * evaluation r p := by
  induction r with
  | zero =>
    simp only [branching,evaluation,Int.cast_sub,Int.cast_mul,Int.cast_ofNat,Int.cast_natCast]
    rw [square_sum]
    ring
  | succ r ih =>
    rw [branching,evaluation,Finset.mul_sum]
    exact Finset.sum_congr rfl (fun _ _ => ih _)

end
end Conjectures.SchurMoment
