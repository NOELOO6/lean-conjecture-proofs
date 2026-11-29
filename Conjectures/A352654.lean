/-
Two diagonals for a Legendre coefficient

Can one Legendre polynomial coefficient be read along two different diagonals of the same
rational power series?

Evaluate the ordinary Legendre polynomial Pₘ at (1+t)/(1−t) and take the coefficient of
tᵐ⁺¹. Peter Bala conjectured that this also counts the coefficients of xᵐyᵐzᵐ⁺¹ and
xᵐyᵐ⁺¹zᵐ in the reciprocal of 1−x−xy−yz−xz−xyz. Lean verifies both equalities for every m
≥ 0.

The coefficient of xᵐ in the reciprocal is (1+y)ᵐ(1+z)ᵐ/(1−yz)ᵐ⁺¹. Expanding gives the
same finite binomial sum as the Legendre coefficient. The proof checks the reciprocal by
multiplication in three independent formal variables and recovers Rodrigues’ formula for
the ordinary Legendre polynomial from Mathlib’s shifted normalization.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A352654.md
-/

module

public import Conjectures.LegendreRodrigues

/-! # OEIS A352654 — two neighboring diagonals of a rational function

Use the standard Legendre polynomial evaluated at (1+x)/(1-x).
Its coefficient and both proposed off-diagonals have the same finite
binomial sum.
-/

@[expose] public section
namespace Conjectures.LegendreDiagonal
open Finset PowerSeries
noncomputable section

def mobius : U := (1+X)*g ℚ
def argument : U := X*g ℚ

theorem mobius_den : (1-X)*mobius=1+X := by
  calc
    _ = (1+X)*((1-X)*g ℚ) := by unfold mobius; ring
    _ = _ := by rw [g_mul,mul_one]

theorem half_argument : Polynomial.aeval mobius affine= -argument := by
  simp only [affine,map_mul,map_sub,map_one,Polynomial.aeval_C,Polynomial.aeval_X]
  change C (1/2:ℚ)*(1-mobius)= -argument
  have h : 2*C (1/2:ℚ)=(1:U) := by
    change C (2:ℚ)*C (1/2:ℚ)=C 1
    rw [←map_mul]
    norm_num
  unfold mobius argument
  linear_combination C (1/2:ℚ)*(g_mul ℚ) * (-1) - (X*g ℚ)*(h)

def binSum (m : ℕ) : ℚ :=
  ∑ j∈range (m+1), if j=0 then 0 else (m.choose j:ℚ)*((m+j).choose m:ℚ)*(m.choose (j-1):ℚ)

theorem argument_coeff (m j : ℕ) (hj : j≤m) :
    coeff (m+1) (argument^j)=if j=0 then 0 else (m.choose (j-1):ℚ) := by
  cases j with
  | zero => simp [coeff_one]
  | succ j =>
    rw [argument,mul_pow,g_pow,coeff_X_pow_mul',if_pos (by omega),
      invOneSubPow_val_succ_eq_mk_add_choose,coeff_mk]
    have he : j+(m+1-(j+1))=m := by omega
    rw [he]
    simp

theorem legendre_expansion (m : ℕ) :
    Polynomial.aeval mobius (legendre m)=∑ j∈range (m+1),
      C ((m.choose j:ℚ)*((m+j).choose m:ℚ))*argument^j := by
  rw [legendre,Polynomial.aeval_comp,half_argument]
  simp only [shifted,Polynomial.shiftedLegendre,Polynomial.map_sum,Polynomial.map_mul,
    Polynomial.map_pow,Polynomial.map_C,Polynomial.map_X,map_sum,map_mul,map_pow,
    Polynomial.aeval_C,Polynomial.aeval_X]
  apply sum_congr rfl
  intro j _
  rw [show (-argument)^j=(-1:U)^j*argument^j by rw [←mul_pow,neg_one_mul]]
  simp only [map_mul,map_pow,map_neg,map_one,map_natCast,Int.cast_mul,Int.cast_pow,Int.cast_neg,Int.cast_one,Int.cast_natCast]
  have hn : (-1:U)^j*(-1:U)^j=1 := by rw [←mul_pow]; norm_num
  linear_combination (m.choose j:U)*((m+j).choose m:U)*argument^j*hn

theorem legendre_coeff (m : ℕ) : coeff (m+1) (Polynomial.aeval mobius (legendre m))=binSum m := by
  rw [legendre_expansion,binSum,map_sum]
  apply sum_congr rfl
  intro j hj
  rw [coeff_C_mul,argument_coeff m j (Nat.le_of_lt_succ (mem_range.mp hj))]
  split <;> simp_all

theorem reciprocal_coeff (m : ℕ) : coeff (m+1) (coeff m (coeff m reciprocal))=binSum m := by
  rw [coefficient,binSum,min_eq_left (by omega)]
  apply sum_congr rfl
  intro j hj
  have h : j≤m := by have := mem_range.mp hj; omega
  rw [component,Nat.choose_symm h]
  cases j with
  | zero => simp
  | succ j =>
    have e : m+1-(j+1)=m-j := by omega
    rw [e,Nat.choose_symm (by omega : j≤m)]
    simp only [Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
    ring

theorem diagonals (m : ℕ) :
    coeff (m+1) (Polynomial.aeval mobius (legendre m))=coeff (m+1) (coeff m (coeff m reciprocal)) ∧
    coeff (m+1) (Polynomial.aeval mobius (legendre m))=coeff m (coeff (m+1) (coeff m reciprocal)) := by
  rw [legendre_coeff,←reciprocal_coeff]
  exact ⟨rfl,interchange ..⟩

end
end Conjectures.LegendreDiagonal
