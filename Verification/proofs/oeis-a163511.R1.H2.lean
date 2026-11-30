import OMAReductions.R_oeis_a163511_R1
import Mathlib

/-!
Karttunen's A163511 binary prime walk, and the language descriptions for cubes and
fifth powers in OEIS A365801 and A365802, motivate an all-exponents reduction.
The residue obstruction is checked by repeated squaring and Fermat's theorem.
-/

namespace BitPowers

open OMA.S_oeis_a163511

/-- Bertrand's postulate verifies that the finite list search always finds a larger prime. -/
private theorem nextP_spec {p : ℕ} (hp : p.Prime) : p < nextP p ∧ (nextP p).Prime := by
  obtain ⟨q, hq, hlt, hle⟩ := Nat.exists_prime_lt_and_le_two_mul p hp.ne_zero
  unfold nextP
  cases he : (List.range (2 * p + 2)).find? (fun z => decide (p < z ∧ Nat.Prime z)) with
  | none =>
    have hm : q ∈ List.range (2 * p + 2) := List.mem_range.mpr (by omega)
    have := (List.find?_eq_none.mp he) q hm
    simp [hlt, hq] at this
  | some z => simpa using List.find?_some he

/-- Prime product computed on the remaining low-first binary digits; the omitted leading 1
contributes the terminal prime. -/
private def value (p : ℕ) : List ℕ → ℕ
  | [] => p
  | b :: bs => if b = 0 then p * value p bs else value (nextP p) bs

private theorem fold_value (bits : List ℕ) (p t : ℕ) :
    let s := bits.foldl step (p, t)
    s.2 * s.1 = t * value p bits := by
  induction bits generalizing p t with
  | nil => rfl
  | cons b bs ih =>
    by_cases hb : b = 0
    · subst b
      simpa only [List.foldl_cons, step, reduceCtorEq, if_true, value, mul_assoc] using ih p (t*p)
    · simpa only [List.foldl_cons, step, if_neg hb, value] using ih (nextP p) t

private theorem value_good (bits : List ℕ) {p : ℕ} (hp : p.Prime) :
    value p bits ≠ 0 ∧ ∀ q : ℕ, q.Prime → q < p → ¬ q ∣ value p bits := by
  induction bits generalizing p with
  | nil =>
    exact ⟨hp.ne_zero, fun q hq hlt hd =>
      hlt.ne ((Nat.prime_dvd_prime_iff_eq hq hp).mp hd)⟩
  | cons b bs ih =>
    by_cases hb : b = 0
    · rw [value, if_pos hb]
      obtain ⟨hn, hfree⟩ := ih hp
      refine ⟨mul_ne_zero hp.ne_zero hn, ?_⟩
      intro q hq hlt hd
      rcases hq.dvd_mul.mp hd with hd | hd
      · exact hlt.ne ((Nat.prime_dvd_prime_iff_eq hq hp).mp hd)
      · exact hfree q hq hlt hd
    · rw [value, if_neg hb]
      obtain ⟨hlt, hprime⟩ := nextP_spec hp
      obtain ⟨hn, hfree⟩ := ih hprime
      exact ⟨hn, fun q hq hqp => hfree q hq (hqp.trans hlt)⟩

private theorem multishift {k t : ℕ} (h : Shape k t) (m : ℕ) : Shape k (2^(k*m)*t) := by
  induction m with
  | zero => simpa
  | succ m ih =>
    simpa only [Nat.mul_succ, pow_add, mul_assoc, mul_left_comm, mul_comm] using Shape.shift ih

/-- With r zeros already read at the current prime, divisibility of each remaining prime
multiplicity forces the index to belong to the binary language. -/
private theorem parse {k : ℕ} (hk : 1 < k) (bits : List ℕ) (binary : ∀ b ∈ bits, b < 2)
    {p : ℕ} (hp : p.Prime) (r : ℕ)
    (hpow : ∀ q : ℕ, p ≤ q → k ∣ (p^r * value p bits).factorization q) :
    Shape k (2^r * Nat.ofDigits 2 (bits ++ [1])) := by
  induction bits generalizing p r with
  | nil =>
    have hd := hpow p (le_refl _)
    change k ∣ (p^r*p).factorization p at hd
    rw [← pow_succ, hp.factorization_pow, Finsupp.single_eq_same] at hd
    obtain ⟨m, hm⟩ := hd
    cases m with
    | zero => omega
    | succ m =>
      have hr : r = k * m + (k-1) := by rw [Nat.mul_succ] at hm; omega
      simpa only [List.nil_append, Nat.ofDigits_singleton, mul_one, hr, pow_add] using
        multishift (Shape.base (k := k)) m
  | cons b bs ih =>
    have hb := binary b (List.mem_cons_self ..)
    have hbits : ∀ z ∈ bs, z < 2 := fun z hz => binary z (List.mem_cons_of_mem _ hz)
    by_cases hz : b = 0
    · subst b
      have htail : ∀ q : ℕ, p ≤ q → k ∣ (p^(r+1)*value p bs).factorization q := by
        intro q hq
        simpa only [value, if_true, pow_succ, mul_assoc] using hpow q hq
      simpa only [List.cons_append, Nat.ofDigits_cons, zero_add, pow_succ, mul_assoc] using
        ih hbits hp (r+1) htail
    · have hb1 : b = 1 := by omega
      subst b
      obtain ⟨hlt, hprime⟩ := nextP_spec hp
      obtain ⟨hn, hfree⟩ := value_good bs hprime
      have hmult (q : ℕ) (hq : p ≤ q) :
          k ∣ (Finsupp.single p r : ℕ →₀ ℕ) q + (value (nextP p) bs).factorization q := by
        simpa only [value, if_neg (by decide : (1:ℕ) ≠ 0),
          Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hn, hp.factorization_pow,
          Finsupp.add_apply] using hpow q hq
      have hfactor := Nat.factorization_eq_zero_of_not_dvd (hfree p hp hlt)
      have hd : k ∣ r := by simpa only [Finsupp.single_eq_same, hfactor, add_zero] using hmult p le_rfl
      have htail : ∀ q : ℕ, nextP p ≤ q →
          k ∣ ((nextP p)^0 * value (nextP p) bs).factorization q := by
        intro q hq
        have hpq : p ≠ q := (hlt.trans_le hq).ne
        simpa only [pow_zero, one_mul, Finsupp.single_eq_of_ne hpq.symm, zero_add] using
          hmult q (hlt.le.trans hq)
      have hnext : Shape k (Nat.ofDigits 2 (bs ++ [1])) := by
        simpa only [pow_zero, one_mul] using ih hbits hprime 0 htail
      obtain ⟨m, rfl⟩ := hd
      simpa only [List.cons_append, Nat.ofDigits_cons, add_comm] using
        multishift (Shape.odd hnext) m

/-- If the A163511 prime walk returns a kth power at a positive index n, then n arises
from the base 2^(k−1) by repeatedly appending a single 1 or a block of k zeros.
The descriptions for particular k were given by Antti Karttunen in OEIS A365801 and A365802. -/
theorem shape_of_power {n k x : ℕ} (hn : 0 < n) (hk : 1 < k) (h : a n = x ^ k) :
    Shape k n := by
  let bits := (Nat.digits 2 n).dropLast
  have hb : ∀ b ∈ bits, b < 2 := fun b hbit =>
    Nat.digits_lt_base (by decide) (List.dropLast_subset _ hbit)
  have hne : Nat.digits 2 n ≠ [] := Nat.digits_ne_nil_iff_ne_zero.mpr hn.ne'
  have hlast : (Nat.digits 2 n).getLast hne = 1 := by
    have hlt := Nat.digits_lt_base (by decide : 1 < 2) (List.getLast_mem hne)
    have hnz := Nat.getLast_digit_ne_zero 2 hn.ne'
    omega
  have hreconstruct : bits ++ [1] = Nat.digits 2 n := by
    change (Nat.digits 2 n).dropLast ++ [1] = Nat.digits 2 n
    rw [← hlast]
    exact List.dropLast_concat_getLast hne
  have hx : value 2 bits = x^k := by
    simpa only [a, if_neg hn.ne', fold_value, one_mul, bits] using h
  have hval (q : ℕ) (_hq : 2 ≤ q) : k ∣ ((2:ℕ)^0 * value 2 bits).factorization q := by
    simp only [pow_zero, one_mul, hx, Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul]
    exact dvd_mul_right k _
  simpa only [pow_zero, one_mul, hreconstruct, Nat.ofDigits_digits] using
    parse hk bits hb Nat.prime_two 0 hval

private theorem value_zeros (r p : ℕ) (bs : List ℕ) :
    value p (List.replicate r 0 ++ bs) = p^r * value p bs := by
  induction r with
  | zero => simp
  | succ r ih => simp only [List.replicate_succ, List.cons_append, value, if_true, ih,
      pow_succ', mul_assoc]

private theorem power_representation {n k : ℕ} (hk : 1 < k) (h : Shape k n) :
    0 < n ∧ ∀ p : ℕ, ∃ x : ℕ, value p (Nat.digits 2 n).dropLast = x^k := by
  induction h with
  | base =>
    refine ⟨by positivity, fun p => ⟨p, ?_⟩⟩
    have hb : Nat.digits 2 (2 ^ (k-1)) = List.replicate (k-1) 0 ++ [1] := by
      simpa only [mul_one, Nat.digits_of_lt 2 1 (by decide) (by decide)] using
        (Nat.digits_base_pow_mul (m := 1) (k := k-1) (by decide : 1 < 2) (by decide))
    have hpred : k-1+1 = k := by omega
    rw [hb, List.dropLast_append_cons]
    change value p (List.replicate (k-1) 0 ++ []) = p^k
    rw [value_zeros]
    change p^(k-1)*p = p^k
    rw [← pow_succ, hpred]
  | @odd t _ ih =>
    obtain ⟨ht, hpower⟩ := ih
    refine ⟨by omega, fun p => ?_⟩
    obtain ⟨x, hx⟩ := hpower (nextP p)
    refine ⟨x, ?_⟩
    have hb : Nat.digits 2 (2*t+1) = 1 :: Nat.digits 2 t := by
      rw [Nat.digits_eq_cons_digits_div (by decide) (by omega)]
      rw [show (2*t+1)%2=1 by omega, show (2*t+1)/2=t by omega]
    rw [hb, List.dropLast_cons_of_ne_nil (Nat.digits_ne_nil_iff_ne_zero.mpr ht.ne')]
    exact hx
  | @shift t _ ih =>
    obtain ⟨ht, hpower⟩ := ih
    refine ⟨by positivity, fun p => ?_⟩
    obtain ⟨x, hx⟩ := hpower p
    refine ⟨p*x, ?_⟩
    rw [Nat.digits_base_pow_mul (by decide) ht,
      List.dropLast_append_of_ne_nil (Nat.digits_ne_nil_iff_ne_zero.mpr ht.ne'),
      value_zeros, hx, mul_pow]

/-- The grammar characterizes all positive positions at which the walk returns a kth power. -/
theorem shape_iff_power {n k : ℕ} (hn : 0 < n) (hk : 1 < k) :
    Shape k n ↔ ∃ x : ℕ, a n = x^k := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := (power_representation hk h).2 2
    exact ⟨x, by simpa only [a, if_neg hn.ne', fold_value, one_mul] using hx⟩
  · rintro ⟨x, hx⟩
    exact shape_of_power hn hk hx

end BitPowers

theorem OMA.proof : OMA.R_oeis_a163511_R1.H2 := by
  intro k m hk hm
  exact BitPowers.shape_iff_power hm hk
