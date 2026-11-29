module

public import Conjectures.DominoCounts
public import Conjectures.DominoOrbit
public import Mathlib.Data.Matrix.Basic

/-! # Propagating the quadratic certificate to every board

The outer product of the two boundary vectors evolves linearly. A matrix
identity at the initial cut therefore remains true after any number of
two-column advances. Pairing it with the punctured-column matrix gives
the ninth-order recurrence for the board counts. -/
@[expose] public section
namespace Conjectures.Domino
open Matrix

def twoCol := (mat false)^2

def tensor (k : ℕ) : Matrix Mask Mask ℚ := vecMulVec (orbit k) (orbit k)

def advance : Matrix Mask Mask ℚ →ₗ[ℚ] Matrix Mask Mask ℚ where
  toFun U := twoCol * U * twoColᵀ
  map_add' x y := by simp [mul_add,add_mul]
  map_smul' c x := by simp [Matrix.smul_mul]

theorem advance_tensor (k : ℕ) : advance (tensor k)=tensor (k+1) := by
  change twoCol * vecMulVec (orbit k) (orbit k) * twoColᵀ = _
  rw [mul_vecMulVec,vecMulVec_mul,← mulVec_transpose,transpose_transpose]
  have he : twoCol *ᵥ orbit k=orbit (k+1) := by
    change twoCol *ᵥ twoCol^k *ᵥ _=twoCol^(k+1) *ᵥ _
    rw [Matrix.mulVec_mulVec,pow_succ' twoCol k]
  rw [he]; rfl

def relation {V : Type*} [AddCommGroup V] [Module ℚ V] (u : ℕ → V) (k : ℕ) : V :=
  (-1 : ℚ) • u (k+0) +
  (192 : ℚ) • u (k+1) +
  (-5760 : ℚ) • u (k+2) +
  (49283 : ℚ) • u (k+3) +
  (-147264 : ℚ) • u (k+4) +
  (147264 : ℚ) • u (k+5) +
  (-49283 : ℚ) • u (k+6) +
  (5760 : ℚ) • u (k+7) +
  (-192 : ℚ) • u (k+8) +
  (1 : ℚ) • u (k+9)

theorem tensor_start : relation tensor 0=0 := by
  ext p q
  have small (j : ℕ) (hj : j < 10) : tensor j p q =
      (entries ⟨j,hj⟩ (profileClass p) : ℚ)*(entries ⟨j,hj⟩ (profileClass q) : ℚ) := by
    change orbit j p * orbit j q=_
    rw [show orbit j=sample ⟨j,hj⟩ from orbit_sample ⟨j,hj⟩]
    rfl
  simp (disch:=decide) only [relation,Nat.zero_add,Matrix.add_apply,Matrix.smul_apply,
    smul_eq_mul,Matrix.zero_apply,small]
  exact_mod_cast quadratic_certificate (profileClass p) (profileClass q)

theorem tensor_relation (k : ℕ) : relation tensor k=0 := by
  induction k with
  | zero => exact tensor_start
  | succ k ih =>
    have h:=congrArg advance ih
    simpa only [relation,map_add,map_smul,map_zero,advance_tensor,Nat.succ_add] using h

def evaluate : Matrix Mask Mask ℚ →ₗ[ℚ] ℚ where
  toFun U := ∑ p : Mask, ∑ q : Mask, mat true p q * U p q
  map_add' x y := by simp [mul_add,Finset.sum_add_distrib]
  map_smul' a x := by
    simp only [Matrix.smul_apply,RingHom.id_apply,smul_eq_mul,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring

noncomputable def boardValue (k : ℕ) : ℚ := T (2*k) 2

theorem orbit_col (k : ℕ) (p : Mask) : orbit k p=(mat false^(2*k)) p 0 := by
  simp only [orbit,← pow_mul,mulVec_single_one]
  rfl

theorem evaluate_tensor (k : ℕ) : evaluate (tensor k)=boardValue k := by
  rw [boardValue,board_count]
  change (∑ p : Mask, ∑ q : Mask, mat true p q * (orbit k p * orbit k q))=_
  simp only [blocks,Matrix.mul_apply,Finset.sum_mul,orbit_col]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro y _
  have symm : (mat false^(2*k))ᵀ=mat false^(2*k) := by rw [transpose_pow,mat_transpose]
  have he := congrArg (fun M : Matrix Mask Mask ℚ => M 0 y) symm
  change (mat false^(2*k)) y 0=(mat false^(2*k)) 0 y at he
  rw [he];ring

theorem board_recurrence (k : ℕ) : relation boardValue k=0 := by
  have h:=congrArg evaluate (tensor_relation k)
  simpa only [relation,map_add,map_smul,map_zero,evaluate_tensor] using h

theorem initial_values (t : Fin 9) : boardValue t.val=firstValues t := by
  rw [← evaluate_tensor]
  change (∑ p : Mask, ∑ q : Mask, mat true p q * (orbit t.val p * orbit t.val q))=_
  rw [show orbit t.val=sample t.castSucc from orbit_sample t.castSucc]
  rw [← initial_rational]
  apply Finset.sum_congr rfl
  intro p _
  rw [← sparse_mulVec]
  simp only [Matrix.mulVec,dotProduct,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro q _
  ring

end Conjectures.Domino
