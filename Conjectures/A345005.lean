/-
An equivalent form of the odd perfect number problem

How is the odd-only equality between the two divisor sums related to the existence of an
odd perfect number?

The odd-only conjecture in A345005 holds exactly when there are no odd perfect numbers.
Using the original divisor sums, Lean factors the difference of A344998 and A344999.
Equality occurs when the number is perfect or its arithmetic derivative equals Dedekind’s
psi. For a hypothetical odd perfect number the derivative is odd and psi is even, so it
would be an extra member of the equality set. The related all-integer classification
A345003 already has a registry proof.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A345005.md
-/

module

public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Tactic

/-! # Karttunen's identities A345003 and A345005

The inherited factor is n divided by its radical. Removing it from both
the arithmetic derivative and Dedekind's psi makes the difference between
the two OEIS products factor. -/

@[expose] public section
namespace Conjectures.ArithmeticDerivativePsi
open Finset

def inherited (n : ℕ) := n / ∏ p ∈ n.primeFactors, p

def primitiveDerivative (n : ℕ) :=
  ∑ p ∈ n.primeFactors, n.factorization p * ∏ q ∈ n.primeFactors.erase p, q

def primitivePsi (n : ℕ) := ∏ p ∈ n.primeFactors, (p+1)

def arithmeticDerivative (n : ℕ) := inherited n*primitiveDerivative n
def dedekindPsi (n : ℕ) := inherited n*primitivePsi n
def sigma (n : ℕ) := ∑ d ∈ n.divisors, d

def A344998 (n : ℕ) : ℤ :=
  (primitiveDerivative n:ℤ)*((sigma n:ℤ)+dedekindPsi n-2*n)
def A344999 (n : ℕ) : ℤ :=
  (primitivePsi n:ℤ)*((sigma n:ℤ)+arithmeticDerivative n-2*n)

private lemma inherited_pos {n : ℕ} (hn : 0 < n) : 0 < inherited n := by
  have h := Nat.div_mul_cancel (Nat.prod_primeFactors_dvd n)
  by_contra! hh
  have he : inherited n=0 := by omega
  unfold inherited at he
  rw [he,zero_mul] at h
  omega

theorem factor_difference (n : ℕ) : A344998 n-A344999 n=
    ((sigma n:ℤ)-2*n)*((primitiveDerivative n:ℤ)-primitivePsi n) := by
  simp only [A344998,A344999,arithmeticDerivative,dedekindPsi,Nat.cast_mul];ring

/-- Classification of the full equality set in A345003. -/
theorem union_iff (n : ℕ) (hn : 0 < n) : A344998 n=A344999 n ↔
    n.Perfect ∨ arithmeticDerivative n=dedekindPsi n := by
  rw [←sub_eq_zero,factor_difference,mul_eq_zero,Nat.perfect_iff_sum_divisors_eq_two_mul hn]
  simp only [sub_eq_zero,arithmeticDerivative,dedekindPsi,mul_right_inj' (inherited_pos hn).ne']
  unfold sigma
  norm_cast

private lemma parity_product {s : Finset ℕ} {g e : ℕ → ℕ}
    (h : ∀ p ∈ s, g p%2=(e p+1)%2) :
    ((∏ p ∈ s, g p)%2=1 → (∑ p ∈ s,e p)%2=0) ∧
    ((∏ p ∈ s, g p)%4=2 → (∑ p ∈ s,e p)%2=1) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert p s hp ih =>
    have ⟨ho,ht⟩ := ih (fun i hi => h i (mem_insert_of_mem hi))
    have hh := h p (mem_insert_self p s)
    rw [prod_insert hp,sum_insert hp]
    have h2 := Nat.mul_mod (g p) (∏ j ∈ s,g j) 2
    have h4 := Nat.mul_mod (g p) (∏ j ∈ s,g j) 4
    generalize hu : (g p)%4=u at *
    generalize hv : (∏ j ∈ s,g j)%4=v at *
    have hub : u < 4 := hu ▸ Nat.mod_lt _ (by decide)
    have hvb : v < 4 := hv ▸ Nat.mod_lt _ (by decide)
    interval_cases u <;> interval_cases v <;> simp_all <;> omega

private lemma odd_primitive_derivative (n : ℕ) (hn : Odd n) (hp : n.Perfect) :
    primitiveDerivative n%2=1 := by
  have hpodd (p : ℕ) (h : p ∈ n.primeFactors) : p ≡ 1 [MOD 2] := by
    have hu := hn.of_dvd_nat (Nat.dvd_of_mem_primeFactors h)
    exact Nat.odd_iff.mp hu
  let g (p : ℕ) := ∑ j ∈ range (n.factorization p+1), p^j
  have hpar (p : ℕ) (h : p ∈ n.primeFactors) : g p%2=(n.factorization p+1)%2 := by
    have hh := Nat.ModEq.sum (s:=range (n.factorization p+1)) (f:=fun i => p^i) (g:=fun _ => 1)
      (fun i _ => by simpa using (hpodd p h).pow i)
    simpa [g,Nat.ModEq] using hh
  have hsig := (Nat.perfect_iff_sum_divisors_eq_two_mul hp.2).mp hp
  rw [Nat.sum_divisors hp.2.ne'] at hsig
  have hs : (∏ p ∈ n.primeFactors,g p)%4=2 := by
    change (∏ p ∈ n.primeFactors, ∑ j ∈ range (n.factorization p+1),p^j)%4=2
    rw [hsig];have := Nat.odd_iff.mp hn;omega
  have he := (parity_product hpar).2 hs
  have hd : primitiveDerivative n ≡ ∑ p ∈ n.primeFactors,n.factorization p [MOD 2] := by
    apply Nat.ModEq.sum
    intro p _
    have hm := Nat.ModEq.prod_one (s:=n.primeFactors.erase p) (f:=id)
      (fun q h => hpodd q (mem_of_mem_erase h))
    simpa using (Nat.ModEq.refl (n.factorization p)).mul hm
  exact Eq.trans hd he

private lemma even_primitive_psi (n : ℕ) (hn : Odd n) (hp : n.Perfect) : 2 ∣ primitivePsi n := by
  have hn1 : n ≠ 1 := by rintro rfl;norm_num [Nat.Perfect] at hp
  obtain ⟨p,hp',hpd⟩ := Nat.exists_prime_and_dvd hn1
  have he := Nat.odd_iff.mp (hn.of_dvd_nat hpd)
  exact dvd_trans (by omega : 2 ∣ p+1)
    (Finset.dvd_prod_of_mem (fun p : ℕ => p+1) (Nat.mem_primeFactors.mpr ⟨hp',hpd,hp.2.ne'⟩))

theorem odd_perfect_separate (n : ℕ) (hn : Odd n) (hp : n.Perfect) :
    arithmeticDerivative n ≠ dedekindPsi n := by
  intro hh
  have he := Nat.eq_of_mul_eq_mul_left (inherited_pos hp.2) hh
  have h1 := odd_primitive_derivative n hn hp
  have h2 := even_primitive_psi n hn hp
  omega

/-- The odd-only set equality in A345005 is equivalent to the odd perfect
number problem. An odd perfect number would be an explicit extra member. -/
theorem odd_equality_iff_no_odd_perfect :
    (∀ n : ℕ, Odd n → (A344998 n=A344999 n ↔ arithmeticDerivative n=dedekindPsi n)) ↔
      ¬ ∃ n : ℕ, Odd n ∧ n.Perfect := by
  constructor
  · rintro h ⟨n,ho,hp⟩
    exact odd_perfect_separate n ho hp ((h n ho).mp ((union_iff n hp.2).mpr (Or.inl hp)))
  · intro h n ho
    rw [union_iff n (by have := Nat.odd_iff.mp ho;omega)]
    exact or_iff_right (fun hp => h ⟨n,ho,hp⟩)

private def rad (n : ℕ) := ∏ p ∈ n.primeFactors,p

private lemma rad_pos (n : ℕ) : 0 < rad n :=
  Finset.prod_pos (fun p h => (Nat.prime_of_mem_primeFactors h).pos)

private lemma scale (n : ℕ) : inherited n*rad n=n := Nat.div_mul_cancel (Nat.prod_primeFactors_dvd n)

/-- The usual prime-divisor formula for the arithmetic derivative. -/
theorem derivative_formula (n : ℕ) :
    arithmeticDerivative n=∑ p ∈ n.primeFactors, n.factorization p*(n/p) := by
  rw [arithmeticDerivative,primitiveDerivative,mul_sum]
  apply sum_congr rfl
  intro p hp
  have hpos := (Nat.prime_of_mem_primeFactors hp).pos
  have hr : (∏ q ∈ n.primeFactors.erase p,q)*p=rad n := prod_erase_mul _ id hp
  have hh : n/p=inherited n*(∏ q ∈ n.primeFactors.erase p,q) := by
    apply Nat.div_eq_of_eq_mul_left hpos
    rw [mul_assoc,hr,scale]
  rw [hh];ring

/-- The Euler product for Dedekind's psi. -/
theorem psi_formula (n : ℕ) (hn : n ≠ 0) :
    dedekindPsi n=∏ p ∈ n.primeFactors, p^(n.factorization p-1)*(p+1) := by
  have h : (∏ p ∈ n.primeFactors,p^(n.factorization p-1))*rad n=n := by
    rw [rad,←Finset.prod_mul_distrib]
    conv_rhs => rw [←Nat.prod_factorization_pow_eq_self hn]
    change _=∏ p ∈ n.primeFactors,p^(n.factorization p)
    apply prod_congr rfl
    intro p hp
    have ht : 0 < n.factorization p := Nat.pos_of_ne_zero (Finsupp.mem_support_iff.mp hp)
    rw [←pow_succ, Nat.sub_add_cancel ht]
  have hh := Nat.eq_of_mul_eq_mul_right (rad_pos n) ((scale n).trans h.symm)
  rw [dedekindPsi,hh,primitivePsi,Finset.prod_mul_distrib]

private lemma rad_divisors (n : ℕ) (hn : n ≠ 0) :
    n.divisors.filter Squarefree=(rad n).divisors := by
  have hsq : Squarefree (rad n) := by
    refine Finset.squarefree_prod_of_pairwise_isCoprime (fun p hp q hq hpq => ?_)
      (fun p hp => (Nat.prime_of_mem_primeFactors hp).squarefree)
    change IsRelPrime p q
    rw [←Nat.coprime_iff_isRelPrime]
    exact (Nat.coprime_primes (Nat.prime_of_mem_primeFactors hp) (Nat.prime_of_mem_primeFactors hq)).mpr hpq
  ext d
  simp only [mem_filter,Nat.mem_divisors,hn,ne_eq,(rad_pos n).ne',not_false_eq_true,and_true]
  constructor
  · rintro ⟨hd,hs⟩
    rw [←Nat.prod_primeFactors_of_squarefree hs]
    exact Finset.prod_dvd_prod_of_subset _ _ id (Nat.primeFactors_mono hd hn)
  · intro hd
    exact ⟨hd.trans (Nat.prod_primeFactors_dvd n),hsq.squarefree_of_dvd hd⟩

theorem squarefree_divisor_sum (n : ℕ) (hn : n ≠ 0) :
    ∑ d ∈ n.divisors.filter Squarefree,d=primitivePsi n := by
  rw [Nat.sum_divisors_filter_squarefree hn,Nat.factors_eq,primitivePsi,Finset.prod_add_one]
  simp only [List.toFinset_coe,Nat.toFinset_factors]
  apply sum_congr rfl
  intro t _
  rw [Finset.prod_eq_multiset_prod,Multiset.map_id']

private lemma weighted (n : ℕ) (hn : n ≠ 0) :
    (∑ d ∈ n.divisors, if Squarefree (n/d) then d else 0)=dedekindPsi n := by
  have hh := Nat.sum_div_divisors n (fun d => if Squarefree d then n/d else 0)
  have hl : (∑ d ∈ n.divisors,if Squarefree (n/d) then n/(n/d) else 0)=
      ∑ d ∈ n.divisors,if Squarefree (n/d) then d else 0 := by
    apply sum_congr rfl
    intro d hd
    rw [Nat.div_div_self (Nat.dvd_of_mem_divisors hd) hn]
  change (∑ d ∈ n.divisors,if Squarefree (n/d) then n/(n/d) else 0)=_ at hh
  rw [hl] at hh
  rw [hh,←Finset.sum_filter,rad_divisors n hn]
  rw [dedekindPsi,←squarefree_divisor_sum n hn,rad_divisors n hn]
  rw [←Nat.sum_div_divisors (rad n) (fun x => x),mul_sum]
  apply sum_congr rfl
  intro d hd
  change n/d=inherited n*(rad n/d)
  conv_lhs => rw [←scale n]
  exact Nat.mul_div_assoc _ (Nat.dvd_of_mem_divisors hd)

theorem proper_divisor_formula (n : ℕ) (hn : n ≠ 0) :
    ((∑ d ∈ n.properDivisors, (d+if Squarefree (n/d) then d else 0) : ℕ):ℤ)=
      (sigma n:ℤ)+dedekindPsi n-2*n := by
  have h := weighted n hn
  have hs : n+∑ d ∈ n.properDivisors,d=sigma n := by
    rw [sigma,←Nat.insert_self_properDivisors hn,sum_insert Nat.self_notMem_properDivisors]
  rw [←Nat.insert_self_properDivisors hn,sum_insert Nat.self_notMem_properDivisors,
    Nat.div_self (Nat.pos_of_ne_zero hn),if_pos squarefree_one] at h
  rw [Finset.sum_add_distrib]
  omega

namespace OEIS


/-- The arithmetic derivative A003415: `ad n = ∑_{p | n prime} v_p(n) * (n / p)`. -/
def ad (n : ℕ) : ℕ :=
  ∑ p ∈ n.primeFactors, n.factorization p * (n / p)

/-- The Dedekind psi function A001615: `psi n = ∏_{p^e ∥ n} p^(e-1) * (p + 1)`. -/
def psi (n : ℕ) : ℕ :=
  ∏ p ∈ n.primeFactors, p ^ (n.factorization p - 1) * (p + 1)

/-- A003557(n) = n / rad(n), where rad(n) is the product of the distinct primes dividing `n`. -/
def A003557 (n : ℕ) : ℕ :=
  n / ∏ p ∈ n.primeFactors, p

/-- A342001(n) = A003415(n) / A003557(n). -/
def A342001 (n : ℕ) : ℕ :=
  ad n / A003557 n

/-- A344753(n) = ∑_{d | n, d < n} (d + [n/d squarefree] * d). -/
def A344753 (n : ℕ) : ℕ :=
  ∑ d ∈ n.properDivisors, (d + if Squarefree (n / d) then d else 0)

/-- A344998(n) = A342001(n) * A344753(n). -/
def A344998 (n : ℕ) : ℤ :=
  (A342001 n : ℤ) * (A344753 n : ℤ)

/-- A048250(n): the sum of the squarefree divisors of `n`. -/
def A048250 (n : ℕ) : ℕ :=
  ∑ d ∈ n.divisors.filter Squarefree, d

/-- A345001(n) = sigma(n) + A003415(n) - 2n, as an integer. -/
def A345001 (n : ℕ) : ℤ :=
  (ArithmeticFunction.sigma 1 n : ℤ) + (ad n : ℤ) - 2 * (n : ℤ)

/-- A344999(n) = A048250(n) * A345001(n). -/
def A344999 (n : ℕ) : ℤ :=
  (A048250 n : ℤ) * A345001 n


/-- Exact reduction using the divisor-sum and Euler-product definitions of
the registered A345005 statement (formalization by Sudharsan Rajendiran). -/
theorem statement_iff_no_odd_perfect :
    (∀ n : ℕ, Odd n → (ad n=psi n ↔ A344998 n=A344999 n)) ↔
      ¬ ∃ n : ℕ, Odd n ∧ n.Perfect := by
  rw [←odd_equality_iff_no_odd_perfect]
  apply forall_congr'
  intro n
  apply imp_congr_right
  intro ho
  have hn : 0 < n := by have := Nat.odd_iff.mp ho;omega
  have had : ad n=arithmeticDerivative n := (derivative_formula n).symm
  have hpsi : psi n=dedekindPsi n := (psi_formula n hn.ne').symm
  have hd : A342001 n=primitiveDerivative n := by
    change ad n / inherited n=_
    rw [had,arithmeticDerivative,Nat.mul_div_cancel_left _ (inherited_pos hn)]
  have h1 : A344998 n=Conjectures.ArithmeticDerivativePsi.A344998 n := by
    unfold A344998 Conjectures.ArithmeticDerivativePsi.A344998
    rw [hd];congr 1
    exact proper_divisor_formula n hn.ne'
  have h2 : A344999 n=Conjectures.ArithmeticDerivativePsi.A344999 n := by
    unfold A344999 A345001 Conjectures.ArithmeticDerivativePsi.A344999 A048250
    rw [squarefree_divisor_sum n hn.ne',had,ArithmeticFunction.sigma_one_apply]
    rfl
  rw [had,hpsi,h1,h2]
  tauto
end OEIS

end Conjectures.ArithmeticDerivativePsi
