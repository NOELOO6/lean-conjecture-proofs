module

public import Mathlib.RingTheory.PowerSeries.Catalan
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.Tactic

/-! # The logarithmic derivative of the Catalan series

With D = X d/dX and C the Catalan series, the quadratic equation gives
2 DC = C(C + DC − 1). The coefficients of the second factor are the
central binomial coefficients in positive degrees.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

abbrev Series := ℚ⟦X⟧
def E (f : Series) := X*derivative ℚ f

theorem E_coeff (f : Series) (n : ℕ) : coeff n (E f)=n*coeff n f := by
  cases n with
  | zero => simp [E]
  | succ n => rw [E,mul_comm,coeff_succ_mul_X,coeff_derivative]; push_cast; ring

theorem E_mul (f g : Series) : E (f*g)=E f*g+f*E g := by
  simp only [E,Derivation.leibniz,smul_eq_mul]; ring

theorem E_pow (f : Series) (k : ℕ) : E (f^k)=k*f^(k-1)*E f := by
  rw [E,derivative_pow,E]; ring

theorem E_Xpow (k : ℕ) : E ((X:Series)^k)=(k:Series)*X^k := by
  cases k with
  | zero => simp [E,derivative_one]
  | succ k => rw [E_pow]; simp [E,pow_succ]; ring

def catQ : Series := PowerSeries.map (Nat.castRingHom ℚ) catalanSeries
def catLog : Series := catQ+E catQ-1

theorem cat_coeff (n : ℕ) : coeff n catQ=(catalan n:ℚ) := by simp [catQ]
theorem catLog_coeff (n : ℕ) : coeff n catLog=if n=0 then 0 else (n.centralBinom:ℚ) := by
  rw [catLog,map_sub,map_add,E_coeff,cat_coeff,coeff_one]
  by_cases h : n=0
  · simp [h]
  · rw [if_neg h,← succ_mul_catalan_eq_centralBinom]
    simp only [if_neg h,Nat.cast_mul,Nat.cast_add,Nat.cast_one]; ring

theorem cat_equation : catQ=1+X*catQ^2 := by
  have h:=congrArg (PowerSeries.map (Nat.castRingHom ℚ)) catalanSeries_sq_mul_X_add_one
  unfold catQ
  rw [map_add,map_mul,map_pow,map_one,map_X,add_comm ( _ * _),mul_comm (_ ^ 2)] at h
  exact h.symm

theorem cat_differential : 2*E catQ=catQ*catLog := by
  have h:=cat_equation
  have d:=congrArg (derivative ℚ) h
  simp only [map_add,derivative_one,zero_add,Derivation.leibniz,smul_eq_mul,derivative_pow,
    derivative_X,Nat.cast_ofNat,Nat.reduceSubDiff,pow_one,mul_one] at d
  unfold catLog E
  linear_combination X*catQ*d - (2*X*derivative ℚ catQ+catQ)*h

def geomTerm (k : ℕ) : Series := mk fun n => if k∣n then 1 else 0
def harmonic (k : ℕ) : Series := geomTerm k-1

theorem harmonic_coeff {k : ℕ} (hk : 0<k) (n : ℕ) :
    coeff n (harmonic k)=if 0<n ∧ k∣n then 1 else 0 := by
  rw [harmonic,map_sub,geomTerm,coeff_mk,coeff_one]
  by_cases h : n=0
  · simp [h]
  · simp [h,show 0<n by omega]

theorem geom_cancel {k : ℕ} (hk : 0<k) : geomTerm k*(1-(X:Series)^k)=1 := by
  ext n
  rw [mul_sub,mul_one,map_sub,coeff_mul_X_pow',geomTerm,coeff_mk,coeff_one]
  by_cases h : k≤n
  · simp only [if_pos h,coeff_mk,Nat.dvd_sub_iff_left h (dvd_refl k),sub_self,if_neg (show n≠0 by omega)]
  · rw [if_neg h,sub_zero]
    by_cases hn : n=0
    · simp [hn]
    · simp [hn,show ¬k∣n from fun d => h (Nat.le_of_dvd (by omega) d)]

theorem plus_log {k : ℕ} (hk : 0<k) :
    (1+(X:Series)^k)*(harmonic k-2*harmonic (2*k))=X^k := by
  have a:=geom_cancel hk
  have b:=geom_cancel (show 0<2*k by omega : 0<2*k)
  rw [show X^(2*k)=(X:Series)^k*X^k by rw [← pow_add]; congr 1; omega] at b
  unfold harmonic
  apply mul_right_cancel₀ (b:=1-X^k) (by
    intro h
    have hh:=congrArg constantCoeff h
    simpa [zero_pow hk.ne'] using hh)
  linear_combination (1+X^k)*a - 2*b

end
end Conjectures.CatalanDivisibility
