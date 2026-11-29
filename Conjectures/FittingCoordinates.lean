module

public import Conjectures.BinaryFitting
public import Mathlib.Algebra.Algebra.Equiv

/-! # Choosing bases in the two stable subspaces -/
@[expose] public section
namespace Conjectures.BinaryNullity
open Module LinearMap
noncomputable section

abbrev Chart (k l : ℕ) := (V k × V l) ≃ₗ[F] V (k+l)
abbrev Bases (k l : ℕ) (f : End (k+l)) :=
  (V k ≃ₗ[F] stableKer f) × (V l ≃ₗ[F] stableIm f)

def chart {k l : ℕ} {f : End (k+l)} (b : Bases k l f) : Chart k l :=
  (b.1.prodCongr b.2).trans ((stableKer f).prodEquivOfIsCompl _ (stable_compl f))

theorem chart_apply {k l : ℕ} {f : End (k+l)} (b : Bases k l f) (x : V k) (y : V l) :
    chart b (x,y)=(b.1 x:V (k+l))+(b.2 y:V (k+l)) := rfl

def nilCoordinates {k l : ℕ} {f : End (k+l)} (b : Bases k l f) : Nil k :=
  ⟨b.1.symm.conjAlgEquiv F (onKer f), by
    obtain ⟨m,hm⟩ := onKer_nil f
    exact ⟨m,by rw [← map_pow,hm,map_zero]⟩⟩

def unitCoordinates {k l : ℕ} {f : End (k+l)} (b : Bases k l f) : Auto l :=
  (b.2.trans (imAuto f)).trans b.2.symm

theorem chart_action {k l : ℕ} {f : End (k+l)} (b : Bases k l f) (x : V k) (y : V l) :
    f (chart b (x,y))=chart b ((nilCoordinates b).val x,unitCoordinates b y) := by
  rw [chart_apply,map_add,chart_apply]
  congr 1
  · change f (b.1 x)=(b.1 (b.1.symm ((onKer f) (b.1 x))) : V (k+l))
    rw [b.1.apply_symm_apply]
    rfl
  · change f (b.2 y)=(b.2 (b.2.symm (imAuto f (b.2 y))) : V (k+l))
    rw [b.2.apply_symm_apply]
    rfl

def realize {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) : End (k+l) :=
  e.conj ((a.val).prodMap b.toLinearMap)

theorem realize_apply {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) (x : V k) (y : V l) :
    realize e a b (e (x,y))=e (a.val x,b y) := by
  simp [realize,LinearEquiv.conj_apply_apply]

theorem realize_pow {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) (m : ℕ) (x : V k) (y : V l) :
    (realize e a b ^ m) (e (x,y))=e ((a.val^m) x,(b^m) y) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [pow_succ',Module.End.mul_apply,ih,realize_apply,pow_succ',pow_succ']
    rfl

theorem reconstruct {k l : ℕ} {f : End (k+l)} (b : Bases k l f) :
    realize (chart b) (nilCoordinates b) (unitCoordinates b)=f := by
  apply LinearMap.ext
  intro z
  obtain ⟨⟨x,y⟩,rfl⟩ := (chart b).surjective z
  exact (realize_apply _ _ _ x y).trans (chart_action b x y).symm

private theorem stable_power {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) (x : V k) (y : V l) :
    (realize e a b^(k+l)) (e (x,y))=e (0,(b^(k+l)) y) := by
  rw [realize_pow,nil_at_dimension a (Nat.le_add_right k l),LinearMap.zero_apply]

theorem kernel_coordinates {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) (x : V k) (y : V l) :
    e (x,y) ∈ stableKer (realize e a b) ↔ y=0 := by
  change (realize e a b^(k+l)) (e (x,y))=0 ↔ _
  rw [stable_power]
  simp

theorem image_coordinates {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) (x : V k) (y : V l) :
    e (x,y) ∈ stableIm (realize e a b) ↔ x=0 := by
  constructor
  · rintro ⟨z,h⟩
    obtain ⟨⟨u,v⟩,rfl⟩ := e.surjective z
    rw [stable_power] at h
    exact (congrArg Prod.fst (e.injective h)).symm
  · rintro rfl
    exact ⟨e (0,(b^(k+l)).symm y),by rw [stable_power,LinearEquiv.apply_symm_apply]⟩

end
end Conjectures.BinaryNullity
