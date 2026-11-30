import Mathlib.RingTheory.AdjoinRoot
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic

namespace LightsCyclic
open Polynomial Finset
open scoped Polynomial
abbrev F := ZMod 2

/-- The characteristic polynomials of the path, in characteristic two. -/
noncomputable def pathPoly : ℕ → F[X]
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
    simpa only [(path_monic_degree _).2] using i.isLt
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

/-- Images of the consecutive path polynomials. -/
noncomputable def q (n i : ℕ) := AdjoinRoot.mk (pathPoly n) (pathPoly i)

@[simp] theorem q_boundary (n : ℕ) : q n n=0 := AdjoinRoot.mk_self

theorem q_neighbor (n j : ℕ) : AdjoinRoot.root (pathPoly n)*q n j =
    q n (j+1) + (if j=0 then 0 else q n (j-1)) := by
  cases j with
  | zero => simp [q,pathPoly,AdjoinRoot.mk_X]
  | succ j =>
    simp only [Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
    change AdjoinRoot.root _ * AdjoinRoot.mk _ (pathPoly (j+1)) =
        AdjoinRoot.mk _ (pathPoly (j+2))+AdjoinRoot.mk _ (pathPoly j)
    rw [←AdjoinRoot.mk_X,←map_mul,←map_add]
    apply congrArg (AdjoinRoot.mk (pathPoly n))
    rw [pathPoly,add_assoc,CharTwo.add_self_eq_zero,add_zero]

/-- Horizontal adjacency written as two sums with zero boundary. -/
def horizontal {n : ℕ} (v : Fin n → F) (i : Fin n) : F :=
  (∑ j : Fin n, if j.val+1=i.val then v j else 0) +
  (∑ j : Fin n, if j.val+1=i.val+2 then v j else 0)

theorem next_sum {n : ℕ} (j : Fin n) :
    (∑ i : Fin n, if j.val+1=i.val then q n i.val else 0) = q n (j.val+1) := by
  classical
  by_cases h : j.val+1<n
  · let t : Fin n := ⟨j.val+1,h⟩
    rw [sum_eq_single t]
    · simp [t]
    · intro i _ hi
      rw [if_neg (fun eq => hi (Fin.ext eq.symm))]
    · simp
  · have e : j.val+1=n := by have := j.isLt; omega
    rw [e,q_boundary]
    apply sum_eq_zero
    intro i _
    rw [if_neg (by have := i.isLt; omega)]

theorem prev_sum {n : ℕ} (j : Fin n) :
    (∑ i : Fin n, if j.val+1=i.val+2 then q n i.val else 0) =
    if j.val=0 then 0 else q n (j.val-1) := by
  classical
  split_ifs with h
  · apply sum_eq_zero
    intro i _
    rw [if_neg (by omega)]
  · let t : Fin n := ⟨j.val-1,by have := j.isLt; omega⟩
    rw [sum_eq_single t]
    · simp [t,show j.val+1=j.val-1+2 by omega]
    · intro i _ hi
      rw [if_neg]; intro eq; apply hi; apply Fin.ext; dsimp [t]; omega
    · simp

theorem encode_horizontal {n : ℕ} (v : Fin n → F) :
    encode n (horizontal v)=AdjoinRoot.root (pathPoly n)*encode n v := by
  classical
  change (∑ i, horizontal v i • q n i.val) = _ * ∑ j, v j • q n j.val
  simp only [horizontal,add_smul,sum_smul,sum_add_distrib]
  rw [Finset.sum_comm (f:=fun i j : Fin n =>
       (if j.val+1=i.val then v j else 0) • q n i.val),
    Finset.sum_comm (f:=fun i j : Fin n =>
       (if j.val+1=i.val+2 then v j else 0) • q n i.val),
    ←sum_add_distrib,mul_sum]
  apply sum_congr rfl
  intro j _
  rw [mul_smul_comm,q_neighbor,smul_add]
  congr 1
  · rw [←next_sum j,smul_sum]
    apply sum_congr rfl
    intro i _
    split_ifs <;> simp
  · rw [←prev_sum j,smul_sum]
    apply sum_congr rfl
    intro i _
    split_ifs <;> simp

#print axioms encode_horizontal
#print axioms encodeEquiv
end LightsCyclic
