module

public import Conjectures.GreedyPrimeArrivals

/-! # The prime 2 is selected arbitrarily late -/
@[expose] public section
namespace Conjectures.GreedyPrimeSteps

private theorem second_multiple {q n : ℕ} (hq : q.Prime) (hf : firstAt q (n+2))
    (hr : pivot n ≠ 2) : a (n+4)=2*q := by
  have ha := arrival_product hq hf
  have hq' := arrival_prime hq hf
  have hallowed := pivot_allowed (n+2)
  have hpd := hallowed.2.1
  change pivot (n+2) ∣ a (n+3) at hpd
  rw [hq'] at hpd
  have ep := (Nat.prime_dvd_prime_iff_eq hallowed.1 hq).mp hpd
  rw [ep] at hallowed
  have h2 : 1<2*q := by have := hq.one_lt; omega
  have upper := least hallowed h2 (dvd_mul_left q 2) (by
    intro i hi e
    rcases lt_or_ge i (n+2) with h|h
    · exact hf.2 i h (e ▸ dvd_mul_left q 2)
    · have dis : i=n+2 ∨ i=n+3 := by omega
      rcases dis with rfl|rfl
      · rw [ha] at e
        exact hr (Nat.eq_of_mul_eq_mul_right hq.pos e)
      · rw [hq'] at e
        have := hq.pos
        omega)
  have hd := pivot_dvd (n+2)
  rw [ep] at hd
  obtain ⟨k,hk⟩ := hd
  change a (n+4)=q*k at hk
  have hn : k≠1 := by
    intro e
    rw [e,mul_one,← hq'] at hk
    exact fresh (show n+3<n+4 by omega) hk.symm
  have hpos : 0<k := by
    by_contra! hz
    have e : k=0 := by omega
    rw [e,mul_zero] at hk
    exact (Nat.ne_of_gt (Nat.zero_lt_of_lt (big (n+3)))) hk
  exact le_antisymm upper (by rw [hk,mul_comm 2 q]; exact Nat.mul_le_mul_left q (by omega))

theorem frequent_two (N : ℕ) : ∃ t ≥ N, pivot t=2 := by
  obtain ⟨q,n,hq,hq2,hn,hf⟩ := late_first N
  by_cases e : pivot n=2
  · exact ⟨n,hn,e⟩
  have hq' := arrival_prime hq hf
  have h2q := second_multiple hq hf e
  have hnq : ¬2 ∣ q := fun hd => by
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hq).mp hd
    omega
  have un := unique_new hq Nat.prime_two (dvd_refl q) hnq
  rw [mul_comm q 2,← h2q,← hq'] at un
  exact ⟨n+3,by omega,(un _).mp (pivot_allowed (n+3))⟩

theorem even_occurs {m : ℕ} (hm : 0<m) (hd : 2 ∣ m) : ∃ i, a i=m := by
  by_contra! none
  have hm1 : 1<m := by obtain ⟨j,e⟩ := hd; omega
  obtain ⟨N,hN⟩ := escapes m
  obtain ⟨t,ht,he⟩ := frequent_two N
  have hp := pivot_allowed t
  rw [he] at hp
  exact (Nat.not_le_of_lt (hN (t+2) (by omega))) (least hp hm1 hd (fun i _ => none i))

end Conjectures.GreedyPrimeSteps
