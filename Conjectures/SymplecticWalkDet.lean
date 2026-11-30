import Conjectures.SymplecticWalkPolynomial

/-! Averaging the odd alternant over simultaneous half-steps. -/
namespace Conjectures.SymplecticWalk
open Matrix Finset Polynomial
noncomputable section

def oddDet {n : ℕ} (x : Fin n → ℚ) : ℚ :=
  (Matrix.of fun i j : Fin n => x i^(2*j.val+1)).det

lemma odd_vandermonde {n : ℕ} (x : Fin n → ℚ) :
    oddDet x = (∏ i, x i) * (vandermonde (fun i => x i^2)).det := by
  rw [← Matrix.det_mul_column]
  unfold oddDet
  congr 1
  ext i j
  simp only [Matrix.of_apply,Matrix.vandermonde_apply,pow_add,pow_one,pow_mul]
  ring

lemma odd_product {n : ℕ} (x : Fin n → ℚ) :
    oddDet x = (∏ i, x i) * ∏ i : Fin n, ∏ j ∈ Ioi i, (x j^2-x i^2) := by
  rw [odd_vandermonde,Matrix.det_vandermonde]

lemma repeated_odd {n : ℕ} (x : Fin n → ℚ) (h : ¬ Function.Injective x) : oddDet x = 0 := by
  classical
  obtain ⟨i,j,eq,ne⟩ := Function.not_injective_iff.mp h
  apply Matrix.det_zero_of_row_eq ne
  funext k
  simp [eq]

def half (t : Bool) : ℚ := if t then 1/2 else -(1/2)

lemma average {n : ℕ} (v : Fin n → ℚ) :
    ∑ b : Fin n → Bool, oddDet (fun i => v i + half (b i)) = 2^n * oddDet v := by
  classical
  let row := fun (i : Fin n) (b : Bool) (j : Fin n) => (v i+half b)^(2*j.val+1)
  have h := (Matrix.detRowAlternating (n:=Fin n) (R:=ℚ)).toMultilinearMap.map_sum row
  change (Matrix.of fun i j => (∑ b : Bool, row i b) j).det =
    ∑ b : Fin n → Bool, oddDet (fun i => v i + half (b i)) at h
  rw [← h]
  have hm : (Matrix.of fun i j => (∑ b : Bool, row i b) j) =
      Matrix.of (fun i j : Fin n => (2*v i) * (centerPoly j.val (1/2)).eval (v i^2)) := by
    ext i j
    simpa [row,half,Fintype.sum_bool,sub_eq_add_neg,add_comm] using centered_power (v i) (1/2) j.val
  rw [hm]
  let A := Matrix.of fun i j : Fin n => (centerPoly j.val (1/2)).eval (v i ^ 2)
  change (Matrix.of fun i j => (2*v i)*A i j).det = _
  rw [Matrix.det_mul_column,Finset.prod_mul_distrib,Finset.prod_const,Finset.card_univ,Fintype.card_fin]
  have ha : A.det = (vandermonde (fun i => v i^2)).det :=
    (Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde _ _
      (fun j => poly_degree j.val (1/2)) (fun j => poly_monic j.val (1/2))).symm
  rw [ha,odd_vandermonde]
  ring

end
end Conjectures.SymplecticWalk
