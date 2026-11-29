import TailColumns
namespace Conjectures.KimberlingWythoffTails
open OMA.S_oeis_a357097 Conjectures.WythoffProduct
open scoped goldenRatio
noncomputable section

private theorem first_generic (n : ℕ) (P : ℤ × ℤ → Prop) (t : ℝ)
    (h₀ : P (firstPair n 0) ↔ n=0) (h₁ : P (firstPair n 1) ↔ testValue n<t)
    (hn : ¬P (secondPair n 1)) (hy : t≤testValue n → P (secondPair n 2)) :
    firstAt (fun j => P (firstPair n j)) (if n=0 then 0 else if testValue n<t then 1 else 3) := by
  by_cases h : n=0
  · simp only [if_pos h]; exact ⟨h₀.mpr h,fun _ hi => by omega⟩
  · simp only [if_neg h]
    by_cases ht : testValue n<t
    · rw [if_pos ht]
      refine ⟨h₁.mpr ht,?_⟩
      intro i hi hP
      have e : i=0 := by omega
      subst i
      exact h (h₀.mp hP)
    · rw [if_neg ht]
      refine ⟨hy (le_of_not_gt ht),?_⟩
      intro i hi
      rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl
      · exact fun H => h (h₀.mp H)
      · exact fun H => ht (h₁.mp H)
      · exact hn

theorem first_adjacent (n : ℕ) : firstAt (fun j => adjacent (firstPair n j))
    (if n=0 then 0 else if testValue n<φ then 1 else 3) := by
  apply first_generic _ _ _ (first_pair_zero n).1 (first_pair_one n).1
  · intro h
    linarith [(second_gaps n).2.1,((adjacent_iff (second_shape n 1).1).mp h).1]
  · intro h
    have ht : 1<testValue n := by linarith [phi_bounds.1]
    simpa [ht] using (second_adjacent n).1

theorem first_game (n : ℕ) : firstAt (fun j => gamePair (firstPair n j))
    (if n=0 then 0 else if testValue n<1 then 1 else 3) := by
  apply first_generic _ _ _ (first_pair_zero n).2 (first_pair_one n).2
  · intro h
    linarith [(second_gaps n).2.1,((game_iff (second_shape n 1).2).mp h).1,phi_bounds.2]
  · intro h
    have hne : testValue n ≠ 1 := by
      intro he
      have h' : gap (firstPair n 1)=0 := by
        have ht := gap_threshold n
        change gap (seed n)-φ=(φ-1)*(1-testValue n) at ht
        rw [he] at ht
        have id : gap (firstPair n 1)=gap (seed n)-φ := by simp [firstPair,gap]; ring
        linarith
      have hi := Real.goldenRatio_irrational.mul_intCast (m:=(firstPair n 1).2) (by
        have := (first_shape n 1).1; omega)
      exact hi.ne_int ((firstPair n 1).1) (by unfold gap at h'; linarith)
    have ht : 1<testValue n := lt_of_le_of_ne h hne.symm
    simpa [ht] using (second_game n).1

/-- Every pair from column j onward occurs in one fixed Wythoff row. -/
def permanent (P : ℕ → ℤ × ℤ) (j : ℕ) := ∃ r d : ℕ, ∀ h : ℕ,
  P (j+h)=(step^[h]) ((step^[d+2]) (basePair r))

theorem permanent_adjacent {P : ℕ → ℤ × ℤ} {j : ℕ} (h : permanent P j) (k : ℕ) :
    adjacent (P (j+k)) := by
  obtain ⟨r,d,h⟩ := h
  refine ⟨r,k+d,?_⟩
  rw [show k+d+2=k+(d+2) by omega,Function.iterate_add_apply,← h]

theorem second_permanent_iff (n j : ℕ) : permanent (secondPair n) j ↔ adjacent (secondPair n j) := by
  constructor
  · intro h; simpa using permanent_adjacent h 0
  · rintro ⟨r,d,h⟩
    refine ⟨r,d,fun k => ?_⟩
    rw [h]
    change (step^[j+k]) _ = _
    rw [Nat.add_comm,Function.iterate_add_apply]
    rfl

theorem first_permanent_iff (n j : ℕ) : permanent (firstPair n) (j+2) ↔ adjacent (secondPair n (j+1)) := by
  constructor
  · intro h; exact permanent_adjacent h 0
  · intro h
    obtain ⟨r,d,hr⟩ := (second_permanent_iff n (j+1)).mpr h
    exact ⟨r,d,fun k => by
      rw [show (j+2)+k=(j+k)+2 by omega]
      change secondPair n (j+k+1)=_
      rw [show j+k+1=(j+1)+k by omega]; exact hr k⟩

theorem first_permanent (n : ℕ) : firstAt (permanent (firstPair n))
    (if 1<testValue n then 3 else 5) := by
  let d := if 1<testValue n then 2 else 4
  have H := second_adjacent n
  change firstAt _ d at H
  have hd : 2≤d := by dsimp [d]; split <;> omega
  have hc : (if 1<testValue n then 3 else 5)=d+1 := by dsimp [d]; split <;> rfl
  rw [hc]
  have h₂ : ¬ adjacent (firstPair n 2) := by
    change ¬adjacent (secondPair n 1)
    exact H.2 1 (by omega)
  constructor
  · have he : d+1=(d-1)+2 := by omega
    rw [he,first_permanent_iff,show d-1+1=d by omega]
    exact H.1
  · intro i hi h
    by_cases hs : i<2
    · have hh := permanent_adjacent h (2-i)
      rw [show i+(2-i)=2 by omega] at hh
      exact h₂ hh
    · let j:=i-2
      have he : i=j+2 := by dsimp [j]; omega
      rw [he,first_permanent_iff] at h
      exact H.2 (j+1) (by omega) h

end
end Conjectures.KimberlingWythoffTails
