module

public import Conjectures.GreedyEvenCoverage

/-! # Every positive multiple of each prime occurs -/
@[expose] public section
namespace Conjectures.GreedyPrimeSteps
open Finset

private theorem prime_divisor {r p k : ℕ} (hr : r.Prime) (hp : p.Prime)
    (hd : r ∣ 2*p^k) : r=2 ∨ r=p := by
  rcases hr.dvd_mul.mp hd with h|h
  · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp h)
  · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hr hp).mp (hr.dvd_of_dvd_pow h))

private theorem late_even_power {p : ℕ} (hp : p.Prime) (N : ℕ) :
    ∃ n ≥ N, ∃ k, 0<k ∧ a (n+2)=2*p^k := by
  let S := (range (N+2)).image a
  let k := S.sup id+1
  have hk : 0<k := Nat.succ_pos _
  have hlarge : k<p^k := Nat.lt_pow_self hp.one_lt
  have hp0 := hp.pos
  obtain ⟨i,hi⟩ := even_occurs (m:=2*p^k) (by positivity) (dvd_mul_right 2 _)
  have hlate : N+2 ≤ i := by
    by_contra! he
    have hm : a i ∈ S := mem_image.mpr ⟨i,mem_range.mpr he,rfl⟩
    have hsup : a i ≤ S.sup id := Finset.le_sup (f:=id) hm
    change S.sup id + 1 < p^k at hlarge
    omega
  refine ⟨i-2,by omega,k,hk,?_⟩
  simpa only [Nat.sub_add_cancel (show 2≤i by omega)] using hi

theorem multiple_occurs {p m : ℕ} (hp : p.Prime) (hm : 1<m) (hd : p∣m) :
    ∃ i, a i=m := by
  by_contra! absent
  obtain ⟨N,hN⟩ := escapes m
  obtain ⟨n,hn,k,hk,he⟩ := late_even_power hp N
  have hnp : pivot n ≠ p := by
    intro e
    have ha := pivot_allowed n
    rw [e] at ha
    exact (Nat.not_le_of_lt (hN (n+2) (by omega))) (least ha hm hd (fun i _ => absent i))
  have hpiv := pivot_dvd n
  rw [he] at hpiv
  have htwo := (prime_divisor (pivot_allowed n).1 hp hpiv).resolve_right hnp
  have prev := (pivot_allowed n).2.1
  rw [htwo] at prev
  have hpow : p ∣ p^k := dvd_pow_self p (by omega)
  have hcurr : p ∣ a (n+2) := he ▸ hpow.trans (dvd_mul_left _ _)
  have ha : allowed (a (n+1)) (a (n+2)) p := by
    refine ⟨hp,hcurr,?_⟩
    intro r hr
    have hrd := hr.2.1
    rw [he] at hrd
    rcases prime_divisor hr.1 hp hrd with rfl|rfl
    · exact (hr.2.2 prev).elim
    · exact ⟨hr,le_rfl⟩
  exact (Nat.not_le_of_lt (hN (n+3) (by omega))) (least ha hm hd (fun i _ => absent i))

theorem covers {m : ℕ} (hm : 0<m) : ∃ i, a i=m := by
  by_cases e : m=1
  · exact ⟨0,e.symm⟩
  · exact multiple_occurs (Nat.minFac_prime e) (by omega) (Nat.minFac_dvd _)

end Conjectures.GreedyPrimeSteps
