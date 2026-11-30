import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-! The Cassini invariant for Fibonacci cycles, including its lift at the
ramified prime 5. The classical sign change is discussed by R. C. Johnson,
Fibonacci numbers and matrices, §5.4.1. -/
namespace FibonacciNorm

def norm {R : Type*} [CommRing R] (x y : R) := y^2-x*y-x^2

theorem norm_step {R : Type*} [CommRing R] (x y : R) :
    norm y (x+y) = -norm x y := by unfold norm; ring

theorem norm_change {R : Type*} [CommRing R] (x y h a b : R) :
    norm (x+h*a) (y+h*b) = norm x y +
      h*((-y-2*x)*a+(2*y-x)*b) + h^2*norm a b := by unfold norm; ring

/-- The divided invariant has no choice of lift when the reduction lies on
the line y = 3x in characteristic 5. -/
theorem lift_independent (x k a b m : ℤ) :
    25*m ∣ norm (x+5*m*a) (3*x+5*k+5*m*b) - norm x (3*x+5*k) := by
  use (-x-k)*a+(x+2*k)*b+m*norm a b
  unfold norm
  ring

theorem ramified_value (x k : ℤ) : norm x (3*x+5*k) = 5*(x^2+5*x*k+5*k^2) := by
  unfold norm; ring

theorem ramified_step (x k : ℤ) :
    (3*x+5*k)^2+5*(3*x+5*k)*(-x-2*k)+5*(-x-2*k)^2 = -(x^2+5*x*k+5*k^2) := by ring

open Polynomial in
theorem norm_surjective_prime (p : ℕ) [hp : Fact p.Prime] (p5 : p ≠ 5) :
    Function.Surjective (fun a : ZMod p × ZMod p => norm a.1 a.2) := by
  classical
  rcases hp.out.eq_two_or_odd with rfl | odd
  · decide
  intro u
  have five : (5 : ZMod p) ≠ 0 := by
    change ((5:ℕ) : ZMod p) ≠ 0
    exact fun h => p5 ((Nat.prime_dvd_prime_iff_eq hp.out (by decide)).mp ((ZMod.natCast_eq_zero_iff 5 p).mp h))
  have two : (2 : ZMod p) ≠ 0 := by
    change ((2:ℕ) : ZMod p) ≠ 0
    exact fun h => (hp.out.coprime_iff_not_dvd.mp (Nat.odd_iff.mpr odd).coprime_two_left.symm) ((ZMod.natCast_eq_zero_iff 2 p).mp h)
  let f : (ZMod p)[X] := X^2-C (4*u)
  let g : (ZMod p)[X] := C (-5)*X^2
  have fdeg : f.degree = 2 := degree_X_pow_sub_C (by decide) _
  have gdeg : g.degree = 2 := by rw [show g = C (-5)*X^2 from rfl, degree_C_mul (neg_ne_zero.mpr five),degree_X_pow]; rfl
  obtain ⟨z,x,h⟩ := FiniteField.exists_root_sum_quadratic fdeg gdeg (by simpa [ZMod.card] using odd)
  simp only [f,g,eval_mul,eval_sub,eval_pow,eval_X,eval_C] at h
  refine ⟨(x,(z+x)/2),?_⟩
  dsimp [norm]
  field_simp
  linear_combination h

/-- A unit value cannot have both partial derivatives vanish away from 5. -/
theorem nonsingular (p : ℕ) [hp : Fact p.Prime] (p5 : p ≠ 5)
    {x y : ZMod p} (hu : norm x y ≠ 0) : -y-2*x ≠ 0 ∨ 2*y-x ≠ 0 := by
  by_contra! h
  have five : (5 : ZMod p) ≠ 0 := by
    change ((5:ℕ) : ZMod p) ≠ 0
    exact fun h => p5 ((Nat.prime_dvd_prime_iff_eq hp.out (by decide)).mp ((ZMod.natCast_eq_zero_iff 5 p).mp h))
  have eq : 5*y=0 := by linear_combination -h.1+2*h.2
  have ey := (mul_eq_zero.mp eq).resolve_left five
  have ex : x=0 := by simpa [ey] using h.2
  simp [norm,ex,ey] at hu

end FibonacciNorm

namespace FibonacciNorm

private theorem cast_norm (p : ℕ) (x y : ℤ) :
    ((norm x y : ℤ) : ZMod p) = norm (x : ZMod p) (y : ZMod p) := by
  unfold norm
  push_cast
  rfl

private theorem linear_correction {p : ℕ} [Fact p.Prime] (D E t : ℤ)
    (unit : (D : ZMod p) ≠ 0 ∨ (E : ZMod p) ≠ 0) :
    ∃ a b : ℤ, (p : ℤ) ∣ t+D*a+E*b := by
  obtain h | h := unit
  · let z : ZMod p := -(t : ZMod p) / (D : ZMod p)
    refine ⟨z.val,0,(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp ?_⟩
    push_cast
    rw [ZMod.natCast_zmod_val]
    dsimp [z]
    field_simp
    ring
  · let z : ZMod p := -(t : ZMod p) / (E : ZMod p)
    refine ⟨0,z.val,(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp ?_⟩
    push_cast
    rw [ZMod.natCast_zmod_val]
    dsimp [z]
    field_simp
    ring

/-- Every integer prime to p is a value of the Cassini norm modulo every
positive power of p, for all primes p other than five. -/
theorem unit_at_prime_power (p : ℕ) [hp : Fact p.Prime] (p5 : p ≠ 5)
    (u : ℤ) (hu : (u : ZMod p) ≠ 0) (j : ℕ) :
    ∃ x y : ℤ, (p:ℤ)^(j+1) ∣ norm x y-u := by
  induction j with
  | zero =>
    obtain ⟨⟨x,y⟩,eq⟩ := norm_surjective_prime p p5 (u : ZMod p)
    refine ⟨x.val,y.val,?_⟩
    rw [zero_add,pow_one,←ZMod.intCast_zmod_eq_zero_iff_dvd]
    rw [Int.cast_sub,cast_norm]
    simpa using sub_eq_zero.mpr eq
  | succ j ih =>
    obtain ⟨x,y,t,h⟩ := ih
    let q : ℤ := (p:ℤ)^(j+1)
    have pq : (p:ℤ) ∣ q := ⟨(p:ℤ)^j,by dsimp [q]; rw [pow_succ]; ring⟩
    have same : norm (x : ZMod p) (y : ZMod p) = (u : ZMod p) := by
      apply sub_eq_zero.mp
      rw [←cast_norm,←Int.cast_sub,ZMod.intCast_zmod_eq_zero_iff_dvd,h]
      exact dvd_mul_of_dvd_left pq _
    have unit := nonsingular p p5 (same ▸ hu)
    have unit' : ((-y-2*x : ℤ) : ZMod p) ≠ 0 ∨ ((2*y-x : ℤ) : ZMod p) ≠ 0 := by
      push_cast
      exact unit
    obtain ⟨a,b,v,hv⟩ := linear_correction (-y-2*x) (2*y-x) t unit'
    refine ⟨x+q*a,y+q*b, v+(p:ℤ)^j*norm a b,?_⟩
    change norm (x+q*a) (y+q*b)-u = q*p*(v+(p:ℤ)^j*norm a b)
    rw [norm_change]
    change norm x y-u = q*t at h
    have qp : (p:ℤ)^j*p = q := (pow_succ ..).symm
    linear_combination h + q*hv - q*norm a b*qp

end FibonacciNorm

namespace FibonacciNorm

private theorem map_norm {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (x y : R) :
    f (norm x y) = norm (f x) (f y) := by simp [norm]

private theorem prime_power_unit (p j : ℕ) [h : Fact p.Prime] (h5 : p ≠ 5)
    (u : (ZMod (p^(j+1)))ˣ) :
    ∃ x y : ZMod (p^(j+1)), norm x y = u := by
  let d := p^(j+1)
  have hd : p ∣ d := dvd_pow_self _ (by omega)
  let f : ZMod d →+* ZMod p := ZMod.castHom hd _
  let t := (u : ZMod d).val
  have val : (t : ZMod d) = u := ZMod.natCast_zmod_val _
  have reduced : (t : ZMod p) = f u := by rw [←val,map_natCast]
  have nonzero : ((t:ℤ) : ZMod p) ≠ 0 := by
    rw [Int.cast_natCast,reduced]
    exact (u.isUnit.map f).ne_zero
  obtain ⟨x,y,div⟩ := unit_at_prime_power p h5 t nonzero j
  refine ⟨x,y,?_⟩
  rw [←val,←cast_norm]
  apply sub_eq_zero.mp
  rw [←Int.cast_natCast t,←Int.cast_sub,ZMod.intCast_zmod_eq_zero_iff_dvd]
  exact_mod_cast div

/-- Away from 5 every unit residue occurs as the norm of a pair. -/
theorem unit_at_coprime_modulus (d : ℕ) (hd : 0 < d) (h5 : ¬5 ∣ d) (u : (ZMod d)ˣ) :
    ∃ x y : ZMod d, norm x y = u := by
  induction d using Nat.recOnPrimeCoprime with
  | h0 => omega
  | hp p j hp =>
    cases j with
    | zero =>
      simp only [pow_zero] at *
      exact ⟨0,0,Subsingleton.elim _ _⟩
    | succ j =>
      letI : Fact p.Prime := ⟨hp⟩
      exact prime_power_unit p j (fun e => h5 (e ▸ dvd_pow_self _ (by omega))) u
  | h a b ha hb coprime ihA ihB =>
    let f := ZMod.chineseRemainder coprime
    let g := (RingHom.fst (ZMod a) (ZMod b)).comp f.toRingHom
    let h := (RingHom.snd (ZMod a) (ZMod b)).comp f.toRingHom
    obtain ⟨xa,ya,ea⟩ := ihA (by omega) (fun v => h5 (dvd_mul_of_dvd_left v b)) (Units.map g.toMonoidHom u)
    obtain ⟨xb,yb,eb⟩ := ihB (by omega) (fun v => h5 (dvd_mul_of_dvd_right v a)) (Units.map h.toMonoidHom u)
    let x := f.symm (xa,xb)
    let y := f.symm (ya,yb)
    refine ⟨x,y,f.injective ?_⟩
    apply Prod.ext
    · change g (norm x y) = g u
      rw [map_norm]
      simpa [g,x,y] using ea
    · change h (norm x y) = h u
      rw [map_norm]
      simpa [h,x,y] using eb

end FibonacciNorm
