module

public import Conjectures.LozengeColumns

/-! # Mathar's binomial forms for the fifth and sixth columns

Equations (123) and (124) first subtract intersecting pairs from the
unrestricted binomial counts and then apply a polynomial correction.
This verifies these first displayed expressions as well as the
expanded column polynomials.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching
noncomputable section

def binPoly (x : ℚ) : ℕ → ℚ
  | 0 => 1
  | k+1 => binPoly x k*(x-k)/(k+1)

theorem binPoly_choose (n k : ℕ) : binPoly n k=(n.choose k:ℚ) := by
  induction k with
  | zero => simp [binPoly]
  | succ k ih =>
    rw [binPoly,ih]
    by_cases h : k≤n
    · have eq := congrArg (fun i : ℕ => (i:ℚ)) (n.choose_succ_right_eq k)
      push_cast [Nat.cast_sub h] at eq
      apply (div_eq_iff (by positivity)).mpr
      linarith
    · simp [Nat.choose_eq_zero_of_lt (by omega : n<k),Nat.choose_eq_zero_of_lt (by omega : n<k+1)]

def edgeNumber (m : ℕ) := 3*(bases m).card

theorem edgeNumber_eq (m : ℕ) : (edgeNumber m:ℚ)=3*((m:ℚ)+2)*((m:ℚ)+1)/2 := by
  have h := congrArg (fun i : ℕ => (i:ℚ)) (bases_card m)
  push_cast at h
  simp only [edgeNumber,Nat.cast_mul,Nat.cast_ofNat]
  linear_combination (3/2:ℚ)*h

theorem edgeNumber_ge (m : ℕ) : 2≤edgeNumber m := by
  have h := bases_card m
  unfold edgeNumber
  nlinarith

def correction5 (n : ℚ) :=
  (4704-3102*n+1845*n^3-2031*n^2+60*n^4-315*n^5+63*n^6)/4

def correction6 (n : ℚ) :=
  (-131088+61472*n-41206*n^3+69420*n^2-90*n^6-918*n^7+153*n^8-10851*n^4+9828*n^5)/16

theorem mathar_five (m : ℕ) (hm : 1≤m) :
    qcount m 5=((edgeNumber m).choose 5:ℚ)
      -3*((m:ℚ)+1)^2*((edgeNumber m-2).choose 3:ℚ)+correction5 ((m:ℚ)+2) := by
  rw [qcount5 m hm,←binPoly_choose,←binPoly_choose,Nat.cast_sub (edgeNumber_ge m),edgeNumber_eq]
  norm_num [binPoly,poly5,correction5] <;> ring

theorem mathar_six (m : ℕ) (hm : 1≤m) :
    qcount m 6=((edgeNumber m).choose 6:ℚ)
      -3*((m:ℚ)+1)^2*((edgeNumber m-2).choose 4:ℚ)+correction6 ((m:ℚ)+2) := by
  rw [qcount6 m hm,←binPoly_choose,←binPoly_choose,Nat.cast_sub (edgeNumber_ge m),edgeNumber_eq]
  norm_num [binPoly,poly6,correction6] <;> ring

end
end Conjectures.Lozenge
