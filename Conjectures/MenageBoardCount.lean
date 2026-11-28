module

public import Conjectures.MenagePermutations

/-! # The exact two-path formula for a fixed image -/

@[expose] public section
namespace Conjectures.Menage
open Finset Conjectures.Rook Conjectures.Rook.Path
noncomputable section

theorem hits_iff {p q : ℕ} (hp : 0<p) (hq : 0<q) (hN : 0<p+q)
    (i j : Fin (p+q)) : forbidden p (p+q) i.val j.val ↔
      ∃ e∈edges (2*p) (2*q), rowAt p q hN e=i ∧ colAt p q hN e=j := by
  rw [occurs hp hq i.isLt j.isLt]
  apply exists_congr
  intro e
  constructor
  · rintro ⟨he,hr,hc⟩
    have h := coordinates (le_refl (2*p)) (le_refl (2*q)) hN e he
    exact ⟨he,Fin.ext (h.1.trans hr),Fin.ext (h.2.trans hc)⟩
  · rintro ⟨he,rfl,rfl⟩
    have h := coordinates (le_refl (2*p)) (le_refl (2*q)) hN e he
    exact ⟨he,h.1.symm,h.2.symm⟩

theorem avoided_iff {p q : ℕ} (hp : 0<p) (hq : 0<q) (hN : 0<p+q)
    (π : Equiv.Perm (Fin (p+q))) :
    π∈avoiding (edges (2*p) (2*q)) (rowAt p q hN) (colAt p q hN) ↔ isMenage (extend p q π) := by
  rw [extend_iff hp hq]
  simp only [avoiding,mem_filter,mem_univ,true_and]
  constructor
  · intro h i hi
    obtain ⟨e,he,hr,hc⟩ := (hits_iff hp hq hN i (π i)).mp hi
    exact h e he ((congrArg π hr).trans hc.symm)
  · intro h e he hc
    exact h _ ((hits_iff hp hq hN _ _).mpr ⟨e,he,rfl,hc.symm⟩)

def reducedEquiv {p q : ℕ} (hp : 0<p) (hq : 0<q) (hN : 0<p+q) :
    ↥(avoiding (edges (2*p) (2*q)) (rowAt p q hN) (colAt p q hN)) ≃ fiber (p+q) (p+1) := by
  let φ (π : ↥(avoiding (edges (2*p) (2*q)) (rowAt p q hN) (colAt p q hN))) :
      fiber (p+q) (p+1) := ⟨extend p q π.1,extend_zero hq _,(avoided_iff hp hq hN π.1).mp π.2⟩
  apply Equiv.ofBijective φ
  constructor
  · intro π τ h
    exact Subtype.ext (lift_injective _ _ (congrArg Subtype.val h))
  · intro τ
    have hfix : τ.1 (rows (p+q) none)=cols p q none := by
      apply Fin.ext
      exact τ.2.1.trans (cols_none p q hq).symm
    obtain ⟨π,hπ⟩ := lift_surjective _ _ _ hfix
    change extend p q π=τ.1 at hπ
    have hm : isMenage (extend p q π) := by rw [hπ]; exact τ.2.2
    exact ⟨⟨π,(avoided_iff hp hq hN _).mpr hm⟩,Subtype.ext hπ⟩

theorem fiber_eval (p q : ℕ) (hp : 0<p) (hq : 0<q) :
    (Nat.card (fiber (p+q) (p+1)):ℤ)=pair (2*p) (2*q) (signedFact (p+q)) := by
  have hN : 0<p+q := by omega
  rw [← Nat.card_congr (reducedEquiv hp hq hN),Nat.card_eq_fintype_card,Fintype.card_coe]
  simpa using board_eval (2*p) (2*q) (rowAt p q hN) (colAt p q hN)
    (faithful le_rfl le_rfl hN) (neighbors le_rfl le_rfl hN)

theorem odd_path_nonneg (d : ℕ) :
    0≤eval (2*d+1) (signedFact (d+1)) := by
  let p := d+1
  have hN : 0<p+0 := by dsimp [p]; omega
  have ha : 2*d+1≤2*p := by dsimp [p]; omega
  have h := board_eval (2*d+1) 0 (rowAt p 0 hN) (colAt p 0 hN)
    (faithful ha (show 0≤2*0 by decide) hN) (neighbors ha (show 0≤2*0 by decide) hN)
  rw [pair_swap,pair_zero,Fintype.card_fin] at h
  exact h ▸ Int.natCast_nonneg _

end
end Conjectures.Menage
