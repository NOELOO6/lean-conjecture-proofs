module

public import Conjectures.EulerCoefficients
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! # Inverting the triangle of polynomial coefficients

The source polynomials Pₙ are the images of the monomials under a
linear change of basis. The inverse rows satisfy Q₀ = 1 and
Qₙ₊₁ + Qₙ = x Eₙ(x). Truncating at any finite size gives an ordinary
square matrix with both inverse identities.
-/

@[expose] public section
namespace Conjectures.EulerTriangle
open Polynomial Finset Matrix
open scoped BigOperators
noncomputable section

def original : ℕ → Poly
  | 0 => 1
  | n+1 => C (1/2:ℚ)*(1+X)*((1+X)^n+X^n)

def row : ℕ → Poly
  | 0 => 1
  | n+1 => X*euler n-row n

def transform (p : Poly) : Poly := C (p.coeff 0)+C (1/2:ℚ)*(1+X)*twice (divX p)
def transHom : Poly →+ Poly where
  toFun := transform
  map_zero' := by simp [transform,twice]
  map_add' p q := by simp [transform,divX_add,twice,add_comp,mul_add]; ring

theorem transform_scale (c : ℚ) (p : Poly) : transform (C c*p)=C c*transform p := by
  simp only [transform,coeff_C_mul,map_mul,divX_C_mul,twice_scale]; ring

theorem transform_power (n : ℕ) : transform (X^n)=original n := by
  cases n with
  | zero => simp [transform,original,twice]
  | succ n => simp [transform,original,coeff_X_pow,divX_X_pow,twice,pow_comp,add_comm X (1:Poly)]

theorem inverse_row (n : ℕ) : transform (row n)=X^n := by
  induction n with
  | zero => simpa [row,original] using transform_power 0
  | succ n ih =>
    rw [row,show transform (X*euler n-row n)=transform (X*euler n)-transform (row n)
      from map_sub transHom _ _,ih]
    have div : divX (X*euler n)=euler n := by ext j; simp
    simp only [transform,coeff_X_mul_zero,C_0,zero_add,div,euler_eq]
    have h : (C (1/2:ℚ):Poly)*2=1 := by rw [←C_ofNat,←C_mul]; norm_num
    rw [show C (1/2:ℚ)*(1+X)*(2*X^n)=(C (1/2:ℚ)*2)*((1+X)*X^n) by ring,h,one_mul,pow_succ]
    ring

theorem row_bound {n k : ℕ} (h : n<k) : (row n).coeff k=0 := by
  induction n generalizing k with
  | zero => simp [row,coeff_one,show k≠0 by omega]
  | succ n ih =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k≠0 by omega)
    rw [row,coeff_sub,coeff_X_mul,euler_coeff_bound n j (by omega),ih (by omega),sub_zero]

theorem row_top (n : ℕ) : (row n).coeff n=1 := by
  cases n with
  | zero => simp [row]
  | succ n => rw [row,coeff_sub,coeff_X_mul,euler_top,row_bound (by omega),sub_zero]

theorem row_degree (n : ℕ) : (row n).natDegree≤n :=
  natDegree_le_iff_coeff_eq_zero.mpr fun k h => row_bound h

def origMatrix (N : ℕ) : Matrix (Fin N) (Fin N) ℚ := fun i j => (original i).coeff j
def invMatrix (N : ℕ) : Matrix (Fin N) (Fin N) ℚ := fun i j => (row i).coeff j

theorem both_products (N : ℕ) : invMatrix N*origMatrix N=1 ∧ origMatrix N*invMatrix N=1 := by
  have eq : invMatrix N*origMatrix N=1 := by
    ext i j
    have exp := (row i).as_sum_range_C_mul_X_pow' (lt_of_le_of_lt (row_degree _) i.isLt)
    have h := congrArg transHom exp
    rw [map_sum] at h
    change transform (row i)=∑ k∈range N, transform (C ((row i).coeff k)*X^k) at h
    simp only [inverse_row,transform_scale,transform_power] at h
    have e := congrArg (fun p : Poly => p.coeff j) h.symm
    simp only [finsetSum_coeff,coeff_C_mul,coeff_X_pow] at e
    rw [Matrix.mul_apply,Matrix.one_apply]
    change (∑ k : Fin N,(row i.val).coeff k.val*(original k.val).coeff j.val)=_
    rw [Fin.sum_univ_eq_sum_range (fun k => (row i.val).coeff k*(original k).coeff j.val)]
    simpa only [Fin.ext_iff,eq_comm] using e
  exact ⟨eq,mul_eq_one_comm.mp eq⟩

theorem matrix_inverse (N : ℕ) : (origMatrix N)⁻¹=invMatrix N := Matrix.inv_eq_left_inv (both_products N).1

end
end Conjectures.EulerTriangle
