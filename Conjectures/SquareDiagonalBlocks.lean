module

public import Conjectures.SquareDiagonalBinary

/-! # Four consecutive exponents ending at a power of two

The binary Catalan coefficients are one at degrees 2^k−1. Multiplying
the proposed series by x changes it into (1+x²)(C+C²), so its coefficient
of degree n is the sum of four consecutive Catalan coefficients. For
n > 2 at most one of the corresponding four integers is a power of two.
-/

@[expose] public section
namespace Conjectures.SquareDiagonal
open PowerSeries
open scoped PowerSeries Classical
noncomputable section

def PowerTwo (n : ℕ) := ∃ k : ℕ,n=2^k
def Block (n : ℕ) := ∃ k : ℕ,1<k ∧ (n=2^k ∨ n+1=2^k ∨ n+2=2^k ∨ n+3=2^k)

theorem power_double (m : ℕ) : PowerTwo (2*m) ↔ PowerTwo m := by
  constructor
  · rintro ⟨j,e⟩
    cases j with
    | zero => simp at e
    | succ j => rw [pow_succ] at e; exact ⟨j,by omega⟩
  · rintro ⟨j,rfl⟩
    exact ⟨j+1,by rw [pow_succ,mul_comm]⟩

theorem cat_bits (n : ℕ) : coeff n cat=if PowerTwo (n+1) then 1 else 0 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero =>
      rw [if_pos (show PowerTwo (0+1) from ⟨0,rfl⟩)]
      have h:=congrArg constantCoeff cat_eq
      simpa [coeff_zero_eq_constantCoeff_apply] using h
    | succ m =>
      have h:=congrArg (coeff (m+1)) cat_eq
      simp only [map_add,coeff_one,if_neg (by omega : m+1≠0),zero_add,coeff_succ_X_mul,square] at h
      rw [h,coeff_expand]
      by_cases div : 2∣m
      · obtain ⟨r,rfl⟩:=div
        rw [if_pos (dvd_mul_right _ _),Nat.mul_div_right _ (by decide : 0<2),
          ih _ (by omega),show 2*r+1+1=2*(r+1) by omega,power_double]
      · rw [if_neg div,if_neg]
        rintro ⟨j,e⟩
        cases j with
        | zero => simp at e
        | succ j => rw [pow_succ] at e; omega

theorem far_powers {a b : ℕ} (ha : 2<a) (ab : a<b) (gap : b≤a+3)
    (pa : PowerTwo a) (pb : PowerTwo b) : False := by
  obtain ⟨k,rfl⟩:=pa
  obtain ⟨j,rfl⟩:=pb
  have kj : k<j := by
    by_contra! hi
    have := Nat.pow_le_pow_right (by decide : 0<2) hi
    omega
  have lk : 2≤k := by
    by_contra! h
    interval_cases k <;> norm_num at ha
  have low:=Nat.pow_le_pow_right (by decide : 0<2) lk
  have hi:=Nat.pow_le_pow_right (by decide : 0<2) (show k+1≤j by omega)
  rw [pow_succ] at hi
  change 4≤2^k at low
  omega

theorem block_iff {n : ℕ} (hn : 2<n) : Block n ↔
    PowerTwo n ∨ PowerTwo (n+1) ∨ PowerTwo (n+2) ∨ PowerTwo (n+3) := by
  constructor
  · rintro ⟨k,_,h|h|h|h⟩
    · exact Or.inl ⟨k,h⟩
    · exact Or.inr (Or.inl ⟨k,h⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨k,h⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨k,h⟩))
  · have large (k : ℕ) (h : n≤2^k) : 1<k := by
      by_contra! e; interval_cases k <;> norm_num at h <;> omega
    rintro (⟨k,h⟩|⟨k,h⟩|⟨k,h⟩|⟨k,h⟩)
    · exact ⟨k,large _ (by omega),Or.inl h⟩
    · exact ⟨k,large _ (by omega),Or.inr (Or.inl h)⟩
    · exact ⟨k,large _ (by omega),Or.inr (Or.inr (Or.inl h))⟩
    · exact ⟨k,large _ (by omega),Or.inr (Or.inr (Or.inr h))⟩

theorem target_shift : X*target=(1+X^2)*(cat+cat^2) := by
  unfold target
  linear_combination -(1+X^2)*cat*cat_eq +
    (X^2*cat^3-(1+X^2)*cat)*two_zero

theorem cat_square_coeff (n : ℕ) : coeff n (cat^2)=coeff (n+1) cat := by
  have h:=congrArg (coeff (n+1)) cat_eq
  simpa only [map_add,coeff_one,if_neg (by omega : n+1≠0),zero_add,coeff_succ_X_mul] using h.symm

theorem target_four {n : ℕ} (hn : 2<n) : coeff n target=
    coeff (n-1) cat+coeff n cat+coeff (n+1) cat+coeff (n+2) cat := by
  have h:=congrArg (coeff (n+1)) target_shift
  simp only [coeff_succ_X_mul,add_mul,one_mul,map_add,coeff_X_pow_mul',if_pos (by omega : 2≤n+1),
    show n+1-2=n-1 by omega,cat_square_coeff,show n-1+1=n by omega] at h
  linear_combination h

theorem target_parity (n : ℕ) (hn : 2<n) : coeff n target=1 ↔ Block n := by
  rw [target_four hn,block_iff hn]
  simp only [cat_bits,show n-1+1=n by omega]
  have h₀₁:=far_powers (a:=n) (b:=n+1) hn (by omega) (by omega)
  have h₀₂:=far_powers (a:=n) (b:=n+2) hn (by omega) (by omega)
  have h₀₃:=far_powers (a:=n) (b:=n+3) hn (by omega) (by omega)
  have h₁₂:=far_powers (a:=n+1) (b:=n+2) (by omega) (by omega) (by omega)
  have h₁₃:=far_powers (a:=n+1) (b:=n+3) (by omega) (by omega) (by omega)
  have h₂₃:=far_powers (a:=n+2) (b:=n+3) (by omega) (by omega) (by omega)
  by_cases a : PowerTwo n <;> by_cases b : PowerTwo (n+1) <;>
    by_cases c : PowerTwo (n+2) <;> by_cases d : PowerTwo (n+3) <;> simp_all

end
end Conjectures.SquareDiagonal
