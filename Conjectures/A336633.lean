/-
Bala’s three conjectures for the ascent triangle

How do insertions of marked and unmarked tiles determine the ascent distribution in
generalized permutations?

Herscovici’s generalized permutations are words built by inserting successively larger
plain tiles or tiles marked with an up or down arrow. Weight a word with k ascents by tᵏ.
Bala conjectured that the exponential generating series A of the nonempty rows satisfies
A′ = (1 + A)²(1 + tA)². The Lean proof also verifies his formula for each row by iterated
differentiation and identifies the two-sided compositional inverse of A as the integral
of 1/((1 + x)²(1 + tx)²). All three identities hold over the polynomial ring ℚ[t].

Deleting the largest tile recovers its gap and its mark, so every decorated word has a
unique legal insertion history. Counting the gaps that preserve or increase the ascent
count gives Herscovici’s triangle recurrence. These two multiplicities also appear when
differentiating the two factors of a suitable monomial. The formal chain rule gives the
differential equation after series reversion, and the derivative coefficients identify
that reverted series with the enumerated words.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A336633.md
-/

module

public import Conjectures.HerscoviciWords
public import Conjectures.HerscoviciFlow

/-! # Bala's three identities for the generalized Eulerian triangle

The coefficient of t^k in row n+1 counts the actual decorated words
of length n+1 with k ascents. Its exponential generating series solves
the prescribed differential equation and its two-sided inverse is the
integral of the reciprocal. Iterating the weighted polynomial
derivative gives the individual rows.
-/

@[expose] public section
namespace Conjectures.Herscovici
open PowerSeries Finset
noncomputable section

/-- Row indexed by word length n+1. -/
def row (n : ℕ) : R := ∑ w : Words n, parameter^(wordAscents n w).card

theorem row_hist (n : ℕ) : (∑ h : History n, parameter^(ascents n h).card)=row n := by
  unfold row
  apply Fintype.sum_equiv (wordEquiv n)
  intro h
  simp only [wordAscents,Equiv.symm_apply_apply]

theorem eval_state {A : Type*} [CommRing A] (f : A →+* R) (t x : A)
    (ht : f t=parameter) (hx : f x=0) (n : ℕ) :
    f (stateSum t x n)=row n := by
  simp only [stateSum,map_sum,monomial,map_mul,map_pow,map_add,map_one,ht,hx,mul_zero,
    add_zero,one_pow,one_mul,row_hist]

def egf : S := mk fun
  | 0 => 0
  | n+1 => Polynomial.C ((((n+1).factorial : ℕ) : ℚ)⁻¹)*row n

theorem flow_factorial (n : ℕ) : ((n+1).factorial : R)*coeff (n+1) flow=row n := by
  have e : (derivative R)^[n+1] flow=stateSum (C parameter) flow n := by
    rw [Function.iterate_succ_apply,flow_derivative]
    exact @differential_count R S _ _ MvPowerSeries.instAlgebra (derivative R) (C parameter) flow derivative_C flow_derivative n
  have h := congrArg (constantCoeff (R := R)) e
  rw [constantCoeff_iterate_derivative,eval_state _ _ _ (by simp) flow_zero] at h
  exact h

theorem egf_eq_flow : egf=flow := by
  apply PowerSeries.ext
  intro n
  cases n with
  | zero =>
    rw [egf,coeff_mk,coeff_zero_eq_constantCoeff_apply]
    exact flow_zero.symm
  | succ n =>
    rw [egf,coeff_mk]
    change Polynomial.C ((((n+1).factorial : ℕ) : ℚ)⁻¹)*row n=_
    rw [← flow_factorial,← mul_assoc,cancel_nat _ (Nat.factorial_ne_zero _),one_mul]

theorem egf_derivative : derivative R egf=fieldPoly (C parameter) egf := egf_eq_flow ▸ flow_derivative

theorem egf_reversion : primitive.subst egf=X ∧ egf.subst primitive=X := by
  rw [egf_eq_flow]
  exact ⟨right_inverse,left_inverse⟩

def operator : Derivation R (Polynomial R) (Polynomial R) :=
  fieldPoly (Polynomial.C parameter) Polynomial.X • Polynomial.derivative'

theorem iterates (n : ℕ) : Polynomial.eval 0 (operator^[n]
    (fieldPoly (Polynomial.C parameter) Polynomial.X))=row n := by
  have e := differential_count operator (Polynomial.C parameter) Polynomial.X
    (by simp [operator,Derivation.smul_apply]) (by simp [operator,Derivation.smul_apply]) n
  rw [e]
  exact eval_state (Polynomial.evalRingHom 0) _ _ (by simp) (by simp) n

#print axioms egf_derivative
#print axioms egf_reversion
#print axioms iterates
end
end Conjectures.Herscovici
