import OMAStatements.S_oeis_a379240

namespace A379240
open OMA.S_oeis_a379240

private theorem off_diagonal {n p : ℕ} (hp : p.Prime) :
    p ^ n.factorization p ∣
      ∑ q ∈ n.primeFactors.erase p, n.factorization q * (n / q) := by
  apply Finset.dvd_sum
  intro q hq
  obtain ⟨hqp, qmem⟩ := Finset.mem_erase.mp hq
  have hd := Nat.dvd_of_mem_primeFactors qmem
  apply dvd_mul_of_dvd_right _ _
  apply (Nat.dvd_div_iff_mul_dvd hd).mpr
  have hc := (Nat.coprime_primes hp (Nat.prime_of_mem_primeFactors qmem)).mpr hqp.symm
  simpa only [Nat.mul_comm] using (hc.pow_left _).mul_dvd_of_dvd_of_dvd (Nat.ordProj_dvd _ _) hd

theorem order_dvd_deriv_iff {n p : ℕ} (hn : 0 < n) (hp : p.Prime) :
    p ^ n.factorization p ∣ deriv n ↔ p ∣ n.factorization p := by
  by_cases hd : p ∣ n
  · have hm : p ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨hp, hd, hn.ne'⟩
    have he := (hp.dvd_iff_one_le_factorization hn.ne').mp hd
    have hquot := Nat.div_pos (Nat.le_of_dvd hn hd) hp.pos
    unfold OMA.S_oeis_a379240.deriv
    rw [← n.primeFactors.add_sum_erase _ hm, ← Nat.dvd_add_iff_left (off_diagonal hp)]
    rw [hp.pow_dvd_iff_le_factorization (Nat.mul_pos (by omega) hquot).ne',
      Nat.factorization_mul (by omega) hquot.ne', Finsupp.add_apply,
      Nat.factorization_div hd, hp.factorization, Finsupp.tsub_apply, Finsupp.single_eq_same,
      hp.dvd_iff_one_le_factorization (by omega)]
    omega
  · simp [Nat.factorization_eq_zero_of_not_dvd hd]

theorem previous_order_dvd_deriv {n p : ℕ} (hn : 0 < n) (hp : p.Prime) :
    p ^ (n.factorization p - 1) ∣ deriv n := by
  by_cases hd : p ∣ n
  · have hm : p ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨hp, hd, hn.ne'⟩
    have hquot := Nat.div_pos (Nat.le_of_dvd hn hd) hp.pos
    unfold OMA.S_oeis_a379240.deriv
    rw [← n.primeFactors.add_sum_erase _ hm]
    apply dvd_add
    · apply dvd_mul_of_dvd_right _ _
      rw [hp.pow_dvd_iff_le_factorization hquot.ne', Nat.factorization_div hd,
        hp.factorization, Finsupp.tsub_apply, Finsupp.single_eq_same]
    · exact (Nat.pow_dvd_pow p (Nat.sub_le _ _)).trans (off_diagonal hp)
  · simp [Nat.factorization_eq_zero_of_not_dvd hd]

theorem gcd_order {n p : ℕ} (hn : 0 < n) (hp : p.Prime) :
    (A085731 n).factorization p =
      n.factorization p - (if p ∣ n.factorization p then 0 else 1) := by
  have hg := Nat.gcd_pos_of_pos_left (deriv n) hn
  have hu := (Nat.factorization_le_iff_dvd hg.ne' hn.ne').mpr (Nat.gcd_dvd_left n (deriv n)) p
  have hl : n.factorization p - 1 ≤ (A085731 n).factorization p := by
    apply (hp.pow_dvd_iff_le_factorization hg.ne').mp
    exact Nat.dvd_gcd ((Nat.pow_dvd_pow p (Nat.sub_le _ _)).trans (Nat.ordProj_dvd n p))
      (previous_order_dvd_deriv hn hp)
  change (A085731 n).factorization p ≤ n.factorization p at hu
  have hfull : n.factorization p ≤ (A085731 n).factorization p ↔ p ∣ n.factorization p := by
    rw [A085731, ← hp.pow_dvd_iff_le_factorization hg.ne', Nat.dvd_gcd_iff,
      and_iff_right (Nat.ordProj_dvd _ _), order_dvd_deriv_iff hn hp]
  split_ifs with h
  · have := hfull.mpr h; omega
  · have := mt hfull.mp h; omega

theorem exponent_difference {n m p : ℕ} (hn : 0 < n) (hm : 0 < m) (hp : p.Prime)
    (h : A085731 n = A085731 m) :
    n.factorization p ≤ m.factorization p + 1 := by
  have he := congrArg (fun x : ℕ => x.factorization p) h
  change (A085731 n).factorization p = (A085731 m).factorization p at he
  rw [gcd_order hn hp, gcd_order hm hp] at he
  split_ifs at he <;> omega

/-- In a collision, both relatively prime factors remaining after cancellation are squarefree. -/
theorem squarefree_ratio {n m : ℕ} (hn : 0 < n) (hm : 0 < m)
    (h : A085731 n = A085731 m) : Squarefree (n / n.gcd m) := by
  have hg := Nat.gcd_pos_of_pos_left m hn
  have hmdiv := Nat.gcd_dvd_left n m
  apply (Nat.squarefree_iff_factorization_le_one (Nat.div_pos (Nat.le_of_dvd hn hmdiv) hg).ne').mpr
  intro p
  rw [Nat.factorization_div hmdiv, Finsupp.tsub_apply, Nat.factorization_gcd hn.ne' hm.ne',
    Finsupp.inf_apply]
  by_cases hp : p.Prime
  · have := exponent_difference hn hm hp h
    change n.factorization p - min (n.factorization p) (m.factorization p) ≤ 1
    omega
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

/-- At each prime dividing the reduced ratio, the common exponent is divisible by that prime. -/
theorem differing_prime_dvd_common_exponent {n m p : ℕ} (hn : 0 < n) (hm : 0 < m)
    (hp : p.Prime) (h : A085731 n = A085731 m)
    (hlt : m.factorization p < n.factorization p) : p ∣ m.factorization p := by
  have he := congrArg (fun x : ℕ => x.factorization p) h
  change (A085731 n).factorization p = (A085731 m).factorization p at he
  rw [gcd_order hn hp, gcd_order hm hp] at he
  by_contra hnot
  have hmz : m.factorization p ≠ 0 := fun hz => hnot (hz ▸ dvd_zero _)
  simp only [if_neg hnot] at he
  split_ifs at he <;> omega

#print axioms squarefree_ratio
#print axioms differing_prime_dvd_common_exponent
end A379240
