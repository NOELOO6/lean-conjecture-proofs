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
