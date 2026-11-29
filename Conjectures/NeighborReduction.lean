import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Reduction of the three path eigenvalues in characteristic two

In an odd-order group of roots of unity, reduction at a prime above two
has trivial kernel. Applying this to the sixth power of a path root shows
that an even product of three nonzero factors has a factor equal to two.
-/

namespace Conjectures.NeighborSum
open Finset
variable {R F : Type*} [CommRing R] [IsDomain R] [Field F]

def factor (z : Rˣ) : R := 1 + (z : R) + (↑z⁻¹ : R)

private theorem odd_cast_one (f : R →+* F) (h2 : (2:F)=0) {m : ℕ} (hm : Odd m) :
    (m:F)=1 := by
  obtain ⟨c,rfl⟩ := hm
  push_cast
  linear_combination (c:F)*h2

theorem odd_kernel (f : R →+* F) (h2 : (2:F)=0) {m : ℕ} (hm : Odd m)
    {x : R} (hx : x^m=1) (hf : f x=1) : x=1 := by
  by_contra hn
  have hs : (∑ i ∈ range m, x^i)=0 := by
    rcases mul_eq_zero.mp (show (∑ i ∈ range m, x^i)*(x-1)=0 by
      rw [geom_sum_mul, hx, sub_self]) with h | h
    · exact h
    · exact False.elim (hn (sub_eq_zero.mp h))
  have hc := congrArg f hs
  simpa [map_sum, hf, odd_cast_one f h2 hm] using hc

theorem reduced_factor (f : R →+* F) (h2 : (2:F)=0) {m : ℕ} (hm : Odd m)
    (z : Rˣ) (hz : (z:R)^(2*m)=1) (hsq : (z:R)^2≠1)
    (hf : f (factor z)=0) : factor z=0 ∨ factor z=2 := by
  have hmul : factor z * (z:R) = (z:R)^2+(z:R)+1 := by
    simp only [factor, add_mul, one_mul, Units.inv_mul]
    ring
  have hpoly : (f (z:R))^2+f (z:R)+1=0 := by
    have e := congrArg f hmul
    simpa [hf] using e.symm
  have h3 : (f (z:R))^3=1 := by
    linear_combination (f (z:R)-1)*hpoly
  have h6 : (z:R)^6=1 := by
    apply odd_kernel f h2 hm
    · calc ((z:R)^6)^m = ((z:R)^(2*m))^3 := by rw [←pow_mul,←pow_mul]; congr 1 <;> omega
           _ = 1 := by rw [hz,one_pow]
    · rw [map_pow,show 6=3*2 by decide,pow_mul,h3,one_pow]
  have hsplit : ((z:R)^3-1)*((z:R)^3+1)=0 := by linear_combination h6
  rcases mul_eq_zero.mp hsplit with h | h
  · left
    have hz1 : (z:R)-1≠0 := by
      intro e; apply hsq; rw [sub_eq_zero.mp e,one_pow]
    have hprod : ((z:R)^2+(z:R)+1)*((z:R)-1)=0 := by linear_combination h
    have e := (mul_eq_zero.mp hprod).resolve_right hz1
    exact (mul_eq_zero.mp (hmul.trans e)).resolve_right z.ne_zero
  · right
    have hz1 : (z:R)+1≠0 := by
      intro e; apply hsq
      have hneg : (z:R) = -1 := eq_neg_of_add_eq_zero_left e
      rw [hneg]; norm_num
    have hprod : ((z:R)^2-(z:R)+1)*((z:R)+1)=0 := by linear_combination h
    have e := (mul_eq_zero.mp hprod).resolve_right hz1
    have he : (factor z-2)*(z:R)=0 := by
      rw [sub_mul,hmul]; linear_combination e
    exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_right z.ne_zero)

end Conjectures.NeighborSum
