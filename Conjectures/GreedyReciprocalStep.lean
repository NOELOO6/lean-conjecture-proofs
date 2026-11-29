import Mathlib.Tactic

/-! Exact arithmetic for one step of the greedy reciprocal sequence A376052. -/

namespace Conjectures.GreedyReciprocal

/-- The least positive multiplier that keeps the next partial sum strictly below one. -/
noncomputable def leastMultiplier (s : ℚ) (c : ℕ) : ℕ :=
  sInf {m : ℕ | 0 < m ∧ s + 1 / ((c : ℚ) * m) < 1}

/-- With remaining distance a/D, the greedy multiplier is one more than floor(D/(ca)). -/
theorem multiplier_eq (s : ℚ) (c a D : ℕ) (hc : 0 < c) (ha : 0 < a)
    (hD : 0 < D) (hs : 1 - s = (a : ℚ) / D) :
    leastMultiplier s c = D / (c*a) + 1 := by
  have adm (m : ℕ) (hm : 0 < m) :
      s + 1 / ((c : ℚ) * m) < 1 ↔ D < c*a*m := by
    have hcm : 0 < (c : ℚ) * m := by positivity
    have hqD : 0 < (D : ℚ) := by exact_mod_cast hD
    calc
      s + 1 / ((c : ℚ) * m) < 1 ↔ 1 / ((c : ℚ)*m) < 1-s := by constructor <;> intro h <;> linarith
      _ ↔ (1 : ℚ) * D < a * ((c : ℚ)*m) := by rw [hs, div_lt_div_iff₀ hcm hqD]
      _ ↔ D < c*a*m := by push_cast; simp only [one_mul]; rw [mul_left_comm, ← mul_assoc]; exact_mod_cast Iff.rfl
  have hca : 0 < c*a := Nat.mul_pos hc ha
  have hdiv (m : ℕ) : D / (c*a) < m ↔ D < c*a*m := by
    rw [Nat.div_lt_iff_lt_mul hca, Nat.mul_comm m]
  let m := D / (c*a) + 1
  have hm : 0 < m := Nat.succ_pos _
  have good : m ∈ {j : ℕ | 0 < j ∧ s + 1 / ((c : ℚ) * j) < 1} :=
    ⟨hm, (adm m hm).2 ((hdiv m).1 (Nat.lt_succ_self _))⟩
  unfold leastMultiplier
  apply le_antisymm (Nat.sInf_le good)
  have least := Nat.sInf_mem (Set.nonempty_of_mem good)
  exact Nat.succ_le_of_lt ((hdiv _).2 ((adm _ least.1).1 least.2))

/-- The amount by which the chosen multiple of c exceeds D. -/
def gap (c D : ℕ) := c - D % c

theorem gap_pos (c D : ℕ) (hc : 0 < c) : 0 < gap c D := by
  unfold gap
  have := Nat.mod_lt D hc
  omega

theorem chosen_multiple (c D : ℕ) (hc : 0 < c) :
    c * (D/c+1) = D + gap c D := by
  have hd := Nat.mod_add_div D c
  have hm := Nat.mod_lt D hc
  rw [Nat.mul_add, Nat.mul_one]
  unfold gap
  omega

/-- A unit reciprocal residual 1/D becomes u/(D(D+u)), with u the positive gap. -/
theorem residual_step (s : ℚ) (c D : ℕ) (hc : 0 < c) (hD : 0 < D)
    (hs : 1 - s = 1 / (D : ℚ)) :
    1 - (s + 1 / ((c : ℚ) * leastMultiplier s c)) =
      (gap c D : ℚ) / ((D : ℚ) * (D + gap c D)) := by
  have h := multiplier_eq s c 1 D hc (by decide) hD (by simpa using hs)
  simp only [Nat.mul_one] at h
  rw [h, ← Nat.cast_mul, chosen_multiple c D hc, Nat.cast_add]
  have hpos : 0 < (D : ℚ) + gap c D := by positivity
  calc
    1 - (s + 1 / ((D : ℚ) + gap c D)) =
        1 / (D : ℚ) - 1 / ((D : ℚ) + gap c D) := by linarith
    _ = _ := by field_simp; ring

/-- The new residual is a unit reciprocal exactly when the gap divides D squared. -/
theorem unit_iff (D u : ℕ) (hD : 0 < D) (hu : 0 < u) :
    (∃ e : ℕ, 0 < e ∧ (u : ℚ) / ((D : ℚ) * (D + u)) = 1 / (e : ℚ)) ↔ u ∣ D^2 := by
  have hprod : 0 < (D : ℚ) * (D+u) := by positivity
  constructor
  · rintro ⟨e, he, h⟩
    have he' : 0 < (e : ℚ) := by exact_mod_cast he
    have hh := (div_eq_div_iff hprod.ne' he'.ne').1 h
    have heq : u*e = D*(D+u) := by exact_mod_cast (by simpa only [one_mul] using hh :
      (u : ℚ) * e = D*(D+u))
    have hd : u ∣ D*D + D*u := by rw [← Nat.mul_add, ← heq]; exact dvd_mul_right _ _
    simpa [pow_two] using (Nat.dvd_add_iff_left (dvd_mul_left u D)).2 hd
  · rintro ⟨k, hk⟩
    refine ⟨D+k, by omega, (div_eq_div_iff hprod.ne' (by positivity)).2 ?_⟩
    have hcast : (D : ℚ)^2 = (u : ℚ)*k := by exact_mod_cast hk
    push_cast
    nlinarith only [hcast]

#print axioms multiplier_eq
#print axioms residual_step
#print axioms unit_iff

end Conjectures.GreedyReciprocal
