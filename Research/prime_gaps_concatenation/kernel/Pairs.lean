import Meissel
namespace FiroozCount
open Finset

def outer (x y : ℕ) := x.sqrt.primesLE \ y.primesLE
def inner (x p : ℕ) := (x/p).primesLE \ (p-1).primesLE
def pairs (x y : ℕ) := (outer x y).sigma (inner x)

theorem mem_outer {p x y : ℕ} : p ∈ outer x y ↔ p.Prime ∧ y<p ∧ p*p≤x := by
  simp only [outer,mem_sdiff,Nat.mem_primesLE,Nat.le_sqrt]
  constructor
  · rintro ⟨⟨hs,hp⟩,hn⟩
    exact ⟨hp,lt_of_not_ge (fun e => hn ⟨e,hp⟩),hs⟩
  · rintro ⟨hp,hy,hs⟩; exact ⟨⟨hs,hp⟩,fun h => hy.not_ge h.1⟩

theorem mem_inner {p q x : ℕ} (hp : p.Prime) : q ∈ inner x p ↔ q.Prime ∧ p≤q ∧ p*q≤x := by
  simp only [inner,mem_sdiff,Nat.mem_primesLE,Nat.le_div_iff_mul_le hp.pos]
  constructor
  · rintro ⟨⟨hs,hq⟩,hn⟩
    have low : ¬ q ≤ p-1 := fun e => hn ⟨e,hq⟩
    exact ⟨hq,by omega,by simpa [Nat.mul_comm] using hs⟩
  · rintro ⟨hq,hl,hs⟩
    exact ⟨⟨by simpa [Nat.mul_comm] using hs,hq⟩,fun h => (by have := hp.pos; omega : False)⟩

theorem mem_pairs {p q x y : ℕ} : (⟨p,q⟩ : Sigma (fun _ : ℕ => ℕ)) ∈ pairs x y ↔
    p.Prime ∧ q.Prime ∧ y < p ∧ p ≤ q ∧ p*q ≤ x := by
  rw [pairs,mem_sigma,mem_outer]
  constructor
  · rintro ⟨⟨hp,hy,_⟩,hq⟩
    obtain ⟨prime,lo,hi⟩ := (mem_inner hp).mp hq
    exact ⟨hp,prime,hy,lo,hi⟩
  · rintro ⟨hp,hq,hy,low,hi⟩
    exact ⟨⟨hp,hy,(Nat.mul_le_mul_left _ low).trans hi⟩,(mem_inner hp).mpr ⟨hq,low,hi⟩⟩

theorem minFac_pair {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (pq : p ≤ q) :
    (p*q).minFac = p := by
  apply Nat.le_antisymm (Nat.minFac_le_of_dvd hp.two_le (dvd_mul_right _ _))
  have small := Nat.minFac_prime (by nlinarith [hp.two_le,hq.two_le] : p*q ≠ 1)
  rcases small.dvd_mul.mp (Nat.minFac_dvd (p*q)) with d | d
  · exact ((Nat.prime_dvd_prime_iff_eq small hp).mp d).ge
  · exact pq.trans ((Nat.prime_dvd_prime_iff_eq small hq).mp d).ge

theorem count_pairs {x y : ℕ} (cut : x < (y+1)^3) :
    (pairs x y).card = (compositeSurvivors x y).card := by
  classical
  apply Finset.card_bij (fun (t : Sigma (fun _ : ℕ => ℕ)) _ => t.1*t.2)
  · rintro ⟨p,q⟩ h
    obtain ⟨hp,hq,gt,lo,hi⟩ := mem_pairs.mp h
    apply mem_compositeSurvivors.mpr
    have hpc := hp.coprime_iff_not_dvd.mpr (fun d => gt.not_ge (hp.dvd_factorial.mp d))
    have hqc := hq.coprime_iff_not_dvd.mpr (fun d => (gt.trans_le lo).not_ge (hq.dvd_factorial.mp d))
    exact ⟨by nlinarith [hp.two_le,hq.two_le],hi,hpc.mul_left hqc,
      Nat.not_prime_mul hp.ne_one hq.ne_one⟩
  · rintro ⟨p,q⟩ h ⟨p',q'⟩ h' eq
    obtain ⟨hp,hq,_,lo,_⟩ := mem_pairs.mp h
    obtain ⟨hp',hq',_,lo',_⟩ := mem_pairs.mp h'
    change p*q=p'*q' at eq
    have e : p=p' := (minFac_pair hp hq lo).symm.trans ((congrArg Nat.minFac eq).trans (minFac_pair hp' hq' lo'))
    subst p'
    have eq' := Nat.eq_of_mul_eq_mul_left hp.pos eq
    subst q'; rfl
  · intro n hn
    obtain ⟨p,q,gt,hp,le,hq,eq⟩ := semiprime_factors cut hn
    exact ⟨⟨p,q⟩,mem_pairs.mpr ⟨hp,hq,gt,le,eq ▸ (mem_compositeSurvivors.mp hn).2.1⟩,eq.symm⟩

theorem meissel {x y : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) (cut : x < (y+1)^3) :
    phi x y.factorial + y.primeCounting = x.primeCounting + 1 +
      ∑ p ∈ outer x y, ((x/p).primeCounting - (p-1).primeCounting) := by
  rw [phi_split hx hy, ← count_pairs cut]
  congr 1
  unfold pairs
  rw [Finset.card_sigma]
  apply Finset.sum_congr rfl
  intro p h
  have H := mem_outer.mp h
  have pp := (Nat.le_div_iff_mul_le H.1.pos).2 H.2.2
  have sub : (p-1).primesLE ⊆ (x/p).primesLE := fun _ h => Nat.mem_primesLE.mpr
    ⟨(Nat.mem_primesLE.mp h).1.trans (by omega),(Nat.mem_primesLE.mp h).2⟩
  simp only [inner,Finset.card_sdiff_of_subset sub,Nat.primesLE_card_eq_primeCounting]

end FiroozCount
#print axioms FiroozCount.meissel
