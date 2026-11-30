import Conjectures.AngeliniSequence

/-! # Gaps in the complement of Angelini and Hasler’s digit-sum sequence
Source: https://oeis.org/A167154. Proof of the gap bound by NOELOO6. -/

namespace Conjectures.A167154

/-- An omitted integer must be at least ten. -/
private theorem omitted_large {x : ℕ} (hx : Omitted seq x) : 10 ≤ x := by
  by_contra! h
  exact hx.2 x hx.1 (seq_small (by omega))

/-- From index ten onward, whether an index occurs is decided strictly before it. -/
private theorem used_earlier {n : ℕ} (hn : 10 ≤ n) (hu : ¬ Omitted seq n) :
    Earlier seq n n := by
  classical
  by_contra h
  apply hu
  refine ⟨by omega, ?_⟩
  intro j hj he
  by_cases small : j ≤ 9
  · rw [seq_small small] at he
    omega
  have hh := seq_strict (n := j) (by omega)
  exact h ⟨j, hj, by omega, he⟩

private theorem omitted_free {n : ℕ} (hn : Omitted seq n) : ¬ Earlier seq n n := by
  rintro ⟨j,hj,_,he⟩
  exact hn.2 j hj he

/-- The integer immediately after an omission is always in the range. -/
private theorem used_successor {x : ℕ} (hx : Omitted seq x) : ¬ Omitted seq (x+1) := by
  intro hy
  by_cases h : Earlier seq x (x+1)
  · obtain ⟨j,hj,_,he⟩ := h
    exact hy.2 j hj he
  · exact hy.2 x hx.1 ((seq_available (omitted_large hx) (omitted_free hx)).2 h)

/-- In a run of represented integers after an omission, every value other than the one
chosen at the omitted index has final digit nine. -/
private theorem run_value {x z : ℕ} (hx : Omitted seq x) (hxz : x < z)
    (hr : ∀ i : ℕ, x < i → i < z → ¬ Omitted seq i) (hz : ¬ Omitted seq z) :
    z = seq x ∨ z % 10 = 9 := by
  have h10 := omitted_large hx
  obtain ⟨j,hj,hjz,he⟩ := used_earlier (n := z) (by omega) hz
  rcases lt_trichotomy j x with h|h|h
  · right
    exact earlier_large_ends_in_nine (omitted_free hx) hxz ⟨j,hj,h,he⟩
  · exact Or.inl (h ▸ he.symm)
  · right
    have h10j : 10 ≤ j := by omega
    rw [← he, seq_forced h10j (used_earlier h10j (hr j h hjz))]
    exact leastWithSum_ends_in_nine h10j

/-- Consecutive omissions differ by two or three. -/
theorem gap_two_or_three {x y : ℕ} (hxy : x < y) (hx : Omitted seq x)
    (hy : Omitted seq y) (hcon : ∀ z : ℕ, x < z → z < y → ¬ Omitted seq z) :
    y = x+2 ∨ y = x+3 := by
  have h1 : y ≠ x+1 := fun h => used_successor hx (h ▸ hy)
  suffices y ≤ x+3 by omega
  by_contra! hlong
  have interior (z : ℕ) (hlo : x < z) (hhi : z < y) : z = seq x ∨ z % 10 = 9 :=
    run_value hx hlo (fun i hi hiz => hcon i hi (lt_trans hiz hhi)) (hcon z hlo hhi)
  have hA := interior (x+1) (by omega) (by omega)
  have hB := interior (x+2) (by omega) (by omega)
  have hC := interior (x+3) (by omega) (by omega)
  omega

theorem parity_gap : ∃ a : ℕ → ℕ, IsLexEarliest a ∧
    ∀ x y : ℕ, x < y → Omitted a x → Omitted a y →
      (∀ z : ℕ, x < z → z < y → ¬ Omitted a z) → x % 2 ≠ y % 2 → y = x + 3 := by
  refine ⟨seq, seq_lex, ?_⟩
  intro x y hxy hx hy hcon hp
  have h := gap_two_or_three hxy hx hy hcon
  omega

end Conjectures.A167154
