import OMAStatements.S_oeis_a018894

namespace CornethCounterexample
open OMA.S_oeis_a018894 ArithmeticFunction

def loc (p : ℕ) : ℕ → ℚ
  | 0 => 1
  | e+1 => (∑ i ∈ Finset.range (e+2), p^i : ℕ) / (p^e*(p-1) : ℕ)

theorem ratio_pow {p : ℕ} (hp : p.Prime) (e : ℕ) : ratio (p^e) = loc p e := by
  cases e with
  | zero => simp [ratio,loc]
  | succ e =>
    unfold ratio
    rw [sigma_one_apply_prime_pow hp, Nat.totient_prime_pow_succ hp]
    rfl

theorem ratio_mul {n m : ℕ} (h : n.Coprime m) : ratio (n*m) = ratio n * ratio m := by
  unfold ratio
  rw [isMultiplicative_sigma.map_mul_of_coprime h,Nat.totient_mul h]
  push_cast
  ring

abbrev Factor := ℕ × ℕ
def value : List Factor → ℕ
  | [] => 1
  | (p,e)::s => p^e * value s
def score : List Factor → ℚ
  | [] => 1
  | (p,e)::s => loc p e * score s
def valid : List Factor → Bool
  | [] => true
  | (p,e)::s => decide p.Prime && decide ((p^e).Coprime (value s)) && valid s

theorem evaluate (s : List Factor) (h : valid s = true) : ratio (value s) = score s := by
  induction s with
  | nil => simp [value,score,ratio]
  | cons a s ih =>
    obtain ⟨p,e⟩ := a
    simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at h
    rw [value,score,ratio_mul h.1.2,ratio_pow h.1.1,ih h.2]

abbrev Entry := ℕ × List Factor × List Factor
def entries : List Entry := [
  (2, [(2,16), (3,10), (11,4), (277,2)], [(2,19), (3,11), (11,5), (277,1)]),
  (3, [(2,17), (3,9), (19,4)], [(2,18), (3,11), (19,3)]),
  (5, [(3,10), (5,6), (19,4)], [(3,11), (5,7), (19,3)]),
  (7, [(3,10), (7,5), (11,4), (277,2)], [(3,11), (7,6), (11,5), (277,1)]),
  (19, [(2,17), (3,10), (19,3), (277,2)], [(2,19), (3,11), (19,4), (277,1)]),
  (47, [(2,17), (3,10), (11,4), (19,4), (47,2), (277,2)], [(2,18), (3,11), (11,5), (19,3), (47,3), (277,1)]),
  (277, [(3,10), (19,4), (47,3), (277,1)], [(3,11), (19,3), (47,2), (277,2)]),
  (77153, [(3,10), (19,4), (47,3), (277,2), (77153,0)], [(3,11), (19,3), (47,2), (277,1), (77153,1)])]

def rowCheck (x : Entry) : Bool :=
  valid x.2.1 && valid x.2.2 && decide (0 < value x.2.2) &&
  decide (value x.2.2 < value x.2.1) && decide (score x.2.1 ≤ score x.2.2)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table : entries.all rowCheck = true := by
  norm_num [entries, rowCheck, valid, value, score, loc, Finset.sum_range_succ, Nat.Coprime]

/-- Each tabulated parent has an explicit smaller competing integer with the
same complementary factor. The coprimality hypotheses express that the table
contains the full exponents of all changed primes. -/
theorem eliminates (x : Entry) (hx : x ∈ entries) (c : ℕ) (hc : 0<c)
    (hbefore : c.Coprime (value x.2.1)) (hafter : c.Coprime (value x.2.2)) :
    ¬IsRecord (c * value x.2.1) := by
  have h := List.all_eq_true.mp table x hx
  simp only [rowCheck,Bool.and_eq_true,decide_eq_true_eq] at h
  rintro ⟨_,hr⟩
  have hlt := hr (c*value x.2.2) (Nat.mul_pos hc h.1.1.2) (Nat.mul_lt_mul_of_pos_left h.1.2 hc)
  rw [ratio_mul hafter,ratio_mul hbefore,evaluate _ h.1.1.1.2,evaluate _ h.1.1.1.1] at hlt
  have zn : 0 ≤ ratio c := by unfold ratio; positivity
  exact (not_lt_of_ge (mul_le_mul_of_nonneg_left h.2 zn)) hlt

end CornethCounterexample

