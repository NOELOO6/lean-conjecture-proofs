module

public import Conjectures.RascoeSeries

/-! # Truncations of the continued fraction

One new level improves coefficient agreement by at least one power of X.
This gives the coefficients of the original finite truncations without
assuming an unspecified value for an infinite continued fraction.
-/
@[expose] public section
namespace Conjectures.Rascoe
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

def finiteCF (b : ℕ → ℕ) (k : ℕ) : ℕ → ℚ⟦X⟧
  | 0 => 1
  | n+1 => stepSeries (b k) (finiteCF b (k+1) n)

theorem step_mul (e : ℕ) (f : ℚ⟦X⟧) : (1-X^(e+1)*f)*stepSeries e f=1 :=
  PowerSeries.mul_inv_cancel _ (by simp)

theorem step_difference (e : ℕ) (f g : ℚ⟦X⟧) : stepSeries e f - stepSeries e g =
    X^(e+1)*(f-g)*(stepSeries e f*stepSeries e g) := by
  have hf:=step_mul e f
  have hg:=step_mul e g
  linear_combination stepSeries e g*hf - stepSeries e f*hg

theorem truncation (b : ℕ → ℕ) (n k : ℕ) :
    (X : ℚ⟦X⟧)^n ∣ F b k-finiteCF b k n := by
  induction n generalizing k with
  | zero => simp
  | succ n ih =>
    obtain ⟨u,hu⟩ := ih (k+1)
    rw [F_fraction b k,finiteCF,step_difference,hu]
    refine ⟨X^(b k)*u*(stepSeries (b k) (F b (k+1)) * stepSeries (b k) (finiteCF b (k+1) n)),?_⟩
    simp only [pow_succ];ring

theorem finite_count (b : ℕ → ℕ) (k n d : ℕ) (h : n<d) :
    coeff n (finiteCF b k d)=((wordSlice b k n).card : ℚ) := by
  have v:=X_pow_dvd_iff.mp (truncation b d k) n h
  rw [map_sub,sub_eq_zero] at v
  exact v.symm.trans (word_coefficient ..)

def oddPair (i : ℕ) := 2*(i/2)

def Wd : ℕ → ℕ → PowerSeries ℚ
  | 0, _ => 1
  | d + 1, k => 1 - X ^ (2 * k + 1) * (1 - X ^ (2 * k + 1) * (Wd d (k + 1))⁻¹)⁻¹

def a (n : ℕ) : ℚ := coeff n ((Wd (n + 1) 0)⁻¹)

theorem paired_trunc (d k : ℕ) : (Wd d k)⁻¹=finiteCF oddPair (2*k) (2*d) := by
  induction d generalizing k with
  | zero => simp [Wd,finiteCF]
  | succ d ih =>
    rw [show 2*(d+1)=2*d+1+1 by omega,finiteCF,finiteCF,Wd,ih]
    simp only [stepSeries,oddPair]
    rw [show 2*k/2=k by omega, show (2*k+1)/2=k by omega, show 2*k+1+1=2*(k+1) by omega]

theorem composition_count (n : ℕ) : a n = ((wordSlice oddPair 0 n).card : ℚ) := by
  rw [a,paired_trunc];exact finite_count _ _ _ _ (by omega)

end
end Conjectures.Rascoe
