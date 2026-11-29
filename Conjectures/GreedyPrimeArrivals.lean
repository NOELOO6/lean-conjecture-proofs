module

public import Conjectures.GreedyPrimeSteps
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.Tactic.Linarith

/-! # The first multiple of a new prime and the two following terms -/
@[expose] public section
namespace Conjectures.GreedyPrimeSteps
open Finset Filter

def firstAt (q k : ℕ) : Prop := q ∣ a k ∧ ∀ i<k, ¬q ∣ a i

private theorem arbitrary_prime (B : ℕ) : ∃ q, q.Prime ∧ B < q ∧ ∃ i, q ∣ a i := by
  by_contra! h
  obtain ⟨q,hB,hq⟩ := Nat.exists_infinite_primes (B+1)
  obtain ⟨N,hN⟩ := escapes (B*q)
  let r := pivot N
  have hr := pivot_allowed N
  have hrB : r ≤ B := by
    by_contra! hrB
    exact h r hr.1 hrB (N+1) hr.2.1
  have hlarge : 1 < r*q := lt_of_lt_of_le hr.1.one_lt (Nat.le_mul_of_pos_right _ hq.pos)
  have bound := least hr hlarge (dvd_mul_right r q) (fun i _ e =>
    h q hq (by omega) i (e ▸ dvd_mul_left q r))
  exact (not_lt_of_ge (bound.trans (Nat.mul_le_mul_right q hrB))) (hN (N+2) (by omega))

theorem late_first (N : ℕ) : ∃ q n, q.Prime ∧ 2<q ∧ N ≤ n ∧ firstAt q (n+2) := by
  classical
  let S := (range (N+2)).image a
  obtain ⟨q,hq,hbig,ex⟩ := arbitrary_prime (S.sup id + 2)
  let j := Nat.find ex
  have hj : firstAt q j := ⟨Nat.find_spec ex,fun i hi => Nat.find_min ex hi⟩
  have hN : N+2 ≤ j := by
    by_contra! h
    have mem : a j ∈ S := mem_image.mpr ⟨j,mem_range.mpr h,rfl⟩
    have le : a j ≤ S.sup id := Finset.le_sup (f:=id) mem
    have pos : 0 < a j := by cases j with
      | zero => decide
      | succ k => exact (big k).le
    have := Nat.le_of_dvd pos hj.1
    omega
  refine ⟨q,j-2,hq,by omega,by omega,?_⟩
  convert hj using 1 <;> omega

theorem arrival_product {q n : ℕ} (hq : q.Prime) (hf : firstAt q (n+2)) :
    a (n+2) = pivot n * q := by
  have hr := pivot_allowed n
  have hne : pivot n ≠ q := fun e => hf.2 (n+1) (by omega) (e ▸ hr.2.1)
  have hd := Nat.Prime.dvd_mul_of_dvd_ne hne hr.1 hq
    (pivot_dvd n) hf.1
  have hb := least hr (lt_of_lt_of_le hr.1.one_lt (Nat.le_mul_of_pos_right _ hq.pos))
    (dvd_mul_right (pivot n) q) (fun i hi e => hf.2 i hi (e ▸ dvd_mul_left q _))
  exact le_antisymm hb (Nat.le_of_dvd (Nat.zero_lt_of_lt (big (n+1))) hd)

theorem unique_new {r q y : ℕ} (hr : r.Prime) (hq : q.Prime) (hry : r ∣ y) (hqy : ¬q ∣ y) :
    ∀ p, allowed y (r*q) p ↔ p=q := by
  have eq : ∀ p, newPrime y (r*q) p → p=q := by
    rintro p ⟨hp,hd,hn⟩
    rcases hp.dvd_mul.mp hd with h|h
    · exact (hn (h.trans hry)).elim
    · exact (Nat.prime_dvd_prime_iff_eq hp hq).mp h
  have hnew : newPrime y (r*q) q := ⟨hq,dvd_mul_left _ _,hqy⟩
  intro p
  constructor
  · exact fun h => eq _ (h.2.2 q hnew).1
  · rintro rfl
    exact ⟨hq,dvd_mul_left _ _,fun z hz => ⟨hnew,(eq z hz).ge⟩⟩

theorem arrival_prime {q n : ℕ} (hq : q.Prime) (hf : firstAt q (n+2)) :
    a (n+3)=q := by
  have hp := arrival_product hq hf
  have hr := pivot_allowed n
  have un := unique_new hr.1 hq hr.2.1 (hf.2 (n+1) (by omega))
  rw [← hp] at un
  have ep := (un _).mp (pivot_allowed (n+1))
  have hd := pivot_dvd (n+1)
  rw [ep] at hd
  have hb := least ((un q).mpr rfl) hq.one_lt dvd_rfl (by
    intro i hi e
    by_cases he : i=n+2
    · rw [he,hp] at e
      have hg := Nat.mul_lt_mul_of_pos_right hr.1.one_lt hq.pos
      simpa [e] using hg
    · exact hf.2 i (by omega) (e ▸ dvd_rfl))
  exact le_antisymm hb (Nat.le_of_dvd (Nat.zero_lt_of_lt (big (n+2))) hd)

theorem earlier_prime_factor {q n p : ℕ} (hq : q.Prime) (hf : firstAt q (n+2))
    (hp : p.Prime) (hlt : p<q) : ∃ i<n+2, p ∣ a i := by
  by_contra! none
  have hr := pivot_allowed n
  have bound := least hr (lt_of_lt_of_le hr.1.one_lt (Nat.le_mul_of_pos_right _ hp.pos))
    (dvd_mul_right (pivot n) p) (fun i hi e => none i hi (e ▸ dvd_mul_left p _))
  rw [arrival_product hq hf] at bound
  exact (Nat.not_le_of_lt (Nat.mul_lt_mul_of_pos_left hlt hr.1.pos)) bound

end Conjectures.GreedyPrimeSteps
