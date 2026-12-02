import OMAReductions.R_Erdos1052_erdos_1052_R2_H2_R8_H2_R2_H1_R2

/-!
# Proof of `Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H3`

Proves by induction on `K` that products `∏ p ∈ P, (p + 1) / p` of at most `K` positive factors
cannot approach any rational target `x` arbitrarily closely from below: there exists `δ > 0`
separating all products `< x` from `x`. Applying this to `x = D / C` forces
`(D / C) / (2 ^ a + 1) ≥ δ`, bounding `a` and proving finiteness.
-/

private lemma one_add_pow_le_three_pow (n : ℕ) {t : ℚ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    (1 + t) ^ n ≤ 1 + (3 : ℚ) ^ n * t := by
  induction n with
  | zero =>
    simp [ht0]
  | succ n ih =>
    have h3 : (1 : ℚ) ≤ (3 : ℚ) ^ n := one_le_pow₀ (by norm_num : (1 : ℚ) ≤ 3)
    have ht2 : t ^ 2 ≤ t := by nlinarith
    have hstep : (1 + t) ^ (n + 1) = (1 + t) ^ n * (1 + t) := pow_succ (1 + t) n
    rw [hstep]
    have hmul : (1 + t) ^ n * (1 + t) ≤ (1 + (3 : ℚ) ^ n * t) * (1 + t) :=
      mul_le_mul_of_nonneg_right ih (by linarith)
    have hpow : (3 : ℚ) ^ (n + 1) = 3 * (3 : ℚ) ^ n := by ring
    rw [hpow]
    nlinarith

private lemma prod_unit_ge_one (P : Finset ℕ) (hP : ∀ p ∈ P, 0 < p) :
    (1 : ℚ) ≤ ∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ)) := by
  refine Finset.one_le_prod fun p hp => ?_
  have hpos : (0 : ℚ) < (p : ℚ) := by exact_mod_cast hP p hp
  rw [one_le_div hpos]
  linarith

private lemma prod_unit_gap :
    ∀ (K : ℕ) (x : ℚ), ∃ δ : ℚ, 0 < δ ∧
      ∀ (P : Finset ℕ), (∀ p ∈ P, 0 < p) → P.card ≤ K →
        (∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ))) < x →
        (∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ))) ≤ x - δ := by
  intro K
  induction K with
  | zero =>
    intro x
    refine ⟨if 1 < x then x - 1 else 1, by split_ifs <;> linarith, ?_⟩
    intro P _ hcard hlt
    have hPe : P = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hcard)
    subst hPe
    simp only [Finset.prod_empty] at hlt ⊢
    rw [if_pos hlt]
    linarith
  | succ K ih =>
    intro x
    by_cases hx1 : x ≤ 1
    · refine ⟨1, by norm_num, ?_⟩
      intro P hP _ hlt
      have hge := prod_unit_ge_one P hP
      linarith
    push Not at hx1
    choose d hd using fun m : ℕ => ih (x / (((m : ℚ) + 1) / (m : ℚ)))
    obtain ⟨M₀, hM₀⟩ := exists_nat_ge (2 * (3 : ℚ) ^ (K + 1) / (x - 1))
    let M : ℕ := max 1 M₀
    have hM1 : 1 ≤ M := le_max_left 1 M₀
    have hMge : 2 * (3 : ℚ) ^ (K + 1) / (x - 1) ≤ (M : ℚ) :=
      hM₀.trans (by exact_mod_cast le_max_right 1 M₀)
    let g : ℕ → ℚ := fun m => d m * (((m : ℚ) + 1) / (m : ℚ))
    let S : Finset ℚ := insert ((x - 1) / 2) ((Finset.Ico 1 M).image g)
    have hSne : S.Nonempty := Finset.insert_nonempty _ _
    let δ : ℚ := S.inf' hSne id
    have hδ_pos : 0 < δ := by
      refine (Finset.lt_inf'_iff hSne).mpr fun y hy => ?_
      rcases Finset.mem_insert.mp hy with rfl | hy'
      · dsimp only [id]; linarith
      · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp hy'
        have hmpos : (0 : ℚ) < (m : ℚ) := by exact_mod_cast (Finset.mem_Ico.mp hm).1
        exact mul_pos (hd m).1 (div_pos (by linarith) hmpos)
    have hδ_half : δ ≤ (x - 1) / 2 :=
      Finset.inf'_le id (Finset.mem_insert_self _ _)
    have hδ_g : ∀ m ∈ Finset.Ico 1 M, δ ≤ g m := fun m hm =>
      Finset.inf'_le id (Finset.mem_insert_of_mem (Finset.mem_image_of_mem g hm))
    refine ⟨δ, hδ_pos, ?_⟩
    intro P hP hcard hlt
    by_cases hPe : P = ∅
    · subst hPe
      simp only [Finset.prod_empty]
      linarith
    have hPne : P.Nonempty := Finset.nonempty_iff_ne_empty.mpr hPe
    let m : ℕ := P.min' hPne
    have hmP : m ∈ P := Finset.min'_mem P hPne
    have hmpos_nat : 0 < m := hP m hmP
    have hmpos : (0 : ℚ) < (m : ℚ) := by exact_mod_cast hmpos_nat
    have hm_le : ∀ p ∈ P, m ≤ p := fun p hp => Finset.min'_le P p hp
    by_cases hmM : M ≤ m
    · have hm_ge_rat : 2 * (3 : ℚ) ^ (K + 1) / (x - 1) ≤ (m : ℚ) :=
        hMge.trans (by exact_mod_cast hmM)
      have hfactor_le : ∀ p ∈ P, (((p : ℚ) + 1) / (p : ℚ)) ≤ (((m : ℚ) + 1) / (m : ℚ)) := by
        intro p hp
        have hppos : (0 : ℚ) < (p : ℚ) := by exact_mod_cast hP p hp
        have hmp : (m : ℚ) ≤ (p : ℚ) := by exact_mod_cast hm_le p hp
        rw [div_le_div_iff₀ hppos hmpos]
        nlinarith
      have hprod_le1 :
          (∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ))) ≤ (((m : ℚ) + 1) / (m : ℚ)) ^ P.card := by
        calc
          ∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ))
              ≤ ∏ _p ∈ P, (((m : ℚ) + 1) / (m : ℚ)) := by
                refine Finset.prod_le_prod (fun p hp => ?_) hfactor_le
                have hppos : (0 : ℚ) < (p : ℚ) := by exact_mod_cast hP p hp
                exact div_nonneg (by linarith) hppos.le
          _ = (((m : ℚ) + 1) / (m : ℚ)) ^ P.card := by rw [Finset.prod_const]
      have hm1 : (1 : ℚ) ≤ ((m : ℚ) + 1) / (m : ℚ) := by
        rw [one_le_div hmpos]
        linarith
      have hprod_le2 :
          (((m : ℚ) + 1) / (m : ℚ)) ^ P.card ≤ (((m : ℚ) + 1) / (m : ℚ)) ^ (K + 1) :=
        pow_le_pow_right₀ hm1 hcard
      have hrew : (((m : ℚ) + 1) / (m : ℚ)) = 1 + 1 / (m : ℚ) := by
        field_simp
      have h1m_le1 : 1 / (m : ℚ) ≤ 1 := by
        rw [div_le_one hmpos]
        exact_mod_cast hmpos_nat
      have hpow_bound :
          (((m : ℚ) + 1) / (m : ℚ)) ^ (K + 1) ≤ 1 + (3 : ℚ) ^ (K + 1) * (1 / (m : ℚ)) := by
        rw [hrew]
        exact one_add_pow_le_three_pow (K + 1) (by positivity) h1m_le1
      have htail : (3 : ℚ) ^ (K + 1) * (1 / (m : ℚ)) ≤ (x - 1) / 2 := by
        have hxpos : (0 : ℚ) < x - 1 := by linarith
        have h1 : 2 * (3 : ℚ) ^ (K + 1) ≤ (m : ℚ) * (x - 1) :=
          (div_le_iff₀ hxpos).mp hm_ge_rat
        rw [mul_one_div, div_le_div_iff₀ hmpos (by norm_num : (0 : ℚ) < 2)]
        linarith
      linarith
    · push Not at hmM
      have hmIco : m ∈ Finset.Ico 1 M := Finset.mem_Ico.mpr ⟨hmpos_nat, hmM⟩
      have hδ_le_gm : δ ≤ g m := hδ_g m hmIco
      let Q : Finset ℕ := P.erase m
      have hQpos : ∀ p ∈ Q, 0 < p := fun p hp => hP p (Finset.mem_of_mem_erase hp)
      have hQcard : Q.card ≤ K := by
        have hc : Q.card = P.card - 1 := Finset.card_erase_of_mem hmP
        omega
      have hsplit :
          (((m : ℚ) + 1) / (m : ℚ)) * (∏ p ∈ Q, (((p : ℚ) + 1) / (p : ℚ))) =
            ∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ)) :=
        Finset.mul_prod_erase P (fun p => (((p : ℚ) + 1) / (p : ℚ))) hmP
      have hfac_pos : (0 : ℚ) < ((m : ℚ) + 1) / (m : ℚ) := div_pos (by linarith) hmpos
      have hQlt :
          (∏ p ∈ Q, (((p : ℚ) + 1) / (p : ℚ))) < x / (((m : ℚ) + 1) / (m : ℚ)) := by
        rw [lt_div_iff₀ hfac_pos, mul_comm, hsplit]
        exact hlt
      have hQle := (hd m).2 Q hQpos hQcard hQlt
      have hP_le :
          (∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ))) ≤
            (((m : ℚ) + 1) / (m : ℚ)) * (x / (((m : ℚ) + 1) / (m : ℚ)) - d m) := by
        rw [← hsplit]
        exact mul_le_mul_of_nonneg_left hQle hfac_pos.le
      have hsimp :
          (((m : ℚ) + 1) / (m : ℚ)) * (x / (((m : ℚ) + 1) / (m : ℚ)) - d m) = x - g m := by
        dsimp [g]
        field_simp [hfac_pos.ne']
      linarith

theorem OMA.solution :
    OMA.R_Erdos1052_erdos_1052_R2_H2_R8_H2_R2_H1_R2.H3 := by
  intro C D B hC hD
  obtain ⟨δ, hδ_pos, hgap⟩ := prod_unit_gap B ((D : ℚ) / (C : ℚ))
  have hCpos : (0 : ℚ) < (C : ℚ) := by exact_mod_cast hC
  have hDpos : (0 : ℚ) < (D : ℚ) := by exact_mod_cast hD
  obtain ⟨N, hN⟩ := exists_nat_ge ((D : ℚ) / ((C : ℚ) * δ))
  refine (Set.finite_Iio N).subset ?_
  intro a ha
  obtain ⟨P, hPpos, hPcard, heq⟩ := ha
  have hq :
      (C : ℚ) * ((2 : ℚ) ^ a + 1) * (∏ p ∈ P, ((p : ℚ) + 1)) =
        (2 : ℚ) ^ a * (D : ℚ) * (∏ p ∈ P, (p : ℚ)) := by
    have h0 := congrArg (fun n : ℕ => (n : ℚ)) heq
    push_cast at h0
    exact h0
  have hden_pos : (0 : ℚ) < ∏ p ∈ P, (p : ℚ) :=
    Finset.prod_pos fun p hp => by exact_mod_cast hPpos p hp
  have h2a_pos : (0 : ℚ) < (2 : ℚ) ^ a := by positivity
  have hprod_eq :
      (∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ))) =
        ((D : ℚ) / (C : ℚ)) * ((2 : ℚ) ^ a / ((2 : ℚ) ^ a + 1)) := by
    rw [Finset.prod_div_distrib]
    have hne1 : (∏ p ∈ P, (p : ℚ)) ≠ 0 := hden_pos.ne'
    have hne2 : (C : ℚ) ≠ 0 := hCpos.ne'
    have hne3 : (2 : ℚ) ^ a + 1 ≠ 0 := by positivity
    field_simp [hne1, hne2, hne3]
    linarith
  have hlt_x : (∏ p ∈ P, (((p : ℚ) + 1) / (p : ℚ))) < (D : ℚ) / (C : ℚ) := by
    rw [hprod_eq]
    have hfrac : (2 : ℚ) ^ a / ((2 : ℚ) ^ a + 1) < 1 := by
      rw [div_lt_one (by positivity)]
      linarith
    have hDC : (0 : ℚ) < (D : ℚ) / (C : ℚ) := div_pos hDpos hCpos
    nlinarith
  have hle_gap := hgap P hPpos hPcard hlt_x
  rw [hprod_eq] at hle_gap
  have hdiff :
      (D : ℚ) / (C : ℚ) - ((D : ℚ) / (C : ℚ)) * ((2 : ℚ) ^ a / ((2 : ℚ) ^ a + 1)) =
        (D : ℚ) / ((C : ℚ) * ((2 : ℚ) ^ a + 1)) := by
    have hne2 : (C : ℚ) ≠ 0 := hCpos.ne'
    have hne3 : (2 : ℚ) ^ a + 1 ≠ 0 := by positivity
    field_simp [hne2, hne3]
    ring
  have hδ_le : δ ≤ (D : ℚ) / ((C : ℚ) * ((2 : ℚ) ^ a + 1)) := by linarith
  have hbound : (2 : ℚ) ^ a + 1 ≤ (D : ℚ) / ((C : ℚ) * δ) := by
    have hmul : δ * ((C : ℚ) * ((2 : ℚ) ^ a + 1)) ≤ (D : ℚ) :=
      (le_div_iff₀ (by positivity)).mp hδ_le
    rw [le_div_iff₀ (mul_pos hCpos hδ_pos)]
    linarith
  have ha_lt_pow : (a : ℚ) < (2 : ℚ) ^ a := by exact_mod_cast Nat.lt_two_pow_self
  have ha_lt_N : (a : ℚ) < (N : ℚ) := by linarith
  exact_mod_cast ha_lt_N
