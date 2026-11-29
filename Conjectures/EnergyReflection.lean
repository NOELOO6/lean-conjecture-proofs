module

public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.Tactic.Linarith

/-! # A trace lower bound for the energy of a symmetric matrix -/

@[expose] public section
namespace Conjectures.Honeycomb
open Matrix Unitary BigOperators
noncomputable section

variable {V : Type*} [Fintype V] [DecidableEq V]

def energy {A : Matrix V V ℝ} (h : A.IsHermitian) := ∑ i, |h.eigenvalues i|

theorem unitary_diag_bound (W : unitary (Matrix V V ℝ)) (i : V) : |(W : Matrix V V ℝ) i i| ≤ 1 := by
  let M : Matrix V V ℝ := W
  have eq : ∑ j, M j i * M j i = 1 := by
    have h := congrArg (fun B : Matrix V V ℝ => B i i) (Unitary.coe_star_mul_self W)
    simpa [M,Matrix.mul_apply] using h
  have sq := Finset.single_le_sum (f := fun j : V => M j i * M j i)
    (fun j _ => mul_self_nonneg _) (Finset.mem_univ i)
  rw [eq] at sq
  change |M i i| ≤ 1
  exact abs_le.mpr ⟨by nlinarith,by nlinarith⟩

theorem trace_le_energy {A : Matrix V V ℝ} (h : A.IsHermitian) (R : unitary (Matrix V V ℝ)) :
    ((R : Matrix V V ℝ)*A).trace ≤ energy h := by
  let U := h.eigenvectorUnitary
  let W : unitary (Matrix V V ℝ) := star U * R * U
  have spectral : A = (U : Matrix V V ℝ) * diagonal h.eigenvalues * (star U : Matrix V V ℝ) := by
    simpa [U,Unitary.conjStarAlgAut_apply] using h.spectral_theorem
  have eq : ((R : Matrix V V ℝ)*A).trace =
      ∑ i, (W : Matrix V V ℝ) i i * h.eigenvalues i := by
    conv_lhs => rw [spectral,← Matrix.mul_assoc,← Matrix.mul_assoc,Matrix.trace_mul_comm]
    simp [W,← Matrix.mul_assoc,Matrix.trace]
  rw [eq]
  apply Finset.sum_le_sum
  intro i hi
  calc
    _ ≤ |(W : Matrix V V ℝ) i i * h.eigenvalues i| := le_abs_self _
    _ = |(W : Matrix V V ℝ) i i| * |h.eigenvalues i| := abs_mul .. 
    _ ≤ 1 * |h.eigenvalues i| := mul_le_mul_of_nonneg_right (unitary_diag_bound W i) (abs_nonneg _)
    _ = _ := one_mul _

end
end Conjectures.Honeycomb
