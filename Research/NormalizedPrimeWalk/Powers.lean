module

public import Binary
public import Cases

@[expose] public section

namespace NormalizedWalk

open OMA.S_oeis_a364297
open BitPowers

/-- Divisibility of every prime multiplicity by k. -/
def Multiplicities (k n : ℕ) : Prop := ∀ p : ℕ, k ∣ n.factorization p

private theorem shifted_factors (n q : ℕ) :
    (shift n).factorization q =
      ∑ p ∈ n.primeFactors, if up p = q then n.factorization p else 0 := by
  have hprime (p : ℕ) : (up p).Prime := Nat.prime_nth_prime _
  change (∏ p ∈ n.primeFactors, (up p)^(n.factorization p)).factorization q = _
  rw [Nat.factorization_prod (S := n.primeFactors) (g := fun p => (up p)^(n.factorization p))
    (fun p _ => pow_ne_zero _ (hprime p).ne_zero)]
  simp only [Finsupp.finsetSum_apply]
  apply Finset.sum_congr rfl
  intro p _
  rw [(hprime p).factorization_pow, Finsupp.single_apply]

private theorem shifted_at_prime (n : ℕ) {p : ℕ} (hp : p.Prime) :
    (shift n).factorization (up p) = n.factorization p := by
  rw [shifted_factors, Finset.sum_eq_single p, if_pos rfl]
  · intro q hq hqp
    apply if_neg
    intro heq
    have hi := Nat.nth_injective Nat.infinite_setOfPred_prime heq
    exact hqp (Nat.count_injective (Nat.prime_of_mem_primeFactors hq) hp (Nat.add_right_cancel hi))
  · intro hn
    have he : n.factorization p = 0 := Finsupp.notMem_support_iff.mp
      (show p ∉ n.factorization.support from hn)
    simp [he]

theorem multiplicities_shift_iff {k n : ℕ} :
    Multiplicities k (shift n) ↔ Multiplicities k n := by
  constructor
  · intro h p
    by_cases hp : p.Prime
    · simpa only [shifted_at_prime n hp] using h (up p)
    · simp [Nat.factorization_eq_zero_of_not_prime _ hp]
  · intro h q
    rw [shifted_factors]
    apply Finset.dvd_sum
    intro p hp
    split
    · exact h p
    · simp

theorem multiplicities_b_iff {k n : ℕ} : Multiplicities k (b n) ↔ Multiplicities k n := by
  have hx : ∃ i : ℕ, shift^[i] (b n) = n := Nat.sInf_mem
    (s := {z : ℕ | ∃ i : ℕ, shift^[i] z = n}) ⟨n, 0, rfl⟩
  obtain ⟨i, hi⟩ := hx
  have heq (x j : ℕ) : Multiplicities k (shift^[j] x) ↔ Multiplicities k x := by
    induction j with
    | zero => rfl
    | succ j ih => rw [Function.iterate_succ_apply', multiplicities_shift_iff, ih]
  have h := (heq (b n) i).symm
  simpa only [hi] using h

private theorem zeros_block {k t : ℕ} (h : Shape k t) (b : ℕ) : Shape k (2^(k*b)*t) := by
  induction b with
  | zero => simpa using h
  | succ b ih =>
    simpa only [Nat.mul_succ, pow_add, mul_assoc, mul_left_comm, mul_comm] using ih.shift

private theorem parse_multiplicities {n k : ℕ} (hn : 0 < n) (hk : 1 < k) (r : ℕ)
    (h : Multiplicities k (2^r*g n)) : Shape k (2^r*n) := by
  induction n using Nat.strong_induction_on generalizing r with
  | h n ih =>
    by_cases h1 : n=1
    · subst n
      have hdiv := h 2
      rw [show g 1=2 by rw [g], ← pow_succ, Nat.prime_two.factorization_pow,
        Finsupp.single_eq_same] at hdiv
      obtain ⟨v, hv⟩ := hdiv
      cases v with
      | zero => omega
      | succ v =>
        have hr : r=k*v+(k-1) := by rw [Nat.mul_succ] at hv; omega
        simpa only [hr, pow_add, mul_one] using zeros_block (Shape.base (k := k)) v
    have hstep : g n = if n%2=0 then 2*g (n/2) else shift (g (n/2)) := by
      obtain _ | _ | j := n <;> first | omega | rw [g]
    have hh : 0 < n/2 := by omega
    rw [hstep] at h
    split at h
    next hev =>
      have hh' : Multiplicities k (2^(r+1)*g (n/2)) := by simpa only [pow_succ, mul_assoc] using h
      have hs := ih (n/2) (by omega) hh (r+1) hh'
      simpa only [pow_succ, mul_assoc, show 2*(n/2)=n by omega] using hs
    next hodd =>
      have hnz : shift (g (n/2)) ≠ 0 := by have := shift_gt_one (g_gt_one hh); omega
      have hmult (p : ℕ) : k ∣ (Finsupp.single 2 r : ℕ →₀ ℕ) p + (shift (g (n/2))).factorization p := by
        simpa only [Nat.factorization_mul (pow_ne_zero _ (by decide : (2:ℕ)≠0)) hnz,
          Nat.prime_two.factorization_pow, Finsupp.add_apply] using h p
      have hnot : ¬2 ∣ shift (g (n/2)) := by
        obtain ⟨u, hu⟩ := shift_odd (g (n/2))
        omega
      have hf2 := Nat.factorization_eq_zero_of_not_dvd hnot
      have hr : k ∣ r := by simpa only [Finsupp.single_eq_same, hf2, add_zero] using hmult 2
      have hnext : Multiplicities k (shift (g (n/2))) := by
        intro p
        by_cases h2 : p=2
        · simp [h2, hf2]
        · simpa only [Finsupp.single_eq_of_ne h2, zero_add] using hmult p
      have hs : Shape k (n/2) := by
        have hval := multiplicities_shift_iff.mp hnext
        simpa only [pow_zero, one_mul] using ih (n/2) (by omega) hh 0 (by simpa using hval)
      obtain ⟨b, rfl⟩ := hr
      simpa only [show 2*(n/2)+1=n by omega] using zeros_block hs.odd b

/-- A normalized equality at a positive kth-power index forces that same kth power into the
binary language for A163511. -/
theorem power_collision_forces_shape {x k : ℕ} (hx : 0 < x) (hk : 1 < k)
    (h : a (x^k) = b (x^k)) : Shape k (x^k) := by
  have hpow : Multiplicities k (x^k) := by
    intro p
    rw [Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul]
    exact dvd_mul_right k _
  apply (by simpa using parse_multiplicities (n := x^k) (pow_pos hx _) hk 0 :
    Multiplicities k (g (x^k)) → Shape k (x^k))
  apply multiplicities_b_iff.mp
  change Multiplicities k (a (x^k))
  rw [h]
  exact multiplicities_b_iff.mpr hpow

/-- All composite bases are covered for every exponent in the certified prime list. -/
theorem normalized_powers_excluded {k : ℕ}
    (hk : k ∈ certifiedExponents)
    {x : ℕ} (hx : 0 < x) : a (x^k) ≠ b (x^k) := by
  intro h
  apply noPower_of_mem hk x
  have hk' : 1 < k := by simp only [certifiedExponents, List.mem_cons, List.not_mem_nil, or_false] at hk; omega
  exact power_collision_forces_shape hx hk' h

/-- A composite exponent is covered whenever it has any certified prime factor. -/
theorem normalized_powers_excluded_of_dvd {k p x : ℕ} (hp : p ∈ certifiedExponents)
    (hd : p ∣ k) (hx : 0 < x) : a (x^k) ≠ b (x^k) := by
  obtain ⟨j, rfl⟩ := hd
  rw [Nat.mul_comm p j, pow_mul]
  exact normalized_powers_excluded hp (pow_pos hx _)

end NormalizedWalk
