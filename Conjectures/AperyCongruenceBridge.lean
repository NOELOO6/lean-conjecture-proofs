import Conjectures.AperyLucasCongruences
import Conjectures.AperyEight


/-!
# OEIS A228143: Hankel determinants of the Apery numbers

Source: https://oeis.org/A228143
Credit: Sudharsan Rajendiran

A228143(n) is the determinant of the `(n+1) × (n+1)` Hankel-type matrix with `(i,j)`-entry
A005259(i+j), `i, j = 0..n`, where A005259 are the Apery numbers
`Sum_{k=0..n} C(n,k)^2 C(n+k,k)^2` (offset 0). Zhi-Wei Sun conjectures: `a(n)/24^n` is always a
positive integer; similarly, if `b(n)` denotes the Hankel-type determinant with entries
A005258(i+j) (A005258(n) = `Sum_{k=0..n} C(n,k)^2 C(n+k,k)`), then `b(n)/10^n` is always a
positive integer; also, if `p` is a prime with `floor(p/10)` odd and `p` not congruent to 31 or
39 modulo 40, then `p` divides `b((p-1)/2)`. We state these three claims as a conjunction. (The
separate integrality conjecture of Peter Bala for `A(x/3)^(1/8)` has been proved, and the limit
conjecture for `a(n)^(1/n^2)` is not included.)

Conventions: determinants are over `ℤ`, with the entry at `(i, j)` given by the sequence at
`i + j` computed in `ℕ` (`(i : ℕ) + (j : ℕ)`). Positive integer quotient is written
`0 < a(n)` and `24^n ∣ a(n)`.
-/

namespace OMA.S_oeis_a228143

/-- The Apery numbers A005259. -/
def apery (n : ℕ) : ℕ := ∑ k ∈ Finset.range (n + 1), n.choose k ^ 2 * (n + k).choose k ^ 2

/-- The Apery numbers A005258. -/
def apery' (n : ℕ) : ℕ := ∑ k ∈ Finset.range (n + 1), n.choose k ^ 2 * (n + k).choose k

/-- The Hankel determinant of `f` of size `n + 1`. -/
def hankel (f : ℕ → ℕ) (n : ℕ) : ℤ :=
  Matrix.det (Matrix.of fun i j : Fin (n + 1) => (f ((i : ℕ) + (j : ℕ)) : ℤ))

end OMA.S_oeis_a228143

namespace AperyCoefficientProof

open OMA.S_oeis_a228143

private theorem first (p n : ℕ) : (apery n : ZMod p) = AperyDigits.seq p 1 n := by
  simp [apery, AperyDigits.seq, AperyDigits.term]
private theorem second (p n : ℕ) : (apery' n : ZMod p) = AperyDigits.seq p 0 n := by
  simp [apery', AperyDigits.seq, AperyDigits.term]

private theorem first_three (n : ℕ) : (apery n : ZMod 3) = (5 : ZMod 3)^n :=
  (first 3 n).trans (AperyDigits.first_mod_three n)
private theorem first_eight (n : ℕ) : (apery n : ZMod 8) = (5 : ZMod 8)^n := by
  simpa [apery] using AperyEight.apery_mod_eight n
private theorem second_five (n : ℕ) : (apery' n : ZMod 5) = (3 : ZMod 5)^n :=
  (second 5 n).trans (AperyDigits.second_mod_five n)
private theorem second_two (n : ℕ) : (apery' n : ZMod 2) = (3 : ZMod 2)^n :=
  (second 2 n).trans (AperyDigits.second_mod_two n)

private theorem step_dvd (f : ℕ → ℕ) (c p k : ℕ)
    (pow : ∀ n : ℕ, (f n : ZMod p) = (c : ZMod p)^n) :
    (p : ℤ) ∣ (f (k+1) : ℤ) - (c : ℤ)*(f k : ℤ) := by
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
  push_cast
  rw [pow, pow, pow_succ]
  ring

theorem all_congruences :
    (∀ k, (24 : ℤ) ∣ (apery (k+1) : ℤ)-5*(apery k : ℤ)) ∧
    (∀ k, (10 : ℤ) ∣ (apery' (k+1) : ℤ)-3*(apery' k : ℤ)) := by
  constructor
  · intro k
    have h3 := step_dvd apery 5 3 k first_three
    have h8 := step_dvd apery 5 8 k first_eight
    norm_num at h3 h8 ⊢
    omega
  · intro k
    have h2 := step_dvd apery' 3 2 k second_two
    have h5 := step_dvd apery' 3 5 k second_five
    norm_num at h2 h5 ⊢
    omega

end AperyCoefficientProof
