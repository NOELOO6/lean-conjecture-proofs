/-
The subleading term of the iterated exponential

What is the coefficient just below the leading power of the iteration parameter in
repeated composition of the exponential series?

Let Pₙ(r) be the coefficient of xⁿ⁺¹ in the r-fold functional iterate of exp(x)−1. Its
coefficient of rⁿ⁻¹ is exactly −n(Hₙ−1)/(3·2ⁿ), where Hₙ is the nth harmonic number. Lean
derives the unique row polynomial from all nonnegative integer iterates by Newton
interpolation.

Thomas Scheuerle conjectured that the absolute numerator equals A064169(n−1). Already at
n = 2 the two values are 1 and 0. Comparing with A064169(n) instead agrees for the
initial rows, but fails at n = 20. The iterate coefficient is −201578155/12205034569728,
whereas the harmonic numerator minus denominator is 40315631.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A381932.md
-/

module

public import Conjectures.IterateNewtonPolynomial
public import Mathlib.Algebra.Polynomial.Roots

/-! # A381932. The subleading coefficient of the iterated exponential

Scheuerle's proposed numerator comparison fails with both the published
offset of A064169 and a one-place shift that matches the initial data.
-/
@[expose] public section
namespace Conjectures.ExpIteration
open PowerSeries
open scoped PowerSeries Polynomial
noncomputable section

def represents (n : ℕ) (p : ℚ[X]) : Prop :=
  ∀ r : ℕ, p.eval (r:ℚ)=coeff (n+1) (iterateExp r)

def harmonicDifference (n : ℕ) : ℤ := (harmonic n).num-(harmonic n).den

theorem row_unique {n : ℕ} {p : ℚ[X]} (hp : represents n p) : p=row n := by
  apply Polynomial.eq_of_infinite_eval_eq
  apply (Set.infinite_range_of_injective (Nat.cast_injective (R:=ℚ))).mono
  rintro _ ⟨t,rfl⟩
  exact (hp t).trans (row_eval n t).symm

theorem main :
    (∀ n : ℕ, ∃! p : ℚ[X], represents n p) ∧
    (∀ j : ℕ, ∀ p : ℚ[X], represents (j+1) p →
      p.coeff j= -((j+1)/(3*2^(j+1)):ℚ)*(harmonic (j+1)-1)) ∧
    (∀ p : ℚ[X], represents 2 p → |(p.coeff 1).num|=1 ∧ harmonicDifference 1=0) ∧
    (∀ p : ℚ[X], represents 20 p → |(p.coeff 19).num|=201578155 ∧
      harmonicDifference 20=40315631) := by
  refine ⟨fun n => ⟨row n,row_eval n,fun _ h => row_unique h⟩,
    fun j p hp => row_unique hp ▸ row_second j,?_,?_⟩
  · intro p hp
    rw [row_unique hp,row_second 1]
    decide +kernel
  · intro p hp
    rw [row_unique hp,row_second 19]
    decide +kernel

end
end Conjectures.ExpIteration
#print axioms Conjectures.ExpIteration.main
