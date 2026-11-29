module

public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Tactic

/-! # Minimal recurrence order from nonzero distinct exponential modes

A polynomial annihilates an integer sequence when its coefficients give
an eventual homogeneous linear recurrence. Each mode of an exponential
sum must be a root, even if the recurrence is only assumed eventually.
-/
@[expose] public section
namespace Conjectures.ExponentialRecurrence
open Finset Polynomial
noncomputable section

variable {F : Type*} [Field F] {ι : Type*} [DecidableEq ι]

theorem independent (s : Finset ι) (x : ι → F) (hinj : Function.Injective x)
    (c : ι → F) (h : ∀ n : ℕ,∑ i∈s,c i*x i^n=0) :
    ∀ i∈s,c i=0 := by
  induction s using Finset.induction_on generalizing c with
  | empty => simp
  | @insert b s hb ih =>
    have he (n : ℕ) : ∑ i∈s,(c i*(x i-x b))*x i^n=0 := by
      have h0 := h n
      have h1 := h (n+1)
      rw [sum_insert hb] at h0 h1
      have tr : (∑ i∈s,(c i*(x i-x b))*x i^n) =
          (∑ i∈s,c i*x i^(n+1))-x b*∑ i∈s,c i*x i^n := by
        rw [mul_sum,←sum_sub_distrib]
        apply sum_congr rfl
        intro i _
        rw [pow_succ];ring
      rw [tr,pow_succ] at *
      linear_combination h1-x b*h0
    have hs (i : ι) (hi : i∈s) : c i=0 := by
      have hz := ih (fun j => c j*(x j-x b)) he i hi
      refine (mul_eq_zero.mp hz).resolve_right (sub_ne_zero.mpr ?_)
      exact fun e => hb (hinj e ▸ hi)
    intro i hi
    rcases mem_insert.mp hi with rfl|hi
    · have hh := h 0
      rw [sum_insert hb] at hh
      simpa [sum_eq_zero (fun j hj => hs j hj)] using hh
    · exact hs i hi

def annihilates (a : ℕ → ℤ) (p : Polynomial F) : Prop :=
  ∃ N,∀ n ≥ N, ∑ r∈range (p.natDegree+1),p.coeff r*(a (n+r):F)=0

variable [Fintype ι] (x w : ι → F) (a : ℕ → ℤ)

theorem combine (p : Polynomial F) (hm : ∀ n,0 < n → (a n:F)=∑ i,w i*x i^n)
    (n : ℕ) (hn : 0 < n) :
    (∑ r∈range (p.natDegree+1),p.coeff r*(a (n+r):F)) =
      ∑ i, (w i*x i^n)*p.eval (x i) := by
  have e (r : ℕ) := hm (n+r) (by omega)
  simp_rw [e,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  rw [eval_eq_sum_range,mul_sum]
  apply sum_congr rfl
  intro r _
  rw [pow_add];ring

theorem annihilates_iff (p : Polynomial F) (hinj : Function.Injective x)
    (hx : ∀ i,x i≠0) (hw : ∀ i,w i≠0) (hm : ∀ n,0 < n → (a n:F)=∑ i,w i*x i^n) :
    annihilates a p ↔ ∀ i,p.eval (x i)=0 := by
  constructor
  · rintro ⟨N,h⟩
    have he (m : ℕ) : ∑ i,((w i*x i^(N+1))*p.eval (x i))*x i^m=0 := by
      have hp := h (N+1+m) (by omega)
      rw [combine x w a p hm _ (by omega)] at hp
      convert hp using 1
      apply sum_congr rfl
      intro i _
      rw [pow_add];ring
    have hh := independent univ x hinj _ he
    intro i
    exact (mul_eq_zero.mp (hh i (mem_univ i))).resolve_left
      (mul_ne_zero (hw i) (pow_ne_zero _ (hx i)))
  · intro h
    refine ⟨1,fun n hn => ?_⟩
    rw [combine x w a p hm n hn]
    simp [h]

theorem lower_bound (p : Polynomial F) (hp : p≠0) (hinj : Function.Injective x)
    (h : ∀ i,p.eval (x i)=0) : Fintype.card ι ≤ p.natDegree := by
  classical
  have hi : (univ.image x).val ⊆ p.roots := by
    intro z hz
    obtain ⟨i,_,rfl⟩ := mem_image.mp hz
    exact (mem_roots hp).mpr (h i)
  simpa [card_image_of_injective _ hinj] using card_le_degree_of_subset_roots hi

end
end Conjectures.ExponentialRecurrence
