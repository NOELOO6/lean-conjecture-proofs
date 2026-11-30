module

public import Support
public import Arithmetic

@[expose] public section

namespace NormalizedWalk

open OMA.S_oeis_a364297

private theorem g_step {n : ℕ} (hn : 2 ≤ n) :
    g n = if n%2 = 0 then 2*g (n/2) else shift (g (n/2)) := by
  obtain _ | _ | n := n
  · omega
  · omega
  · rw [g]

private theorem g_one : g 1 = 2 := by rw [g]

theorem g_gt_one {n : ℕ} (hn : 0 < n) : 1 < g n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : n=1
    · simp [h, g_one]
    · have hhalf := ih (n/2) (by omega) (by omega)
      rw [g_step (by omega)]
      split
      · omega
      · exact shift_gt_one hhalf

/-- A pure power of the smallest prime can only have come from the all-zero suffix
below the leading bit. -/
private theorem two_power_index {n e : ℕ} (hn : 0 < n) (h : g n = 2^e) : 2*n = 2^e := by
  induction n using Nat.strong_induction_on generalizing e with
  | h n ih =>
    by_cases hone : n=1
    · simpa only [hone, g_one, mul_one] using h
    have hpos : 0 < e := by
      by_contra! hz
      have hlarge := g_gt_one hn
      simp [show e=0 by omega] at h
      omega
    obtain ⟨s, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
    rw [g_step (by omega), pow_succ'] at h
    split at h
    next hev =>
      have hnext := ih (n/2) (by omega) (by omega)
        (show g (n/2) = 2^s by omega)
      rw [pow_succ']
      omega
    next hodd =>
      obtain ⟨u, hu⟩ := shift_odd (g (n/2))
      omega

/-- A positive index whose walk value is a prime power has initial binary digits 1
followed by e−1 zeros, followed by t ones. -/
theorem pure_index {n e : ℕ} (hn : 0 < n) (he : 0 < e) (h : Pure e (g n)) :
    ∃ t : ℕ, n+1 = (2^(e-1)+1)*2^t := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases htwo : g n = 2^e
    · have hn2 := two_power_index hn htwo
      obtain ⟨s, rfl⟩ := Nat.exists_eq_succ_of_ne_zero he.ne'
      refine ⟨0, ?_⟩
      simp only [pow_zero, mul_one, Nat.succ_sub_one, pow_succ'] at *
      omega
    have hne : ¬ 2 ∣ g n := by
      obtain ⟨q, hq, hrep⟩ := h
      intro hd
      rw [hrep] at hd
      have hh := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hq).mp (Nat.prime_two.dvd_of_dvd_pow hd)
      exact htwo (hh ▸ hrep)
    have hlarge : 2 ≤ n := by
      by_contra! hh
      have hn1 : n=1 := by omega
      simp [hn1, g_one] at hne
    rw [g_step hlarge] at hne h
    split at hne
    next hev => exact False.elim (hne (dvd_mul_right ..))
    next hodd =>
      rw [if_neg hodd] at h
      obtain ⟨t, ht⟩ := ih (n/2) (by omega) (by omega) ((pure_shift_iff he).mp h)
      refine ⟨t+1, ?_⟩
      rw [pow_succ, ← mul_assoc, ← ht]
      omega

/-- The exact registered equality forces the binary shape on every prime power. -/
theorem normalized_prime_power_index {n p e : ℕ} (hn : 0 < n) (hp : p.Prime) (he : 0 < e)
    (hnp : n = p^e) (h : a n = b n) :
    ∃ t : ℕ, n+1 = (2^(e-1)+1)*2^t := by
  have hpure : Pure e n := ⟨p, hp, hnp⟩
  apply pure_index hn he
  apply (pure_b_iff he).mp
  change Pure e (a n)
  rw [h]
  exact (pure_b_iff he).mpr hpure

theorem odd_prime_power_excluded {p e : ℕ} (hp : p.Prime) (ho : Odd p) (he : 2 ≤ e) :
    a (p^e) ≠ b (p^e) := by
  intro h
  obtain ⟨t, ht⟩ := normalized_prime_power_index (pow_pos hp.pos _) hp (by omega) rfl h
  exact no_odd_power (by have := hp.two_le; obtain ⟨v, hv⟩ := ho; omega) ho he ht

private theorem mersenne_walk_is_prime {m : ℕ} (hm : 0 < m) : (g (2^m-1)).Prime := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
  clear hm
  induction j with
  | zero => simpa only [pow_one, Nat.reduceSub, g_one] using Nat.prime_two
  | succ j ih =>
    have hpow : 2 ≤ 2^(j+1) := by rw [pow_succ]; have := Nat.two_pow_pos j; omega
    have hg : g (2^(j+1+1)-1) = shift (g (2^(j+1)-1)) := by
      rw [pow_succ, g_step (by omega), if_neg (by omega)]
      rw [show (2^(j+1)*2-1)/2 = 2^(j+1)-1 by omega]
    rw [hg]
    obtain ⟨q, hq, he⟩ := (pure_shift_iff (by decide : 0 < 1)).mpr
      (show Pure 1 (g (2^(j+1)-1)) from ⟨_, ih, (pow_one _).symm⟩)
    rw [pow_one] at he
    rw [he]
    exact hq

/-- At 1, the registered minimum permits the ancestor 0 because shift 0 = 1. -/
theorem one_excluded : a 1 ≠ b 1 := by
  have h1 : b 1 = 0 := by
    apply Nat.eq_zero_of_le_zero
    apply Nat.sInf_le (s := {z : ℕ | ∃ i : ℕ, shift^[i] z = 1})
    exact ⟨1, by simp [shift]⟩
  have h2 : b 2 = 2 := by
    simpa only [pow_one] using b_prime_pow (e := 1) Nat.prime_two (by decide)
  rw [a, g_one, h1, h2]
  decide

/-- The registered claim holds on the entire set of prime inputs. -/
theorem prime_case {p : ℕ} (hp : p.Prime) :
    a p = b p ↔ ∃ m : ℕ, p=2^m-1 := by
  constructor
  · intro h
    obtain ⟨t, ht⟩ := normalized_prime_power_index hp.pos hp (by decide : 0<1)
      (pow_one _).symm h
    refine ⟨t+1, ?_⟩
    simp only [Nat.reduceSub, pow_zero, Nat.reduceAdd] at ht
    rw [pow_succ']
    omega
  · rintro ⟨m, hm⟩
    have hmpos : 0 < m := by
      by_contra! hh
      have := hp.pos
      simp [show m=0 by omega] at hm
      omega
    have hg : (g p).Prime := hm ▸ mersenne_walk_is_prime hmpos
    have hb {q : ℕ} (hq : q.Prime) : b q=2 := by
      simpa only [pow_one] using b_prime_pow (e := 1) hq (by decide)
    exact (hb hg).trans (hb hp).symm

end NormalizedWalk
