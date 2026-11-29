module

public import Conjectures.ReversedPrimeCoverage

/-! # Prime order in the printed, reversed index order -/
@[expose] public section
namespace Conjectures.ReverseDoudna
open Finset

theorem value_one : value 1=1 := by simpa using value_power 0
theorem value_two : value 2=2 := by simpa using value_power 1

private theorem prime_parent {t : ℕ} (h : (value t).Prime) (h₂ : value t≠2) :
    0<t ∧ t≠base t ∧ mirror (t-base t)=1 ∧ t=base t+1 := by
  have ht : 0<t := by
    by_contra! hz
    rw [show t=0 by omega,value_zero] at h
    exact Nat.not_prime_zero h
  have he : t≠base t := by
    intro e
    have eq : value t=2^Nat.log 2 t := (fixed e).trans e
    have hd : value t ∣ 2^Nat.log 2 t := eq ▸ dvd_rfl
    exact h₂ ((Nat.prime_dvd_prime_iff_eq h Nat.prime_two).mp (h.dvd_of_dvd_pow hd))
  obtain ⟨p,hp,_,eq⟩ := (step ht he).1.2
  have e : p=value t := (Nat.prime_dvd_prime_iff_eq hp h).mp (eq ▸ dvd_mul_left _ _)
  have hv : value (mirror (t-base t))=1 :=
    Nat.eq_of_mul_eq_mul_right hp.pos (by rw [← eq,one_mul,e])
  have hm := value_injective (hv.trans value_one.symm)
  have hmirror1 : mirror 1=1 := by decide
  have eb := congrArg mirror hm
  rw [mirror_involutive,hmirror1] at eb
  exact ⟨ht,he,hm,by omega⟩

private theorem earlier_prime {t p : ℕ} (hp : p.Prime) (hq : (value t).Prime)
    (hlt : p<value t) : ∃ j<t, value j=p := by
  have h₂ : value t≠2 := by have := hp.two_le; omega
  obtain ⟨ht,he,hm,_⟩ := prime_parent hq h₂
  by_cases ep : p=2
  · have h2t : 2<t := by
      by_contra! hb
      have : t=1 ∨ t=2 := by omega
      rcases this with rfl|rfl
      · rw [value_one] at hq
        exact Nat.not_prime_one hq
      · exact h₂ value_two
    exact ⟨2,h2t,value_two.trans ep.symm⟩
  by_contra! no
  have min := (step ht he).2
  rw [hm,value_one] at min
  exact (Nat.not_le_of_lt hlt) (min p ⟨fun H => by
    obtain ⟨j,hj,ej⟩ := mem_seen.mp H
    exact no j hj ej,p,hp,ep,(one_mul _).symm⟩)

private theorem chrono_primes {i j : ℕ} (hij : i<j) (hi : (value i).Prime) (hj : (value j).Prime) :
    value i<value j := by
  rcases lt_trichotomy (value i) (value j) with h|h|h
  · exact h
  · exact (fresh hij h).elim
  · obtain ⟨k,hk,eq⟩ := earlier_prime hj hi h
    have := value_injective eq
    omega

theorem printed_prime_order {i j : ℕ} (hij : i<j) (hi : (sequence i).Prime)
    (hj : (sequence j).Prime) : sequence i<sequence j := by
  by_cases ei : sequence i=2
  · have en := sequence_injective.ne hij.ne
    have := hj.two_le
    omega
  by_cases ej : sequence j=2
  · have em : mirror 2=2 := by decide
    have eq : j=2 := sequence_injective (ej.trans (show sequence 2=2 by simpa [sequence,em] using value_two).symm)
    have dis : i=0 ∨ i=1 := by omega
    rcases dis with rfl|rfl
    · change (value (mirror 0)).Prime at hi
      rw [show mirror 0=0 by decide,value_zero] at hi
      exact (Nat.not_prime_zero hi).elim
    · change (value (mirror 1)).Prime at hi
      rw [show mirror 1=1 by decide,value_one] at hi
      exact (Nat.not_prime_one hi).elim
  have et := (prime_parent hi ei).2.2.2
  have eu := (prime_parent hj ej).2.2.2
  rw [mirror_base] at et eu
  have hlog : Nat.log 2 i ≤ Nat.log 2 j := Nat.log_mono_right hij.le
  have hne : base i≠base j := fun e => hij.ne ((Function.LeftInverse.injective mirror_involutive)
    (by omega))
  have hbase : base i ≤ base j := Nat.pow_le_pow_right (by decide) hlog
  exact chrono_primes (by omega) hi hj

end Conjectures.ReverseDoudna
