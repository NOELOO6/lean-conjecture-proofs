/-
Coprimality of factorial-base and primorial-base digit sums

What is the limiting proportion of integers coprime to their digit sum in factorial and
primorial notation?

Amiram Eldar conjectured that the fraction of integers coprime to their digit sum tends
to 6/π² in both bases. For each fixed squarefree divisor d, the lower digits determine
the integer modulo d, and a higher digit makes the digit sum asymptotically uniform
modulo d. To control primes too large for this argument, the proof varies two adjacent
digits. A large prime can divide both the integer and its digit sum at at most two points
of each resulting rectangle. Chebyshev’s upper bound for the number of primes makes their
total contribution tend to zero.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A358976.md
-/

module

public import Conjectures.MixedDigitDensity

/-! # Eldar's primorial-base digit sum has coprimality density 6/π² -/
@[expose] public section
namespace Conjectures.MixedDigit
open Filter Topology

theorem primorial_density :
    Tendsto (frequency (Nat.nth Nat.Prime)) atTop (𝓝 (6/Real.pi^2)) := by
  change Tendsto (frequency primorialRadix.r) _ _
  rw [frequency_eq]
  exact density _

#print axioms primorial_density
end Conjectures.MixedDigit
