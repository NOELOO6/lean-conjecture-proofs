/-
Granvik’s shifted Möbius sums

How does changing the shift exponent affect Granvik’s normalized double sum weighted by
the Möbius function?

Granvik’s double sum counts pairs satisfying two divisibility conditions and weights them
by the Möbius function. Its normalized value is the same for every positive shift
exponent p, including when 16 divides n. The Lean proof establishes the divisor-count and
Liouville formula and both proposed forms of the Dirichlet generating function throughout
Re(s) > 1. The headline double sum equals n times the normalized sequence displayed in
the OEIS table and programs.

For each complementary divisor pair d,e, the simultaneous congruences have gcd(d,e)
solutions in one period when this gcd divides the shift. After Möbius weighting, only gcd
1 or 2 can contribute. The local factor at every odd prime q is 1−2q⁻ˢ. At two it is
1−2·2⁻ˢ+2·4⁻ˢ. The proof derives absolute convergence from the divisor-count series and
sums the geometric correction at two. The related unweighted problem A306652 has a
previous CRT-based Lean proof.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A306653.md
-/

module

public import Conjectures.GranvikEulerProduct

@[expose] public section
/-!
# Granvik's shifted Möbius sum and its Dirichlet generating function
Source: https://oeis.org/A306653
Credit: @NOELOO6

The sequence table and the programs divide the headline double sum
by n. Both conventions are explicit below. Index i runs from zero
through n−1, so i+1 runs through the original representatives 1..n.
The membership in A056911 is exactly the odd squarefree condition.
The prime product and both forms of the correction hold on Re(s)>1.
-/
namespace Conjectures.GranvikStatement
open Finset ArithmeticFunction Complex

def headline (p n : ℕ) : ℤ := ∑ i∈range n,∑ k∈n.divisors,
  if n/k∣i+1 ∧ k∣i+1+2^p then moebius (n/k)*(n/k:ℕ)*moebius k*k else 0
def a (p n : ℕ) : ℤ := headline p n/(n:ℤ)
noncomputable def summand (p : ℕ) (s : ℂ) (n : ℕ) := (a p n:ℂ)*(n:ℂ)^(-s)
noncomputable def factor (s : ℂ) (q : Nat.Primes) := 1-2*(q.val:ℂ)^(-s)
open Conjectures.Granvik ArithmeticFunction
private theorem raw_same (p n : ℕ) : Conjectures.GranvikStatement.headline p n=raw p n := rfl
private theorem a_same (p n : ℕ) : Conjectures.GranvikStatement.a p n=total p n := by
  rw [Conjectures.GranvikStatement.a,raw_same,raw_eq]
  by_cases h : n=0
  · subst n
    simp [total]
  · exact Int.mul_ediv_cancel_left _ (by exact_mod_cast h)
private theorem series_same (p : ℕ) (s : ℂ) (n : ℕ) : Conjectures.GranvikStatement.summand p s n=term (total p) s n := by
  simp only [Conjectures.GranvikStatement.summand,a_same,term]
private theorem factor_same (s : ℂ) : Conjectures.GranvikStatement.factor s=primeFactor s := rfl

theorem main : (∀ p, 0<p → ∀ n, headline p n=(n:ℤ)*a p n ∧
      3*a p n=(n.divisors.card:ℤ)*(3*moebius n+
        if 4∣n ∧ ¬2∣n/4 ∧ Squarefree (n/4) then 2*liouville n else 0)) ∧
    (∀ p q, 0<p → 0<q → ∀ n, a p n=a q n) ∧
    (∀ p, 0<p → ∀ s : ℂ, 1<s.re →
      Summable (fun n => ‖summand p s n‖) ∧ Multipliable (factor s) ∧
      (∑' n,summand p s n)=(∏' q,factor s q)*(1+(2:ℂ)^(1-s)/(2^s-2)) ∧
      HasSum (fun j : ℕ => 1/(2*((2:ℂ)^(s-1))^(j+2))) ((2:ℂ)^(1-s)/(2^s-2))) := by
  refine ⟨?_,?_,?_⟩
  · intro p hp n
    rw [a_same,raw_same,raw_eq]
    exact ⟨rfl,published_coefficient hp n⟩
  · intro p q hp hq n
    rw [a_same,a_same,coefficient hp,coefficient hq]
  · intro p hp s hs
    simp only [series_same,factor_same]
    have b := prime_product base (by norm_num [base]) (fun h => base_mul h) base_bound hs
    refine ⟨termSummable _ (total_bound hp) hs,?_,?_,original_geometric hs⟩
    · exact (b.congr_fun (fun q => (base_factor_for_series hs q).symm)).multipliable
    · rw [product_formula hs hp,correction_closed hs]

end Conjectures.GranvikStatement
