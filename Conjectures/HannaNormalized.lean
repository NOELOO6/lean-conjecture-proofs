module

public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Catalan
public import Mathlib.RingTheory.PowerSeries.Expand
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination

/-! # The integral normalization in Hanna's coefficient conjectures

The exponent D = n(2n+1) is congruent to 1 modulo n+1. The derivative
identity gives a Bézout expression for the integral normalized coefficient
and a second way to compute it in any residue field.
-/

@[expose] public section

namespace Conjectures.Hanna
open PowerSeries
open scoped PowerSeries
noncomputable section

def expnt (n : ℕ) := n*(2*n+1)

def normalized (f : ℤ⟦X⟧) (n : ℕ) : ℤ :=
  coeff (n+1) (f^expnt n) / (expnt n:ℤ)

theorem derivative_identity (f : ℤ⟦X⟧) (n : ℕ) :
    ((n:ℤ)+1)*coeff (n+1) (f^expnt n) =
      (expnt n:ℤ)*coeff n (f^(expnt n-1)*derivative ℤ f) := by
  rw [mul_comm ((n:ℤ)+1),← coeff_derivative,derivative_pow,mul_assoc]
  rw [show (expnt n : ℤ⟦X⟧)=C (expnt n:ℤ) by simp,coeff_C_mul]

theorem exponent_identity (n : ℕ) :
    (expnt n:ℤ)=1+((n:ℤ)+1)*(2*n-1) := by
  simp [expnt]
  ring

theorem normalized_mul (f : ℤ⟦X⟧) {n : ℕ} (_hn : 0<n) :
    (expnt n:ℤ)*normalized f n=coeff (n+1) (f^expnt n) := by
  apply Int.mul_ediv_cancel'
  use coeff (n+1) (f^expnt n) - (2*(n:ℤ)-1)*coeff n (f^(expnt n-1)*derivative ℤ f)
  have h := derivative_identity f n
  have hd := exponent_identity n
  linear_combination -(2*(n:ℤ)-1)*h - coeff (n+1) (f^expnt n)*hd

theorem normalized_derivative (f : ℤ⟦X⟧) {n : ℕ} (hn : 0<n) :
    ((n:ℤ)+1)*normalized f n = coeff n (f^(expnt n-1)*derivative ℤ f) := by
  have h := derivative_identity f n
  rw [← normalized_mul f hn,← mul_assoc,mul_comm ((n:ℤ)+1),mul_assoc] at h
  exact mul_left_cancel₀ (by exact_mod_cast (show expnt n≠0 by simp [expnt,hn.ne'])) h

def catalanZ : ℤ⟦X⟧ := PowerSeries.map (Nat.castRingHom ℤ) catalanSeries

def F (a : ℤ⟦X⟧) : ℤ⟦X⟧ := 1+X-X^2*a

def target : ℤ⟦X⟧ := F (expand 3 (by decide) catalanZ)

#print axioms normalized_mul
#print axioms normalized_derivative
end
end Conjectures.Hanna
