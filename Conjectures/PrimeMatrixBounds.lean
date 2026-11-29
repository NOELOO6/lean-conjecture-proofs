module

public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Tactic

/-! # Variational bounds for the largest eigenvalue of a real symmetric matrix -/
@[expose] public section
namespace Conjectures.PrimeLCM
open Finset Matrix
open scoped MatrixOrder Matrix.Norms.L2Operator
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def quad (A : Matrix ι ι ℝ) (v : ι → ℝ) : ℝ := ∑ i, v i * ∑ j,A i j*v j

def squares (v : ι → ℝ) : ℝ := ∑ i,v i^2

def top (A : Matrix ι ι ℝ) : ℝ := sSup (spectrum ℝ A)

theorem top_le_iff [Nonempty ι] (A : Matrix ι ι ℝ) (hs : A.IsHermitian) (b : ℝ) :
    top A ≤ b ↔ ∀ v, quad A v ≤ b*squares v := by
  have hb : BddAbove (spectrum ℝ A) := by rw [hs.spectrum_real_eq_range_eigenvalues];exact (Set.finite_range _).bddAbove
  have he : (spectrum ℝ A).Nonempty := by rw [hs.spectrum_real_eq_range_eigenvalues];exact Set.range_nonempty _
  rw [top,csSup_le_iff hb he,←le_algebraMap_iff_spectrum_le (show IsSelfAdjoint A from hs),Matrix.le_iff,posSemidef_iff_dotProduct_mulVec]
  have hh : (algebraMap ℝ (Matrix ι ι ℝ) b-A).IsHermitian := by
    rw [Matrix.algebraMap_eq_diagonal];exact (isHermitian_diagonal _).sub hs
  rw [and_iff_right hh]
  apply forall_congr';intro v
  have eqn : star v ⬝ᵥ ((algebraMap ℝ (Matrix ι ι ℝ) b - A) *ᵥ v)=b*squares v-quad A v := by
    rw [Matrix.sub_mulVec,dotProduct_sub,Algebra.algebraMap_eq_smul_one,Matrix.smul_mulVec,one_mulVec]
    simp only [star_trivial,
      dotProduct,Pi.smul_apply,smul_eq_mul,squares,quad,Finset.mul_sum,mulVec]
    congr 1
    apply sum_congr rfl;intro i _;ring
  rw [eqn,sub_nonneg]

theorem quad_le_top [Nonempty ι] (A : Matrix ι ι ℝ) (hs : A.IsHermitian) (v : ι → ℝ) :
    quad A v≤top A*squares v := (top_le_iff A hs _).mp le_rfl v

theorem weighted_bound (A : Matrix ι ι ℝ) (hs : ∀ i j,A i j=A j i) (hn : ∀ i j,0≤A i j)
    (u : ι → ℝ) (hu : ∀ i,0<u i) (b : ℝ) (rows : ∀ i,(∑ j,A i j*u j)≤b*u i)
    (v : ι → ℝ) : quad A v ≤ b*squares v := by
  let t (i j : ι) := A i j*u j*(v i^2/u i)
  have pair (i j : ι) : 2*(v i*(A i j*v j)) ≤ t i j+t j i := by
    dsimp [t];rw [←hs i j]
    have e : 0≤A i j*((u j*v i-u i*v j)^2/(u i*u j)) :=
      mul_nonneg (hn ..) (div_nonneg (sq_nonneg _) (mul_pos (hu _) (hu _)).le)
    have alg : A i j*(u j*v i-u i*v j)^2/(u i*u j) =
        A i j*u j*(v i^2/u i)+A i j*u i*(v j^2/u j)-2*(v i*(A i j*v j)) := by
      field_simp [(hu i).ne', (hu j).ne'];ring
    rw [←mul_div_assoc,alg] at e;linarith
  have all : 2*quad A v≤(∑ i,∑ j,t i j)+(∑ j,∑ i,t j i) := by
    conv_rhs => rhs;rw [sum_comm]
    simp only [quad,Finset.mul_sum,←sum_add_distrib]
    exact sum_le_sum fun i _ => sum_le_sum fun j _ => pair i j
  have one : (∑ i,∑ j,t i j)≤b*squares v := by
    rw [squares,Finset.mul_sum];apply sum_le_sum;intro i _
    simp only [t,←sum_mul]
    calc
      _ ≤ (b*u i)*(v i^2/u i) := mul_le_mul_of_nonneg_right (rows i) (div_nonneg (sq_nonneg _) (hu _).le)
      _ = _ := by field_simp [(hu i).ne']
  linarith
end
end Conjectures.PrimeLCM
