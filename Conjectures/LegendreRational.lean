module

public import Mathlib.RingTheory.PowerSeries.WellKnown
public import Mathlib.RingTheory.Polynomial.ShiftedLegendre
public import Mathlib.Tactic

/-! # A trivariate reciprocal as iterated formal series

Write the denominator as (1-yz) - x(1+y)(1+z).
The coefficient of x^m is (1+y)^m (1+z)^m /(1-yz)^(m+1).
All three variables below are independent formal indeterminates.
-/

@[expose] public section
namespace Conjectures.LegendreDiagonal
open Finset PowerSeries
noncomputable section

abbrev U := PowerSeries ℚ
abbrev B := PowerSeries U
abbrev T := PowerSeries B

def g (R : Type*) [CommRing R] : PowerSeries R := (invOneSubPow R 1).val

theorem g_pow (R : Type*) [CommRing R] (k : ℕ) :
    g R^k=(invOneSubPow R k).val := by
  induction k with
  | zero => simp [invOneSubPow_zero]
  | succ k ih => rw [pow_succ,ih,invOneSubPow_add]; rfl

theorem g_mul (R : Type*) [CommRing R] : (1-X)*g R=1 := by
  have h := (invOneSubPow R 1).inv_val
  rw [invOneSubPow_inv_eq_one_sub_pow,pow_one] at h
  exact h

theorem bin_coeff (R : Type*) [CommRing R] (m j : ℕ) :
    coeff j ((1+X:PowerSeries R)^m)=(m.choose j:R) := by
  have h : (1+X:PowerSeries R)^m=(((1+Polynomial.X:Polynomial R)^m).toPowerSeries) := by simp
  rw [h,Polynomial.coeff_coe,Polynomial.coeff_one_add_X_pow]

def yzInv : B := rescale (X:U) (g U)
def yzDen : B := 1-C (X:U)*X
def numer : B := (1+X)*C (1+X:U)

theorem zy_mul : yzDen*yzInv=1 := by
  simpa [yzDen,yzInv,map_sub,PowerSeries.rescale_X] using congrArg (rescale (X:U)) (g_mul U)

def denom : T := C yzDen-C numer*X
def reciprocal : T := mk fun m => numer^m*yzInv^(m+1)

theorem reciprocal_eq : denom*reciprocal=1 := by
  unfold denom
  rw [sub_mul]
  have e : C numer*X*reciprocal=(C numer*reciprocal)*X := by ring
  rw [e]
  apply PowerSeries.ext
  intro n
  cases n with
  | zero => simp [coeff_C_mul,reciprocal,zy_mul]
  | succ n =>
    simp only [map_sub,coeff_C_mul,reciprocal,coeff_mk,coeff_succ_mul_X,coeff_one,Nat.succ_ne_zero,if_false]
    rw [show yzInv^(n+1+1)=yzInv*yzInv^(n+1) by ring, pow_succ numer]
    linear_combination numer^n*numer*yzInv^(n+1)*(zy_mul)

def x : T := X
def y : T := C (X:B)
def z : T := C (C (X:U))

theorem denominator_variables : denom=1-x-x*y-y*z-x*z-x*y*z := by
  simp only [denom,yzDen,numer,x,y,z,map_sub,map_add,map_mul,map_one]
  ring

theorem yz_coeff (m j : ℕ) : coeff j (yzInv^(m+1))=X^j*((m+j).choose m:U) := by
  rw [yzInv,←map_pow,g_pow,coeff_rescale,invOneSubPow_val_succ_eq_mk_add_choose,coeff_mk]

def component (m s t j : ℕ) : ℚ :=
  ((m+j).choose m:ℚ)*(m.choose (s-j):ℚ)*(m.choose (t-j):ℚ)

theorem coefficient (m s t : ℕ) :
    coeff t (coeff s (coeff m reciprocal))=∑ j∈range (min s t+1), component m s t j := by
  have row : coeff m reciprocal=C ((1+X:U)^m)*(yzInv^(m+1)*(1+X)^m) := by
    simp only [reciprocal,coeff_mk,numer,mul_pow,map_pow]
    ring
  rw [row,coeff_C_mul,coeff_mul (n:=s) (yzInv^(m+1)) ((1+X)^m),Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  simp only [yz_coeff,bin_coeff,mul_sum,map_sum]
  let f (j : ℕ) := if j≤t then component m s t j else 0
  calc
    _ = ∑ j∈range (s+1), f j := by
      apply sum_congr rfl
      intro j _
      have e : (1+X:U)^m*(X^j*((m+j).choose m:U)*(m.choose (s-j):U))=
          C (((m+j).choose m:ℚ)*(m.choose (s-j):ℚ))*((1+X:U)^m*X^j) := by
        simp only [map_mul,map_natCast]
        ring
      rw [e,coeff_C_mul,coeff_mul_X_pow',bin_coeff]
      by_cases h : j≤t <;> simp [f,component,h]
    _ = _ := by
      rw [←sum_filter]
      congr 1
      ext j
      simp only [mem_filter,mem_range]
      omega

theorem interchange (m s t : ℕ) :
    coeff t (coeff s (coeff m reciprocal))=coeff s (coeff t (coeff m reciprocal)) := by
  rw [coefficient,coefficient,min_comm]
  apply sum_congr rfl
  intro j _
  unfold component
  ring

end
end Conjectures.LegendreDiagonal
