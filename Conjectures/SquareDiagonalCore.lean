module

public import Conjectures.PowerSeriesFixedPoint
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.Tactic

/-! # Normalizing the diagonal with exponent (m+1)²

The degree m coefficient of the large power is divisible by (m+1)²
over the integers. Bézout's identity expresses the quotient using
only ring operations and a formal derivative, so the same expression
also makes sense after reduction modulo two.
-/

@[expose] public section
namespace Conjectures.SquareDiagonal
open PowerSeries SeriesFixedPoint
open scoped PowerSeries
noncomputable section
variable {R S : Type*} [CommRing R] [CommRing S]

def degree (j : ℕ) := (j+2)^2
def geom (d : R) : PowerSeries R := mk (d^·)

theorem geom_expand (d : R) : geom d=1+C d*(X*geom d) := by
  ext n
  cases n with
  | zero => simp [geom,coeff_zero_eq_constantCoeff_apply]
  | succ n => simp [geom,coeff_C_mul,coeff_succ_X_mul,pow_succ,mul_comm]

theorem geom_inverse (d : R) : (1-C d*X)*geom d=1 := by
  linear_combination geom_expand d

def quotient (f : PowerSeries R) (j : ℕ) : R :=
  coeff (j+1) (f^degree j)-(j+3)*coeff j (f^(degree j-1)*derivative R f)

def diagonal (f : PowerSeries R) (j : ℕ) : R :=
  quotient f j+coeff j (f^degree j*geom (degree j:R))

theorem degree_eq (j : ℕ) : (degree j : R)=1+((j: R)+1)*(j+3) := by
  simp [degree]; ring

theorem derivative_identity (f : PowerSeries R) (j : ℕ) :
    ((j:R)+1)*coeff (j+1) (f^degree j)=
      (degree j:R)*coeff j (f^(degree j-1)*derivative R f) := by
  rw [mul_comm ((j:R)+1),← coeff_derivative,derivative_pow,mul_assoc,
    show (degree j:PowerSeries R)=C (degree j:R) by simp,coeff_C_mul]

theorem quotient_mul (f : PowerSeries R) (j : ℕ) :
    (degree j:R)*quotient f j=coeff (j+1) (f^degree j) := by
  unfold quotient
  linear_combination coeff (j+1) (f^degree j)*degree_eq (R:=R) j +
    ((j:R)+3)*derivative_identity f j

theorem quotient_index (f : PowerSeries R) (j : ℕ) :
    ((j:R)+1)*quotient f j=coeff j (f^(degree j-1)*derivative R f) := by
  unfold quotient
  linear_combination derivative_identity f j+
    coeff j (f^(degree j-1)*derivative R f)*degree_eq (R:=R) j

theorem coeff_geom (f : PowerSeries R) (j : ℕ) (d : R) :
    coeff (j+1) (f*geom d)=coeff (j+1) f+d*coeff j (f*geom d) := by
  have eq : f*geom d=f+C d*(X*(f*geom d)) := by linear_combination f*geom_expand d
  conv_lhs => rw [eq,map_add,coeff_C_mul,coeff_succ_X_mul]

theorem diagonal_mul (f : PowerSeries R) (j : ℕ) :
    (degree j:R)*diagonal f j=coeff (j+1) (f^degree j*geom (degree j:R)) := by
  rw [diagonal,mul_add,quotient_mul,coeff_geom]

theorem geom_map (φ : R →+* S) (d : R) :
    map φ (geom d)=geom (φ d) := by ext n; simp [geom]

theorem deriv_map (φ : R →+* S) (f : PowerSeries R) :
    map φ (derivative R f)=derivative S (map φ f) := by
  ext n
  simp only [coeff_map,coeff_derivative,map_mul,map_add,map_one,map_natCast]

theorem diagonal_map (φ : R →+* S) (f : PowerSeries R) (j : ℕ) :
    diagonal (map φ f) j=φ (diagonal f j) := by
  simp only [diagonal,quotient,map_add,map_sub,map_mul,map_natCast,map_ofNat,
    ← coeff_map,map_pow,geom_map,deriv_map]

end
end Conjectures.SquareDiagonal
