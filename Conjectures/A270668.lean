module

public import Conjectures.DominoRecurrence
public import Mathlib.RingTheory.PowerSeries.Basic

/-! # A270668 · Domino tilings with the central square removed

Mathar conjectured a rational generating function for five-row boards of
length 4k+1. Each domino induces opposite arrows on its two cells. Cutting
the board into columns gives transfer matrices indexed by its five-bit
boundary masks. A finite quadratic identity among the first ten boundary
vectors persists under every transfer and gives the denominator below.
The first nine counts determine the numerator.

Source: https://oeis.org/A270668
-/
@[expose] public section
namespace Conjectures.Domino
open PowerSeries
open scoped PowerSeries
noncomputable section

theorem mathar_generating_function :
    (PowerSeries.mk fun k => (T (2*k) 2 : ℚ)) *
      ((X-1)*(X^2-7*X+1)*(X^2-23*X+1)*(X^4-161*X^3+576*X^2-161*X+1)) =
      -1-4*X+543*X^2-6238*X^3+17032*X^4-6238*X^5+543*X^6-4*X^7-X^8 := by
  let F : ℚ⟦X⟧ := PowerSeries.mk boardValue
  let P : ℚ⟦X⟧ :=
    C (-1 : ℚ)*X^0 +
    C (-4 : ℚ)*X^1 +
    C (543 : ℚ)*X^2 +
    C (-6238 : ℚ)*X^3 +
    C (17032 : ℚ)*X^4 +
    C (-6238 : ℚ)*X^5 +
    C (543 : ℚ)*X^6 +
    C (-4 : ℚ)*X^7 +
    C (-1 : ℚ)*X^8
  have h :
      C (-1 : ℚ)*(X^0*F) +
      C (192 : ℚ)*(X^1*F) +
      C (-5760 : ℚ)*(X^2*F) +
      C (49283 : ℚ)*(X^3*F) +
      C (-147264 : ℚ)*(X^4*F) +
      C (147264 : ℚ)*(X^5*F) +
      C (-49283 : ℚ)*(X^6*F) +
      C (5760 : ℚ)*(X^7*F) +
      C (-192 : ℚ)*(X^8*F) +
      C (1 : ℚ)*(X^9*F)=P := by

    ext n
    by_cases hn : n < 9
    · have small (j : ℕ) (hj : j < 9) : boardValue j=firstValues ⟨j,hj⟩ := initial_values ⟨j,hj⟩
      interval_cases n <;>
        simp (disch:=decide) only [map_add,coeff_C_mul,coeff_X_pow_mul',P,coeff_X_pow,F,coeff_mk] <;>
        norm_num [small,firstValues]
    · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show 9 ≤ n by omega)
      rw [Nat.add_comm] at hk
      subst n
      have shift (i j : ℕ) (he : k+9=j+i) : coeff (k+9) (X^i*F)=coeff j F :=
        he ▸ coeff_X_pow_mul F i j
      simp only [map_add,coeff_C_mul,P,coeff_X_pow,
        shift 0 (k+9) (by omega),
        shift 1 (k+8) (by omega),
        shift 2 (k+7) (by omega),
        shift 3 (k+6) (by omega),
        shift 4 (k+5) (by omega),
        shift 5 (k+4) (by omega),
        shift 6 (k+3) (by omega),
        shift 7 (k+2) (by omega),
        shift 8 (k+1) (by omega),
        shift 9 (k+0) (by omega),F,coeff_mk]

      simp (disch:=omega) only [if_neg,mul_zero,add_zero]
      have hr:=board_recurrence k
      simp only [relation,smul_eq_mul,Nat.add_zero] at hr
      linear_combination -hr
  change F*_ = _
  simp only [P,map_neg,map_one,map_ofNat] at h
  linear_combination h

end
end Conjectures.Domino

#print axioms Conjectures.Domino.mathar_generating_function
