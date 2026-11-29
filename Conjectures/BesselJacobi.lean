module

public import Conjectures.BesselTransforms

/-! # The Jacobi continued fraction of the Bessel numbers

Its successive linear coefficients are 1, 2, 3, …, and every quadratic
numerator is X². A depth-d truncation determines all coefficients below
degree 2d. Shifting every linear coefficient up by one implements the
binomial transform.
-/

@[expose] public section
namespace Conjectures.Bessel
open PowerSeries Conjectures.Reversion
open scoped PowerSeries
noncomputable section

def truncation (b : ℕ) : ℕ → S
  | 0 => 0
  | d+1 => strip b (truncation (b+1) d)

def jacobi (b : ℕ) : S := mk fun n => coeff n (truncation b (n+1))

theorem truncations_agree (d k b : ℕ) : Close (2*d) (truncation b d) (truncation b (d+k)) := by
  induction d generalizing b with
  | zero => simp [Close]
  | succ d ih =>
    rw [Nat.succ_add]
    simpa only [truncation, Nat.mul_succ] using strip_close b (ih (b+1))

theorem truncation_close (d b : ℕ) : Close (2*d) (truncation b d) (jacobi b) := by
  apply (close_iff ..).mpr
  intro i hi
  rw [jacobi,coeff_mk]
  by_cases h : d ≤ i+1
  · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
    rw [hk]
    exact (close_iff ..).mp (truncations_agree d k b) i hi
  · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ d by omega)
    rw [hk]
    exact ((close_iff ..).mp (truncations_agree (i+1) k b) i (by omega)).symm

theorem jacobi_eq (b : ℕ) : jacobi b=strip b (jacobi (b+1)) := by
  ext n
  have hc := strip_close b (truncation_close n (b+1))
  exact (close_iff ..).mp hc n (by omega) |> fun e => (by simpa [jacobi,truncation] using e)

theorem binom_truncation (d b : ℕ) : binom (truncation b d)=truncation (b+1) d := by
  induction d generalizing b with
  | zero => exact binom_zero
  | succ d ih => rw [truncation,truncation,binom_strip,ih]

theorem binom_jacobi (b : ℕ) : binom (jacobi b)=jacobi (b+1) := by
  ext n
  have hc := binom_close (truncation_close (n+1) b)
  have eq := (close_iff ..).mp hc n (by omega)
  rw [binom_truncation] at eq
  exact eq.symm.trans ((close_iff ..).mp (truncation_close (n+1) (b+1)) n (by omega))

end
end Conjectures.Bessel
