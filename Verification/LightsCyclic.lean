import Mathlib.RingTheory.AdjoinRoot
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

namespace LightsCyclic
open Polynomial Finset
open scoped Polynomial
abbrev F := ZMod 2

/-- The characteristic polynomials of the path, in characteristic two. -/
def pathPoly : ℕ → F[X]
  | 0 => 1
  | 1 => X
  | k+2 => X*pathPoly (k+1)+pathPoly k

theorem path_monic_degree : ∀ n, (pathPoly n).Monic ∧ (pathPoly n).natDegree=n :=
  Nat.twoStepInduction (by simp [pathPoly]) (by simp [pathPoly]) (fun n a b => by
    rw [pathPoly]
    have dm : (X*pathPoly (n+1)).natDegree=n+2 := by
      rw [natDegree_X_mul b.1.ne_zero,b.2]
    have lt : (pathPoly n).natDegree < (X*pathPoly (n+1)).natDegree := by rw [a.2,dm]; omega
    exact ⟨(monic_X.mul b.1).add_of_left (degree_lt_degree lt),
      (natDegree_add_eq_left_of_natDegree_lt lt).trans dm⟩)

noncomputable def encode (n : ℕ) : (Fin n → F) →ₗ[F] AdjoinRoot (pathPoly n) where
  toFun x := ∑ i : Fin n, x i • AdjoinRoot.mk (pathPoly n) (pathPoly i.val)
  map_add' x y := by simp [add_smul,sum_add_distrib]
  map_smul' c x := by simp [smul_sum,smul_smul]

theorem encode_injective (n : ℕ) : Function.Injective (encode n) := by
  classical
  let B : Matrix (Fin n) (Fin n) F := Matrix.of fun i j => (pathPoly j.val).coeff i.val
  have hB : B.det=1 := Matrix.det_matrixOfPolynomials _ (fun i => (path_monic_degree i.val).2)
    (fun i => (path_monic_degree i.val).1)
  have invert : IsUnit B := (Matrix.isUnit_iff_isUnit_det _).mpr (hB ▸ isUnit_one)
  let red := AdjoinRoot.modByMonicHom (path_monic_degree n).1
  have red_basis (i : Fin n) :
      red (AdjoinRoot.mk (pathPoly n) (pathPoly i.val))=pathPoly i.val := by
    rw [AdjoinRoot.modByMonicHom_mk,modByMonic_eq_self_iff (path_monic_degree n).1]
    apply degree_lt_degree
    simpa [(path_monic_degree _).2] using i.isLt
  have value (x : Fin n → F) (k : Fin n) : (red (encode n x)).coeff k.val = B.mulVec x k := by
    change (red (∑ i : Fin n, x i • AdjoinRoot.mk (pathPoly n) (pathPoly i.val))).coeff k.val=_
    simp only [map_sum,map_smul,red_basis,finsetSum_coeff,coeff_smul,smul_eq_mul]
    simp [B,Matrix.mulVec,dotProduct,mul_comm]
  intro x y eq
  apply Matrix.mulVec_injective_of_isUnit invert
  funext k
  rw [←value,←value,eq]

noncomputable def encodeEquiv (n : ℕ) : (Fin n → F) ≃ₗ[F] AdjoinRoot (pathPoly n) := by
  letI := (path_monic_degree n).1.finite_adjoinRoot
  have dim : Module.finrank F (Fin n → F) = Module.finrank F (AdjoinRoot (pathPoly n)) := by
    rw [show Module.finrank F (AdjoinRoot (pathPoly n))=(pathPoly n).natDegree from
      finrank_quotient_span_eq_natDegree,(path_monic_degree n).2]
    simp
  exact LinearEquiv.ofBijective (encode n) ⟨encode_injective n,
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank dim).mp (encode_injective n)⟩

#print axioms encodeEquiv
end LightsCyclic
