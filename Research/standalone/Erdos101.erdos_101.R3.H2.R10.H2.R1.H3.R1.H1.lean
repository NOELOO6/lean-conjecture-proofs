import OMAReductions.R_Erdos101_erdos_101_R3_H2_R10_H2_R1_H3_R1

/-!
# Rainbow 4-coloring averaging lemma for `Erdos101.erdos_101.R3.H2.R10.H2.R1.H3.R1.H1`

Proves that any finite family of 4-element sets admits a 4-coloring making at least `1/16`
of the sets rainbow, by finite double counting over all 4-colorings of the union (`24 / 256 ≥ 1 / 16`).
-/

open scoped Classical Finset

namespace OMA.P_Erdos101_R3_H2_R10_H2_R1_H3_R1_H1

private noncomputable def splitEquiv {P : Type} (U R : Finset P) (hsub : R ⊆ U) :
    (↥U → Fin 4) ≃ (↥R → Fin 4) × ({u : ↥U // u.1 ∉ R} → Fin 4) where
  toFun c := (fun x => c ⟨x.1, hsub x.2⟩, fun y => c y.1)
  invFun p u := if h : u.1 ∈ R then p.1 ⟨u.1, h⟩ else p.2 ⟨u, h⟩
  left_inv c := by
    funext u
    by_cases h : u.1 ∈ R
    · simp [h]
    · simp [h]
  right_inv p := by
    rcases p with ⟨f, g⟩
    apply Prod.ext
    · funext x
      simp [x.2]
    · funext y
      simp [y.2]

private lemma card_rainbow_row {P : Type} [DecidableEq P] (U R : Finset P)
    (hsub : R ⊆ U) (hcard : R.card = 4) :
    Fintype.card (↥U → Fin 4) ≤
      16 * (Finset.univ.filter (fun c : ↥U → Fin 4 =>
        ∀ i : Fin 4, (R.filter (fun p => (if h : p ∈ U then c ⟨p, h⟩ else 0) = i)).card = 1)).card := by
  let φ := splitEquiv U R hsub
  let K := Fintype.card ({u : ↥U // u.1 ∉ R} → Fin 4)
  have hRcard : Fintype.card ↥R = Fintype.card (Fin 4) := by
    rw [Fintype.card_coe, hcard, Fintype.card_fin]
  have htotal : Fintype.card (↥U → Fin 4) = 256 * K := by
    rw [Fintype.card_congr φ, Fintype.card_prod, Fintype.card_fun, hRcard, Fintype.card_fin]
    change 4 ^ 4 * K = 256 * K
    rfl
  let Bij : Finset (↥R → Fin 4) := Finset.univ.filter Function.Bijective
  have hBij : 24 ≤ Bij.card := by
    let ψ : ↥R ≃ Fin 4 := Fintype.equivOfCardEq hRcard
    let emb : Equiv.Perm (Fin 4) → (↥R → Fin 4) := fun σ => fun x => σ (ψ x)
    have hinj : Function.Injective emb := by
      intro σ₁ σ₂ h
      refine Equiv.ext fun a => ?_
      have ha := congr_fun h (ψ.symm a)
      simpa [emb] using ha
    have hmem : ∀ σ ∈ (Finset.univ : Finset (Equiv.Perm (Fin 4))), emb σ ∈ Bij := by
      intro σ _
      simp only [Bij, Finset.mem_filter, Finset.mem_univ, true_and]
      exact σ.bijective.comp ψ.bijective
    have hle : (Finset.univ : Finset (Equiv.Perm (Fin 4))).card ≤ Bij.card :=
      Finset.card_le_card_of_injOn emb hmem (fun a _ b _ hab => hinj hab)
    rw [Finset.card_univ, Fintype.card_perm, Fintype.card_fin] at hle
    exact le_trans (by decide : 24 ≤ Nat.factorial 4) hle
  let Good : Finset (↥U → Fin 4) := Finset.univ.filter (fun c : ↥U → Fin 4 =>
    ∀ i : Fin 4, (R.filter (fun p => (if h : p ∈ U then c ⟨p, h⟩ else 0) = i)).card = 1)
  let S : Finset ((↥R → Fin 4) × ({u : ↥U // u.1 ∉ R} → Fin 4)) := Bij ×ˢ Finset.univ
  have hmap : ∀ p ∈ S, φ.symm p ∈ Good := by
    intro p hp
    rcases p with ⟨f, g⟩
    have hf : Function.Bijective f := (Finset.mem_filter.mp (Finset.mem_product.mp hp).1).2
    simp only [Good, Finset.mem_filter, Finset.mem_univ, true_and]
    intro i
    obtain ⟨x, hx, huniq⟩ := hf.existsUnique i
    have hfilt : R.filter (fun q => (if h : q ∈ U then φ.symm (f, g) ⟨q, h⟩ else 0) = i) = {x.1} := by
      ext q
      simp only [Finset.mem_filter, Finset.mem_singleton]
      constructor
      · rintro ⟨hqR, hqi⟩
        have hqU : q ∈ U := hsub hqR
        have hval : φ.symm (f, g) ⟨q, hqU⟩ = f ⟨q, hqR⟩ := by
          simp [φ, splitEquiv, hqR]
        simp only [hqU, ↓reduceDIte, hval] at hqi
        have hqx : (⟨q, hqR⟩ : ↥R) = x := huniq ⟨q, hqR⟩ hqi
        exact congrArg Subtype.val hqx
      · rintro rfl
        have hxU : x.1 ∈ U := hsub x.2
        have hval : φ.symm (f, g) ⟨x.1, hxU⟩ = f x := by
          simp [φ, splitEquiv, x.2]
        refine ⟨x.2, ?_⟩
        simp [hxU, hval, hx]
    rw [hfilt, Finset.card_singleton]
  have hcount : S.card ≤ Good.card :=
    Finset.card_le_card_of_injOn φ.symm hmap (fun a _ b _ hab => φ.symm.injective hab)
  have hScard : 24 * K ≤ S.card := by
    rw [Finset.card_product, Finset.card_univ]
    exact Nat.mul_le_mul_right K hBij
  have h24 : 24 * K ≤ Good.card := le_trans hScard hcount
  have hGoodEq : Good.card = (Finset.univ.filter (fun c : ↥U → Fin 4 =>
      ∀ i : Fin 4, (R.filter (fun p => (if h : p ∈ U then c ⟨p, h⟩ else 0) = i)).card = 1)).card := by
    congr 1
  rw [htotal, ← hGoodEq]
  omega

end OMA.P_Erdos101_R3_H2_R10_H2_R1_H3_R1_H1

theorem OMA.solution : OMA.R_Erdos101_erdos_101_R3_H2_R10_H2_R1_H3_R1.H1 := by
  classical
  intro P E _ F row hrow
  let U : Finset P := F.biUnion row
  let extend : (↥U → Fin 4) → P → Fin 4 := fun c p => if h : p ∈ U then c ⟨p, h⟩ else 0
  let good : (↥U → Fin 4) → E → Prop :=
    fun c e => ∀ i : Fin 4, ((row e).filter (fun p => extend c p = i)).card = 1
  let G : (↥U → Fin 4) → Finset E := fun c => F.filter (good c)
  suffices h : ∃ c : ↥U → Fin 4, F.card ≤ 16 * (G c).card by
    obtain ⟨c, hc⟩ := h
    refine ⟨extend c, G c, Finset.filter_subset _ F, hc, ?_⟩
    intro e he
    exact (Finset.mem_filter.mp he).2
  by_contra hnone
  push Not at hnone
  have hlt : ∑ c : ↥U → Fin 4, 16 * (G c).card < ∑ _c : ↥U → Fin 4, F.card := by
    apply Finset.sum_lt_sum_of_nonempty (Finset.univ_nonempty (α := ↥U → Fin 4))
    intro c _
    exact hnone c
  have hrhs : ∑ _c : ↥U → Fin 4, F.card = F.card * Fintype.card (↥U → Fin 4) := by
    simp [Finset.sum_const, Finset.card_univ, mul_comm]
  have hlhs : ∑ c : ↥U → Fin 4, 16 * (G c).card =
      ∑ e ∈ F, 16 * (Finset.univ.filter (fun c : ↥U → Fin 4 => good c e)).card := by
    rw [← Finset.mul_sum, ← Finset.mul_sum]
    congr 1
    simp only [G, Finset.card_filter]
    exact Finset.sum_comm
  have hge : F.card * Fintype.card (↥U → Fin 4) ≤
      ∑ e ∈ F, 16 * (Finset.univ.filter (fun c : ↥U → Fin 4 => good c e)).card := by
    calc
      F.card * Fintype.card (↥U → Fin 4)
          = ∑ _e ∈ F, Fintype.card (↥U → Fin 4) := by simp [Finset.sum_const]
      _ ≤ ∑ e ∈ F, 16 * (Finset.univ.filter (fun c : ↥U → Fin 4 => good c e)).card := by
        apply Finset.sum_le_sum
        intro e he
        exact OMA.P_Erdos101_R3_H2_R10_H2_R1_H3_R1_H1.card_rainbow_row U (row e)
          (Finset.subset_biUnion_of_mem row he) (hrow e he)
  omega
