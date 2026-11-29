module

public import Conjectures.XXOXXPotential
public import Conjectures.GradedEnumeration
public import Mathlib.RingTheory.PowerSeries.Expand

/-! # Enumeration along the eight rays

A capped coordinate of zero or one has no free index. A capped coordinate
of two has one arbitrary nonnegative index. The latter contributes the
geometric series in the power of x given by the translation cost.
-/

@[expose] public section
namespace Conjectures.XXOXX
open PowerSeries
open scoped PowerSeries
noncomputable section
abbrev S := ℤ⟦X⟧

abbrev Axis (q : Fin 3) := {n : ℕ // q=2 ∨ n=0}
def component (r : Ray) {q : Fin 3} (a : Axis q) := a.val*r.cost

theorem cost_pos (r : Ray) : 0<r.cost := by cases r <;> decide
theorem component_inj (r : Ray) (q : Fin 3) : Function.Injective (@component r q) := by
  intro a b h
  apply Subtype.ext
  exact Nat.eq_of_mul_eq_mul_right (cost_pos r) h

instance axisSubsingleton (r : Ray) (q : Fin 3) (n : ℕ) :
    Subsingleton {a : Axis q // component r a=n} :=
  ⟨fun a b => Subtype.ext ((component_inj r q) (a.2.trans b.2.symm))⟩

def geom (r : Ray) : S :=
  expand r.cost (cost_pos r).ne' (invOneSubPow ℤ 1).val

theorem geom_coeff (r : Ray) (n : ℕ) : coeff n (geom r)=if r.cost ∣ n then 1 else 0 := by
  rw [geom,coeff_expand]
  split_ifs
  · rw [invOneSubPow_val_succ_eq_mk_add_choose ℤ 0,coeff_mk]
    simp
  · rfl

theorem axis_series (q : Fin 3) (r : Ray) : Graded.series (@component r q)=
    if q=2 then geom r else 1 := by
  ext n
  simp only [Graded.series,coeff_mk]
  by_cases hq : q=2
  · rw [if_pos hq,geom_coeff]
    by_cases h : r.cost ∣ n
    · obtain ⟨k,hk⟩ := h
      rw [if_pos (show r.cost ∣ n from ⟨k,hk⟩)]
      have z : Nonempty {a : Axis q // component r a=n} := ⟨⟨⟨k,Or.inl hq⟩,
        (Nat.mul_comm k r.cost).trans hk.symm⟩⟩
      exact_mod_cast (Nat.card_eq_one_iff_unique.mpr ⟨inferInstance,z⟩ : Nat.card {a : Axis q // component r a=n}=1)
    · rw [if_neg h]
      haveI : IsEmpty {a : Axis q // component r a=n} := ⟨fun a =>
        h ⟨a.1.1,a.2.symm.trans (Nat.mul_comm _ _)⟩⟩
      simp
  · rw [if_neg hq,coeff_one]
    by_cases hn : n=0
    · subst n
      rw [if_pos rfl]
      have z : Nonempty {a : Axis q // component r a=0} := ⟨⟨⟨0,Or.inr rfl⟩,by simp [component]⟩⟩
      exact_mod_cast (Nat.card_eq_one_iff_unique.mpr ⟨inferInstance,z⟩ : Nat.card {a : Axis q // component r a=0}=1)
    · rw [if_neg hn]
      haveI : IsEmpty {a : Axis q // component r a=n} := ⟨fun a =>
        hn (by have h:=a.2; unfold component at h; rw [a.1.2.resolve_left hq,zero_mul] at h; exact h.symm)⟩
      simp

def D : S := 1-X^4

def short (r : Ray) : S :=
  if r.cost=1 then 1+X+X^2+X^3 else if r.cost=2 then 1+X^2 else 1

theorem geom_inv (r : Ray) : (1-X^r.cost)*geom r=1 := by
  have h := (invOneSubPow ℤ 1).inv_val
  rw [invOneSubPow_inv_eq_one_sub_pow,pow_one] at h
  have e := congrArg (expand r.cost (cost_pos r).ne') h
  simpa only [map_mul,map_sub,map_one,expand_X,geom] using e

theorem geom_short (r : Ray) : D*geom r=short r := by
  have e : D=short r*(1-X^r.cost) := by
    cases r <;> norm_num [D,short,Ray.cost] <;> ring
  rw [e,mul_assoc,geom_inv,mul_one]

def axisFactor (q : Fin 3) (r : Ray) : S := if q=2 then short r else D

theorem axis_factor (q : Fin 3) (r : Ray) :
    D*Graded.series (@component r q)=axisFactor q r := by
  rw [axis_series,axisFactor]
  split_ifs <;> simp [geom_short]

end
end Conjectures.XXOXX
