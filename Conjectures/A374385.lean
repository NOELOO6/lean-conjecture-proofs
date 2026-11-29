/-
Roots of a periodic divisor-weight series

What are the power sums of the zeros of the reduced denominator in Granvik’s periodic
generating function?

Mats Granvik asked for the power sums of the roots of the reduced denominator of a
periodic generating function. If r is the product of the different primes dividing n, the
roots are precisely the primitive r-th roots. The proof evaluates one full period at each
n-th root of unity and determines exactly which factors survive cancellation. This gives
every power sum, the root count, the value at 1, and the squarefree case. Andrei
Zabolotskii identified the cyclotomic denominator and observed the last two consequences
in 2025.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A374385.md
-/

module

public import Conjectures.CyclotomicReducedDenominators

/-! # The three divisor-weight denominator conjectures of OEIS A374385 -/
@[expose] public section
namespace Conjectures.RadicalCyclotomics
open Finset Polynomial
noncomputable section

theorem source_roots (n : ℕ) (hn : n≠0) :
    (sourcePoly n).roots=(primitiveRoots (radical n) ℂ).val := by
  haveI : NeZero (radical n:ℂ) := ⟨by exact_mod_cast (rad_pos n).ne'⟩
  unfold sourcePoly
  split <;> simp only [roots_neg,denom_eq n hn,cyclotomic.roots_eq_primitiveRoots_val]

theorem main : ∀ n : ℕ,0<n →
    (∀ k : ℕ,((sourcePoly n).roots.map (·^k)).sum=(parity n:ℂ)*(weight (n.gcd k):ℂ)) ∧
    (sourcePoly n).eval 1=(cyclotomic n ℂ).eval 1 ∧
    (1<n → Squarefree n → sourcePoly n=cyclotomic n ℂ) ∧
    (1<n → sourcePoly n=cyclotomic (radical n) ℂ) ∧
    (((sourcePoly n).roots.card:ℕ):ℂ)=(parity n:ℂ)*(weight n:ℂ) := by
  intro n hn
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro k;rw [source_roots n hn.ne'];exact ram_weight n k hn.ne'
  · by_cases h : n=1
    · subst n;simp [sourcePoly,denom_eq,radical]
    · simpa [sourcePoly,h,denom_eq n hn.ne'] using radical_eval_one n hn
  · intro h hs;rw [sourcePoly,if_neg (by omega),denom_eq n hn.ne',radical,Nat.prod_primeFactors_of_squarefree hs]
  · intro h;rw [sourcePoly,if_neg (by omega),denom_eq n hn.ne']
  · rw [source_roots n hn.ne']
    simpa [ram] using ram_weight n 0 hn.ne'

end
end Conjectures.RadicalCyclotomics
#print axioms Conjectures.RadicalCyclotomics.main
