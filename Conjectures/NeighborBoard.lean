import Conjectures.PathSineVectors
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.ToLin

/-! # The cubic neighbour-sum equation in the discrete sine basis

Adding the central cell turns the three-dimensional neighbour operator
into three copies of the one-dimensional closed-neighbour matrix. The
Kronecker product of the three sine bases therefore diagonalizes it.
-/

namespace Conjectures.NeighborSum
open Finset Matrix Conjectures.PathCosines
open scoped Kronecker Matrix
noncomputable section

def Close {m : ℕ} (i j : Fin m) : Prop := i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1
open Classical in
def N (m : ℕ) : Matrix (Fin m × Fin m × Fin m) (Fin m × Fin m × Fin m) ℚ :=
  fun p q => if p≠q ∧ Close p.1 q.1 ∧ Close p.2.1 q.2.1 ∧ Close p.2.2 q.2.2 then 1 else 0
def a (n : ℕ) : ℕ := Module.finrank ℚ (LinearMap.ker (Matrix.toLin' (N (3*n-1)-1)))

def J (m : ℕ) := 1 + (SimpleGraph.pathGraph m).adjMatrix ℝ
def basisMat (m : ℕ) : Matrix (Fin m) (Fin m) ℝ := fun i j => vec j i
def value {m : ℕ} (j : Fin m) := 1+eigenval j
def cube {m : ℕ} (A : Matrix (Fin m) (Fin m) ℝ) := A ⊗ₖ (A ⊗ₖ A)

theorem basis_diagonal (m : ℕ) : J m * basisMat m = basisMat m * diagonal (@value m) := by
  classical
  ext i j
  have h:=congrFun (eigen_eq j) i
  rw [show J m = 1+(SimpleGraph.pathGraph m).adjMatrix ℝ from rfl,add_mul,one_mul,
    Matrix.add_apply,Matrix.mul_diagonal]
  change vec j i + _ = vec j i *(1+eigenval j)
  change ((SimpleGraph.pathGraph m).adjMatrix ℝ *ᵥ vec j) i = _ at h
  change vec j i + ((SimpleGraph.pathGraph m).adjMatrix ℝ *ᵥ vec j) i = _
  rw [h]
  change vec j i+eigenval j * vec j i = _
  ring

open Classical in
theorem closed_entry (m : ℕ) (i j : Fin m) : J m i j = if Close i j then 1 else 0 := by
  classical
  by_cases he : i=j
  · subst j
    simp [J,Close,Matrix.one_apply,SimpleGraph.adjMatrix_apply]
  · have hn : i.val ≠ j.val := fun h => he (Fin.ext h)
    have hh : (SimpleGraph.pathGraph m).Adj i j ↔ Close i j := by
      rw [SimpleGraph.pathGraph_adj]
      unfold Close
      omega
    simp only [J,Matrix.add_apply,Matrix.one_apply,if_neg he,zero_add,SimpleGraph.adjMatrix_apply,hh]

theorem original_cube (m : ℕ) :
    (N m - 1).map (Rat.castHom ℝ) = cube (J m) - diagonal (fun _ => (2:ℝ)) := by
  classical
  ext p q
  have hc : cube (J m) p q =
      (if Close p.1 q.1 then (1 : ℝ) else 0) *
      ((if Close p.2.1 q.2.1 then 1 else 0) * (if Close p.2.2 q.2.2 then 1 else 0)) := by
    change J m p.1 q.1 * (J m p.2.1 q.2.1 * J m p.2.2 q.2.2) = _
    rw [closed_entry, closed_entry, closed_entry]
  rw [Matrix.map_apply, Matrix.sub_apply, Matrix.sub_apply, hc]
  simp only [map_sub, Matrix.one_apply, N, Matrix.diagonal_apply]
  by_cases he : p=q
  · subst q
    simp [Close] <;> norm_num
  · by_cases h1 : Close p.1 q.1 <;> by_cases h2 : Close p.2.1 q.2.1 <;>
      by_cases h3 : Close p.2.2 q.2.2 <;> simp [he,h1,h2,h3]

theorem cube_mul {m : ℕ} (A B : Matrix (Fin m) (Fin m) ℝ) : cube (A*B)=cube A*cube B := by
  simp only [cube,mul_kronecker_mul]

theorem det_cube_ne {m : ℕ} (A : Matrix (Fin m) (Fin m) ℝ) (h : A.det ≠ 0) :
    (cube A).det ≠ 0 := by
  simp [cube,Matrix.det_kronecker,h]

theorem spectrum_of_cube {n : ℕ} (h : a n ≠ 0) :
    ∃ i j k : Fin (3*n-1), value i*value j*value k=2 := by
  classical
  by_contra! hn
  let m := 3*n-1
  let V := cube (basisMat m)
  let f (p : Fin m × Fin m × Fin m) := value p.1 * (value p.2.1 * value p.2.2)
  let D := diagonal f
  have dV : V.det ≠ 0 := det_cube_ne _ (isUnit_iff_ne_zero.mp <|
    (Matrix.isUnit_iff_isUnit_det _).mp (Matrix.linearIndependent_cols_iff_isUnit.mp (eigen_independent m)))
  have e : cube (J m) * V = V * D := by
    change cube (J m) * cube (basisMat m) = cube (basisMat m) * D
    rw [←cube_mul,basis_diagonal,cube_mul]
    congr 1
    simp only [cube,Matrix.diagonal_kronecker_diagonal,D,f]
  let H := (N m-1).map (Rat.castHom ℝ)
  have commute : H*V = V*diagonal (fun p => f p-2) := by
    have hD : diagonal (fun p => f p-2) = D-diagonal (fun _ => (2:ℝ)) := by
      ext i j
      by_cases he : i=j <;> simp [D,he,Matrix.diagonal_apply]
    rw [hD,Matrix.mul_sub,show H = cube (J m)-diagonal (fun _ => (2:ℝ)) from original_cube m,
      sub_mul,e]
    congr 1
    ext i j
    simp [Matrix.diagonal_mul,Matrix.mul_diagonal,mul_comm]
  have hd : (diagonal (fun p => f p-2)).det≠0 := by
    rw [Matrix.det_diagonal]
    exact Finset.prod_ne_zero_iff.mpr fun p _ => sub_ne_zero.mpr (by
      simpa only [f,←mul_assoc] using hn p.1 p.2.1 p.2.2)
  have hH : H.det≠0 := by
    have hh := congrArg Matrix.det commute
    rw [Matrix.det_mul,Matrix.det_mul] at hh
    intro h0
    exact (mul_ne_zero dV hd) (by rw [←hh,h0,zero_mul])
  have hr : (N m-1).det≠0 := by
    intro he
    apply hH
    change ((N m-1).map (Rat.castHom ℝ)).det=0
    exact ((Rat.castHom ℝ).map_det (N m-1)).symm.trans (by rw [he,map_zero])
  have unit := (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hr)
  have inj : Function.Injective (Matrix.toLin' (N m-1)) := Matrix.mulVec_injective_of_isUnit unit
  apply h
  change Module.finrank ℚ (LinearMap.ker (Matrix.toLin' (N m-1)))=0
  rw [LinearMap.ker_eq_bot.mpr inj]
  simp

end
end Conjectures.NeighborSum
