import Conjectures.SchurMomentBranching

/-! The character on two arbitrary variables and the remaining unit letters,
computed from ordinary semistandard tableaux by horizontal-strip branching. -/
namespace Conjectures.SchurMoment
open Finset
noncomputable section

def character {K : Type*} [CommSemiring K] (x y : K) :
    (r : ℕ) → (Fin (r+2) → ℕ) → K
  | 0,p => ∑ j ∈ range (p 0-p 1+1), x^(p 1+j) * y^(p 0-j)
  | r+1,p => ∑ c : Extensions p, character x y r (child p c)

lemma antitone_child {n : ℕ} {p : Fin (n+1) → ℕ} (hp : Antitone p) (c : Extensions p) :
    Antitone (child p c) := by
  intro i j hij
  rcases eq_or_lt_of_le hij with h|h
  · subst j; rfl
  · have hmid : i.succ ≤ j.castSucc := h
    exact (between p hp c j).2.trans ((hp hmid).trans (between p hp c i).1)

lemma character_powers (r : ℕ) (p : Fin (r+2) → ℕ) (hp : Antitone p) (x : ℝ) (hx : x≠0) :
    character x x⁻¹ r p = branching (fun z => x^z) r p := by
  induction r with
  | zero =>
    rw [character,branching]
    apply Finset.sum_congr rfl
    intro j hj
    have hj' := Finset.mem_range.mp hj
    have hp' : p 1 ≤ p 0 := hp (by decide : (0:Fin 2)≤1)
    have h : (2*(j:ℤ)-((p 0-p 1:ℕ):ℤ)) = ((p 1+j:ℕ):ℤ) - ((p 0-j:ℕ):ℤ) := by omega
    rw [h,zpow_sub₀ hx]
    simp only [zpow_natCast,div_eq_mul_inv,inv_pow]
  | succ r ih =>
    rw [character,branching]
    exact Finset.sum_congr rfl fun c _ => ih _ (antitone_child hp c)

lemma branch_scale (r : ℕ) (p : Fin (r+2) → ℕ) (c : ℝ) (f : ℤ → ℝ) :
    c * branching f r p = branching (fun z => c*f z) r p := by
  induction r with
  | zero => simp only [branching,Finset.mul_sum]
  | succ r ih => rw [branching,branching,Finset.mul_sum]; exact Finset.sum_congr rfl (fun _ _ => ih _)

lemma branch_deriv (r : ℕ) (p : Fin (r+2) → ℕ) (f : ℤ → ℝ → ℝ) (g : ℤ → ℝ) (x : ℝ)
    (h : ∀ z, HasDerivAt (f z) (g z) x) :
    HasDerivAt (fun t => branching (fun z => f z t) r p) (branching g r p) x := by
  induction r with
  | zero => simpa only [branching] using HasDerivAt.fun_sum (u:=range (p 0-p 1+1)) (fun j _ => h (2*(j:ℤ)-(p 0-p 1:ℕ)))
  | succ r ih =>
    simp only [branching]
    exact HasDerivAt.fun_sum (fun c _ => ih (child p c))

lemma branch_cast (r : ℕ) (p : Fin (r+2) → ℕ) (f : ℤ → ℚ) :
    ((branching f r p : ℚ):ℝ) = branching (fun z => (f z:ℝ)) r p := by
  induction r with
  | zero => simp [branching]
  | succ r ih => rw [branching,branching,Rat.cast_sum]; exact Finset.sum_congr rfl (fun _ _ => ih _)

end
end Conjectures.SchurMoment
