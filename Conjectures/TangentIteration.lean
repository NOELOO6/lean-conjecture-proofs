module

public import Conjectures.TranslationIteration

/-! # The triangular coefficient of functional iteration

For series tangent to x and agreeing below degree d ≥ 2, the difference
in degree d grows by exactly the number of iterations. This also gives
uniqueness for recursive systems defined through the iterates.
-/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries Finset
open scoped PowerSeries
open Conjectures.Reversion
noncomputable section
variable {R : Type*} [CommRing R] [IsDomain R]

def Tangent (f : R⟦X⟧) : Prop := Vanish f ∧ coeff 1 f=1

theorem leading_pow {f : R⟦X⟧} (hf : Tangent f) (d : ℕ) : coeff d (f^d)=1 := by
  obtain ⟨v,hv⟩ := X_dvd_iff.mpr hf.1
  have c : constantCoeff v=1 := by
    have q := hf.2
    rw [hv,show (1:ℕ)=0+1 by rfl,coeff_succ_X_mul,coeff_zero_eq_constantCoeff_apply] at q
    exact q
  rw [hv,mul_pow,coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,coeff_zero_eq_constantCoeff_apply,map_pow,c,one_pow]

theorem tangent_comp {f g : R⟦X⟧} (hf : Tangent f) (hg : Tangent g) :
    Tangent (subst f g) := by
  refine ⟨(comp_constant hf.1 g).trans hg.1,?_⟩
  rw [coeff_comp _ _ hf.1]
  simp [sum_range_succ,hf.2,hg.2]

theorem tangent_iter {f : R⟦X⟧} (hf : Tangent f) (k : ℕ) : Tangent (iterate f k) := by
  induction k with
  | zero => simp [iterate,Tangent,Vanish]
  | succ k ih => exact tangent_comp hf ih

private theorem composition_difference {a b f g : R⟦X⟧} (ha : Tangent a) (hb : Tangent b)
    (hf : Tangent f) (hg : Tangent g) (d : ℕ) (hd : 2≤d) (ab : Close d a b) (fg : Close d f g) :
    coeff d (subst a f)-coeff d (subst b g)=coeff d a-coeff d b+(coeff d f-coeff d g) := by
  rw [coeff_comp _ _ ha.1,coeff_comp _ _ hb.1,←sum_sub_distrib]
  have eq (j : ℕ) (hj : j∈range (d+1)) :
      coeff j f*coeff d (a^j)-coeff j g*coeff d (b^j) =
      (if j=1 then coeff d a-coeff d b else 0)+(if j=d then coeff d f-coeff d g else 0) := by
    by_cases e : j=1
    · subst j;simp [hf.2,hg.2,show 1≠d by omega]
    by_cases last : j=d
    · subst j;simp [leading_pow ha,leading_pow hb,e]
    have lt : j<d := by have := mem_range.mp hj;omega
    rw [(close_iff ..).mp fg j lt]
    have poweq : coeff d (a^j)=coeff d (b^j) := by
      rcases j with _|j
      · simp
      exact (close_iff ..).mp (close_pow_succ ab ha.1 hb.1 j (by omega)) d (by omega)
    simp [poweq,e,last]
  rw [sum_congr rfl eq,sum_add_distrib]
  simp [show 1<d+1 by omega]

theorem iter_close {a b : R⟦X⟧} (ha : Tangent a) (hb : Tangent b) (d : ℕ)
    (ab : Close d a b) (k : ℕ) : Close d (iterate a k) (iterate b k) := by
  induction k with
  | zero => exact close_refl .. 
  | succ k ih => exact close_comp ha.1 hb.1 ab ih

theorem iter_difference {a b : R⟦X⟧} (ha : Tangent a) (hb : Tangent b) (d : ℕ)
    (hd : 2≤d) (ab : Close d a b) (k : ℕ) :
    coeff d (iterate a k)-coeff d (iterate b k)=(k:R)*(coeff d a-coeff d b) := by
  induction k with
  | zero => simp [iterate]
  | succ k ih =>
    rw [iterate,iterate,composition_difference ha hb (tangent_iter ha k) (tangent_iter hb k) d hd ab (iter_close ha hb d ab k),ih,Nat.cast_succ]
    ring

theorem map_iter {S : Type*} [CommRing S] [IsDomain S] (h : R →+* S)
    {f : R⟦X⟧} (hf : Vanish f) (k : ℕ) :
    map h (iterate f k)=iterate (map h f) k := by
  induction k with
  | zero => simp [iterate,map_X]
  | succ k ih =>
    change map h (subst f (iterate f k))=subst (map h f) (iterate (map h f) k)
    calc
      _ = subst (map h f) (map h (iterate f k)) := map_subst (h:=h) (HasSubst.of_constantCoeff_zero' hf) _
      _ = _ := by rw [ih]

end
end Conjectures.TranslationFlow
