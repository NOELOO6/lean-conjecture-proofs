import Mathlib

/-!
# Nine formulas for binary row polynomials (OEIS A373183)

Mikhail Kurkov, 2024–2026. Source: https://oeis.org/A373183.
For conjecture 2 we use the suffix range corrected and proved by Julien Lecras
(https://oeis.org/A373183/a373183.pdf). For conjecture 5 the entry specifies all
nonnegative prefixes and suffixes. We retain those two quantifiers.

The row is generated directly by Kurkov's bit operators. The permutation count
A329369 uses the actual finite set of permutations. The other arrays each use
their own OEIS recurrences. The auxiliary definitions of the second-kind table,
weight and permutation count follow Sudharsan Rajendiran's A358612 translation.
Subtractions in reversed indices are grouped before truncation; powers of -1 use
parity, including when the original exponent is negative. W takes the level
as its first argument. The block formula specializes to the leading run of
ones, the following zero run and the residual suffix specified in the entry.
-/

namespace OMA.S_oeis_a373183.BinaryStirling

def wt (n : ℕ) : ℕ := (Nat.digits 2 n).count 1

def T : ℕ → ℕ → ℚ
  | _, 0 => 0
  | n, k + 1 =>
    if h : n = 0 ∨ k = 0 then
      (if n = 0 ∧ k + 1 < 3 then 1 else 0) + (if k = 0 ∧ 0 < n then 1 else 0)
    else
      (k + 1) * T (n / 2) (k + 1) + T (n / 2) k -
        (if n % 2 = 0 then (T n k + T (n / 2) k) / k else 0)
termination_by n k => (n, k)
decreasing_by
  all_goals simp_wf
  all_goals first
    | exact Prod.Lex.left _ _ (by omega)
    | exact Prod.Lex.right _ (by omega)

def A284005 : ℕ → ℕ
  | 0 => 1
  | n + 1 => (1 + wt (n + 1)) * A284005 ((n + 1) / 2)

def A341392 (n : ℕ) : ℚ := (A284005 n : ℚ) / ((1 + wt n).factorial : ℚ)

def A329369 (n : ℕ) : ℕ :=
  let m := Nat.size n + 1
  (Finset.univ.filter fun σ : Equiv.Perm (Fin m) =>
    (Finset.univ.filter fun p : Fin m => p < σ p).image (fun p => p.val + 1) = 
      ((Finset.Ico 1 m).filter fun i => n.testBit (i - 1)).image (fun i => m - i)).card

open Finset

def word : ℕ → List Bool
  | 0 => []
  | n+1 => word ((n+1)/2) ++ [decide ((n+1)%2 = 1)]

end OMA.S_oeis_a373183.BinaryStirling

namespace OMA.S_oeis_a373183.ExcedanceTable

open BinaryStirling

def tail (n : ℕ) := n - 2 ^ n.log2

def gap (n : ℕ) := n.log2 - (tail n).size

def table (n k : ℕ) : ℤ :=
  if _hn : 0 < n then
    table (tail n) (k + 1) * (k + 1 : ℤ) ^ (gap n + 1) -
      table (tail n) k * (k : ℤ) ^ (gap n + 1)
  else 1
termination_by n
decreasing_by all_goals exact Nat.sub_lt _hn (Nat.two_pow_pos _)

end OMA.S_oeis_a373183.ExcedanceTable

namespace OMA.S_oeis_a373183.BinaryRows

open Polynomial BinaryStirling ExcedanceTable Finset

noncomputable def D (P : ℚ[X]) := X * (P.comp (X + 1) - P)

noncomputable def act : List Bool → ℚ[X] → ℚ[X]
  | [], P => P
  | false :: w, P => act w (D P)
  | true :: w, P => act w (X * P)

noncomputable def row (n : ℕ) : ℚ[X] := act (word n) X

noncomputable abbrev U (i : ℕ) := ascPochhammer ℚ i

noncomputable def extended (n m : ℕ) := act (word n) (U m)

noncomputable def d (n m j : ℕ) : ℚ :=
  if j = 0 then 0 else
  if hn : n = 0 then
    if j ≤ m then (Nat.stirlingFirst m (m-j+1):ℚ) else 0
  else
    (m+1:ℚ)^gap n * d (tail n) (m+1) j -
      (m:ℚ)^(gap n+1) * d (tail n) m (j-1)
termination_by n
decreasing_by all_goals exact Nat.sub_lt (Nat.pos_of_ne_zero hn) (Nat.two_pow_pos _)

noncomputable def e (k : ℕ) : ℕ → ℕ → ℚ
  | 0, _ => 0
  | r+1, 0 => 0
  | r+1, j+1 =>
    e k r (j+1)+e k r j+
      (if j < r+1 ∧ r+1-(j+1) ≤ wt k then
        (row (2*k)).coeff (wt k+1-(r+1-(j+1))) else 0)

def sign (n : ℕ) : ℚ := (-1)^n

def signedFirst (i q : ℕ) : ℚ := sign (i-q)*(Nat.stirlingFirst i q:ℚ)

def diffSign (a b : ℕ) : ℚ := (-1)^(a+b)

def differences (s g i : ℕ) : ℚ :=
  ∑ j∈range (i+1), (-1:ℚ)^j * (i.choose j:ℚ)*((s+1:ℚ)-j)^g

def W : ℕ → ℕ → ℤ → ℚ
  | 0, _, _ => 0
  | _+1, 0, k => if k = 0 then 1 else 0
  | m+1, n+1, k => if 0 ≤ k ∧ k < n+1 then
      ((k:ℚ)+m+1)*W (m+1) n k + ((n:ℚ)+1-k)*W (m+1) n (k-1) + W m (n+1) k
    else 0
termination_by m n _ => m+n

end OMA.S_oeis_a373183.BinaryRows

namespace OMA.S_oeis_a373183

open BinaryRows BinaryStirling ExcedanceTable Polynomial Finset

/-- Kurkov’s conjecture 1. -/
def C1 : Prop := ∀ (n : ℕ) (_ : 0 < n),
    let l := 2^padicValNat 2 n
    row (2*n) = row n+row (n-l)+row (2*n-l)

/-- Kurkov’s conjecture 2. -/
def C2 : Prop := ∀ (n m q : ℕ) (_ : q < 2^m),
    (A329369 (2^m*n+q):ℚ) = 
      ∑ i ∈ Icc (padicValNat 2 (n+1)+1) (wt n+1),
        (row n).coeff i*(A329369 (2^m*(2^(i-1)-1)+q):ℚ)

/-- Kurkov’s conjecture 3. -/
def C3 : Prop := (∀ (s : ℕ),
    row (2^s-1) = X^(s+1)) ∧
    (∀ (s g t : ℕ), 0 < s → 0 < g →
    row (t+(2^s-1)*2^t.size*2^g) = 
      ∑ i∈range (s+1), C (differences s g i)*
        (if s-i = s then row (t+(2^s-1)*2^t.size) else
          ∑ l∈range (s-i+1),
            C (W (l+1) (s-l) (((s-i:ℕ):ℤ)-l))*row (t+(2^l-1)*2^t.size)))

/-- Kurkov’s conjecture 4. -/
def C4 : Prop := (∀ (n k : ℕ) (_ : 0 < k) (_ : k ≤ wt n+1),
    (row n).coeff k = d n 1 (wt n+2-k)) ∧
    (∀ (n : ℕ),
    d n 1 1 = A341392 n)

/-- Kurkov’s conjecture 5. -/
def C5 : Prop := ∀ (n k m q : ℕ) (_ : 0 < k),
    ∑ i ∈ Icc (padicValNat 2 (n+1)+1) (wt n+k),
      d n k (wt n+k+1-i)*(A329369 (2^m*(2^(i-1)-1)+q):ℚ) = 
      k.factorial*(table (2^m*n+q) k:ℚ)

/-- Kurkov’s conjecture 6. -/
def C6 : Prop := ∀ (n m j : ℕ) (_ : 0 < m) (_ : 0 < j) (_ : j ≤ wt n+m+1),
    d n m j = (extended n m).coeff (wt n+m+1-j)

/-- Kurkov’s conjecture 7. -/
def C7 : Prop := ∀ (n k : ℕ) (_ : 0 < k),
    (row n).coeff k = diffSign (wt n+1) k*
      ∑ j∈Icc 1 (wt n+3-k), signedFirst (wt n+3-j) (k+1)*T n (wt n+3-j)

/-- Kurkov’s conjecture 8. -/
def C8 : Prop := ∀ (m k q : ℕ) (_ : 0 < q),
    (row (2^m*(2*k+1))).coeff q = diffSign (wt k) q*
      ∑ i∈Icc q (wt k+2), signedFirst i q*T k i*(i:ℚ)^m

/-- Kurkov’s conjecture 9. -/
def C9 : Prop := ∀ (m k q : ℕ), 0 < q →
    (row (2^(m+1)*(2*k+1)-2)).coeff q = e k (m+wt k+1) q

theorem main : C1 ∧ C2 ∧ C3 ∧ C4 ∧ C5 ∧ C6 ∧ C7 ∧ C8 ∧ C9 := by
  sorry

end OMA.S_oeis_a373183
