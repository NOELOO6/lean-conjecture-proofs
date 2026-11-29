module

public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Data.Finset.Sort
public import Mathlib.Tactic

/-! # Cauchy–Binet over a finite ordered intermediate index

An injective selection of columns has a unique increasing enumeration
and a permutation. Noninjective selections have repeated columns.
-/

@[expose] public section
namespace Conjectures.StirlingMinors
open Finset Matrix Function Equiv Classical
noncomputable section

abbrev Selection (l m : ℕ) := {s : Finset (Fin l) // s.card=m}

def index {l m : ℕ} (s : Selection l m) : Fin m ↪o Fin l := s.val.orderEmbOfFin s.property

private def enumerate {l m : ℕ} (q : Selection l m × Perm (Fin m)) :
    {f : Fin m → Fin l // Injective f} :=
  ⟨fun i => index q.1 (q.2 i),(index q.1).injective.comp q.2.injective⟩

private theorem enum_image {l m : ℕ} (s : Selection l m) (p : Perm (Fin m)) :
    univ.image ((enumerate (s,p)).val)=s.val := by
  change univ.image ((index s) ∘ p)=s.val
  rw [← image_image]
  have ep : univ.image p=univ := by ext i;simp [p.surjective.exists]
  rw [ep];exact image_orderEmbOfFin_univ _ _

private theorem enumeration {l m : ℕ} : Bijective (@enumerate l m) := by
  constructor
  · rintro ⟨s,p⟩ ⟨t,q⟩ eq
    have same := congrArg (fun a : {f : Fin m → Fin l // Injective f} => univ.image a.val) eq
    rw [enum_image,enum_image] at same
    have st : s=t := Subtype.ext same
    subst t
    congr 1
    apply Equiv.ext
    intro i
    exact (index s).injective (congrFun (congrArg Subtype.val eq) i)
  · rintro ⟨f,h⟩
    let s : Selection l m := ⟨univ.image f,by rw [card_image_of_injective _ h,card_univ,Fintype.card_fin]⟩
    let lift (i : Fin m) : s.val := ⟨f i,mem_image_of_mem _ (mem_univ _)⟩
    have bij : Bijective lift := by
      constructor
      · intro i j eq;exact h (congrArg Subtype.val eq)
      · rintro ⟨y,hy⟩
        obtain ⟨x,_,rfl⟩:=mem_image.mp hy
        exact ⟨x,rfl⟩
    let p : Perm (Fin m) := (Equiv.ofBijective lift bij).trans (s.val.orderIsoOfFin s.property).symm.toEquiv
    refine ⟨(s,p),Subtype.ext (funext (fun i => ?_))⟩
    exact congrArg Subtype.val ((s.val.orderIsoOfFin s.property).apply_symm_apply (lift i))

private theorem det_expand {m l : ℕ} {R : Type*} [CommRing R]
    (A : Matrix (Fin m) (Fin l) R) (B : Matrix (Fin l) (Fin m) R) :
    (A*B).det=∑ f : Fin m → Fin l,(A.submatrix id f).det*(∏ i,B (f i) i) := by
  simp only [det_apply',mul_apply,prod_univ_sum,mul_sum,Fintype.piFinset_univ]
  rw [sum_comm]
  apply sum_congr rfl
  intro f _
  rw [sum_mul]
  apply sum_congr rfl
  intro p _
  rw [prod_mul_distrib]
  simp only [submatrix_apply,id_eq];ring

theorem cauchy_binet {m l : ℕ} {R : Type*} [CommRing R]
    (A : Matrix (Fin m) (Fin l) R) (B : Matrix (Fin l) (Fin m) R) :
    (A*B).det=∑ s : Selection l m,(A.submatrix id (index s)).det*(B.submatrix (index s) id).det := by
  let w (f : Fin m → Fin l) := (A.submatrix id f).det*(∏ i,B (f i) i)
  have vanish (f : Fin m → Fin l) (h : ¬Injective f) : w f=0 := by
    simp only [Injective] at h
    push_neg at h
    obtain ⟨i,j,hij,ne⟩:=h
    have de : (A.submatrix id f).det=0 := det_zero_of_column_eq ne (fun _ => by simp [hij])
    simp [w,de]
  rw [det_expand]
  change (∑ f,w f)=_
  calc
    _ = ∑ f ∈ univ.filter Injective,w f := (sum_subset (filter_subset _ _) (fun f _ h => vanish f (by simpa using h))).symm
    _ = ∑ f : {f : Fin m → Fin l // Injective f}, w f := by rw [← Finset.sum_subtype_eq_sum_filter];simp
    _ = ∑ q : Selection l m × Perm (Fin m), w (enumerate q).val :=
      (Fintype.sum_equiv (Equiv.ofBijective enumerate enumeration) _ _ (fun _ => rfl)).symm
    _ = _ := by
      rw [Fintype.sum_prod_type]
      apply sum_congr rfl
      intro s _
      rw [det_apply' (B.submatrix _ _),mul_sum]
      apply sum_congr rfl
      intro p _
      have de := det_permute' p (A.submatrix id (index s))
      change (A.submatrix id (fun i => index s (p i))).det * _ = _
      change (A.submatrix id (fun i => index s (p i))).det = _ at de
      rw [de]
      simp only [enumerate,submatrix_apply,id_eq]
      ring

end
end Conjectures.StirlingMinors
