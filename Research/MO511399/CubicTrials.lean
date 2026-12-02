import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum

/-!
# Five-point controls for MathOverflow 511399

Finite certificates by @NOELOO6 with Codex. The question asks for six points.
See the constructions of Petričević and Sadowski at
https://mathoverflow.net/questions/511399. No priority claim for these examples.
-/
namespace CubicTrials
def good (a : Fin 3 → ℕ) : Prop :=
  Function.Injective a ∧ (∀ i, 0 < a i) ∧
  5 ≤ {x : ℕ | 0 < x ∧ IsSquare (∏ i, (a i * x + 1))}.encard

theorem trial_1_2_53 : good ![1,2,53] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {1, 8, 12, 25, 840}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 18, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 255, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 455, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1326, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 250879, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_2_53

theorem trial_1_5_26 : good ![1,5,26] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {1, 4, 24, 97, 17480760}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 18, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 105, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1375, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 10962, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 833320674911, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_5_26

theorem trial_1_8_28440881 : good ![1,8,28440881] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {1, 666, 609960, 3555109, 20720703}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 22626, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 259474339, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 7185697825801, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 101110432011030, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1422732513884000, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_8_28440881

theorem trial_1_10_1407 : good ![1,10,1407] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {1, 36, 624, 1057, 96236}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 176, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 26011, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1850575, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 4078360, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 3541244211, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_10_1407

theorem trial_1_11_316075 : good ![1,11,316075] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {3, 15, 29, 28733, 237629}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 11356, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 112216, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 296640, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 9081782976, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 215993943360, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_11_316075

theorem trial_1_24_97 : good ![1,24,97] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {1, 3, 5, 26, 3480}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 70, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 292, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 594, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 6525, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 9906631, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_24_97

theorem trial_1_55_276 : good ![1,55,276] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {4, 8, 17, 89, 4870844}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 1105, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 2961, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 8892, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 104040, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1324470415905, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_55_276

theorem trial_1_84_10333 : good ![1,84,10333] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {2, 11, 122, 399, 45010680}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 3237, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 35520, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1260627, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 7434680, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 281336592958279, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_1_84_10333

theorem trial_3_19_7858099 : good ![3,19,7858099] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {8, 101, 161, 97921, 137861}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 490365, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 21523200, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 43286760, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 648501211400, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1083325386240, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_3_19_7858099

theorem trial_5_24_3749 : good ![5,24,3749] := by
  refine ⟨?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {1, 7, 31, 145, 3432}
    have ht : t.card = 5 := by decide
    have he : (↑t : Set ℕ).encard = 5 := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact ⟨by decide, 750, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 12636, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 116220, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 1172094, by norm_num [Fin.prod_univ_succ]⟩
    · exact ⟨by decide, 134860439, by norm_num [Fin.prod_univ_succ]⟩

#print axioms trial_5_24_3749

end CubicTrials
