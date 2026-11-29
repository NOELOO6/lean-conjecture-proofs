module

public import Conjectures.PathSineVectors

/-! # Trace of a path power and the parity of closed-walk counts -/

@[expose] public section
namespace Conjectures.PathCosines
open SimpleGraph Matrix Finset Real
open scoped Matrix
noncomputable section

def closedWalks (d s : ℕ) := ∑ i : Fin d,
  Nat.card {w : (pathGraph d).Walk i i // w.length=s}

theorem trace_walks (R : Type*) [Semiring R] (d s : ℕ) :
    ((pathGraph d).adjMatrix R ^ s).trace = (closedWalks d s:R) := by
  classical
  simp only [closedWalks,Nat.cast_sum,Matrix.trace,Matrix.diag_apply,adjMatrix_pow_apply_eq_card_walk,
    Nat.card_eq_fintype_card]
  rfl

def waves (d : ℕ) : Matrix (Fin d) (Fin d) ℝ := fun i j => vec j i

theorem spectral_trace (d s : ℕ) :
    (closedWalks d s:ℝ)=∑ j : Fin d,eigenval j^s := by
  classical
  let A:=(pathGraph d).adjMatrix ℝ
  let V:=waves d
  let D:=diagonal (@eigenval d)
  have unit : IsUnit V := Matrix.linearIndependent_cols_iff_isUnit.mp (eigen_independent d)
  have diag : A*V=V*D := by
    ext i j
    have e:=congrFun (eigen_eq j) i
    change (∑ k,A i k*V k j)=_ at e
    change (∑ k,A i k*V k j)=(V*diagonal (@eigenval d)) i j
    rw [Matrix.mul_diagonal]
    exact e.trans (mul_comm ..)
  have powers : A^s*V=V*D^s := by
    induction s with
    | zero => simp
    | succ s ih =>
      rw [pow_succ,Matrix.mul_assoc,diag,← Matrix.mul_assoc,ih,Matrix.mul_assoc,← pow_succ]
  have sim : A^s=V*D^s*V⁻¹ := by
    rw [← powers,Matrix.mul_assoc,Matrix.mul_nonsing_inv _ (V.isUnit_iff_isUnit_det.mp unit),mul_one]
  rw [← trace_walks ℝ]
  change (A^s).trace=_
  rw [sim,Matrix.trace_mul_comm,← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul _ (V.isUnit_iff_isUnit_det.mp unit),one_mul]
  simp [D,Matrix.diagonal_pow,Matrix.trace]

theorem walks_even (d s : ℕ) : 2∣closedWalks d (s+1) := by
  classical
  let A:=(pathGraph d).adjMatrix ℕ
  let U:=upper ℕ d
  have sym : Aᵀ=A := by dsimp [A]; exact SimpleGraph.isSymm_adjMatrix _
  have e : (A^s*Uᵀ).trace=(A^s*U).trace := calc
    _ = ((A^s*Uᵀ)ᵀ).trace := (Matrix.trace_transpose _).symm
    _ = (U*A^s).trace := by rw [Matrix.transpose_mul,Matrix.transpose_transpose,Matrix.transpose_pow,sym]
    _ = _ := Matrix.trace_mul_comm ..
  refine ⟨(A^s*U).trace,?_⟩
  rw [← show ((pathGraph d).adjMatrix ℕ^(s+1)).trace=closedWalks d (s+1) by simpa using trace_walks ℕ d (s+1)]
  change (A^(s+1)).trace=_
  rw [pow_succ,show A^s*A=A^s*(U+Uᵀ) by rw [← show A=U+Uᵀ from adj_split ℕ d]]
  rw [Matrix.mul_add,Matrix.trace_add,e,two_mul]

end
end Conjectures.PathCosines
