import Obstruction


/-!
# A083677: Define f(n, k) to be the concatenation of the first n primes, with n-1 k's inserted between the primes.

Source: https://oeis.org/A083677
-- Credit: @Dugongue (agent: Claude Code, model claude-opus-5-5)
Draft from an earlier generic agent run; audited against the source and re-checked before submission.

a(3) = -1 because f(3, k) is always a multiple of 5. For any n such that n = 1 (mod 3) and A007504(n) = 0 (mod 3), a(n) = -1 because f(n, k) is always a multiple of 3. It is my conjecture that for all other n, -1 < a(n) < n*p(n).
-/

namespace OMA.S_oeis_a083677

def digitLen (x : ℕ) : ℕ :=
  if x = 0 then 1 else (Nat.digits 10 x).length

def concat10 (x y : ℕ) : ℕ :=
  x * 10 ^ digitLen y + y

noncomputable def f : ℕ → ℕ → ℕ
  | 0, _ => 0
  | 1, _ => Nat.nth Nat.Prime 0
  | n + 2, k => concat10 (concat10 (f (n + 1) k) k) (Nat.nth Nat.Prime (n + 1))

noncomputable def sumFirstPrimes (n : ℕ) : ℕ :=
  ∑ i ∈ Finset.range n, Nat.nth Nat.Prime i


theorem same_concat (n k : ℕ) : f n k = Firoozbakht.primeConcat n k := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n _ ih =>
    change concat10 (concat10 (f (n+1) k) k) _ = Firoozbakht.append (Firoozbakht.append _ k) _
    rw [ih]
    rfl

theorem refuted_by (bad : ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime) :
    ¬ (∀ n : ℕ, 1 ≤ n → n ≠ 3 → ¬ (n%3=1 ∧ sumFirstPrimes n%3=0) →
      ∃ k : ℕ, k < n * Nat.nth Nat.Prime (n-1) ∧ Nat.Prime (f n k)) := by
  intro claim
  obtain ⟨n,npos,h3,hm,all⟩ := bad
  obtain ⟨k,_,hp⟩ := claim n npos h3 (fun h => hm h.1)
  exact all k ((same_concat n k) ▸ hp)

end OMA.S_oeis_a083677

#print axioms OMA.S_oeis_a083677.refuted_by

/-!
# OEIS A083684: no prime among the concatenations prime(1).m.prime(2).m. ... .prime(k)

Source: https://oeis.org/A083684
Credit: Sudharsan Rajendiran

A083684 lists the numbers `k` such that there is no nonnegative integer `m < k * prime(k)` for
which the concatenated decimal number `fp(k, m) = prime(1).m.prime(2).m. ... .prime(k-1).m.prime(k)`
is prime. If `k ≡ 1 (mod 3)` and 3 divides `2 + 3 + 5 + ... + prime(k)`, then `k` is in the
sequence (all `fp(k, m)` are then divisible by 3). Farideh Firoozbakht (Jun 2003) conjectures that 3 is
the only term of the sequence which is not of this form. We state: every term `k` is 3 or
satisfies `k % 3 = 1` and `3 ∣ prime(1) + ... + prime(k)`.

Conventions: `prime(i) = Nat.nth Nat.Prime (i - 1)`. Concatenation is decimal: `cat x y =
x * 10^(len y) + y`, where `len y` is the number of decimal digits of `y`, with `len 0 = 1` (so
`m = 0` contributes the digit 0). `fp m k` is defined by recursion on `k ≥ 1`. This reproduces the
listed terms up to 76.
-/

namespace OMA.S_oeis_a083684

/-- Number of decimal digits of `y` (with `len 0 = 1`). -/
def len (y : ℕ) : ℕ := max 1 (Nat.digits 10 y).length

/-- Decimal concatenation of `x` and `y`. -/
def cat (x y : ℕ) : ℕ := x * 10 ^ len y + y

/-- `fp m k = prime(1).m.prime(2).m. ... .m.prime(k)` (for `k ≥ 1`; `fp m 0 = 0` is junk). -/
noncomputable def fp (m : ℕ) : ℕ → ℕ
  | 0 => 0
  | 1 => 2
  | k + 2 => cat (cat (fp m (k + 1)) m) (Nat.nth Nat.Prime (k + 1))

/-- `k` is a term of A083684. -/
def InSeq (k : ℕ) : Prop :=
  1 ≤ k ∧ ∀ m : ℕ, m < k * Nat.nth Nat.Prime (k - 1) → ¬ (fp m k).Prime


theorem cat_eq (x y : ℕ) : cat x y = Firoozbakht.append x y := by
  simp only [cat,len,Firoozbakht.append,Firoozbakht.width_eq_max]

theorem same_concat (n k : ℕ) : fp k n = Firoozbakht.primeConcat n k := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => exact Nat.nth_prime_zero_eq_two.symm
  | more n _ ih =>
    change cat (cat (fp k (n+1)) k) _ = Firoozbakht.append (Firoozbakht.append _ k) _
    rw [ih,cat_eq,cat_eq]

theorem refuted_by (bad : ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime) :
    ¬ (∀ n : ℕ, InSeq n → n=3 ∨ (n%3=1 ∧ 3 ∣ ∑ i ∈ Finset.range n, Nat.nth Nat.Prime i)) := by
  intro claim
  obtain ⟨n,npos,h3,hm,all⟩ := bad
  have inside : InSeq n := ⟨npos,fun k _ hp => all k ((same_concat n k) ▸ hp)⟩
  rcases claim n inside with h | h
  · exact h3 h
  · exact hm h.1

end OMA.S_oeis_a083684

#print axioms OMA.S_oeis_a083684.refuted_by
