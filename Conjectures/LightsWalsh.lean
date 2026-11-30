import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

/-! Character averages and exact integer certificates for the Lights Out
covering-radius calculation. -/
namespace LightsOut
open Finset

/-- A bounded Walsh sum has each nonconstant Fourier coefficient bounded
in absolute value by the same one-sided bound. -/
theorem coefficient_bound {X I : Type*} [Fintype X] [Nonempty X] [Fintype I] [DecidableEq I]
    (χ : X → I → ℤ) (t : I → ℤ) (B : ℤ)
    (sign : ∀ x i, χ x i = 1 ∨ χ x i = -1)
    (mean : ∀ i, ∑ x, χ x i = 0)
    (orth : ∀ i j, ∑ x, χ x i * χ x j = if i=j then (Fintype.card X : ℤ) else 0)
    (bound : ∀ x, ∑ i, t i * χ x i ≤ B) (j : I) :
    -B ≤ t j ∧ t j ≤ B := by
  let f (x : X) := ∑ i, t i * χ x i
  have fmean : ∑ x, f x=0 := by
    unfold f
    rw [sum_comm]
    simp only [←mul_sum,mean,mul_zero,sum_const_zero]
  have fourier : ∑ x, f x*χ x j = t j * Fintype.card X := by
    simp only [f,sum_mul]
    rw [sum_comm]
    simp only [mul_assoc,←mul_sum,orth,mul_ite,mul_zero,sum_ite_eq',mem_univ,if_true]
  have mass : ∑ x, (B-f x) = (Fintype.card X:ℤ)*B := by
    simp [sum_sub_distrib,fmean]
  have moment : ∑ x, (B-f x)*χ x j = -(t j * Fintype.card X) := by
    simp only [sub_mul,sum_sub_distrib,←mul_sum,mean,mul_zero,fourier,zero_sub]
  have lo (x : X) : -(B-f x) ≤ (B-f x)*χ x j := by
    have hx : f x ≤ B := bound x
    rcases sign x j with h|h <;> rw [h] <;> nlinarith
  have hi (x : X) : (B-f x)*χ x j ≤ B-f x := by
    have hx : f x ≤ B := bound x
    rcases sign x j with h|h <;> rw [h] <;> nlinarith
  have lower := sum_le_sum (s:=univ) (fun x _ => lo x)
  have upper := sum_le_sum (s:=univ) (fun x _ => hi x)
  rw [sum_neg_distrib,mass,moment] at lower
  rw [mass,moment] at upper
  have cardpos : (0:ℤ) < Fintype.card X := by exact_mod_cast Fintype.card_pos
  constructor
  · apply (mul_le_mul_iff_left₀ cardpos).mp
    nlinarith
  · apply (mul_le_mul_iff_left₀ cardpos).mp
    nlinarith

/-- An exact certificate leaf excludes all integer vectors in a box. -/
theorem box_infeasible {I J : Type*} [Fintype I] [Fintype J]
    (A : J → I → ℤ) (weights : J → ℤ) (lo hi : I → ℤ) (bound : ℤ)
    (nonneg : ∀ z, 0 ≤ weights z)
    (strict : bound * (∑ z, weights z) <
      ∑ i, min ((∑ z, weights z*A z i)*lo i) ((∑ z, weights z*A z i)*hi i)) :
    ¬ ∃ t : I → ℤ, (∀ i, lo i ≤ t i ∧ t i ≤ hi i) ∧ (∀ z, ∑ i, A z i*t i ≤ bound) := by
  rintro ⟨t,box,ineq⟩
  have low (i : I) : min ((∑ z, weights z*A z i)*lo i) ((∑ z, weights z*A z i)*hi i)
      ≤ (∑ z, weights z*A z i)*t i := by
    rcases le_total 0 (∑ z, weights z*A z i) with pos | neg
    · exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_left (box i).1 pos)
    · exact (min_le_right _ _).trans (mul_le_mul_of_nonpos_left (box i).2 neg)
  have chain : ∑ i, (∑ z, weights z*A z i)*t i ≤ bound * ∑ z, weights z := by
    simp only [sum_mul]
    rw [sum_comm]
    calc
      _ = ∑ z, weights z * (∑ i, A z i*t i) := by simp only [mul_sum,mul_assoc]
      _ ≤ ∑ z, weights z*bound := sum_le_sum (fun z _ => mul_le_mul_of_nonneg_left (ineq z) (nonneg z))
      _ = _ := by rw [←sum_mul,mul_comm]
  exact (not_lt_of_ge ((sum_le_sum (fun i _ => low i)).trans chain)) strict

#print axioms coefficient_bound
#print axioms box_infeasible
end LightsOut
