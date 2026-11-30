import OMAStatements.S_oeis_a379240

namespace A379240
open OMA.S_oeis_a379240

private lemma pr_prime (k : ℕ) : (pr k).Prime := Nat.prime_nth_prime _
private lemma rank_pr (k : ℕ) : Nat.count Nat.Prime (pr k) = k :=
  Nat.count_nth fun hf => (Nat.infinite_setOfPred_prime hf).elim
private lemma pr_inj : Function.Injective pr :=
  (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective
private lemma psucc (k : ℕ) : P (k+1) = P k * pr k := Finset.prod_range_succ _ _
private lemma ppos (k : ℕ) : 0 < P k :=
  Finset.prod_pos fun i _ => (pr_prime i).pos
private lemma index_le_weight (k : ℕ) : k + 1 ≤ P k := by
  induction k with
  | zero => simp [P]
  | succ k ih =>
    rw [psucc]
    have := (pr_prime k).two_le
    have := ppos k
    nlinarith

private noncomputable def code (f : ℕ → ℕ) (b : ℕ) := ∑ i ∈ Finset.range b, f i * P i

private lemma prefix_bounded {f : ℕ → ℕ} (hf : ∀ i, f i < pr i) (k : ℕ) :
    code f k < P k := by
  induction k with
  | zero => simp [code, P]
  | succ k ih =>
    change code f k.succ < P k.succ
    rw [show code f k.succ = code f k + f k * P k from Finset.sum_range_succ _ _, psucc]
    have hf' := hf k
    have hp := ppos k
    nlinarith [Nat.mul_le_mul_right (P k) (Nat.succ_le_of_lt hf')]

private lemma extend_code {f : ℕ → ℕ} {k b : ℕ} (h : k ≤ b) :
    ∃ t, code f b = code f k + P k * t := by
  induction b, h using Nat.le_induction with
  | base => exact ⟨0, by simp⟩
  | succ b h ih =>
    obtain ⟨t, ht⟩ := ih
    have hw : P k ∣ P b := Finset.prod_dvd_prod_of_subset _ _ _ (Finset.range_mono h)
    obtain ⟨z, hz⟩ := hw
    refine ⟨t + f b * z, ?_⟩
    rw [show code f (b+1) = code f b + f b * P b from Finset.sum_range_succ _ _, ht, hz]
    ring

private lemma digit {f : ℕ → ℕ} (hf : ∀ i, f i < pr i) {k b : ℕ} (h : k < b) :
    code f b / P k % pr k = f k := by
  obtain ⟨t, ht⟩ := extend_code (f := f) (Nat.succ_le_of_lt h)
  have he : code f b = code f k + P k * (f k + pr k * t) := by
    rw [ht, show code f (k+1) = code f k + f k * P k from Finset.sum_range_succ _ _, psucc]
    ring
  rw [he, Nat.add_mul_div_left _ _ (ppos _), Nat.div_eq_of_lt (prefix_bounded hf k),
    zero_add, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (hf k)]

private lemma factors_in_image {n b : ℕ} (hb : n < b) :
    n.primeFactors ⊆ (Finset.range b).image pr := by
  intro p hp
  have hp' := Nat.prime_of_mem_primeFactors hp
  have hpn := Nat.le_of_dvd (Nat.mem_primeFactors.mp hp).2.2.bot_lt (Nat.dvd_of_mem_primeFactors hp)
  refine Finset.mem_image.mpr ⟨Nat.count Nat.Prime p, Finset.mem_range.mpr ?_, Nat.nth_count hp'⟩
  exact lt_of_le_of_lt (Nat.count_le _ |>.trans hpn) hb

private lemma exponent_zero {n p : ℕ} (h : p ∉ n.primeFactors) : n.factorization p = 0 := by
  exact Finsupp.notMem_support_iff.mp h

private lemma log_eq_code {n b : ℕ} (hb : n < b) :
    A276085 n = code (fun i => n.factorization (pr i)) b := by
  unfold A276085 code
  rw [Finset.sum_subset (factors_in_image hb)
    (fun p _ hp => by rw [exponent_zero hp, zero_mul]), Finset.sum_image pr_inj.injOn]
  simp only [rank_pr]

theorem exp_log_of_carry_free {n : ℕ} (hn : 0 < n) (h : InA048103 n) :
    A276086 (A276085 n) = n := by
  let b := n + A276085 n + 2
  have hnb : n < b := by dsimp [b]; omega
  have hlog := log_eq_code hnb
  have hf (i : ℕ) : n.factorization (pr i) < pr i := by
    by_cases hm : pr i ∈ n.primeFactors
    · exact h _ hm
    · rw [exponent_zero hm]
      exact (pr_prime _).pos
  have hcover : n.primeFactors ⊆ (Finset.range (A276085 n + 1)).image pr := by
    intro p hp
    have hp' := Nat.prime_of_mem_primeFactors hp
    let k := Nat.count Nat.Prime p
    have hpk : pr k = p := Nat.nth_count hp'
    have hfpos := (hp'.dvd_iff_one_le_factorization hn.ne').mp (Nat.dvd_of_mem_primeFactors hp)
    have ht : n.factorization p * P k ≤ A276085 n :=
      Finset.single_le_sum (f := fun q => n.factorization q * P (Nat.count Nat.Prime q))
        (fun _ _ => Nat.zero_le _) hp
    have hk := index_le_weight k
    refine Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr ?_, hpk⟩
    nlinarith
  unfold A276086
  change (∏ i ∈ Finset.range (A276085 n + 1), pr i ^ ((A276085 n / P i) % pr i)) = n
  calc
    _ = ∏ i ∈ Finset.range (A276085 n + 1), pr i ^ n.factorization (pr i) := by
      apply Finset.prod_congr rfl
      intro i hi
      rw [hlog, digit hf (k := i) (by have := Finset.mem_range.mp hi; dsimp [b]; omega)]
    _ = ∏ p ∈ n.primeFactors, p ^ n.factorization p := by
      rw [Finset.prod_subset hcover (fun p _ hp => by rw [exponent_zero hp, pow_zero]),
        Finset.prod_image pr_inj.injOn]
    _ = n := (Nat.prod_primeFactors_pow_factorization hn.ne').symm

theorem FEq_implies_triples {n m : ℕ} (hn : 0 < n) (hm : 0 < m) (h : FEq n m) :
    OMA.S_oeis_a379240.deriv n = OMA.S_oeis_a379240.deriv m ∧
    A085731 n = A085731 m ∧ A376418 n = A376418 m := by
  rcases h with ⟨hc, hd, h1, h2⟩ | ⟨_, _, rfl⟩
  · exact ⟨h1, h2, by simp [A376418, exp_log_of_carry_free hn hc, exp_log_of_carry_free hm hd]⟩
  · exact ⟨rfl, rfl, rfl⟩

private lemma log_mul {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    A276085 (a*b) = A276085 a + A276085 b := by
  let f := fun p e : ℕ => e * P (Nat.count Nat.Prime p)
  change (a*b).factorization.sum f = a.factorization.sum f + b.factorization.sum f
  rw [Nat.factorization_mul ha.ne' hb.ne']
  exact Finsupp.sum_add_index' (by simp [f]) (by simp [f, add_mul])

private lemma log_prime_power {p : ℕ} (hp : p.Prime) (e : ℕ) :
    A276085 (p ^ e) = e * P (Nat.count Nat.Prime p) := by
  change (p ^ e).factorization.sum (fun q v => v * P (Nat.count Nat.Prime q)) = _
  rw [hp.factorization_pow]
  simp

private lemma next_lt_power (k : ℕ) : pr (k+1) < pr k ^ pr k := by
  let p := pr k
  have hp := pr_prime k
  obtain ⟨q, hq, hpq, hqp⟩ := Nat.exists_prime_lt_and_le_two_mul p hp.ne_zero
  have hr : pr (Nat.count Nat.Prime q) = q := Nat.nth_count hq
  have hi : k < Nat.count Nat.Prime q :=
    (Nat.nth_lt_nth Nat.infinite_setOfPred_prime).mp (by change pr k < pr _; rwa [hr])
  have hnext : pr (k+1) ≤ q := hr ▸ (Nat.nth_le_nth Nat.infinite_setOfPred_prime).mpr hi
  have hne : q ≠ 2 * p := by
    intro he
    apply Nat.not_prime_mul (by decide : 2 ≠ 1) hp.ne_one
    simpa [he] using hq
  have hl : 2 * p ≤ p ^ 2 := by have := hp.two_le; change 2 ≤ p at this; nlinarith
  exact lt_of_le_of_lt hnext ((hqp.lt_of_ne hne).trans_le (hl.trans (Nat.pow_le_pow_right hp.pos hp.two_le)))

private lemma carry_descent {n : ℕ} (hn : 0 < n) (h : ¬ InA048103 n) :
    ∃ m, 0 < m ∧ m < n ∧ A276085 m = A276085 n := by
  unfold InA048103 at h
  push Not at h
  obtain ⟨p, hpm, he⟩ := h
  have hp := Nat.prime_of_mem_primeFactors hpm
  let k := Nat.count Nat.Prime p
  have hr : pr k = p := Nat.nth_count hp
  have hd := (hp.pow_dvd_iff_le_factorization hn.ne').mpr he
  obtain ⟨a, ha⟩ := hd
  have ha' : 0 < a := by
    by_contra! hz
    have ha0 : a = 0 := by omega
    rw [ha0, Nat.mul_zero] at ha
    omega
  let q := pr (k+1)
  have hq : q.Prime := pr_prime _
  have hlt : q < p^p := by simpa only [hr] using next_lt_power k
  refine ⟨q*a, Nat.mul_pos hq.pos ha', ?_, ?_⟩
  · rw [ha]; exact (Nat.mul_lt_mul_right ha').mpr hlt
  · rw [ha, log_mul hq.pos ha', log_mul (Nat.pow_pos hp.pos) ha', log_prime_power hp]
    congr 1
    calc
      A276085 q = A276085 (q^1) := by rw [pow_one]
      _ = 1 * P (Nat.count Nat.Prime q) := log_prime_power hq _
      _ = p * P k := by rw [one_mul, show Nat.count Nat.Prime q = k+1 from rank_pr _, psucc, hr, mul_comm]

theorem normalization_le (n : ℕ) (hn : 0 < n) : A276086 (A276085 n) ≤ n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hc : InA048103 n
    · exact (exp_log_of_carry_free hn hc).le
    · obtain ⟨m, hm, hmn, he⟩ := carry_descent hn hc
      rw [← he]
      exact (ih m hmn hm).trans hmn.le

theorem gap_zero_iff {n : ℕ} (hn : 0 < n) : A376418 n = 0 ↔ InA048103 n := by
  refine ⟨fun hz => ?_, fun hc => by simp [A376418, exp_log_of_carry_free hn hc]⟩
  by_contra hc
  obtain ⟨m, hm, hmn, he⟩ := carry_descent hn hc
  have hle := normalization_le m hm
  rw [he] at hle
  unfold A376418 at hz
  omega

theorem root_iff_positive_gap_injective :
    (type_of% @OMA.S_oeis_a379240.main) ↔
      ∀ i j : ℕ, 0 < i → 0 < j → 0 < A376418 i →
        OMA.S_oeis_a379240.deriv i = OMA.S_oeis_a379240.deriv j →
        A085731 i = A085731 j → A376418 i = A376418 j → i = j := by
  constructor
  · intro h i j hi hj hg hd hh he
    rcases (h i j hi hj).mpr ⟨hd, hh, he⟩ with ⟨hc, _⟩ | ⟨_, _, rfl⟩
    · have := (gap_zero_iff hi).mpr hc
      omega
    · rfl
  · intro h i j hi hj
    refine ⟨FEq_implies_triples hi hj, ?_⟩
    rintro ⟨hd, hh, he⟩
    by_cases hz : A376418 i = 0
    · exact Or.inl ⟨(gap_zero_iff hi).mp hz, (gap_zero_iff hj).mp (he ▸ hz), hd, hh⟩
    · have hc := mt (gap_zero_iff hi).mpr hz
      have heq := h i j hi hj (by omega) hd hh he
      subst j
      exact Or.inr ⟨hc, hc, rfl⟩

#print axioms root_iff_positive_gap_injective
end A379240
