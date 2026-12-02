import OMAReductions.R_Erdos142_erdos_142_variants_lower_R10_H1_R2_H1_R2_H1_R2

/-!
# Erdos142.erdos_142.variants.lower.R10.H1.R2.H1.R2.H1.R2.H2

Greedy covering of `[0, 2^m)` by translates of a dyadic shell `S ⊆ [2^m, 2^(m+1))`.
Each point `x < 2^m` lies in exactly `|S|` of the translates `S - t` with `t < 2^(m+1)`,
so double counting gives a translate covering at least a `|S| / 2^(m+1)` fraction of any
uncovered set. Iterating, the number of translates `r` satisfies
`r * |S| ≤ 2^(m+1) * H(2^m) ≤ 2 * (m + 1) * 2^m`, where `H` is the harmonic number.
-/

open Finset

/-- The harmonic increment from `a` to `a + c` is at least `c / (a + c)`. -/
theorem erdos142_shell_harm_lower (a c : ℕ) :
    (c : ℚ) / (a + c) ≤ harmonic (a + c) - harmonic a := by
  induction c with
  | zero => simp
  | succ c ih =>
    have hs : harmonic (a + (c + 1)) = harmonic (a + c) + ((a : ℚ) + c + 1)⁻¹ := by
      rw [show a + (c + 1) = (a + c) + 1 by omega, harmonic_succ]
      push_cast
      ring
    rw [hs]
    have hpos : (0 : ℚ) < (a : ℚ) + c + 1 := by positivity
    have key : (c : ℚ) / ((a : ℚ) + c + 1) ≤ (c : ℚ) / ((a : ℚ) + c) := by
      rcases Nat.eq_zero_or_pos c with hc | hc
      · subst hc
        simp
      · have hc' : (0 : ℚ) < c := by exact_mod_cast hc
        apply div_le_div_of_nonneg_left (by positivity) (by positivity) (by linarith)
    have e : (((c + 1 : ℕ) : ℚ)) / ((a : ℚ) + ((c + 1 : ℕ) : ℚ)) =
        (c : ℚ) / ((a : ℚ) + c + 1) + ((a : ℚ) + c + 1)⁻¹ := by
      push_cast
      rw [show (a : ℚ) + (c + 1) = (a : ℚ) + c + 1 by ring, add_div, one_div]
    rw [e]
    linarith

/-- The harmonic increment from `a` to `a + c` is at most `c / (a + 1)`. -/
theorem erdos142_shell_harm_upper (a c : ℕ) :
    harmonic (a + c) - harmonic a ≤ (c : ℚ) / ((a : ℚ) + 1) := by
  induction c with
  | zero => simp
  | succ c ih =>
    have hs : harmonic (a + (c + 1)) = harmonic (a + c) + ((a : ℚ) + c + 1)⁻¹ := by
      rw [show a + (c + 1) = (a + c) + 1 by omega, harmonic_succ]
      push_cast
      ring
    rw [hs]
    have hpos : (0 : ℚ) < (a : ℚ) + 1 := by positivity
    have hinv : ((a : ℚ) + c + 1)⁻¹ ≤ ((a : ℚ) + 1)⁻¹ :=
      inv_anti₀ hpos (by have : (0 : ℚ) ≤ c := by positivity
                         linarith)
    have e : (((c + 1 : ℕ) : ℚ)) / ((a : ℚ) + 1) =
        (c : ℚ) / ((a : ℚ) + 1) + ((a : ℚ) + 1)⁻¹ := by
      push_cast
      rw [add_div, one_div]
    rw [e]
    linarith

/-- `H(2^m) ≤ m + 1`. -/
theorem erdos142_shell_harm_pow (m : ℕ) : harmonic (2 ^ m) ≤ (m : ℚ) + 1 := by
  induction m with
  | zero =>
    rw [show (2 : ℕ) ^ 0 = 0 + 1 from rfl, harmonic_succ, harmonic_zero]
    norm_num
  | succ m ih =>
    have h := erdos142_shell_harm_upper (2 ^ m) (2 ^ m)
    rw [show 2 ^ m + 2 ^ m = 2 ^ (m + 1) by rw [pow_succ]; ring] at h
    have hle : (((2 ^ m : ℕ) : ℚ)) / (((2 ^ m : ℕ) : ℚ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      linarith
    push_cast at h hle ⊢
    linarith

/-- A dyadic shell lies in `[0, 2^(m+1))` and above every point of `[0, 2^m)`. -/
theorem erdos142_shell_bounds (m : ℕ) (S : Finset ℕ) (hlog : ∀ x ∈ S, Nat.log2 x = m) :
    ∀ s ∈ S, s < 2 ^ (m + 1) ∧ ∀ x < 2 ^ m, x ≤ s := by
  intro s hs
  have hl := hlog s hs
  by_cases h0 : s = 0
  · subst h0
    have hm : m = 0 := by
      rw [← hl]
      exact Nat.log2_zero
    subst hm
    exact ⟨by norm_num, fun x hx => by omega⟩
  · have h1 : 2 ^ s.log2 ≤ s := Nat.log2_self_le h0
    have h2 : s < 2 ^ (s.log2 + 1) := Nat.lt_log2_self
    rw [hl] at h1 h2
    exact ⟨h2, fun x hx => by omega⟩

/-- Double counting: some translate covers at least a `|S| / 2^(m+1)` fraction of `U`. -/
theorem erdos142_shell_step (m : ℕ) (S U : Finset ℕ)
    (hS : ∀ s ∈ S, s < 2 ^ (m + 1) ∧ ∀ x < 2 ^ m, x ≤ s) (hU : ∀ x ∈ U, x < 2 ^ m) :
    ∃ t, U.card * S.card ≤ 2 ^ (m + 1) * (U.filter (fun x => x + t ∈ S)).card := by
  classical
  have hfib : ∀ x ∈ U,
      ((range (2 ^ (m + 1))).filter (fun t => x + t ∈ S)).card = S.card := by
    intro x hx
    apply Finset.card_nbij' (fun t => x + t) (fun s => s - x)
    · intro t ht
      simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range] at ht ⊢
      exact ht.2
    · intro s hs
      simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range] at hs ⊢
      have h := hS s hs
      have hxs := h.2 x (hU x hx)
      refine ⟨by omega, ?_⟩
      rw [Nat.add_sub_cancel' hxs]
      exact hs
    · intro t _
      show x + t - x = t
      omega
    · intro s hs
      simp only [Finset.mem_coe] at hs
      have hxs := (hS s hs).2 x (hU x hx)
      show x + (s - x) = s
      omega
  have hsum : ∑ t ∈ range (2 ^ (m + 1)), (U.filter (fun x => x + t ∈ S)).card =
      U.card * S.card := by
    calc ∑ t ∈ range (2 ^ (m + 1)), (U.filter (fun x => x + t ∈ S)).card
        = ∑ t ∈ range (2 ^ (m + 1)), ∑ x ∈ U, (if x + t ∈ S then 1 else 0) := by
          refine Finset.sum_congr rfl (fun t _ => ?_)
          rw [Finset.card_filter]
      _ = ∑ x ∈ U, ∑ t ∈ range (2 ^ (m + 1)), (if x + t ∈ S then 1 else 0) :=
          Finset.sum_comm
      _ = ∑ x ∈ U, S.card := by
          refine Finset.sum_congr rfl (fun x hx => ?_)
          rw [← Finset.card_filter]
          exact hfib x hx
      _ = U.card * S.card := by rw [Finset.sum_const, smul_eq_mul]
  by_contra hne
  simp only [not_exists, not_le] at hne
  have hlt : ∑ t ∈ range (2 ^ (m + 1)), 2 ^ (m + 1) * (U.filter (fun x => x + t ∈ S)).card <
      ∑ t ∈ range (2 ^ (m + 1)), U.card * S.card :=
    Finset.sum_lt_sum_of_nonempty ⟨0, Finset.mem_range.mpr (by positivity)⟩
      (fun t _ => hne t)
  rw [← Finset.mul_sum, hsum, Finset.sum_const, Finset.card_range, smul_eq_mul] at hlt
  exact lt_irrefl _ hlt

/-- Greedy covering with the harmonic bound on the number of translates. -/
theorem erdos142_shell_cover (m : ℕ) (S : Finset ℕ)
    (hS : ∀ s ∈ S, s < 2 ^ (m + 1) ∧ ∀ x < 2 ^ m, x ≤ s) (hne : S.Nonempty) :
    ∀ n (U : Finset ℕ), U.card = n → (∀ x ∈ U, x < 2 ^ m) →
      ∃ L : Finset ℕ, (∀ x ∈ U, ∃ t ∈ L, x + t ∈ S) ∧
        (L.card : ℚ) * S.card ≤ (2 : ℚ) ^ (m + 1) * harmonic n := by
  classical
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro U hUn hU
  rcases Nat.eq_zero_or_pos n with hn0 | hnpos
  · subst hn0
    refine ⟨∅, ?_, by simp⟩
    intro x hx
    rw [Finset.card_eq_zero.mp hUn] at hx
    simp at hx
  · obtain ⟨t, ht⟩ := erdos142_shell_step m S U hS hU
    have hspos : 0 < S.card := Finset.card_pos.mpr hne
    have hcard : (U.filter (fun x => x + t ∈ S)).card +
        (U.filter (fun x => ¬ (x + t ∈ S))).card = n := by
      rw [← hUn, Finset.card_filter, Finset.card_filter, ← Finset.sum_add_distrib,
        Finset.card_eq_sum_ones]
      refine Finset.sum_congr rfl (fun x _ => ?_)
      by_cases h : x + t ∈ S <;> simp [h]
    have hcpos : 0 < (U.filter (fun x => x + t ∈ S)).card := by
      rcases Nat.eq_zero_or_pos (U.filter (fun x => x + t ∈ S)).card with h | h
      · rw [h, mul_zero, hUn] at ht
        have := Nat.mul_pos hnpos hspos
        omega
      · exact h
    obtain ⟨L', hL'cov, hL'card⟩ := ih (U.filter (fun x => ¬ (x + t ∈ S))).card (by omega)
      (U.filter (fun x => ¬ (x + t ∈ S))) rfl
      (fun x hx => hU x (Finset.mem_filter.mp hx).1)
    refine ⟨insert t L', ?_, ?_⟩
    · intro x hx
      by_cases hxt : x + t ∈ S
      · exact ⟨t, Finset.mem_insert_self _ _, hxt⟩
      · obtain ⟨t', ht', hxt'⟩ := hL'cov x (Finset.mem_filter.mpr ⟨hx, hxt⟩)
        exact ⟨t', Finset.mem_insert_of_mem ht', hxt'⟩
    · set c := (U.filter (fun x => x + t ∈ S)).card with hc
      set k := (U.filter (fun x => ¬ (x + t ∈ S))).card with hk
      have hins : ((insert t L').card : ℚ) ≤ L'.card + 1 := by
        exact_mod_cast Finset.card_insert_le t L'
      have hharm := erdos142_shell_harm_lower k c
      have hden : (k : ℚ) + c = n := by
        have : k + c = n := by omega
        exact_mod_cast this
      rw [show k + c = n by omega, hden] at hharm
      have ht' : n * S.card ≤ 2 ^ (m + 1) * c := by
        rw [← hUn]
        exact ht
      have hct : (n : ℚ) * S.card ≤ (2 : ℚ) ^ (m + 1) * c := by exact_mod_cast ht'
      have hnq : (0 : ℚ) < n := by exact_mod_cast hnpos
      have hs_le : (S.card : ℚ) ≤ (2 : ℚ) ^ (m + 1) * ((c : ℚ) / n) := by
        rw [← mul_div_assoc, le_div_iff₀ hnq]
        linarith
      have hT : (0 : ℚ) ≤ (2 : ℚ) ^ (m + 1) := by positivity
      have h3 := mul_le_mul_of_nonneg_left hharm hT
      have hS0 : (0 : ℚ) ≤ S.card := by positivity
      calc ((insert t L').card : ℚ) * S.card ≤ ((L'.card : ℚ) + 1) * S.card :=
            mul_le_mul_of_nonneg_right hins hS0
        _ = (L'.card : ℚ) * S.card + S.card := by ring
        _ ≤ (2 : ℚ) ^ (m + 1) * harmonic k +
              (2 : ℚ) ^ (m + 1) * (harmonic n - harmonic k) := by
            linarith [hL'card, hs_le, h3]
        _ = (2 : ℚ) ^ (m + 1) * harmonic n := by ring

theorem OMA.solution :
    OMA.R_Erdos142_erdos_142_variants_lower_R10_H1_R2_H1_R2_H1_R2.H2 := by
  classical
  refine ⟨2, by norm_num, ?_⟩
  intro m S hne hlog
  have hS := erdos142_shell_bounds m S hlog
  obtain ⟨L, hcov, hcard⟩ := erdos142_shell_cover m S hS hne (2 ^ m) (Finset.range (2 ^ m))
    (Finset.card_range _) (fun x hx => Finset.mem_range.mp hx)
  have hch : ∀ x, x < 2 ^ m → ∃ t, t ∈ L ∧ x + t ∈ S := fun x hx =>
    hcov x (Finset.mem_range.mpr hx)
  choose! tf htL htS using hch
  refine ⟨L.card, fun x => if hx : x < 2 ^ m then ((L.equivFin ⟨tf x, htL x hx⟩ : Fin L.card) : ℕ)
    else 0, fun x => x + tf x, ?_, ?_, ?_⟩
  · have hq : (L.card : ℚ) * S.card ≤ (2 : ℚ) ^ (m + 1) * ((m : ℚ) + 1) :=
      hcard.trans (mul_le_mul_of_nonneg_left (erdos142_shell_harm_pow m) (by positivity))
    have hn : L.card * S.card ≤ 2 ^ (m + 1) * (m + 1) := by exact_mod_cast hq
    have hr : (L.card : ℝ) * S.card ≤ (2 : ℝ) ^ (m + 1) * ((m : ℝ) + 1) := by
      exact_mod_cast hn
    have e : (2 : ℝ) ^ (m + 1) * ((m : ℝ) + 1) = 2 * ((m : ℝ) + 1) * 2 ^ m := by ring
    linarith
  · intro x hx
    dsimp only
    rw [dif_pos hx]
    exact ⟨(L.equivFin ⟨tf x, htL x hx⟩).isLt, htS x hx⟩
  · intro x hx y hy hcol
    dsimp only at hcol ⊢
    rw [dif_pos hx, dif_pos hy] at hcol
    have h1 := L.equivFin.injective (Fin.ext hcol)
    have h2 : tf x = tf y := congrArg Subtype.val h1
    omega
