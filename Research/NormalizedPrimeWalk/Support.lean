module

public import Registered
public import Mathlib.Data.Nat.Factors

@[expose] public section

namespace NormalizedWalk

open OMA.S_oeis_a364297

/-- The next-prime map used by the registered shift. -/
noncomputable def up (p : ℕ) := Nat.nth Nat.Prime (Nat.count Nat.Prime p + 1)

private theorem up_prime (p : ℕ) : (up p).Prime := Nat.prime_nth_prime _

private theorem two_lt_up (p : ℕ) : 2 < up p :=
  lt_of_lt_of_le (by omega : 2 < (Nat.count Nat.Prime p+1)+2) (Nat.add_two_le_nth_prime _)

private theorem up_injective {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (h : up p = up q) : p=q := by
  have hi := Nat.nth_injective Nat.infinite_setOfPred_prime h
  exact Nat.count_injective hp hq (Nat.add_right_cancel hi)

theorem shift_prime_pow {p e : ℕ} (hp : p.Prime) : shift (p^e) = (up p)^e := by
  rw [shift, hp.factorization_pow]
  exact Finsupp.prod_single_index (by exact pow_zero _)

private theorem up_dvd_shift {n p : ℕ} (hn : n ≠ 0) (hp : p.Prime) (hd : p ∣ n) :
    up p ∣ shift n := by
  have he := hp.factorization_pos_of_dvd hn hd
  apply (dvd_pow_self (up p) he.ne').trans
  exact Finset.dvd_prod_of_mem (fun r => (up r)^(n.factorization r)) (Finsupp.mem_support_iff.mpr he.ne')

theorem shift_odd (n : ℕ) : Odd (shift n) := by
  unfold shift Finsupp.prod
  apply Finset.prod_induction _ Odd (fun _ _ ha hb => ha.mul hb) odd_one
  exact fun r _ => ((up_prime r).odd_of_ne_two (two_lt_up r).ne').pow

theorem shift_gt_one {n : ℕ} (hn : 1 < n) : 1 < shift n := by
  have hd := up_dvd_shift (by omega : n ≠ 0) (Nat.minFac_prime (by omega : n ≠ 1)) (Nat.minFac_dvd n)
  apply (two_lt_up n.minFac).le.trans
  exact Nat.le_of_dvd (by
    unfold shift Finsupp.prod
    exact Finset.prod_pos fun p _ => pow_pos (up_prime p).pos _) hd

/-- The positive prime-power exponent is invariant under every shift. -/
def Pure (e n : ℕ) := ∃ p : ℕ, p.Prime ∧ n=p^e

theorem pure_shift_iff {e n : ℕ} (he : 0 < e) : Pure e (shift n) ↔ Pure e n := by
  constructor
  · rintro ⟨q, hq, h⟩
    have hlarge : 1 < q^e := one_lt_pow₀ hq.one_lt he.ne'
    have hzero : n ≠ 0 := by rintro rfl; simp [shift] at h; omega
    have hone : n ≠ 1 := by rintro rfl; simp [shift] at h; omega
    have hmap {d : ℕ} (hd : d.Prime) (hdn : d ∣ n) : up d = q := by
      have hdiv := up_dvd_shift hzero hd hdn
      rw [h] at hdiv
      exact (Nat.prime_dvd_prime_iff_eq (up_prime d) hq).mp ((up_prime d).dvd_of_dvd_pow hdiv)
    let p := n.minFac
    have hp : p.Prime := Nat.minFac_prime hone
    have hpq := hmap hp (Nat.minFac_dvd n)
    have hrep := Nat.eq_prime_pow_of_unique_prime_dvd hzero (p := p)
      (fun hd hdv => up_injective hd hp ((hmap hd hdv).trans hpq.symm))
    have hshift : shift n = (up p) ^ n.primeFactorsList.length := by
      nth_rw 1 [hrep]
      exact shift_prime_pow hp
    rw [hpq, h] at hshift
    have hexp := Nat.pow_right_injective hq.two_le hshift
    exact ⟨p, hp, hexp ▸ hrep⟩
  · rintro ⟨p, hp, rfl⟩
    exact ⟨up p, up_prime p, shift_prime_pow hp⟩

theorem pure_iterate_iff {e n : ℕ} (he : 0 < e) (i : ℕ) : Pure e (shift^[i] n) ↔ Pure e n := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply', pure_shift_iff he, ih]

private theorem b_reaches (n : ℕ) : ∃ i : ℕ, shift^[i] (b n) = n := by
  apply Nat.sInf_mem (s := {z : ℕ | ∃ i : ℕ, shift^[i] z = n})
  exact ⟨n, 0, rfl⟩

theorem pure_b_iff {e n : ℕ} (he : 0 < e) : Pure e (b n) ↔ Pure e n := by
  obtain ⟨i, hi⟩ := b_reaches n
  have hh := (pure_iterate_iff (n := b n) he i).symm
  simpa only [hi] using hh

private theorem iterate_two_pow (e i : ℕ) : shift^[i] (2^e) = (Nat.nth Nat.Prime i)^e := by
  induction i with
  | zero => simp [Nat.nth_prime_zero_eq_two]
  | succ i ih =>
    rw [Function.iterate_succ_apply', ih, shift_prime_pow (Nat.prime_nth_prime i)]
    simp only [up, Nat.count_nth_of_infinite Nat.infinite_setOfPred_prime]

theorem b_prime_pow {p e : ℕ} (hp : p.Prime) (he : 0 < e) : b (p^e) = 2^e := by
  apply le_antisymm
  · apply Nat.sInf_le (s := {z : ℕ | ∃ i : ℕ, shift^[i] z = p^e})
    exact ⟨Nat.count Nat.Prime p, by rw [iterate_two_pow, Nat.nth_count hp]⟩
  · obtain ⟨q, hq, h⟩ := (pure_b_iff he).mpr (show Pure e (p^e) from ⟨p,hp,rfl⟩)
    rw [h]
    exact Nat.pow_le_pow_left hq.two_le _

end NormalizedWalk
