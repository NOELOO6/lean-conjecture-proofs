module

public import Conjectures.MenageCoordinates
public import Mathlib.Logic.Equiv.Fin.Rotate
public import Mathlib.Logic.Equiv.Option

/-! # From ménage permutations to the two forbidden paths

We fix the image of the first row. The remaining row labels start at one.
The remaining column labels run from one up to the removed column, skip
it, and wrap around to zero. In those coordinates, the forbidden cells
are exactly the alternating edges of the two path components.
-/

@[expose] public section
namespace Conjectures.Menage
open Finset Equiv Conjectures.Rook Conjectures.Rook.Path
noncomputable section

def isMenage {N : ℕ} (π : Equiv.Perm (Fin (N+1))) :=
  ∀ i, π i≠i ∧ π i≠finRotate (N+1) i

def fiber (N k : ℕ) := {π : Equiv.Perm (Fin (N+1)) // (π 0).val=k ∧ isMenage π}

def lifted {α β : Type*} (r c : Option α ≃ β) (π : Equiv.Perm α) : Equiv.Perm β :=
  (r.symm.trans π.optionCongr).trans c

theorem lift_none {α β : Type*} (r c : Option α ≃ β) (π : Equiv.Perm α) :
    lifted r c π (r none)=c none := by simp [lifted]

theorem lift_some {α β : Type*} (r c : Option α ≃ β) (π : Equiv.Perm α) (i : α) :
    lifted r c π (r (some i))=c (some (π i)) := by simp [lifted]

theorem lift_injective {α β : Type*} (r c : Option α ≃ β) : Function.Injective (lifted r c) := by
  intro π τ h
  ext i
  have e := congrArg (fun g : Equiv.Perm β => g (r (some i))) h
  rw [lift_some,lift_some] at e
  exact Option.some.inj (c.injective e)

theorem lift_surjective {α β : Type*} (r c : Option α ≃ β) (τ : Equiv.Perm β)
    (h : τ (r none)=c none) : ∃ π : Equiv.Perm α, lifted r c π=τ := by
  let e := (r.trans τ).trans c.symm
  have h₀ : e none=none := by simp [e,h]
  refine ⟨e.removeNone,Equiv.ext fun j => ?_⟩
  obtain ⟨i,rfl⟩ := r.surjective j
  cases i with
  | none => exact (lift_none ..).trans h.symm
  | some i =>
    rw [lift_some]
    have hsome : ∃ t, e (some i)=some t := by
      cases v : e (some i) with
      | none => exact False.elim (Option.some_ne_none i (e.injective (v.trans h₀.symm)))
      | some t => exact ⟨t,rfl⟩
    rw [Equiv.removeNone_some _ hsome]
    simp [e]

def rows (N : ℕ) : Option (Fin N) ≃ Fin (N+1) := (finSuccEquiv N).symm

def cols (p q : ℕ) : Option (Fin (p+q)) ≃ Fin (p+q+1) :=
  (finSuccEquiv' (⟨p,by omega⟩ : Fin (p+q+1))).symm.trans (finRotate _)

theorem cols_none (p q : ℕ) (hq : 0<q) : ((cols p q) none).val=p+1 := by
  simp only [cols,Equiv.trans_apply,finSuccEquiv'_symm_none]
  exact coe_finRotate_of_ne_last (by intro h; have := congrArg Fin.val h; simp at this; omega)

theorem cols_some (p q : ℕ) (j : Fin (p+q)) :
    ((cols p q) (some j)).val=originalCol p (p+q) j.val := by
  let hole : Fin (p+q+1) := ⟨p,by omega⟩
  change ((finRotate _) (hole.succAbove j)).val=_
  by_cases h : j.val<p
  · rw [Fin.succAbove_of_castSucc_lt _ _ (show j.castSucc<hole from h),coe_finRotate_of_ne_last
      (Fin.castSucc_ne_last j)]
    simp [originalCol,h]
  · rw [Fin.succAbove_of_le_castSucc _ _ (show hole≤j.castSucc from le_of_not_gt h),coe_finRotate]
    simp [originalCol,h,Fin.ext_iff]

def extend (p q : ℕ) := lifted (rows (p+q)) (cols p q)

theorem extend_zero {p q : ℕ} (hq : 0<q) (π : Equiv.Perm (Fin (p+q))) :
    ((extend p q π) 0).val=p+1 := by
  have h := lift_none (rows (p+q)) (cols p q) π
  simpa only [extend,rows,finSuccEquiv_symm_none] using
    (congrArg Fin.val h).trans (cols_none p q hq)

theorem extend_succ (p q : ℕ) (π : Equiv.Perm (Fin (p+q))) (i : Fin (p+q)) :
    ((extend p q π) i.succ).val=originalCol p (p+q) (π i).val := by
  have h := lift_some (rows (p+q)) (cols p q) π i
  simpa only [extend,rows,finSuccEquiv_symm_some] using
    (congrArg Fin.val h).trans (cols_some p q (π i))

theorem extend_iff {p q : ℕ} (hp : 0<p) (hq : 0<q) (π : Equiv.Perm (Fin (p+q))) :
    isMenage (extend p q π) ↔ ∀ i : Fin (p+q), ¬forbidden p (p+q) i.val (π i).val := by
  have htest (i : Fin (p+q)) :
      ((extend p q π) i.succ≠i.succ ∧ (extend p q π) i.succ≠finRotate _ i.succ) ↔
        ¬forbidden p (p+q) i.val (π i).val := by
    simp only [Ne,Fin.ext_iff,extend_succ,Fin.val_succ,coe_finRotate,Fin.val_last,
      forbidden,not_or]
  constructor
  · exact fun h i => (htest i).mp (h i.succ)
  · intro h i
    refine Fin.cases ?_ (fun j => (htest j).mpr (h j)) i
    have hz := extend_zero hq π
    constructor
    · intro e
      have := congrArg Fin.val e
      simp only [Fin.val_zero] at this
      omega
    · intro e
      have hh := congrArg Fin.val e
      rw [coe_finRotate_of_ne_last] at hh
      · simp only [Fin.val_zero] at hh
        omega
      · intro he
        have := congrArg Fin.val he
        simp only [Fin.val_last,Fin.val_zero] at this
        omega

end
end Conjectures.Menage
