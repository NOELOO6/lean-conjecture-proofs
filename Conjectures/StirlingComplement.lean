module

public import Conjectures.ComplementaryCorners
public import Conjectures.StirlingChangeOfBasis
public import Mathlib.LinearAlgebra.Matrix.Block

/-! Complementary minors exchange the shifted first-kind determinant for
a determinant of finite differences of powers of order m. -/

@[expose] public section
namespace Conjectures.StirlingMinors
open Matrix Finset Classical
noncomputable section

def original (n k m : ℕ) : ℚ :=
  (square k (fun i j => ((n+m+i+1).stirlingFirst (n+j+1):ℚ))).det

def signedBlock (n i j : ℕ) := signedFirst (n+i+1) (n+j+1)
def secondBlock (n i j : ℕ) := second (n+i+1) (n+j+1)

theorem triangular_block (n L : ℕ) : (square L (signedBlock n)).det=1 := by
  rw [det_of_isLowerTriangular]
  · simp [square,signedBlock,first_diag]
  · intro i j hij
    apply first_zero
    change i.val<j.val at hij
    omega

theorem inverse_block (n L : ℕ) : square L (signedBlock n)*square L (secondBlock n)=1 := by
  ext i j
  let f (v : ℕ) := signedFirst (n+i+1) v*second v (n+j+1)
  have big:=orthogonal (r:=n+i.val+1) (L:=(n+1)+L) (by have:=i.isLt;omega) (n+j.val+1)
  change (∑ v∈range ((n+1)+L), f v)=_ at big
  rw [sum_range_add] at big
  have small : (∑ v∈range (n+1), f v)=0 := by
    apply sum_eq_zero;intro v hv
    have lt:=mem_range.mp hv
    simp [f,second_zero (show v<n+j.val+1 by omega)]
  rw [small,zero_add] at big
  rw [mul_apply,one_apply]
  simp only [square,signedBlock,secondBlock,of_apply]
  rw [Fin.sum_univ_eq_sum_range (fun v => signedFirst (n+i.val+1) (n+v+1)*second (n+v+1) (n+j.val+1)) L]
  simpa only [f,square,signedBlock,secondBlock,of_apply,Nat.add_right_cancel_iff,Nat.add_left_cancel_iff,Fin.val_inj,
    Nat.add_right_comm n 1] using big

private theorem signs (i j n m : ℕ) :
    signedFirst (n+(m+i)+1) (n+j+1) =
      ((-1:ℚ)^m*(-1:ℚ)^i)*(-1:ℚ)^j*((n+m+i+1).stirlingFirst (n+j+1):ℚ) := by
  unfold signedFirst
  rw [show n+(m+i)+1+(n+j+1)=(n+n)+(m+i+j)+2 by omega]
  simp only [pow_add,←mul_pow,neg_mul_neg,one_mul,one_pow]
  ring_nf

theorem sign_removal (n k m : ℕ) :
    (square k (fun i j => signedBlock n (m+i) j)).det=(-1:ℚ)^(m*k)*original n k m := by
  let A := square k (fun i j => ((n+m+i+1).stirlingFirst (n+j+1):ℚ))
  let v (i : Fin k) : ℚ := (-1:ℚ)^i.val
  have e : square k (fun i j => signedBlock n (m+i) j)=
      of (fun i j : Fin k => (-1:ℚ)^m*v i * (v j*A i j)) := by
    ext i j;simpa only [square,signedBlock,A,v,of_apply,mul_assoc] using signs i j n m
  rw [e]
  let B : Matrix (Fin k) (Fin k) ℚ := of (fun i j => v j*A i j)
  change (of (fun i j : Fin k => ((-1:ℚ)^m*v i)*B i j)).det=_
  rw [det_mul_column (fun i : Fin k => (-1:ℚ)^m*v i) B]
  change (∏ i : Fin k,(-1:ℚ)^m*v i)*(of (fun i j : Fin k => v j*A i j)).det=_
  rw [det_mul_row v A,prod_mul_distrib,prod_const,card_univ,Fintype.card_fin,←pow_mul]
  have vv : (∏ i : Fin k,v i)*(∏ i : Fin k,v i)=1 := by
    rw [←prod_mul_distrib]
    simp [v,←mul_pow]
  change _=_*A.det
  linear_combination ((-1:ℚ)^(m*k)*A.det)*(vv)

theorem original_as_second (n k m : ℕ) :
    original n k m=(square m (fun i j => secondBlock n (k+i) j)).det := by
  have e:=complementary_corners m k (signedBlock n) (secondBlock n)
    (triangular_block n _) (inverse_block n _)
  rw [sign_removal] at e
  exact mul_left_cancel₀ (by positivity : (-1:ℚ)^(m*k) ≠ 0) e

end
end Conjectures.StirlingMinors
