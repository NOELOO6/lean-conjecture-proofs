import Phi

namespace FiroozCount
open Finset

/-- All composite survivors after sieving by primes up to `y`. -/
def compositeSurvivors (x y : ℕ) :=
  (rough x y.factorial).filter (fun n => 1 < n ∧ ¬ n.Prime)

theorem mem_compositeSurvivors {x y n : ℕ} : n ∈ compositeSurvivors x y ↔
    1 < n ∧ n ≤ x ∧ n.Coprime y.factorial ∧ ¬n.Prime := by
  simp only [compositeSurvivors, mem_filter,mem_rough]
  constructor
  · rintro ⟨⟨_,hu,hc⟩,hl,hp⟩; exact ⟨hl,hu,hc,hp⟩
  · rintro ⟨hl,hu,hc,hp⟩; exact ⟨⟨by omega,hu,hc⟩,hl,hp⟩

theorem phi_split {x y : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) :
    phi x y.factorial + y.primeCounting =
      x.primeCounting + 1 + (compositeSurvivors x y).card := by
  classical
  let primes := x.primesLE \ y.primesLE
  have pm {n : ℕ} : n ∈ primes ↔ n.Prime ∧ y < n ∧ n ≤ x := by
    simp only [primes,mem_sdiff,Nat.mem_primesLE]
    constructor
    · rintro ⟨⟨hu,hp⟩,hn⟩
      exact ⟨hp,lt_of_not_ge (fun e => hn ⟨e,hp⟩),hu⟩
    · rintro ⟨hp,hl,hu⟩; exact ⟨⟨hu,hp⟩,fun h => hl.not_ge h.1⟩
  have split : rough x y.factorial =
      insert 1 (primes ∪ compositeSurvivors x y) := by
    ext n
    rw [mem_rough,mem_insert,mem_union,pm,mem_compositeSurvivors]
    constructor
    · rintro ⟨hl,hu,hw⟩
      by_cases h : n=1
      · exact Or.inl h
      by_cases hp : n.Prime
      · exact Or.inr (Or.inl ⟨hp,lt_of_not_ge (fun e => hp.coprime_iff_not_dvd.mp hw (hp.dvd_factorial.mpr e)),hu⟩)
      · exact Or.inr (Or.inr ⟨by omega,hu,hw,hp⟩)
    · rintro (rfl | ⟨hp,low,hi⟩ | ⟨low,hi,hw,_⟩)
      · simp [hx]
      · exact ⟨hp.pos,hi,hp.coprime_iff_not_dvd.mpr (fun d => low.not_ge (hp.dvd_factorial.mp d))⟩
      · exact ⟨by omega,hi,hw⟩
  have dis : Disjoint primes (compositeSurvivors x y) := by
    apply Finset.disjoint_left.mpr
    intro n hp hc
    exact (mem_compositeSurvivors.mp hc).2.2.2 (pm.mp hp).1
  have absent : 1 ∉ primes ∪ compositeSurvivors x y := by
    simp [mem_union,pm,mem_compositeSurvivors,Nat.not_prime_one]
  have sub : y.primesLE ⊆ x.primesLE := fun _ h => Nat.mem_primesLE.mpr
    ⟨(Nat.mem_primesLE.mp h).1.trans hy,(Nat.mem_primesLE.mp h).2⟩
  have pc : primes.card + y.primeCounting = x.primeCounting := by
    dsimp [primes]
    have := Finset.card_sdiff_add_card_eq_card sub
    simpa only [Nat.primesLE_card_eq_primeCounting] using this
  unfold phi
  rw [split,card_insert_of_notMem absent,card_union_of_disjoint dis]
  omega

theorem minFac_gt {n y : ℕ} (hn : 1 < n) (hw : n.Coprime y.factorial) : y < n.minFac := by
  have hp := Nat.minFac_prime (by omega : n≠1)
  have hc := hw.coprime_dvd_left (Nat.minFac_dvd n)
  exact lt_of_not_ge (fun h => hp.coprime_iff_not_dvd.mp hc (hp.dvd_factorial.mpr h))

/-- When the sieve bound reaches the cube root, every composite survivor is
a product of two ordered primes strictly above the bound. -/
theorem semiprime_factors {x y n : ℕ} (cut : x < (y+1)^3)
    (hn : n ∈ compositeSurvivors x y) :
    ∃ p q : ℕ, y < p ∧ p.Prime ∧ p ≤ q ∧ q.Prime ∧ n = p*q := by
  obtain ⟨hn1,hnx,hcop,hcomp⟩ := mem_compositeSurvivors.mp hn
  let p := n.minFac
  let q := n / p
  have pd : p ∣ n := Nat.minFac_dvd n
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have gt : y < p := minFac_gt hn1 hcop
  have prod : p*q = n := Nat.mul_div_cancel' pd
  have pq : p ≤ q := by
    have hh := Nat.minFac_sq_le_self (by omega : 0<n) hcomp
    rw [pow_two] at hh
    exact (Nat.le_div_iff_mul_le hp.pos).2 hh
  have hq : q.Prime := by
    by_contra nq
    have qpos := hp.pos.trans_le pq
    have qtwo := hp.two_le.trans pq
    have qr := Nat.minFac_prime (by omega : q≠1)
    have qd := Nat.minFac_dvd q
    have qn : q ∣ n := prod ▸ dvd_mul_left _ _
    have pr : p ≤ q.minFac := Nat.minFac_le_of_dvd qr.two_le (qd.trans qn)
    have r2 := Nat.minFac_sq_le_self qpos nq
    have bound : p*p ≤ q := (Nat.mul_le_mul pr pr).trans (by simpa only [pow_two] using r2)
    have cube : (y+1)^3 ≤ p^3 := Nat.pow_le_pow_left gt 3
    have cuben : p^3 ≤ n := by
      calc p^3 = p*(p*p) := by ring
           _ ≤ p*q := Nat.mul_le_mul_left _ bound
           _ = n := prod
    omega
  exact ⟨p,q,gt,hp,pq,hq,prod.symm⟩

end FiroozCount
#print axioms FiroozCount.semiprime_factors
