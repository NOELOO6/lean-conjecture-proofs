module

public import Conjectures.FittingCoordinates

/-! # A bijection for counting endomorphisms with a fixed stable nullity -/
@[expose] public section
namespace Conjectures.BinaryNullity
open Module LinearMap
noncomputable section

def kernelBasis {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) :
    V k ≃ₗ[F] stableKer (realize e a b) :=
  let g := (e.toLinearMap.comp (LinearMap.inl F (V k) (V l))).codRestrict
    (stableKer (realize e a b)) (fun x => (kernel_coordinates _ _ _ x 0).mpr rfl)
  LinearEquiv.ofBijective g ⟨by
    intro x y h
    exact congrArg Prod.fst (e.injective (congrArg Subtype.val h)),by
    rintro ⟨z,hz⟩
    obtain ⟨⟨x,y⟩,rfl⟩ := e.surjective z
    obtain rfl := (kernel_coordinates _ _ _ _ _).mp hz
    exact ⟨x,Subtype.ext rfl⟩⟩

def imageBasis {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) :
    V l ≃ₗ[F] stableIm (realize e a b) :=
  let g := (e.toLinearMap.comp (LinearMap.inr F (V k) (V l))).codRestrict
    (stableIm (realize e a b)) (fun y => (image_coordinates _ _ _ 0 y).mpr rfl)
  LinearEquiv.ofBijective g ⟨by
    intro x y h
    exact congrArg Prod.snd (e.injective (congrArg Subtype.val h)),by
    rintro ⟨z,hz⟩
    obtain ⟨⟨x,y⟩,rfl⟩ := e.surjective z
    obtain rfl := (image_coordinates _ _ _ _ _).mp hz
    exact ⟨y,Subtype.ext rfl⟩⟩

def recover {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) : Bases k l (realize e a b) :=
  (kernelBasis e a b,imageBasis e a b)

theorem chart_recover {k l : ℕ} (e : Chart k l) (a : Nil k) (b : Auto l) :
    chart (recover e a b)=e := by
  apply LinearEquiv.ext
  intro z
  obtain ⟨x,y⟩ := z
  change e (x,0)+e (0,y)=e (x,y)
  rw [← map_add]
  simp

theorem chart_injective {k l : ℕ} (f : End (k+l)) : Function.Injective (chart (f:=f) (k:=k) (l:=l)) := by
  intro c d h
  apply Prod.ext
  · apply LinearEquiv.ext
    intro x
    apply Subtype.ext
    have e := congrArg (fun e : Chart k l => e (x,0)) h
    simpa [chart_apply] using e
  · apply LinearEquiv.ext
    intro y
    apply Subtype.ext
    have e := congrArg (fun e : Chart k l => e (0,y)) h
    simpa [chart_apply] using e

theorem realize_unique {k l : ℕ} (e : Chart k l) {a a' : Nil k} {b b' : Auto l}
    (h : realize e a b=realize e a' b') : a=a' ∧ b=b' := by
  have eq (x : V k) (y : V l) : (a.val x,b y)=(a'.val x,b' y) := by
    apply e.injective
    rw [← realize_apply,← realize_apply,h]
  constructor
  · apply Subtype.ext
    apply LinearMap.ext
    intro x
    exact congrArg Prod.fst (eq x 0)
  · apply LinearEquiv.ext
    intro y
    exact congrArg Prod.snd (eq 0 y)

def frameEquiv (k l : ℕ) : (Σ f : End (k+l), Bases k l f) ≃ Chart k l × Nil k × Auto l :=
  Equiv.ofBijective (fun z => (chart z.2,nilCoordinates z.2,unitCoordinates z.2)) ⟨by
    rintro ⟨f,c⟩ ⟨g,d⟩ h
    obtain ⟨ec,ea,eb⟩ := Prod.mk.inj h |>.imp_right Prod.mk.inj
    have fg : f=g := by
      rw [← reconstruct c,← reconstruct d,ec,ea,eb]
    subst g
    have baseEq : c=d := chart_injective f ec
    subst d
    rfl,by
    rintro ⟨e,a,b⟩
    let c := recover e a b
    have ec : chart c=e := chart_recover _ _ _
    have hw := reconstruct c
    rw [ec] at hw
    have h := realize_unique e hw
    exact ⟨⟨_,c⟩,Prod.ext ec (Prod.ext h.1 h.2)⟩⟩

end
end Conjectures.BinaryNullity
