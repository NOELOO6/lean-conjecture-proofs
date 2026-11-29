module

public import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
public import Mathlib.Combinatorics.SimpleGraph.Hasse
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.Tactic

/-! # Sine eigenvectors of the finite path

The missing left and right neighbours are supplied by the two zero
boundary values of the sine function at integer multiples of π.
-/

@[expose] public section
namespace Conjectures.PathCosines
open SimpleGraph Matrix Finset Real
noncomputable section
open scoped Matrix

instance pathAdjDecidable (d : ℕ) : DecidableRel (pathGraph d).Adj := fun i j =>
  decidable_of_iff _ pathGraph_adj.symm

def upper (R : Type*) [Zero R] [One R] (d : ℕ) : Matrix (Fin d) (Fin d) R :=
  fun i j => if i.val+1=j.val then 1 else 0

theorem adj_split (R : Type*) [Semiring R] (d : ℕ) :
    (pathGraph d).adjMatrix R=upper R d+(upper R d)ᵀ := by
  classical
  ext i j
  simp only [adjMatrix_apply,pathGraph_adj,Matrix.add_apply,transpose_apply,upper]
  split_ifs <;> simp_all <;> omega

def theta {d : ℕ} (j : Fin d) := ((j.val:ℝ)+1)*π/(d+1)
def eigenval {d : ℕ} (j : Fin d) := 2*cos (theta j)
def vec {d : ℕ} (j : Fin d) (i : Fin d) := sin (((i.val:ℝ)+1)*theta j)

theorem theta_bounds {d : ℕ} (j : Fin d) : 0<theta j ∧ theta j<π := by
  have H : (j.val:ℝ)<d := by exact_mod_cast j.isLt
  unfold theta
  constructor
  · positivity
  · apply (div_lt_iff₀ (by positivity)).mpr
    nlinarith [mul_pos (sub_pos.mpr H) Real.pi_pos]

theorem eigenval_inj (d : ℕ) : Function.Injective (@eigenval d) := by
  intro i j eq
  have eq':=Real.strictAntiOn_cos.injOn (show theta i ∈ Set.Icc 0 π from
    ⟨(theta_bounds i).1.le,(theta_bounds i).2.le⟩)
    (show theta j ∈ Set.Icc 0 π from ⟨(theta_bounds j).1.le,(theta_bounds j).2.le⟩)
    (show cos (theta i)=cos (theta j) by unfold eigenval at eq; linarith)
  unfold theta at eq'
  apply Fin.ext
  have h : (i.val:ℝ)+1=(j.val:ℝ)+1 :=
    mul_right_cancel₀ Real.pi_ne_zero ((div_left_inj' (by positivity : (d:ℝ)+1≠0)).mp eq')
  exact_mod_cast add_right_cancel h

theorem sin_right {d : ℕ} (j : Fin d) : sin (((d:ℝ)+1)*theta j)=0 := by
  rw [theta,show ((d:ℝ)+1)*(((j.val:ℝ)+1)*π/(d+1))=(j.val+1:ℕ)*π by
    push_cast; field_simp,Real.sin_nat_mul_pi]

theorem neighbour_right {d : ℕ} (j i : Fin d) :
    (upper ℝ d *ᵥ vec j) i=sin (((i.val:ℝ)+2)*theta j) := by
  classical
  change ∑ k,upper ℝ d i k*vec j k=_
  by_cases h : i.val+1<d
  · let t : Fin d:=⟨i.val+1,h⟩
    rw [sum_eq_single t]
    · simp [upper,t,vec]; congr 2; ring
    · intro k _ ne
      rw [upper,if_neg (fun e => ne (Fin.ext e.symm)),zero_mul]
    · simp
  · have allz : ∀ k : Fin d,upper ℝ d i k=0 := fun k => if_neg (by omega)
    simp only [allz,zero_mul,sum_const_zero]
    have hi : (i.val:ℝ)+2=(d:ℝ)+1 := by exact_mod_cast (show i.val+2=d+1 by omega)
    rw [hi,sin_right]

theorem neighbour_left {d : ℕ} (j i : Fin d) :
    ((upper ℝ d)ᵀ *ᵥ vec j) i=sin ((i.val:ℝ)*theta j) := by
  classical
  change ∑ k,upper ℝ d k i*vec j k=_
  by_cases h : 0 < i.val
  · let t : Fin d:=⟨i.val-1,by omega⟩
    have ht : t.val+1=i.val := by dsimp [t]; omega
    rw [sum_eq_single t]
    · rw [upper,if_pos ht,one_mul,vec]
      congr 2; exact_mod_cast ht
    · intro k _ ne
      rw [upper,if_neg (fun e => ne (Fin.ext (by dsimp [t]; omega))),zero_mul]
    · simp
  · have allz : ∀ k : Fin d,upper ℝ d k i=0 := fun k => if_neg (by omega)
    simp [allz,show i.val=0 by omega]

theorem eigen_eq {d : ℕ} (j : Fin d) :
    (pathGraph d).adjMatrix ℝ *ᵥ vec j=eigenval j • vec j := by
  rw [adj_split,Matrix.add_mulVec]
  ext i
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,neighbour_right,neighbour_left,vec,eigenval]
  rw [show ((i.val:ℝ)+2)*theta j=((i.val:ℝ)+1)*theta j+theta j by ring,
    show (i.val:ℝ)*theta j=((i.val:ℝ)+1)*theta j-theta j by ring,Real.sin_add,Real.sin_sub]
  ring

theorem eigen_independent (d : ℕ) : LinearIndependent ℝ (@vec d) := by
  apply Module.End.eigenvectors_linearIndependent' ((pathGraph d).adjMatrix ℝ).mulVecLin _ (eigenval_inj d)
  intro j
  refine ⟨Module.End.mem_eigenspace_iff.mpr (eigen_eq j),?_⟩
  intro eq
  let i : Fin d:=⟨0,by have h:=j.isLt; omega⟩
  have h:=congrFun eq i
  have nz:=(Real.sin_pos_of_pos_of_lt_pi (theta_bounds j).1 (theta_bounds j).2).ne'
  exact nz (by simpa [vec,i] using h)

end
end Conjectures.PathCosines
