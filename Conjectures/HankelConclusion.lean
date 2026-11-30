import Mathlib.Algebra.Polynomial.Basis
import Conjectures.HankelMoments
import Conjectures.HankelPrime

namespace HankelPrime
open Polynomial Finset
open scoped Polynomial

/-- The original binomial sum for the Catalan–Larcombe–French sequence. -/
theorem clf_congruence (p : ℕ) (hp : p.Prime) (odd : p≠2) :
    (hankel HankelMoments.cardinal p).det ≡ (-1)^((p-1)/2) [ZMOD (p:ℤ)^2] := by
  have raw : (fun k => HankelMoments.moment ((X+C 8)^k))=HankelMoments.cardinal :=
    funext HankelMoments.moment_shift
  have center : (fun k => HankelMoments.moment (X^k))=centeredCLF := funext HankelMoments.moment_center
  have det := translate_det p HankelMoments.moment 8
  rw [raw,center] at det
  rw [det]
  exact centered_clf hp odd

noncomputable def rogersFunctional : ℤ[X] →ₗ[ℤ] ℤ :=
  (basisMonomials ℤ).constr ℤ (fun k => (centeredDomb k:ℤ))

theorem rogers_X (k : ℕ) : rogersFunctional (X^k)=(centeredDomb k:ℤ) := by
  have h := (basisMonomials ℤ).constr_basis (S:=ℤ) (fun j => (centeredDomb j:ℤ)) k
  simpa only [rogersFunctional,coe_basisMonomials,monomial_one_right_eq_X_pow] using h

theorem rogers_shift (n : ℕ) :
    rogersFunctional ((X+C 4)^n)=
    ∑ k ∈ range (n+1), (n.choose k:ℤ)*4^(n-k)*(centeredDomb k:ℤ) := by
  rw [add_pow,map_sum]
  apply sum_congr rfl
  intro k _
  have poly : (X:ℤ[X])^k*C 4^(n-k)*(n.choose k:ℤ[X]) =
      ((n.choose k:ℤ)*4^(n-k)) • X^k := by
    simp [smul_eq_C_mul,mul_comm,mul_left_comm,mul_assoc]
  rw [poly,map_smul,smul_eq_mul,rogers_X]

theorem inert_from_rogers (D : ℕ → ℤ)
    (identity : ∀ n, D n=∑ k ∈ range (n+1), (n.choose k:ℤ)*4^(n-k)*(centeredDomb k:ℤ))
    {p : ℕ} (hp : p.Prime) (hi : p%3=2) (large : 5≤p) :
    (p:ℤ)^2 ∣ (hankel D p).det := by
  have raw : (fun k => rogersFunctional ((X+C 4)^k))=D := funext fun k => (rogers_shift k).trans (identity k).symm
  have det := translate_det p rogersFunctional 4
  rw [raw,show (fun k => rogersFunctional (X^k)) = (fun k => (centeredDomb k:ℤ)) from funext rogers_X] at det
  rw [det]
  exact centered_inert hp hi large

#print axioms clf_congruence
#print axioms inert_from_rogers
end HankelPrime
