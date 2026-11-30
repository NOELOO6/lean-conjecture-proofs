import Conjectures.SchurMomentFormula

/-! Positive finite sum, grouped by the difference of the two surviving row lengths. -/
namespace Conjectures.SchurMoment
open Finset
noncomputable section

def multiplicity (d : ℕ) : (r : ℕ) → (Fin (r+2) → ℕ) → ℕ
  | 0,p => if p 0-p 1=d then 1 else 0
  | r+1,p => ∑ c : Extensions p, multiplicity d r (child p c)

lemma choose_three (d : ℕ) : ((d+2).choose 3 : ℚ) = d*(d+1)*(d+2)/6 := by
  have htwo (n : ℕ) : ((n+1).choose 2 : ℚ) = n*(n+1)/2 := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [Nat.choose_succ_succ,Nat.cast_add,Nat.choose_one_right,ih]
      push_cast
      ring
  induction d with
  | zero => norm_num
  | succ d ih =>
    rw [Nat.choose_succ_succ,Nat.cast_add,ih,htwo (d+1)]
    push_cast
    ring

lemma weighted (r : ℕ) (p : Fin (r+2) → ℕ) (hp : Antitone p) (b : ℕ) (hb : p 0 ≤ b) :
    evaluation r p = ∑ d ∈ range (b+1), (multiplicity d r p : ℚ) * (d+2).choose 3 := by
  induction r with
  | zero =>
    have hm : p 0-p 1 ∈ range (b+1) := Finset.mem_range.mpr (by omega)
    rw [Finset.sum_eq_single (p 0-p 1)]
    · simp [evaluation,multiplicity,choose_three]
    · intro j _ hj; simp [multiplicity,Ne.symm hj]
    · exact fun hh => (hh hm).elim
  | succ r ih =>
    rw [evaluation]
    simp only [multiplicity,Nat.cast_sum,Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro c _
    apply ih _ (antitone_child hp c)
    exact ((between p hp c 0).2).trans hb

theorem positive_formula (r : ℕ) (p : Fin (r+2) → ℕ) (hp : Antitone p) :
    euler (euler (fun x : ℝ => tableauSchur (r+2) (letters x x⁻¹ r) p)) 1 / 2 =
      ((∑ d ∈ range (p 0+1), multiplicity d r p * (d+2).choose 3 : ℕ):ℝ) := by
  rw [schur_derivative r p hp,weighted _ _ hp _ le_rfl]
  push_cast
  rfl

end
end Conjectures.SchurMoment
