module

public import Conjectures.PrimitiveBalancedCounts
public import Conjectures.CentralBinomialBinary

/-! # Lifting the binomial congruences through divisor sums -/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset

def count (n : ℕ) := (primitive n).toNat

@[simp] theorem cast_count (n : ℕ) : (count n : ℤ)=primitive n :=
  Int.toNat_of_nonneg (primitive_bounds n).1

theorem count_even {n : ℕ} (hn : 0<n) : 2∣count n := by
  apply Int.natCast_dvd_natCast.mp
  rw [cast_count]
  apply invert_dvd 0 2 primitive _ n hn (by simpa using hn.ne')
  intro m hm _
  rw [primitive_sum m hm]
  exact_mod_cast Nat.two_dvd_centralBinom_of_one_le hm

private theorem lift_central {p q : ℕ} (hp : p.Prime) (e : ℕ)
    (step : ∀ d,0<d → ¬p∣d → (q:ℤ)∣((p^(e+1)*d).centralBinom:ℤ)-(p^e*d).centralBinom)
    (m : ℕ) (hm : 0<m) (hn : ¬p∣m) : q∣count (p^(e+1)*m) := by
  apply Int.natCast_dvd_natCast.mp
  rw [cast_count]
  apply invert_dvd p q (fun d => primitive (p^(e+1)*d)) _ m hm hn
  intro d hd hunit
  rw [primitive_layer hp hd hunit]
  exact step d hd hunit

theorem odd_layer {p m : ℕ} (hp : p.Prime) (h2 : p≠2) (hm : 0<m) (hu : ¬p∣m)
    (e : ℕ) : (p^(e+1))^2∣count (p^(e+1)*m) := by
  apply lift_central hp e _ m hm hu
  intro d _ _
  let t:=p^e*d
  have form : p*t=p^(e+1)*d := by dsimp [t]; rw [pow_succ']; ring
  have q := central_mod (n:=t) hp (Or.inl h2)
    (((kept_coprime p (p*t) hp).pow_left (e+1)).pow_left 2)
    (show (p^(e+1))^2∣2*(p*t)^2 from ⟨2*d^2,by rw [form]; ring⟩)
  rw [form] at q
  exact q.symm.dvd

theorem two_high {m : ℕ} (hm : 0<m) (hu : ¬2∣m)
    (e : ℕ) : 2*(2^(e+2))^2∣count (2^(e+2)*m) := by
  apply lift_central Nat.prime_two (e+1) _ m hm hu
  intro d _ _
  let t:=2^(e+1)*d
  have ev : 2∣t := ⟨2^e*d,by dsimp [t]; rw [pow_succ']; ring⟩
  have form : 2*t=2^(e+2)*d := by dsimp [t]; rw [pow_succ' 2 (e+1)]; ring
  have co:=kept_coprime 2 (2*t) Nat.prime_two
  have q:=central_mod Nat.prime_two (Or.inr ev) (co.mul_left ((co.pow_left (e+2)).pow_left 2))
    (show 2*(2^(e+2))^2∣2*(2*t)^2 from ⟨d^2,by rw [form]; ring⟩)
  rw [form] at q
  exact q.symm.dvd

theorem two_low {m : ℕ} (hm : 0<m) (hu : ¬2∣m) : 4∣count (2*m) := by
  have h:=lift_central (p:=2) (q:=4) Nat.prime_two 0 (fun d hd hunit => by
    have plus : (8:ℤ) ∣ ((2*d).centralBinom:ℤ)+d.centralBinom := by exact_mod_cast binary_sum d hunit
    have even : (2:ℤ) ∣ (d.centralBinom:ℤ) := by exact_mod_cast Nat.two_dvd_centralBinom_of_one_le hd
    norm_num
    omega) m hm hu
  simpa using h

theorem two_first_pair {m : ℕ} (hm : 0<m) (hu : ¬2∣m) :
    8 ∣ count (2*m)+2*count m := by
  apply Int.natCast_dvd_natCast.mp
  push_cast
  simp only [cast_count]
  apply invert_dvd 2 8 (fun d => primitive (2*d)+2*primitive d) _ m hm hu
  intro d hd hunit
  rw [sum_add_distrib,← mul_sum,primitive_sum d hd]
  have h:=primitive_layer Nat.prime_two hd hunit 0
  norm_num at h
  rw [h]
  have plus : (8:ℤ) ∣ ((2*d).centralBinom:ℤ)+d.centralBinom := by exact_mod_cast binary_sum d hunit
  convert plus using 1 <;> ring

end Conjectures.CatalanDivisibility
