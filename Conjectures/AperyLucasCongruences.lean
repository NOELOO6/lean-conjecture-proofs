import Mathlib

namespace AperyDigits

private theorem choose_digit {p : ℕ} [Fact p.Prime] (A B a b : ℕ)
    (ha : a < p) (hb : b < p) :
    (((p*A+a).choose (p*B+b) : ℕ) : ZMod p) =
      (A.choose B : ZMod p) * (a.choose b : ZMod p) := by
  have e := (ZMod.natCast_eq_natCast_iff _ _ p).2
    (Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := p*A+a) (k := p*B+b))
  simpa [Nat.mul_add_div (Fact.out : p.Prime).pos, Nat.mul_add_mod,
    Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb, Nat.div_eq_of_lt ha, Nat.div_eq_of_lt hb,
    mul_comm (a.choose b : ZMod p)] using e

def term (p e n k : ℕ) : ZMod p := (n.choose k : ZMod p)^2 * ((n+k).choose k : ZMod p)^(e+1)
def seq (p e n : ℕ) : ZMod p := ∑ k ∈ Finset.range (n+1), term p e n k

theorem term_digit {p : ℕ} [Fact p.Prime] (e A B a b : ℕ) (ha : a < p) (hb : b < p) :
    term p e (p*A+a) (p*B+b) = term p e A B * term p e a b := by
  unfold term
  rw [choose_digit A B a b ha hb]
  by_cases h : a+b < p
  · rw [show p*A+a+(p*B+b)=p*(A+B)+(a+b) by ring, choose_digit _ B _ b h hb]
    ring
  · have hlow : a+b-p < p := by omega
    have hz : (a+b-p).choose b = 0 := Nat.choose_eq_zero_of_lt (by omega)
    have eq : p*A+a+(p*B+b)=p*(A+B+1)+(a+b-p) := by
      rw [Nat.mul_add, Nat.mul_one, Nat.mul_add]
      omega
    have low : p*1+(a+b-p)=a+b := by omega
    have lift := choose_digit (p:=p) 1 0 (a+b-p) b hlow hb
    simp only [low, Nat.mul_zero, Nat.zero_add, hz, Nat.cast_zero, mul_zero] at lift
    rw [eq, choose_digit _ B _ b hlow hb, hz, Nat.cast_zero, mul_zero, lift]
    simp

private theorem sum_blocks {R : Type*} [AddCommMonoid R] (p N : ℕ) (f : ℕ → R) :
    ∑ i ∈ Finset.range (p*N), f i =
      ∑ a ∈ Finset.range N, ∑ b ∈ Finset.range p, f (p*a+b) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Nat.mul_succ, Finset.sum_range_add, ih, Finset.sum_range_succ]

private theorem extend {p e n N : ℕ} (hn : n+1 ≤ N) :
    ∑ k ∈ Finset.range N, term p e n k = seq p e n := by
  symm
  apply Finset.sum_subset (Finset.range_mono hn)
  intro k _ hk
  have hzero := Nat.choose_eq_zero_of_lt (n := n) (k := k) (by simpa using hk)
  simp [term, hzero]

theorem seq_digit {p : ℕ} [Fact p.Prime] (e A a : ℕ) (ha : a < p) :
    seq p e (p*A+a) = seq p e A * seq p e a := by
  rw [← extend (n := p*A+a) (N := p*(A+1)) (by rw [Nat.mul_add, Nat.mul_one]; omega)]
  rw [sum_blocks]
  calc
    _ = ∑ j ∈ Finset.range (A+1), ∑ k ∈ Finset.range p,
        term p e A j * term p e a k := by
      apply Finset.sum_congr rfl
      intro j _
      apply Finset.sum_congr rfl
      intro k hk
      exact term_digit _ _ _ _ _ ha (Finset.mem_range.mp hk)
    _ = _ := by
      simp_rw [← Finset.mul_sum, extend (n:=a) (N:=p) (by omega)]
      rw [← Finset.sum_mul]
      rfl

/-- Digit values which coincide with a geometric progression imply the same law for all indices. -/
theorem power_from_digits {p : ℕ} [Fact p.Prime] (e : ℕ) (c : ZMod p)
    (base : ∀ a < p, seq p e a = c^a) (n : ℕ) : seq p e n = c^n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have pp := (Fact.out : p.Prime)
    by_cases h : n < p
    · exact base n h
    · have d : n / p < n := Nat.div_lt_self (lt_of_lt_of_le pp.pos (le_of_not_gt h)) pp.one_lt
      have r := Nat.mod_lt n pp.pos
      have split := Nat.div_add_mod n p
      rw [← split, seq_digit _ _ _ r, ih _ d, base _ r, pow_add, pow_mul, ZMod.pow_card]

theorem first_mod_three (n : ℕ) : seq 3 1 n = (5 : ZMod 3)^n := by
  apply power_from_digits
  intro a ha
  interval_cases a <;> decide

theorem second_mod_five (n : ℕ) : seq 5 0 n = (3 : ZMod 5)^n := by
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  apply power_from_digits
  intro a ha
  interval_cases a <;> decide

theorem second_mod_two (n : ℕ) : seq 2 0 n = (3 : ZMod 2)^n := by
  apply power_from_digits
  intro a ha
  interval_cases a <;> decide

end AperyDigits
